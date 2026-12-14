# -*- coding: utf-8 -*-
# Generated with resilient-sdk v51.0.8.0.30103
"""Tests using pytest_resilient_circuits"""

import pytest
from json import dumps
from mock import patch
from fn_microsoft_security_graph.lib.ms_graph_helper import MSGraphHelper
from resilient_circuits.util import get_config_data, get_function_definition
from resilient_circuits import SubmitTestFunction, FunctionResult

PACKAGE_NAME = "fn_microsoft_security_graph"
FUNCTION_NAME = "microsoft_security_graph_alert_search"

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

def call_microsoft_security_graph_alert_search_function(circuits, function_params, timeout=10):
    # Fire a message to the function
    evt = SubmitTestFunction("microsoft_security_graph_alert_search", function_params)
    circuits.manager.fire(evt)
    
    # circuits will fire an "exception" event if an exception is raised in the FunctionComponent
    # return this exception if it is raised
    exception_event = circuits.watcher.wait("exception", parent=None, timeout=timeout)
    
    if exception_event is not False:
        exception = exception_event.args[1]
        raise exception
    
    # else return the FunctionComponent's results
    event = circuits.watcher.wait("microsoft_security_graph_alert_search_result", parent=evt, timeout=timeout)
    assert event
    assert isinstance(event.kwargs["result"], FunctionResult)
    pytest.wait_for(event, "complete", True)
    return event.kwargs["result"].value


