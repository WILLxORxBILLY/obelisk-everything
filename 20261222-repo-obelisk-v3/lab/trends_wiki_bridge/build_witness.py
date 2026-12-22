"""Fetch a Wikipedia witness, record the Trends block, write the scene files.

No Trends numbers are invented. No coordinate is assigned.
"""

from __future__ import annotations

import json
import math
import sys
import urllib.parse
import urllib.request
from datetime import datetime, timezone
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT))
sys.path.insert(0, str(Path(__file__).resolve().parent))

import adapt
from engine.canon_geom.obelisk_canon.canon_model import (
    Point,
    departure,
    is_cell,
    radial_setpoint,
    swap,
    to_xyz,
    vertical_setpoint,
)

HERE = Path(__file__).resolve().parent
UA = "ObeliskLab/0.1 (compatibility witness; local research)"
WIKI_URL = "https://en.wikipedia.org/w/api.php?" + urllib.parse.urlencode({
    "action": "query",
    "list": "recentchanges",
    "rctype": "edit",
    "rcprop": "title|ids|sizes|timestamp",
    "rclimit": "80",
    "rcshow": "!bot",
    "format": "json",
    "formatversion": "2",
})


def now():
    return datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")


def fetch_wiki():
    request = urllib.request.Request(
        WIKI_URL,
        headers={"User-Agent": UA, "Accept": "application/json"},
    )
    with urllib.request.urlopen(request, timeout=30) as response:
        body = response.read()
        status = response.status
    payload = json.loads(body)
    return status, payload


TRENDS_URL = "https://trends.google.com/trending/rss?geo=US"


def fetch_trends():
    request = urllib.request.Request(
        TRENDS_URL,
        headers={"User-Agent": UA, "Accept": "application/rss+xml, application/xml, text/xml"},
    )
    with urllib.request.urlopen(request, timeout=30) as response:
        body = response.read()
        status = response.status
    return status, body.decode("utf-8")


def geometry_checks():
    samples = []
    specs = [
        (1.0, 0.0, 0.0),
        (0.7, 1.2, 0.4),
        (0.25, 0.4, 0.75),
        (0.2, 2.0, 0.8),
        (0.05, 5.5, 0.95),
        (0.3, 0.8, 0.2),
    ]
    for r, theta, h in specs:
        point = Point(r, theta, h)
        cell = bool(is_cell(point))
        row = {
            "r": r,
            "theta": theta,
            "h": h,
            "xyz": [round(v, 12) for v in to_xyz(point)],
            "is_cell": cell,
        }
        if cell:
            row["d"] = round(float(departure(point)), 12)
            row["a"] = h
            row["b"] = round(1 - r, 12)
            partner = swap(point)
            row["phi"] = {
                "r": round(float(partner.r), 12),
                "h": round(float(partner.h), 12),
            }
            radial = radial_setpoint(point)
            vertical = vertical_setpoint(point)
            row["Pr"] = [round(v, 12) for v in to_xyz(radial)]
            row["Pv"] = [round(v, 12) for v in to_xyz(vertical)]
        samples.append(row)
    return {"samples": samples, "to_xyz": "x = r cos theta; y = r sin theta; z = h"}


def embed(obj):
    return json.dumps(obj, ensure_ascii=True, separators=(",", ":")).replace("<", "\\u003c")


def write_section_svg(path):
    """Meridional section. r to the right, h up. Neutral ink. A unlabeled."""
    width, height = 880, 980
    ox, oy, scale = 90, 860, 740

    def xy(r, h):
        return ox + r * scale, oy - h * scale

    def line(r1, h1, r2, h2, stroke, width_px):
        x1, y1 = xy(r1, h1)
        x2, y2 = xy(r2, h2)
        return (
            '<line x1="%.2f" y1="%.2f" x2="%.2f" y2="%.2f" stroke="%s" stroke-width="%s"/>'
            % (x1, y1, x2, y2, stroke, width_px)
        )

    # One cell: a=0.62, b=0.28, so r=0.72, h=0.62, d=0.34
    a, b = 0.62, 0.28
    r, h = 1 - b, a
    parts = [
        '<?xml version="1.0" encoding="UTF-8"?>',
        '<svg xmlns="http://www.w3.org/2000/svg" width="%d" height="%d" viewBox="0 0 %d %d">' % (width, height, width, height),
        '<rect width="100%" height="100%" fill="#100e0c"/>',
        '<polygon points="%.2f,%.2f %.2f,%.2f %.2f,%.2f %.2f,%.2f" fill="#2a261f"/>' % (
            *xy(1, 0), *xy(1, 0.999), *xy(0.001, 0.999), *xy(0, 1)
        ),
        '<polygon points="%.2f,%.2f %.2f,%.2f %.2f,%.2f" fill="#1c1916"/>' % (*xy(0, 0), *xy(1, 0), *xy(0, 1)),
        line(0, 0, 1, 0, "#8a8175", 1.2),
        line(0, 0, 0, 1, "#8a8175", 1.2),
        line(0, 1, 1, 0, "#e8e0d2", 2.2),
        line(1, 0, 1, 0.999, "#8a8175", 1.2),
        line(r, h, 1 - h, h, "#e8e0d2", 1.6),
        line(r, h, r, 1 - r, "#e8e0d2", 1.6),
        line(1 - h, h, 1 - h, 1 - r, "#e8e0d2", 1.6),
        line(r, 1 - r, 1 - h, 1 - r, "#e8e0d2", 1.6),
        line(r, h, 1 - h, 1 - r, "#cfc6b8", 1.2),
    ]
    for name, rr, hh in (("P", r, h), ("Pr", 1 - h, h), ("Pv", r, 1 - r), ("Phi", 1 - h, 1 - r)):
        x, y = xy(rr, hh)
        parts.append('<circle cx="%.2f" cy="%.2f" r="4.5" fill="#e8e0d2"/>' % (x, y))
        parts.append(
            '<text x="%.2f" y="%.2f" fill="#a3988c" font-family="Georgia, serif" font-size="18">%s</text>'
            % (x + 8, y - 8, name)
        )
    ax, ay = xy(0, 1)
    parts.append(
        '<text x="%.2f" y="%.2f" fill="#e8e0d2" font-family="Georgia, serif" font-size="20">apex, A not declared</text>'
        % (ax + 12, ay + 6)
    )
    parts.append(
        '<text x="90" y="40" fill="#e8e0d2" font-family="Georgia, serif" font-size="22">Meridional section, one cell</text>'
    )
    parts.append(
        '<text x="90" y="68" fill="#a3988c" font-family="Georgia, serif" font-size="16">a = 0.62, b = 0.28, d = 0.34. No source is on this figure.</text>'
    )
    parts.append("</svg>")
    path.write_text("\n".join(parts) + "\n", encoding="utf-8")
    # sanity: the square side is d
    if abs((a - b) - 0.34) > 1e-12:
        raise SystemExit("section square side is not d")
    if abs(math.hypot(*[p - q for p, q in zip(xy(r, h), xy(1 - h, h))]) / scale - (a - b)) > 1e-9:
        raise SystemExit("svg scale drifted")


