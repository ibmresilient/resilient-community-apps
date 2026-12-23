# -*- coding: utf-8 -*-
# (c) Copyright IBM Corp. 2018, 2026. All Rights Reserved.
# Generated with resilient-sdk v51.0.9.2

"""Generate the SOAR customizations required for fn_shodan"""

import base64
import os
import io
try:
    from resilient import ImportDefinition
except ImportError:
    # Support Apps running on resilient-circuits < v35.0.195
    from resilient_circuits.util import ImportDefinition

RES_FILE = "data/export.res"


def codegen_reload_data():
    """
    Parameters required reload codegen for the fn_shodan package
    """
    return {
        "package": u"fn_shodan",
        "message_destinations": [
            u"fn_shodan"
        ],
        "functions": [
            u"shodan_lookup"
        ],
        "workflows": [
            u"example_shodan_host_lookup"
        ],
        "actions": [
            u"Example: Shodan Host Lookup"
        ],
        "incident_fields": [],
        "incident_artifact_types": [],
        "incident_types": [],
        "datatables": [],
        "automatic_tasks": [],
        "scripts": [],
        "playbooks": [],
    }


def customization_data(client=None):
    """
    Returns a Generator of ImportDefinitions (Customizations).
    Install them using `resilient-circuits customize`

    IBM SOAR Platform Version: 51.0.10.0.21014

    Contents:
    - Message Destinations:
        - fn_shodan
    - Functions:
        - shodan_lookup
    - Workflows:
        - example_shodan_host_lookup
    - Rules:
        - Example: Shodan Host Lookup
    """

    res_file = os.path.join(os.path.dirname(__file__), RES_FILE)
    if not os.path.isfile(res_file):
        raise FileNotFoundError("{} not found".format(RES_FILE))

    with io.open(res_file, mode='rt') as f:
        b64_data = base64.b64encode(f.read().encode('utf-8'))
        yield ImportDefinition(b64_data)