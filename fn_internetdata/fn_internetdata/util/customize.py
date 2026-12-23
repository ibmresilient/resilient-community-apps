# -*- coding: utf-8 -*-
# Copyright (c) 2026 Mslm Dev. Licensed under the MIT License.
# Generated with resilient-sdk v51.0.9.2

"""Generate the SOAR customizations required for fn_internetdata"""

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
    Parameters required reload codegen for the fn_internetdata package
    """
    return {
        "package": u"fn_internetdata",
        "message_destinations": [
            u"fn_internetdata"
        ],
        "functions": [
            u"fn_internetdata_look_up_ip_address"
        ],
        "workflows": [
            u"example_internetdata_look_up_ip_address"
        ],
        "actions": [
            u"InternetData: Look Up IP Address"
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

    IBM SOAR Platform Version: 51.0.0.0.9339

    Contents:
    - Message Destinations:
        - fn_internetdata
    - Functions:
        - fn_internetdata_look_up_ip_address
    - Workflows:
        - example_internetdata_look_up_ip_address
    - Rules:
        - InternetData: Look Up IP Address
    """

    res_file = os.path.join(os.path.dirname(__file__), RES_FILE)
    if not os.path.isfile(res_file):
        raise FileNotFoundError("{} not found".format(RES_FILE))

    with io.open(res_file, mode='rt') as f:
        b64_data = base64.b64encode(f.read().encode('utf-8'))
        yield ImportDefinition(b64_data)