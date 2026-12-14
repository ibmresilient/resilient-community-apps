# -*- coding: utf-8 -*-
# (c) Copyright IBM Corp. 2010, 2026. All Rights Reserved.

"""AppFunction implementation"""

import json
from time import time
from logging import getLogger
from resilient_lib import validate_fields, IntegrationError
from fn_microsoft_security_graph.lib.ms_graph_helper import (
    connect_MSGraph, 
    validate_alert_update_data,
    parse_graph_api_error
)
from resilient_circuits import AppFunctionComponent, FunctionResult, StatusMessage, FunctionError, handler, function

PACKAGE_NAME = "fn_microsoft_security_graph"
LOG = getLogger(__name__)

class FunctionComponent(AppFunctionComponent):
    """Component that implements function 'microsoft_security_graph_update_alert'"""

    def __init__(self, opts):
        super(FunctionComponent, self).__init__(opts, PACKAGE_NAME)
        self.options = opts.get(PACKAGE_NAME, {})
        # Connect to micosoft security graph
        self.ms_graph_helper = connect_MSGraph(opts)

    @handler("reload")
    def _reload(self, event, opts):
        """Configuration options have changed, save new values"""
        self.options = opts.get(PACKAGE_NAME, {})
        # Connect to micosoft security graph
        self.ms_graph_helper = connect_MSGraph(opts, True)

    @function("microsoft_security_graph_update_alert")
    def _microsoft_security_graph_update_alert_function(self, event, *args, **kwargs):
        """Function: Update an alert in the Microsoft Security Graph."""
        try:
            start_time = time()
            yield StatusMessage("Starting Microsoft security graph update alert function...")
            
            # Validate required fields
            validate_fields(["microsoft_security_graph_alert_id", "microsoft_security_graph_alert_data"], kwargs)

            # Get the function parameters:
            alert_id = kwargs.get("microsoft_security_graph_alert_id")  # text
            alert_data = self.get_textarea_param(
                kwargs.get("microsoft_security_graph_alert_data"))  # textarea

            LOG.info("microsoft_security_graph_alert_id: %s", alert_id)
            LOG.info("microsoft_security_graph_alert_data: %s", alert_data)

            # Parse JSON input
            try:
                data = json.loads(alert_data)
            except (ValueError, TypeError) as e:
                raise IntegrationError("microsoft_security_graph_alert_data must be valid JSON. Error: {}".format(str(e)))

            # Validate alert data structure and field values BEFORE making API calls
            try:
                validate_alert_update_data(data)
            except Exception as e:
                raise IntegrationError("Alert data validation failed: {}".format(str(e)))

            base_url = self.options.get("microsoft_graph_url")

            # Initialize results tracking
            results = {
                "inputs": {
                    "microsoft_security_graph_alert_id": alert_id,
                    "microsoft_security_graph_alert_data": alert_data
                },
                "run_time": 0,
                "operations": {
                    "patch": {"success": False, "error": None},
                    "comments": {"success": False, "posted": 0, "errors": []}
                },
                "content": {},
                "comments": [],
                "success": False
            }

            # alerts_v2 PATCH only supports: assignedTo, classification, determination,
            # severity, status. Comments must be posted to a separate endpoint.
            comments = data.pop("comments", [])

            # PATCH alert fields if any are provided
            if data:
                yield StatusMessage("Updating alert fields: {}".format(list(data.keys())))
                try:
                    response = self.ms_graph_helper.ms_graph_session.patch(
                        "{}/security/alerts_v2/{}".format(base_url, alert_id),
                        headers={"Content-type": "application/json", "Prefer": "return=representation"},
                        json=data)

                    if response.status_code >= 300:
                        error_msg = parse_graph_api_error(response)
                        LOG.error("PATCH request to alerts_v2/%s failed: %s", alert_id, error_msg)
                        results["operations"]["patch"]["error"] = error_msg
                        raise IntegrationError(error_msg)

                    results["operations"]["patch"]["success"] = True
                    results["content"] = response.json() if response.content else {}
                    LOG.info("Successfully updated alert %s", alert_id)
                    
                except IntegrationError:
                    raise  # Re-raise IntegrationError as-is
                except Exception as e:
                    error_msg = "Unexpected error during PATCH: {}".format(str(e))
                    LOG.error(error_msg)
                    results["operations"]["patch"]["error"] = error_msg
                    raise IntegrationError(error_msg)
            else:
                # No fields to PATCH, mark as successful (no-op)
                results["operations"]["patch"]["success"] = True
                LOG.info("No alert fields to update (only comments)")

            # Post comments to the dedicated comments endpoint
            # Only post NEW comments (last entry in the list if it exists)
            comment_results = []
            if comments:
                # The last comment in the list is the new one to post
                # (previous comments are already on the alert from the GET call)
                new_comment = comments[-1] if isinstance(comments, list) else comments
                
                if isinstance(new_comment, dict) and "comment" in new_comment:
                    comment_payload = dict(new_comment)
                    if "@odata.type" not in comment_payload:
                        comment_payload["@odata.type"] = "microsoft.graph.security.alertComment"
                    yield StatusMessage("Posting comment to alert...")
                    try:
                        LOG.info("Posting comment to alerts_v2/%s/comments", alert_id)
                        comment_response = self.ms_graph_helper.ms_graph_session.post(
                            "{}/security/alerts_v2/{}/comments".format(base_url, alert_id),
                            headers={"Content-type": "application/json"},
                            json=comment_payload)

                        if comment_response.status_code >= 300:
                            error_msg = parse_graph_api_error(comment_response)
                            LOG.error("POST comment to alerts_v2/%s failed: %s", alert_id, error_msg)
                            results["operations"]["comments"]["errors"].append(error_msg)
                            # Don't raise error for comment failure if PATCH succeeded
                            # Just log it and continue
                        else:
                            results["operations"]["comments"]["success"] = True
                            results["operations"]["comments"]["posted"] = 1
                            comment_results = comment_response.json().get("value", [])
                            LOG.info("Successfully posted comment to alert %s", alert_id)
                            
                    except Exception as e:
                        error_msg = "Unexpected error posting comment: {}".format(str(e))
                        LOG.error(error_msg)
                        results["operations"]["comments"]["errors"].append(error_msg)
                        # Don't raise error for comment failure if PATCH succeeded
                else:
                    LOG.warning("Invalid comment format: %s. Expected dict with 'comment' key", new_comment)
                    results["operations"]["comments"]["errors"].append("Invalid comment format")
            else:
                # No comments to post, mark as successful (no-op)
                results["operations"]["comments"]["success"] = True

            # Update final results
            results["comments"] = comment_results
            results["run_time"] = time() - start_time
            
            # Overall success if PATCH succeeded (comments are optional)
            results["success"] = results["operations"]["patch"]["success"]
            
            # Add warning if comments failed but PATCH succeeded
            if results["success"] and results["operations"]["comments"]["errors"]:
                results["warning"] = "Alert updated successfully but comment posting failed: {}".format(
                    "; ".join(results["operations"]["comments"]["errors"])
                )

            yield StatusMessage("Microsoft security graph update alert function complete...")

            # Produce a FunctionResult with the results
            yield FunctionResult(results)
            
        except Exception as e:
            yield FunctionError(e)