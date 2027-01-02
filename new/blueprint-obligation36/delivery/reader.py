"""Self-contained technical reader. Regenerate with Pandoc."""
from pathlib import Path
import re,html,subprocess as sp
from urllib.parse import urljoin
s=Path(__file__).resolve().parents[1]
base='https://github.com/WILLxORxBILLY/obelisk-everything/blob/bf5ba1684f127813b0ef8b4fa43b4556164be4c0/new/blueprint-obligation36/'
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
top="""<!doctype html><html lang=en><meta charset=utf-8><meta name=viewport content="width=device-width,initial-scale=1"><title>Obelisk 36 · The missed encounter</title>
<style>
*{box-sizing:border-box}body{margin:0;color:#122f43;background:#f9faf7;font:18px/1.62 system-ui,sans-serif}nav{display:flex;gap:1.1em;flex-wrap:wrap;background:#112c39;color:#a1decd;align-items:center;padding:16px 5vw;font-size:15px}a{color:#006455;text-underline-offset:3px}nav a{color:white}
main{margin:auto;max-width:1140px;padding:30px clamp(12px,4vw,55px) 90px}article{max-width:900px;margin:50px auto;overflow-wrap:anywhere}h1,h2,h3{font-family:Georgia,serif;font-weight:500;line-height:1.12;text-wrap:balance}h1{font-size:clamp(34px,6vw,59px);margin:10px 0 18px}h2{font-size:clamp(26px,4vw,38px);margin-top:48px}h3{font-size:26px}figure{margin:35px auto;overflow-x:auto}svg{width:100%;display:block;height:auto;min-width:720px}iframe{border:1px solid #c8d8d3;width:100%;height:min(92vh,1250px);min-height:500px;border-radius:9px}table{border-collapse:collapse;font-size:15px}td,th{border-bottom:1px solid #cfdfde;padding:.45em .74em;text-align:left}tr:first-child th{background:#e4efeb}.scroll,pre,math[display=block]{display:block;max-width:100%;overflow:auto}math[display=inline]{display:inline-block;vertical-align:middle;max-width:100%;overflow-x:auto}pre{padding:16px;background:white}section{padding:20px 0}#test{background:#132e40;color:white;padding:clamp(16px,4vw,45px);border-radius:18px}#test h2{margin:0}button{font-size:18px;background:#e0f3ed;color:#11372d;border:0;padding:10px 18px;margin:0 5px 10px 0;border-radius:9px;cursor:pointer}#row{display:grid;grid-template-columns:repeat(3,1fr);gap:9px}#row div{border:1px solid #85a9ae;padding:.65em;border-radius:8px;line-height:1.5}#row b{color:#75e6c3;font-size:22px}.no{background:#762726}#status{padding-top:16px;font-weight:bold}.tag{color:#065b50;font-weight:700;font-size:13px;letter-spacing:.1em}small{display:block} @media(max-width:660px){body{font-size:16px}#row{grid-template-columns:1fr}#row div{display:flex;justify-content:space-between;align-items:center}article ul{padding-left:18px}} @media print{nav,iframe,#labs,#test{display:none}body{font-size:11pt}figure{break-inside:avoid}svg{min-width:unset}h1,h2,h3{break-after:avoid}}
#hero{background:#112c39;color:white;padding:clamp(18px,4vw,45px);border-radius:9px}#hero a{color:#85e3ce}#hero p{max-width:730px}.tag{color:#8be1cb}.ruler{display:flex;flex-wrap:wrap;gap:12px}.ruler div{border-top:1px solid #56817d;flex:1 1 150px;padding-top:10px}.ruler b{display:block;color:#8ae4cf;font-size:29px}.ruler small{font-size:14px} article+article{border-top:2px solid #94cabf;padding-top:44px}nav{line-height:1.25}iframe{min-height:820px}#studio iframe{min-height:760px;height:840px}code{font-size:90%}pre{white-space:pre-wrap;overflow-wrap:anywhere} #studio h2,#labs h2{margin-top:20px} @media(max-width:620px){#studio iframe{height:1130px}}@media print{#studio,#labs{display:none}#hero,#hero b,#hero a,#hero .tag{color:#12313f;background:white}}
#studio iframe{height:1020px}#labs iframe{height:1100px}main,article{min-width:0} #hero h1{max-width:20ch}.menu{display:flex;flex-wrap:wrap;gap:14px;margin:24px auto 0}.menu a{padding:6px 12px;background:#e2efea;border-radius:8px;font-weight:600;font-size:15px}#hero .tag{color:#9fe9cf}#hero p{max-width:66ch}blockquote{border-left:4px solid #667;margin-left:0;padding-left:1em}
@media(max-width:620px){#studio iframe{height:1250px}#labs iframe{height:1340px}article ol{padding-left:22px}nav{gap:12px}#hero h1{font-size:34px}}@media print{.menu{display:none}}
#hero h1{max-width:24ch} figure{margin:25px auto}article{color:#102e39}#studio iframe{height:1090px;box-shadow:0 5px 25px #0c2f3f22;border:1px solid #b5c8c7}
.zoom{display:none}@media(max-width:800px){figure svg{min-width:0}figure.wide svg{min-width:900px}.zoom{display:block;position:sticky;left:0;font-size:15px}}@media print{.zoom{display:none}}
@media(max-width:620px){figure{overflow-x:auto}#studio iframe{height:1060px}}@media print{figure svg{min-width:0}#studio{display:none}}
figure svg{min-width:0} figure.wide svg{min-width:920px} #hero h1{max-width:21ch}#clock{padding:clamp(12px,3vw,34px);background:#fff;border:1px solid #c6dacf;border-radius:12px}#clock h2{margin:5px 0}#stepper{display:grid;grid-template-columns:repeat(9,1fr);gap:6px;margin:18px 0}#clock button{margin:0;padding:8px 4px;font-weight:600;line-height:1.2}#clock small{font-size:12px;font-weight:400}#clock button[aria-pressed=true]{background:#103441;color:#fff}#clock select{font:inherit;border:1px solid #bfd9d4;padding:5px;color:#183b43;background:#f6faf8;border-radius:5px}#clock label{display:inline-block;margin-right:15px}#clock tr:last-child{background:#ffebd8}#clock th{white-space:nowrap}#clock table{width:100%;font-variant-numeric:tabular-nums}#verdict{font-weight:bold;color:#8d3700;margin:12px 0}#clock h3{font-size:20px;margin:8px 0}
@media(max-width:700px){#stepper{grid-template-columns:repeat(6,1fr)}#studio iframe,#labs iframe{height:1530px}#hero h1{font-size:34px}nav{gap:10px}#clock select{font-size:15px}}@media(max-width:480px){#clock button{font-size:15px}#stepper{gap:3px}}
</style><nav><b>OBELISK &nbsp; / &nbsp; 36</b><a href="#studio">Signed turns</a><a href="#report">Proof</a><a href="#clock">Controller</a><a href="#wireproof">Placement</a><a href="#cost">Costs</a><a href="#replay">Replay</a></nav><main>
<section id=hero><div class=tag>BLUEPRINT 36 &nbsp; / &nbsp; THE MISSED ENCOUNTER</div>
<h1>Must the revealing interaction happen?</h1>
<p>Two requests can expose a split. A different order can repeat forever, touch every pair and restore every sign without revealing it. The difference is which resident gets read while the change is still there.</p>
<div class=ruler><div><b>14 turns</b><small>Shortest full signed evasion under the repeat ban</small></div><div><b>3 states</b><small>Minimum control for grade-dependent service</small></div><div><b>4 calls</b><small>Optimal worst delay with that controller and actual delivery</small></div></div></section>
<div class=menu><a href="#studio">Interrupt the cycle</a><a href="#clock">Rotate the start</a><a href="#labs">Recover a wiring</a><a href="#formation">Trace a producer</a></div>
"""
def article(anchor,file):
    return '<article id="'+anchor+'">'+section(file)+'</article>'