def main():
    retrieved = now()
    wiki_status = {"http_status": None, "n": 0, "error": None}
    trends_status = {
        "http_status": None,
        "n": 0,
        "error": None,
        "feed": TRENDS_URL,
        "explore_endpoint": "HTTP 429 on 2026-11-25. Not used.",
        "official_api": "alpha, tester-gated as of the 2025-07-24 Search Central post. Not used.",
    }
    atoms = []
    try:
        status, payload = fetch_wiki()
        wiki_status["http_status"] = status
        atoms.extend(adapt.wiki_edits_to_atoms(
            payload,
            method="mediawiki:enwiki:recentchanges:edit:v1",
            cohort_id="enwiki-recentchanges-2026-11-25-witness",
            retrieved_at=retrieved,
            reliability="Windowed recentchanges list, bots excluded, not a census of English Wikipedia.",
        ))
        wiki_status["n"] = sum(1 for atom in atoms if atom["channel"] == "edit_event")
    except Exception as exc:
        wiki_status["error"] = "%s: %s" % (type(exc).__name__, exc)
    try:
        status, xml_text = fetch_trends()
        trends_status["http_status"] = status
        trend_atoms = adapt.trends_rss_to_atoms(
            xml_text,
            geo="US",
            method="trends:trending-rss:v1",
            cohort_id="trends-rss-US-2026-11-25-witness",
            retrieved_at=retrieved,
            reliability="Trending RSS snapshot. approx_traffic is a floor such as 200+, not the website 0-100 index. geo is provenance, not an angle.",
        )
        atoms.extend(trend_atoms)
        trends_status["n"] = sum(1 for atom in trend_atoms if atom["channel"] == "approx_traffic_floor")
    except Exception as exc:
        trends_status["error"] = "%s: %s" % (type(exc).__name__, exc)
    for atom in atoms:
        leaked = adapt.geometry_keys(atom)
        if leaked:
            raise SystemExit("refusing to write geometry keys %s" % (leaked,))

    ledger = adapt.empty_ledger(
        retrieved_at=retrieved,
        wiki_status=wiki_status,
        trends_status=trends_status,
    )
    ledger["atoms"] = atoms
    ledger["normalization"] = "withheld"
    checks = geometry_checks()

    (HERE / "ledger.json").write_text(json.dumps(ledger, indent=2) + "\n", encoding="utf-8")
    (HERE / "geometry_checks.json").write_text(json.dumps(checks, indent=2) + "\n", encoding="utf-8")
    write_section_svg(HERE / "meridional.svg")

    template = (HERE / "viewer.template.html").read_text(encoding="utf-8")
    page = template.replace("__LEDGER_JSON__", embed(ledger)).replace("__CHECKS_JSON__", embed(checks))
    if "__LEDGER_JSON__" in page or "__CHECKS_JSON__" in page:
        raise SystemExit("viewer placeholders survived")
    (HERE / "viewer.html").write_text(page, encoding="utf-8")
    artifact = ROOT / ".arkenos" / "artifacts" / "obelisk-primitives.html"
    artifact.parent.mkdir(parents=True, exist_ok=True)
    artifact.write_text(page, encoding="utf-8")
    print("wiki", wiki_status)
    print("trends", trends_status["http_status"], "atoms", len(atoms))
    print("viewer", HERE / "viewer.html")


if __name__ == "__main__":
    main()
