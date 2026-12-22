"""Deterministic, offline renderer for the bounded manuscript Markdown dialect.

The source explicitly orders complete chapters. Includes expand proof bodies, never
iframes or fetched resources. Unicode mathematics and native MathML need no CDN.
"""

from __future__ import annotations

import hashlib
import html
import json
import re
from collections import Counter
from html.parser import HTMLParser
from pathlib import Path

INCLUDES = (
    "CONJECTURE.md",
    "proofs/height-composition.md",
    "MODEL.md",
    "PROOF.md",
    "proofs/general.md",
    "proofs/temporal.md",
    "proofs/axiom-allowance.md",
    "proofs/joined.md",
    "proofs/coupling.md",
    "proofs/surface.md",
    "proofs/applications.md",
    "proofs/interfaces.md",
)


def slug(text: str) -> str:
    return re.sub(r"[^a-z0-9]+", "-", text.lower()).strip("-")


def prefix(name: str) -> str:
    return slug(Path(name).stem)


def inline(text: str) -> str:
    # Source text is escaped before styling; raw HTML is not a manuscript input.
    result = html.escape(text)
    result = re.sub(r"`([^`]+)`", r"<code>\1</code>", result)
    result = re.sub(r"\*\*([^*]+)\*\*", r"<strong>\1</strong>", result)
    result = re.sub(r"(?<!\*)\*([^*]+)\*(?!\*)", r"<em>\1</em>", result)

    def link(match: re.Match[str]) -> str:
        label, target = match.groups()
        file, _, anchor = target.partition("#")
        if file in INCLUDES:
            target = "#" + prefix(file) + ("-" + anchor.lower() if anchor else "")
        return f'<a href="{target}">{label}</a>'

    return re.sub(r"\[([^]]+)\]\(([^)]+)\)", link, result)


def table_cells(line: str) -> list[str] | None:
    """Bounded dialect: outer pipes are required; escaped cell pipes are literal."""
    line = line.strip()
    if len(line) < 2 or not (line.startswith("|") and line.endswith("|")):
        return None
    return [cell.strip() for cell in re.split(r"(?<!\\)\|", line[1:-1])]


def table_start(lines: list[str], position: int) -> bool:
    if position + 1 >= len(lines):
        return False
    header = table_cells(lines[position])
    delimiter = table_cells(lines[position + 1])
    return bool(
        header
        and delimiter
        and len(header) == len(delimiter)
        and all(re.fullmatch(r":?-{3,}:?", cell) for cell in delimiter)
    )


