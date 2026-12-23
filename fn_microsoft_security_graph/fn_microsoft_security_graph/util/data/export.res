{
  "action_order": [],
  "actions": [
    {
      "automations": [],
      "conditions": [
        {
          "evaluation_id": null,
          "field_name": "artifact.type",
          "method": "in",
          "type": null,
          "value": [
            "User Account",
            "Port"
          ]
        }
      ],
      "enabled": true,
      "export_key": "Example: Microsoft Security Graph Alert Search",
      "id": 230,
      "logic_type": "all",
      "message_destinations": [],
      "name": "Example: Microsoft Security Graph Alert Search",
      "object_type": "artifact",
      "tags": [],
      "timeout_seconds": 86400,
      "type": 1,
      "uuid": "3083eb0d-331d-4c98-b797-ba9a77e335fc",
      "view_items": [
        {
          "content": "bb3f1411-a132-4bbc-8f5e-eadafe253974",
          "element": "field_uuid",
          "field_type": "actioninvocation",
          "show_if": null,
          "show_link_header": false,
          "step_label": null
        },
        {
          "content": "3a91d62f-97e7-4d5a-b293-608598e1c9df",
          "element": "field_uuid",
          "field_type": "actioninvocation",
          "show_if": null,
          "show_link_header": false,
          "step_label": null
        }
      ],
      "workflows": [
        "example_microsoft_security_graph_alert_search"
      ]
    },
    {
      "automations": [],
      "conditions": [],
      "enabled": true,
      "export_key": "Example: Microsoft Security Graph Get Details",
      "id": 231,
      "logic_type": "all",
      "message_destinations": [],
      "name": "Example: Microsoft Security Graph Get Details",
      "object_type": "incident",
      "tags": [],
      "timeout_seconds": 86400,
      "type": 1,
      "uuid": "6a22b40e-0bc1-419d-86a6-4081764f990a",
      "view_items": [],
      "workflows": [
        "example_microsoft_security_graph_get_alert_details"
      ]
    },
    {
      "automations": [],
      "conditions": [
        {
          "evaluation_id": null,
          "field_name": "incident.plan_status",
          "method": "changed_to",
          "type": null,
          "value": "Closed"
        },
        {
          "evaluation_id": null,
          "field_name": "incident.properties.microsoft_security_graph_alert_id",
          "method": "has_a_value",
          "type": null,
          "value": null
        }
      ],
      "enabled": true,
      "export_key": "Example: Microsoft Security Graph Resolve Alert",
      "id": 232,
      "logic_type": "all",
      "message_destinations": [],
      "name": "Example: Microsoft Security Graph Resolve Alert",
      "object_type": "incident",
      "tags": [],
      "timeout_seconds": 86400,
      "type": 0,
      "uuid": "6bf70434-b578-4602-b660-a4bc832ca003",
      "view_items": [],
      "workflows": [
        "example_microsoft_security_graph_resolve_alert"
      ]
    },
    {
      "automations": [],
      "conditions": [],
      "enabled": true,
      "export_key": "Example: Microsoft Security Graph Update Alert",
      "id": 233,
      "logic_type": "all",
      "message_destinations": [],
      "name": "Example: Microsoft Security Graph Update Alert",
      "object_type": "incident",
      "tags": [],
      "timeout_seconds": 86400,
      "type": 1,
      "uuid": "063cb165-3c81-476f-986f-f935b15d7353",
      "view_items": [
        {
          "content": "d95846bd-96cd-45ab-a9cb-5a8b96fadd4d",
          "element": "field_uuid",
          "field_type": "actioninvocation",
          "show_if": null,
          "show_link_header": false,
          "step_label": null
        },
        {
          "content": "b5c3ab85-9f50-451e-9e6a-9756a2dfa6b0",
          "element": "field_uuid",
          "field_type": "actioninvocation",
          "show_if": null,
          "show_link_header": false,
          "step_label": null
        },
        {
          "content": "d87413dd-1edf-45a3-8f4e-31fb0b042637",
          "element": "field_uuid",
          "field_type": "actioninvocation",
          "show_if": null,
          "show_link_header": false,
          "step_label": null
        },
        {
          "content": "7f8ebeae-2c30-4e54-80ce-1be5caecccab",
          "element": "field_uuid",
          "field_type": "actioninvocation",
          "show_if": null,
          "show_link_header": false,
          "step_label": null
        },
        {
          "content": "52b4c770-c8b2-4055-98be-9e40750cfa46",
          "element": "field_uuid",
          "field_type": "actioninvocation",
          "show_if": null,
          "show_link_header": false,
          "step_label": null
        }
      ],
      "workflows": [
        "example_microsoft_security_graph_update_alert"
      ]
    }
  ],
  "apps": [],
  "automatic_tasks": [],
  "case_matching_profiles": [],
  "connectors": null,
  "export_date": 1793118844960,
  "export_format_version": 2,
  "export_notes": null,
  "export_type": null,
  "fields": [
    {
      "allow_default_value": false,
      "blank_option": false,
      "calculated": false,
      "changeable": true,
      "chosen": false,
      "default_chosen_by_server": false,
      "deprecated": false,
      "export_key": "__function/microsoft_security_graph_alert_id",
      "hide_notification": false,
      "id": 772,
      "input_type": "text",
      "internal": false,
      "is_tracked": false,
      "json_example": null,
      "json_schema": null,
      "name": "microsoft_security_graph_alert_id",
      "operation_perms": {},
      "operations": [],
      "placeholder": "",
      "prefix": null,
      "read_only": false,
      "required": "always",
      "rich_text": false,
      "tags": [],
      "templates": [],
      "text": "microsoft_security_graph_alert_id",
      "tooltip": "ID of an alert.",
      "type_id": 11,
      "uuid": "a1841f3c-c510-42d7-9a46-d638fb71a979",
      "values": []
    },
    {
      "allow_default_value": false,
      "blank_option": false,
      "calculated": false,
      "changeable": true,
      "chosen": false,
      "default_chosen_by_server": false,
      "deprecated": false,
      "export_key": "__function/microsoft_security_graph_alert_search_query",
      "hide_notification": false,
      "id": 773,
      "input_type": "text",
      "internal": false,
      "is_tracked": false,
      "json_example": null,
      "json_schema": null,
      "name": "microsoft_security_graph_alert_search_query",
      "operation_perms": {},
      "operations": [],
      "placeholder": "filter=assignedTo eq \u0027analyst@m365x594651.onmicrosoft.com\u0027 and severity eq \u0027high\u0027",
      "prefix": null,
      "read_only": false,
      "rich_text": false,
      "tags": [],
      "templates": [],
      "text": "microsoft_security_graph_alert_search_query",
      "tooltip": "String to filter alert search results on",
      "type_id": 11,
      "uuid": "d2012512-9b9e-4a4f-8ed2-b5376c12d578",
      "values": []
    },
    {
      "allow_default_value": false,
      "blank_option": false,
      "calculated": false,
      "changeable": true,
      "chosen": false,
      "default_chosen_by_server": false,
      "deprecated": false,
      "export_key": "__function/microsoft_security_graph_alert_data",
      "hide_notification": false,
      "id": 774,
      "input_type": "textarea",
      "internal": false,
      "is_tracked": false,
      "json_example": null,
      "json_schema": null,
      "name": "microsoft_security_graph_alert_data",
      "operation_perms": {},
      "operations": [],
      "placeholder": "",
      "prefix": null,
      "read_only": false,
      "required": "always",
      "rich_text": false,
      "tags": [],
      "templates": [
        {
          "id": 36,
          "name": "Assign and Set Status",
          "template": {
            "content": "{\n    \"assignedTo\": \"analyst@contoso.com\",\n    \"status\": \"inProgress\"\n}",
            "format": "text"
          },
          "uuid": "396050eb-8673-4d7a-8993-f846c63de289"
        },
        {
          "id": 37,
          "name": "Resolve Alert",
          "template": {
            "content": "{\"status\": \"resolved\"}",
            "format": "text"
          },
          "uuid": "4ee72efc-cd80-4334-baa0-7db72a22d41f"
        }
      ],
      "text": "microsoft_security_graph_alert_data",
      "tooltip": "JSON string of alert fields to update. Writable fields: assignedTo, classification, determination, severity, status, comments. Note: classification and determination must be compatible \u2014 falsePositive: [notMalicious, notEnoughDataToValidate, other]; informationalExpectedActivity: [securityTesting, confirmedActivity, lineOfBusinessApplication, other]; truePositive: [multiStagedAttack, malware, maliciousUserActivity, unwantedSoftware, phishing, compromisedAccount, other].",
      "type_id": 11,
      "uuid": "f25d5a0f-7f3a-4615-b7e3-41358e2989b4",
      "values": []
    },
    {
      "allow_default_value": false,
      "blank_option": false,
      "calculated": false,
      "changeable": true,
      "chosen": false,
      "default_chosen_by_server": false,
      "deprecated": false,
      "export_key": "actioninvocation/microsoft_security_graph_alert_comment",
      "hide_notification": false,
      "id": 1037,
      "input_type": "text",
      "internal": false,
      "is_tracked": false,
      "json_example": null,
      "json_schema": null,
      "name": "microsoft_security_graph_alert_comment",
      "operation_perms": {},
      "operations": [],
      "placeholder": "",
      "prefix": "properties",
      "read_only": false,
      "rich_text": false,
      "tags": [],
      "templates": [],
      "text": "Microsoft Security Graph Alert comment",
      "tooltip": "",
      "type_id": 6,
      "uuid": "b5c3ab85-9f50-451e-9e6a-9756a2dfa6b0",
      "values": []
    },
    {
      "allow_default_value": false,
      "blank_option": false,
      "calculated": false,
      "changeable": true,
      "chosen": false,
      "default_chosen_by_server": false,
      "deprecated": false,
      "export_key": "actioninvocation/microsoft_security_graph_query_start_datetime",
      "hide_notification": false,
      "id": 1038,
      "input_type": "datetimepicker",
      "internal": false,
      "is_tracked": false,
      "json_example": null,
      "json_schema": null,
      "name": "microsoft_security_graph_query_start_datetime",
      "operation_perms": {},
      "operations": [],
      "placeholder": "",
      "prefix": "properties",
      "read_only": false,
      "rich_text": false,
      "tags": [],
      "templates": [],
      "text": "Microsoft Security Graph Query Start DateTime",
      "tooltip": "",
      "type_id": 6,
      "uuid": "bb3f1411-a132-4bbc-8f5e-eadafe253974",
      "values": []
    },
    {
      "allow_default_value": false,
      "blank_option": false,
      "calculated": false,
      "changeable": true,
      "chosen": false,
      "default_chosen_by_server": false,
      "deprecated": false,
      "export_key": "actioninvocation/microsoft_security_graph_alert_status",
      "hide_notification": false,
      "id": 1039,
      "input_type": "select",
      "internal": false,
      "is_tracked": false,
      "json_example": null,
      "json_schema": null,
      "name": "microsoft_security_graph_alert_status",
      "operation_perms": {},
      "operations": [],
      "placeholder": "",
      "prefix": "properties",
      "read_only": false,
      "rich_text": false,
      "tags": [],
      "templates": [],
      "text": "Microsoft Security Graph Alert status",
      "tooltip": "",
      "type_id": 6,
      "uuid": "d87413dd-1edf-45a3-8f4e-31fb0b042637",
      "values": [
        {
          "default": true,
          "enabled": true,
          "hidden": false,
          "label": "new",
          "properties": null,
          "uuid": "935515e8-cafa-4a6e-a3e9-5a0a835ff195",
          "value": 36301
        },
        {
          "default": false,
          "enabled": true,
          "hidden": false,
          "label": "inProgress",
          "properties": null,
          "uuid": "738d7832-b259-4bfc-96da-264c7af2b60f",
          "value": 36351
        },
        {
          "default": false,
          "enabled": true,
          "hidden": false,
          "label": "resolved",
          "properties": null,
          "uuid": "e7571c0a-d1cd-4df5-9df5-a8386818bb20",
          "value": 36401
        },
        {
          "default": false,
          "enabled": false,
          "hidden": false,
          "label": "unknownFutureValue",
          "properties": null,
          "uuid": "c0df21b6-36cf-4f01-9849-a701cf7550ec",
          "value": 36451
        }
      ]
    },
    {
      "allow_default_value": false,
      "blank_option": false,
      "calculated": false,
      "changeable": true,
      "chosen": false,
      "default_chosen_by_server": false,
      "deprecated": false,
      "export_key": "actioninvocation/microsoft_security_graph_alert_assignedto",
      "hide_notification": false,
      "id": 1040,
      "input_type": "text",
      "internal": false,
      "is_tracked": false,
      "json_example": null,
      "json_schema": null,
      "name": "microsoft_security_graph_alert_assignedto",
      "operation_perms": {},
      "operations": [],
      "placeholder": "",
      "prefix": "properties",
      "read_only": false,
      "rich_text": false,
      "tags": [],
      "templates": [],
      "text": "Microsoft Security Graph Alert assignedTo",
      "tooltip": "",
      "type_id": 6,
      "uuid": "d95846bd-96cd-45ab-a9cb-5a8b96fadd4d",
      "values": []
    },
    {
      "allow_default_value": false,
      "blank_option": false,
      "calculated": false,
      "changeable": true,
      "chosen": false,
      "default_chosen_by_server": false,
      "deprecated": false,
      "export_key": "actioninvocation/microsoft_security_graph_query_end_datetime",
      "hide_notification": false,
      "id": 1041,
      "input_type": "datetimepicker",
      "internal": false,
      "is_tracked": false,
      "json_example": null,
      "json_schema": null,
      "name": "microsoft_security_graph_query_end_datetime",
      "operation_perms": {},
      "operations": [],
      "placeholder": "",
      "prefix": "properties",
      "read_only": false,
      "rich_text": false,
      "tags": [],
      "templates": [],
      "text": "Microsoft Security Graph Query End DateTime",
      "tooltip": "",
      "type_id": 6,
      "uuid": "3a91d62f-97e7-4d5a-b293-608598e1c9df",
      "values": []
    },
    {
      "allow_default_value": false,
      "blank_option": true,
      "calculated": false,
      "changeable": true,
      "chosen": false,
      "default_chosen_by_server": false,
      "deprecated": false,
      "export_key": "actioninvocation/microsoft_security_graph_alert_classification",
      "hide_notification": false,
      "id": 1042,
      "input_type": "select",
      "internal": false,
      "is_tracked": false,
      "json_example": null,
      "json_schema": null,
      "name": "microsoft_security_graph_alert_classification",
      "operation_perms": {},
      "operations": [],
      "placeholder": "",
      "prefix": "properties",
      "read_only": false,
      "rich_text": false,
      "tags": [],
      "templates": [],
      "text": "Microsoft Security Graph Alert classification",
      "tooltip": "",
      "type_id": 6,
      "uuid": "52b4c770-c8b2-4055-98be-9e40750cfa46",
      "values": [
        {
          "default": false,
          "enabled": true,
          "hidden": false,
          "label": "falsePositive",
          "properties": null,
          "uuid": "d113c531-cfb2-4935-a3e7-bda1cc4900dc",
          "value": 36551
        },
        {
          "default": false,
          "enabled": true,
          "hidden": false,
          "label": "truePositive",
          "properties": null,
          "uuid": "c380fb6c-a1b3-4bd1-abc2-360fb09d1a10",
          "value": 36601
        },
        {
          "default": false,
          "enabled": true,
          "hidden": false,
          "label": "informationalExpectedActivity",
          "properties": null,
          "uuid": "7910f2ff-ae90-495a-89e4-d6e07e5467ee",
          "value": 36651
        }
      ]
    },
    {
      "allow_default_value": false,
      "blank_option": false,
      "calculated": false,
      "changeable": true,
      "chosen": false,
      "default_chosen_by_server": false,
      "deprecated": false,
      "export_key": "actioninvocation/microsoft_security_graph_alert_determination",
      "hide_notification": false,
      "id": 1043,
      "input_type": "select",
      "internal": false,
      "is_tracked": false,
      "json_example": null,
      "json_schema": null,
      "name": "microsoft_security_graph_alert_determination",
      "operation_perms": {},
      "operations": [],
      "placeholder": "",
      "prefix": "properties",
      "read_only": false,
      "rich_text": false,
      "short_text": "",
      "tags": [],
      "templates": [],
      "text": "Microsoft Security Graph Alert determination",
      "tooltip": "",
      "type_id": 6,
      "uuid": "7f8ebeae-2c30-4e54-80ce-1be5caecccab",
      "values": [
        {
          "default": false,
          "enabled": true,
          "hidden": false,
          "label": "malware",
          "properties": null,
          "uuid": "f52e26f0-384f-4229-b678-edfef72f5634",
          "value": 36851
        },
        {
          "default": false,
          "enabled": true,
          "hidden": false,
          "label": "securityTesting",
          "properties": null,
          "uuid": "cda653d4-408b-489c-8170-ef3eb91e0d77",
          "value": 36951
        },
        {
          "default": false,
          "enabled": true,
          "hidden": false,
          "label": "unwantedSoftware",
          "properties": null,
          "uuid": "e5070832-8c7a-4476-bbc2-29d827a73e09",
          "value": 37001
        },
        {
          "default": false,
          "enabled": true,
          "hidden": false,
          "label": "other",
          "properties": null,
          "uuid": "8128ac4c-f41f-4f0f-8aab-3c74206c4428",
          "value": 37051
        },
        {
          "default": false,
          "enabled": true,
          "hidden": false,
          "label": "multiStagedAttack",
          "properties": null,
          "uuid": "2ccbe25b-0c6b-407d-bbb1-049aace2d036",
          "value": 37101
        },
        {
          "default": false,
          "enabled": true,
          "hidden": false,
          "label": "compromisedAccount",
          "properties": null,
          "uuid": "ced72af8-5cc2-4f89-baca-6d7d539ccb1c",
          "value": 37151
        },
        {
          "default": false,
          "enabled": true,
          "hidden": false,
          "label": "phishing",
          "properties": null,
          "uuid": "b033c677-3497-4346-b59d-4155201794ec",
          "value": 37201
        },
        {
          "default": false,
          "enabled": true,
          "hidden": false,
          "label": "maliciousUserActivity",
          "properties": null,
          "uuid": "c1e8177b-1bc6-4109-bb18-d7bd04988385",
          "value": 37251
        },
        {
          "default": false,
          "enabled": true,
          "hidden": false,
          "label": "notMalicious",
          "properties": null,
          "uuid": "edbc0e6c-d79f-484e-8431-4e9a15e6a86f",
          "value": 37301
        },
        {
          "default": false,
          "enabled": true,
          "hidden": false,
          "label": "notEnoughDataToValidate",
          "properties": null,
          "uuid": "55fb08ee-5752-4990-93dd-7fc61bebc57b",
          "value": 37351
        },
        {
          "default": false,
          "enabled": true,
          "hidden": false,
          "label": "confirmedActivity",
          "properties": null,
          "uuid": "c5339bb5-0ea3-44ed-87d0-6d313bcfece0",
          "value": 37401
        },
        {
          "default": false,
          "enabled": true,
          "hidden": false,
          "label": "lineOfBusinessApplication",
          "properties": null,
          "uuid": "eaa04887-1282-4186-a1d2-db2c0b8b97b4",
          "value": 37451
        }
      ]
    },
    {
      "allow_default_value": false,
      "blank_option": false,
      "calculated": false,
      "changeable": true,
      "chosen": false,
      "default_chosen_by_server": false,
      "deprecated": false,
      "export_key": "incident/microsoft_security_graph_alert_id",
      "hide_notification": false,
      "id": 383,
      "input_type": "text",
      "internal": false,
      "is_tracked": false,
      "json_example": null,
      "json_schema": null,
      "name": "microsoft_security_graph_alert_id",
      "operation_perms": {},
      "operations": [],
      "placeholder": "Field for Microsoft Security Graph Alert ID",
      "prefix": "properties",
      "read_only": false,
      "rich_text": false,
      "tags": [],
      "templates": [],
      "text": "Microsoft Security Graph Alert ID",
      "tooltip": "ID of an alert from Microsoft Security Graph",
      "type_id": 0,
      "uuid": "bcc7f2c6-7f1f-4bb7-8e25-3586fe611afc",
      "values": []
    },
    {
      "export_key": "incident/internal_customizations_field",
      "id": 0,
      "input_type": "text",
      "internal": true,
      "name": "internal_customizations_field",
      "read_only": true,
      "text": "Customizations Field (internal)",
      "type_id": 0,
      "uuid": "bfeec2d4-3770-11e8-ad39-4a0004044aa1"
    }
  ],
  "functions": [
    {
      "created_date": 1791991887226,
      "description": {
        "content": "Search across Microsoft Security Graph for alerts which match the corresponding search filters.",
        "format": "text"
      },
      "destination_handle": "microsoft_security_graph_message_destination",
      "display_name": "Microsoft Security Graph Alert Search",
      "export_key": "microsoft_security_graph_alert_search",
      "id": 129,
      "last_modified_by": {
        "display_name": "Resilient Sysadmin",
        "id": 1,
        "name": "admin@co3sys.com",
        "type": "user"
      },
      "last_modified_time": 1791991887226,
      "name": "microsoft_security_graph_alert_search",
      "output_description": {
        "content": null,
        "format": "text"
      },
      "output_json_example": "{\"inputs\": {\"microsoft_security_graph_alert_search_query\": \"filter=status eq \u0027new\u0027 and severity eq \u0027high\u0027\"}, \"run_time\": 0.375, \"content\": {\"@odata.context\": \"https://graph.microsoft.com/v1.0/$metadata#security/alerts_v2\", \"value\": [{\"id\": \"da637551227677560813_-961444813\", \"providerAlertId\": \"da637551227677560813_-961444813\", \"incidentId\": \"28282\", \"status\": \"new\", \"severity\": \"high\", \"classification\": \"unknown\", \"determination\": \"unknown\", \"serviceSource\": \"microsoftDefenderForEndpoint\", \"detectionSource\": \"antivirus\", \"detectorId\": \"e0da400f-affd-43ef-b1d5-afc2eb6f2756\", \"tenantId\": \"b3c1b5fc-828c-45fa-a1e1-10d74f6d6e9c\", \"title\": \"Suspicious execution of hidden file\", \"description\": \"A hidden file has been launched. This activity could indicate a compromised host.\", \"recommendedActions\": \"Collect artifacts and determine scope\", \"category\": \"DefenseEvasion\", \"assignedTo\": null, \"alertWebUrl\": \"https://security.microsoft.com/alerts/da637551227677560813_-961444813\", \"incidentWebUrl\": \"https://security.microsoft.com/incidents/28282\", \"actorDisplayName\": null, \"threatDisplayName\": null, \"threatFamilyName\": null, \"mitreTechniques\": [\"T1564.001\"], \"createdDateTime\": \"2024-04-27T12:19:27.721Z\", \"lastUpdateDateTime\": \"2024-05-02T14:19:01.326Z\", \"resolvedDateTime\": null, \"firstActivityDateTime\": \"2024-04-26T07:45:50.116Z\", \"lastActivityDateTime\": \"2024-05-02T07:56:58.222Z\", \"comments\": [], \"evidence\": [{\"@odata.type\": \"#microsoft.graph.security.deviceEvidence\", \"createdDateTime\": \"2024-04-27T12:19:27.721Z\", \"verdict\": \"unknown\", \"remediationStatus\": \"none\", \"remediationStatusDetails\": null, \"firstSeenDateTime\": \"2024-04-12T07:28:32.432Z\", \"mdeDeviceId\": \"sample-device-id-1234567890abcdef\", \"azureAdDeviceId\": null, \"deviceDnsName\": \"sample-host\", \"osPlatform\": \"Windows10\", \"osBuild\": 22424, \"version\": \"Other\"}]}]}, \"success\": true}",
      "output_json_schema": "{\"$schema\": \"http://json-schema.org/draft-06/schema\", \"type\": \"object\", \"properties\": {\"inputs\": {\"type\": \"object\", \"properties\": {\"microsoft_security_graph_alert_search_query\": {\"type\": \"string\"}}}, \"run_time\": {\"type\": \"number\"}, \"content\": {\"type\": \"object\", \"properties\": {\"@odata.context\": {\"type\": \"string\"}, \"value\": {\"type\": \"array\"}}}, \"success\": {\"type\": \"boolean\"}}}",
      "tags": [],
      "uuid": "c966466f-bc96-484a-b38b-f68e5f480327",
      "version": 0,
      "view_items": [
        {
          "content": "d2012512-9b9e-4a4f-8ed2-b5376c12d578",
          "element": "field_uuid",
          "field_type": "__function",
          "show_if": null,
          "show_link_header": false,
          "step_label": null
        }
      ],
      "workflows": [
        {
          "actions": [],
          "description": null,
          "name": "Example: Microsoft Security Graph Alert Search",
          "object_type": "artifact",
          "programmatic_name": "example_microsoft_security_graph_alert_search",
          "tags": [],
          "uuid": null,
          "workflow_id": 210
        }
      ]
    },
    {
      "created_date": 1792595686857,
      "description": {
        "content": "Get all comments for an alert from the Microsoft Security Graph API.",
        "format": "text"
      },
      "destination_handle": "microsoft_security_graph_message_destination",
      "display_name": "Microsoft Security Graph Get Alert Comments",
      "export_key": "microsoft_security_graph_get_alert_comments",
      "id": 147,
      "last_modified_by": {
        "display_name": "Resilient Sysadmin",
        "id": 1,
        "name": "admin@co3sys.com",
        "type": "user"
      },
      "last_modified_time": 1792595686857,
      "name": "microsoft_security_graph_get_alert_comments",
      "output_description": {
        "content": null,
        "format": "text"
      },
      "output_json_example": "{\"inputs\": {\"microsoft_security_graph_alert_id\": \"da637727919412649530_-883158861\"}, \"run_time\": 0.4321234226226807, \"content\": [{\"comment\": \"Investigating the affected endpoint.\", \"createdByDisplayName\": \"analyst@contoso.com\", \"createdDateTime\": \"2024-01-15T10:00:00Z\"}, {\"comment\": \"Escalated to tier 2.\", \"createdByDisplayName\": \"lead@contoso.com\", \"createdDateTime\": \"2024-01-15T12:30:00Z\"}], \"success\": true}",
      "output_json_schema": "{\"$schema\": \"http://json-schema.org/draft-06/schema\", \"type\": \"object\", \"properties\": {\"inputs\": {\"type\": \"object\", \"properties\": {\"microsoft_security_graph_alert_id\": {\"type\": \"string\"}}}, \"run_time\": {\"type\": \"number\"}, \"content\": {\"type\": \"array\", \"items\": {\"type\": \"object\", \"properties\": {\"comment\": {\"type\": \"string\"}, \"createdByDisplayName\": {\"type\": \"string\"}, \"createdDateTime\": {\"type\": \"string\"}}}}, \"success\": {\"type\": \"boolean\"}}}",
      "tags": [],
      "uuid": "3fdd7dea-444f-4116-86c4-67f0579066de",
      "version": 0,
      "view_items": [
        {
          "content": "a1841f3c-c510-42d7-9a46-d638fb71a979",
          "element": "field_uuid",
          "field_type": "__function",
          "show_if": null,
          "show_link_header": false,
          "step_label": null
        }
      ],
      "workflows": []
    },
    {
      "created_date": 1791991887904,
      "description": {
        "content": "Get the details of an alert from the Microsoft Security Graph API.",
        "format": "text"
      },
      "destination_handle": "microsoft_security_graph_message_destination",
      "display_name": "Microsoft Security Graph Get Alert Details",
      "export_key": "microsoft_security_graph_get_alert_details",
      "id": 131,
      "last_modified_by": {
        "display_name": "Resilient Sysadmin",
        "id": 1,
        "name": "admin@co3sys.com",
        "type": "user"
      },
      "last_modified_time": 1791991887904,
      "name": "microsoft_security_graph_get_alert_details",
      "output_description": {
        "content": null,
        "format": "text"
      },
      "output_json_example": "{\"inputs\": {\"microsoft_security_graph_alert_id\": \"da637551227677560813_-961444813\"}, \"run_time\": 0.412, \"content\": {\"@odata.context\": \"https://graph.microsoft.com/v1.0/$metadata#security/alerts_v2/$entity\", \"id\": \"da637551227677560813_-961444813\", \"providerAlertId\": \"da637551227677560813_-961444813\", \"incidentId\": \"28282\", \"status\": \"new\", \"severity\": \"high\", \"classification\": \"unknown\", \"determination\": \"unknown\", \"serviceSource\": \"microsoftDefenderForEndpoint\", \"detectionSource\": \"antivirus\", \"detectorId\": \"e0da400f-affd-43ef-b1d5-afc2eb6f2756\", \"tenantId\": \"b3c1b5fc-828c-45fa-a1e1-10d74f6d6e9c\", \"title\": \"Suspicious execution of hidden file\", \"description\": \"A hidden file has been launched. This activity could indicate a compromised host.\", \"recommendedActions\": \"Collect artifacts and determine scope\", \"category\": \"DefenseEvasion\", \"assignedTo\": null, \"alertWebUrl\": \"https://security.microsoft.com/alerts/da637551227677560813_-961444813\", \"incidentWebUrl\": \"https://security.microsoft.com/incidents/28282\", \"actorDisplayName\": null, \"threatDisplayName\": null, \"threatFamilyName\": null, \"mitreTechniques\": [\"T1564.001\"], \"createdDateTime\": \"2024-04-27T12:19:27.721Z\", \"lastUpdateDateTime\": \"2024-05-02T14:19:01.326Z\", \"resolvedDateTime\": null, \"firstActivityDateTime\": \"2024-04-26T07:45:50.116Z\", \"lastActivityDateTime\": \"2024-05-02T07:56:58.222Z\", \"comments\": [], \"evidence\": [{\"@odata.type\": \"#microsoft.graph.security.deviceEvidence\", \"createdDateTime\": \"2024-04-27T12:19:27.721Z\", \"verdict\": \"unknown\", \"remediationStatus\": \"none\", \"remediationStatusDetails\": null, \"firstSeenDateTime\": \"2024-04-12T07:28:32.432Z\", \"mdeDeviceId\": \"sample-device-id-1234567890abcdef\", \"azureAdDeviceId\": null, \"deviceDnsName\": \"sample-host\", \"osPlatform\": \"Windows10\", \"osBuild\": 22424, \"version\": \"Other\"}]}, \"success\": true}",
      "output_json_schema": "{\"$schema\": \"http://json-schema.org/draft-06/schema\", \"type\": \"object\", \"properties\": {\"inputs\": {\"type\": \"object\", \"properties\": {\"microsoft_security_graph_alert_id\": {\"type\": \"string\"}}}, \"run_time\": {\"type\": \"number\"}, \"content\": {\"type\": \"object\", \"properties\": {\"@odata.context\": {\"type\": \"string\"}, \"id\": {\"type\": \"string\"}, \"providerAlertId\": {\"type\": \"string\"}, \"incidentId\": {\"type\": \"string\"}, \"status\": {\"type\": \"string\"}, \"severity\": {\"type\": \"string\"}, \"classification\": {\"type\": \"string\"}, \"determination\": {\"type\": \"string\"}, \"serviceSource\": {\"type\": \"string\"}, \"detectionSource\": {\"type\": \"string\"}, \"detectorId\": {\"type\": \"string\"}, \"tenantId\": {\"type\": \"string\"}, \"title\": {\"type\": \"string\"}, \"description\": {\"type\": \"string\"}, \"recommendedActions\": {\"type\": \"string\"}, \"category\": {\"type\": \"string\"}, \"assignedTo\": {}, \"alertWebUrl\": {\"type\": \"string\"}, \"incidentWebUrl\": {\"type\": \"string\"}, \"actorDisplayName\": {}, \"threatDisplayName\": {}, \"threatFamilyName\": {}, \"mitreTechniques\": {\"type\": \"array\"}, \"createdDateTime\": {\"type\": \"string\"}, \"lastUpdateDateTime\": {\"type\": \"string\"}, \"resolvedDateTime\": {}, \"firstActivityDateTime\": {\"type\": \"string\"}, \"lastActivityDateTime\": {\"type\": \"string\"}, \"comments\": {\"type\": \"array\"}, \"evidence\": {\"type\": \"array\"}}}, \"success\": {\"type\": \"boolean\"}}}",
      "tags": [],
      "uuid": "c0476b6d-9d57-4a98-b74a-a867bdb3f039",
      "version": 0,
      "view_items": [
        {
          "content": "a1841f3c-c510-42d7-9a46-d638fb71a979",
          "element": "field_uuid",
          "field_type": "__function",
          "show_if": null,
          "show_link_header": false,
          "step_label": null
        }
      ],
      "workflows": [
        {
          "actions": [],
          "description": null,
          "name": "Example: Microsoft Security Graph Get Alert Details",
          "object_type": "incident",
          "programmatic_name": "example_microsoft_security_graph_get_alert_details",
          "tags": [],
          "uuid": null,
          "workflow_id": 211
        },
        {
          "actions": [],
          "description": null,
          "name": "Example: Microsoft Security Graph Resolve Alert",
          "object_type": "incident",
          "programmatic_name": "example_microsoft_security_graph_resolve_alert",
          "tags": [],
          "uuid": null,
          "workflow_id": 213
        },
        {
          "actions": [],
          "description": null,
          "name": "Example: Microsoft Security Graph Update Alert",
          "object_type": "incident",
          "programmatic_name": "example_microsoft_security_graph_update_alert",
          "tags": [],
          "uuid": null,
          "workflow_id": 212
        }
      ]
    },
    {
      "created_date": 1791991888249,
      "description": {
        "content": "Update an alert in the Microsoft Security Graph (alerts_v2 API). Writable fields: assignedTo, classification, determination, severity, status. Note: classification and determination must be compatible. Valid combinations \u2014 falsePositive: [notMalicious, notEnoughDataToValidate, other]; informationalExpectedActivity: [securityTesting, confirmedActivity, lineOfBusinessApplication, other]; truePositive: [multiStagedAttack, malware, maliciousUserActivity, unwantedSoftware, phishing, compromisedAccount, other].",
        "format": "text"
      },
      "destination_handle": "microsoft_security_graph_message_destination",
      "display_name": "Microsoft Security Graph Update Alert",
      "export_key": "microsoft_security_graph_update_alert",
      "id": 132,
      "last_modified_by": {
        "display_name": "Resilient Sysadmin",
        "id": 1,
        "name": "admin@co3sys.com",
        "type": "user"
      },
      "last_modified_time": 1793118129430,
      "name": "microsoft_security_graph_update_alert",
      "output_description": {
        "content": null,
        "format": "text"
      },
      "output_json_example": "{\"inputs\": {\"microsoft_security_graph_alert_id\": \"da637551227677560813_-961444813\", \"microsoft_security_graph_alert_data\": \"{\\\"assignedTo\\\": \\\"analyst@contoso.com\\\", \\\"status\\\": \\\"inProgress\\\", \\\"severity\\\": \\\"high\\\", \\\"comments\\\": [{\\\"comment\\\": \\\"Investigating suspicious file execution.\\\"}]}\"}, \"run_time\": 0.457, \"operations\": {\"patch\": {\"success\": true, \"error\": null}, \"comments\": {\"success\": true, \"posted\": 1, \"errors\": []}}, \"content\": {\"@odata.context\": \"https://graph.microsoft.com/v1.0/$metadata#security/alerts_v2/$entity\", \"id\": \"da637551227677560813_-961444813\", \"providerAlertId\": \"da637551227677560813_-961444813\", \"incidentId\": \"28282\", \"status\": \"inProgress\", \"severity\": \"high\", \"classification\": \"unknown\", \"determination\": \"unknown\", \"serviceSource\": \"microsoftDefenderForEndpoint\", \"detectionSource\": \"antivirus\", \"detectorId\": \"e0da400f-affd-43ef-b1d5-afc2eb6f2756\", \"tenantId\": \"b3c1b5fc-828c-45fa-a1e1-10d74f6d6e9c\", \"title\": \"Suspicious execution of hidden file\", \"description\": \"A hidden file has been launched. This activity could indicate a compromised host.\", \"category\": \"DefenseEvasion\", \"assignedTo\": \"analyst@contoso.com\", \"alertWebUrl\": \"https://security.microsoft.com/alerts/da637551227677560813_-961444813\", \"incidentWebUrl\": \"https://security.microsoft.com/incidents/28282\", \"createdDateTime\": \"2024-04-27T12:19:27.721Z\", \"lastUpdateDateTime\": \"2024-05-02T14:19:01.326Z\", \"resolvedDateTime\": null, \"comments\": [], \"evidence\": []}, \"comments\": [{\"comment\": \"Investigating suspicious file execution.\", \"createdByDisplayName\": \"analyst@contoso.com\", \"createdDateTime\": \"2024-05-02T14:19:01.326Z\"}], \"success\": true}",
      "output_json_schema": "{\"$schema\": \"http://json-schema.org/draft-06/schema\", \"type\": \"object\", \"properties\": {\"inputs\": {\"type\": \"object\", \"properties\": {\"microsoft_security_graph_alert_id\": {\"type\": \"string\"}, \"microsoft_security_graph_alert_data\": {\"type\": \"string\"}}}, \"run_time\": {\"type\": \"number\"}, \"operations\": {\"type\": \"object\", \"properties\": {\"patch\": {\"type\": \"object\", \"properties\": {\"success\": {\"type\": \"boolean\"}, \"error\": {}}}, \"comments\": {\"type\": \"object\", \"properties\": {\"success\": {\"type\": \"boolean\"}, \"posted\": {\"type\": \"number\"}, \"errors\": {\"type\": \"array\"}}}}}, \"content\": {\"type\": \"object\", \"properties\": {\"@odata.context\": {\"type\": \"string\"}, \"id\": {\"type\": \"string\"}, \"providerAlertId\": {\"type\": \"string\"}, \"incidentId\": {\"type\": \"string\"}, \"status\": {\"type\": \"string\"}, \"severity\": {\"type\": \"string\"}, \"classification\": {\"type\": \"string\"}, \"determination\": {\"type\": \"string\"}, \"serviceSource\": {\"type\": \"string\"}, \"detectionSource\": {\"type\": \"string\"}, \"detectorId\": {\"type\": \"string\"}, \"tenantId\": {\"type\": \"string\"}, \"title\": {\"type\": \"string\"}, \"description\": {\"type\": \"string\"}, \"category\": {\"type\": \"string\"}, \"assignedTo\": {\"type\": \"string\"}, \"alertWebUrl\": {\"type\": \"string\"}, \"incidentWebUrl\": {\"type\": \"string\"}, \"createdDateTime\": {\"type\": \"string\"}, \"lastUpdateDateTime\": {\"type\": \"string\"}, \"resolvedDateTime\": {}, \"comments\": {\"type\": \"array\"}, \"evidence\": {\"type\": \"array\"}}}, \"comments\": {\"type\": \"array\"}, \"success\": {\"type\": \"boolean\"}}}",
      "tags": [],
      "uuid": "8e675085-820e-4e5a-983a-3943b558ba26",
      "version": 2,
      "view_items": [
        {
          "content": "a1841f3c-c510-42d7-9a46-d638fb71a979",
          "element": "field_uuid",
          "field_type": "__function",
          "show_if": null,
          "show_link_header": false,
          "step_label": null
        },
        {
          "content": "f25d5a0f-7f3a-4615-b7e3-41358e2989b4",
          "element": "field_uuid",
          "field_type": "__function",
          "show_if": null,
          "show_link_header": false,
          "step_label": null
        }
      ],
      "workflows": [
        {
          "actions": [],
          "description": null,
          "name": "Example: Microsoft Security Graph Resolve Alert",
          "object_type": "incident",
          "programmatic_name": "example_microsoft_security_graph_resolve_alert",
          "tags": [],
          "uuid": null,
          "workflow_id": 213
        },
        {
          "actions": [],
          "description": null,
          "name": "Example: Microsoft Security Graph Update Alert",
          "object_type": "incident",
          "programmatic_name": "example_microsoft_security_graph_update_alert",
          "tags": [],
          "uuid": null,
          "workflow_id": 212
        }
      ]
    }
  ],
  "geos": null,
  "groups": null,
  "id": 53,
  "inbound_destinations": [],
  "inbound_mailboxes": null,
  "incident_artifact_types": [],
  "incident_types": [
    {
      "create_date": 1793118843050,
      "description": "Customization Packages (internal)",
      "enabled": false,
      "export_key": "Customization Packages (internal)",
      "hidden": false,
      "id": 0,
      "name": "Customization Packages (internal)",
      "parent_id": null,
      "system": false,
      "update_date": 1793118843050,
      "uuid": "bfeec2d4-3770-11e8-ad39-4a0004044aa0"
    }
  ],
  "layouts": [],
  "locale": null,
  "message_destinations": [
    {
      "api_keys": [
        "84c40c00-2064-4eee-8706-7bd18cdab1d6"
      ],
      "destination_type": 0,
      "expect_ack": true,
      "export_key": "microsoft_security_graph_message_destination",
      "name": "Microsoft Security Graph Message Destination",
      "programmatic_name": "microsoft_security_graph_message_destination",
      "tags": [],
      "users": [],
      "uuid": "45af4afe-7ac1-41ed-a5bc-cbda9824bb27"
    }
  ],
  "notifications": null,
  "overrides": null,
  "phases": [],
  "playbooks": [
    {
      "activation_type": "manual",
      "content": {
        "content_version": 2,
        "xml": "\u003c?xml version=\"1.0\" encoding=\"UTF-8\" standalone=\"no\"?\u003e\u003cdefinitions xmlns=\"http://www.omg.org/spec/BPMN/20100524/MODEL\" xmlns:bpmndi=\"http://www.omg.org/spec/BPMN/20100524/DI\" xmlns:omgdc=\"http://www.omg.org/spec/DD/20100524/DC\" xmlns:omgdi=\"http://www.omg.org/spec/DD/20100524/DI\" xmlns:resilient=\"http://resilient.ibm.com/bpmn\" xmlns:xsd=\"http://www.w3.org/2001/XMLSchema\" xmlns:xsi=\"http://www.w3.org/2001/XMLSchema-instance\" targetNamespace=\"http://www.camunda.org/test\"\u003e\u003cprocess id=\"playbook_0bf07383_4127_4d5b_a79d_0bdcb1614c7d\" isExecutable=\"true\" name=\"playbook_0bf07383_4127_4d5b_a79d_0bdcb1614c7d\"\u003e\u003cdocumentation/\u003e\u003cstartEvent id=\"StartEvent_155asxm\"\u003e\u003coutgoing\u003eFlow_0\u003c/outgoing\u003e\u003c/startEvent\u003e\u003cserviceTask id=\"Node_1\" name=\"Microsoft Security Graph Alert Search\" resilient:type=\"function\"\u003e\u003cextensionElements\u003e\u003cresilient:function uuid=\"c966466f-bc96-484a-b38b-f68e5f480327\"\u003e{\"inputs\":{},\"post_processing_script\":\"\",\"post_processing_script_language\":\"python3\",\"pre_processing_script\":\"from datetime import datetime\\n\\nsearch = \\\"filter=\\\"\\nconjunction = False\\n\\nif playbook.inputs.microsoft_security_graph_query_start_datetime:\\n    start_ts = int(playbook.inputs.microsoft_security_graph_query_start_datetime) / 1000\\n    start = datetime.fromtimestamp(start_ts)\\n    search += \\\"createdDateTime%20ge%20{}\\\".format(start.isoformat())\\n    conjunction = True\\n\\nif playbook.inputs.microsoft_security_graph_query_end_datetime:\\n    end_ts = int(playbook.inputs.microsoft_security_graph_query_end_datetime) / 1000\\n    end = datetime.fromtimestamp(end_ts)\\n    if conjunction:\\n        search += \\\"%20and%20\\\"\\n    search += \\\"createdDateTime%20le%20{}\\\".format(end.isoformat())\\n    conjunction = True\\n\\n# Note: alerts_v2 does not support userStates OData filters (v1 field removed).\\n# For User Account artifacts, filter by assignedTo instead.\\nif artifact.type == \\\"User Account\\\":\\n    artifact_filter = \\\"assignedTo%20eq%20\u0027{}\u0027\\\".format(artifact.value)\\n    if conjunction:\\n        search += \\\"%20and%20\\\"\\n    search += artifact_filter\\n\\ninputs.microsoft_security_graph_alert_search_query = search\\n\",\"pre_processing_script_language\":\"python3\",\"result_name\":\"alert_search_results\"}\u003c/resilient:function\u003e\u003c/extensionElements\u003e\u003cincoming\u003eFlow_0\u003c/incoming\u003e\u003coutgoing\u003eFlow_1\u003c/outgoing\u003e\u003c/serviceTask\u003e\u003cendEvent id=\"EndPoint_final\" resilient:documentation=\"End point\"\u003e\u003cincoming\u003eFlow_2\u003c/incoming\u003e\u003c/endEvent\u003e\u003csequenceFlow id=\"Flow_0\" sourceRef=\"StartEvent_155asxm\" targetRef=\"Node_1\"/\u003e\u003csequenceFlow id=\"Flow_1\" sourceRef=\"Node_1\" targetRef=\"ScriptTask_2\"/\u003e\u003cscriptTask id=\"ScriptTask_2\" name=\"Alert Search post process\"\u003e\u003cextensionElements\u003e\u003cresilient:script uuid=\"3913654e-34c0-4a08-a325-e83d56a602f5\"/\u003e\u003c/extensionElements\u003e\u003cincoming\u003eFlow_1\u003c/incoming\u003e\u003coutgoing\u003eFlow_2\u003c/outgoing\u003e\u003cscript\u003escript\u003c/script\u003e\u003c/scriptTask\u003e\u003csequenceFlow id=\"Flow_2\" sourceRef=\"ScriptTask_2\" targetRef=\"EndPoint_final\"/\u003e\u003c/process\u003e\u003cbpmndi:BPMNDiagram id=\"BPMNDiagram_1\"\u003e\u003cbpmndi:BPMNPlane bpmnElement=\"playbook_635b9f03_3c1e_4abc_bce1_8c4f349123d4\" id=\"BPMNPlane_1\"\u003e\u003cbpmndi:BPMNEdge bpmnElement=\"Flow_0\" id=\"Flow_0_di\"\u003e\u003comgdi:waypoint x=\"1050\" y=\"146\"/\u003e\u003comgdi:waypoint x=\"1050\" y=\"208\"/\u003e\u003c/bpmndi:BPMNEdge\u003e\u003cbpmndi:BPMNEdge bpmnElement=\"Flow_1\" id=\"Flow_1_di\"\u003e\u003comgdi:waypoint x=\"1050\" y=\"260\"/\u003e\u003comgdi:waypoint x=\"1050\" y=\"322\"/\u003e\u003c/bpmndi:BPMNEdge\u003e\u003cbpmndi:BPMNShape bpmnElement=\"StartEvent_155asxm\" id=\"StartEvent_155asxm_di\"\u003e\u003comgdc:Bounds height=\"52\" width=\"187.083\" x=\"956\" y=\"94\"/\u003e\u003cbpmndi:BPMNLabel\u003e\u003comgdc:Bounds height=\"0\" width=\"90\" x=\"616\" y=\"100\"/\u003e\u003c/bpmndi:BPMNLabel\u003e\u003c/bpmndi:BPMNShape\u003e\u003cbpmndi:BPMNShape bpmnElement=\"Node_1\" id=\"Node_1_di\"\u003e\u003comgdc:Bounds height=\"84\" width=\"196\" x=\"952\" y=\"208\"/\u003e\u003c/bpmndi:BPMNShape\u003e\u003cbpmndi:BPMNShape bpmnElement=\"EndPoint_final\" id=\"EndPoint_final_di\"\u003e\u003comgdc:Bounds height=\"52\" width=\"132.15\" x=\"984\" y=\"434\"/\u003e\u003c/bpmndi:BPMNShape\u003e\u003cbpmndi:BPMNShape bpmnElement=\"ScriptTask_2\" id=\"ScriptTask_2_di\"\u003e\u003comgdc:Bounds height=\"84\" width=\"196\" x=\"952\" y=\"322\"/\u003e\u003c/bpmndi:BPMNShape\u003e\u003cbpmndi:BPMNEdge bpmnElement=\"Flow_2\" id=\"Flow_2_di\"\u003e\u003comgdi:waypoint x=\"1050\" y=\"406\"/\u003e\u003comgdi:waypoint x=\"1050\" y=\"434\"/\u003e\u003c/bpmndi:BPMNEdge\u003e\u003c/bpmndi:BPMNPlane\u003e\u003c/bpmndi:BPMNDiagram\u003e\u003c/definitions\u003e"
      },
      "create_date": 1791991893935,
      "creator_principal": {
        "display_name": "Resilient Sysadmin",
        "id": 1,
        "name": "admin@co3sys.com",
        "type": "user"
      },
      "deployment_id": "playbook_0bf07383_4127_4d5b_a79d_0bdcb1614c7d",
      "description": {
        "content": "Search across Microsoft Security Graph for alerts matching the corresponding filters.",
        "format": "text"
      },
      "display_name": "Example: Microsoft Security Graph Alert Search (PB)",
      "export_key": "example_microsoft_security_graph_alert_search_pb",
      "field_type_handle": "playbook_0bf07383_4127_4d5b_a79d_0bdcb1614c7d",
      "fields_type": {
        "actions": [],
        "display_name": "Example: Microsoft Security Graph Alert Search (PB)",
        "export_key": "playbook_0bf07383_4127_4d5b_a79d_0bdcb1614c7d",
        "fields": {
          "microsoft_security_graph_query_end_datetime": {
            "allow_default_value": false,
            "blank_option": false,
            "calculated": false,
            "changeable": true,
            "chosen": false,
            "default_chosen_by_server": false,
            "deprecated": false,
            "export_key": "playbook_0bf07383_4127_4d5b_a79d_0bdcb1614c7d/microsoft_security_graph_query_end_datetime",
            "hide_notification": false,
            "id": 931,
            "input_type": "datetimepicker",
            "internal": false,
            "is_tracked": false,
            "json_example": null,
            "json_schema": null,
            "name": "microsoft_security_graph_query_end_datetime",
            "operation_perms": {},
            "operations": [],
            "prefix": null,
            "read_only": false,
            "rich_text": false,
            "tags": [],
            "templates": [],
            "text": "Microsoft Security Graph Query End DateTime",
            "type_id": 1099,
            "uuid": "151a48ce-479d-4d55-836f-cdcfcf736537",
            "values": []
          },
          "microsoft_security_graph_query_start_datetime": {
            "allow_default_value": false,
            "blank_option": false,
            "calculated": false,
            "changeable": true,
            "chosen": false,
            "default_chosen_by_server": false,
            "deprecated": false,
            "export_key": "playbook_0bf07383_4127_4d5b_a79d_0bdcb1614c7d/microsoft_security_graph_query_start_datetime",
            "hide_notification": false,
            "id": 932,
            "input_type": "datetimepicker",
            "internal": false,
            "is_tracked": false,
            "json_example": null,
            "json_schema": null,
            "name": "microsoft_security_graph_query_start_datetime",
            "operation_perms": {},
            "operations": [],
            "prefix": null,
            "read_only": false,
            "rich_text": false,
            "tags": [],
            "templates": [],
            "text": "Microsoft Security Graph Query Start DateTime",
            "type_id": 1099,
            "uuid": "6e7a496d-5d04-4647-a7cb-67a273a02f95",
            "values": []
          }
        },
        "for_actions": false,
        "for_custom_fields": false,
        "for_notifications": false,
        "for_workflows": false,
        "id": null,
        "parent_types": [
          "__playbook"
        ],
        "properties": {
          "can_create": false,
          "can_destroy": false,
          "for_who": []
        },
        "scripts": [],
        "tags": [],
        "type_id": 28,
        "type_name": "playbook_0bf07383_4127_4d5b_a79d_0bdcb1614c7d",
        "uuid": "71f5d006-8732-405b-bea9-3c31809319f6"
      },
      "id": 92,
      "is_deleted": false,
      "is_locked": false,
      "last_modified_principal": {
        "display_name": "Resilient Sysadmin",
        "id": 1,
        "name": "admin@co3sys.com",
        "type": "user"
      },
      "last_modified_time": 1791991895706,
      "local_scripts": [],
      "manual_settings": {
        "activation_conditions": {
          "conditions": [],
          "logic_type": "all"
        },
        "view_items": [
          {
            "content": "6e7a496d-5d04-4647-a7cb-67a273a02f95",
            "element": "field_uuid",
            "field_type": "playbook_0bf07383_4127_4d5b_a79d_0bdcb1614c7d",
            "show_if": null,
            "show_link_header": false,
            "step_label": null
          },
          {
            "content": "151a48ce-479d-4d55-836f-cdcfcf736537",
            "element": "field_uuid",
            "field_type": "playbook_0bf07383_4127_4d5b_a79d_0bdcb1614c7d",
            "show_if": null,
            "show_link_header": false,
            "step_label": null
          }
        ]
      },
      "name": "example_microsoft_security_graph_alert_search_pb",
      "object_type": "artifact",
      "playbook_change_log_info": {
        "change_log_id": 231,
        "change_log_items": [],
        "change_number": 5,
        "change_number_prefix": "01d836b1-1786-4559-9b34-2085d93ba32d",
        "create_date": 1791991895117,
        "modified_principal": {
          "display_name": "Resilient Sysadmin",
          "id": 1,
          "name": "admin@co3sys.com",
          "type": "user"
        }
      },
      "status": "enabled",
      "tag": {
        "display_name": "Playbook_0bf07383-4127-4d5b-a79d-0bdcb1614c7d",
        "id": 104,
        "name": "playbook_0bf07383_4127_4d5b_a79d_0bdcb1614c7d",
        "type": "playbook",
        "uuid": "99ce7d22-69d1-436b-bd29-9eb66e0da850"
      },
      "tags": [],
      "type": "default",
      "uuid": "0bf07383-4127-4d5b-a79d-0bdcb1614c7d",
      "version": 4
    },
    {
      "activation_type": "manual",
      "content": {
        "content_version": 2,
        "xml": "\u003c?xml version=\"1.0\" encoding=\"UTF-8\" standalone=\"no\"?\u003e\u003cdefinitions xmlns=\"http://www.omg.org/spec/BPMN/20100524/MODEL\" xmlns:bpmndi=\"http://www.omg.org/spec/BPMN/20100524/DI\" xmlns:omgdc=\"http://www.omg.org/spec/DD/20100524/DC\" xmlns:omgdi=\"http://www.omg.org/spec/DD/20100524/DI\" xmlns:resilient=\"http://resilient.ibm.com/bpmn\" xmlns:xsd=\"http://www.w3.org/2001/XMLSchema\" xmlns:xsi=\"http://www.w3.org/2001/XMLSchema-instance\" targetNamespace=\"http://www.camunda.org/test\"\u003e\u003cprocess id=\"playbook_2b76a9bf_48c6_4085_8d5b_1e54d09a9636\" isExecutable=\"true\" name=\"playbook_2b76a9bf_48c6_4085_8d5b_1e54d09a9636\"\u003e\u003cdocumentation/\u003e\u003cstartEvent id=\"StartEvent_155asxm\"\u003e\u003coutgoing\u003eFlow_1\u003c/outgoing\u003e\u003c/startEvent\u003e\u003cserviceTask id=\"ServiceTask_1\" name=\"Microsoft Security Graph Get Alert Details\" resilient:type=\"function\"\u003e\u003cextensionElements\u003e\u003cresilient:function uuid=\"c0476b6d-9d57-4a98-b74a-a867bdb3f039\"\u003e{\"inputs\":{},\"post_processing_script_language\":\"python3\",\"pre_processing_script\":\"inputs.microsoft_security_graph_alert_id = incident.properties.microsoft_security_graph_alert_id\",\"pre_processing_script_language\":\"python3\",\"result_name\":\"convert_json_to_rich_text\"}\u003c/resilient:function\u003e\u003c/extensionElements\u003e\u003cincoming\u003eFlow_1\u003c/incoming\u003e\u003coutgoing\u003eFlow_2\u003c/outgoing\u003e\u003c/serviceTask\u003e\u003cscriptTask id=\"ScriptTask_2\" name=\"Get Alert Details post-process\"\u003e\u003cextensionElements\u003e\u003cresilient:script uuid=\"e55da561-c216-4a2b-9082-4741de5b4df5\"/\u003e\u003c/extensionElements\u003e\u003cincoming\u003eFlow_2\u003c/incoming\u003e\u003coutgoing\u003eFlow_3\u003c/outgoing\u003e\u003cscript\u003escript\u003c/script\u003e\u003c/scriptTask\u003e\u003cscriptTask id=\"ScriptTask_3\" name=\"Convert JSON to rich text\"\u003e\u003cextensionElements\u003e\u003cresilient:script uuid=\"f7276ff0-1770-4058-9e89-40ee79c6e41b\"/\u003e\u003c/extensionElements\u003e\u003cincoming\u003eFlow_3\u003c/incoming\u003e\u003coutgoing\u003eFlow_4\u003c/outgoing\u003e\u003cscript\u003escript\u003c/script\u003e\u003c/scriptTask\u003e\u003cendEvent id=\"EndPoint_4\" resilient:documentation=\"End point\"\u003e\u003cincoming\u003eFlow_4\u003c/incoming\u003e\u003c/endEvent\u003e\u003csequenceFlow id=\"Flow_1\" sourceRef=\"StartEvent_155asxm\" targetRef=\"ServiceTask_1\"/\u003e\u003csequenceFlow id=\"Flow_2\" sourceRef=\"ServiceTask_1\" targetRef=\"ScriptTask_2\"/\u003e\u003csequenceFlow id=\"Flow_3\" sourceRef=\"ScriptTask_2\" targetRef=\"ScriptTask_3\"/\u003e\u003csequenceFlow id=\"Flow_4\" sourceRef=\"ScriptTask_3\" targetRef=\"EndPoint_4\"/\u003e\u003c/process\u003e\u003cbpmndi:BPMNDiagram id=\"BPMNDiagram_1\"\u003e\u003cbpmndi:BPMNPlane bpmnElement=\"playbook_2b76a9bf_48c6_4085_8d5b_1e54d09a9636\" id=\"BPMNPlane_1\"\u003e\u003cbpmndi:BPMNEdge bpmnElement=\"Flow_1\" id=\"Flow_1_di\"\u003e\u003comgdi:waypoint x=\"1050\" y=\"146\"/\u003e\u003comgdi:waypoint x=\"1050\" y=\"208\"/\u003e\u003c/bpmndi:BPMNEdge\u003e\u003cbpmndi:BPMNEdge bpmnElement=\"Flow_2\" id=\"Flow_2_di\"\u003e\u003comgdi:waypoint x=\"1050\" y=\"292\"/\u003e\u003comgdi:waypoint x=\"1050\" y=\"334\"/\u003e\u003c/bpmndi:BPMNEdge\u003e\u003cbpmndi:BPMNEdge bpmnElement=\"Flow_3\" id=\"Flow_3_di\"\u003e\u003comgdi:waypoint x=\"1050\" y=\"418\"/\u003e\u003comgdi:waypoint x=\"1050\" y=\"460\"/\u003e\u003c/bpmndi:BPMNEdge\u003e\u003cbpmndi:BPMNEdge bpmnElement=\"Flow_4\" id=\"Flow_4_di\"\u003e\u003comgdi:waypoint x=\"1050\" y=\"544\"/\u003e\u003comgdi:waypoint x=\"1050\" y=\"586\"/\u003e\u003c/bpmndi:BPMNEdge\u003e\u003cbpmndi:BPMNShape bpmnElement=\"StartEvent_155asxm\" id=\"StartEvent_155asxm_di\"\u003e\u003comgdc:Bounds height=\"52\" width=\"187.083\" x=\"956\" y=\"94\"/\u003e\u003cbpmndi:BPMNLabel\u003e\u003comgdc:Bounds height=\"0\" width=\"90\" x=\"616\" y=\"100\"/\u003e\u003c/bpmndi:BPMNLabel\u003e\u003c/bpmndi:BPMNShape\u003e\u003cbpmndi:BPMNShape bpmnElement=\"ServiceTask_1\" id=\"ServiceTask_1_di\"\u003e\u003comgdc:Bounds height=\"84\" width=\"196\" x=\"952\" y=\"208\"/\u003e\u003c/bpmndi:BPMNShape\u003e\u003cbpmndi:BPMNShape bpmnElement=\"ScriptTask_2\" id=\"ScriptTask_2_di\"\u003e\u003comgdc:Bounds height=\"84\" width=\"196\" x=\"952\" y=\"334\"/\u003e\u003c/bpmndi:BPMNShape\u003e\u003cbpmndi:BPMNShape bpmnElement=\"ScriptTask_3\" id=\"ScriptTask_3_di\"\u003e\u003comgdc:Bounds height=\"84\" width=\"196\" x=\"952\" y=\"460\"/\u003e\u003c/bpmndi:BPMNShape\u003e\u003cbpmndi:BPMNShape bpmnElement=\"EndPoint_4\" id=\"EndPoint_4_di\"\u003e\u003comgdc:Bounds height=\"52\" width=\"132.15\" x=\"984\" y=\"586\"/\u003e\u003c/bpmndi:BPMNShape\u003e\u003c/bpmndi:BPMNPlane\u003e\u003c/bpmndi:BPMNDiagram\u003e\u003c/definitions\u003e"
      },
      "create_date": 1791991895641,
      "creator_principal": {
        "display_name": "Resilient Sysadmin",
        "id": 1,
        "name": "admin@co3sys.com",
        "type": "user"
      },
      "deployment_id": "playbook_2b76a9bf_48c6_4085_8d5b_1e54d09a9636",
      "description": {
        "content": "Get the details of an alert from the Microsoft Security Graph API.",
        "format": "text"
      },
      "display_name": "Example: Microsoft Security Graph Get Alert Details (PB)",
      "export_key": "example_microsoft_security_graph_get_alert_details_pb",
      "field_type_handle": "playbook_2b76a9bf_48c6_4085_8d5b_1e54d09a9636",
      "fields_type": {
        "actions": [],
        "display_name": "Example: Microsoft Security Graph Get Alert Details (PB)",
        "export_key": "playbook_2b76a9bf_48c6_4085_8d5b_1e54d09a9636",
        "fields": {},
        "for_actions": false,
        "for_custom_fields": false,
        "for_notifications": false,
        "for_workflows": false,
        "id": null,
        "parent_types": [
          "__playbook"
        ],
        "properties": {
          "can_create": false,
          "can_destroy": false,
          "for_who": []
        },
        "scripts": [],
        "tags": [],
        "type_id": 28,
        "type_name": "playbook_2b76a9bf_48c6_4085_8d5b_1e54d09a9636",
        "uuid": "899988fc-78d3-497a-b48d-04045a587437"
      },
      "id": 93,
      "is_deleted": false,
      "is_locked": false,
      "last_modified_principal": {
        "display_name": "Resilient Sysadmin",
        "id": 1,
        "name": "admin@co3sys.com",
        "type": "user"
      },
      "last_modified_time": 1791991897299,
      "local_scripts": [],
      "manual_settings": {
        "activation_conditions": {
          "conditions": [
            {
              "evaluation_id": null,
              "field_name": "incident.properties.microsoft_security_graph_alert_id",
              "method": "has_a_value",
              "type": null,
              "value": null
            }
          ],
          "logic_type": "all"
        },
        "view_items": []
      },
      "name": "example_microsoft_security_graph_get_alert_details_pb",
      "object_type": "incident",
      "playbook_change_log_info": {
        "change_log_id": 232,
        "change_log_items": [],
        "change_number": 5,
        "change_number_prefix": "01d836b1-1786-4559-9b34-2085d93ba32d",
        "create_date": 1791991896695,
        "modified_principal": {
          "display_name": "Resilient Sysadmin",
          "id": 1,
          "name": "admin@co3sys.com",
          "type": "user"
        }
      },
      "status": "enabled",
      "tag": {
        "display_name": "Playbook_2b76a9bf-48c6-4085-8d5b-1e54d09a9636",
        "id": 105,
        "name": "playbook_2b76a9bf_48c6_4085_8d5b_1e54d09a9636",
        "type": "playbook",
        "uuid": "db585249-8822-4be2-af62-10504d8bb877"
      },
      "tags": [],
      "type": "default",
      "uuid": "2b76a9bf-48c6-4085-8d5b-1e54d09a9636",
      "version": 4
    },
    {
      "activation_type": "manual",
      "content": {
        "content_version": 2,
        "xml": "\u003c?xml version=\"1.0\" encoding=\"UTF-8\" standalone=\"no\"?\u003e\u003cdefinitions xmlns=\"http://www.omg.org/spec/BPMN/20100524/MODEL\" xmlns:bpmndi=\"http://www.omg.org/spec/BPMN/20100524/DI\" xmlns:omgdc=\"http://www.omg.org/spec/DD/20100524/DC\" xmlns:omgdi=\"http://www.omg.org/spec/DD/20100524/DI\" xmlns:resilient=\"http://resilient.ibm.com/bpmn\" xmlns:xsd=\"http://www.w3.org/2001/XMLSchema\" xmlns:xsi=\"http://www.w3.org/2001/XMLSchema-instance\" targetNamespace=\"http://www.camunda.org/test\"\u003e\u003cprocess id=\"playbook_a16745d8_ac4a_4bbe_9a76_3528a0b07eb8\" isExecutable=\"true\" name=\"playbook_a16745d8_ac4a_4bbe_9a76_3528a0b07eb8\"\u003e\u003cdocumentation/\u003e\u003cstartEvent id=\"StartEvent_155asxm\"\u003e\u003coutgoing\u003eFlow_0\u003c/outgoing\u003e\u003c/startEvent\u003e\u003cserviceTask id=\"Node_1\" name=\"Microsoft Security Graph Update Alert\" resilient:type=\"function\"\u003e\u003cextensionElements\u003e\u003cresilient:function uuid=\"8e675085-820e-4e5a-983a-3943b558ba26\"\u003e{\"inputs\":{},\"post_processing_script\":\"\",\"post_processing_script_language\":\"python3\",\"pre_processing_script\":\"import json\\ndata = {\\\"status\\\": \\\"resolved\\\"}\\ninputs.microsoft_security_graph_alert_data = json.dumps(data)\\ninputs.microsoft_security_graph_alert_id = incident.properties.microsoft_security_graph_alert_id\",\"pre_processing_script_language\":\"python3\",\"result_name\":\"resolve_result\"}\u003c/resilient:function\u003e\u003c/extensionElements\u003e\u003cincoming\u003eFlow_0\u003c/incoming\u003e\u003coutgoing\u003eFlow_1\u003c/outgoing\u003e\u003c/serviceTask\u003e\u003cendEvent id=\"EndPoint_final\" resilient:documentation=\"End point\"\u003e\u003cincoming\u003eFlow_3\u003c/incoming\u003e\u003c/endEvent\u003e\u003csequenceFlow id=\"Flow_0\" sourceRef=\"StartEvent_155asxm\" targetRef=\"Node_1\"/\u003e\u003csequenceFlow id=\"Flow_1\" sourceRef=\"Node_1\" targetRef=\"ScriptTask_2\"/\u003e\u003cscriptTask id=\"ScriptTask_2\" name=\"Resolve Alert post process\"\u003e\u003cextensionElements\u003e\u003cresilient:script uuid=\"a0c377d8-f88d-4384-89f1-87135fb9ebba\"/\u003e\u003c/extensionElements\u003e\u003cincoming\u003eFlow_1\u003c/incoming\u003e\u003coutgoing\u003eFlow_2\u003c/outgoing\u003e\u003cscript\u003escript\u003c/script\u003e\u003c/scriptTask\u003e\u003csequenceFlow id=\"Flow_2\" sourceRef=\"ScriptTask_2\" targetRef=\"ScriptTask_3\"/\u003e\u003cscriptTask id=\"ScriptTask_3\" name=\"Convert JSON to rich text\"\u003e\u003cextensionElements\u003e\u003cresilient:script uuid=\"f7276ff0-1770-4058-9e89-40ee79c6e41b\"/\u003e\u003c/extensionElements\u003e\u003cincoming\u003eFlow_2\u003c/incoming\u003e\u003coutgoing\u003eFlow_3\u003c/outgoing\u003e\u003cscript\u003escript\u003c/script\u003e\u003c/scriptTask\u003e\u003csequenceFlow id=\"Flow_3\" sourceRef=\"ScriptTask_3\" targetRef=\"EndPoint_final\"/\u003e\u003c/process\u003e\u003cbpmndi:BPMNDiagram id=\"BPMNDiagram_1\"\u003e\u003cbpmndi:BPMNPlane bpmnElement=\"playbook_335c1c5c_1203_4d99_a0cf_d2bbbc4034ad\" id=\"BPMNPlane_1\"\u003e\u003cbpmndi:BPMNEdge bpmnElement=\"Flow_0\" id=\"Flow_0_di\"\u003e\u003comgdi:waypoint x=\"1050\" y=\"146\"/\u003e\u003comgdi:waypoint x=\"1050\" y=\"208\"/\u003e\u003c/bpmndi:BPMNEdge\u003e\u003cbpmndi:BPMNEdge bpmnElement=\"Flow_1\" id=\"Flow_1_di\"\u003e\u003comgdi:waypoint x=\"1050\" y=\"260\"/\u003e\u003comgdi:waypoint x=\"1050\" y=\"322\"/\u003e\u003c/bpmndi:BPMNEdge\u003e\u003cbpmndi:BPMNShape bpmnElement=\"StartEvent_155asxm\" id=\"StartEvent_155asxm_di\"\u003e\u003comgdc:Bounds height=\"52\" width=\"187.083\" x=\"956\" y=\"94\"/\u003e\u003cbpmndi:BPMNLabel\u003e\u003comgdc:Bounds height=\"0\" width=\"90\" x=\"616\" y=\"100\"/\u003e\u003c/bpmndi:BPMNLabel\u003e\u003c/bpmndi:BPMNShape\u003e\u003cbpmndi:BPMNShape bpmnElement=\"Node_1\" id=\"Node_1_di\"\u003e\u003comgdc:Bounds height=\"84\" width=\"196\" x=\"952\" y=\"208\"/\u003e\u003c/bpmndi:BPMNShape\u003e\u003cbpmndi:BPMNShape bpmnElement=\"EndPoint_final\" id=\"EndPoint_final_di\"\u003e\u003comgdc:Bounds height=\"52\" width=\"132.15\" x=\"984\" y=\"546\"/\u003e\u003c/bpmndi:BPMNShape\u003e\u003cbpmndi:BPMNShape bpmnElement=\"ScriptTask_2\" id=\"ScriptTask_2_di\"\u003e\u003comgdc:Bounds height=\"84\" width=\"196\" x=\"952\" y=\"322\"/\u003e\u003c/bpmndi:BPMNShape\u003e\u003cbpmndi:BPMNEdge bpmnElement=\"Flow_2\" id=\"Flow_2_di\"\u003e\u003comgdi:waypoint x=\"1050\" y=\"406\"/\u003e\u003comgdi:waypoint x=\"1050\" y=\"434\"/\u003e\u003c/bpmndi:BPMNEdge\u003e\u003cbpmndi:BPMNShape bpmnElement=\"ScriptTask_3\" id=\"ScriptTask_3_di\"\u003e\u003comgdc:Bounds height=\"84\" width=\"196\" x=\"952\" y=\"434\"/\u003e\u003c/bpmndi:BPMNShape\u003e\u003cbpmndi:BPMNEdge bpmnElement=\"Flow_3\" id=\"Flow_3_di\"\u003e\u003comgdi:waypoint x=\"1050\" y=\"518\"/\u003e\u003comgdi:waypoint x=\"1050\" y=\"546\"/\u003e\u003c/bpmndi:BPMNEdge\u003e\u003c/bpmndi:BPMNPlane\u003e\u003c/bpmndi:BPMNDiagram\u003e\u003c/definitions\u003e"
      },
      "create_date": 1791991897207,
      "creator_principal": {
        "display_name": "Resilient Sysadmin",
        "id": 1,
        "name": "admin@co3sys.com",
        "type": "user"
      },
      "deployment_id": "playbook_a16745d8_ac4a_4bbe_9a76_3528a0b07eb8",
      "description": {
        "content": "Resolve an alert in the Microsoft Security Graph by setting status to resolved.",
        "format": "text"
      },
      "display_name": "Example: Microsoft Security Graph Resolve Alert (PB)",
      "export_key": "example_microsoft_security_graph_resolve_alert_pb",
      "field_type_handle": "playbook_a16745d8_ac4a_4bbe_9a76_3528a0b07eb8",
      "fields_type": {
        "actions": [],
        "display_name": "Example: Microsoft Security Graph Resolve Alert (PB)",
        "export_key": "playbook_a16745d8_ac4a_4bbe_9a76_3528a0b07eb8",
        "fields": {},
        "for_actions": false,
        "for_custom_fields": false,
        "for_notifications": false,
        "for_workflows": false,
        "id": null,
        "parent_types": [
          "__playbook"
        ],
        "properties": {
          "can_create": false,
          "can_destroy": false,
          "for_who": []
        },
        "scripts": [],
        "tags": [],
        "type_id": 28,
        "type_name": "playbook_a16745d8_ac4a_4bbe_9a76_3528a0b07eb8",
        "uuid": "f7279921-84a8-4827-8bae-959a978b74ac"
      },
      "id": 94,
      "is_deleted": false,
      "is_locked": false,
      "last_modified_principal": {
        "display_name": "Resilient Sysadmin",
        "id": 1,
        "name": "admin@co3sys.com",
        "type": "user"
      },
      "last_modified_time": 1791991898404,
      "local_scripts": [],
      "manual_settings": {
        "activation_conditions": {
          "conditions": [
            {
              "evaluation_id": null,
              "field_name": "incident.properties.microsoft_security_graph_alert_id",
              "method": "has_a_value",
              "type": null,
              "value": null
            }
          ],
          "logic_type": "all"
        },
        "view_items": []
      },
      "name": "example_microsoft_security_graph_resolve_alert_pb",
      "object_type": "incident",
      "playbook_change_log_info": {
        "change_log_id": 233,
        "change_log_items": [],
        "change_number": 4,
        "change_number_prefix": "01d836b1-1786-4559-9b34-2085d93ba32d",
        "create_date": 1791991898024,
        "modified_principal": {
          "display_name": "Resilient Sysadmin",
          "id": 1,
          "name": "admin@co3sys.com",
          "type": "user"
        }
      },
      "status": "enabled",
      "tag": {
        "display_name": "Playbook_a16745d8-ac4a-4bbe-9a76-3528a0b07eb8",
        "id": 106,
        "name": "playbook_a16745d8_ac4a_4bbe_9a76_3528a0b07eb8",
        "type": "playbook",
        "uuid": "73583ed1-4b1e-47a2-b239-3495bb0de55a"
      },
      "tags": [],
      "type": "default",
      "uuid": "a16745d8-ac4a-4bbe-9a76-3528a0b07eb8",
      "version": 4
    },
    {
      "activation_type": "manual",
      "content": {
        "content_version": 3,
        "xml": "\u003c?xml version=\"1.0\" encoding=\"UTF-8\" standalone=\"no\"?\u003e\u003cdefinitions xmlns=\"http://www.omg.org/spec/BPMN/20100524/MODEL\" xmlns:bpmndi=\"http://www.omg.org/spec/BPMN/20100524/DI\" xmlns:omgdc=\"http://www.omg.org/spec/DD/20100524/DC\" xmlns:omgdi=\"http://www.omg.org/spec/DD/20100524/DI\" xmlns:resilient=\"http://resilient.ibm.com/bpmn\" xmlns:xsd=\"http://www.w3.org/2001/XMLSchema\" xmlns:xsi=\"http://www.w3.org/2001/XMLSchema-instance\" targetNamespace=\"http://www.camunda.org/test\"\u003e\u003cprocess id=\"playbook_c62728ca_476d_4d4b_9ef9_db11bcf737dd\" isExecutable=\"true\" name=\"playbook_c62728ca_476d_4d4b_9ef9_db11bcf737dd\"\u003e\u003cdocumentation/\u003e\u003cstartEvent id=\"StartEvent_155asxm\"\u003e\u003coutgoing\u003eFlow_0\u003c/outgoing\u003e\u003c/startEvent\u003e\u003cserviceTask id=\"Node_1\" name=\"Microsoft Security Graph Get Alert Details\" resilient:type=\"function\"\u003e\u003cextensionElements\u003e\u003cresilient:function uuid=\"c0476b6d-9d57-4a98-b74a-a867bdb3f039\"\u003e{\"inputs\":{},\"post_processing_script\":\"\",\"post_processing_script_language\":\"python3\",\"pre_processing_script\":\"inputs.microsoft_security_graph_alert_id = incident.properties.microsoft_security_graph_alert_id\",\"pre_processing_script_language\":\"python3\",\"result_name\":\"alert_details_for_update\"}\u003c/resilient:function\u003e\u003c/extensionElements\u003e\u003cincoming\u003eFlow_0\u003c/incoming\u003e\u003coutgoing\u003eFlow_1\u003c/outgoing\u003e\u003c/serviceTask\u003e\u003cserviceTask id=\"Node_2\" name=\"Microsoft Security Graph Update Alert\" resilient:type=\"function\"\u003e\u003cextensionElements\u003e\u003cresilient:function uuid=\"8e675085-820e-4e5a-983a-3943b558ba26\"\u003e{\"inputs\":{},\"post_processing_script\":\"\",\"post_processing_script_language\":\"python3\",\"pre_processing_script\":\"import json\\n\\n# alerts_v2 PATCH writable fields: assignedTo, classification, determination, severity, status.\\n# Note: classification and determination must be compatible.\\n# Valid combinations:\\n#   falsePositive: [notMalicious, notEnoughDataToValidate, other]\\n#   informationalExpectedActivity: [securityTesting, confirmedActivity,\\n#                                  lineOfBusinessApplication, other]\\n#   truePositive: [multiStagedAttack, malware, maliciousUserActivity, unwantedSoftware,\\n#                  phishing, compromisedAccount, other]\\ninputs.microsoft_security_graph_alert_id = incident.properties.microsoft_security_graph_alert_id\\ndata = {}\\n\\nif playbook.inputs.microsoft_security_graph_alert_assignedto:\\n    data[\\\"assignedTo\\\"] = playbook.inputs.microsoft_security_graph_alert_assignedto\\n\\nif playbook.inputs.microsoft_security_graph_alert_status:\\n    data[\\\"status\\\"] = playbook.inputs.microsoft_security_graph_alert_status\\n\\nif playbook.inputs.microsoft_security_graph_alert_determination:\\n    data[\\\"determination\\\"] = playbook.inputs.microsoft_security_graph_alert_determination\\n\\nif playbook.inputs.microsoft_security_graph_alert_classification:\\n    data[\\\"classification\\\"] = playbook.inputs.microsoft_security_graph_alert_classification\\n\\ncomment = playbook.inputs.microsoft_security_graph_alert_comment if playbook.inputs.microsoft_security_graph_alert_comment else \\\"\\\"\\nraw_comments = playbook.functions.results.alert_details_for_update.content.comments\\nall_comments = [{\\\"comment\\\": c[\\\"comment\\\"]} for c in raw_comments] if raw_comments else []\\nif comment:\\n    all_comments.append({\\\"comment\\\": comment})\\ndata[\\\"comments\\\"] = all_comments\\n\\ninputs.microsoft_security_graph_alert_data = json.dumps(data)\",\"pre_processing_script_language\":\"python3\",\"result_name\":\"update_result\"}\u003c/resilient:function\u003e\u003c/extensionElements\u003e\u003cincoming\u003eFlow_1\u003c/incoming\u003e\u003coutgoing\u003eFlow_2\u003c/outgoing\u003e\u003c/serviceTask\u003e\u003cendEvent id=\"EndPoint_final\" resilient:documentation=\"End point\"\u003e\u003cincoming\u003eFlow_4\u003c/incoming\u003e\u003c/endEvent\u003e\u003csequenceFlow id=\"Flow_0\" sourceRef=\"StartEvent_155asxm\" targetRef=\"Node_1\"/\u003e\u003csequenceFlow id=\"Flow_1\" sourceRef=\"Node_1\" targetRef=\"Node_2\"/\u003e\u003csequenceFlow id=\"Flow_2\" sourceRef=\"Node_2\" targetRef=\"ScriptTask_3\"/\u003e\u003cscriptTask id=\"ScriptTask_3\" name=\"Update Alert post process\"\u003e\u003cextensionElements\u003e\u003cresilient:script uuid=\"1cbc4593-a1e6-4f10-a5c9-738d2ae266e3\"/\u003e\u003c/extensionElements\u003e\u003cincoming\u003eFlow_2\u003c/incoming\u003e\u003coutgoing\u003eFlow_3\u003c/outgoing\u003e\u003cscript\u003escript\u003c/script\u003e\u003c/scriptTask\u003e\u003csequenceFlow id=\"Flow_3\" sourceRef=\"ScriptTask_3\" targetRef=\"ScriptTask_4\"/\u003e\u003cscriptTask id=\"ScriptTask_4\" name=\"Convert JSON to rich text\"\u003e\u003cextensionElements\u003e\u003cresilient:script uuid=\"f7276ff0-1770-4058-9e89-40ee79c6e41b\"/\u003e\u003c/extensionElements\u003e\u003cincoming\u003eFlow_3\u003c/incoming\u003e\u003coutgoing\u003eFlow_4\u003c/outgoing\u003e\u003cscript\u003escript\u003c/script\u003e\u003c/scriptTask\u003e\u003csequenceFlow id=\"Flow_4\" sourceRef=\"ScriptTask_4\" targetRef=\"EndPoint_final\"/\u003e\u003c/process\u003e\u003cbpmndi:BPMNDiagram id=\"BPMNDiagram_1\"\u003e\u003cbpmndi:BPMNPlane bpmnElement=\"playbook_758a1be4_059a_40e2_a4e2_bd35ae17101f\" id=\"BPMNPlane_1\"\u003e\u003cbpmndi:BPMNEdge bpmnElement=\"Flow_0\" id=\"Flow_0_di\"\u003e\u003comgdi:waypoint x=\"1050\" y=\"146\"/\u003e\u003comgdi:waypoint x=\"1050\" y=\"208\"/\u003e\u003c/bpmndi:BPMNEdge\u003e\u003cbpmndi:BPMNEdge bpmnElement=\"Flow_1\" id=\"Flow_1_di\"\u003e\u003comgdi:waypoint x=\"1050\" y=\"260\"/\u003e\u003comgdi:waypoint x=\"1050\" y=\"322\"/\u003e\u003c/bpmndi:BPMNEdge\u003e\u003cbpmndi:BPMNEdge bpmnElement=\"Flow_2\" id=\"Flow_2_di\"\u003e\u003comgdi:waypoint x=\"1050\" y=\"374\"/\u003e\u003comgdi:waypoint x=\"1050\" y=\"436\"/\u003e\u003c/bpmndi:BPMNEdge\u003e\u003cbpmndi:BPMNShape bpmnElement=\"StartEvent_155asxm\" id=\"StartEvent_155asxm_di\"\u003e\u003comgdc:Bounds height=\"52\" width=\"187.083\" x=\"956\" y=\"94\"/\u003e\u003cbpmndi:BPMNLabel\u003e\u003comgdc:Bounds height=\"0\" width=\"90\" x=\"616\" y=\"100\"/\u003e\u003c/bpmndi:BPMNLabel\u003e\u003c/bpmndi:BPMNShape\u003e\u003cbpmndi:BPMNShape bpmnElement=\"Node_1\" id=\"Node_1_di\"\u003e\u003comgdc:Bounds height=\"84\" width=\"196\" x=\"952\" y=\"208\"/\u003e\u003c/bpmndi:BPMNShape\u003e\u003cbpmndi:BPMNShape bpmnElement=\"Node_2\" id=\"Node_2_di\"\u003e\u003comgdc:Bounds height=\"84\" width=\"196\" x=\"952\" y=\"322\"/\u003e\u003c/bpmndi:BPMNShape\u003e\u003cbpmndi:BPMNShape bpmnElement=\"EndPoint_final\" id=\"EndPoint_final_di\"\u003e\u003comgdc:Bounds height=\"52\" width=\"132.15\" x=\"984\" y=\"660\"/\u003e\u003c/bpmndi:BPMNShape\u003e\u003cbpmndi:BPMNShape bpmnElement=\"ScriptTask_3\" id=\"ScriptTask_3_di\"\u003e\u003comgdc:Bounds height=\"84\" width=\"196\" x=\"952\" y=\"436\"/\u003e\u003c/bpmndi:BPMNShape\u003e\u003cbpmndi:BPMNEdge bpmnElement=\"Flow_3\" id=\"Flow_3_di\"\u003e\u003comgdi:waypoint x=\"1050\" y=\"520\"/\u003e\u003comgdi:waypoint x=\"1050\" y=\"548\"/\u003e\u003c/bpmndi:BPMNEdge\u003e\u003cbpmndi:BPMNShape bpmnElement=\"ScriptTask_4\" id=\"ScriptTask_4_di\"\u003e\u003comgdc:Bounds height=\"84\" width=\"196\" x=\"952\" y=\"548\"/\u003e\u003c/bpmndi:BPMNShape\u003e\u003cbpmndi:BPMNEdge bpmnElement=\"Flow_4\" id=\"Flow_4_di\"\u003e\u003comgdi:waypoint x=\"1050\" y=\"632\"/\u003e\u003comgdi:waypoint x=\"1050\" y=\"660\"/\u003e\u003c/bpmndi:BPMNEdge\u003e\u003c/bpmndi:BPMNPlane\u003e\u003c/bpmndi:BPMNDiagram\u003e\u003c/definitions\u003e"
      },
      "create_date": 1791991898330,
      "creator_principal": {
        "display_name": "Resilient Sysadmin",
        "id": 1,
        "name": "admin@co3sys.com",
        "type": "user"
      },
      "deployment_id": "playbook_c62728ca_476d_4d4b_9ef9_db11bcf737dd",
      "description": {
        "content": "Update an alert in the Microsoft Security Graph.",
        "format": "text"
      },
      "display_name": "Example: Microsoft Security Graph Update Alert (PB)",
      "export_key": "example_microsoft_security_graph_update_alert_pb",
      "field_type_handle": "playbook_c62728ca_476d_4d4b_9ef9_db11bcf737dd",
      "fields_type": {
        "actions": [],
        "display_name": "Example: Microsoft Security Graph Update Alert (PB)",
        "export_key": "playbook_c62728ca_476d_4d4b_9ef9_db11bcf737dd",
        "fields": {
          "microsoft_security_graph_alert_assignedto": {
            "allow_default_value": false,
            "blank_option": false,
            "calculated": false,
            "changeable": true,
            "chosen": false,
            "default_chosen_by_server": false,
            "deprecated": false,
            "export_key": "playbook_c62728ca_476d_4d4b_9ef9_db11bcf737dd/microsoft_security_graph_alert_assignedto",
            "hide_notification": false,
            "id": 933,
            "input_type": "text",
            "internal": false,
            "is_tracked": false,
            "json_example": null,
            "json_schema": null,
            "name": "microsoft_security_graph_alert_assignedto",
            "operation_perms": {},
            "operations": [],
            "prefix": null,
            "read_only": false,
            "rich_text": false,
            "tags": [],
            "templates": [],
            "text": "Microsoft Security Graph Alert assignedTo",
            "type_id": 1102,
            "uuid": "0c1d337b-ecb9-440c-a913-2073cd35f258",
            "values": []
          },
          "microsoft_security_graph_alert_classification": {
            "allow_default_value": false,
            "blank_option": false,
            "calculated": false,
            "changeable": true,
            "chosen": false,
            "default_chosen_by_server": false,
            "deprecated": false,
            "export_key": "playbook_c62728ca_476d_4d4b_9ef9_db11bcf737dd/microsoft_security_graph_alert_classification",
            "hide_notification": false,
            "id": 934,
            "input_type": "select",
            "internal": false,
            "is_tracked": false,
            "json_example": null,
            "json_schema": null,
            "name": "microsoft_security_graph_alert_classification",
            "operation_perms": {},
            "operations": [],
            "prefix": null,
            "read_only": false,
            "rich_text": false,
            "tags": [],
            "templates": [],
            "text": "Microsoft Security Graph Alert classification",
            "type_id": 1102,
            "uuid": "fc84172d-e715-4b47-a8b8-d0d2196f3053",
            "values": [
              {
                "default": false,
                "enabled": true,
                "hidden": false,
                "label": "falsePositive",
                "properties": null,
                "uuid": "cc4928f3-39e3-44a0-8a43-0528c2786fa0",
                "value": 27701
              },
              {
                "default": false,
                "enabled": true,
                "hidden": false,
                "label": "truePositive",
                "properties": null,
                "uuid": "93a0f09d-ee14-44d8-b207-bf5080ef2aa4",
                "value": 27751
              },
              {
                "default": false,
                "enabled": true,
                "hidden": false,
                "label": "informationalExpectedActivity",
                "properties": null,
                "uuid": "3c59d58d-bba4-4cbc-a7a4-3476b0bdc6c5",
                "value": 27801
              }
            ]
          },
          "microsoft_security_graph_alert_comment": {
            "allow_default_value": false,
            "blank_option": false,
            "calculated": false,
            "changeable": true,
            "chosen": false,
            "default_chosen_by_server": false,
            "deprecated": false,
            "export_key": "playbook_c62728ca_476d_4d4b_9ef9_db11bcf737dd/microsoft_security_graph_alert_comment",
            "hide_notification": false,
            "id": 935,
            "input_type": "text",
            "internal": false,
            "is_tracked": false,
            "json_example": null,
            "json_schema": null,
            "name": "microsoft_security_graph_alert_comment",
            "operation_perms": {},
            "operations": [],
            "prefix": null,
            "read_only": false,
            "rich_text": false,
            "tags": [],
            "templates": [],
            "text": "Microsoft Security Graph Alert comment",
            "type_id": 1102,
            "uuid": "568794fe-1b6c-4ab8-8e47-b42c75c73842",
            "values": []
          },
          "microsoft_security_graph_alert_determination": {
            "allow_default_value": false,
            "blank_option": false,
            "calculated": false,
            "changeable": true,
            "chosen": false,
            "default_chosen_by_server": false,
            "deprecated": false,
            "export_key": "playbook_c62728ca_476d_4d4b_9ef9_db11bcf737dd/microsoft_security_graph_alert_determination",
            "hide_notification": false,
            "id": 936,
            "input_type": "select",
            "internal": false,
            "is_tracked": false,
            "json_example": null,
            "json_schema": null,
            "name": "microsoft_security_graph_alert_determination",
            "operation_perms": {},
            "operations": [],
            "prefix": null,
            "read_only": false,
            "rich_text": false,
            "tags": [],
            "templates": [],
            "text": "Microsoft Security Graph Alert determination",
            "type_id": 1102,
            "uuid": "8fb8e7b2-a897-499f-973b-72e1aa8690b2",
            "values": [
              {
                "default": false,
                "enabled": true,
                "hidden": false,
                "label": "malware",
                "properties": null,
                "uuid": "1fc9644e-68ef-4ae8-90be-4ebc53834ff2",
                "value": 28001
              },
              {
                "default": false,
                "enabled": true,
                "hidden": false,
                "label": "securityTesting",
                "properties": null,
                "uuid": "837b7ff8-161b-45c8-b07b-fe599541ab3f",
                "value": 28101
              },
              {
                "default": false,
                "enabled": true,
                "hidden": false,
                "label": "unwantedSoftware",
                "properties": null,
                "uuid": "898c75cf-a5f8-49f3-8c63-188cf8c0518f",
                "value": 28151
              },
              {
                "default": false,
                "enabled": false,
                "hidden": false,
                "label": "securityPersonnel",
                "properties": null,
                "uuid": "ec6960a8-b703-478c-9c1f-78089da2c89e",
                "value": 28051
              },
              {
                "default": false,
                "enabled": true,
                "hidden": false,
                "label": "other",
                "properties": null,
                "uuid": "f6094241-31e5-42d3-997c-a4c3c5f8c66f",
                "value": 28201
              },
              {
                "default": false,
                "enabled": true,
                "hidden": false,
                "label": "multiStagedAttack",
                "properties": null,
                "uuid": "733daef8-da8b-4661-b809-c802dc756bcd",
                "value": 28251
              },
              {
                "default": false,
                "enabled": true,
                "hidden": false,
                "label": "compromisedAccount",
                "properties": null,
                "uuid": "9c002e46-6767-4b19-b648-0d9eb8b65a37",
                "value": 36201
              },
              {
                "default": false,
                "enabled": true,
                "hidden": false,
                "label": "phishing",
                "properties": null,
                "uuid": "2da4ccda-4a2f-4746-b825-b55fcb431abf",
                "value": 28351
              },
              {
                "default": false,
                "enabled": true,
                "hidden": false,
                "label": "maliciousUserActivity",
                "properties": null,
                "uuid": "6bb17a51-afbe-4861-9987-a19426ba3bd0",
                "value": 28401
              },
              {
                "default": false,
                "enabled": true,
                "hidden": false,
                "label": "notMalicious",
                "properties": null,
                "uuid": "a4f25f9f-38fc-4f0d-84e7-abb5ee715467",
                "value": 28451
              },
              {
                "default": false,
                "enabled": true,
                "hidden": false,
                "label": "notEnoughDataToValidate",
                "properties": null,
                "uuid": "12feb649-3274-4c22-a4c4-765f55dee852",
                "value": 28501
              },
              {
                "default": false,
                "enabled": true,
                "hidden": false,
                "label": "confirmedActivity",
                "properties": null,
                "uuid": "4c839f21-2de3-4513-ba1e-d176c7529aca",
                "value": 36251
              },
              {
                "default": false,
                "enabled": true,
                "hidden": false,
                "label": "lineOfBusinessApplication",
                "properties": null,
                "uuid": "76e1494c-c7dd-408a-983c-948fc403c666",
                "value": 28601
              }
            ]
          },
          "microsoft_security_graph_alert_status": {
            "allow_default_value": false,
            "blank_option": false,
            "calculated": false,
            "changeable": true,
            "chosen": false,
            "default_chosen_by_server": false,
            "deprecated": false,
            "export_key": "playbook_c62728ca_476d_4d4b_9ef9_db11bcf737dd/microsoft_security_graph_alert_status",
            "hide_notification": false,
            "id": 937,
            "input_type": "select",
            "internal": false,
            "is_tracked": false,
            "json_example": null,
            "json_schema": null,
            "name": "microsoft_security_graph_alert_status",
            "operation_perms": {},
            "operations": [],
            "prefix": null,
            "read_only": false,
            "rich_text": false,
            "tags": [],
            "templates": [],
            "text": "Microsoft Security Graph Alert status",
            "type_id": 1102,
            "uuid": "2f6da881-f712-4d70-9da6-ebad40a22a13",
            "values": [
              {
                "default": false,
                "enabled": true,
                "hidden": false,
                "label": "new",
                "properties": null,
                "uuid": "683fc3af-69c3-4fea-b405-15f45aff72d9",
                "value": 28701
              },
              {
                "default": false,
                "enabled": true,
                "hidden": false,
                "label": "inProgress",
                "properties": null,
                "uuid": "b19e84e3-be64-4dd8-b226-c43c7ee550fa",
                "value": 28751
              },
              {
                "default": false,
                "enabled": true,
                "hidden": false,
                "label": "resolved",
                "properties": null,
                "uuid": "17495a09-00f8-4ad1-b773-475ce4f6c912",
                "value": 28801
              }
            ]
          }
        },
        "for_actions": false,
        "for_custom_fields": false,
        "for_notifications": false,
        "for_workflows": false,
        "id": null,
        "parent_types": [
          "__playbook"
        ],
        "properties": {
          "can_create": false,
          "can_destroy": false,
          "for_who": []
        },
        "scripts": [],
        "tags": [],
        "type_id": 28,
        "type_name": "playbook_c62728ca_476d_4d4b_9ef9_db11bcf737dd",
        "uuid": "196edb71-380c-4066-88b7-6f0fa3039ed7"
      },
      "id": 95,
      "is_deleted": false,
      "is_locked": false,
      "last_modified_principal": {
        "display_name": "Resilient Sysadmin",
        "id": 1,
        "name": "admin@co3sys.com",
        "type": "user"
      },
      "last_modified_time": 1793118742696,
      "local_scripts": [],
      "manual_settings": {
        "activation_conditions": {
          "conditions": [
            {
              "evaluation_id": null,
              "field_name": "incident.properties.microsoft_security_graph_alert_id",
              "method": "has_a_value",
              "type": null,
              "value": null
            }
          ],
          "logic_type": "all"
        },
        "view_items": [
          {
            "content": "0c1d337b-ecb9-440c-a913-2073cd35f258",
            "element": "field_uuid",
            "field_type": "playbook_c62728ca_476d_4d4b_9ef9_db11bcf737dd",
            "show_if": null,
            "show_link_header": false,
            "step_label": null
          },
          {
            "content": "568794fe-1b6c-4ab8-8e47-b42c75c73842",
            "element": "field_uuid",
            "field_type": "playbook_c62728ca_476d_4d4b_9ef9_db11bcf737dd",
            "show_if": null,
            "show_link_header": false,
            "step_label": null
          },
          {
            "content": "2f6da881-f712-4d70-9da6-ebad40a22a13",
            "element": "field_uuid",
            "field_type": "playbook_c62728ca_476d_4d4b_9ef9_db11bcf737dd",
            "show_if": null,
            "show_link_header": false,
            "step_label": null
          },
          {
            "content": "8fb8e7b2-a897-499f-973b-72e1aa8690b2",
            "element": "field_uuid",
            "field_type": "playbook_c62728ca_476d_4d4b_9ef9_db11bcf737dd",
            "show_if": null,
            "show_link_header": false,
            "step_label": null
          },
          {
            "content": "fc84172d-e715-4b47-a8b8-d0d2196f3053",
            "element": "field_uuid",
            "field_type": "playbook_c62728ca_476d_4d4b_9ef9_db11bcf737dd",
            "show_if": null,
            "show_link_header": false,
            "step_label": null
          }
        ]
      },
      "name": "example_microsoft_security_graph_update_alert_pb",
      "object_type": "incident",
      "playbook_change_log_info": {
        "change_log_id": 262,
        "change_log_items": [],
        "change_number": 7,
        "change_number_prefix": "01d836b1-1786-4559-9b34-2085d93ba32d",
        "create_date": 1793118742415,
        "modified_principal": {
          "display_name": "Resilient Sysadmin",
          "id": 1,
          "name": "admin@co3sys.com",
          "type": "user"
        }
      },
      "status": "enabled",
      "tag": {
        "display_name": "Playbook_c62728ca-476d-4d4b-9ef9-db11bcf737dd",
        "id": 107,
        "name": "playbook_c62728ca_476d_4d4b_9ef9_db11bcf737dd",
        "type": "playbook",
        "uuid": "0ca7942c-04eb-4f53-ab43-36ad4ced6366"
      },
      "tags": [],
      "type": "default",
      "uuid": "c62728ca-476d-4d4b-9ef9-db11bcf737dd",
      "version": 5
    }
  ],
  "regulators": null,
  "roles": [],
  "scripts": [
    {
      "actions": [],
      "created_date": 1785246160481,
      "description": "This script converts a json object into a hierarchical display of rich text and adds the rich text to an incident\u0027s rich text (custom) field or an incident note. A workflow property is used to share the json to convert and identify parameters used on how to perform the conversion.\nTypically, a function will create workflow property and this script will run after that function to perform the conversion.\n  Features:\n    * Display the hierarchical nature of json, presenting the json keys as bold labels\n    * Provide links to found URLs\n    * Create either an incident note or add results to an incident (custom) rich text field.",
      "enabled": false,
      "export_key": "Convert json to rich text",
      "id": 63,
      "language": "python3",
      "last_modified_by": "admin@co3sys.com",
      "last_modified_time": 1793118830275,
      "name": "Convert json to rich text",
      "object_type": "incident",
      "playbook_handle": null,
      "programmatic_name": "convert_json_to_rich_text",
      "script_text": "# (c) Copyright IBM Corp. 2010, 2026. All Rights Reserved.\nVERSION = 1.3\n\"\"\"\n  This script converts a json object into a hierarchical display of rich text and adds the rich text to an incident\u0027s rich text (custom) field or an incident note.\n  A workflow property is used to define the json to convert and identify parameters used on how to perform the conversion.\n  Typically, a function will create workflow property and this script will run after that function to perform the conversion.\n  Features:\n    * Display the hierarchical nature of json, presenting the json keys as bold labels\n    * Provide links to found URLs\n    * Create either an incident note or add results to an incident (custom) rich text field.\n  \n  In order to use this script, define a workflow property called: convert_json_to_rich_text, to define the json and parameters to use for the conversion.\n  Workflow properties can be added using a command similar to this:\n  workflow.addProperty(\u0027convert_json_to_rich_text\u0027, {\n    \"version\": 1.3,\n    \"header\": \"Artifact scan results for: {}\".format(artifact.value),\n    \"padding\": 10,\n    \"separator\": u\"\u003cbr /\u003e\",\n    \"sort\": True,\n    \"json\": results.content,\n    \"json_omit_list\": [\"omit\"],\n    \"incident_field\": None\n  })\n  \n  Format of workflow.property.convert_json_to_rich_text:\n  { \n    \"version\": 1.3, [this is for future compatibility]\n    \"header\": str, [header line to add to converted json produced or None. Ex: Results from scanning artifact: xxx. The header may contain rich text tags]\n    \"padding\": 10, [padding for nested json elements, or defaults to 10]\n    \"separator\": u\"\u003cbr /\u003e\"|list such as [\u0027\u003cspan\u003e\u0027,\u0027\u003c/span\u003e\u0027], [html separator between json keys and lists or defaults to html break: \u0027\u003cbr /\u003e\u0027. \n                                                If a list, then the data is brackets by the pair specified]\n    \"sort\": True|False, [sort the json keys at each level when displayed]\n    \"json\": json, [required json to convert]\n    \"json_omit_list\": [list of json keys to exclude or None]\n    \"incident_field\": \"\u003cincident_field\u003e\" [indicates a builtin rich text incident field, such as \u0027description\u0027 \n                                          or a custom rich text field in the format: \u0027properties.\u003cfield\u003e\u0027. default: create an incident note]\n  }\n\n  For playbooks, use playbook.addProperty() with the same format as workflow.addProperty()\n\n  Playbooks can also use playbook.functions.results.convert_json_to_rich_text using the standard function output which contains the \u0027content\u0027 json element.\n  When using playbook.functions.results.convert_json_to_rich_text with standard function results, all the defaults for padding, separator, etc. are used.\n\"\"\"\n\nimport re\n\n# needed for python 3\ntry:\n    unicode(\"abc\") # fails in py3\n    py2 = True\nexcept:\n    unicode = str\n    py2 = False\n\n\nrc = re.compile(r\u0027http[s]?://(?:[a-zA-Z]|[0-9]|[$-_@.\u0026+#\\?]|[!*\\(\\),]|(?:%[0-9a-fA-F][0-9a-fA-F]))+\u0027)\n\nclass ConvertJson:\n    \"\"\"Class to hold the conversion parameters and perform the conversion\"\"\"\n\n    def __init__(self, omit_keys=[], padding=10, separator=u\"\u003cbr /\u003e\", sort_keys=False):\n        self.omit_keys = omit_keys\n        self.padding = padding\n        self.separator = separator\n        self.sort_keys = sort_keys\n\n\n    def format_link(self, item):\n        \"\"\"[summary]\n          Find embedded urls (http(s)) and add html anchor tags to display as links\n          Args:\n              item ([string])\n\n          Returns:\n              [str]: None|original text if no links|text with html links\n        \"\"\"\n        formatted_item = item\n        if py2:\n            num_type = bool(item and isinstance(item, (int, long, bool, float)))\n        else:\n            num_type = bool(item and isinstance(item, (int, bool, float)))\n\n        if item and not num_type:\n            list = rc.findall(item)\n            if list:\n                for link in list:\n                    formatted_item = formatted_item.replace(link, u\"\u003ca target=\u0027blank\u0027 href=\u0027{0}\u0027\u003e{0}\u003c/a\u003e\".format(link))\n\n        return formatted_item\n\n    def expand_list(self, list_value, is_list=False):\n        \"\"\"[summary]\n          convert items to html, adding indents to nested dictionaries.\n          Args:\n              list_value ([dict|list]): json element\n\n          Returns:\n              [str]: html converted code\n        \"\"\"\n        if not isinstance(list_value, list):\n            return self.format_link(list_value)\n        elif not list_value:\n            return u\"None\u003cbr\u003e\"\n\n        try:\n            items_list = []  # this will ensure list starts on second line of key label\n            for item in list_value:\n                if isinstance(item, dict):\n                    result = self.convert_json_to_rich_text(item)\n                    if is_list:\n                        items_list.append(u\"\u003cli\u003e{}\u003c/li\u003e\".format(result))\n                    else:\n                        items_list.append(result)\n                elif isinstance(item, list):\n                    items_list.append(self.expand_list(item, is_list=True))\n                elif is_list:\n                    items_list.append(u\"\u003cli\u003e{}\u003c/li\u003e\".format(self.format_link(unicode(item))))\n                else:\n                    items_list.append(self.format_link(unicode(item)))\n\n            expand_list_result = self.add_separator(self.separator if not is_list else u\"\",\n                                                    items_list,\n                                                    is_list=is_list)\n\n            if is_list:\n                return u\"\u003cul\u003e{}\u003c/ul\u003e\".format(expand_list_result)\n            else:\n                return u\"\u003cdiv style=\u0027padding:5px\u0027\u003e{}\u003c/div\u003e\".format(expand_list_result)\n        except Exception as err:\n            return str(err)\n\n    def convert_json_to_rich_text(self, sub_dict):\n        \"\"\"[summary]\n          Walk dictionary tree and convert to html for better display\n          Args:\n              sub_dict ([type]): [description]\n\n          Returns:\n              [type]: [description]\n        \"\"\"\n        notes = []\n        if sub_dict and isinstance(sub_dict, (list, dict)):\n            if isinstance(sub_dict, list):\n                expanded_list = self.expand_list(sub_dict, is_list=True)\n                notes.append(self.add_separator(self.separator, expanded_list))\n            else:\n                keys = sorted (sub_dict.keys()) if self.sort_keys else sub_dict.keys()\n\n                for key in keys:\n                    if key not in self.omit_keys:\n                        value = sub_dict[key]\n                        is_list = isinstance(value, list)\n                        item_list = [u\"\u003cstrong\u003e{0}\u003c/strong\u003e: \".format(key)]\n                        if isinstance(value, dict):\n                            convert_result = self.convert_json_to_rich_text(value)\n                            if convert_result:\n                                item_list.append(u\"\u003cdiv style=\u0027padding:{}px\u0027\u003e{}\u003c/div\u003e\".format(self.padding, convert_result))\n                            else:\n                                item_list.append(u\"None\u003cbr\u003e\")\n                        else:\n                            item_list.append(self.expand_list(value, is_list=is_list))\n\n                        notes.append(self.add_separator(self.separator, u\"\".join(make_unicode(v) for v in item_list), is_list=is_list))\n\n        result_notes = u\"\".join(notes)\n        if isinstance(self.separator, list):\n            return result_notes\n        else:\n            return result_notes.replace(\n                u\"\u003c/div\u003e{0}\".format(self.separator), u\"\u003c/div\u003e\").replace(\n                u\"{0}\u003c/div\u003e\".format(self.separator), u\"\u003c/div\u003e\"\n            )  # tighten up result\n\n    def add_separator(self, separator, items, is_list=False):\n        \"\"\"\n        apply the separator to the data\n        :param separator: None, str or list such as [\u0027\u003cspan\u003e\u0027, \u0027\u003c/span\u003e\u0027]\n        :param items: str or list to add separator\n        :return: text with separator applied\n        \"\"\"\n        _items = items\n\n        if not _items:\n            return \"\u003cbr\u003e\"\n\n        if not isinstance(_items, list):\n            _items = [_items]\n\n        if isinstance(separator, list):\n            return u\"\".join([u\"{}{}{}\".format(separator[0], item, separator[1]) for item in _items])\n\n        return u\"{}{}\".format(separator.join(_items), separator if not is_list else u\"\")\n\ndef make_unicode(value):\n    if value is None:\n        return \u0027None\u0027\n\n    return unicode(value)\n\ndef get_results(property_name):\n    if playbook and playbook.functions.results[property_name] is not None:\n        return playbook.functions.results[property_name]\n    elif playbook and playbook.properties[property_name] is not None:\n        return playbook.properties[property_name]\n    elif workflow and workflow.properties[property_name] is not None:\n        return workflow.properties[property_name]\n\n    return None\n\ndef get_properties(property_name):\n    \"\"\"\n    Logic to collect the json and parameters from a workflow property.\n    Args:\n      property_name: workflow property to reference\n    Returns:\n      padding, separator, header, json_omit_list, incident_field, json, sort_keys\n    \"\"\"\n    result_properties = get_results(property_name)\n    if not result_properties:\n        helper.fail(\"Playbook/workflow property not found: {}\".format(property_name))\n\n    padding = int(result_properties.get(\"padding\", 10))\n    separator = result_properties.get(\"separator\", u\"\u003cbr /\u003e\")\n    if isinstance(separator, list) and len(separator) != 2:\n        helper.fail(\"list of separators should be specified as a pair such as [\u0027\u003cdiv\u003e\u0027, \u0027\u003c/div\u003e\u0027]: {}\".format(separator))\n\n    header = result_properties.get(\"header\")\n    sort_keys = bool(result_properties.get(\"sort\", False))\n    json_omit_list = result_properties.get(\"json_omit_list\")\n    if not json_omit_list:\n        json_omit_list = []\n    incident_field = result_properties.get(\"incident_field\")\n    \n    # workflow formatted content is \u0027json\u0027. Standard functions is \u0027content\u0027\n    json = result_properties.get(\"json\") if result_properties.get(\"json\") else result_properties.get(\"content\")\n    json_err = None\n    # is there an issue we need handle now?\n    if not json and \\\n        result_properties.get(\"success\") == False and result_properties.get(\"reason\"):\n        json_err = result_properties.get(\"reason\")\n    \n    return padding, separator, header, json_omit_list, incident_field, json, json_err, sort_keys\n\n\n## S T A R T\npadding, separator, header, json_omit_list, incident_field, json, json_err, sort_keys = get_properties(\u0027convert_json_to_rich_text\u0027)\nif json_err:\n    result = \"Result error: {}\".format(json_err)\nelse:\n    if header:\n        if isinstance(separator, list):\n            hdr = u\"{0}{1}{2}\".format(separator[0], header, separator[1])\n        else:\n            hdr = u\"{0}{1}\".format(header, separator)\n    else:\n        hdr = u\"\"\n\n    convert = ConvertJson(omit_keys=json_omit_list, padding=padding, separator=separator, sort_keys=sort_keys)\n    converted_json = convert.convert_json_to_rich_text(json)\n    result = u\"{}{}\".format(hdr, converted_json if converted_json else \"\\nNone\")\n\nrich_text_note = helper.createRichText(result)\nif incident_field:\n    incident[incident_field] = rich_text_note\nelse:\n    incident.addNote(rich_text_note)\n",
      "tags": [],
      "uuid": "f7276ff0-1770-4058-9e89-40ee79c6e41b"
    },
    {
      "actions": [],
      "created_date": 1791991885319,
      "description": "Post-processing for Alert Search playbook",
      "enabled": false,
      "export_key": "Microsoft Security Graph Alert Search - post process",
      "id": 97,
      "language": "python3",
      "last_modified_by": "admin@co3sys.com",
      "last_modified_time": 1791991885319,
      "name": "Microsoft Security Graph Alert Search - post process",
      "object_type": "incident",
      "playbook_handle": null,
      "programmatic_name": "microsoft_security_graph_alert_search___post_process",
      "script_text": "# Post-process: build a rich text note summarising the alert search results\nresults = playbook.functions.results.alert_search_results\nalerts = results.content.value if results and results.content else []\nnote = \"Microsoft Security Graph Alert Search\u003cbr\u003eThere are \u003cb\u003e{}\u003c/b\u003e alerts based on the artifact of value \u003cb\u003e{}\u003c/b\u003e.\".format(len(alerts), artifact.value)\nif alerts:\n    note += \"\u003cbr\u003e\u003cb\u003eAlert ids:\u003c/b\u003e\"\n    for alert in alerts:\n        note += \"\u003cbr\u003e- {}\".format(alert.id)\nincident.addNote(helper.createRichText(note))\n",
      "tags": [],
      "uuid": "3913654e-34c0-4a08-a325-e83d56a602f5"
    },
    {
      "actions": [],
      "created_date": 1791991885450,
      "description": "Post-process results from microsoft_security_graph_get_alert_details function.",
      "enabled": false,
      "export_key": "Microsoft Security Graph Get Alert Details - post process",
      "id": 98,
      "language": "python3",
      "last_modified_by": "admin@co3sys.com",
      "last_modified_time": 1793118832560,
      "name": "Microsoft Security Graph Get Alert Details - post process",
      "object_type": "incident",
      "playbook_handle": null,
      "programmatic_name": "microsoft_security_graph_get_alert_details___post_process",
      "script_text": "# (c) Copyright IBM Corp. 2010, 2026. All Rights Reserved.\n# Combined: artifact extraction + Convert json to rich text\n# for microsoft_security_graph_get_alert_details playbook\n\nresults = playbook.functions.results.convert_json_to_rich_text\n\n# Extract artifacts from alerts_v2 evidence array\nfor ev in results.content.get(\"evidence\", []):\n  ev_type = ev.get(\"@odata.type\", \"\")\n  if \"userEvidence\" in ev_type:\n    ua = ev.get(\"userAccount\", {})\n    if ua.get(\"userPrincipalName\"):\n      incident.addArtifact(\"User Account\", ua[\"userPrincipalName\"], \"\")\n    if ua.get(\"accountName\"):\n      incident.addArtifact(\"User Account\", ua[\"accountName\"], \"\")\n  elif \"deviceEvidence\" in ev_type:\n    if ev.get(\"lastIpAddress\"):\n      incident.addArtifact(\"IP Address\", ev[\"lastIpAddress\"], \"\")\n    if ev.get(\"lastExternalIpAddress\"):\n      incident.addArtifact(\"IP Address\", ev[\"lastExternalIpAddress\"], \"\")\n\n# Produce formatted rich text note via Convert json to rich text logic\nplaybook.addProperty(\u0027convert_json_to_rich_text\u0027, {\n  \"version\": \"1.0.\",\n  \"header\": \"Microsoft Security Graph Get Alert Details\",\n  \"json\": results.content,\n  \"sort\": False\n})",
      "tags": [],
      "uuid": "e55da561-c216-4a2b-9082-4741de5b4df5"
    },
    {
      "actions": [],
      "created_date": 1791991885553,
      "description": "Post-processing for Resolve Alert playbook",
      "enabled": false,
      "export_key": "Microsoft Security Graph Resolve Alert - post process",
      "id": 99,
      "language": "python3",
      "last_modified_by": "admin@co3sys.com",
      "last_modified_time": 1791991885553,
      "name": "Microsoft Security Graph Resolve Alert - post process",
      "object_type": "incident",
      "playbook_handle": null,
      "programmatic_name": "microsoft_security_graph_resolve_alert___post_process",
      "script_text": "# Post-process: read the update_alert result and pass to Convert json to rich text\nresult = playbook.functions.results.resolve_result\ncontent = result.content if result and result.content else {}\nplaybook.addProperty(\u0027convert_json_to_rich_text\u0027, {\n    \"version\": \"1.0.\",\n    \"header\": \"Microsoft Security Graph Resolve Alert\",\n    \"json\": content,\n    \"sort\": False\n})\n",
      "tags": [],
      "uuid": "a0c377d8-f88d-4384-89f1-87135fb9ebba"
    },
    {
      "actions": [],
      "created_date": 1791991885682,
      "description": "Post-processing for Update Alert playbook",
      "enabled": false,
      "export_key": "Microsoft Security Graph Update Alert - post process",
      "id": 100,
      "language": "python3",
      "last_modified_by": "admin@co3sys.com",
      "last_modified_time": 1791991885682,
      "name": "Microsoft Security Graph Update Alert - post process",
      "object_type": "incident",
      "playbook_handle": null,
      "programmatic_name": "microsoft_security_graph_update_alert___post_process",
      "script_text": "# Post-process: read the update_alert result and pass to Convert json to rich text\nresult = playbook.functions.results.update_result\ncontent = result.content if result and result.content else {}\nplaybook.addProperty(\u0027convert_json_to_rich_text\u0027, {\n    \"version\": \"1.0.\",\n    \"header\": \"Microsoft Security Graph Update Alert\",\n    \"json\": content,\n    \"sort\": False\n})\n",
      "tags": [],
      "uuid": "1cbc4593-a1e6-4f10-a5c9-738d2ae266e3"
    }
  ],
  "server_version": {
    "build_number": 20848,
    "f": 0,
    "m": 9,
    "major": 0,
    "minor": 0,
    "r": 0,
    "v": 51,
    "version": "51.0.9.0.20848"
  },
  "tags": [],
  "task_order": [],
  "timeframes": null,
  "types": [],
  "workflows": [
    {
      "actions": [],
      "content": {
        "version": 1,
        "workflow_id": "example_microsoft_security_graph_alert_search",
        "xml": "\u003c?xml version=\"1.0\" encoding=\"UTF-8\" standalone=\"no\"?\u003e\u003cdefinitions xmlns=\"http://www.omg.org/spec/BPMN/20100524/MODEL\" xmlns:bpmndi=\"http://www.omg.org/spec/BPMN/20100524/DI\" xmlns:omgdc=\"http://www.omg.org/spec/DD/20100524/DC\" xmlns:omgdi=\"http://www.omg.org/spec/DD/20100524/DI\" xmlns:resilient=\"http://resilient.ibm.com/bpmn\" xmlns:xsd=\"http://www.w3.org/2001/XMLSchema\" xmlns:xsi=\"http://www.w3.org/2001/XMLSchema-instance\" targetNamespace=\"http://www.camunda.org/test\"\u003e\u003cprocess id=\"example_microsoft_security_graph_alert_search\" isExecutable=\"true\" name=\"Example: Microsoft Security Graph Alert Search\"\u003e\u003cdocumentation\u003eSearches the Microsoft Security Graph alerts for alerts that fit the search/filter criteria.\u003c/documentation\u003e\u003cstartEvent id=\"StartEvent_155asxm\"\u003e\u003coutgoing\u003eSequenceFlow_1eedcvz\u003c/outgoing\u003e\u003c/startEvent\u003e\u003cserviceTask id=\"ServiceTask_19u37rs\" name=\"Microsoft Security Graph Alert Se...\" resilient:type=\"function\"\u003e\u003cextensionElements\u003e\u003cresilient:function uuid=\"c966466f-bc96-484a-b38b-f68e5f480327\"\u003e{\"inputs\":{},\"post_processing_script\":\"alerts = results.content.value\\nnote = \\\"Microsoft Security Graph Alert Search\u0026lt;br\u0026gt;There are \u0026lt;b\u0026gt;{}\u0026lt;/b\u0026gt; alerts based on the artifact of value \u0026lt;b\u0026gt;{}\u0026lt;/b\u0026gt;.\\\".format(str(len(alerts)), artifact.value)\\n\\nif len(alerts):\\n  note = note + \\\"\u0026lt;br\u0026gt;\u0026lt;b\u0026gt;Alert ids:\u0026lt;/b\u0026gt;\\\"\\n  for alert in alerts:\\n    note = note + \\\"\u0026lt;br\u0026gt;- {}\\\".format(alert.id)\\n\\nincident.addNote(helper.createRichText(note))\",\"post_processing_script_language\":\"python3\",\"pre_processing_script\":\"from datetime import datetime\\n\\nsearch = \\\"filter=\\\"\\nconjunction = False\\n\\nif rule.properties.microsoft_security_graph_query_start_datetime:\\n    start_ts = int(rule.properties.microsoft_security_graph_query_start_datetime) / 1000\\n    start = datetime.fromtimestamp(start_ts)\\n    start_filter = \\\"createdDateTime%20ge%20{}\\\".format(start.isoformat())\\n    search += start_filter\\n    conjunction = True\\n\\nif rule.properties.microsoft_security_graph_query_end_datetime:\\n    end_ts = int(rule.properties.microsoft_security_graph_query_end_datetime) / 1000\\n    end = datetime.fromtimestamp(end_ts)\\n    end_filter = \\\"createdDateTime%20le%20{}\\\".format(end.isoformat())\\n    if conjunction:\\n        search += \\\"%20and%20\\\"\\n    search += end_filter\\n    conjunction = True\\n\\n# Note: alerts_v2 does not support userStates OData filters (v1 field removed).\\n# For User Account artifacts, filter by assignedTo instead, or leave unfilled\\n# to return all alerts and filter post-retrieval in the post-processing script.\\nif artifact.type == \\\"User Account\\\":\\n    artifact_filter = \\\"assignedTo%20eq%20\u0027{}\u0027\\\".format(artifact.value)\\n    if conjunction:\\n        search += \\\"%20and%20\\\"\\n    search += artifact_filter\\n    conjunction = True\\n\\ninputs.microsoft_security_graph_alert_search_query = search\\n\",\"pre_processing_script_language\":\"python3\",\"result_name\":\"\"}\u003c/resilient:function\u003e\u003c/extensionElements\u003e\u003cincoming\u003eSequenceFlow_1eedcvz\u003c/incoming\u003e\u003coutgoing\u003eSequenceFlow_14nlt4s\u003c/outgoing\u003e\u003c/serviceTask\u003e\u003csequenceFlow id=\"SequenceFlow_14nlt4s\" sourceRef=\"ServiceTask_19u37rs\" targetRef=\"EndEvent_0v9uizz\"/\u003e\u003cendEvent id=\"EndEvent_0v9uizz\"\u003e\u003cincoming\u003eSequenceFlow_14nlt4s\u003c/incoming\u003e\u003c/endEvent\u003e\u003csequenceFlow id=\"SequenceFlow_1eedcvz\" sourceRef=\"StartEvent_155asxm\" targetRef=\"ServiceTask_19u37rs\"/\u003e\u003ctextAnnotation id=\"TextAnnotation_1kxxiyt\"\u003e\u003ctext\u003eStart your workflow here\u003c/text\u003e\u003c/textAnnotation\u003e\u003cassociation id=\"Association_1seuj48\" sourceRef=\"StartEvent_155asxm\" targetRef=\"TextAnnotation_1kxxiyt\"/\u003e\u003c/process\u003e\u003cbpmndi:BPMNDiagram id=\"BPMNDiagram_1\"\u003e\u003cbpmndi:BPMNPlane bpmnElement=\"undefined\" id=\"BPMNPlane_1\"\u003e\u003cbpmndi:BPMNShape bpmnElement=\"StartEvent_155asxm\" id=\"StartEvent_155asxm_di\"\u003e\u003comgdc:Bounds height=\"36\" width=\"36\" x=\"162\" y=\"188\"/\u003e\u003cbpmndi:BPMNLabel\u003e\u003comgdc:Bounds height=\"0\" width=\"90\" x=\"157\" y=\"223\"/\u003e\u003c/bpmndi:BPMNLabel\u003e\u003c/bpmndi:BPMNShape\u003e\u003cbpmndi:BPMNShape bpmnElement=\"TextAnnotation_1kxxiyt\" id=\"TextAnnotation_1kxxiyt_di\"\u003e\u003comgdc:Bounds height=\"30\" width=\"100\" x=\"99\" y=\"254\"/\u003e\u003c/bpmndi:BPMNShape\u003e\u003cbpmndi:BPMNEdge bpmnElement=\"Association_1seuj48\" id=\"Association_1seuj48_di\"\u003e\u003comgdi:waypoint x=\"169\" y=\"220\"/\u003e\u003comgdi:waypoint x=\"153\" y=\"254\"/\u003e\u003c/bpmndi:BPMNEdge\u003e\u003cbpmndi:BPMNShape bpmnElement=\"ServiceTask_19u37rs\" id=\"ServiceTask_19u37rs_di\"\u003e\u003comgdc:Bounds height=\"80\" width=\"100\" x=\"278\" y=\"166\"/\u003e\u003c/bpmndi:BPMNShape\u003e\u003cbpmndi:BPMNEdge bpmnElement=\"SequenceFlow_14nlt4s\" id=\"SequenceFlow_14nlt4s_di\"\u003e\u003comgdi:waypoint x=\"378\" y=\"206\"/\u003e\u003comgdi:waypoint x=\"480\" y=\"206\"/\u003e\u003cbpmndi:BPMNLabel\u003e\u003comgdc:Bounds height=\"13\" width=\"90\" x=\"384\" y=\"184.5\"/\u003e\u003c/bpmndi:BPMNLabel\u003e\u003c/bpmndi:BPMNEdge\u003e\u003cbpmndi:BPMNShape bpmnElement=\"EndEvent_0v9uizz\" id=\"EndEvent_0v9uizz_di\"\u003e\u003comgdc:Bounds height=\"36\" width=\"36\" x=\"480\" y=\"188\"/\u003e\u003cbpmndi:BPMNLabel\u003e\u003comgdc:Bounds height=\"13\" width=\"90\" x=\"453\" y=\"227\"/\u003e\u003c/bpmndi:BPMNLabel\u003e\u003c/bpmndi:BPMNShape\u003e\u003cbpmndi:BPMNEdge bpmnElement=\"SequenceFlow_1eedcvz\" id=\"SequenceFlow_1eedcvz_di\"\u003e\u003comgdi:waypoint x=\"198\" y=\"206\"/\u003e\u003comgdi:waypoint x=\"278\" y=\"206\"/\u003e\u003cbpmndi:BPMNLabel\u003e\u003comgdc:Bounds height=\"13\" width=\"0\" x=\"238\" y=\"184.5\"/\u003e\u003c/bpmndi:BPMNLabel\u003e\u003c/bpmndi:BPMNEdge\u003e\u003c/bpmndi:BPMNPlane\u003e\u003c/bpmndi:BPMNDiagram\u003e\u003c/definitions\u003e"
      },
      "content_version": 1,
      "description": "Searches the Microsoft Security Graph alerts for alerts that fit the search/filter criteria.",
      "export_key": "example_microsoft_security_graph_alert_search",
      "last_modified_by": "admin@co3sys.com",
      "last_modified_time": 1792595688031,
      "name": "Example: Microsoft Security Graph Alert Search",
      "object_type": "artifact",
      "programmatic_name": "example_microsoft_security_graph_alert_search",
      "tags": [],
      "uuid": "b85e5e97-48bd-4ff0-94fb-3905aecf40f0",
      "workflow_id": 210
    },
    {
      "actions": [],
      "content": {
        "version": 1,
        "workflow_id": "example_microsoft_security_graph_resolve_alert",
        "xml": "\u003c?xml version=\"1.0\" encoding=\"UTF-8\" standalone=\"no\"?\u003e\u003cdefinitions xmlns=\"http://www.omg.org/spec/BPMN/20100524/MODEL\" xmlns:bpmndi=\"http://www.omg.org/spec/BPMN/20100524/DI\" xmlns:omgdc=\"http://www.omg.org/spec/DD/20100524/DC\" xmlns:omgdi=\"http://www.omg.org/spec/DD/20100524/DI\" xmlns:resilient=\"http://resilient.ibm.com/bpmn\" xmlns:xsd=\"http://www.w3.org/2001/XMLSchema\" xmlns:xsi=\"http://www.w3.org/2001/XMLSchema-instance\" targetNamespace=\"http://www.camunda.org/test\"\u003e\u003cprocess id=\"example_microsoft_security_graph_resolve_alert\" isExecutable=\"true\" name=\"Example: Microsoft Security Graph Resolve Alert\"\u003e\u003cdocumentation\u003eSets the Microsoft Security Graph alert status to resolved.\u003c/documentation\u003e\u003cstartEvent id=\"StartEvent_155asxm\"\u003e\u003coutgoing\u003eSequenceFlow_0qoo66r\u003c/outgoing\u003e\u003c/startEvent\u003e\u003cserviceTask id=\"ServiceTask_1p5nwtc\" name=\"Microsoft Security Graph Update A...\" resilient:type=\"function\"\u003e\u003cextensionElements\u003e\u003cresilient:function uuid=\"8e675085-820e-4e5a-983a-3943b558ba26\"\u003e{\"inputs\":{\"f25d5a0f-7f3a-4615-b7e3-41358e2989b4\":{\"input_type\":\"static\",\"static_input\":{\"multiselect_value\":[],\"text_content_value\":{\"format\":\"text\",\"content\":\"{\\\"status\\\": \\\"resolved\\\"}\"}}}},\"post_processing_script\":\"# Put the results json into a workflow property so we can call the\\n# convert_json_to_rich_text script to print readable formatted json in an incident note.\\njson_note = {\\\"version\\\": \\\"1.0.\\\",\\n             \\\"header\\\": \\\"Microsoft Security Graph Resolve Alert\\\",\\n             \\\"json\\\": results.content}\\n\\nworkflow.addProperty(\u0027convert_json_to_rich_text\u0027, json_note)\",\"post_processing_script_language\":\"python3\",\"pre_processing_script\":\"inputs.microsoft_security_graph_alert_id = incident.properties.microsoft_security_graph_alert_id\\ninputs.microsoft_security_graph_alert_data = \u0027{\\\"status\\\": \\\"resolved\\\"}\u0027\",\"pre_processing_script_language\":\"python3\",\"result_name\":\"\"}\u003c/resilient:function\u003e\u003c/extensionElements\u003e\u003cincoming\u003eSequenceFlow_19wyk70\u003c/incoming\u003e\u003coutgoing\u003eSequenceFlow_0t3xnav\u003c/outgoing\u003e\u003c/serviceTask\u003e\u003cserviceTask id=\"ServiceTask_1sratfh\" name=\"Microsoft Security Graph Get Aler...\" resilient:type=\"function\"\u003e\u003cextensionElements\u003e\u003cresilient:function uuid=\"c0476b6d-9d57-4a98-b74a-a867bdb3f039\"\u003e{\"inputs\":{},\"post_processing_script_language\":\"python3\",\"pre_processing_script\":\"inputs.microsoft_security_graph_alert_id = incident.properties.microsoft_security_graph_alert_id\",\"pre_processing_script_language\":\"python3\",\"result_name\":\"msg_alert_details\"}\u003c/resilient:function\u003e\u003c/extensionElements\u003e\u003cincoming\u003eSequenceFlow_0qoo66r\u003c/incoming\u003e\u003coutgoing\u003eSequenceFlow_19wyk70\u003c/outgoing\u003e\u003c/serviceTask\u003e\u003csequenceFlow id=\"SequenceFlow_0qoo66r\" sourceRef=\"StartEvent_155asxm\" targetRef=\"ServiceTask_1sratfh\"/\u003e\u003csequenceFlow id=\"SequenceFlow_19wyk70\" sourceRef=\"ServiceTask_1sratfh\" targetRef=\"ServiceTask_1p5nwtc\"/\u003e\u003cscriptTask id=\"ScriptTask_0s51q52\" name=\"Convert json to rich text\"\u003e\u003cextensionElements\u003e\u003cresilient:script uuid=\"f7276ff0-1770-4058-9e89-40ee79c6e41b\"/\u003e\u003c/extensionElements\u003e\u003cincoming\u003eSequenceFlow_0t3xnav\u003c/incoming\u003e\u003coutgoing\u003eSequenceFlow_1b6bsw8\u003c/outgoing\u003e\u003cscript\u003escript\u003c/script\u003e\u003c/scriptTask\u003e\u003cendEvent id=\"EndEvent_04qz6tc\"\u003e\u003cincoming\u003eSequenceFlow_1b6bsw8\u003c/incoming\u003e\u003c/endEvent\u003e\u003csequenceFlow id=\"SequenceFlow_1b6bsw8\" sourceRef=\"ScriptTask_0s51q52\" targetRef=\"EndEvent_04qz6tc\"/\u003e\u003csequenceFlow id=\"SequenceFlow_0t3xnav\" sourceRef=\"ServiceTask_1p5nwtc\" targetRef=\"ScriptTask_0s51q52\"/\u003e\u003ctextAnnotation id=\"TextAnnotation_1kxxiyt\"\u003e\u003ctext\u003eStart your workflow here\u003c/text\u003e\u003c/textAnnotation\u003e\u003cassociation id=\"Association_1seuj48\" sourceRef=\"StartEvent_155asxm\" targetRef=\"TextAnnotation_1kxxiyt\"/\u003e\u003c/process\u003e\u003cbpmndi:BPMNDiagram id=\"BPMNDiagram_1\"\u003e\u003cbpmndi:BPMNPlane bpmnElement=\"undefined\" id=\"BPMNPlane_1\"\u003e\u003cbpmndi:BPMNShape bpmnElement=\"StartEvent_155asxm\" id=\"StartEvent_155asxm_di\"\u003e\u003comgdc:Bounds height=\"36\" width=\"36\" x=\"162\" y=\"188\"/\u003e\u003cbpmndi:BPMNLabel\u003e\u003comgdc:Bounds height=\"0\" width=\"90\" x=\"157\" y=\"223\"/\u003e\u003c/bpmndi:BPMNLabel\u003e\u003c/bpmndi:BPMNShape\u003e\u003cbpmndi:BPMNShape bpmnElement=\"TextAnnotation_1kxxiyt\" id=\"TextAnnotation_1kxxiyt_di\"\u003e\u003comgdc:Bounds height=\"30\" width=\"100\" x=\"99\" y=\"254\"/\u003e\u003c/bpmndi:BPMNShape\u003e\u003cbpmndi:BPMNEdge bpmnElement=\"Association_1seuj48\" id=\"Association_1seuj48_di\"\u003e\u003comgdi:waypoint x=\"169\" y=\"220\"/\u003e\u003comgdi:waypoint x=\"153\" y=\"254\"/\u003e\u003c/bpmndi:BPMNEdge\u003e\u003cbpmndi:BPMNShape bpmnElement=\"ServiceTask_1p5nwtc\" id=\"ServiceTask_1p5nwtc_di\"\u003e\u003comgdc:Bounds height=\"80\" width=\"100\" x=\"644\" y=\"166\"/\u003e\u003c/bpmndi:BPMNShape\u003e\u003cbpmndi:BPMNShape bpmnElement=\"ServiceTask_1sratfh\" id=\"ServiceTask_1sratfh_di\"\u003e\u003comgdc:Bounds height=\"80\" width=\"100\" x=\"355\" y=\"166\"/\u003e\u003c/bpmndi:BPMNShape\u003e\u003cbpmndi:BPMNEdge bpmnElement=\"SequenceFlow_0qoo66r\" id=\"SequenceFlow_0qoo66r_di\"\u003e\u003comgdi:waypoint x=\"198\" y=\"206\"/\u003e\u003comgdi:waypoint x=\"355\" y=\"206\"/\u003e\u003cbpmndi:BPMNLabel\u003e\u003comgdc:Bounds height=\"13\" width=\"0\" x=\"276.5\" y=\"184\"/\u003e\u003c/bpmndi:BPMNLabel\u003e\u003c/bpmndi:BPMNEdge\u003e\u003cbpmndi:BPMNEdge bpmnElement=\"SequenceFlow_19wyk70\" id=\"SequenceFlow_19wyk70_di\"\u003e\u003comgdi:waypoint x=\"455\" y=\"206\"/\u003e\u003comgdi:waypoint x=\"644\" y=\"206\"/\u003e\u003cbpmndi:BPMNLabel\u003e\u003comgdc:Bounds height=\"13\" width=\"0\" x=\"549.5\" y=\"184\"/\u003e\u003c/bpmndi:BPMNLabel\u003e\u003c/bpmndi:BPMNEdge\u003e\u003cbpmndi:BPMNShape bpmnElement=\"ScriptTask_0s51q52\" id=\"ScriptTask_0s51q52_di\"\u003e\u003comgdc:Bounds height=\"80\" width=\"100\" x=\"881\" y=\"166\"/\u003e\u003c/bpmndi:BPMNShape\u003e\u003cbpmndi:BPMNShape bpmnElement=\"EndEvent_04qz6tc\" id=\"EndEvent_04qz6tc_di\"\u003e\u003comgdc:Bounds height=\"36\" width=\"36\" x=\"1126\" y=\"188\"/\u003e\u003cbpmndi:BPMNLabel\u003e\u003comgdc:Bounds height=\"14\" width=\"0\" x=\"1144\" y=\"227\"/\u003e\u003c/bpmndi:BPMNLabel\u003e\u003c/bpmndi:BPMNShape\u003e\u003cbpmndi:BPMNEdge bpmnElement=\"SequenceFlow_1b6bsw8\" id=\"SequenceFlow_1b6bsw8_di\"\u003e\u003comgdi:waypoint x=\"981\" y=\"206\"/\u003e\u003comgdi:waypoint x=\"1126\" y=\"206\"/\u003e\u003cbpmndi:BPMNLabel\u003e\u003comgdc:Bounds height=\"14\" width=\"0\" x=\"1053.5\" y=\"184\"/\u003e\u003c/bpmndi:BPMNLabel\u003e\u003c/bpmndi:BPMNEdge\u003e\u003cbpmndi:BPMNEdge bpmnElement=\"SequenceFlow_0t3xnav\" id=\"SequenceFlow_0t3xnav_di\"\u003e\u003comgdi:waypoint x=\"744\" y=\"206\"/\u003e\u003comgdi:waypoint x=\"881\" y=\"206\"/\u003e\u003cbpmndi:BPMNLabel\u003e\u003comgdc:Bounds height=\"14\" width=\"0\" x=\"812.5\" y=\"184\"/\u003e\u003c/bpmndi:BPMNLabel\u003e\u003c/bpmndi:BPMNEdge\u003e\u003c/bpmndi:BPMNPlane\u003e\u003c/bpmndi:BPMNDiagram\u003e\u003c/definitions\u003e"
      },
      "content_version": 1,
      "description": "Sets the Microsoft Security Graph alert status to resolved.",
      "export_key": "example_microsoft_security_graph_resolve_alert",
      "last_modified_by": "admin@co3sys.com",
      "last_modified_time": 1792595689361,
      "name": "Example: Microsoft Security Graph Resolve Alert",
      "object_type": "incident",
      "programmatic_name": "example_microsoft_security_graph_resolve_alert",
      "tags": [],
      "uuid": "4198a59f-8d2d-49f5-be94-a91afed26d2e",
      "workflow_id": 213
    },
    {
      "actions": [],
      "content": {
        "version": 1,
        "workflow_id": "example_microsoft_security_graph_update_alert",
        "xml": "\u003c?xml version=\"1.0\" encoding=\"UTF-8\" standalone=\"no\"?\u003e\u003cdefinitions xmlns=\"http://www.omg.org/spec/BPMN/20100524/MODEL\" xmlns:bpmndi=\"http://www.omg.org/spec/BPMN/20100524/DI\" xmlns:omgdc=\"http://www.omg.org/spec/DD/20100524/DC\" xmlns:omgdi=\"http://www.omg.org/spec/DD/20100524/DI\" xmlns:resilient=\"http://resilient.ibm.com/bpmn\" xmlns:xsd=\"http://www.w3.org/2001/XMLSchema\" xmlns:xsi=\"http://www.w3.org/2001/XMLSchema-instance\" targetNamespace=\"http://www.camunda.org/test\"\u003e\u003cprocess id=\"example_microsoft_security_graph_update_alert\" isExecutable=\"true\" name=\"Example: Microsoft Security Graph Update Alert\"\u003e\u003cdocumentation\u003eUpdates alert fields based on input provided in the popup module when the rule is triggered.\n\nFields that can be updated:\nassignedTo\nstatus\nclassification\ndetermination \ncustomDetails\ncomments\u003c/documentation\u003e\u003cstartEvent id=\"StartEvent_155asxm\"\u003e\u003coutgoing\u003eSequenceFlow_0vdjzb6\u003c/outgoing\u003e\u003c/startEvent\u003e\u003cserviceTask id=\"ServiceTask_148dikw\" name=\"Microsoft Security Graph Update A...\" resilient:type=\"function\"\u003e\u003cextensionElements\u003e\u003cresilient:function uuid=\"8e675085-820e-4e5a-983a-3943b558ba26\"\u003e{\"inputs\":{\"f25d5a0f-7f3a-4615-b7e3-41358e2989b4\":{\"input_type\":\"static\",\"static_input\":{\"multiselect_value\":[],\"text_content_value\":{\"format\":\"text\",\"content\":\"{\\n    \\\"assignedTo\\\": \\\"\\\",\\n    \\\"status\\\": \\\"\\\"\\n}\"}}}},\"post_processing_script\":\"# Put the results json into a workflow property so we can call the\\n# convert_json_to_rich_text script to print readable formatted json in an incident note.\\njson_note = {\\\"version\\\": \\\"1.0.\\\",\\n             \\\"header\\\": \\\"Microsoft Security Graph Update Alert\\\",\\n             \\\"json\\\": results.content}\\n\\nworkflow.addProperty(\u0027convert_json_to_rich_text\u0027, json_note)\",\"post_processing_script_language\":\"python3\",\"pre_processing_script\":\"import json\\n\\ninputs.microsoft_security_graph_alert_id = incident.properties.microsoft_security_graph_alert_id\\n\\n# alerts_v2 PATCH writable fields: assignedTo, classification, determination, severity, status.\\n# closedDateTime, feedback, vendorInformation are v1-only \u2014 removed in v2.\\n# comments must be posted to a separate endpoint \u2014 handled by the function component.\\ndata = {}\\n\\nif rule.properties.microsoft_security_graph_alert_assignedto:\\n    data[\\\"assignedTo\\\"] = rule.properties.microsoft_security_graph_alert_assignedto\\n\\nif rule.properties.microsoft_security_graph_alert_status:\\n    data[\\\"status\\\"] = rule.properties.microsoft_security_graph_alert_status\\n\\nif rule.properties.microsoft_security_graph_alert_classification:\\n    data[\\\"classification\\\"] = rule.properties.microsoft_security_graph_alert_classification\\n\\nif rule.properties.microsoft_security_graph_alert_determination:\\n    data[\\\"determination\\\"] = rule.properties.microsoft_security_graph_alert_determination\\n\\n# comments: existing objects from the GET response plus the new one (if provided).\\n# The function component will POST only the new comment to .../alerts_v2/{id}/comments.\\ncomment = rule.properties.microsoft_security_graph_alert_comment if rule.properties.microsoft_security_graph_alert_comment else \\\"\\\"\\nraw_comments = workflow.properties.msg_alert_details.content.comments\\nall_comments = [{\\\"comment\\\": c[\\\"comment\\\"]} for c in raw_comments] if raw_comments else []\\nif comment:\\n    all_comments.append({\\\"comment\\\": comment})\\ndata[\\\"comments\\\"] = all_comments\\n\\ninputs.microsoft_security_graph_alert_data = json.dumps(data)\\n\",\"pre_processing_script_language\":\"python3\",\"result_name\":\"\"}\u003c/resilient:function\u003e\u003c/extensionElements\u003e\u003cincoming\u003eSequenceFlow_19zuy4w\u003c/incoming\u003e\u003coutgoing\u003eSequenceFlow_0k8hn5l\u003c/outgoing\u003e\u003c/serviceTask\u003e\u003cserviceTask id=\"ServiceTask_041hkj1\" name=\"Microsoft Security Graph Get Aler...\" resilient:type=\"function\"\u003e\u003cextensionElements\u003e\u003cresilient:function uuid=\"c0476b6d-9d57-4a98-b74a-a867bdb3f039\"\u003e{\"inputs\":{},\"post_processing_script_language\":\"python3\",\"pre_processing_script\":\"inputs.microsoft_security_graph_alert_id = incident.properties.microsoft_security_graph_alert_id\",\"pre_processing_script_language\":\"python3\",\"result_name\":\"msg_alert_details\"}\u003c/resilient:function\u003e\u003c/extensionElements\u003e\u003cincoming\u003eSequenceFlow_0vdjzb6\u003c/incoming\u003e\u003coutgoing\u003eSequenceFlow_19zuy4w\u003c/outgoing\u003e\u003c/serviceTask\u003e\u003csequenceFlow id=\"SequenceFlow_0vdjzb6\" sourceRef=\"StartEvent_155asxm\" targetRef=\"ServiceTask_041hkj1\"/\u003e\u003csequenceFlow id=\"SequenceFlow_19zuy4w\" sourceRef=\"ServiceTask_041hkj1\" targetRef=\"ServiceTask_148dikw\"/\u003e\u003cendEvent id=\"EndEvent_075up1a\"\u003e\u003cincoming\u003eSequenceFlow_1da9ly4\u003c/incoming\u003e\u003c/endEvent\u003e\u003cscriptTask id=\"ScriptTask_04da6ac\" name=\"Convert json to rich text\"\u003e\u003cextensionElements\u003e\u003cresilient:script uuid=\"f7276ff0-1770-4058-9e89-40ee79c6e41b\"/\u003e\u003c/extensionElements\u003e\u003cincoming\u003eSequenceFlow_0k8hn5l\u003c/incoming\u003e\u003coutgoing\u003eSequenceFlow_1da9ly4\u003c/outgoing\u003e\u003cscript\u003escript\u003c/script\u003e\u003c/scriptTask\u003e\u003csequenceFlow id=\"SequenceFlow_0k8hn5l\" sourceRef=\"ServiceTask_148dikw\" targetRef=\"ScriptTask_04da6ac\"/\u003e\u003csequenceFlow id=\"SequenceFlow_1da9ly4\" sourceRef=\"ScriptTask_04da6ac\" targetRef=\"EndEvent_075up1a\"/\u003e\u003ctextAnnotation id=\"TextAnnotation_1kxxiyt\"\u003e\u003ctext\u003eStart your workflow here\u003c/text\u003e\u003c/textAnnotation\u003e\u003cassociation id=\"Association_1seuj48\" sourceRef=\"StartEvent_155asxm\" targetRef=\"TextAnnotation_1kxxiyt\"/\u003e\u003c/process\u003e\u003cbpmndi:BPMNDiagram id=\"BPMNDiagram_1\"\u003e\u003cbpmndi:BPMNPlane bpmnElement=\"undefined\" id=\"BPMNPlane_1\"\u003e\u003cbpmndi:BPMNShape bpmnElement=\"StartEvent_155asxm\" id=\"StartEvent_155asxm_di\"\u003e\u003comgdc:Bounds height=\"36\" width=\"36\" x=\"162\" y=\"188\"/\u003e\u003cbpmndi:BPMNLabel\u003e\u003comgdc:Bounds height=\"0\" width=\"90\" x=\"157\" y=\"223\"/\u003e\u003c/bpmndi:BPMNLabel\u003e\u003c/bpmndi:BPMNShape\u003e\u003cbpmndi:BPMNShape bpmnElement=\"TextAnnotation_1kxxiyt\" id=\"TextAnnotation_1kxxiyt_di\"\u003e\u003comgdc:Bounds height=\"30\" width=\"100\" x=\"99\" y=\"254\"/\u003e\u003c/bpmndi:BPMNShape\u003e\u003cbpmndi:BPMNEdge bpmnElement=\"Association_1seuj48\" id=\"Association_1seuj48_di\"\u003e\u003comgdi:waypoint x=\"169\" y=\"220\"/\u003e\u003comgdi:waypoint x=\"153\" y=\"254\"/\u003e\u003c/bpmndi:BPMNEdge\u003e\u003cbpmndi:BPMNShape bpmnElement=\"ServiceTask_148dikw\" id=\"ServiceTask_148dikw_di\"\u003e\u003comgdc:Bounds height=\"80\" width=\"100\" x=\"476\" y=\"166\"/\u003e\u003c/bpmndi:BPMNShape\u003e\u003cbpmndi:BPMNShape bpmnElement=\"ServiceTask_041hkj1\" id=\"ServiceTask_041hkj1_di\"\u003e\u003comgdc:Bounds height=\"80\" width=\"100\" x=\"277\" y=\"166\"/\u003e\u003c/bpmndi:BPMNShape\u003e\u003cbpmndi:BPMNEdge bpmnElement=\"SequenceFlow_0vdjzb6\" id=\"SequenceFlow_0vdjzb6_di\"\u003e\u003comgdi:waypoint x=\"198\" y=\"206\"/\u003e\u003comgdi:waypoint x=\"277\" y=\"206\"/\u003e\u003cbpmndi:BPMNLabel\u003e\u003comgdc:Bounds height=\"13\" width=\"0\" x=\"237.5\" y=\"184\"/\u003e\u003c/bpmndi:BPMNLabel\u003e\u003c/bpmndi:BPMNEdge\u003e\u003cbpmndi:BPMNEdge bpmnElement=\"SequenceFlow_19zuy4w\" id=\"SequenceFlow_19zuy4w_di\"\u003e\u003comgdi:waypoint x=\"377\" y=\"206\"/\u003e\u003comgdi:waypoint x=\"476\" y=\"206\"/\u003e\u003cbpmndi:BPMNLabel\u003e\u003comgdc:Bounds height=\"13\" width=\"0\" x=\"426.5\" y=\"184\"/\u003e\u003c/bpmndi:BPMNLabel\u003e\u003c/bpmndi:BPMNEdge\u003e\u003cbpmndi:BPMNShape bpmnElement=\"EndEvent_075up1a\" id=\"EndEvent_075up1a_di\"\u003e\u003comgdc:Bounds height=\"36\" width=\"36\" x=\"913\" y=\"188\"/\u003e\u003cbpmndi:BPMNLabel\u003e\u003comgdc:Bounds height=\"14\" width=\"0\" x=\"931\" y=\"227\"/\u003e\u003c/bpmndi:BPMNLabel\u003e\u003c/bpmndi:BPMNShape\u003e\u003cbpmndi:BPMNShape bpmnElement=\"ScriptTask_04da6ac\" id=\"ScriptTask_04da6ac_di\"\u003e\u003comgdc:Bounds height=\"80\" width=\"100\" x=\"687\" y=\"166\"/\u003e\u003c/bpmndi:BPMNShape\u003e\u003cbpmndi:BPMNEdge bpmnElement=\"SequenceFlow_0k8hn5l\" id=\"SequenceFlow_0k8hn5l_di\"\u003e\u003comgdi:waypoint x=\"576\" y=\"206\"/\u003e\u003comgdi:waypoint x=\"687\" y=\"206\"/\u003e\u003cbpmndi:BPMNLabel\u003e\u003comgdc:Bounds height=\"14\" width=\"0\" x=\"631.5\" y=\"184\"/\u003e\u003c/bpmndi:BPMNLabel\u003e\u003c/bpmndi:BPMNEdge\u003e\u003cbpmndi:BPMNEdge bpmnElement=\"SequenceFlow_1da9ly4\" id=\"SequenceFlow_1da9ly4_di\"\u003e\u003comgdi:waypoint x=\"787\" y=\"206\"/\u003e\u003comgdi:waypoint x=\"913\" y=\"206\"/\u003e\u003cbpmndi:BPMNLabel\u003e\u003comgdc:Bounds height=\"14\" width=\"0\" x=\"850\" y=\"184\"/\u003e\u003c/bpmndi:BPMNLabel\u003e\u003c/bpmndi:BPMNEdge\u003e\u003c/bpmndi:BPMNPlane\u003e\u003c/bpmndi:BPMNDiagram\u003e\u003c/definitions\u003e"
      },
      "content_version": 1,
      "description": "Updates alert fields based on input provided in the popup module when the rule is triggered.\n\nFields that can be updated:\nassignedTo\nstatus\nclassification\ndetermination \ncustomDetails\ncomments",
      "export_key": "example_microsoft_security_graph_update_alert",
      "last_modified_by": "admin@co3sys.com",
      "last_modified_time": 1792595688924,
      "name": "Example: Microsoft Security Graph Update Alert",
      "object_type": "incident",
      "programmatic_name": "example_microsoft_security_graph_update_alert",
      "tags": [],
      "uuid": "b15041be-349c-4b96-bf69-9a30db2ce323",
      "workflow_id": 212
    },
    {
      "actions": [],
      "content": {
        "version": 1,
        "workflow_id": "example_microsoft_security_graph_get_alert_details",
        "xml": "\u003c?xml version=\"1.0\" encoding=\"UTF-8\" standalone=\"no\"?\u003e\u003cdefinitions xmlns=\"http://www.omg.org/spec/BPMN/20100524/MODEL\" xmlns:bpmndi=\"http://www.omg.org/spec/BPMN/20100524/DI\" xmlns:omgdc=\"http://www.omg.org/spec/DD/20100524/DC\" xmlns:omgdi=\"http://www.omg.org/spec/DD/20100524/DI\" xmlns:resilient=\"http://resilient.ibm.com/bpmn\" xmlns:xsd=\"http://www.w3.org/2001/XMLSchema\" xmlns:xsi=\"http://www.w3.org/2001/XMLSchema-instance\" targetNamespace=\"http://www.camunda.org/test\"\u003e\u003cprocess id=\"example_microsoft_security_graph_get_alert_details\" isExecutable=\"true\" name=\"Example: Microsoft Security Graph Get Alert Details\"\u003e\u003cdocumentation\u003eReturns all details of an alert and adds artifacts of certain types based on the results.\u003c/documentation\u003e\u003cstartEvent id=\"StartEvent_155asxm\"\u003e\u003coutgoing\u003eSequenceFlow_02ujy4b\u003c/outgoing\u003e\u003c/startEvent\u003e\u003cserviceTask id=\"ServiceTask_1qrq2z2\" name=\"Microsoft Security Graph Get Aler...\" resilient:type=\"function\"\u003e\u003cextensionElements\u003e\u003cresilient:function uuid=\"c0476b6d-9d57-4a98-b74a-a867bdb3f039\"\u003e{\"inputs\":{},\"post_processing_script\":\"# alerts_v2: user/host data is in \u0027evidence\u0027 array, not userStates/hostStates\\nfor ev in results.content.get(\\\"evidence\\\", []):\\n  ev_type = ev.get(\\\"@odata.type\\\", \\\"\\\")\\n  if \\\"userEvidence\\\" in ev_type:\\n    ua = ev.get(\\\"userAccount\\\", {})\\n    if ua.get(\\\"userPrincipalName\\\"):\\n      incident.addArtifact(\\\"User Account\\\", ua[\\\"userPrincipalName\\\"], \\\"\\\")\\n    if ua.get(\\\"accountName\\\"):\\n      incident.addArtifact(\\\"User Account\\\", ua[\\\"accountName\\\"], \\\"\\\")\\n  elif \\\"deviceEvidence\\\" in ev_type:\\n    if ev.get(\\\"lastIpAddress\\\"):\\n      incident.addArtifact(\\\"IP Address\\\", ev[\\\"lastIpAddress\\\"], \\\"\\\")\\n    if ev.get(\\\"lastExternalIpAddress\\\"):\\n      incident.addArtifact(\\\"IP Address\\\", ev[\\\"lastExternalIpAddress\\\"], \\\"\\\")\\n\\njson_note = {\\n  \\\"version\\\": \\\"1.0.\\\",\\n  \\\"header\\\": \\\"Microsoft Security Graph Get Alert Details\\\",\\n  \\\"json\\\": results.content,\\n  \\\"sort\\\": False\\n}\\n\\nworkflow.addProperty(\u0027convert_json_to_rich_text\u0027, json_note)\",\"post_processing_script_language\":\"python3\",\"pre_processing_script\":\"inputs.microsoft_security_graph_alert_id = incident.properties.microsoft_security_graph_alert_id\",\"pre_processing_script_language\":\"python3\",\"result_name\":\"\"}\u003c/resilient:function\u003e\u003c/extensionElements\u003e\u003cincoming\u003eSequenceFlow_02ujy4b\u003c/incoming\u003e\u003coutgoing\u003eSequenceFlow_05koi9q\u003c/outgoing\u003e\u003c/serviceTask\u003e\u003csequenceFlow id=\"SequenceFlow_02ujy4b\" sourceRef=\"StartEvent_155asxm\" targetRef=\"ServiceTask_1qrq2z2\"/\u003e\u003cscriptTask id=\"ScriptTask_0xqr1u6\" name=\"Convert json to rich text\"\u003e\u003cextensionElements\u003e\u003cresilient:script uuid=\"f7276ff0-1770-4058-9e89-40ee79c6e41b\"/\u003e\u003c/extensionElements\u003e\u003cincoming\u003eSequenceFlow_05koi9q\u003c/incoming\u003e\u003coutgoing\u003eSequenceFlow_10dps91\u003c/outgoing\u003e\u003cscript\u003escript\u003c/script\u003e\u003c/scriptTask\u003e\u003csequenceFlow id=\"SequenceFlow_05koi9q\" sourceRef=\"ServiceTask_1qrq2z2\" targetRef=\"ScriptTask_0xqr1u6\"/\u003e\u003cendEvent id=\"EndEvent_0906oyu\"\u003e\u003cincoming\u003eSequenceFlow_10dps91\u003c/incoming\u003e\u003c/endEvent\u003e\u003csequenceFlow id=\"SequenceFlow_10dps91\" sourceRef=\"ScriptTask_0xqr1u6\" targetRef=\"EndEvent_0906oyu\"/\u003e\u003ctextAnnotation id=\"TextAnnotation_1kxxiyt\"\u003e\u003ctext\u003eStart your workflow here\u003c/text\u003e\u003c/textAnnotation\u003e\u003cassociation id=\"Association_1seuj48\" sourceRef=\"StartEvent_155asxm\" targetRef=\"TextAnnotation_1kxxiyt\"/\u003e\u003c/process\u003e\u003cbpmndi:BPMNDiagram id=\"BPMNDiagram_1\"\u003e\u003cbpmndi:BPMNPlane bpmnElement=\"undefined\" id=\"BPMNPlane_1\"\u003e\u003cbpmndi:BPMNShape bpmnElement=\"StartEvent_155asxm\" id=\"StartEvent_155asxm_di\"\u003e\u003comgdc:Bounds height=\"36\" width=\"36\" x=\"162\" y=\"188\"/\u003e\u003cbpmndi:BPMNLabel\u003e\u003comgdc:Bounds height=\"0\" width=\"90\" x=\"157\" y=\"223\"/\u003e\u003c/bpmndi:BPMNLabel\u003e\u003c/bpmndi:BPMNShape\u003e\u003cbpmndi:BPMNShape bpmnElement=\"TextAnnotation_1kxxiyt\" id=\"TextAnnotation_1kxxiyt_di\"\u003e\u003comgdc:Bounds height=\"30\" width=\"100\" x=\"99\" y=\"254\"/\u003e\u003c/bpmndi:BPMNShape\u003e\u003cbpmndi:BPMNEdge bpmnElement=\"Association_1seuj48\" id=\"Association_1seuj48_di\"\u003e\u003comgdi:waypoint x=\"169\" y=\"220\"/\u003e\u003comgdi:waypoint x=\"153\" y=\"254\"/\u003e\u003c/bpmndi:BPMNEdge\u003e\u003cbpmndi:BPMNShape bpmnElement=\"ServiceTask_1qrq2z2\" id=\"ServiceTask_1qrq2z2_di\"\u003e\u003comgdc:Bounds height=\"80\" width=\"100\" x=\"306\" y=\"166\"/\u003e\u003c/bpmndi:BPMNShape\u003e\u003cbpmndi:BPMNEdge bpmnElement=\"SequenceFlow_02ujy4b\" id=\"SequenceFlow_02ujy4b_di\"\u003e\u003comgdi:waypoint x=\"198\" y=\"206\"/\u003e\u003comgdi:waypoint x=\"306\" y=\"206\"/\u003e\u003cbpmndi:BPMNLabel\u003e\u003comgdc:Bounds height=\"13\" width=\"0\" x=\"252\" y=\"184\"/\u003e\u003c/bpmndi:BPMNLabel\u003e\u003c/bpmndi:BPMNEdge\u003e\u003cbpmndi:BPMNShape bpmnElement=\"ScriptTask_0xqr1u6\" id=\"ScriptTask_0xqr1u6_di\"\u003e\u003comgdc:Bounds height=\"80\" width=\"100\" x=\"592\" y=\"166\"/\u003e\u003c/bpmndi:BPMNShape\u003e\u003cbpmndi:BPMNEdge bpmnElement=\"SequenceFlow_05koi9q\" id=\"SequenceFlow_05koi9q_di\"\u003e\u003comgdi:waypoint x=\"406\" y=\"206\"/\u003e\u003comgdi:waypoint x=\"592\" y=\"206\"/\u003e\u003cbpmndi:BPMNLabel\u003e\u003comgdc:Bounds height=\"14\" width=\"0\" x=\"499\" y=\"184\"/\u003e\u003c/bpmndi:BPMNLabel\u003e\u003c/bpmndi:BPMNEdge\u003e\u003cbpmndi:BPMNShape bpmnElement=\"EndEvent_0906oyu\" id=\"EndEvent_0906oyu_di\"\u003e\u003comgdc:Bounds height=\"36\" width=\"36\" x=\"864\" y=\"188\"/\u003e\u003cbpmndi:BPMNLabel\u003e\u003comgdc:Bounds height=\"14\" width=\"0\" x=\"882\" y=\"227\"/\u003e\u003c/bpmndi:BPMNLabel\u003e\u003c/bpmndi:BPMNShape\u003e\u003cbpmndi:BPMNEdge bpmnElement=\"SequenceFlow_10dps91\" id=\"SequenceFlow_10dps91_di\"\u003e\u003comgdi:waypoint x=\"692\" y=\"206\"/\u003e\u003comgdi:waypoint x=\"864\" y=\"206\"/\u003e\u003cbpmndi:BPMNLabel\u003e\u003comgdc:Bounds height=\"14\" width=\"0\" x=\"778\" y=\"184\"/\u003e\u003c/bpmndi:BPMNLabel\u003e\u003c/bpmndi:BPMNEdge\u003e\u003c/bpmndi:BPMNPlane\u003e\u003c/bpmndi:BPMNDiagram\u003e\u003c/definitions\u003e"
      },
      "content_version": 1,
      "description": "Returns all details of an alert and adds artifacts of certain types based on the results.",
      "export_key": "example_microsoft_security_graph_get_alert_details",
      "last_modified_by": "admin@co3sys.com",
      "last_modified_time": 1792595688477,
      "name": "Example: Microsoft Security Graph Get Alert Details",
      "object_type": "incident",
      "programmatic_name": "example_microsoft_security_graph_get_alert_details",
      "tags": [],
      "uuid": "e17f4a6a-4018-480b-8dcb-c35b6a764696",
      "workflow_id": 211
    }
  ],
  "workspaces": []
}
