# -*- coding: utf-8 -*-
# (c) Copyright IBM Corp. 2010, 2026. All Rights Reserved.
# pragma pylint: disable=unused-argument, line-too-long
from rc_data_feed.components.threadpool import PluginPool

WORKSPACE_MAP = {
    "Default Workspace": ["elastic_feed"],
    "WorkspaceA": [],
    "WorkspaceB": ["elastic_feed", "resilient_feed"]
}

WORKSPACE_MAP_B = {
    "Default Workspace": "elastic_feed"
}

WORKSPACE_VERIZON = {
    "TMC workspace": ["postgres_feed:label1"],
    "RMC VCG workspace": ["postgres_feed:label2"],
    "RED workspace": ["postgres_feed:label3"],
    "Legal workspace": ["postgres_feed:label4"],
    "GSOC workspace": ["postgres_feed:label5"],
    "EVM workspace": ["postgres_feed:label6"],
    "ASIRT workspace": ["postgres_feed:label7"],
    "ITO workspace": ["postgres_feed:label8"],
    "TF Workspace": ["postgres_feed:label9"],
    "NCC workspace": ["postgres_feed:label10"],
    "DF Workspace": ["postgres_feed:label11"]
}

VERIZON_FEEDS = ','.join(['postgres_feed:label1', 'postgres_feed:label2', 'postgres_feed:label3', 'postgres_feed:label4', 'postgres_feed:label5', 'postgres_feed:label6', 'postgres_feed:label7', 'postgres_feed:label8', 'postgres_feed:label9', 'postgres_feed:label10', 'postgres_feed:label11'])

OPTIONS = {
    "feed_names": "",
    "timeseries": "",
    "timeseries_fields": ""
}

def test_is_workspace_valid_success():

    pool1 = PluginPool(None,
                      None,
                      OPTIONS,
                      {},
                      WORKSPACE_MAP,
                      False)

    assert pool1._is_workspace_valid("Default Workspace", "elastic_feed")
    assert pool1._is_workspace_valid("WorkspaceB", "elastic_feed")

    pool2 = PluginPool(None,
                      None,
                      OPTIONS,
                      {},
                      None,
                      False)

    assert pool2._is_workspace_valid("Default Workspace", "elastic_feed")
    assert pool2._is_workspace_valid("WorkspaceX", "elastic_feed")

    pool3 = PluginPool(None,
                      None,
                      OPTIONS,
                      {},
                      WORKSPACE_MAP_B,
                      False)

    assert pool3._is_workspace_valid("Default Workspace", "elastic_feed")


def test_is_workspace_valid_fail():

    pool1 = PluginPool(None,
                      None,
                      OPTIONS,
                      {},
                      WORKSPACE_MAP,
                      False)

    assert not pool1._is_workspace_valid("workspace_not_found", "elastic_feed")
    assert not pool1._is_workspace_valid("WorkspaceA", "feed_not_found")
    assert not pool1._is_workspace_valid("WorkspaceB", "feed_not_found")

    pool1 = PluginPool(None,
                      None,
                      OPTIONS,
                      {},
                      WORKSPACE_MAP_B,
                      False)

    assert not pool1._is_workspace_valid("Default Workspace", "feed_not_found")

def test_is_verizon_valid_success():

    pool1 = PluginPool(None,
                      None,
                      OPTIONS,
                      {},
                      WORKSPACE_VERIZON,
                      False)

    assert pool1._is_workspace_valid("TMC workspace", "postgres_feed:label1")
    assert pool1._is_workspace_valid("DF Workspace", "postgres_feed:label11")

    pool2 = PluginPool(None,
                      None,
                      OPTIONS,
                      {},
                      None,
                      False)

    assert pool2._is_workspace_valid("Default Workspace", "postgres_feed:label1")
    assert pool2._is_workspace_valid("WorkspaceX", "postgres_feed:label2")


def test_is_verizon_valid_fail():

    pool1 = PluginPool(None,
                      None,
                      OPTIONS,
                      {},
                      WORKSPACE_VERIZON,
                      False)

    assert not pool1._is_workspace_valid("workspace_not_found", "postgres_feed:label1")
    assert not pool1._is_workspace_valid("RMC VCG workspace", "postgres_feed:label1")
    assert not pool1._is_workspace_valid("DF Workspace", "feed_not_found")

    pool1 = PluginPool(None,
                      None,
                      OPTIONS,
                      {},
                      WORKSPACE_VERIZON,
                      False)

    assert not pool1._is_workspace_valid("Default Workspace", "postgres_feed:label1")
    assert not pool1._is_workspace_valid(None, "postgres_feed:label1")
    assert not pool1._is_workspace_valid("DF Workspace", None)
    assert not pool1._is_workspace_valid(None, None)


def test_page_incidents_bounded():
    """Verify that _page_incidents passes both gte and lte filters and terminates immediately when id > max_inc_id"""
    import sys
    from unittest.mock import MagicMock
    from rc_data_feed.components.feed_ingest import Reload

    mock_rest_client = MagicMock()
    mock_rest_client.post.side_effect = [
        {"data": [{"id": 100}, {"id": 101}, {"id": 102}, {"id": 103}]},
        {"data": [{"id": 104}, {"id": 105}]}
    ]

    mock_pool = MagicMock()
    mock_pool.rest_client_helper = mock_rest_client

    reload_obj = Reload.__new__(Reload)
    reload_obj.plugin_pool = mock_pool

    # Test single-incident sync (min=100, max=100)
    results = list(reload_obj._page_incidents(min_inc_id=100, max_inc_id=100))

    assert len(results) == 1
    assert results[0]["id"] == 100
    # Should stop on the first page immediately and make only 1 REST call
    assert mock_rest_client.post.call_count == 1

    # Verify query filter contains both gte and lte conditions
    first_call_args = mock_rest_client.post.call_args_list[0]
    query_body = first_call_args[0][1]
    filters = query_body["filters"][0]["conditions"]
    assert {"method": "gte", "field_name": "id", "value": 100} in filters
    assert {"method": "lte", "field_name": "id", "value": 100} in filters


def test_page_incidents_unbounded():
    """Verify that _page_incidents with no upper bound (sys.maxsize) pages until data is exhausted"""
    import sys
    from unittest.mock import MagicMock
    from rc_data_feed.components.feed_ingest import Reload

    mock_rest_client = MagicMock()
    mock_rest_client.post.side_effect = [
        {"data": [{"id": 100}, {"id": 101}]},
        {"data": [{"id": 102}]},
        {"data": []}
    ]

    mock_pool = MagicMock()
    mock_pool.rest_client_helper = mock_rest_client

    reload_obj = Reload.__new__(Reload)
    reload_obj.plugin_pool = mock_pool

    results = list(reload_obj._page_incidents(min_inc_id=100, max_inc_id=sys.maxsize))

    assert len(results) == 3
    assert [r["id"] for r in results] == [100, 101, 102]
    assert mock_rest_client.post.call_count == 3

    # Verify query filter only contains gte (no lte for sys.maxsize)
    first_call_args = mock_rest_client.post.call_args_list[0]
    query_body = first_call_args[0][1]
    filters = query_body["filters"][0]["conditions"]
    assert len(filters) == 1
    assert filters[0] == {"method": "gte", "field_name": "id", "value": 100}