def markdown(text: str, namespace: str) -> tuple[str, list[tuple[int, str, str]]]:
    lines = text.splitlines()
    output: list[str] = []
    headings: list[tuple[int, str, str]] = []
    position = 0
    while position < len(lines):
        line = lines[position].strip()
        if not line:
            position += 1
            continue
        heading = re.match(r"^(#{1,6})\s+(.+)$", line)
        if heading:
            level = min(len(heading[1]) + 1, 6)
            title = heading[2]
            ident = (
                namespace
                if len(heading[1]) == 1 and not namespace.startswith("narrative-")
                else namespace + "-" + slug(title)
            )
            headings.append((level, ident, title))
            output.append(f'<h{level} id="{ident}">{inline(title)}</h{level}>')
            position += 1
        elif line.startswith("```"):
            block: list[str] = []
            position += 1
            while position < len(lines) and not lines[position].startswith("```"):
                block.append(lines[position])
                position += 1
            if position == len(lines):
                raise ValueError("unclosed manuscript code block")
            output.append("<pre><code>" + html.escape("\n".join(block)) + "</code></pre>")
            position += 1
        elif table_start(lines, position):
            header = table_cells(line)
            assert header is not None
            rows = [header]
            position += 2  # The required delimiter belongs to syntax, not table content.
            while position < len(lines):
                cells = table_cells(lines[position])
                if cells is None or len(cells) != len(header):
                    break
                rows.append(cells)
                position += 1
            table = []
            for index, cells in enumerate(rows):
                tag = "th" if index == 0 else "td"
                table.append(
                    "<tr>"
                    + "".join(f"<{tag}>{inline(x.replace(r'\|', '|'))}</{tag}>" for x in cells)
                    + "</tr>"
                )
            output.append('<div class="table-scroll"><table>' + "".join(table) + "</table></div>")
        elif re.match(r"^(?:[-*]|\d+\.)\s", line):
            ordered = bool(re.match(r"^\d+\.", line))
            tag = "ol" if ordered else "ul"
            items = []
            pattern = r"^\d+\.\s+" if ordered else r"^[-*]\s+"
            while position < len(lines) and re.match(pattern, lines[position].strip()):
                items.append(
                    "<li>" + inline(re.sub(pattern, "", lines[position].strip())) + "</li>"
                )
                position += 1
            start = f' start="{line.split(".", 1)[0]}"' if ordered else ""
            output.append(f"<{tag}{start}>" + "".join(items) + f"</{tag}>")
        else:
            paragraph = [line]
            position += 1
            while position < len(lines) and lines[position].strip():
                if re.match(r"^(#|```|\||[-*] |\d+\. )", lines[position]):
                    break
                paragraph.append(lines[position].strip())
                position += 1
            content = " ".join(paragraph)
            if (
                len(content) < 210
                and ("=" in content or "⇔" in content)
                and len(content.split()) < 24
                and "`" not in content
                and not content.endswith("Proof.")
            ):
                expression = html.escape(content)
                expression = re.sub(
                    r"([A-Za-zΩρτμλκ])_([A-Za-z0-9]+|\{[^}]+\})",
                    lambda m: m[1] + "<sub>" + m[2].strip("{}") + "</sub>",
                    expression,
                )
                expression = re.sub(r"\^([0-9]+)", r"<sup>\1</sup>", expression)
                output.append('<div class="formula">' + expression + "</div>")
            else:
                output.append("<p>" + inline(content) + "</p>")
    return "\n".join(output), headings


STYLE = """
:root{color-scheme:light;--ink:#18232d;--link:#155887}
*{box-sizing:border-box}html{scroll-behavior:smooth}body{overflow-wrap:anywhere;margin:0;color:var(--ink);background:#faf9f6;
font:18px/1.7 Georgia,'Times New Roman',serif}header,main,footer{max-width:1000px;margin:auto;padding:2rem 2.5rem}
header{border-bottom:3px solid #294d60}h1,h2,h3,h4,nav,summary{font-family:system-ui,sans-serif;line-height:1.3}
h1{font-size:2.6rem;letter-spacing:-.04em}h2{margin-top:3rem;padding-top:1rem;border-top:1px solid #bdcbd1}
h3{margin-top:2.2rem}h2,h3,h4,section,details{scroll-margin-top:1rem}p{margin:1rem 0}a{color:var(--link)}
nav{background:#eef2f3;padding:1.5rem;max-width:1000px;margin:1rem auto;font-size:15px;columns:2}
nav a{display:block;break-inside:avoid;margin:.35rem 0}nav .sub{padding-left:1rem;font-size:14px}
code{font: .88em ui-monospace,monospace;overflow-wrap:anywhere}pre{white-space:pre-wrap;background:#edf0ef;padding:1rem}
table{border-collapse:collapse;font:15px/1.5 system-ui,sans-serif;width:100%}td,th{border:1px solid #becbd0;padding:.5rem;vertical-align:top;text-align:left}
.table-scroll{overflow:auto}blockquote{margin:1rem 0;padding:.5rem 1.2rem;border-left:3px solid #788f9c;white-space:pre-wrap;overflow-wrap:anywhere}
.formula{font:1.3rem/1.8 'STIX Two Math','Cambria Math',serif;padding:1rem;text-align:center;background:#eef2f3;overflow:auto}
math{font-size:1.4rem}details{margin:1rem 0;padding:.7rem;border:1px solid #ccd5d8}summary{cursor:pointer;font-size:15px;overflow-wrap:anywhere}
.notice{padding:1rem 1.3rem;background:#e9f0ee;border-left:4px solid #315b4d}.meta{font:14px/1.7 system-ui,sans-serif;color:#455c65}
@media(max-width:650px){header,main,footer{padding:1.2rem}h1{font-size:2rem}body{font-size:17px}nav{columns:1;margin:1rem;padding:1rem}}
@media print{body{background:white;font-size:11pt}header,main,footer{padding:0;max-width:none}nav{columns:2;font-size:9pt}h2,h3{break-after:avoid}pre,table{font-size:9pt}details{break-inside:avoid}a{color:inherit;text-decoration:none}}
"""


