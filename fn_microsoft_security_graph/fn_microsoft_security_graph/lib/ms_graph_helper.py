# (c) Copyright IBM Corp. 2010, 2026. All Rights Reserved.
# -*- coding: utf-8 -*-
from logging import getLogger
from resilient_lib import OAuth2ClientCredentialsSession
from resilient_lib.components.integration_errors import IntegrationError
from resilient_lib import validate_fields, RequestsCommon

LOG = getLogger(__name__)
DEFAULT_SCOPE = 'https://graph.microsoft.com/.default'

# Valid classification/determination combinations per Microsoft Graph API
# Source: https://learn.microsoft.com/en-us/graph/api/security-alert-update?view=graph-rest-1.0

VALID_COMBINATIONS = {
    "truePositive": [
        "multiStagedAttack",
        "malware",
        "maliciousUserActivity",
        "unwantedSoftware",
        "phishing",
        "compromisedAccount",
        "other"
    ],
    "informationalExpectedActivity": [
        "securityTesting",
        "confirmedActivity",
        "lineOfBusinessApplication",
        "other"
    ],
    "falsePositive": [
        "notMalicious",
        "notEnoughDataToValidate",
        "other"
    ]
}

# Valid field values for alerts_v2 API
# Source: https://learn.microsoft.com/en-us/graph/api/resources/security-alert?view=graph-rest-1.0
WRITABLE_FIELDS = ["assignedTo", "classification", "determination", "severity", "status"]
VALID_STATUS = ["new", "inProgress", "resolved"]
VALID_SEVERITY = ["unknown", "informational", "low", "medium", "high"]
# Derived from VALID_COMBINATIONS so the lists cannot drift apart.
VALID_CLASSIFICATION = list(VALID_COMBINATIONS)
VALID_DETERMINATION = list(dict.fromkeys(d for dets in VALID_COMBINATIONS.values() for d in dets))

class MSGraphHelper(object):
    """
    Helper object MSGraphHelper.
    """
    def __init__(self, ms_graph_token_url, ms_graph_url, tenant_id, client_id, client_secret, scope=DEFAULT_SCOPE, proxies=None):
        self.ms_graph_token_url = ms_graph_token_url.format(tenant=tenant_id)
        self.ms_graph_url = ms_graph_url
        self.tenant_id = tenant_id
        self.client_id = client_id
        self.client_secret = client_secret
        self.proxies = proxies
        self.scope = scope
        self.ms_graph_session = self.authenticate()

    def authenticate(self):
        """
        Authenticate and get oauth2 token for the session.
        """
        return OAuth2ClientCredentialsSession(url=self.ms_graph_token_url,
                                              client_id=self.client_id,
                                              client_secret=self.client_secret,
                                              scope=self.scope,
                                              proxies=self.proxies)

def validate_classification_determination(classification, determination):
    """
    Validate that classification and determination are compatible per Microsoft Graph API requirements.

    Valid combinations are defined in VALID_COMBINATIONS:
    - truePositive: [multiStagedAttack, malware, maliciousUserActivity, unwantedSoftware,
                     phishing, compromisedAccount, other]
    - informationalExpectedActivity: [securityTesting, confirmedActivity,
                                     lineOfBusinessApplication, other]
    - falsePositive: [notMalicious, notEnoughDataToValidate, other]

    :param classification: Alert classification value
    :param determination: Alert determination value
    :raises IntegrationError: If combination is invalid with detailed explanation
    """
    if not classification or not determination:
        return  # Both must be provided to validate

    if classification not in VALID_COMBINATIONS:
        raise IntegrationError(
            "Invalid classification '{}'. Must be one of: {}".format(
                classification, list(VALID_COMBINATIONS.keys())
            )
        )

    if determination not in VALID_COMBINATIONS[classification]:
        raise IntegrationError(
            "Invalid determination '{}' for classification '{}'. "
            "Valid determinations for {}: {}".format(
                determination, classification, classification,
                VALID_COMBINATIONS[classification]
            )
        )

