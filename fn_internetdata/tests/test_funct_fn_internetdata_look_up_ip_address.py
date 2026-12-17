# -*- coding: utf-8 -*-
# Generated with resilient-sdk v51.0.9.2
"""Tests using pytest_resilient_circuits, with requests_mock standing in for InternetData's API"""

import json
import os

import pytest
from resilient_circuits import FunctionResult, SubmitTestFunction
from resilient_circuits.util import get_function_definition

from fn_internetdata.lib.internetdata import USER_AGENT, valid_ip

PACKAGE_NAME = "fn_internetdata"
FUNCTION_NAME = "fn_internetdata_look_up_ip_address"

# app.config for the test app: a key, so the function calls the (mocked) API.
config_data = """[fn_internetdata]
api_key = test-key
"""

# Provide a simulation of the Resilient REST API
resilient_mock = "pytest_resilient_circuits.BasicResilientMock"

TOR = json.load(open(os.path.join(os.path.dirname(__file__), "data", "answer_tor.json")))
URL = "https://api.internetdata.io/185.220.101.1"


def call_function(circuits, function_params, timeout=5):
    evt = SubmitTestFunction(FUNCTION_NAME, function_params)
    circuits.manager.fire(evt)
    exception_event = circuits.watcher.wait("exception", parent=None, timeout=timeout)
    if exception_event is not False:
        raise exception_event.args[1]
    event = circuits.watcher.wait(FUNCTION_NAME + "_result", parent=evt, timeout=timeout)
    assert event
    assert isinstance(event.kwargs["result"], FunctionResult)
    pytest.wait_for(event, "complete", True)
    return event.kwargs["result"].value


class TestFnInternetDataLookUpIpAddress:
    """Tests for the fn_internetdata_look_up_ip_address function"""

    def test_function_definition(self):
        assert get_function_definition(PACKAGE_NAME, FUNCTION_NAME) is not None

    def test_an_address_is_looked_up_and_its_detections_listed(self, circuits_app, requests_mock):
        requests_mock.get(URL, json=TOR)
        results = call_function(circuits_app, {"internetdata_ip": " 185.220.101.1 "})
        assert results["success"] is True
        content = results["content"]
        assert content["detections"] == ["tor", "residential proxy", "public proxy", "hosting"]
        assert content["abuse"]["email"] == "abuse@artikel10.org"
        assert "hosted_domains" not in content and content["num_hosted_domains"] == 2
        assert "cap_reached" not in content
        sent = requests_mock.last_request.headers
        assert sent["Authorization"] == "Bearer test-key"
        assert sent["User-Agent"] == USER_AGENT

    def test_a_rejected_key_fails_with_a_reason_the_note_shows(self, circuits_app, requests_mock):
        requests_mock.get(URL, status_code=401, json={"error": "invalid API key"})
        results = call_function(circuits_app, {"internetdata_ip": "185.220.101.1"})
        assert results["success"] is False
        assert "rejected the API key" in results["reason"]

    def test_a_spent_quota_is_named(self, circuits_app, requests_mock):
        requests_mock.get(URL, status_code=429, json={"error": "quota used"})
        results = call_function(circuits_app, {"internetdata_ip": "185.220.101.1"})
        assert results["success"] is False
        assert "used its quota" in results["reason"]

    def test_a_throttle_is_reported_in_the_apis_words(self, circuits_app, requests_mock):
        requests_mock.get(URL, status_code=429, headers={"Retry-After": "30"}, json={"error": "slow down"})
        results = call_function(circuits_app, {"internetdata_ip": "185.220.101.1"})
        assert results["success"] is False
        assert results["reason"] == "InternetData's API answered 429: slow down"

    def test_something_other_than_an_address_is_never_sent(self, circuits_app, requests_mock):
        results = call_function(circuits_app, {"internetdata_ip": "example.com"})
        assert results["success"] is False
        assert "not an IPv4 or IPv6 address" in results["reason"]
        assert requests_mock.call_count == 0


def test_valid_ip():
    assert valid_ip("2001:db8::1") == "2001:db8::1"
    assert valid_ip(" 8.8.8.8\n") == "8.8.8.8"
    assert valid_ip("8.8.8") is None
    assert valid_ip(None) is None
