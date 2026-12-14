# -*- coding: utf-8 -*-
# (c) Copyright IBM Corp. 2010, 2026. All Rights Reserved.

"""AppFunction implementation"""
from time import time
from logging import getLogger
from resilient_lib import validate_fields, IntegrationError
from fn_microsoft_security_graph.lib.ms_graph_helper import connect_MSGraph, parse_graph_api_error
from resilient_circuits import AppFunctionComponent, FunctionResult, StatusMessage, FunctionError, handler, function

PACKAGE_NAME = "fn_microsoft_security_graph"
LOG = getLogger(__name__)

class FunctionComponent(AppFunctionComponent):
    """Component that implements function 'microsoft_security_graph_get_alert_comments'"""

    def __init__(self, opts):
        super(FunctionComponent, self).__init__(opts, PACKAGE_NAME)
        self.options = opts.get(PACKAGE_NAME, {})
        # Connect to microsoft security graph
        self.ms_graph_helper = connect_MSGraph(opts)

    @handler("reload")
    def _reload(self, event, opts):
        """Configuration options have changed, save new values"""
        self.options = opts.get(PACKAGE_NAME, {})
        # Connect to microsoft security graph
        self.ms_graph_helper = connect_MSGraph(opts, True)

    @function("microsoft_security_graph_get_alert_comments")
    def _microsoft_security_graph_get_alert_comments_function(self, event, *args, **kwargs):
        """Function: Get all comments for an alert from the Microsoft Security Graph API."""
        try:
            start_time = time()
            yield StatusMessage("Starting Microsoft security graph get alert comments function...")
            # Validate required fields
            validate_fields(["microsoft_security_graph_alert_id"], kwargs)

            # Get the function parameters:
            alert_id = kwargs.get("microsoft_security_graph_alert_id")  # text

            LOG.info("microsoft_security_graph_alert_id: %s", alert_id)

            response = self.ms_graph_helper.ms_graph_session.get(
                "{}/security/alerts_v2/{}/comments".format(self.options.get("microsoft_graph_url"), alert_id))

            if response.status_code >= 300:
                error_msg = parse_graph_api_error(response)
                LOG.error("GET request to alerts_v2/%s/comments failed: %s", alert_id, error_msg)
                raise IntegrationError(error_msg)

            yield StatusMessage("Microsoft security graph get alert comments function complete...")
            results = {
                "inputs": {
                    "microsoft_security_graph_alert_id": alert_id
                },
                "run_time": time() - start_time,
                "content": response.json().get("value", []),
                "success": True
            }

            # Produce a FunctionResult with the results
            yield FunctionResult(results)
        except Exception as e:
            yield FunctionError(e)
