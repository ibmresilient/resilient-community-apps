# -*- coding: utf-8 -*-
# Copyright (c) 2026 Mslm Dev. Licensed under the MIT License.
# Generated with resilient-sdk v51.0.9.2

"""Generate a default configuration-file section for fn_internetdata"""


def config_section_data():
    """
    Produce add the default configuration section to app.config,
    for fn_internetdata when called by `resilient-circuits config [-c|-u]`
    """
    config_data = u"""[fn_internetdata]
# An API key from https://app.internetdata.io/api/keys: a free key, with no card.
api_key = <your-api-key>
#
# Optional: a proxy for the app's requests to InternetData.
#https_proxy = https://your.proxy.com
"""
    return config_data