def panel(anchor,file,name):
    return '<section id="'+anchor+'"><h2>'+name+'</h2>'+lab(file+'/index.html',name)+'</section>'
def clock():
    import json
    d=json.loads((s/'generated/service.json').read_text())
    return """<section id=clock><h2>Start the controller anywhere</h2>
<p>Choose a cut. Launch a fresh split there with both copies equal to the shared mobile grade. Each tile shows the command and the calls to first exposure. The table follows actual addressed operands up to that difference.</p>
<label>Service <select id=design><option value=rows>Balanced · worst 4</option><option value=baseline>Euler · worst 5</option></select></label>
<label>Bank <select id=source><option>E</option><option>U</option></select></label>
<div id=stepper></div><h3 id=frame></h3>
<div class=scroll><table><thead><tr><th>Call</th><th>Request</th><th>Shared pair</th><th>Split pair</th><th>Hits</th></tr></thead><tbody id=traces></tbody></table></div><div id=verdict aria-live=polite></div>
<small>Numbers are grades. Each pair lists actor and old target. The two hit bits are shared then split. An old value may already expose a difference while both hit bits agree. The program here displays the prescribed real-time order. Issuance and routing remain premises.</small></section>
<script>
(()=>{
const data=SERVICE_DATA, $=id=>document.getElementById(id); let k=1
function simulate(t,n) {
 const g=$('source').value=='E'?[3,1,2]:[3,14,13], [i,j]=t[n][0], common={A:g[i],S:g[j]}, split={A:g[i],L:g[j],R:g[j]}, map=x=>x=='A'?x:'S', logs=[]
 for(let z=0;z<18;z++){
 const c=t[(n+z)%18][2],[l,r]=c,a=common[map(l)],b=common[map(r)],u=split[l],v=split[r]
 logs.push([z+1,c,a+' → '+b,u+' → '+v,Number(a!==b)+' / '+Number(u!==v)])
 if(a!==u||b!==v)return logs
 if(a!==b)common[map(r)]=a^b
 if(u!==v)split[r]=u^v
 }
 throw Error('Missing exposure')
}
function draw(){
 const t=data[$('design').value], log=simulate(t,k), box=$('stepper')
 if(!box.children.length)for(let i=0;i<18;i++){
 let el=document.createElement('button');el.onclick=()=>{k=i;draw()};box.appendChild(el)
 }
 for(let i=0;i<18;i++){let el=box.children[i],d=simulate(t,i).length
 el.innerHTML='<small>'+(i+1)+'</small>'+t[i][2]+'<small>'+d+' calls</small>'
 el.setAttribute('aria-pressed',i===k)}
 $('traces').innerHTML=log.map(row=>'<tr>'+row.map(x=>'<td>'+x+'</td>').join('')+'</tr>').join('')
 $('frame').textContent='Cut '+(k+1)+' of 18  ·  Local control '+t[k][1]
 $('verdict').textContent='First differing reply on call '+log.length+'.'
}
$('source').onchange=$('design').onchange=draw;draw()})()
</script>""".replace('SERVICE_DATA',json.dumps({k:d[k] for k in ['rows','baseline']}))
def assemble():
    body=top+panel('studio','atlas','Watch the untouched copy and undo the turns')
    body+=article('report','REPORT-36.md')+plate('atlas/return.svg')
    body+=clock()+article('time','CONTEXT.md')+plate('lab/context.svg')
    body+=panel('labs','lab','Test a service law or reconstruct an installation')
    body+=article('wireproof','WIRING.md')+plate('lab/wiring.svg')
    for anchor,file in [('formation','FORMATION.md'),('trigger','cover/COVER.md'),('cost','HANDOFF.md'),('replay','REPLAY.md')]:
        body+=article(anchor,file)
    return body+'</main></html>\n'
if __name__=='__main__':(s/'delivery/Report.html').write_text(assemble())
