{
  "action_order": [],
  "actions": [
    {
      "automations": [],
      "conditions": [
        {
          "evaluation_id": null,
          "field_name": "artifact.type",
          "method": "equals",
          "type": null,
          "value": "IP Address"
        },
        {
          "evaluation_id": null,
          "field_name": "artifact.value",
          "method": "has_a_value",
          "type": null,
          "value": null
        }
      ],
      "enabled": true,
      "export_key": "InternetData: Look Up IP Address",
      "id": 447,
      "logic_type": "all",
      "message_destinations": [],
      "name": "InternetData: Look Up IP Address",
      "object_type": "artifact",
      "tags": [],
      "timeout_seconds": 86400,
      "type": 1,
      "uuid": "c75d19fa-c71f-4af3-bfae-276fddbea0e3",
      "view_items": [],
      "workflows": [
        "example_internetdata_look_up_ip_address"
      ]
    }
  ],
  "apps": [],
  "automatic_tasks": [],
  "case_matching_profiles": [],
  "export_date": 1742995405413,
  "export_format_version": 2,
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
      "export_key": "__function/internetdata_ip",
      "hide_notification": false,
      "id": 2998,
      "input_type": "text",
      "internal": false,
      "is_tracked": false,
      "name": "internetdata_ip",
      "operation_perms": {},
      "operations": [],
      "placeholder": "8.8.8.8",
      "prefix": null,
      "read_only": false,
      "required": "always",
      "rich_text": false,
      "tags": [],
      "templates": [],
      "text": "internetdata_ip",
      "tooltip": "The IPv4 or IPv6 address to look up.",
      "type_id": 11,
      "uuid": "8acfb996-df40-438b-96e6-62dbbc989a5e",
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
      "uuid": "6cda8670-8aaf-4ea7-8e8d-bb11de701f8a"
    }
  ],
  "functions": [
    {
      "created_date": 1742990201336,
      "description": {
        "content": "Looks up an IP address with InternetData: its location, network and ASN, the company, the abuse contact, and whether it is a VPN, a proxy, a Tor node, a privacy relay or hosting.",
        "format": "text"
      },
      "destination_handle": "fn_internetdata",
      "display_name": "InternetData: Look Up IP Address",
      "export_key": "fn_internetdata_look_up_ip_address",
      "id": 305,
      "last_modified_by": {
        "display_name": "Resilient Sysadmin",
        "id": 39,
        "name": "shresh@example.com",
        "type": "user"
      },
      "last_modified_time": 1742990201336,
      "name": "fn_internetdata_look_up_ip_address",
      "output_description": {
        "content": null,
        "format": "text"
      },
      "tags": [],
      "uuid": "842c5cc6-54de-49d5-b3c1-7f30356ff7c3",
      "version": 0,
      "view_items": [
        {
          "content": "8acfb996-df40-438b-96e6-62dbbc989a5e",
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
          "name": "Example: InternetData: Look Up IP Address",
          "object_type": "artifact",
          "programmatic_name": "example_internetdata_look_up_ip_address",
          "tags": [],
          "uuid": null,
          "workflow_id": 420
        }
      ]
    }
  ],
  "geos": null,
  "groups": null,
  "id": 76,
  "inbound_destinations": [],
  "inbound_mailboxes": null,
  "incident_artifact_types": [],
  "incident_types": [
    {
      "create_date": 1797401850261,
      "description": "Customization Packages (internal)",
      "enabled": false,
      "export_key": "Customization Packages (internal)",
      "hidden": false,
      "id": 0,
      "name": "Customization Packages (internal)",
      "parent_id": null,
      "system": false,
      "update_date": 1797401850261,
      "uuid": "4dec580d-c34d-4949-a053-2c040449d2a5"
    }
  ],
  "layouts": [],
  "locale": null,
  "message_destinations": [
    {
      "api_keys": [
        "dde122e3-f984-4ca3-be61-8a360aa9d935"
      ],
      "destination_type": 0,
      "expect_ack": true,
      "export_key": "fn_internetdata",
      "name": "InternetData",
      "programmatic_name": "fn_internetdata",
      "tags": [],
      "users": [
        "shresh@example.com"
      ],
      "uuid": "c8bceb00-cc39-4ff2-9184-664671b7cbc8"
    }
  ],
  "notifications": null,
  "overrides": null,
  "phases": [],
  "playbooks": [],
  "regulators": null,
  "roles": [],
  "scripts": [],
  "server_version": {
    "build_number": 9339,
    "f": 0,
    "m": 0,
    "major": 0,
    "minor": 0,
    "r": 0,
    "v": 51,
    "version": "51.0.0.0.9339"
  },
  "tags": [],
  "task_order": [],
  "timeframes": null,
  "types": [],
  "workflows": [
    {
      "actions": [],
      "content": {
        "version": 2,
        "workflow_id": "example_internetdata_look_up_ip_address",
        "xml": "\u003c?xml version=\"1.0\" encoding=\"UTF-8\" standalone=\"no\"?\u003e\u003cdefinitions xmlns=\"http://www.omg.org/spec/BPMN/20100524/MODEL\" xmlns:bpmndi=\"http://www.omg.org/spec/BPMN/20100524/DI\" xmlns:omgdc=\"http://www.omg.org/spec/DD/20100524/DC\" xmlns:omgdi=\"http://www.omg.org/spec/DD/20100524/DI\" xmlns:resilient=\"http://resilient.ibm.com/bpmn\" xmlns:xsd=\"http://www.w3.org/2001/XMLSchema\" xmlns:xsi=\"http://www.w3.org/2001/XMLSchema-instance\" targetNamespace=\"http://www.camunda.org/test\"\u003e\u003cprocess id=\"example_internetdata_look_up_ip_address\" isExecutable=\"true\" name=\"Example: InternetData: Look Up IP Address\"\u003e\u003cdocumentation\u003eLooks up an IP Address artifact with InternetData and writes the answer as a note on the incident.\u003c/documentation\u003e\u003cstartEvent id=\"StartEvent_155asxm\"\u003e\u003coutgoing\u003eSequenceFlow_0hsksbl\u003c/outgoing\u003e\u003c/startEvent\u003e\u003cserviceTask id=\"ServiceTask_1gjdozd\" name=\"InternetData: Look Up IP Address\" resilient:type=\"function\"\u003e\u003cextensionElements\u003e\u003cresilient:function uuid=\"842c5cc6-54de-49d5-b3c1-7f30356ff7c3\"\u003e{\"inputs\": {}, \"post_processing_script\": \"# Writes InternetData\u0027s answer for the IP Address artifact as a rich-text note on the incident.\\ncontent = results.get(\\\"content\\\") or {}\\nip = results.get(\\\"inputs\\\", {}).get(\\\"internetdata_ip\\\") or artifact.value\\n\\n\\ndef cell(value):\\n    # The note is HTML, and whoever runs an address picks its hostname and company.\\n    if value in (None, \\\"\\\", []):\\n        return \\\"-\\\"\\n    return u\\\"{0}\\\".format(value).replace(\\\"\u0026amp;\\\", \\\"\u0026amp;amp;\\\").replace(\\\"\u0026lt;\\\", \\\"\u0026amp;lt;\\\").replace(\\\"\u0026gt;\\\", \\\"\u0026amp;gt;\\\")\\n\\n\\nif not results.get(\\\"success\\\") or not content:\\n    incident.addNote(helper.createRichText(\\n        u\\\"\u0026lt;b\u0026gt;InternetData\u0026lt;/b\u0026gt; could not look up \u0026lt;b\u0026gt;{0}\u0026lt;/b\u0026gt;: {1}\\\".format(cell(ip), cell(results.get(\\\"reason\\\")))))\\nelse:\\n    location = content.get(\\\"location\\\") or {}\\n    asn = content.get(\\\"asn\\\") or {}\\n    company = content.get(\\\"company\\\") or {}\\n    abuse = content.get(\\\"abuse\\\") or {}\\n    vpn = content.get(\\\"vpn\\\") or {}\\n    detections = content.get(\\\"detections\\\") or []\\n    venue = content.get(\\\"place\\\") or {}\\n    kind = (venue.get(\\\"category\\\") or \\\"\\\").replace(\\\"_\\\", \\\" \\\")\\n    place = u\\\", \\\".join([part for part in [location.get(\\\"city\\\"), location.get(\\\"region\\\"), location.get(\\\"country_name\\\") or location.get(\\\"country\\\")] if part])\\n    rows = [\\n        (u\\\"Detections\\\", u\\\", \\\".join(detections) if detections else u\\\"none of the checks this key covers\\\"),\\n        (u\\\"VPN provider\\\", vpn.get(\\\"provider_name\\\")),\\n        (u\\\"Location\\\", place),\\n        (u\\\"Place\\\", u\\\"{0} ({1})\\\".format(venue[\\\"name\\\"], kind) if venue.get(\\\"name\\\") and kind else venue.get(\\\"name\\\")),\\n        (u\\\"Network\\\", u\\\"AS{0} {1}\\\".format(asn.get(\\\"asn\\\"), asn.get(\\\"name\\\") or u\\\"\\\") if asn.get(\\\"asn\\\") else None),\\n        (u\\\"Prefix\\\", asn.get(\\\"prefix\\\")),\\n        (u\\\"Company\\\", company.get(\\\"name\\\")),\\n        (u\\\"Abuse contact\\\", abuse.get(\\\"email\\\")),\\n        (u\\\"Hostname\\\", content.get(\\\"hostname\\\")),\\n    ]\\n    body = u\\\"\\\".join([u\\\"\u0026lt;tr\u0026gt;\u0026lt;td\u0026gt;\u0026lt;b\u0026gt;{0}\u0026lt;/b\u0026gt;\u0026lt;/td\u0026gt;\u0026lt;td\u0026gt;{1}\u0026lt;/td\u0026gt;\u0026lt;/tr\u0026gt;\\\".format(name, cell(value)) for name, value in rows])\\n    incident.addNote(helper.createRichText(u\\\"\u0026lt;b\u0026gt;InternetData\u0026lt;/b\u0026gt; for \u0026lt;b\u0026gt;{0}\u0026lt;/b\u0026gt;\u0026lt;br\u0026gt;\u0026lt;table\u0026gt;{1}\u0026lt;/table\u0026gt;\\\".format(cell(ip), body)))\\n\", \"post_processing_script_language\": \"python3\", \"pre_processing_script\": \"inputs.internetdata_ip = artifact.value\", \"pre_processing_script_language\": \"python3\"}\u003c/resilient:function\u003e\u003c/extensionElements\u003e\u003cincoming\u003eSequenceFlow_0hsksbl\u003c/incoming\u003e\u003coutgoing\u003eSequenceFlow_0eut4wi\u003c/outgoing\u003e\u003c/serviceTask\u003e\u003cendEvent id=\"EndEvent_05atajz\"\u003e\u003cincoming\u003eSequenceFlow_0eut4wi\u003c/incoming\u003e\u003c/endEvent\u003e\u003csequenceFlow id=\"SequenceFlow_0eut4wi\" sourceRef=\"ServiceTask_1gjdozd\" targetRef=\"EndEvent_05atajz\"/\u003e\u003csequenceFlow id=\"SequenceFlow_0hsksbl\" sourceRef=\"StartEvent_155asxm\" targetRef=\"ServiceTask_1gjdozd\"/\u003e\u003ctextAnnotation id=\"TextAnnotation_1kxxiyt\"\u003e\u003ctext\u003eStart your workflow here\u003c/text\u003e\u003c/textAnnotation\u003e\u003cassociation id=\"Association_1seuj48\" sourceRef=\"StartEvent_155asxm\" targetRef=\"TextAnnotation_1kxxiyt\"/\u003e\u003ctextAnnotation id=\"TextAnnotation_1qdie0n\"\u003e\u003ctext\u003eTakes an IP Address artifacts value as its only input\u003c/text\u003e\u003c/textAnnotation\u003e\u003cassociation id=\"Association_0pk3eoq\" sourceRef=\"ServiceTask_1gjdozd\" targetRef=\"TextAnnotation_1qdie0n\"/\u003e\u003ctextAnnotation id=\"TextAnnotation_0krthct\"\u003e\u003ctext\u003eOutputs enrichment information for the given IP\u003c/text\u003e\u003c/textAnnotation\u003e\u003cassociation id=\"Association_05f3er1\" sourceRef=\"ServiceTask_1gjdozd\" targetRef=\"TextAnnotation_0krthct\"/\u003e\u003c/process\u003e\u003cbpmndi:BPMNDiagram id=\"BPMNDiagram_1\"\u003e\u003cbpmndi:BPMNPlane bpmnElement=\"undefined\" id=\"BPMNPlane_1\"\u003e\u003cbpmndi:BPMNShape bpmnElement=\"StartEvent_155asxm\" id=\"StartEvent_155asxm_di\"\u003e\u003comgdc:Bounds height=\"36\" width=\"36\" x=\"162\" y=\"188\"/\u003e\u003cbpmndi:BPMNLabel\u003e\u003comgdc:Bounds height=\"0\" width=\"90\" x=\"157\" y=\"223\"/\u003e\u003c/bpmndi:BPMNLabel\u003e\u003c/bpmndi:BPMNShape\u003e\u003cbpmndi:BPMNShape bpmnElement=\"TextAnnotation_1kxxiyt\" id=\"TextAnnotation_1kxxiyt_di\"\u003e\u003comgdc:Bounds height=\"30\" width=\"100\" x=\"99\" y=\"254\"/\u003e\u003c/bpmndi:BPMNShape\u003e\u003cbpmndi:BPMNEdge bpmnElement=\"Association_1seuj48\" id=\"Association_1seuj48_di\"\u003e\u003comgdi:waypoint x=\"169\" y=\"220\"/\u003e\u003comgdi:waypoint x=\"153\" y=\"254\"/\u003e\u003c/bpmndi:BPMNEdge\u003e\u003cbpmndi:BPMNShape bpmnElement=\"ServiceTask_1gjdozd\" id=\"ServiceTask_1gjdozd_di\"\u003e\u003comgdc:Bounds height=\"80\" width=\"100\" x=\"380\" y=\"166\"/\u003e\u003c/bpmndi:BPMNShape\u003e\u003cbpmndi:BPMNShape bpmnElement=\"EndEvent_05atajz\" id=\"EndEvent_05atajz_di\"\u003e\u003comgdc:Bounds height=\"36\" width=\"36\" x=\"671\" y=\"188\"/\u003e\u003cbpmndi:BPMNLabel\u003e\u003comgdc:Bounds height=\"13\" width=\"0\" x=\"689\" y=\"227\"/\u003e\u003c/bpmndi:BPMNLabel\u003e\u003c/bpmndi:BPMNShape\u003e\u003cbpmndi:BPMNEdge bpmnElement=\"SequenceFlow_0eut4wi\" id=\"SequenceFlow_0eut4wi_di\"\u003e\u003comgdi:waypoint x=\"480\" y=\"206\"/\u003e\u003comgdi:waypoint x=\"671\" y=\"206\"/\u003e\u003cbpmndi:BPMNLabel\u003e\u003comgdc:Bounds height=\"13\" width=\"0\" x=\"575.5\" y=\"184.5\"/\u003e\u003c/bpmndi:BPMNLabel\u003e\u003c/bpmndi:BPMNEdge\u003e\u003cbpmndi:BPMNEdge bpmnElement=\"SequenceFlow_0hsksbl\" id=\"SequenceFlow_0hsksbl_di\"\u003e\u003comgdi:waypoint x=\"198\" y=\"206\"/\u003e\u003comgdi:waypoint x=\"380\" y=\"206\"/\u003e\u003cbpmndi:BPMNLabel\u003e\u003comgdc:Bounds height=\"13\" width=\"0\" x=\"289\" y=\"184.5\"/\u003e\u003c/bpmndi:BPMNLabel\u003e\u003c/bpmndi:BPMNEdge\u003e\u003cbpmndi:BPMNShape bpmnElement=\"TextAnnotation_1qdie0n\" id=\"TextAnnotation_1qdie0n_di\"\u003e\u003comgdc:Bounds height=\"76\" width=\"156\" x=\"217\" y=\"73\"/\u003e\u003c/bpmndi:BPMNShape\u003e\u003cbpmndi:BPMNEdge bpmnElement=\"Association_0pk3eoq\" id=\"Association_0pk3eoq_di\"\u003e\u003comgdi:waypoint x=\"383\" y=\"173\"/\u003e\u003comgdi:waypoint x=\"349\" y=\"149\"/\u003e\u003c/bpmndi:BPMNEdge\u003e\u003cbpmndi:BPMNShape bpmnElement=\"TextAnnotation_0krthct\" id=\"TextAnnotation_0krthct_di\"\u003e\u003comgdc:Bounds height=\"71\" width=\"140\" x=\"523\" y=\"75\"/\u003e\u003c/bpmndi:BPMNShape\u003e\u003cbpmndi:BPMNEdge bpmnElement=\"Association_05f3er1\" id=\"Association_05f3er1_di\"\u003e\u003comgdi:waypoint x=\"480\" y=\"177\"/\u003e\u003comgdi:waypoint x=\"533\" y=\"146\"/\u003e\u003c/bpmndi:BPMNEdge\u003e\u003c/bpmndi:BPMNPlane\u003e\u003c/bpmndi:BPMNDiagram\u003e\u003c/definitions\u003e"
      },
      "content_version": 2,
      "description": "Looks up an IP Address artifact with InternetData and writes the answer as a note on the incident.",
      "export_key": "example_internetdata_look_up_ip_address",
      "last_modified_by": "shresh@example.com",
      "last_modified_time": 1742991342520,
      "name": "Example: InternetData: Look Up IP Address",
      "object_type": "artifact",
      "programmatic_name": "example_internetdata_look_up_ip_address",
      "tags": [],
      "uuid": "ebfcc8fc-3715-425a-9539-3b70194f6215",
      "workflow_id": 420
    }
  ],
  "workspaces": []
}
