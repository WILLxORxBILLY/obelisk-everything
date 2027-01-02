"""Static, script-free draft docs. Fetched strings are text, never markup."""
from html import escape
import re

from .client import ANSWER_CAVEAT, DOCS_SCOPE, DOCS_EXAMPLE, match_example
from .safety import ToolError, public_text, public_url


def branding(brand, title, accent):
    for value in (brand, title):
        public_text(value)
        if len(value) > 160:
            raise ToolError("brand_or_title_too_long")
    if not isinstance(accent, str) or not re.fullmatch(r"#[0-9A-Fa-f]{6}", accent):
        raise ToolError("accent_requires_hex_color")


def text(value):
    return escape(value if isinstance(value, str) and value.strip() else "Unknown / not established", quote=True)


def link(value):
    try:
        public_url(value)
    except ToolError:
        return '<span class="unknown">' + text(value) + " (not linked: unsafe or unsupported URL)</span>"
    return '<a href="' + escape(value, quote=True) + '" rel="noopener noreferrer" referrerpolicy="no-referrer">' + text(value) + '</a>'


def items(values, *, links=False, ordered=False):
    if not isinstance(values, list) or not values:
        return '<p class="unknown">Unknown / not established.</p>'
    tag = "ol" if ordered else "ul"
    return '<' + tag + '>' + ''.join('<li>' + (link(v) if links else text(v)) + '</li>' for v in values) + '</' + tag + '>'


