"""Build the offline Inevitable.html reader. Python 3.9+, Markdown 3.9, latex2mathml 3.78.1."""
import argparse
import html
import re
from pathlib import Path
from xml.etree import ElementTree as ET

import markdown
from latex2mathml.converter import convert

ROOT = Path(__file__).resolve().parent
CHAPTERS = ("README","prediction","hardness","consistency","phases","boundaries","audit")
NAMES = {k + ".md": k.lower() for k in CHAPTERS}
ESC = html.escape
TOKEN = re.compile(
    r"(?m)^\x60{3}.*?\n[\s\S]*?^\x60{3}[ \t]*$|^~~~.*?\n[\s\S]*?^~~~[ \t]*$"
    r"|\x60[^\x60\n]+\x60|\$\$[\s\S]+?\$\$|\\\[[\s\S]+?\\\]|\\\([^\n]+?\\\)|(?<!\\)\$[^\n$]+\$"
)
STYLE = """
:root{color-scheme:light;--paper:#faf8f2;--ink:#202e2d;--soft:#556460;--teal:#075e59;--red:#a34726;--line:#d6d8ce;--sans:system-ui,-apple-system,sans-serif}
*{box-sizing:border-box}
html{scroll-padding:1.5rem}
body{margin:0;background:var(--paper);color:var(--ink);font:19px/1.7 Georgia,"Times New Roman",serif}
a{color:var(--teal);text-decoration-thickness:1px;text-underline-offset:.17em}
a:hover{color:var(--red)}
a:focus-visible{outline:2px solid var(--red);outline-offset:4px}
.wrap{max-width:1180px;margin:auto;display:grid;grid-template-columns:240px minmax(0,1fr);gap:clamp(36px,6vw,84px);padding:0 34px}
aside{position:sticky;top:0;align-self:start;height:100vh;overflow:auto;padding:44px 0}
.brand{font:normal 38px/1.2 Georgia,serif;letter-spacing:-.04em;margin:7px 0 27px}
.kicker,.num{font:700 12px/1.45 var(--sans);letter-spacing:.145em;color:var(--red);text-transform:uppercase}
nav a{display:flex;align-items:baseline;gap:11px;font:500 14px/1.45 var(--sans);padding:12px 0;text-decoration:none;border-top:1px solid var(--line);color:var(--ink)}
.num{font-size:11px;letter-spacing:.08em;font-variant-numeric:tabular-nums}
.demo{margin-top:22px;display:block;padding:12px 14px;background:#e3eee8;border-radius:5px;text-decoration:none;font:600 14px/1.45 var(--sans)}
main{min-width:0}
article{padding:45px 0 34px;border-bottom:1px solid var(--line);overflow-wrap:break-word}
h1,h2,h3,h4{line-height:1.16;text-wrap:balance}
h1{font-size:clamp(2.3rem,4.6vw,3.65rem);margin:.28em 0 .6em;font-weight:400;letter-spacing:-.04em}
h2{font-size:1.63em;font-weight:400;margin:1.55em 0 .53em;letter-spacing:-.025em}
h3,h4{font:650 1em/1.4 var(--sans);margin:1.8em 0 .55em}
p{margin:.9em 0}strong{color:#1c4541}
ul,ol{padding-left:1.3em}li{margin:.62em 0;padding-left:.25em}li::marker{color:var(--red)}
blockquote{border-left:3px solid #bba285;padding-left:1.2em;margin:1.3em 0;color:var(--soft)}
code,pre{font: .83em/1.55 ui-monospace,Menlo,monospace}
code{overflow-wrap:anywhere;color:#344d4b;background:#eceee6;padding:.12em .26em;border-radius:3px}
span[title]:not(.eq){display:inline-block;vertical-align:middle;max-width:100%;overflow-x:auto;overflow-y:hidden;line-height:1.35;padding:1px 0}
pre,.wide,.eq{max-width:100%;overflow-x:auto}
pre{background:#eceee6;padding:14px}pre code{font-size:1em}
table{border-collapse:collapse;font:15px/1.55 var(--sans);width:100%}
th,td{padding:.6em;text-align:left;vertical-align:top;border-bottom:1px solid var(--line)}
th{background:#e9eee8}math{font-size:1.03em;color:#122f32}
.eq{display:block;margin:.7em 0;padding:.48em .2em;line-height:normal}
.eq math{min-width:max-content;margin:auto}
.end{margin-top:36px;display:flex;justify-content:space-between;gap:14px;font:600 14px/1.4 var(--sans)}
.end a{text-decoration:none}
@media(max-width:840px){.wrap{display:block;max-width:750px;padding:0 clamp(16px,5vw,34px)}body{font-size:18px}aside{position:static;height:auto;padding:25px 0 0}.brand{font-size:34px;margin-bottom:18px}nav a{padding:8px 0}.demo{margin-top:12px}article{padding-top:32px}h2{font-size:1.5em}}
@media print{aside,.end{display:none}.wrap{display:block;padding:0}body{background:white;color:black;font-size:11pt}article{break-before:page;padding:0}article:first-child{break-before:auto}h1{font-size:25pt}h2,h3{break-after:avoid}.eq,table,pre{break-inside:avoid}.eq{overflow:visible;font-size:10pt}}
"""


