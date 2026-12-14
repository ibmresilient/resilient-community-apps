# Microsoft Security Graph Update Alert - Root Cause Analysis & Fixes

## Problem Statement
QA consistently reports issues with the `update_alert` workflow, primarily around request body validation and API errors. This document identifies root causes and proposes comprehensive fixes.

## Root Causes Identified

### 1. **No Classification/Determination Compatibility Validation**
**Issue**: The Microsoft Graph API requires specific classification/determination combinations, but the function doesn't validate these before sending the request.

**Valid Combinations** (per Microsoft Graph API):
- `falsePositive`: [malware, unwantedSoftware, other]
- `truePositive`: [apt, malware, securityPersonnel, multiStagedAttack, phishing, maliciousUserActivity, compromisedUser, confirmedUserActivity, lineOfBusinessApplication, other]
- `informationalExpectedActivity`: [securityTesting, securityPersonnel, confirmedUserActivity, lineOfBusinessApplication]

**Current Code**: No validation - sends whatever the user provides and fails at API level with cryptic error.

**Location**: `fn_microsoft_security_graph/components/funct_microsoft_security_graph_update_alert.py` lines 40-60

### 2. **Generic Error Messages**
**Issue**: When API calls fail, error messages are generic and don't help users understand what went wrong.

**Current Error Handling**:
```python
if response.status_code >= 300:
    LOG.error("PATCH request to alerts_v2/%s failed with status code %s: %s", 
              alert_id, response.status_code, response.text)
    raise FunctionError("Request failed with status code {}. Please check the LOG for details.".format(response.status_code))
```

**Problems**:
- Users must dig through logs to find actual error
- No parsing of Microsoft Graph error responses
- No actionable guidance on how to fix the issue

### 3. **Complex Comments Handling**
**Issue**: Comments are handled in a complex way that can fail silently or produce unexpected results.

**Current Logic**:
1. Get existing comments from previous GET call
2. Extract just the "comment" field from each
3. Append new comment if provided
4. Send all comments in PATCH body
5. Function then pops comments and POSTs only the last one separately

**Problems**:
- Relies on previous function result (`alert_details_for_update.content.comments`)
- If GET fails or returns unexpected structure, comments handling breaks
- The "send all then post last one" logic is confusing
- No validation that comments array is properly formatted

**Location**: Playbook pre-processing script in `data/pb_example_microsoft_security_graph_update_alert_pb.md` lines 70-85

### 4. **No Input Schema Validation**
**Issue**: The function accepts any JSON string in `microsoft_security_graph_alert_data` without validating structure or field types.

**Current Code**:
```python
try:
    data = json.loads(alert_data)
except (ValueError, TypeError) as e:
    raise FunctionError("microsoft_security_graph_alert_data needs to be valid JSON; {}".format(e))
```

**Problems**:
- Only validates JSON syntax, not content
- Doesn't check if fields are writable (alerts_v2 only supports: assignedTo, classification, determination, severity, status)
- Doesn't validate field value types (e.g., status must be string from specific enum)
- Users can send v1-only fields that are silently ignored or cause errors

### 5. **Inconsistent Error Handling Between PATCH and POST**
**Issue**: PATCH and POST (for comments) have different error handling, making debugging harder.

**Current Code**:
```python
# PATCH error
if response.status_code >= 300:
    LOG.error("PATCH request to alerts_v2/%s failed...")
    raise FunctionError("Request failed with status code {}...")

# POST comment error  
if comment_response.status_code >= 300:
    LOG.error("POST comment to alerts_v2/%s failed...")
    raise FunctionError("Posting comment failed with status code {}...")
```

**Problems**:
- Different error message formats
- No indication which operation failed in the result
- If PATCH succeeds but POST fails, alert is partially updated with no rollback

### 6. **Missing Field Value Validation**
**Issue**: No validation of field values against Microsoft Graph API constraints.