def render_docs(result, *, brand="Public repository", title="Draft documentation", accent="#3158a8"):
    branding(brand, title, accent)
    if result.get("operation") != "repo-docs" or not isinstance(result.get("json_content"), dict):
        raise ToolError("invalid_docs_result")
    data = result["json_content"]
    match_example(DOCS_EXAMPLE, data)
    sections = data.get("sections") or []
    nav = '<a href="#overview">Overview</a><a href="#requirements">Requirements</a>'
    rendered = []
    for index, section in enumerate(sections, 1):
        section = section or {}
        label = text(section.get("title"))
        nav += '<a href="#section-' + str(index) + '">' + label + '</a>'
        code = ''
        for example in section.get("code_examples") or []:
            example = example or {}
            code += '<p class="label">' + text(example.get("language")) + '</p><pre><code>' + text(example.get("code")) + '</code></pre>'
        rendered.append('<section id="section-' + str(index) + '"><h2>' + label + '</h2><p class="prose">' + text(section.get("body")) + '</p>'
                        + '<h3>Steps</h3>' + items(section.get("steps"), ordered=True) + code
                        + '<h3>Section citations (model-provided, verify support)</h3>' + items(section.get("source_urls"), links=True) + '</section>')
    if not sections:
        rendered.append('<section><h2>Documentation unavailable</h2><p>No supported sections were returned. Check the source JSON and unresolved areas.</p></section>')
    nav += '<a href="#limitations">Limits and unknowns</a><a href="#sources">Sources and provenance</a>'
    coverage = data.get("coverage") or {}
    provenance = result.get("provenance") or {}
    partial = result.get("partial")
    partial_text = "Partial — incomplete research" if partial is True else ("No partial flag reported — completeness not established" if partial is None else "Partial flag false — completeness not established")
    css = """
:root{--accent:ACCENT;--ink:#20232a;--muted:#555f70;--paper:#f5f6f8;--surface:#fff;--line:#dce0e7}
*{box-sizing:border-box}body{margin:0;color:var(--ink);background:var(--paper);font:16px/1.65 system-ui,-apple-system,sans-serif;overflow-wrap:anywhere}
a{color:var(--accent);text-decoration-thickness:1px;text-underline-offset:3px}a:focus-visible{outline:3px solid var(--accent);outline-offset:3px}
.layout{display:grid;grid-template-columns:250px minmax(0,900px);max-width:1250px;margin:auto;gap:36px;padding:32px 24px}
aside{position:sticky;top:24px;align-self:start;max-height:calc(100vh - 48px);overflow:auto}.brand{font-weight:750;color:var(--ink);border-left:4px solid var(--accent);padding-left:12px;margin-bottom:24px}
nav{display:grid;gap:10px}nav a{color:var(--muted);text-decoration:none;padding:5px 12px}nav a:hover{color:var(--accent);background:var(--surface)}
main{min-width:0}header{padding:8px 0 22px}h1{font-size:clamp(30px,4vw,44px);line-height:1.15;margin:12px 0}h2{font-size:25px;line-height:1.3;margin:0 0 16px}h3{font-size:16px;margin:24px 0 8px}
section{padding:28px;background:var(--surface);border:1px solid var(--line);border-radius:14px;margin-bottom:20px;scroll-margin-top:24px}
.notice{padding:18px 22px;border-left:4px solid var(--accent);background:var(--surface);margin:16px 0 24px}.label,.unknown,.meta{color:var(--muted);font-size:14px}.label{margin-bottom:4px}.prose{white-space:pre-wrap}
pre{overflow:auto;background:var(--paper);padding:18px;border-radius:9px;white-space:pre-wrap;overflow-wrap:anywhere}code{font:14px/1.6 ui-monospace,monospace}li{margin:7px 0}footer{font-size:14px;color:var(--muted);padding:12px 0 32px}
@media(max-width:760px){.layout{grid-template-columns:1fr;padding:20px 14px;gap:20px}aside{position:static;max-height:none}nav{grid-template-columns:repeat(2,minmax(0,1fr));gap:4px}.brand{margin-bottom:12px}section{padding:20px}}
""".replace("ACCENT", accent)
    return ('<!doctype html><html lang="en"><head><meta charset="utf-8">'
            '<meta name="viewport" content="width=device-width, initial-scale=1">'
            '<meta http-equiv="Content-Security-Policy" content="default-src \'none\'; style-src \'unsafe-inline\'; img-src \'none\'; font-src \'none\'; script-src \'none\'; base-uri \'none\'; form-action \'none\'">'
            '<meta name="referrer" content="no-referrer"><title>' + text(title) + '</title><style>' + css + '</style></head><body>'
            '<div class="layout"><aside><div class="brand">' + text(brand) + '</div><nav aria-label="Documentation sections">' + nav + '</nav></aside><main>'
            '<header><p class="label">Generated draft · public-source research</p><h1>' + text(title) + '</h1><p class="meta">Generated ' + text(provenance.get("received_at")) + '</p></header>'
            '<div class="notice"><strong>' + partial_text + '</strong><p>' + text(ANSWER_CAVEAT) + '</p><p>' + text(DOCS_SCOPE) + '</p></div>'
            '<section id="overview"><h2>Overview</h2><p class="prose">' + text(data.get("summary")) + '</p></section>'
            '<section id="requirements"><h2>Requirements</h2>' + items(data.get("requirements")) + '</section>' + ''.join(rendered)
            + '<section id="limitations"><h2>Limits and unknowns</h2><h3>Reported limitations</h3>' + items(data.get("limitations"))
            + '<h3>Unresolved questions</h3>' + items(data.get("unknowns")) + '<h3>Research-reported coverage (not independently verified)</h3>'
            + items(coverage.get("inspected_public_urls"), links=True) + '<h3>Not verified</h3>' + items(coverage.get("not_verified")) + '</section>'
            + '<section id="sources"><h2>Sources and provenance</h2><p>Provider source list; not a field-by-field citation map.</p>' + items(result.get("sources"), links=True)
            + '<p class="meta">Request ID: ' + text(provenance.get("request_id")) + '</p>'
            + items(result.get("caveats")) + '<p><a href="source.json">Inspect structured source JSON and usage metadata</a></p></section>'
            + '<footer>Local draft only. No publication, execution or truth verification was performed by this pipeline. Review cited evidence before relying on instructions.</footer>'
            + '</main></div></body></html>')
