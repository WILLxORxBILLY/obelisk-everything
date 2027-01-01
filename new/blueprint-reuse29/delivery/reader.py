"""Offline technical reader, proof plates, both interactive labs, and exhaustive stop inspector."""
from pathlib import Path
import re,html,subprocess as sp
from urllib.parse import urljoin
s=Path(__file__).resolve().parents[1]
base='https://github.com/WILLxORxBILLY/obelisk-everything/blob/26889af6c7dc89ab576618b7d735edaff89570db/new/blueprint-reuse29/'
def section(f):
    data=(s/f).read_text().replace(r'{\rm comp}',r'{\mathrm{comp}}').replace(r'{\rm slots}',r'{\mathrm{slots}}')
    data=re.sub(r'\]\(([^ )]+)\)',lambda m:']('+urljoin(urljoin(base,f),m[1])+')',data)
    txt=sp.check_output(['pandoc','-f','markdown+tex_math_dollars','-t','html5','--mathml','--wrap=none'],input=data.encode()).decode()
    return re.sub('<table[^>]*>','<div class="scroll"><table>',txt).replace('</table>','</table></div>')
def lab(f,label):
    return '<iframe title="'+label+'" srcdoc="'+html.escape((s/f).read_text(),quote=True)+'"></iframe>'
def plate(f):
    return '<figure>'+(s/f).read_text()+'</figure>'
top="""<!doctype html><html lang=en><meta charset=utf-8><meta name=viewport content="width=device-width,initial-scale=1"><title>The price of reuse | Obelisk 29–30</title>
<style>
*{box-sizing:border-box}body{margin:0;color:#122f43;background:#f9faf7;font:18px/1.62 system-ui,sans-serif}nav{display:flex;gap:1.1em;flex-wrap:wrap;background:#112c39;color:#a1decd;align-items:center;padding:16px 5vw;font-size:15px}a{color:#006455;text-underline-offset:3px}nav a{color:white}
main{margin:auto;max-width:1140px;padding:30px clamp(12px,4vw,55px) 90px}article{max-width:900px;margin:50px auto;overflow-wrap:anywhere}h1,h2,h3{font-family:Georgia,serif;font-weight:500;line-height:1.12;text-wrap:balance}h1{font-size:clamp(34px,6vw,59px);margin:10px 0 18px}h2{font-size:clamp(26px,4vw,38px);margin-top:48px}h3{font-size:26px}figure{margin:35px auto;overflow-x:auto}svg{width:100%;display:block;height:auto;min-width:720px}iframe{border:1px solid #c8d8d3;width:100%;height:min(92vh,1250px);min-height:500px;border-radius:9px}table{border-collapse:collapse;font-size:15px}td,th{border-bottom:1px solid #cfdfde;padding:.45em .74em;text-align:left}tr:first-child th{background:#e4efeb}.scroll,pre,math[display=block]{display:block;max-width:100%;overflow:auto}math[display=inline]{display:inline-block;vertical-align:middle;max-width:100%;overflow-x:auto}pre{padding:16px;background:white}section{padding:20px 0}#test{background:#132e40;color:white;padding:clamp(16px,4vw,45px);border-radius:18px}#test h2{margin:0}button{font-size:18px;background:#e0f3ed;color:#11372d;border:0;padding:10px 18px;margin:0 5px 10px 0;border-radius:9px;cursor:pointer}#row{display:grid;grid-template-columns:repeat(3,1fr);gap:9px}#row div{border:1px solid #85a9ae;padding:.65em;border-radius:8px;line-height:1.5}#row b{color:#75e6c3;font-size:22px}.no{background:#762726}#status{padding-top:16px;font-weight:bold}.tag{color:#065b50;font-weight:700;font-size:13px;letter-spacing:.1em}small{display:block} @media(max-width:660px){body{font-size:16px}#row{grid-template-columns:1fr}#row div{display:flex;justify-content:space-between;align-items:center}article ul{padding-left:18px}} @media print{nav,iframe,#labs,#test{display:none}body{font-size:11pt}figure{break-inside:avoid}svg{min-width:unset}h1,h2,h3{break-after:avoid}}
</style><nav><b>OBELISK • 29 / 30</b><a href="#test">Try the gate</a><a href="#report">Compiler proof</a><a href="#alpha">Quota proof</a><a href="#labs">Both atlases</a><a href="#replay">Replay</a></nav><main>
<span class=tag>FINITE EXECUTION / DECEMBER 21 RECONSTRUCTION</span><h1>The price of reuse</h1><p>Two possible stops leave a linear system. A third allows a nonlinear constraint when a saved choice can be used again. In a separate counting problem, a coefficient of 3/4 isolates precisely the valid triples.</p>
<section id=test><h2>Try to force the wrong output</h2><p>One stop selects 00, 10 or 11. A requested 01 would demand the second site without the first. Change any input or the proposed output to find the forbidden stop.</p>
<button>A</button><button>B</button><button>C</button><div id=row></div><div aria-live=polite id=status></div><small>Each wire uses two complementary stops. The final three shown here enforce the gate. Every entry is recomputed locally.</small></section>
<script>
const state=[1,1,0],buttons=[...document.querySelectorAll("button")];
function show(){
let [a,b,c]=state;
buttons.forEach((el,i)=>el.textContent=["Input A","Input B","Propose C"][i]+" = "+state[i]);
let data=[[a,c],[b,c],[1^a^c,b^c]],ok=true;
document.querySelector("#row").innerHTML=data.map(([x,y],i)=>{
let no=y>x;ok=ok&&!no;
return '<div class="'+(no?'no':'')+'"><span>'+['p · A, C','q · B, C','r · 1 ⊕ A ⊕ C, B ⊕ C'][i]+'</span><br><b>'+x+y+'</b><br><span>'+(no?'Impossible':'Length '+(x+y))+'</span></div>'}).join("");
if(ok!==(c===a*b))throw Error("gate");
document.getElementById('status').textContent=ok?"One legal completion":"No legal completion";
}
buttons.forEach((el,i)=>el.onclick=()=>{state[i]^=1;show()});show()
</script>"""
out=top+plate('visual/compiler.svg')+'<article id=report>'+section('REPORT-30.md')+'</article>'+plate('visual/wiring.svg')+'<article id=alpha>'+section('../blueprint-unary/proof/Reduction.md')+'</article>'+plate('../blueprint-unary/visual/collision.svg')+plate('../blueprint-unary/visual/difference.svg')
out+='<section id=labs><h2>Transport, bind and undo</h2>'+lab('visual/index.html','Wiring atlas')+'<h2>Isolate the coefficient</h2>'+lab('../blueprint-unary/visual/index.html','Quota lab')+'</section>'
out+='<article id=replay>'+section('REPLAY.md')+'</article></main></html>\n'
assert out.count('<math ')>50
(s/'delivery/Alpha.html').write_text(out)
