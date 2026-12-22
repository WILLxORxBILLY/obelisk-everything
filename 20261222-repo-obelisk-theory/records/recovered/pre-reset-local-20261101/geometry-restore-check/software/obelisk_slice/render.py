# SPDX-License-Identifier: MIT
"""Offline, pre-rendered presentation of the recorded pair; no network assets."""
from html import escape
from pathlib import Path

FRAGMENT_CSS = """
.diagram { display:block; width:100%; height:auto; margin-top:12px; }
.diagram text { fill:var(--muted); font:12px var(--font-ui); }
.diagram .axis,.diagram .gridline { stroke:var(--chart-grid); stroke-width:1; }
.diagram .cone { fill:var(--surface-2); stroke:var(--chart-4); stroke-width:1.5; }
.diagram .from-a { stroke:var(--chart-3); stroke-width:2; stroke-dasharray:7 5; }
.diagram .clearance { stroke:var(--chart-1); stroke-width:3; }
.diagram .point { fill:var(--chart-1); }
.diagram .surface-point { fill:var(--surface-1); stroke:var(--chart-1); stroke-width:1.5; }
.diagram .strong { fill:var(--foreground); font-weight:600; }
.legend { display:flex; gap:18px; flex-wrap:wrap; margin-top:8px; font-size:12px; color:var(--muted); }
.legend .line { display:inline-block; width:25px; border-top:3px solid var(--chart-1); margin-right:5px; vertical-align:middle; }
.legend .ray { border-top:2px dashed var(--chart-3); }
.provenance { overflow-wrap:anywhere; } .panel-input { font-size:12px; color:var(--muted); margin-top:5px; }
.geometry-table th.num { text-align:right; } .scope-list { margin:10px 0 0; padding-left:20px; }
"""


def diagram(position):
    # Equal 250-pixel units on both axes. This deliberately small view is not a general visualizer.
    h, r = position["height"], position["axis_distance"]
    if not 0 <= r <= 1.25:
        raise ValueError("this equal-scale example view supports axis distance at most 1.25")
    x = lambda value: 60 + 250 * value
    y = lambda value: 50 + 250 * (1 - value)
    px, py = x(r), y(h)
    sx = x(position["surface_radius"])
    grid = []
    for value in (0, 0.5, 1):
        grid.append(f'<line class="gridline" x1="60" y1="{y(value)}" x2="385" y2="{y(value)}"/>')
        grid.append(f'<text x="46" y="{y(value)+4}" text-anchor="end">{value:g}</text>')
        grid.append(f'<text x="{x(value)}" y="322" text-anchor="middle">{value:g}</text>')
    return f'''<svg class="diagram" viewBox="0 0 440 365" role="img" aria-label="{escape(position['name'])} supplied position in a radial half-section">
<title>{escape(position['name'])}: height {h:.2f}, axis distance {r:.2f}</title>
{''.join(grid)}
<path class="cone" d="M 60 50 L 60 300 L 310 300 Z"/>
<line class="axis" x1="60" y1="30" x2="60" y2="300"/>
<line class="axis" x1="60" y1="300" x2="385" y2="300"/>
<line class="from-a" x1="60" y1="50" x2="{px}" y2="{py}"/>
<line class="clearance" x1="{sx}" y1="{py}" x2="{px}" y2="{py}"/>
<circle class="point" cx="60" cy="50" r="4"/>
<circle class="surface-point" cx="{sx}" cy="{py}" r="3"/>
<circle class="point" cx="{px}" cy="{py}" r="5"/>
<text class="strong" x="49" y="39">A</text>
<text class="strong" x="{px+9}" y="{py-6}">Point</text>
<text x="{px+9}" y="{py+18}">Clearance {position['horizontal_clearance']:.3f}</text>
<text x="84" y="245">Reference cone</text>
<text x="24" y="25">Height</text>
<text x="222" y="351" text-anchor="middle">Axis distance (cone height = 1)</text>
</svg>'''


def render_body(report):
    before, after = report["positions"]
    stats = []
    for key, title in (("horizontal_clearance", "Horizontal surface clearance"),
                       ("distance_from_a", "Distance from A")):
        stats.append(f'<div class="card stat"><span class="label">{title}</span>'
                     f'<span class="value" data-value="{key}">{before[key]:.3f} → {after[key]:.3f}</span>'
                     f'<span class="delta">After minus before: {report["changes"][key]:+.3f}</span></div>')
    panels = []
    for p in (before, after):
        panels.append(f'<article class="card"><h2>{p["name"].title()}</h2>'
                      f'<p class="panel-input">Supplied height {p["height"]:.2f}; axis distance {p["axis_distance"]:.2f}</p>'
                      + diagram(p) + '</article>')
    rows = []
    for key, label in (("height", "Supplied height"), ("axis_distance", "Supplied axis distance"),
                       ("surface_radius", "Cone radius at this height"),
                       ("horizontal_clearance", "Horizontal clearance"), ("distance_from_a", "Distance from A")):
        rows.append(f'<tr><td>{label}</td><td class="num">{before[key]:.6f}</td><td class="num">{after[key]:.6f}</td></tr>')
    return f'''<main class="page">
<header class="header"><h1>Two positions, two distances</h1>
<p class="subtitle">Compare horizontal surface clearance and distance from A for two supplied coordinates. No motion law or progress score is inferred.</p>
<div class="meta"><span class="badge">Declared synthetic pair</span><span class="badge">Fixed unit-cone reference</span><span class="badge">No L2 or L3</span></div></header>
<section class="grid two" aria-label="Computed geometric quantities">{''.join(stats)}</section>
<section class="section"><p class="caption">The two panels use the same frame and equal scales. They show positions, not a path between them.</p>
<div class="grid two" style="margin-top:10px">{''.join(panels)}</div>
<div class="legend"><span><i class="line ray"></i>Distance from A</span><span><i class="line"></i>Horizontal surface clearance</span></div></section>
<section class="section card flush"><table class="geometry-table"><thead><tr><th>Quantity</th><th class="num">Before</th><th class="num">After</th></tr></thead><tbody>{''.join(rows)}</tbody></table></section>
<details class="section card"><summary>What this does—and does not—show</summary><ul class="scope-list">
<li>Horizontal clearance is measured at the point’s current height. It is not the shortest Euclidean distance to the cone.</li>
<li>The pair and shared radial half-plane are supplied for this illustration. No universal identity rule or trajectory is adopted.</li>
<li>No activation, exterior envelope, L3, combined reading or real-system measurement is calculated.</li>
<li>Linear arithmetic uses supplied decimal coordinates; the norm is floating point. Display values are rounded.</li></ul></details>
<p class="hint section provenance">Data: <code>research/examples/radial-clearance/input.json</code>. Reference: <code>{escape(report['reference_commit'][:7])}</code>. Implementation/input fingerprint: <code>{escape(report['fingerprint'][:16])}</code>. Exact computed values and source fingerprints are in the sibling report.</p>
</main>'''


def render_offline(report):
    css = Path(__file__).with_name("view.css").read_text(encoding="utf-8")
    body = render_body(report)
    return '<!doctype html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Two positions, two distances</title><link rel="icon" href="data:,"><style>' + css + FRAGMENT_CSS + '</style></head><body>' + body + '</body></html>\n'
