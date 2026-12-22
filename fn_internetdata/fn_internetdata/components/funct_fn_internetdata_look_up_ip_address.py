# -*- coding: utf-8 -*-
# Copyright (c) 2026 Mslm Dev. Licensed under the MIT License.
# Generated with resilient-sdk v51.0.9.2

"""AppFunction implementation"""

from resilient_circuits import AppFunctionComponent, app_function, FunctionResult
from resilient_lib import IntegrationError, validate_fields

from fn_internetdata.lib.internetdata import PACKAGE_NAME, look_up, message, valid_ip

FN_NAME = "fn_internetdata_look_up_ip_address"


class FunctionComponent(AppFunctionComponent):
    """Component that implements function 'fn_internetdata_look_up_ip_address'"""

    def __init__(self, opts):
        super(FunctionComponent, self).__init__(opts, PACKAGE_NAME)

    @app_function(FN_NAME)
    def _app_function(self, fn_inputs):
        """
        Function: Looks up an IP address with InternetData: its location, network and ASN, the company, the abuse
        contact, and whether it is a VPN, a proxy, a Tor node, a privacy relay or hosting.
        Inputs:
            -   fn_inputs.internetdata_ip
        """
        validate_fields(["internetdata_ip"], fn_inputs)
        ip = valid_ip(fn_inputs.internetdata_ip)
        if ip is None:
            yield FunctionResult({}, success=False, reason="'{0}' is not an IPv4 or IPv6 address.".format(
                fn_inputs.internetdata_ip))
            return

        yield self.status_message("Looking up {0} with InternetData".format(ip))
        try:
            answer = look_up(self.rc, self.app_configs, ip)
        except IntegrationError as err:
            yield FunctionResult({}, success=False, reason=message(err))
            return
        yield self.status_message("InternetData answered for {0}: {1}".format(
            ip, ", ".join(answer["detections"]) or "nothing detected"))
        yield FunctionResult(answer)
