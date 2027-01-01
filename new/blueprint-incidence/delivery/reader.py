"""Produce the adjacent, self-contained reading edition with Pandoc."""
from pathlib import Path
import re,subprocess as sp,html
root=Path(__file__).resolve().parents[1]
base='https://github.com/WILLxORxBILLY/obelisk-everything/blob/ab7c8aa008fa7fe1fdb006a11164f59c1d88393a/new/blueprint-incidence/'
def section(f):
    source=(root/f).read_text()
    source=source.replace(r'{\rm combined}',r'{\mathrm{combined}}').replace(r'{\rm initial}',r'{\mathrm{initial}}')
    def link(m):
        label,d=m.groups()
        if d.endswith('.svg'):return m.group(0)

        anchor={'visual/index.html':'#experiment','REPLAY.md':'#replay','visual/switch.html':'#switches','REPORT-28.md':'#proof'}.get(d)
        url=anchor or (base.replace("blueprint-incidence/", "")+d[3:] if d.startswith("../") else base+d if not d.startswith('http') else d)
        return label+'('+url+')'
    src=re.sub(r'(\])\(([^)]+)\)',link,source)
    h=sp.check_output(['pandoc','-f','markdown+tex_math_dollars+tex_math_single_backslash','-t','html5','--mathml','--wrap=none'],input=src.encode()).decode()
    h=re.sub(r'<img [^>]*src="((?:lift|visual)/\w+.svg)"[^>]*>',lambda m:(root/m[1]).read_text(),h)
    h=re.sub('<table[^>]*>','<div class="scroll"><table>',h).replace('</table>','</table></div>')
    if f=='REPORT-28.md':
        srcdoc=html.escape((root/'visual/index.html').read_text(),quote=True)
        h+='<section id="experiment"><h2>Executable atlas</h2><iframe title="Admission and observable parity" width="100%" height="2190" style="border:1px solid #cfdfdf" srcdoc="'+srcdoc+'"></iframe></section>'
        second=html.escape((root/'visual/switch.html').read_text(),quote=True)
        h+='<section id="switches"><h2>Switch lab</h2><iframe title="Routed parity" width="100%" height="1280" style="border:1px solid #cfdfdf" srcdoc="'+second+'"></iframe></section>'
    return h.replace('id="math"','id="math-body"')
style="""
*{box-sizing:border-box}body{margin:0;color:#162c3c;background:#f4f7f6;font:17px/1.62 system-ui,sans-serif}
main{max-width:1060px;padding:clamp(18px,4vw,56px);margin:auto;background:white}
nav{max-width:1060px;margin:auto;background:#112b3c;padding:16px 5%;color:#b7f4df;display:flex;flex-wrap:wrap;gap:18px;font-size:16px}
nav a{color:white}a{color:#006857;text-underline-offset:.2em}article{padding-top:20px;overflow-wrap:anywhere}
h1,h2,h3{font-family:Georgia,serif;line-height:1.23;font-weight:500;text-wrap:balance}h1{font-size:clamp(32px,5vw,51px);margin:0}
h2{font-size:clamp(25px,3vw,32px);border-top:1px solid #d7e2df;padding-top:28px;margin-top:40px}h3{font-size:23px}
code{font-size:.92em}pre{white-space:pre-wrap;overflow-wrap:anywhere;padding:16px;background:#f5f8f7;overflow:auto}svg{width:100%;height:auto}figure{margin:28px auto}figcaption{display:none}
table{border-collapse:collapse;width:100%;font-size:16px;font-variant-numeric:tabular-nums}td,th{padding:8px;border-bottom:1px solid #d1dfdc;white-space:normal;min-width:75px;overflow-wrap:normal;vertical-align:top}
th{background:#e6f5f0;color:#005e52}li{margin:.7em 0}.scroll,math[display=block]{overflow:auto;max-width:100%}
math[display=block]{padding:14px;display:block;background:#f4f8f7}math{font-size:1.06em}article{overflow-wrap:anywhere}article svg{height:auto}table td:first-child{min-width:110px}table tr:nth-child(even){background:#f5f9f9}figure{margin-inline:0}iframe{display:block;max-width:100%}svg[viewBox="0 0 680 640"]{max-width:680px;display:block;margin:auto}
math[display=inline]{display:inline-block;vertical-align:middle;max-width:100%;overflow-x:auto}@media(max-width:680px){body{font-size:16px}li{margin-left:-8px}figure{overflow:auto}article{min-width:0}figure svg{min-width:690px}}
@media print{body{font-size:12pt}nav{display:none}main{padding:0}h2,h3{break-after:avoid}figure,tr{break-inside:avoid}#experiment{display:none}}
"""
s='<!DOCTYPE html><html lang="en"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Blueprint 28 · Generated joint incidence</title><style>'+style+'</style><nav>OBELISK / BLUEPRINT 28 <a href="#proof">Proof</a><a href="#experiment">Atlas</a><a href="#switches">Switch lab</a><a href="#replay">Replay</a></nav><main>'
for slug,f in [('proof','REPORT-28.md'),('replay','REPLAY.md')]:
    s+='<article id="'+slug+'">'+section(f)+'</article>'
assert s.count('<svg ')==3 and s.count('<math ')>20 and '<img ' not in s
(root/'delivery/Report-28.html').write_text(s+'</main></html>\n')
