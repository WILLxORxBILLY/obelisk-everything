"""Adapter tests. No network. No coordinates."""

import unittest

import adapt


WIKI = {
    "query": {
        "recentchanges": [
            {
                "type": "edit",
                "title": "Later",
                "timestamp": "2026-11-25T21:28:59Z",
                "revid": 20,
                "pageid": 2,
                "ns": 0,
                "oldlen": 10,
                "newlen": 14,
                "userid": 999,
            },
            {
                "type": "edit",
                "title": "Earlier",
                "timestamp": "2026-11-25T21:28:56Z",
                "revid": 10,
                "pageid": 1,
                "ns": 0,
                "oldlen": 8,
                "newlen": 5,
                "userid": 7,
            },
            {
                "type": "log",
                "title": "Ignored",
                "timestamp": "2026-11-25T21:28:50Z",
                "revid": 1,
            },
        ]
    }
}


def _wiki():
    return adapt.wiki_edits_to_atoms(
        WIKI,
        method="mediawiki:enwiki:recentchanges:edit:v1",
        cohort_id="witness",
        retrieved_at="2026-11-25T21:35:00Z",
        reliability="windowed list, not a census",
    )


class AdaptTests(unittest.TestCase):
    def test_wiki_order_channels_and_no_user(self):
        atoms = _wiki()
        self.assertEqual(len(atoms), 4)
        self.assertEqual([a["subject"] for a in atoms if a["channel"] == "edit_event"], ["Earlier", "Later"])
        earlier = [a for a in atoms if a["pair_id"] == "wiki:10"]
        self.assertEqual(earlier[1]["channel"], "abs_byte_delta")
        self.assertEqual(earlier[1]["magnitude"], 3.0)
        self.assertEqual(earlier[1]["polarity"], "decrease")
        later = [a for a in atoms if a["pair_id"] == "wiki:20"][1]
        self.assertEqual(later["polarity"], "increase")
        self.assertEqual(later["magnitude"], 4.0)
        blob = repr(atoms)
        self.assertNotIn("userid", blob)
        self.assertNotIn("999", blob)
        for atom in atoms:
            self.assertEqual(adapt.geometry_keys(atom), [])

    def test_trends_zero_is_ambiguous_and_blocks_weights(self):
        atoms = adapt.trends_interest_to_atoms(
            {
                "keyword": "fixture-not-live",
                "geo": "US",
                "time": "today 3-m",
                "scale_regime": "website_0_100_per_request",
                "points": [
                    {"clock": "2026-01-01T00:00:00Z", "value": 40},
                    {"clock": "2026-01-08T00:00:00Z", "value": 0},
                    {"clock": "2026-01-15T00:00:00Z", "value": None},
                ],
            },
            method="trends:declared-intermediate:v1",
            cohort_id="fixture",
            retrieved_at="2026-11-25T21:35:00Z",
            reliability="fixture, not a live series",
        )
        self.assertEqual(len(atoms), 3)
        self.assertTrue(atoms[1]["zero_ambiguous"])
        self.assertEqual(atoms[1]["magnitude"], 0.0)
        self.assertTrue(atoms[2]["missing"])
        self.assertIsNone(atoms[2]["magnitude"])
        self.assertEqual(atoms[0]["provenance"]["geo"], "US")
        self.assertNotIn("theta", atoms[0])
        weights = adapt.cohort_weights(atoms)
        self.assertTrue(all(value is None for value in weights.values()))
        for atom in atoms:
            self.assertEqual(adapt.geometry_keys(atom), [])

    def test_clean_cohort_normalizes_inside_the_request_only(self):
        atoms = adapt.trends_interest_to_atoms(
            {
                "keyword": "fixture-not-live",
                "geo": "",
                "time": "today 3-m",
                "scale_regime": "website_0_100_per_request",
                "points": [
                    {"clock": "2026-01-01T00:00:00Z", "value": 25},
                    {"clock": "2026-01-08T00:00:00Z", "value": 75},
                ],
            },
            method="trends:declared-intermediate:v1",
            cohort_id="fixture",
            retrieved_at="2026-11-25T21:35:00Z",
            reliability="fixture",
        )
        weights = adapt.cohort_weights(atoms)
        self.assertEqual(list(weights.values()), [[0.25, 0.75]])

    def test_trends_rss_floors_are_not_coordinates(self):
        xml = """<?xml version="1.0" encoding="UTF-8"?>
        <rss xmlns:ht="https://trends.google.com/trending/rss" version="2.0"><channel>
          <item>
            <title>later query</title>
            <ht:approx_traffic>1000+</ht:approx_traffic>
            <pubDate>Wed, 25 Nov 2026 13:10:00 -0800</pubDate>
            <ht:news_item><ht:news_item_title>A headline</ht:news_item_title></ht:news_item>
          </item>
          <item>
            <title>earlier query</title>
            <ht:approx_traffic>200+</ht:approx_traffic>
            <pubDate>Wed, 25 Nov 2026 12:40:00 -0800</pubDate>
          </item>
        </channel></rss>"""
        atoms = adapt.trends_rss_to_atoms(
            xml,
            geo="US",
            method="trends:trending-rss:v1",
            cohort_id="fixture",
            retrieved_at="2026-11-25T21:40:00Z",
            reliability="fixture",
        )
        self.assertEqual([a["subject"] for a in atoms if a["channel"] == "approx_traffic_floor"], ["earlier query", "later query"])
        floors = [a for a in atoms if a["channel"] == "approx_traffic_floor"]
        self.assertEqual(floors[0]["magnitude"], 200.0)
        self.assertTrue(floors[0]["lower_bound"])
        self.assertEqual(floors[0]["provenance"]["raw"], "200+")
        self.assertEqual(floors[0]["provenance"]["geo"], "US")
        self.assertNotIn("A headline", repr(atoms))
        self.assertIsNone(adapt.cohort_weights(atoms)["google_trends|approx_traffic_floor|trends:trending-rss:v1|fixture"])
        for atom in atoms:
            self.assertEqual(adapt.geometry_keys(atom), [])

    def test_ledger_leaves_A_and_color_unset(self):
        ledger = adapt.empty_ledger(
            retrieved_at="2026-11-25T21:35:00Z",
            wiki_status={"http_status": 200, "n": 0},
            trends_status={"http_status": 429, "n": 0},
        )
        self.assertIsNone(ledger["A"])
        self.assertIsNone(ledger["color"])
        self.assertIsNone(ledger["placement"])
        self.assertEqual(ledger["L1"], 0)
        self.assertEqual(ledger["normalization"], "withheld")


if __name__ == "__main__":
    unittest.main()