class TestMicrosoftSecurityGraphAlertSearch:
    """ Tests for the microsoft_security_graph_alert_search function"""

    def test_function_definition(self):
        """ Test that the package provides customization_data that defines the function """
        func = get_function_definition(PACKAGE_NAME, FUNCTION_NAME)
        assert func is not None

    @patch('fn_microsoft_security_graph.lib.ms_graph_helper.OAuth2ClientCredentialsSession.get')
    @patch('fn_microsoft_security_graph.lib.ms_graph_helper.OAuth2ClientCredentialsSession.authenticate')
    def test_alert_search_with_results(self, mocked_auth, mocked_get):
        """ Test alert search that returns results with v2 schema """
        # Mock authentication
        auth_content = {"access_token": "fake_access_token"}
        mocked_auth.return_value = generate_response(auth_content, 200)
        
        # Mock search results with v2 alert schema
        search_results = {
            "@odata.context": "https://graph.microsoft.com/v1.0/$metadata#security/alerts_v2",
            "value": [
                {
                    "id": "da637551227677560813_-961444813",
                    "providerAlertId": "da637551227677560813_-961444813",
                    "incidentId": "28282",
                    "status": "new",
                    "severity": "high",
                    "classification": "unknown",
                    "determination": "unknown",
                    "serviceSource": "microsoftDefenderForEndpoint",
                    "detectionSource": "antivirus",
                    "detectorId": "e0da400f-affd-43ef-b1d5-afc2eb6f2756",
                    "tenantId": "b3c1b5fc-828c-45fa-a1e1-10d74f6d6e9c",
                    "title": "Suspicious execution of hidden file",
                    "description": "A hidden file has been launched. This activity could indicate a compromised host.",
                    "recommendedActions": "Collect artifacts and determine scope",
                    "category": "DefenseEvasion",
                    "assignedTo": None,
                    "alertWebUrl": "https://security.microsoft.com/alerts/da637551227677560813_-961444813",
                    "incidentWebUrl": "https://security.microsoft.com/incidents/28282",
                    "actorDisplayName": None,
                    "threatDisplayName": None,
                    "threatFamilyName": None,
                    "mitreTechniques": ["T1564.001"],
                    "createdDateTime": "2021-04-27T12:19:27.7211305Z",
                    "lastUpdateDateTime": "2021-05-02T14:19:01.3266667Z",
                    "resolvedDateTime": None,
                    "firstActivityDateTime": "2021-04-26T07:45:50.116Z",
                    "lastActivityDateTime": "2021-05-02T07:56:58.222Z",
                    "comments": [],
                    "evidence": [
                        {
                            "@odata.type": "#microsoft.graph.security.deviceEvidence",
                            "createdDateTime": "2021-04-27T12:19:27.7211305Z",
                            "verdict": "unknown",
                            "remediationStatus": "none",
                            "remediationStatusDetails": None,
                            "firstSeenDateTime": "2020-09-12T07:28:32.4321753Z",
                            "mdeDeviceId": "fake-device-id-1234567890abcdef",  # pragma: allowlist secret
                            "azureAdDeviceId": None,
                            "deviceDnsName": "tempDns",
                            "osPlatform": "Windows10",
                            "osBuild": 22424,
                            "version": "Other"
                        }
                    ]
                },
                {
                    "id": "da637551227677560814_-961444814",
                    "providerAlertId": "da637551227677560814_-961444814",
                    "incidentId": "28283",
                    "status": "inProgress",
                    "severity": "medium",
                    "classification": "truePositive",
                    "determination": "malware",
                    "serviceSource": "microsoftDefenderForOffice365",
                    "detectionSource": "customTi",
                    "detectorId": "b0da400f-affd-43ef-b1d5-afc2eb6f2757",
                    "tenantId": "b3c1b5fc-828c-45fa-a1e1-10d74f6d6e9c",
                    "title": "Email reported by user as malware or phish",
                    "description": "This alert is triggered when any user in your organization reports a message as malicious.",
                    "recommendedActions": "Review the message and take appropriate action",
                    "category": "InitialAccess",
                    "assignedTo": "analyst@contoso.com",
                    "alertWebUrl": "https://security.microsoft.com/alerts/da637551227677560814_-961444814",
                    "incidentWebUrl": "https://security.microsoft.com/incidents/28283",
                    "actorDisplayName": None,
                    "threatDisplayName": None,
                    "threatFamilyName": "Phishing",
                    "mitreTechniques": ["T1566.001", "T1566.002"],
                    "createdDateTime": "2021-04-27T13:20:28.7211305Z",
                    "lastUpdateDateTime": "2021-05-02T15:20:02.3266667Z",
                    "resolvedDateTime": None,
                    "firstActivityDateTime": "2021-04-26T08:46:51.117Z",
                    "lastActivityDateTime": "2021-05-02T08:57:59.223Z",
                    "comments": [
                        {
                            "comment": "Investigating this alert",
                            "createdByDisplayName": "Analyst",
                            "createdDateTime": "2021-04-27T14:00:00Z"
                        }
                    ],
                    "evidence": []
                }
            ]
        }
        mocked_get.return_value = generate_response(search_results, 200)
        
        # Create MSGraphHelper and test search
        ms_helper = MSGraphHelper("ms_token_url", "ms_graph_url", "tenant_id1234", "client_id1234", "client_secret1234")
        response = ms_helper.ms_graph_session.get("{}/security/alerts_v2?$filter=status eq 'new'".format("ms_graph_url"))
        
        # Verify results contain the expected v2 data
        assert response.json() == search_results
        assert len(response.json()["value"]) == 2
        assert response.json()["value"][0]["id"] == "da637551227677560813_-961444813"
        assert response.json()["value"][0]["serviceSource"] == "microsoftDefenderForEndpoint"
        assert response.json()["value"][0]["detectionSource"] == "antivirus"
        assert "evidence" in response.json()["value"][0]
        assert response.json()["value"][1]["serviceSource"] == "microsoftDefenderForOffice365"

    @patch('fn_microsoft_security_graph.lib.ms_graph_helper.OAuth2ClientCredentialsSession.get')
    @patch('fn_microsoft_security_graph.lib.ms_graph_helper.OAuth2ClientCredentialsSession.authenticate')
    def test_alert_search_no_results(self, mocked_auth, mocked_get):
        """ Test alert search that returns no results """
        # Mock authentication
        auth_content = {"access_token": "fake_access_token"}
        mocked_auth.return_value = generate_response(auth_content, 200)
        
        # Mock empty search results with v2 schema
        search_results = {
            "@odata.context": "https://graph.microsoft.com/v1.0/$metadata#security/alerts_v2",
            "value": []
        }
        mocked_get.return_value = generate_response(search_results, 200)
        
        # Create MSGraphHelper and test search
        ms_helper = MSGraphHelper("ms_token_url", "ms_graph_url", "tenant_id1234", "client_id1234", "client_secret1234")
        response = ms_helper.ms_graph_session.get("{}/security/alerts_v2?$filter=status eq 'nonexistent'".format("ms_graph_url"))
        
        # Verify results are empty but valid
        assert response.json() == search_results
        assert len(response.json()["value"]) == 0

    @patch('fn_microsoft_security_graph.lib.ms_graph_helper.OAuth2ClientCredentialsSession.get')
    @patch('fn_microsoft_security_graph.lib.ms_graph_helper.OAuth2ClientCredentialsSession.authenticate')
    def test_alert_search_unit(self, mocked_requests_post, mocked_requests_get):
        """ Unit test for MSGraphHelper alert search """
        content = {
            "access_token": "fake_access_token"
        }
        content2 = {
            "value": [
                {
                    "id": "alert123",
                    "title": "Test Alert"
                }
            ]
        }
        mocked_requests_post.return_value = generate_response(content, 200)
        mocked_requests_get.return_value = generate_response(content2, 200)
        ms_helper = MSGraphHelper("ms_token_url", "ms_graph_url", "tenant_id1234", "client_id1234", "client_secret1234")
        response = ms_helper.ms_graph_session.get("{}/security/alerts_v2?$filter=status eq 'new'".format("ms_graph_url"))

        assert response.json() == content2

    @patch('fn_microsoft_security_graph.lib.ms_graph_helper.OAuth2ClientCredentialsSession.get')
    @patch('fn_microsoft_security_graph.lib.ms_graph_helper.OAuth2ClientCredentialsSession.authenticate')
    def test_alert_search_error(self, mocked_requests_post, mocked_requests_get):
        """ Test alert search error response """
        auth_content = {"access_token": "fake_access_token"}
        error_content = {"error": {"code": "InvalidFilter", "message": "The filter expression is invalid."}}
        mocked_requests_post.return_value = generate_response(auth_content, 200)
        mocked_requests_get.return_value = generate_response(error_content, 400)
        ms_helper = MSGraphHelper("ms_token_url", "ms_graph_url", "tenant_id1234", "client_id1234", "client_secret1234")
        response = ms_helper.ms_graph_session.get("{}/security/alerts_v2?$filter=invalid".format("ms_graph_url"))

        assert response.status_code == 400
        assert response.json()["error"]["code"] == "InvalidFilter"

    @pytest.mark.parametrize("query_param, expected_url_suffix", [
        ("filter=", ""),
        ("$filter=", ""),
        ("?$filter=", ""),
        ("   filter=   ", ""),
        ("filter=status eq 'new'", "?$filter=status eq 'new'"),
        ("$filter=status eq 'new'", "?$filter=status eq 'new'"),
        ("?$filter=status eq 'new'", "?$filter=status eq 'new'"),
        ("?top=10", "?$top=10"),
        ("top=10", "?$top=10"),
        (None, ""),
        ("", "")
    ])
    @patch('resilient_circuits.actions_component.get_resilient_client')
    @patch('fn_microsoft_security_graph.lib.ms_graph_helper.OAuth2ClientCredentialsSession.authenticate')
    def test_alert_search_query_cleaning(self, mocked_auth, mocked_resilient_client, query_param, expected_url_suffix):
        """ Test that various alert_search_query values are correctly sanitized """
        from fn_microsoft_security_graph.components.funct_microsoft_security_graph_alert_search import FunctionComponent
        from mock import MagicMock

        opts = {
            PACKAGE_NAME: {
                "microsoft_graph_token_url": "https://login.microsoftonline.com/{tenant}/oauth2/v2.0/token",
                "microsoft_graph_url": "https://graph.microsoft.com/v1.0",
                "tenant_id": "test_tenant",
                "client_id": "test_client",
                "client_secret": "test_secret"  # pragma: allowlist secret
            }
        }
        component = FunctionComponent(opts)
        component.ms_graph_helper.ms_graph_session.get = MagicMock(return_value=generate_response({"value": []}, 200))

        kwargs = {"microsoft_security_graph_alert_search_query": query_param}
        mock_event = MagicMock(message={"inputs": kwargs})
        fn = getattr(component._microsoft_security_graph_alert_search_function, "__wrapped__", component._microsoft_security_graph_alert_search_function)
        gen = fn(component, mock_event, **kwargs)
        results = None
        for item in gen:
            if isinstance(item, FunctionResult):
                results = item.value

        assert results is not None
        assert results["success"] is True

        called_url = component.ms_graph_helper.ms_graph_session.get.call_args[0][0]
        expected_url = "https://graph.microsoft.com/v1.0/security/alerts_v2{}".format(expected_url_suffix)
        assert called_url == expected_url
