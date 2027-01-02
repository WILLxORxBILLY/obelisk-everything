"""Vector plate and a self-contained browser experiment using the native actor lists."""
from pathlib import Path
import json
from penalty import price

svg=['''<svg xmlns="http://www.w3.org/2000/svg" width="1100" height="560" viewBox="0 0 1100 560" role="img" aria-labelledby="title">
<title id="title">Accumulated penalty is linear in rank. Eight rounds at rank seventeen force sixteen extra turns.</title>
<style>text{font:16px Arial,sans-serif;fill:#142d40}.hd{font-weight:bold;font-size:20px}.num{text-anchor:middle}.muted{fill:#486372;font-size:14px}</style>
<rect width="1100" height="560" fill="#fcfaf4"/>
<text x="46" y="49" style="font-weight:bold;letter-spacing:2px;fill:#006e60">OBELISK    /    EXACT DIMENSION COST</text>
<text x="46" y="102" style="font-size:38px;font-weight:bold">A repair can survive every later round</text>
<text x="46" y="140" style="font-size:18px">Same disclosure menu at each width. Every extra pair of turns accounts for one independent error at closure.</text>
<path d="M46 168H1054 M593 195V479" stroke="#c0c9c9"/>
<text class="hd" x="46" y="211">A    Eight rounds, rank 17</text>
<text class="muted" x="46" y="243">Extra F18 turns above 452</text>
<text class="hd" x="626" y="211">B    What remains at the end</text>
<text class="muted" x="626" y="243">Each filled square represents one independent witness.</text>''']
for j in range(0,17,4):
    y=433-10*j
    svg.append(f'<path d="M94 {y}H551" stroke="#d4d9d7"/><text x="69" y="{y+5}" class="num">{j}</text>')
points=[]
for j in range(12):
    n=17+j
    extra=price(8,8,n)-price(8,8,17)
    x=100+40*j
    y=433-10*extra
    points.append(f'{x},{y}')
    svg.append(f'<text x="{x}" y="457" class="num">{n}</text>')
svg.append('<polyline points="'+' '.join(points)+'" stroke="#006e60" stroke-width="3" fill="none"/>')
for j,point in enumerate(points):
    x,y=point.split(',')
    svg.append(f'<circle cx="{x}" cy="{y}" r="5" fill="{"#ad431e" if j==8 else "#006e60"}"/>')
for i in range(5):
    n=17+2*i
    y=267+i*39
    svg.append(f'<text x="626" y="{y+16}">n = {n}</text>')
    for j in range(8):
        svg.append(f'<rect x="{701+31*j}" y="{y}" width="25" height="21" rx="3" fill="{"#006e60" if j<2*i else "#e2e7e5"}"/>')
    svg.append(f'<text x="963" y="{y+16}">{price(8,8,n)} turns</text>')
