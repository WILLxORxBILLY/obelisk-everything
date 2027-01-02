"""Pre-geometric record for Google Trends and Wikipedia edits.

Both sources become the same atom. The atom has a subject token, an order
index, a clock kept as provenance, a non-negative channel, and a method id.
It does not have a coordinate, a color, or a reference A.

Hand-tuned maps from a domain into (r, theta, h) are a settled dead end
([R-027], theory/DEAD_ENDS.md, hand-tuned-domain-coords). This module refuses
that map. Placement, if it happens later, is a learned map on a declared A,
not a formula in here.
"""

from __future__ import annotations

FORBIDDEN_ATOM_KEYS = frozenset({
    "r", "theta", "h", "a", "b", "d", "color", "A", "apex_alpha", "placement",
    "L2", "L3", "Q_star",
})


def geometry_keys(atom):
    return sorted(FORBIDDEN_ATOM_KEYS.intersection(atom))


def _base(*, source, subject_ns, subject, moment_index, clock, reliability,
          method, cohort_id, pair_id, retrieved_at):
    atom = {
        "source": source,
        "subject_ns": subject_ns,
        "subject": subject,
        "moment_index": int(moment_index),
        "clock": clock,
        "polarity": None,
        "zero_ambiguous": False,
        "missing": False,
        "reliability": reliability,
        "method": method,
        "cohort_id": cohort_id,
        "pair_id": pair_id,
        "retrieved_at": retrieved_at,
        "channel": None,
        "magnitude": None,
        "unit": None,
        "provenance": {},
    }
    leaked = geometry_keys(atom)
    if leaked:
        raise RuntimeError("atom template leaked geometry keys: %s" % (leaked,))
    return atom


def wiki_edits_to_atoms(payload, *, method, cohort_id, retrieved_at, reliability):
    """MediaWiki list=recentchanges JSON, as returned by the action API.

    User ids are dropped. A title is not a cell. Byte sign is a polarity tag,
    not an angle. Clock time is stored and is not h or s.
    """
    rows = payload["query"]["recentchanges"]
    edits = [row for row in rows if row.get("type") == "edit"]
    edits.sort(key=lambda row: (row.get("timestamp") or "", row.get("revid") or 0))
    atoms = []
    for index, row in enumerate(edits):
        pair = "wiki:%s" % (row.get("revid"),)
        common = dict(
            source="wiki_edits",
            subject_ns="wiki:title",
            subject=row.get("title"),
            moment_index=index,
            clock=row.get("timestamp"),
            reliability=reliability,
            method=method,
            cohort_id=cohort_id,
            pair_id=pair,
            retrieved_at=retrieved_at,
        )
        event = _base(**common)
        event["channel"] = "edit_event"
        event["magnitude"] = 1.0
        event["unit"] = "count"
        event["provenance"] = {
            "revid": row.get("revid"),
            "pageid": row.get("pageid"),
            "ns": row.get("ns"),
        }
        atoms.append(event)

        old = row.get("oldlen")
        new = row.get("newlen")
        size = _base(**common)
        size["channel"] = "abs_byte_delta"
        size["unit"] = "bytes"
        size["provenance"] = {
            "revid": row.get("revid"),
            "oldlen": old,
            "newlen": new,
        }
        if old is None or new is None:
            size["missing"] = True
            size["magnitude"] = None
        else:
            delta = int(new) - int(old)
            size["magnitude"] = float(abs(delta))
            if delta > 0:
                size["polarity"] = "increase"
            elif delta < 0:
                size["polarity"] = "decrease"
            else:
                size["polarity"] = "unchanged"
        atoms.append(size)
    return atoms


def trends_interest_to_atoms(record, *, method, cohort_id, retrieved_at, reliability):
    """Declared intermediate record, not Google's wire format.

    record = {
      keyword, geo, time, scale_regime,
      points: [{clock, value}, ...] in chronological order
    }

    Website interest is scaled 0-100 inside one request. A 0 is ambiguous:
    the Trends FAQ says low-volume terms appear as 0, and a true zero looks
    the same. This function flags that. It does not turn geo into theta.
    """
    points = list(record["points"])
    atoms = []
    for index, point in enumerate(points):
        atom = _base(
            source="google_trends",
            subject_ns="trends:query",
            subject=record.get("keyword"),
            moment_index=index,
            clock=point.get("clock"),
            reliability=reliability,
            method=method,
            cohort_id=cohort_id,
            pair_id=None,
            retrieved_at=retrieved_at,
        )
        atom["channel"] = "relative_interest"
        atom["unit"] = "request_scaled_index"
        atom["provenance"] = {
            "geo": record.get("geo"),
            "time": record.get("time"),
            "scale_regime": record.get("scale_regime"),
        }
        value = point.get("value")
        if value is None:
            atom["missing"] = True
            atom["magnitude"] = None
        else:
            number = float(value)
            if number < 0:
                raise ValueError("Trends interest must be non-negative, got %r" % (value,))
            atom["magnitude"] = number
            atom["zero_ambiguous"] = number == 0.0
        atoms.append(atom)
    return atoms

