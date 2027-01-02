"""Offline rotatable, orthographic Hilbert projection; no third-party web requests."""
import json
from pathlib import Path

TEMPLATE = Path(__file__).with_name('viewer.html.in')
GEOMETRY = Path(__file__).resolve().parents[3]/'engine/hilbert_viewer/projective-geometry.mjs'


def render(path, scene):
    data = json.dumps(scene, ensure_ascii=True, separators=(',',':'), allow_nan=False).replace('<','\\u003c')
    # Native engine subblocks + viewer's observable image; browser checks agreement
    # against the numerical simulator on every frame, not just the selected point.
    html = TEMPLATE.read_text().replace('/*GEOMETRY*/', GEOMETRY.read_text()).replace('/*SCENE*/', data)
    path.write_text(html, encoding='utf8')