def validate_alert_update_data(data):
    """
    Validate alert update data structure and field values before sending to Microsoft Graph API.

    :param data: Dictionary of alert fields to update
    :raises IntegrationError: If data is invalid with detailed explanation
    """
    if not isinstance(data, dict):
        raise IntegrationError("Alert data must be a JSON object (dictionary)")

    # Check for non-writable fields (excluding comments which are handled separately)
    invalid_fields = [f for f in data.keys() if f not in WRITABLE_FIELDS and f != "comments"]
    if invalid_fields:
        raise IntegrationError(
            "Invalid fields for alerts_v2 PATCH: {}. "
            "Writable fields are: {}".format(invalid_fields, WRITABLE_FIELDS)
        )

    # Validate status value
    if "status" in data and data["status"] not in VALID_STATUS:
        raise IntegrationError(
            "Invalid status '{}'. Must be one of: {}".format(
                data["status"], VALID_STATUS
            )
        )

    # Validate severity value
    if "severity" in data and data["severity"] not in VALID_SEVERITY:
        raise IntegrationError(
            "Invalid severity '{}'. Must be one of: {}".format(
                data["severity"], VALID_SEVERITY
            )
        )

    # Validate classification value
    if "classification" in data and data["classification"] not in VALID_CLASSIFICATION:
        raise IntegrationError(
            "Invalid classification '{}'. Must be one of: {}".format(
                data["classification"], VALID_CLASSIFICATION
            )
        )

    # Validate determination value
    if "determination" in data and data["determination"] not in VALID_DETERMINATION:
        raise IntegrationError(
            "Invalid determination '{}'. Must be one of: {}".format(
                data["determination"], VALID_DETERMINATION
            )
        )

    # Validate assignedTo format (basic UPN check)
    if "assignedTo" in data and data["assignedTo"]:
        assignedto = data["assignedTo"].strip()
        if assignedto and "@" not in assignedto:
            raise IntegrationError(
                "Invalid assignedTo '{}'. Must be a valid User Principal Name (UPN) "
                "in the format user@domain.com".format(assignedto)
            )

    # Validate classification/determination compatibility if both are provided
    if "classification" in data and "determination" in data:
        validate_classification_determination(data["classification"], data["determination"])

def parse_graph_api_error(response):
    """
    Parse Microsoft Graph API error response and return user-friendly error message.

    :param response: Response object from requests library
    :return: Formatted error message string
    """
    try:
        error_data = response.json()
        if "error" in error_data:
            error = error_data["error"]
            message = error.get("message", "Unknown error")
            code = error.get("code", "Unknown")

            # Add additional context for common errors
            if "classification" in message.lower() or "determination" in message.lower():
                combos = "; ".join(
                    "{}: [{}]".format(c, ", ".join(d)) for c, d in VALID_COMBINATIONS.items()
                )
                message += ". Note: classification and determination must be compatible. " \
                           "Valid combinations - {}".format(combos)

            return "Microsoft Graph API Error [{}]: {}".format(code, message)
    except Exception as e:
        LOG.debug("Failed to parse Graph API error response: %s", str(e))

    return "Request failed with status {}: {}".format(response.status_code, response.text)

def connect_MSGraph(opts, reload=False):
    options = opts.get("fn_microsoft_security_graph", {})

    if not reload:
        # Validate required fields in app.config are set
        validate_fields(["microsoft_graph_token_url", "microsoft_graph_url", "tenant_id", "client_id", "client_secret"], options)

    return MSGraphHelper(options.get("microsoft_graph_token_url"),
                         options.get("microsoft_graph_url"),
                         options.get("tenant_id"),
                         options.get("client_id"),
                         options.get("client_secret"),
                         options.get("scope", DEFAULT_SCOPE),
                         RequestsCommon(opts, options).get_proxies())