def trends_rss_to_atoms(xml_text, *, geo, method, cohort_id, retrieved_at, reliability):
    """Google Trends trending RSS. Traffic values like ``200+`` are floors.

    They are not the website's 0-100 index, and geo is not an angle. News
    titles are counted, not stored as subjects, so they cannot be joined to
    a Wikipedia page.
    """
    import xml.etree.ElementTree as ET
    from datetime import timezone
    from email.utils import parsedate_to_datetime

    root = ET.fromstring(xml_text)
    ns = {"ht": "https://trends.google.com/trending/rss"}
    parsed = []
    for order, item in enumerate(root.findall("./channel/item")):
        title = (item.findtext("title") or "").strip()
        raw = (item.findtext("ht:approx_traffic", default="", namespaces=ns) or "").strip()
        pub = (item.findtext("pubDate") or "").strip()
        clock = ""
        if pub:
            clock = parsedate_to_datetime(pub).astimezone(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")
        news_n = len(item.findall("ht:news_item", ns))
        parsed.append((clock, order, title, raw, pub, news_n))
    parsed.sort()
    atoms = []
    for index, (clock, _order, title, raw, pub, news_n) in enumerate(parsed):
        common = dict(
            source="google_trends",
            subject_ns="trends:query",
            subject=title,
            moment_index=index,
            clock=clock or None,
            reliability=reliability,
            method=method,
            cohort_id=cohort_id,
            pair_id="trends:%s|%s" % (title, pub),
            retrieved_at=retrieved_at,
        )
        traffic = _base(**common)
        traffic["channel"] = "approx_traffic_floor"
        traffic["unit"] = "approx_search_floor"
        traffic["lower_bound"] = raw.endswith("+")
        digits = "".join(ch for ch in raw if ch.isdigit())
        traffic["provenance"] = {"geo": geo, "raw": raw, "pubDate": pub}
        if not digits:
            traffic["missing"] = True
            traffic["magnitude"] = None
        else:
            number = float(digits)
            if number < 0:
                raise ValueError("Trends traffic floor must be non-negative, got %r" % (raw,))
            traffic["magnitude"] = number
        atoms.append(traffic)

        count = _base(**common)
        count["channel"] = "news_item_count"
        count["unit"] = "count"
        count["magnitude"] = float(news_n)
        count["provenance"] = {"geo": geo}
        atoms.append(count)
    return atoms



def cohort_weights(atoms):
    """Normalize one channel inside one request. Withheld if any row is missing
    or zero-ambiguous, or if the cohort sums to 0. Not a placement weight.
    """
    groups = {}
    for atom in atoms:
        key = (atom["source"], atom["channel"], atom["method"], atom["cohort_id"])
        groups.setdefault(key, []).append(atom)
    out = {}
    for key, rows in groups.items():
        label = "%s|%s|%s|%s" % key
        blocked = any(
            row["missing"] or row["zero_ambiguous"] or row.get("lower_bound") or row["magnitude"] is None
            for row in rows
        )
        total = 0.0 if blocked else sum(row["magnitude"] for row in rows)
        if blocked or total <= 0:
            out[label] = None
            continue
        out[label] = [row["magnitude"] / total for row in rows]
    return out


def empty_ledger(*, retrieved_at, wiki_status, trends_status):
    return {
        "status": "explore",
        "retrieved_at": retrieved_at,
        "A": None,
        "color": None,
        "L1": 0,
        "placement": None,
        "apex_alpha": None,
        "coupling": None,
        "normalization": "withheld",
        "atoms": [],
        "sources": {
            "wiki_edits": wiki_status,
            "google_trends": trends_status,
        },
        "refused": [
            "hand-tuned (r, theta, h)",
            "geo as theta",
            "interest or edit size as h, r, or d",
            "editor or title as a cell",
            "clock as geometric scale s",
            "either source as A or apex_alpha",
            "either source as color",
            "cross-source string match as a joint relation",
        ],
    }
