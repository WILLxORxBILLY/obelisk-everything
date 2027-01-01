"""Self-contained technical reader. Regenerate with Pandoc."""
from pathlib import Path
import re,html,subprocess as sp
from urllib.parse import urljoin
s=Path(__file__).resolve().parents[1]
base='https://github.com/WILLxORxBILLY/obelisk-everything/blob/be0db32851110dc69bbb4732684a9b7ae4b2cfc9/new/blueprint-sweep31/'
def section(f):
    data=(s/f).read_text().replace(r'{\rm comp}',r'{\mathrm{comp}}').replace(r'{\rm slots}',r'{\mathrm{slots}}')
    data=re.sub(r'\]\(([^ )]+)\)',lambda m:']('+urljoin(urljoin(base,f),m[1])+')',data)
    txt=sp.check_output(['pandoc','-f','markdown+tex_math_dollars','-t','html5','--mathml','--wrap=none'],input=data.encode()).decode()
    return re.sub('<table[^>]*>','<div class="scroll"><table>',txt).replace('</table>','</table></div>')
def lab(f,label):
    return '<iframe title="'+label+'" srcdoc="'+html.escape((s/f).read_text(),quote=True)+'"></iframe>'
def plate(f):
    return '<figure>'+(s/f).read_text()+'</figure>'
top="""<!doctype html><html lang=en><meta charset=utf-8><meta name=viewport content="width=device-width,initial-scale=1"><title>Obelisk 31 · What fresh choices can compute</title>
<style>
*{box-sizing:border-box}body{margin:0;color:#122f43;background:#f9faf7;font:18px/1.62 system-ui,sans-serif}nav{display:flex;gap:1.1em;flex-wrap:wrap;background:#112c39;color:#a1decd;align-items:center;padding:16px 5vw;font-size:15px}a{color:#006455;text-underline-offset:3px}nav a{color:white}
main{margin:auto;max-width:1140px;padding:30px clamp(12px,4vw,55px) 90px}article{max-width:900px;margin:50px auto;overflow-wrap:anywhere}h1,h2,h3{font-family:Georgia,serif;font-weight:500;line-height:1.12;text-wrap:balance}h1{font-size:clamp(34px,6vw,59px);margin:10px 0 18px}h2{font-size:clamp(26px,4vw,38px);margin-top:48px}h3{font-size:26px}figure{margin:35px auto;overflow-x:auto}svg{width:100%;display:block;height:auto;min-width:720px}iframe{border:1px solid #c8d8d3;width:100%;height:min(92vh,1250px);min-height:500px;border-radius:9px}table{border-collapse:collapse;font-size:15px}td,th{border-bottom:1px solid #cfdfde;padding:.45em .74em;text-align:left}tr:first-child th{background:#e4efeb}.scroll,pre,math[display=block]{display:block;max-width:100%;overflow:auto}math[display=inline]{display:inline-block;vertical-align:middle;max-width:100%;overflow-x:auto}pre{padding:16px;background:white}section{padding:20px 0}#test{background:#132e40;color:white;padding:clamp(16px,4vw,45px);border-radius:18px}#test h2{margin:0}button{font-size:18px;background:#e0f3ed;color:#11372d;border:0;padding:10px 18px;margin:0 5px 10px 0;border-radius:9px;cursor:pointer}#row{display:grid;grid-template-columns:repeat(3,1fr);gap:9px}#row div{border:1px solid #85a9ae;padding:.65em;border-radius:8px;line-height:1.5}#row b{color:#75e6c3;font-size:22px}.no{background:#762726}#status{padding-top:16px;font-weight:bold}.tag{color:#065b50;font-weight:700;font-size:13px;letter-spacing:.1em}small{display:block} @media(max-width:660px){body{font-size:16px}#row{grid-template-columns:1fr}#row div{display:flex;justify-content:space-between;align-items:center}article ul{padding-left:18px}} @media print{nav,iframe,#labs,#test{display:none}body{font-size:11pt}figure{break-inside:avoid}svg{min-width:unset}h1,h2,h3{break-after:avoid}}
#hero{background:#112c39;color:white;padding:clamp(18px,4vw,45px);border-radius:9px}#hero a{color:#85e3ce}#hero p{max-width:730px}.tag{color:#8be1cb}.ruler{display:flex;flex-wrap:wrap;gap:12px}.ruler div{border-top:1px solid #56817d;flex:1 1 150px;padding-top:10px}.ruler b{display:block;color:#8ae4cf;font-size:29px}.ruler small{font-size:14px} article+article{border-top:2px solid #94cabf;padding-top:44px}nav{line-height:1.25}iframe{min-height:820px}#studio iframe{min-height:760px;height:840px}code{font-size:90%}pre{white-space:pre-wrap;overflow-wrap:anywhere} #studio h2,#labs h2{margin-top:20px} @media(max-width:620px){#studio iframe{height:1130px}}@media print{#studio,#labs{display:none}#hero,#hero b,#hero a,#hero .tag{color:#12313f;background:white}}
</style><nav><b>OBELISK &nbsp; / &nbsp; 31</b><a href="#studio">Parity studio</a><a href="#report">Main proof</a><a href="#pin">Exact memory</a><a href="#labs">Tape explorer</a><a href="#pair">Counting boundary</a><a href="#replay">Replay</a></nav><main>
<section id=hero><div class=tag>DECEMBER 21 BLUEPRINT &nbsp; / &nbsp; CONDITIONED INTERVALS</div>
<h1>What fresh choices can compute</h1>
<p>Draw a prefix, change the line, forget the choice. Keep only the requirement that the intervening observations agree. At four sites per draw this can express any Boolean circuit. At two sites, exact counting can already be hard even when existence and oddness are easy.</p>
<div class=ruler><div><b>1,637</b><small>Reachable parity records on four sites</small></div><div><b>2,027 bits</b><small>Exact minimum for 64 sites</small></div><div><b>1 product</b><small>Issue all 1,080 stops of the AND example from two bits</small></div></div>
<p><a href="#pin">See the last-tap theorem</a> &nbsp; · &nbsp; <a href="#affine">See the compiler</a></p>
</section>"""
out=top+'<section id=studio><h2>Build a record</h2>'+lab('two/studio.html','Four-site studio')+'</section>'
def article(name,path):return '<article id="'+name+'">'+section(path)+'</article>'
out+=plate('two/memory.svg')+article('report','REPORT-31.md')+article('pin','two/PinTheorem.md')
out+='<section id=labs><h2>From individual draws to a gate</h2>'+lab('atlas/index.html','Pulse, grid and AND explorer')+'</section>'
out+=plate('atlas/addition.svg')+article('affine','compiler/README.md')+article('find','four/README.md')+article('compact','four/PITCH.md')
out+=plate('atlas/precision.svg')+article('support','two/README.md')+article('canonical','two/LowerParity.md')+article('pair','pairs/README.md')
out+=article('ledger','SOURCES.md')+article('replay','REPLAY.md')+'</main></html>\n'
assert out.count('<math ')>80
(s/'delivery/Report.html').write_text(out)
