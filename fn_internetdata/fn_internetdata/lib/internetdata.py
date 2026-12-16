# -*- coding: utf-8 -*-
# Copyright (c) 2026 Mslm Dev. Licensed under the MIT License.

"""InternetData's API for the app: one IP address's answer, and the key's details for the selftest."""

import ipaddress

from resilient_lib import IntegrationError

PACKAGE_NAME = "fn_internetdata"
VERSION = "1.0.0"
USER_AGENT = "internetdata-qradar-soar/{0}".format(VERSION)
API = "https://api.internetdata.io"
TIMEOUT = 15

# Each detection the answer can raise, as the note and the results name it.
DETECTIONS = [
    ("is_vpn", "vpn"),
    ("is_tor", "tor"),
    ("is_relay", "privacy relay"),
    ("is_resproxy", "residential proxy"),
    ("is_dcproxy", "datacenter proxy"),
    ("is_ispproxy", "ISP proxy"),
    ("is_mobproxy", "mobile proxy"),
    ("is_pubproxy", "public proxy"),
    ("is_hosting", "hosting"),
]

# Lists that run to thousands of rows on a busy address: the results keep their counts.
LONG_LISTS = ("hosted_domains", "reverse_ip")


def message(err):
    """An IntegrationError's own words: its str() wraps them in quotes."""
    return getattr(err, "value", None) or str(err)


def valid_ip(value):
    """The address as written, trimmed, or None when it is no IPv4 or IPv6 address."""
    candidate = (value or "").strip()
    try:
        ipaddress.ip_address(candidate)
    except ValueError:
        return None
    return candidate


def look_up(rc, app_configs, ip):
    """InternetData's answer for one address, with the detections it raised listed under `detections`."""
    answer = _get(rc, app_configs, "/{0}".format(ip))
    answer["detections"] = [name for flag, name in DETECTIONS if answer.get(flag) is True]
    for key in LONG_LISTS:
        rows = answer.pop(key, None)
        if isinstance(rows, list):
            answer["num_{0}".format(key)] = len(rows)
    answer.pop("cap_reached", None)
    return answer


def entitlement(rc, app_configs):
    """The key's plan and usage, which spends no lookup."""
    return _get(rc, app_configs, "/api/v1/entitlement")


def _get(rc, app_configs, path):
    key = (getattr(app_configs, "api_key", None) or "").strip()
    if not key or key.startswith("<"):
        raise IntegrationError("Set api_key in the [{0}] section of app.config.".format(PACKAGE_NAME))
    base = (getattr(app_configs, "api_base", None) or API).rstrip("/")
    response = rc.execute(
        "get",
        base + path,
        headers={"Authorization": "Bearer " + key, "User-Agent": USER_AGENT, "Accept": "application/json"},
        timeout=TIMEOUT,
        # Every answer comes back as it is: execute wraps an error raised here as "Retry limit exceeded".
        callback=lambda answered: answered,
    )
    if response.status_code >= 400:
        raise _refusal(response)
    try:
        answer = response.json()
    except ValueError:
        raise IntegrationError("InternetData's API answered with something that is not JSON.")
    if not isinstance(answer, dict):
        raise IntegrationError("InternetData's API answered with something that is not a JSON object.")
    return answer


def _refusal(response):
    """A refused request as an IntegrationError in the API's own words."""
    try:
        message = response.json().get("error")
    except (ValueError, AttributeError):
        message = None
    if response.status_code == 401:
        return IntegrationError("InternetData rejected the API key. Check api_key in app.config.")
    if response.status_code == 429 and not response.headers.get("Retry-After"):
        return IntegrationError("Your InternetData organization has used its quota, so the lookup was refused.")
    return IntegrationError("InternetData's API answered {0}: {1}".format(response.status_code, message or response.reason))
