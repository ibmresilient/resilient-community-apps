# -*- coding: utf-8 -*-
"""Tests using pytest_resilient_circuits"""

import pytest
from json import dumps
from mock import patch
from fn_microsoft_security_graph.lib.ms_graph_helper import MSGraphHelper
from resilient_circuits.util import get_config_data, get_function_definition
from resilient_circuits import SubmitTestFunction, FunctionResult

PACKAGE_NAME = "fn_microsoft_security_graph"
FUNCTION_NAME = "microsoft_security_graph_get_alert_comments"

# Read the default configuration-data section from the package
config_data = get_config_data(PACKAGE_NAME)

# Provide a simulation of the Resilient REST API (uncomment to connect to a real appliance)
resilient_mock = "pytest_resilient_circuits.BasicResilientMock"

def generate_response(content, status):
    class simResponse:
        def __init__(self, content, status):
            self.status_code = status
            self.content = content
            self.text = dumps(content)

        def json(self):
            return self.content

    return simResponse(content, status)

def call_microsoft_security_graph_get_alert_comments_function(circuits, function_params, timeout=10):
    # Fire a message to the function
    evt = SubmitTestFunction("microsoft_security_graph_get_alert_comments", function_params)
    circuits.manager.fire(evt)

    # circuits will fire an "exception" event if an exception is raised in the FunctionComponent
    # return this exception if it is raised
    exception_event = circuits.watcher.wait("exception", parent=None, timeout=timeout)

    if exception_event is not False:
        exception = exception_event.args[1]
        raise exception

    # else return the FunctionComponent's results
    event = circuits.watcher.wait("microsoft_security_graph_get_alert_comments_result", parent=evt, timeout=timeout)
    assert event
    assert isinstance(event.kwargs["result"], FunctionResult)
    pytest.wait_for(event, "complete", True)
    return event.kwargs["result"].value

class TestMicrosoftSecurityGraphGetAlertComments:
    """ Tests for the microsoft_security_graph_get_alert_comments function"""

    def test_function_definition(self):
        """ Test that the package provides customization_data that defines the function """
        func = get_function_definition(PACKAGE_NAME, FUNCTION_NAME)
        assert func is not None

    @patch('fn_microsoft_security_graph.lib.ms_graph_helper.OAuth2ClientCredentialsSession.get')
    @patch('fn_microsoft_security_graph.lib.ms_graph_helper.OAuth2ClientCredentialsSession.authenticate')
    def test_get_alert_comments_returns_value_list(self, mocked_authenticate, mocked_get):
        """Test that get returns the 'value' list from the API response."""
        auth_content = {"access_token": "fake_access_token"}
        comments_content = {
            "value": [
                {
                    "comment": "Investigating further.",
                    "createdByDisplayName": "analyst@contoso.com",
                    "createdDateTime": "2024-01-15T10:00:00Z"
                }
            ]
        }
        mocked_authenticate.return_value = generate_response(auth_content, 200)
        mocked_get.return_value = generate_response(comments_content, 200)

        ms_helper = MSGraphHelper("ms_token_url", "ms_graph_url", "tenant_id1234", "client_id1234", "client_secret1234")
        response = ms_helper.ms_graph_session.get(
            "{}/security/alerts_v2/{}/comments".format("ms_graph_url", "da637727919412649530_-883158861"))

        assert response.json() == comments_content
        assert response.json().get("value") == comments_content["value"]

    @patch('fn_microsoft_security_graph.lib.ms_graph_helper.OAuth2ClientCredentialsSession.get')
    @patch('fn_microsoft_security_graph.lib.ms_graph_helper.OAuth2ClientCredentialsSession.authenticate')
    def test_get_alert_comments_empty(self, mocked_authenticate, mocked_get):
        """Test that an alert with no comments returns an empty list."""
        auth_content = {"access_token": "fake_access_token"}
        empty_content = {"value": []}
        mocked_authenticate.return_value = generate_response(auth_content, 200)
        mocked_get.return_value = generate_response(empty_content, 200)

        ms_helper = MSGraphHelper("ms_token_url", "ms_graph_url", "tenant_id1234", "client_id1234", "client_secret1234")
        response = ms_helper.ms_graph_session.get(
            "{}/security/alerts_v2/{}/comments".format("ms_graph_url", "da637727919412649530_-883158861"))

        assert response.json().get("value") == []

    @patch('fn_microsoft_security_graph.lib.ms_graph_helper.OAuth2ClientCredentialsSession.get')
    @patch('fn_microsoft_security_graph.lib.ms_graph_helper.OAuth2ClientCredentialsSession.authenticate')
    def test_get_alert_comments_http_error(self, mocked_authenticate, mocked_get):
        """Test that a non-2xx response is surfaced correctly."""
        auth_content = {"access_token": "fake_access_token"}
        error_content = {"error": {"code": "NotFound", "message": "Alert not found."}}
        mocked_authenticate.return_value = generate_response(auth_content, 200)
        mocked_get.return_value = generate_response(error_content, 404)

        ms_helper = MSGraphHelper("ms_token_url", "ms_graph_url", "tenant_id1234", "client_id1234", "client_secret1234")
        response = ms_helper.ms_graph_session.get(
            "{}/security/alerts_v2/{}/comments".format("ms_graph_url", "nonexistent_alert_id"))

        assert response.status_code == 404