def document(root: Path) -> str:
    from verify import expanded_obligations, source_texts

    source = (root / "MANUSCRIPT.md").read_text()
    parts = re.split(r"^!include (.+)$", source, flags=re.MULTILINE)
    body: list[str] = []
    headings: list[tuple[int, str, str]] = []
    used: list[str] = []
    for index, part in enumerate(parts):
        if index % 2:
            if part not in INCLUDES or part in used:
                raise ValueError("unexpected or repeated manuscript include: " + part)
            used.append(part)
            rendered, titles = markdown((root / part).read_text(), prefix(part))
        else:
            rendered, titles = markdown(part, "narrative-" + str(index))
        body.append(rendered)
        headings.extend(titles)
    if set(used) != set(INCLUDES):
        raise ValueError("manuscript omits a complete proof/model chapter")
    contents = "".join(
        f'<a class="{"sub" if level > 2 else "chapter"}" href="#{ident}">{html.escape(title)}</a>'
        for level, ident, title in headings
    )
    rows = expanded_obligations(root)
    counts = Counter(row["status"] for row in rows)
    appendix = [
        '<h2 id="source-evidence">Exact primary spans and complete obligation accounting</h2>',
        "<p>These appendices preserve evidence and accounting. They do not replace the preceding arguments. "
        "Open a commitment to read its full exact source span; the canonical complete dialogue remains in "
        '<a href="sources/dialogue.json">sources/dialogue.json</a> and the complete ideate snapshots in sources/two-lane/, sources/l2-closure/ and sources/l3-closure/ and sources/sealed-20260923/ (with replay/summary/automated-row classification).</p>',
    ]
    appendix.append(
        "<p>" + "; ".join(f"{html.escape(k)}: {v}" for k, v in sorted(counts.items())) + ".</p>"
    )
    appendix.append(
        '<div class="table-scroll"><table><tr><th>Obligation</th><th>Status</th><th>Proof families</th><th>Disposition</th></tr>'
    )
    for row in rows:
        appendix.append(
            "<tr>"
            + "".join(
                "<td>" + html.escape(str(value)) + "</td>"
                for value in (
                    row["id"],
                    row["status"],
                    ", ".join(row["proofs"]),
                    row["disposition"],
                )
            )
            + "</tr>"
        )
    appendix.append("</table></div>")
    texts = source_texts(root)
    for row in json.loads((root / "sources/commitments.json").read_text()):
        lo, hi = row["span"]
        caption = f"{row['id']} · {row['source']}[{lo}:{hi}] · {row['speaker']} · {row['chronological_status']}"
        appendix.append(
            f'<details id="{row["id"]}"><summary>{html.escape(caption)}</summary><blockquote>'
            + html.escape(texts[row["source"]][lo:hi])
            + '</blockquote><p class="meta">'
            + html.escape(row["scope"] + " — " + row["disposition"])
            + "</p></details>"
        )
    bound = {
        name: hashlib.sha256((root / name).read_bytes()).hexdigest()
        for name in ("MANUSCRIPT.md", *INCLUDES, "OBLIGATIONS.json", "sources/commitments.json")
    }
    return (
        '<!doctype html>\n<html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">'
        "<title>Obelisk: a source-faithful three-layer mathematical treatment · 2.0</title><style>"
        + STYLE
        + '</style></head><body><header><p class="meta">Research incorporation draft · edition 2.0 · Groves · issue #450, continued by #465, #484 and #489</p>'
        "<h1>Obelisk: three layers, conditional realizations and limits</h1>"
        "<p>The recovered model, complete proofs, general finite construction, counterexamples and source evidence in one offline treatment.</p>"
        '<div class="formula"><math xmlns="http://www.w3.org/1998/Math/MathML" display="block">'
        '<mrow><msub><mi>L</mi><mn>1</mn></msub><mo>=</mo><mn>1</mn><mo>:</mo><mspace width="1em"/>'
        "<msub><mi>V</mi><mrow><mi>s</mi><mo>,</mo><mi>n</mi></mrow></msub><mo>=</mo>"
        "<msub><mi>L</mi><mrow><mn>2</mn><mo>,</mo><mi>s</mi></mrow></msub><mo>×</mo>"
        "<msub><mi>L</mi><mrow><mn>3</mn><mo>,</mo><mi>n</mi></mrow></msub></mrow></math>"
        '<span class="meta">Outside the operative, observed domain, use tagged reports rather than a fabricated zero.</span></div></header>'
        '<nav aria-label="Manuscript contents">'
        + contents
        + '<a href="#source-evidence">Exact spans and obligation accounting</a></nav>'
        "<main>"
        + '<figure aria-label="Reference cross-section, not an interior simulation" style="margin:1rem 0">'
        '<svg viewBox="0 0 360 310" role="img" aria-labelledby="reference-title" style="width:100%;max-width:360px;height:auto">'
        '<title id="reference-title">Local 45° cone. The rectangle is the historical shared-rim cylinder class.</title>'
        '<rect x="70" y="35" width="260" height="220" fill="#f0f5f3" stroke="#536f80" stroke-width="2"/>'
        '<path d="M70 255 L200 35 L330 255 Z" fill="none" stroke="#315b4d" stroke-width="3"/>'
        '<path d="M200 35 L200 255" stroke="#999" stroke-dasharray="4 4"/>'
        '<g fill="#315b4d"><circle cx="200" cy="35" r="5"/><circle cx="200" cy="145" r="5"/><circle cx="200" cy="255" r="5"/></g>'
        '<g font-family="sans-serif" font-size="16" fill="#243e48">'
        '<text x="210" y="32">1</text>'
        '<text x="210" y="142">2</text>'
        '<text x="210" y="252">3</text>'
        '<text x="70" y="290">Rim contact • caps retained</text></g></svg>'
        "<figcaption>1: governing ought/preference at the apex. 2: joint nuance at the middle. 3: descriptive resolution at the base. Reference cross-section of the local 45° cone. The rectangle is the historical shared-rim cylinder class, not a current semantic bound and not a mandatory envelope. "
        "The September 30 label withdrawal is in M22 and M26. Cone compression remains a hypothesis. "
        "The center roles do not measure one scalar or model an interior state (M22/S12).</figcaption></figure>"
        + "\n".join(body + appendix)
        + '</main><footer><p class="meta">Deterministically rendered from local sources; independent review of this edition pending; '
        "no remote scripts, fonts or mathematical rendering service. Written proofs, kernel certificates and finite diagnostics are distinguished in the text.</p>"
        '<script type="application/json" id="manuscript-inputs">'
        + json.dumps(bound, sort_keys=True)
        + "</script></footer></body></html>\n"
    )


