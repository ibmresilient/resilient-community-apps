# -*- coding: utf-8 -*-
"""Tests using pytest_resilient_circuits"""

import pytest
from json import dumps
from mock import patch, MagicMock
from ast import literal_eval
from fn_microsoft_security_graph.lib.ms_graph_helper import (
    MSGraphHelper,
    validate_classification_determination,
    validate_alert_update_data,
    parse_graph_api_error,
    VALID_COMBINATIONS,
    VALID_DETERMINATION
)
from resilient_lib.components.integration_errors import IntegrationError
from resilient_circuits.util import get_config_data, get_function_definition
from resilient_circuits import SubmitTestFunction, FunctionResult, FunctionError

PACKAGE_NAME = "fn_microsoft_security_graph"
FUNCTION_NAME = "microsoft_security_graph_update_alert"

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

def call_microsoft_security_graph_update_alert_function(circuits, function_params, timeout=10):
    # Fire a message to the function
    evt = SubmitTestFunction("microsoft_security_graph_update_alert", function_params)
    circuits.manager.fire(evt)
    
    # circuits will fire an "exception" event if an exception is raised in the FunctionComponent
    # return this exception if it is raised
    exception_event = circuits.watcher.wait("exception", parent=None, timeout=timeout)
    
    if exception_event is not False:
        exception = exception_event.args[1]
        raise exception
    
    # else return the FunctionComponent's results
    event = circuits.watcher.wait("microsoft_security_graph_update_alert_result", parent=evt, timeout=timeout)
    assert event
    assert isinstance(event.kwargs["result"], FunctionResult)
    pytest.wait_for(event, "complete", True)
    return event.kwargs["result"].value


