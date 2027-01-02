"""Self-contained technical reader. Regenerate with Pandoc."""
from pathlib import Path
import re,html,subprocess as sp
from urllib.parse import urljoin
s=Path(__file__).resolve().parents[1]
base='https://github.com/WILLxORxBILLY/obelisk-everything/blob/210e72006e65278f2cf3b3fb1eab260e61658967/new/blueprint-feedback34/'
def section(f):
    data=(s/f).read_text().replace(r'{\rm comp}',r'{\mathrm{comp}}').replace(r'{\rm slots}',r'{\mathrm{slots}}')
    data=data.replace(r'{\rm adaptive}',r'{\mathrm{adaptive}}').replace(r'{\rm fixed}',r'{\mathrm{fixed}}')
    data=re.sub(r'\]\(([^ )]+)\)',lambda m:']('+urljoin(urljoin(base,f),m[1])+')',data)
    txt=sp.check_output(['pandoc','-f','markdown+tex_math_dollars','-t','html5','--mathml','--wrap=none'],input=data.encode()).decode()
    return re.sub('<table[^>]*>','<div class="scroll"><table>',txt).replace('</table>','</table></div>')
def lab(f,label):
    return '<iframe title="'+label+'" srcdoc="'+html.escape((s/f).read_text(),quote=True)+'"></iframe>'
def plate(f):
    return """<figure><button type="button" class="zoom" aria-pressed="false" onclick="let on=this.parentNode.classList.toggle('wide');this.textContent=on?'Fit to page':'Enlarge plate';this.setAttribute('aria-pressed',on)">Enlarge plate</button>"""+(s/f).read_text()+'</figure>'