**Examples of Missing Validation**:
- `status`: Must be one of [new, inProgress, resolved, unknownFutureValue]
- `severity`: Must be one of [unknown, informational, low, medium, high, unknownFutureValue]
- `assignedTo`: Must be valid UPN format
- `classification`: Must be one of [unknown, falsePositive, truePositive, informationalExpectedActivity, unknownFutureValue]
- `determination`: Must be compatible with classification (see #1)

### 7. **Playbook Input Fields Not Constrained**
**Issue**: Playbook activation form uses text/select fields but doesn't enforce valid values.

**Current Fields** (from export.res):
- `microsoft_security_graph_alert_assignedto`: text (should validate UPN format)
- `microsoft_security_graph_alert_classification`: select (good, but need to verify options match API)
- `microsoft_security_graph_alert_determination`: select (good, but need to verify options match API)
- `microsoft_security_graph_alert_status`: select (good, but need to verify options match API)
- `microsoft_security_graph_alert_comment`: text (no length limit)

**Problems**:
- Text fields allow any input
- Select field options may not match current API enums
- No client-side validation before function call

## Proposed Fixes

### Fix 1: Add Classification/Determination Validation
**Priority**: HIGH
**Effort**: Medium

Add validation function in `ms_graph_helper.py`:

```python
VALID_COMBINATIONS = {
    "falsePositive": ["malware", "unwantedSoftware", "other"],
    "truePositive": ["apt", "malware", "securityPersonnel", "multiStagedAttack", 
                     "phishing", "maliciousUserActivity", "compromisedUser", 
                     "confirmedUserActivity", "lineOfBusinessApplication", "other"],
    "informationalExpectedActivity": ["securityTesting", "securityPersonnel", 
                                     "confirmedUserActivity", "lineOfBusinessApplication"]
}

def validate_classification_determination(classification, determination):
    """
    Validate that classification and determination are compatible.
    Raises IntegrationError with clear message if invalid.
    """
    if not classification or not determination:
        return  # Both must be provided to validate
    
    if classification not in VALID_COMBINATIONS:
        raise IntegrationError(
            f"Invalid classification '{classification}'. Must be one of: {list(VALID_COMBINATIONS.keys())}"
        )
    
    if determination not in VALID_COMBINATIONS[classification]:
        raise IntegrationError(
            f"Invalid determination '{determination}' for classification '{classification}'. "
            f"Valid determinations for {classification}: {VALID_COMBINATIONS[classification]}"
        )
```

Call this in `funct_microsoft_security_graph_update_alert.py` before PATCH:

```python
# Validate classification/determination compatibility if both provided
if "classification" in data and "determination" in data:
    from fn_microsoft_security_graph.lib.ms_graph_helper import validate_classification_determination
    validate_classification_determination(data["classification"], data["determination"])
```

### Fix 2: Improve Error Messages with API Response Parsing
**Priority**: HIGH
**Effort**: Low

Replace generic error handling with detailed parsing:

```python
def parse_graph_api_error(response):
    """Parse Microsoft Graph API error response and return user-friendly message."""
    try:
        error_data = response.json()
        if "error" in error_data:
            error = error_data["error"]
            message = error.get("message", "Unknown error")
            code = error.get("code", "Unknown")
            return f"Microsoft Graph API Error [{code}]: {message}"
    except:
        pass
    return f"Request failed with status {response.status_code}: {response.text}"

# Use in error handling:
if response.status_code >= 300:
    error_msg = parse_graph_api_error(response)
    LOG.error("PATCH request to alerts_v2/%s failed: %s", alert_id, error_msg)
    raise FunctionError(error_msg)
```

### Fix 3: Simplify Comments Handling
**Priority**: MEDIUM
**Effort**: Medium

**Option A**: Remove comments from PATCH body entirely, only use POST endpoint
- Simpler logic
- Clearer separation of concerns
- Matches API design (comments have dedicated endpoint)

**Option B**: Add validation and better error handling
- Validate comments structure before processing
- Add try/except around comment extraction
- Provide clear error if previous GET result is missing

**Recommendation**: Option A - align with API design

Updated function logic:
```python
# Remove comments from data before PATCH (they go to separate endpoint)
comments = data.pop("comments", [])

# PATCH the alert fields
if data:  # Only PATCH if there are fields to update
    response = self.ms_graph_helper.ms_graph_session.patch(...)
    # handle response
    
# POST new comments separately
comment_results = []
if comments:
    # Only post NEW comments (not all comments)
    for comment in comments:
        if isinstance(comment, dict) and "comment" in comment:
            comment_response = self.ms_graph_helper.ms_graph_session.post(...)
            # handle response
```

### Fix 4: Add Input Schema Validation
**Priority**: HIGH
**Effort**: Medium

Add validation function:

```python
WRITABLE_FIELDS = ["assignedTo", "classification", "determination", "severity", "status"]
VALID_STATUS = ["new", "inProgress", "resolved", "unknownFutureValue"]
VALID_SEVERITY = ["unknown", "informational", "low", "medium", "high", "unknownFutureValue"]
VALID_CLASSIFICATION = ["unknown", "falsePositive", "truePositive", 
                       "informationalExpectedActivity", "unknownFutureValue"]

def validate_alert_data(data):
    """Validate alert update data structure and values."""
    if not isinstance(data, dict):
        raise IntegrationError("Alert data must be a JSON object")
    
    # Check for non-writable fields
    invalid_fields = [f for f in data.keys() if f not in WRITABLE_FIELDS + ["comments"]]
    if invalid_fields:
        raise IntegrationError(
            f"Invalid fields for alerts_v2 PATCH: {invalid_fields}. "
            f"Writable fields: {WRITABLE_FIELDS}"
        )
    
    # Validate field values
    if "status" in data and data["status"] not in VALID_STATUS:
        raise IntegrationError(f"Invalid status '{data['status']}'. Must be one of: {VALID_STATUS}")
    
    if "severity" in data and data["severity"] not in VALID_SEVERITY:
        raise IntegrationError(f"Invalid severity '{data['severity']}'. Must be one of: {VALID_SEVERITY}")
    
    if "classification" in data and data["classification"] not in VALID_CLASSIFICATION:
        raise IntegrationError(f"Invalid classification '{data['classification']}'. Must be one of: {VALID_CLASSIFICATION}")
    
    # Validate assignedTo format (basic UPN check)
    if "assignedTo" in data and data["assignedTo"]:
        if "@" not in data["assignedTo"]:
            raise IntegrationError(f"Invalid assignedTo '{data['assignedTo']}'. Must be a valid UPN (user@domain.com)")
```

### Fix 5: Add Atomic Operation Tracking
**Priority**: MEDIUM
**Effort**: Low

Track which operations succeeded/failed:

```python
results = {
    "inputs": {...},
    "run_time": time() - start_time,
    "operations": {
        "patch": {"success": False, "error": None},
        "comments": {"success": False, "posted": 0, "error": None}
    },
    "content": {},
    "comments": [],
    "success": False
}

# After PATCH
results["operations"]["patch"]["success"] = True
results["content"] = patch_content

# After comment POST
results["operations"]["comments"]["success"] = True
results["operations"]["comments"]["posted"] = len(comment_results)
results["comments"] = comment_results

# Overall success only if all operations succeeded
results["success"] = (results["operations"]["patch"]["success"] and 
                     results["operations"]["comments"]["success"])
```

### Fix 6: Update Playbook Input Validation
**Priority**: MEDIUM
**Effort**: Low

Add validation in pre-processing script:

```python
import json
import re

inputs.microsoft_security_graph_alert_id = incident.properties.microsoft_security_graph_alert_id
data = {}

# Validate assignedTo format
if playbook.inputs.microsoft_security_graph_alert_assignedto:
    assignedto = playbook.inputs.microsoft_security_graph_alert_assignedto.strip()
    if assignedto and "@" not in assignedto:
        raise ValueError(f"Invalid assignedTo '{assignedto}'. Must be a valid UPN (user@domain.com)")
    data["assignedTo"] = assignedto

# Validate classification/determination compatibility
classification = playbook.inputs.microsoft_security_graph_alert_classification
determination = playbook.inputs.microsoft_security_graph_alert_determination

if classification and determination:
    valid_combos = {
        "falsePositive": ["malware", "unwantedSoftware", "other"],
        "truePositive": ["apt", "malware", "securityPersonnel", "multiStagedAttack", 
                        "phishing", "maliciousUserActivity", "compromisedUser", 
                        "confirmedUserActivity", "lineOfBusinessApplication", "other"],
        "informationalExpectedActivity": ["securityTesting", "securityPersonnel", 
                                         "confirmedUserActivity", "lineOfBusinessApplication"]
    }
    if determination not in valid_combos.get(classification, []):
        raise ValueError(
            f"Invalid combination: classification='{classification}', determination='{determination}'. "
            f"Valid determinations for {classification}: {valid_combos.get(classification, [])}"
        )

if classification:
    data["classification"] = classification
if determination:
    data["determination"] = determination

# Rest of the script...
```

### Fix 7: Add Comprehensive Unit Tests
**Priority**: HIGH
**Effort**: High

Add test cases for:
1. Valid classification/determination combinations
2. Invalid classification/determination combinations
3. Invalid field values (status, severity, etc.)
4. Non-writable fields
5. Malformed JSON
6. Empty data
7. Comments-only updates
8. PATCH success + POST failure
9. PATCH failure
10. API error response parsing

### Fix 8: Update Documentation
**Priority**: MEDIUM
**Effort**: Low

Update README.md with:
1. Clear explanation of classification/determination rules
2. List of valid values for all fields
3. Common error scenarios and solutions
4. Examples of valid update payloads

## Implementation Priority

1. **Phase 1 (Critical - Do First)**:
   - Fix 1: Classification/Determination validation
   - Fix 2: Better error messages
   - Fix 4: Input schema validation

2. **Phase 2 (Important - Do Next)**:
   - Fix 3: Simplify comments handling
   - Fix 5: Operation tracking
   - Fix 7: Comprehensive tests

3. **Phase 3 (Nice to Have)**:
   - Fix 6: Playbook validation
   - Fix 8: Documentation updates

## Testing Checklist

Before marking as complete, test:
- [ ] Valid update with all fields
- [ ] Valid update with only status
- [ ] Valid update with classification + determination
- [ ] Invalid classification/determination combo (should fail with clear error)
- [ ] Invalid status value (should fail with clear error)
- [ ] Invalid assignedTo format (should fail with clear error)
- [ ] Update with comments
- [ ] Update with only comments
- [ ] Empty update (no fields)
- [ ] Non-writable field (should fail with clear error)
- [ ] API returns 400 error (should show parsed error message)
- [ ] API returns 404 (alert not found)
- [ ] Network timeout

## Estimated Effort

- Analysis: 2 hours (DONE)
- Implementation: 8-12 hours
- Testing: 4-6 hours
- Documentation: 2 hours
- **Total: 16-22 hours**

## Success Criteria

1. QA can no longer submit invalid classification/determination combinations
2. Error messages clearly explain what went wrong and how to fix it
3. All validation happens before API call (fail fast)
4. Unit test coverage > 80%
5. Zero ambiguous error messages
6. Documentation includes all valid values and combinations