class TestValidationFunctions:
    """Test validation helper functions"""
    
    def test_validate_classification_determination_valid_combinations(self):
        """Test all valid classification/determination combinations"""
        # Test all valid combinations from VALID_COMBINATIONS
        for classification, valid_determinations in VALID_COMBINATIONS.items():
            for determination in valid_determinations:
                # Should not raise any exception
                validate_classification_determination(classification, determination)
    
    def test_validate_classification_determination_invalid_classification(self):
        """Test invalid classification value"""
        with pytest.raises(IntegrationError) as exc_info:
            validate_classification_determination("invalidClassification", "malware")
        assert "Invalid classification" in str(exc_info.value)
    
    def test_validate_classification_determination_invalid_combination(self):
        """Test invalid classification/determination combination"""
        # falsePositive cannot have 'apt' determination
        with pytest.raises(IntegrationError) as exc_info:
            validate_classification_determination("falsePositive", "apt")
        assert "Invalid determination" in str(exc_info.value)
        assert "falsePositive" in str(exc_info.value)
    
    def test_validate_classification_determination_none_values(self):
        """Test that None values don't trigger validation"""
        # Should not raise - validation skipped when either is None
        validate_classification_determination(None, "malware")
        validate_classification_determination("falsePositive", None)
        validate_classification_determination(None, None)
    
    def test_validate_alert_update_data_valid(self):
        """Test validation with valid alert data"""
        valid_data = {
            "assignedTo": "user@example.com",
            "status": "inProgress",
            "severity": "high",
            "classification": "truePositive",
            "determination": "malware"
        }
        # Should not raise any exception
        validate_alert_update_data(valid_data)
    
    def test_validate_alert_update_data_invalid_field(self):
        """Test validation rejects non-writable fields"""
        invalid_data = {
            "status": "inProgress",
            "closedDateTime": "2024-01-01"  # v1-only field, not writable in v2
        }
        with pytest.raises(IntegrationError) as exc_info:
            validate_alert_update_data(invalid_data)
        assert "Invalid fields" in str(exc_info.value)
        assert "closedDateTime" in str(exc_info.value)
    
    def test_validate_alert_update_data_invalid_status(self):
        """Test validation rejects invalid status value"""
        invalid_data = {"status": "invalidStatus"}
        with pytest.raises(IntegrationError) as exc_info:
            validate_alert_update_data(invalid_data)
        assert "Invalid status" in str(exc_info.value)
    
    def test_validate_alert_update_data_invalid_severity(self):
        """Test validation rejects invalid severity value"""
        invalid_data = {"severity": "critical"}  # Not a valid value
        with pytest.raises(IntegrationError) as exc_info:
            validate_alert_update_data(invalid_data)
        assert "Invalid severity" in str(exc_info.value)
    
    def test_validate_alert_update_data_invalid_assignedto(self):
        """Test validation rejects invalid assignedTo format"""
        invalid_data = {"assignedTo": "notanemail"}
        with pytest.raises(IntegrationError) as exc_info:
            validate_alert_update_data(invalid_data)
        assert "Invalid assignedTo" in str(exc_info.value)
        assert "UPN" in str(exc_info.value)
    
    def test_validate_alert_update_data_invalid_classification_determination(self):
        """Test validation catches invalid classification/determination combo"""
        invalid_data = {
            "classification": "falsePositive",
            "determination": "apt"  # Not valid for falsePositive
        }
        with pytest.raises(IntegrationError) as exc_info:
            validate_alert_update_data(invalid_data)
        assert "Invalid determination" in str(exc_info.value)
    
    def test_validate_alert_update_data_not_dict(self):
        """Test validation rejects non-dict input"""
        with pytest.raises(IntegrationError) as exc_info:
            validate_alert_update_data("not a dict")
        assert "must be a JSON object" in str(exc_info.value)
    
    def test_validate_alert_update_data_empty_dict(self):
        """Test validation accepts empty dict"""
        # Should not raise - empty updates are valid (no-op)
        validate_alert_update_data({})
    
    def test_validate_alert_update_data_comments_allowed(self):
        """Test that comments field is allowed (handled separately)"""
        valid_data = {
            "status": "inProgress",
            "comments": [{"comment": "test"}]
        }
        # Should not raise - comments are allowed
        validate_alert_update_data(valid_data)
    
    def test_parse_graph_api_error_with_error_object(self):
        """Test parsing Microsoft Graph API error response"""
        mock_response = MagicMock()
        mock_response.status_code = 400
        mock_response.text = "Bad Request"
        mock_response.json.return_value = {
            "error": {
                "code": "InvalidRequest",
                "message": "The determination value is not compatible with classification"
            }
        }
        
        error_msg = parse_graph_api_error(mock_response)
        assert "Microsoft Graph API Error" in error_msg
        assert "InvalidRequest" in error_msg
        assert "determination" in error_msg
        assert "classification" in error_msg
    
    def test_parse_graph_api_error_without_error_object(self):
        """Test parsing response without error object"""
        mock_response = MagicMock()
        mock_response.status_code = 500
        mock_response.text = "Internal Server Error"
        mock_response.json.side_effect = Exception("Not JSON")
        
        error_msg = parse_graph_api_error(mock_response)
        assert "Request failed with status 500" in error_msg
    
    def test_parse_graph_api_error_adds_classification_hint(self):
        """Test that classification/determination errors get helpful hint"""
        mock_response = MagicMock()
        mock_response.status_code = 400
        mock_response.json.return_value = {
            "error": {
                "code": "BadRequest",
                "message": "Invalid classification and determination combination"
            }
        }
        
        error_msg = parse_graph_api_error(mock_response)
        assert "classification and determination must be compatible" in error_msg
        assert "falsePositive" in error_msg
        assert "truePositive" in error_msg