top="""<!doctype html><html lang=en><meta charset=utf-8><meta name=viewport content="width=device-width,initial-scale=1"><title>Obelisk 34 · What must survive a second look?</title>
<style>
*{box-sizing:border-box}body{margin:0;color:#122f43;background:#f9faf7;font:18px/1.62 system-ui,sans-serif}nav{display:flex;gap:1.1em;flex-wrap:wrap;background:#112c39;color:#a1decd;align-items:center;padding:16px 5vw;font-size:15px}a{color:#006455;text-underline-offset:3px}nav a{color:white}
main{margin:auto;max-width:1140px;padding:30px clamp(12px,4vw,55px) 90px}article{max-width:900px;margin:50px auto;overflow-wrap:anywhere}h1,h2,h3{font-family:Georgia,serif;font-weight:500;line-height:1.12;text-wrap:balance}h1{font-size:clamp(34px,6vw,59px);margin:10px 0 18px}h2{font-size:clamp(26px,4vw,38px);margin-top:48px}h3{font-size:26px}figure{margin:35px auto;overflow-x:auto}svg{width:100%;display:block;height:auto;min-width:720px}iframe{border:1px solid #c8d8d3;width:100%;height:min(92vh,1250px);min-height:500px;border-radius:9px}table{border-collapse:collapse;font-size:15px}td,th{border-bottom:1px solid #cfdfde;padding:.45em .74em;text-align:left}tr:first-child th{background:#e4efeb}.scroll,pre,math[display=block]{display:block;max-width:100%;overflow:auto}math[display=inline]{display:inline-block;vertical-align:middle;max-width:100%;overflow-x:auto}pre{padding:16px;background:white}section{padding:20px 0}#test{background:#132e40;color:white;padding:clamp(16px,4vw,45px);border-radius:18px}#test h2{margin:0}button{font-size:18px;background:#e0f3ed;color:#11372d;border:0;padding:10px 18px;margin:0 5px 10px 0;border-radius:9px;cursor:pointer}#row{display:grid;grid-template-columns:repeat(3,1fr);gap:9px}#row div{border:1px solid #85a9ae;padding:.65em;border-radius:8px;line-height:1.5}#row b{color:#75e6c3;font-size:22px}.no{background:#762726}#status{padding-top:16px;font-weight:bold}.tag{color:#065b50;font-weight:700;font-size:13px;letter-spacing:.1em}small{display:block} @media(max-width:660px){body{font-size:16px}#row{grid-template-columns:1fr}#row div{display:flex;justify-content:space-between;align-items:center}article ul{padding-left:18px}} @media print{nav,iframe,#labs,#test{display:none}body{font-size:11pt}figure{break-inside:avoid}svg{min-width:unset}h1,h2,h3{break-after:avoid}}
#hero{background:#112c39;color:white;padding:clamp(18px,4vw,45px);border-radius:9px}#hero a{color:#85e3ce}#hero p{max-width:730px}.tag{color:#8be1cb}.ruler{display:flex;flex-wrap:wrap;gap:12px}.ruler div{border-top:1px solid #56817d;flex:1 1 150px;padding-top:10px}.ruler b{display:block;color:#8ae4cf;font-size:29px}.ruler small{font-size:14px} article+article{border-top:2px solid #94cabf;padding-top:44px}nav{line-height:1.25}iframe{min-height:820px}#studio iframe{min-height:760px;height:840px}code{font-size:90%}pre{white-space:pre-wrap;overflow-wrap:anywhere} #studio h2,#labs h2{margin-top:20px} @media(max-width:620px){#studio iframe{height:1130px}}@media print{#studio,#labs{display:none}#hero,#hero b,#hero a,#hero .tag{color:#12313f;background:white}}
#studio iframe{height:1020px}#labs iframe{height:1100px}main,article{min-width:0} #hero h1{max-width:20ch}.menu{display:flex;flex-wrap:wrap;gap:14px;margin:24px auto 0}.menu a{padding:6px 12px;background:#e2efea;border-radius:8px;font-weight:600;font-size:15px}#hero .tag{color:#9fe9cf}#hero p{max-width:66ch}blockquote{border-left:4px solid #667;margin-left:0;padding-left:1em}
@media(max-width:620px){#studio iframe{height:1250px}#labs iframe{height:1340px}article ol{padding-left:22px}nav{gap:12px}#hero h1{font-size:34px}}@media print{.menu{display:none}}
#hero h1{max-width:24ch} figure{margin:25px auto}article{color:#102e39}#studio iframe{height:1090px;box-shadow:0 5px 25px #0c2f3f22;border:1px solid #b5c8c7}
.zoom{display:none}@media(max-width:800px){figure svg{min-width:0}figure.wide svg{min-width:900px}.zoom{display:block;position:sticky;left:0;font-size:15px}}@media print{.zoom{display:none}}
@media(max-width:620px){figure{overflow-x:auto}#studio iframe{height:1060px}}@media print{figure svg{min-width:0}#studio{display:none}}
@media print{#labs,nav{display:none}article{font-size:12pt}figure{break-inside:avoid}}
</style><nav><b>OBELISK &nbsp; / &nbsp; 34</b><a href="#labs">Try the circuits</a><a href="#allocation">Allocation</a><a href="#studio">Try the contact</a><a href="#report">Proof and costs</a><a href="#memory">Memory</a><a href="#read">Feedback</a><a href="#replay">Replay</a></nav><main>
<section id=hero><div class=tag>BLUEPRINT 34 &nbsp; / &nbsp; REFERENCE AND REUSE</div>
<h1>What must survive a second look?</h1>
<p>A later reader owes just one answer. Did anything change? If it has no access to the starting value, every possible starting value can force a different distinction. Which ones must travel with the record?</p>
<div class=ruler><div><b>15 → 17</b><small>reads after adding one legal pair</small></div><div><b>6 → 3</b><small>reads per later exposure with three carried bits</small></div><div><b>28</b><small>reads for the two-time contact</small></div><div><b>655,360</b><small>ranks with 24 adaptive readings</small></div></div></section>
<div class=menu><a href="#envelope">All-size bound</a><a href="#fixed">Fixed interfaces</a><a href="#audit">Sources and prior art</a><a href="#handoff">Peer handoff</a></div>
"""
def article(anchor,file):
    return '<article id="'+anchor+'">'+section(file)+'</article>'
def assemble():
    body=top+plate('group/price.svg')
    body+='<section id=labs><h2>Run the two generated circuits</h2>'+lab('group/index.html','Contact choices and local allocation')+'</section>'
    body+=article('allocation','ALLOCATION.md')+plate('atlas/contact.svg')
    body+='<section id=studio><h2>Change the installation, hold the packet fixed</h2>'+lab('atlas/index.html','Execution and restoration')+'</section>'
    body+=article('report','REPORT-34.md')+plate('atlas/price.svg')
    for anchor,file in [('memory','WINDOWS.md'),('envelope','PLATEAU.md'),('read','parity/README.md'),('fixed','fixed/README.md'),('audit','SOURCES.md'),('handoff','HANDOFF.md'),('replay','REPLAY.md')]:
        body+=article(anchor,file)
    return body+'</main></html>\n'
if __name__=='__main__':(s/'delivery/Report.html').write_text(assemble())
