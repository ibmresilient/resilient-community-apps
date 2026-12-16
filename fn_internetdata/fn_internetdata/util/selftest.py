# -*- coding: utf-8 -*-
# Copyright (c) 2026 Mslm Dev. Licensed under the MIT License.
# Generated with resilient-sdk v51.0.9.2

"""
Checks the API key against InternetData, spending no lookup.
Usage:
    resilient-circuits selftest -l fn-internetdata
"""

import logging

from resilient_lib import IntegrationError, RequestsCommon

from fn_internetdata.lib.internetdata import PACKAGE_NAME, entitlement, message

log = logging.getLogger(__name__)
log.setLevel(logging.INFO)
log.addHandler(logging.StreamHandler())


class _Configs(object):
    def __init__(self, section):
        self.__dict__.update(section)


def selftest_function(opts):
    """Reads the key's details from InternetData: success when the key is accepted, failure with the reason otherwise."""
    section = opts.get(PACKAGE_NAME, {})
    try:
        entitlement(RequestsCommon(opts, section), _Configs(section))
    except IntegrationError as err:
        return {"state": "failure", "reason": message(err)}
    except Exception as err:  # pylint: disable=broad-except
        return {"state": "failure", "reason": "InternetData's API couldn't be reached: {0}".format(err)}
    return {"state": "success", "reason": "InternetData accepted the API key."}