class Structure(HTMLParser):
    def __init__(self) -> None:
        super().__init__()
        self.ids: list[str] = []
        self.links: list[str] = []

    def handle_starttag(self, tag: str, attrs: list[tuple[str, str | None]]) -> None:
        values = dict(attrs)
        if values.get("id"):
            self.ids.append(str(values["id"]))
        if tag == "a" and str(values.get("href", "")).startswith("#"):
            self.links.append(str(values["href"])[1:])


def validate(root: Path) -> dict[str, object]:
    actual = (root / "REPORT.html").read_text()
    if actual != document(root):
        raise ValueError("rendered manuscript differs from complete current sources")
    parsed = Structure()
    parsed.feed(actual)
    if len(parsed.ids) != len(set(parsed.ids)) or not set(parsed.links) <= set(parsed.ids):
        raise ValueError("duplicate manuscript anchors or broken internal reference")
    return {
        "status": "PASS_RENDER_SOURCE_AGREEMENT",
        "chapters": list(INCLUDES),
        "anchors": len(parsed.ids),
        "internal_links": len(parsed.links),
        "html_bytes": len(actual.encode()),
        "sha256": hashlib.sha256(actual.encode()).hexdigest(),
        "semantic_limit": "Structural/render agreement is not proof correctness; independent reviewers read the full argument.",
    }
