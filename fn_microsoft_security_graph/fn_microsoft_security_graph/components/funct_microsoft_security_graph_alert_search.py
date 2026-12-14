# -*- coding: utf-8 -*-
# (c) Copyright IBM Corp. 2010, 2026. All Rights Reserved.

"""AppFunction implementation"""
from time import time
from logging import getLogger
from resilient_lib import IntegrationError
from fn_microsoft_security_graph.lib.ms_graph_helper import connect_MSGraph, parse_graph_api_error
from resilient_circuits import AppFunctionComponent, FunctionResult, StatusMessage, FunctionError, handler, function

PACKAGE_NAME = "fn_microsoft_security_graph"
LOG = getLogger(__name__)

class FunctionComponent(AppFunctionComponent):
    """Component that implements function 'microsoft_security_graph_alert_search'"""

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

    @function("microsoft_security_graph_alert_search")
    def _microsoft_security_graph_alert_search_function(self, event, *args, **kwargs):
        """Function: Query alerts from the Microsoft Security Graph API."""
        try:
            start_time = time()
            yield StatusMessage("Starting Microsoft security graph alert search function...")

            # Get the function parameters:
            alert_search_query = kwargs.get("microsoft_security_graph_alert_search_query", None)  # text

            LOG.info("microsoft_security_graph_alert_search_query: %s", alert_search_query)

            query = ""
            if alert_search_query:
                cleaned_query = alert_search_query.strip()
                if cleaned_query.lstrip("?$").rstrip("=") == "filter":
                    cleaned_query = ""
                if cleaned_query:
                    if cleaned_query.startswith("?$"):
                        query = cleaned_query
                    elif cleaned_query.startswith("?"):
                        query = "?$" + cleaned_query[1:].lstrip("$")
                    elif cleaned_query.startswith("$"):
                        query = "?$" + cleaned_query[1:]
                    else:
                        query = "?$" + cleaned_query

            url = "{}/security/alerts_v2{}".format(self.options.get("microsoft_graph_url"), query)
            response = self.ms_graph_helper.ms_graph_session.get(url)

            if response.status_code >= 300:
                error_msg = parse_graph_api_error(response)
                LOG.error("GET request to %s failed: %s", url, error_msg)
                raise IntegrationError(error_msg)

            yield StatusMessage("Microsoft security graph alert search function complete...")

            results = {
                "inputs": {
                    "microsoft_security_graph_alert_search_query": alert_search_query
                },
                "run_time": time() - start_time,
                "content": response.json(),
                "success": True
            }

            # Produce a FunctionResult with the results
            yield FunctionResult(results)
        except Exception as e:
            yield FunctionError(e)