def math_html(raw):
    block = raw.startswith(("$$", r"\["))
    size = 2 if block or raw.startswith(r"\(") else 1
    tex = raw[size:-size].strip()
    expr = re.sub(r"\\tag\{([^}]+)\}", r"\\qquad\\text{(\1)}", tex)
    expr = re.sub(r"\\(mathbb|mathcal|mathsf|mathrm|mathbf)\s+([a-zA-Z])", r"\\\1{\2}", expr)
    expr = re.sub(r"\\t?frac\s?(\d)(\d)", r"\\frac{\1}{\2}", expr)
    expr = re.sub(r"\\sqrt(\d)", r"\\sqrt{\1}", expr)
    xml = convert(expr, display="block" if block else "inline")
    tree = ET.fromstring(xml)
    residue = re.findall(r"\\[a-zA-Z]+", "".join(tree.itertext()))
    if residue:
        print("Check TeX", residue, tex)
    klass = ' class="eq"' if block else ""
    return f'<span{klass} title="{ESC(tex)}">{xml}</span>'


def render(key, source):
    formulas = []

    def math_token(match):
        raw = match.group()
        if raw.startswith(("\x60", "~~~")):
            return raw
        formulas.append(math_html(raw))
        return f"GRAVITYMATH{len(formulas)}END"

    masked = TOKEN.sub(math_token, source)
    body = markdown.markdown(masked, extensions=["tables", "fenced_code", "sane_lists", "toc"])
    body = re.sub(r'id="([^"]+)"', lambda m: f'id="{key}-{m[1]}"', body)

    def href(match):
        target = html.unescape(match[1])
        if target.startswith(("http://", "https://")):
            return f'href="{ESC(target)}" rel="noopener noreferrer"'
        file, _, part = target.partition("#")
        dest = NAMES.get(file.removeprefix("./")) if file else key
        if dest:
            target = "#" + dest + ("-" + part if part else "")
        if target.startswith("/"):
            target = "file://" + target
        return f'href="{ESC(target)}"'

    body = re.sub(r'href="([^"]+)"', href, body)
    body = body.replace("<table>", '<div class="wide"><table>').replace("</table>", "</table></div>")
    return re.sub(r"GRAVITYMATH(\d+)END", lambda m: formulas[int(m[1])-1], body)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--preview", action="store_true", help="Skip chapters still being drafted")
    args = parser.parse_args()
    sections = []
    for i, chapter in enumerate(CHAPTERS, 1):
        path = ROOT / (chapter + ".md")
        if args.preview and not path.exists():
            continue
        source = path.read_text(encoding="utf-8")
        title = ESC(re.search(r"(?m)^# (.+)$", source)[1])
        sections.append((i, chapter.lower(), title, render(chapter.lower(), source)))
    nav = "".join(f'<a href="#{key}"><span class="num">{i:02}</span>{title}</a>'
                  for i, key, title, body in sections)
    content = []
    for pos, (i, key, title, body) in enumerate(sections):
        onward = ""
        if pos + 1 < len(sections):
            onward = f'<a href="#{sections[pos+1][1]}">Next chapter →</a>'
        content.append(f'<article id="{key}"><div class="kicker">Chapter {i:02}</div>{body}'
                       f'<div class="end"><a href="#top">↑ Contents</a>{onward}</div></article>')
    page = f"""<!doctype html>
<html lang="en"><head><meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>When is gravity inevitable? · Obelisk</title><style>{STYLE}</style></head>
<body id="top"><div class="wrap">
<aside><div class="kicker">Obelisk · Research</div><div class="brand">Gravity and<br>P = NP</div>
<nav aria-label="Chapters">{nav}</nav>
<a class="demo" href="experiment.html">Try the twelve counters ↗</a>
<a class="demo" style="margin-top:8px" href="phase-test.html">Compare two phases ↗</a></aside>
<main>{''.join(content)}</main></div></body></html>"""
    ids = set(re.findall(r' id="([^"]+)"', page))
    missing = set(re.findall(r'href="#([^"]+)"', page)) - ids
    if missing:
        print("Missing internal anchors", sorted(missing))
    (ROOT / "Inevitable.html").write_text(page, encoding="utf-8")
    print("Inevitable.html", len(sections), "chapters,", page.count("<math "), "formulas")


if __name__ == "__main__":
    main()
