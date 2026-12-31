"""Produce the adjacent, self-contained reading edition with Pandoc."""
from pathlib import Path
import re,subprocess as sp
root=Path(__file__).resolve().parents[1]
base='https://github.com/WILLxORxBILLY/obelisk-everything/blob/e2767509921c0bac2e6b064b1b0cefc92129b6d6/new/blueprint-transport/'
def section(f):
    source=(root/f).read_text().replace('i\\mathbin{\\mathrm{xor}}1','i\\oplus 1')
    for k in ('setup','data','reuse'):
        source=source.replace(r'{\rm '+k+'}', r'{\mathrm{'+k+'}}')
    if f=='length/README.md':
        for a,b in [(r'\(','$'),(r'\)','$'),(r'\[','$$'),(r'\]','$$')]: source=source.replace(a,b)
    def link(m):
        label,d=m.groups()
        if d.endswith('.svg'):return m.group(0)
        if f=='length/README.md' and not d.startswith('http'):d=d[3:] if d.startswith('../') else 'length/'+d
        anchor={'ACCESS.md':'#access','REPLAY.md':'#replay','length/README.md':'#length','REPORT-19.md':'#proof'}.get(d)
        url=anchor or (base.replace("blueprint-transport/", "")+d[3:] if d.startswith("../") else base+d if not d.startswith('http') else d)
        return label+'('+url+')'
    src=re.sub(r'(\])\(([^)]+)\)',link,source)
    h=sp.check_output(['pandoc','-f','markdown+tex_math_dollars+tex_math_single_backslash','-t','html5','--mathml','--wrap=none'],input=src.encode()).decode()
    h=re.sub(r'<img [^>]*src="(visual/\w+.svg)"[^>]*>',lambda m:(root/m[1]).read_text(),h)
    h=re.sub('<table[^>]*>','<div class="scroll"><table>',h).replace('</table>','</table></div>')
    return h.replace('id="math"','id="math-body"')
style="""
*{box-sizing:border-box}body{margin:0;color:#162c3c;background:#f4f7f6;font:17px/1.62 system-ui,sans-serif}
main{max-width:1060px;padding:clamp(18px,4vw,56px);margin:auto;background:white}
nav{max-width:1060px;margin:auto;background:#112b3c;padding:16px 5%;color:#b7f4df;display:flex;flex-wrap:wrap;gap:18px;font-size:16px}
nav a{color:white}a{color:#006857;text-underline-offset:.2em}article{padding-top:20px;overflow-wrap:anywhere}
h1,h2,h3{font-family:Georgia,serif;line-height:1.22;font-weight:500;text-wrap:balance}h1{font-size:clamp(32px,5vw,51px);margin:0}
h2{font-size:clamp(24px,3vw,32px);border-top:1px solid #d7e2df;padding-top:28px;margin-top:40px}h3{font-size:23px}
code{font-size:.92em}pre{padding:16px;background:#f5f8f7;overflow:auto}svg{width:100%;height:auto}figure{margin:28px auto}figcaption{display:none}
table{border-collapse:collapse;width:100%;font-size:16px;font-variant-numeric:tabular-nums}td,th{padding:8px;border-bottom:1px solid #d1dfdc;white-space:nowrap}
th{background:#e6f5f0;color:#005e52}li{margin:.7em 0}.scroll,math[display=block]{overflow:auto;max-width:100%}
math[display=block]{padding:14px;display:block;background:#f4f8f7}math{font-size:1.06em}article{overflow-wrap:anywhere}article svg{height:auto}
math[display=inline]{display:inline-block;vertical-align:middle;max-width:100%;overflow-x:auto}@media(max-width:680px){body{font-size:16px}li{margin-left:-8px}figure{overflow:auto}figure svg{min-width:690px}}
@media print{body{font-size:12pt}nav{display:none}main{padding:0}h2,h3{break-after:avoid}figure,table{break-inside:avoid}}
"""
s='<!DOCTYPE html><html lang="en"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Blueprint 19 · Exact reversible transport</title><style>'+style+'</style><nav>OBELISK / BLUEPRINT 19 <a href="#proof">Proof</a><a href="#length">Sharp bounds</a><a href="#access">Access and costs</a><a href="#replay">Replay</a></nav><main>'
for slug,f in [('proof','REPORT-19.md'),('length','length/README.md'),('access','ACCESS.md'),('replay','REPLAY.md')]:
    s+='<article id="'+slug+'">'+section(f)+'</article>'
assert s.count('<svg ')==6 and s.count('<math ')>20 and '<img ' not in s
(root/'delivery/Report-19.html').write_text(s+'</main></html>\n')
