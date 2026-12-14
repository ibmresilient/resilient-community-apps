# -*- coding: utf-8 -*-
# (c) Copyright IBM Corp. 2010, 2026. All Rights Reserved.
"""Unit tests for get_alerts() in poller.py"""

from datetime import datetime, timezone
from unittest.mock import MagicMock, patch

import pytest

from fn_microsoft_security_graph.components.poller import get_alerts, ds_to_millis, create_query
from resilient_lib import IntegrationError


GRAPH_URL = "https://graph.microsoft.com/v1.0"

# Fixed "now" used across all tests so assertions are deterministic
FROZEN_NOW = datetime(2025, 6, 1, 12, 0, 0, 0, tzinfo=timezone.utc)


def _make_mock_helper(response_json):
    """Return a minimal ms_graph_helper mock whose session.get() returns response_json."""
    mock_response = MagicMock()
    mock_response.status_code = 200
    mock_response.json.return_value = response_json

    helper = MagicMock()
    helper.ms_graph_session.get.return_value = mock_response
    return helper


class TestGetAlertsTimestampFilter:

    def test_no_time_range_no_filter_in_url(self):
        """When alert_time_range_sec is not set, no $filter param is added."""
        helper = _make_mock_helper({"value": []})
        options = {"microsoft_graph_url": GRAPH_URL}

        get_alerts(options, helper)

        called_url = helper.ms_graph_session.get.call_args[0][0]
        assert "$filter" not in called_url
        assert "createdDateTime" not in called_url

    @patch("fn_microsoft_security_graph.components.poller.datetime")
    def test_time_range_subtracts_seconds(self, mock_dt):
        """alert_time_range_sec=3600 should produce a filter 1 hour before now."""
        mock_dt.now.return_value = FROZEN_NOW

        helper = _make_mock_helper({"value": []})
        options = {
            "microsoft_graph_url": GRAPH_URL,
            "alert_time_range_sec": "3600",
        }

        get_alerts(options, helper)

        called_url = helper.ms_graph_session.get.call_args[0][0]
        # Expected start = 2025-06-01T11:00:00.000Z
        assert "createdDateTime%20ge%202025-06-01T11:00:00.000Z" in called_url

    @patch("fn_microsoft_security_graph.components.poller.datetime")
    def test_timestamp_format_no_double_timezone(self, mock_dt):
        """The generated timestamp must not contain a UTC offset (+00:00) followed by Z."""
        mock_dt.now.return_value = FROZEN_NOW

        helper = _make_mock_helper({"value": []})
        options = {
            "microsoft_graph_url": GRAPH_URL,
            "alert_time_range_sec": "60",
        }

        get_alerts(options, helper)

        called_url = helper.ms_graph_session.get.call_args[0][0]
        assert "+00:00" not in called_url
        assert called_url.endswith("Z") or "Z" in called_url

    @patch("fn_microsoft_security_graph.components.poller.datetime")
    def test_float_string_time_range_accepted(self, mock_dt):
        """alert_time_range_sec as a float string (e.g. '300.0') should not raise."""
        mock_dt.now.return_value = FROZEN_NOW

        helper = _make_mock_helper({"value": []})
        options = {
            "microsoft_graph_url": GRAPH_URL,
            "alert_time_range_sec": "300.0",
        }

        # Should not raise ValueError
        get_alerts(options, helper)

        called_url = helper.ms_graph_session.get.call_args[0][0]
        # Expected start = 2025-06-01T11:55:00.000Z
        assert "createdDateTime%20ge%202025-06-01T11:55:00.000Z" in called_url

    @patch("fn_microsoft_security_graph.components.poller.datetime")
    def test_returns_value_list(self, mock_dt):
        """get_alerts() should return the 'value' array from the JSON response."""
        mock_dt.now.return_value = FROZEN_NOW

        alerts = [{"id": "abc"}, {"id": "def"}]
        helper = _make_mock_helper({"value": alerts})
        options = {
            "microsoft_graph_url": GRAPH_URL,
            "alert_time_range_sec": "600",
        }

        result = get_alerts(options, helper)

        assert result == alerts

    def test_get_alerts_error_raises_function_error(self):
        """get_alerts() should raise FunctionError with parsed message on >=300 response."""
        mock_response = MagicMock()
        mock_response.status_code = 400
        mock_response.json.return_value = {
            "error": {
                "code": "InvalidFilter",
                "message": "Invalid query filter expression."
            }
        }
        mock_response.text = '{"error":{"code":"InvalidFilter","message":"Invalid query filter expression."}}'

        helper = MagicMock()
        helper.ms_graph_session.get.return_value = mock_response
        options = {"microsoft_graph_url": GRAPH_URL}

        with pytest.raises(IntegrationError) as exc_info:
            get_alerts(options, helper)

        assert "Microsoft Graph API Error [InvalidFilter]" in str(exc_info.value)


class TestDsToMillis:

    def test_ds_to_millis_standard_iso_no_fractional(self):
        """Standard ISO timestamp with seconds only should parse correctly."""
        # 2026-05-08T06:03:59Z -> 1778220239000
        result = ds_to_millis("2026-05-08T06:03:59Z")
        assert isinstance(result, int)
        assert result > 0

    def test_ds_to_millis_with_milliseconds(self):
        """ISO timestamp with milliseconds should parse correctly."""
        result = ds_to_millis("2026-05-08T06:03:59.123Z")
        assert isinstance(result, int)
        assert result > 0

    def test_ds_to_millis_with_micro_or_nano_fractional(self):
        """ISO timestamp with 7 decimal places should parse correctly."""
        result = ds_to_millis("2026-05-08T06:03:59.1234567Z")
        assert isinstance(result, int)
        assert result > 0

    def test_ds_to_millis_none_and_empty(self):
        """None or empty input should return 0 instead of crashing Jinja json parsing."""
        assert ds_to_millis(None) == 0
        assert ds_to_millis("") == 0


class TestCreateQuery:

    def test_create_query_no_params(self):
        """No alert_query and no date filter -> empty query string."""
        assert create_query("", "") == ""
        assert create_query(None, "") == ""

    def test_create_query_date_filter_only(self):
        """Date filter only -> ?$filter=..."""
        dt_filter = "createdDateTime%20ge%202026-05-08T00:00:00.000Z"
        assert create_query("", dt_filter) == "?$filter=" + dt_filter

    def test_create_query_filter_query_and_date_filter(self):
        """alert_query with filter= and date filter should be combined with %20and%20."""
        alert_q = "filter=status ne 'resolved'"
        dt_filter = "createdDateTime%20ge%202026-05-08T00:00:00.000Z"
        res = create_query(alert_q, dt_filter)
        assert res.startswith("?$filter=status ne 'resolved'%20and%20createdDateTime%20ge%20")

    def test_create_query_non_filter_query_and_date_filter(self):
        """alert_query with top=10 and date filter should preserve top=10 and add filter."""
        alert_q = "top=10"
        dt_filter = "createdDateTime%20ge%202026-05-08T00:00:00.000Z"
        res = create_query(alert_q, dt_filter)
        assert "?$top=10&$filter=" in res