svg.append('''<text x="315" y="489" class="num">Prepared axes n</text>
<path d="M46 508H1054" stroke="#c0c9c9"/>
<text x="46" y="536">225 scheduled reads   /   Worst case over independent placements and late choices   /   Exact restoration on every input</text></svg>''')
Path('penalty.svg').write_text('\n'.join(svg)+'\n')
html='''<!doctype html><html lang="en"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Accumulated dimension cost · Obelisk</title>
<style>
*{box-sizing:border-box}body{max-width:1030px;margin:auto;background:#fcfaf4;color:#142d40;font:17px/1.5 system-ui;padding:clamp(14px,4vw,46px)}
h1,h2{font:700 clamp(34px,5vw,60px)/1.08 Georgia;letter-spacing:-.02em;margin:18px 0}h2{font-size:32px}
header,footer{font:bold 14px system-ui;letter-spacing:1px;color:#006e60}section{border-top:1px solid #bdc6ca;margin:30px 0;padding:8px 0}
.row{display:grid;gap:14px;grid-template-columns:repeat(auto-fit,minmax(min(178px,100%),1fr));margin:16px 0}
input,select,button{font:inherit;accent-color:#006e60;cursor:pointer}select,input[type=range]{width:100%;padding:6px}label,small{font-size:15px}article{background:#142d40;color:white;border-radius:10px;padding:16px}article:first-child{background:#006e60}
b{display:block;font-size:28px}#walk{display:flex;gap:6px;flex-wrap:wrap;padding:5px}
button{border:1px solid #839297;border-radius:6px;background:white;color:#142d40;padding:7px 10px}button.active{outline:3px solid #14283e;outline-offset:1px}
.note{padding:15px;background:white;border-left:4px solid #006e60;margin:16px 0;overflow-wrap:anywhere}a{color:inherit}#walk .repair{border:2px dashed #ae431f}button:focus-visible{outline:3px solid #b68900}
#bars{display:flex;align-items:end;gap:3px;height:155px;margin-top:10px}#bars button{flex:1;min-width:0;padding:0;border:0;border-radius:3px 3px 0 0;background:#006e60}#bars .active{background:#b04820;outline:0}
#axis{display:flex;justify-content:space-between;font-size:14px;margin:6px 0 12px}output{font-weight:700}
</style><header>ARITHMETIC FIELD &nbsp; / &nbsp; DIMENSION COST</header><h1>How many repairs survive?</h1>
<p>The controller must answer each question on one fixed sensor and restore every input. Later questions can preserve earlier mistakes. Vary the number of rounds and see when the cost of those mistakes stops rising.</p>
<div class="row"><label>Storage columns k · <output id="kv"></output><input id="k" type="range" min="1" max="32" value="8"></label>
<label>Rounds t · <output id="tv"></output><input id="t" type="range" min="1" max="8" value="8"></label>
<label>Prepared axes n · <output id="nv"></output><input id="n" type="range" min="17" max="28" value="25"></label></div>
<div class="row"><article>Worst-case turns<b id="cost"></b></article><article>Extra turns<b id="gain"></b></article><article>Observations<b id="reads"></b></article></div>
<small>Select a bar to inspect a width. Height shows the extra turns above the compulsory price. The orange bar marks the current width.</small>
<div id="bars"></div><div id="axis"><span id="left"></span><span>Prepared axes</span><span id="right"></span></div>
<div class="note" id="why" aria-live="polite"></div>
<section><h2>Replay a two-round word</h2>
<p>Each numbered button runs through one more scheduled read. A dashed button marks a two-turn correction without a read. Try skipping the first correction on the seven-axis carrier.</p>
<div class="row"><label>Placement<select id="which"></select></label><label>Input · <output id="sv"></output><input type="range" id="s" min="0" max="127" value="2"></label></div>
<label><input type="checkbox" id="omit"> Omit first correction</label>
<div class="row"><article>Executed turns<b id="turns"></b></article><article>Restored inputs<b id="restored"></b></article></div>
<div id="walk"></div><div class="note" id="read" aria-live="polite"></div>
<small>The two six-axis sensors use the original prime bank. The five- and seven-axis cases are binary placements. The arithmetic check reads nonsquares modulo 313 or residues 3 and 5 modulo 8.</small>
</section><footer><a href="PENALTY.md">PROOF</a> &nbsp; / &nbsp; <a href="penalty.svg">PLATE</a> &nbsp; / &nbsp; <a href="penalty.json">ACTORS</a></footer>
<script>
const plans=DATA,el=x=>document.getElementById(x),num=x=>+el(x).value,put=(x,t)=>el(x).textContent=t;
function chart(){
 let k=num('k');el('t').max=k;let t=num('t'),r=k+t+1,end=2*k+1+t;
 el('n').max=end+3;el('n').min=r;let n=num('n'),m=t*(3*k+4)+1;
 let extra=x=>Math.min(t,Math.max(0,x-2*k-1));
 for(let id of ['k','t','n'])put(id+'v',num(id));
 put('cost',2*(m+1+extra(n)));put('gain',2*extra(n));put('reads',m);put('left',r);put('right',end+3);
 el('bars').replaceChildren();
 for(let x=r;x<=end+3;x++){
    let b=document.createElement('button');b.style.height=8+140*extra(x)/t+'px';
    b.title=x+' axes, '+2*extra(x)+' extra turns';b.setAttribute('aria-label',b.title);
    b.className=x==n?'active':'';b.onclick=()=>{el('n').value=x;chart();el('bars').children[x-r].focus()};el('bars').append(b);
 }
 put('why','Rank '+r+'. At this width the adversary can preserve '+extra(n)+' independent errors. The first increase occurs at '+(2*k+2)+' axes. The last occurs at '+end+'.');
}
function dot(x,y){let z=x&y,r=0;while(z){r^=1;z&=z-1}return r}
const sq=new Set(Array.from({length:313},(_,i)=>i*i%313));
function run(p,s,omit){
 let x=0,y=s,trace=[],skip=p.masks.findIndex((a,i)=>i&&a==p.masks[i-1]);
 for(let i=0;i<p.masks.length;i++){
  if(omit&&i==skip)continue;
  if(i)for(let [u,v] of p.blocks[i-1])for(let z of [0,v])if(dot(u,y)^dot(z,x)){x^=u;y^=z}
  const D=p.n==6?[3,5,11,13,19,29].reduce((q,f,j)=>q*((y>>j)&1?f:1),1):null;
  let bit=dot(p.sensor,y),want=dot(s,p.masks[i]);
  if(x||(!omit&&bit!=want)||(D&&bit!=(p.sensor==2?+!sq.has(D%313):+[3,5].includes(D%8))))throw Error('actor mismatch');
  let j=p.reads.indexOf(i);
  trace.push({i,y,D,bit,want,name:!i?'Start':i==p.masks.length-1?'End':j<0?'Repair':String(j+1)})
 }
 return trace
}
let selected=100;
function display(){
 let p=plans[el('which').value];el('s').max=(1<<p.n)-1;let s=num('s');put('sv',s);
 el('omit').disabled=!p.rounds.some(r=>r.repair);if(el('omit').disabled)el('omit').checked=false;
 let omit=el('omit').checked,trace=run(p,s,omit);selected=Math.min(selected,trace.length-1);
 put('turns',2*(trace.length-1));put('restored',Array.from({length:1<<p.n},(_,i)=>+(run(p,i,omit).at(-1).y==i)).reduce((a,b)=>a+b)+' / '+(1<<p.n));
 el('walk').replaceChildren();
 trace.forEach((t,i)=>{let b=document.createElement('button');b.textContent=t.name;b.className=(i==selected?'active ':'')+(t.name=='Repair'?'repair':'');b.onclick=()=>{selected=i;display()};el('walk').append(b)});
 let z=trace[selected];put('read','Turn '+2*selected+' · prepared '+z.y+(z.D?' · D = '+z.D:'')+' · '+(z.name=='End'?(z.y==s?'restored':'restoration failed'):z.name=='Start'||z.name=='Repair'?'no read':'read '+z.bit+' · expected '+z.want))
}
for(let k of ['k','t','n'])el(k).oninput=chart;
for(let name of Object.keys(plans).reverse())el('which').add(new Option(name,name));
el('s').oninput=display;for(let id of ['which','omit'])el(id).oninput=()=>{selected=100;display()};
chart();display();
</script></html>'''
Path('penalty.html').write_text(html.replace('DATA',json.dumps(json.loads(Path('penalty.json').read_text()),separators=(',',':')))+'\n')