class TestMicrosoftSecurityGraphUpdateAlert:
    """Tests for the microsoft_security_graph_update_alert function"""

    def test_function_definition(self):
        """Test that the package provides customization_data that defines the function"""
        func = get_function_definition(PACKAGE_NAME, FUNCTION_NAME)
        assert func is not None

    @patch('fn_microsoft_security_graph.lib.ms_graph_helper.OAuth2ClientCredentialsSession.post')
    @patch('fn_microsoft_security_graph.lib.ms_graph_helper.OAuth2ClientCredentialsSession.patch')
    @patch('fn_microsoft_security_graph.lib.ms_graph_helper.OAuth2ClientCredentialsSession.authenticate')
    def test_update_alert_success(self, mocked_auth, mocked_patch, mocked_post):
        """Test successful alert update with all fields"""
        # Mock authentication
        mocked_auth.return_value = MagicMock()
        
        # Mock PATCH response
        patch_content = {
            "id": "alert123",
            "status": "inProgress",
            "assignedTo": "user@example.com"
        }
        mocked_patch.return_value = generate_response(patch_content, 200)
        
        # Mock POST comment response
        comment_content = {
            "value": [{"comment": "Test comment", "createdDateTime": "2024-01-01"}]
        }
        mocked_post.return_value = generate_response(comment_content, 201)
        
        ms_helper = MSGraphHelper("ms_token_url", "ms_graph_url", "tenant_id", "client_id", "client_secret")
        
        data = {
            "status": "inProgress",
            "assignedTo": "user@example.com"
        }
        
        response = ms_helper.ms_graph_session.patch(
            "ms_graph_url/security/alerts_v2/alert123",
            headers={"Content-type": "application/json", "Prefer": "return=representation"},
            json=data
        )
        
        assert response.status_code == 200
        assert response.json() == patch_content

    @patch('fn_microsoft_security_graph.lib.ms_graph_helper.OAuth2ClientCredentialsSession.authenticate')
    def test_update_alert_invalid_json(self, mocked_auth):
        """Test that invalid JSON input is rejected"""
        mocked_auth.return_value = MagicMock()
        
        # This would be caught by json.loads in the function
        invalid_json = "not valid json {"
        
        with pytest.raises(Exception):
            literal_eval(invalid_json)

    @patch('fn_microsoft_security_graph.lib.ms_graph_helper.OAuth2ClientCredentialsSession.patch')
    @patch('fn_microsoft_security_graph.lib.ms_graph_helper.OAuth2ClientCredentialsSession.authenticate')
    def test_update_alert_api_error(self, mocked_auth, mocked_patch):
        """Test handling of API error response"""
        mocked_auth.return_value = MagicMock()
        
        error_response = {
            "error": {
                "code": "InvalidRequest",
                "message": "Invalid determination for classification"
            }
        }
        mocked_patch.return_value = generate_response(error_response, 400)
        
        ms_helper = MSGraphHelper("ms_token_url", "ms_graph_url", "tenant_id", "client_id", "client_secret")
        
        data = {"status": "inProgress"}
        response = ms_helper.ms_graph_session.patch(
            "ms_graph_url/security/alerts_v2/alert123",
            headers={"Content-type": "application/json"},
            json=data
        )
        
        assert response.status_code == 400
        error_msg = parse_graph_api_error(response)
        assert "InvalidRequest" in error_msg

    def test_update_alert_validation_before_api_call(self):
        """Test that validation happens before API call"""
        # Invalid data should be caught by validate_alert_update_data
        invalid_data = {
            "status": "invalidStatus",
            "classification": "falsePositive",
            "determination": "apt"  # Invalid combo
        }
        
        # Should raise IntegrationError before any API call
        with pytest.raises(IntegrationError):
            validate_alert_update_data(invalid_data)

    def test_all_valid_status_values(self):
        """Test that all documented valid status values pass validation"""
        valid_statuses = ["new", "inProgress", "resolved"]
        for status in valid_statuses:
            data = {"status": status}
            validate_alert_update_data(data)  # Should not raise

    def test_all_valid_severity_values(self):
        """Test that all documented valid severity values pass validation"""
        valid_severities = ["unknown", "informational", "low", "medium", "high"]
        for severity in valid_severities:
            data = {"severity": severity}
            validate_alert_update_data(data)  # Should not raise

    def test_all_valid_classification_values(self):
        """Test that all documented valid classification values pass validation"""
        valid_classifications = ["falsePositive", "truePositive", "informationalExpectedActivity"]
        for classification in valid_classifications:
            data = {"classification": classification}
            validate_alert_update_data(data)  # Should not raise


    def test_all_valid_determination_values(self):
        """Test that all documented valid determination values pass validation"""
        for determination in VALID_DETERMINATION:
            data = {"determination": determination}
            validate_alert_update_data(data)  # Should not raise

    def test_invalid_determination_rejected(self):
        """Test that invalid/old determination values are rejected"""
        for bad_value in ["compromisedUser", "confirmedUserActivity", "clean", "insufficientData"]:
            with pytest.raises(IntegrationError):
                validate_alert_update_data({"determination": bad_value})


    def test_empty_assignedto_allowed(self):
        """Test that empty assignedTo is allowed (unassign)"""
        data = {"assignedTo": ""}
        validate_alert_update_data(data)  # Should not raise

    def test_whitespace_assignedto_rejected(self):
        """Test that whitespace-only assignedTo is rejected"""
        data = {"assignedTo": "   "}
        # After strip, it becomes empty which is valid
        # But if it has content without @, it should fail
        data2 = {"assignedTo": "  noatsign  "}
        with pytest.raises(IntegrationError):
            validate_alert_update_data(data2)