"""Offline lab and scalable vector plate for the two-pass schedule."""
import json
from pathlib import Path
from temporal import prices
svg=['''<svg xmlns="http://www.w3.org/2000/svg" width="1100" height="570" viewBox="0 0 1100 570" role="img" aria-labelledby="title">
<title id="title">Two constructions for guaranteed dimension penalties. At 16 extra turns the older schedule uses 225 observations, and the new schedule uses 253. At 48 they use 1825 and 733.</title>
<style>text{font:16px Arial,sans-serif;fill:#152d42}.bold{font-size:19px;font-weight:bold}.mid{text-anchor:middle}.small{font-size:14px;fill:#405d6f}</style>
<rect width="1100" height="570" fill="#fbfaf5"/>
<text x="48" y="47" style="font-weight:bold;letter-spacing:2px;fill:#006959">OBELISK    /    TEMPORAL COMPRESSION</text>
<text x="48" y="97" style="font-size:38px;font-weight:bold">One return can force many repairs</text>
<text x="48" y="134">Both menus guarantee the requested increase. The comparison allows different ranks and widths.</text>
<path d="M48 158H1052 M625 183V510" stroke="#b9c9cc"/>
<text x="48" y="202" class="bold">A    Observations by guaranteed increase</text>
<text x="670" y="202" class="bold">B    A single 133-read schedule</text>
<text x="670" y="239">Rank 35   /   t = 8   /   134 edges including home</text>''']
for m in range(0,2001,500):
    y=465-m*.11
    svg.append(f'<path d="M100 {y}H580" stroke="#cad5d6"/><text class="small" x="88" y="{y+5}" text-anchor="end">{m:,}</text>')
for g in range(0,25,4):
    svg.append(f'<text x="{100+20*g}" y="490" class="mid">{2*g}</text>')
for mode,color in [('earlier','#995017'),('two-pass','#006959')]:
    points=[]
    for g in range(1,25):
        m=prices(2*g)['observations'] if mode=='two-pass' else g*(3*g+4)+1
        points.append(f'{100+20*g},{465-.11*m:.2f}')
    svg.append('<polyline points="'+' '.join(points)+f'" fill="none" stroke="{color}" stroke-width="3"/>')
    for xy in points:
        x,y=xy.split(',')
        svg.append(f'<circle cx="{x}" cy="{y}" r="3" fill="{color}"/>')
svg.append('''<text x="343" y="525" class="mid">Required additional turns</text>
<text x="365" y="276" style="fill:#995017;font-weight:bold">Earlier rounds</text>
<text x="446" y="426" style="fill:#006959;font-weight:bold">Two passes</text>''')
x=670
for i,(name,count,color) in enumerate(zip(['Load','Disclose','Challenge','Clear','Return'],[18,18,9,72,17],['#153b56','#26708a','#a44818','#006959','#615385'])):
    w=count*2.8
    y=353+(i%3)*35
    u=670+(i//3)*205
    svg.append(f'<rect x="{x:.1f}" y="268" width="{w-1:.1f}" height="40" fill="{color}"/><rect x="{u}" y="{y-13}" width="14" height="14" fill="{color}"/><text x="{u+24}" y="{y}">{name} · {count}</text>')
    x+=w
svg.append('''<path d="M670 447H1045" stroke="#b9c9cc"/>
<text x="670" y="481" class="bold">268 turns at width 35</text>
<text x="670" y="514" class="bold">At least 276 from width 52</text></svg>''')
Path('temporal.svg').write_text('\n'.join(svg)+'\n')
C=json.loads(Path('temporal-check.json').read_text())['controls']
html='''<!doctype html><html lang="en"><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title>Obelisk · The return cut</title>
<style>*{box-sizing:border-box}body{margin:auto;max-width:980px;padding:clamp(14px,4vw,50px);font:17px/1.55 system-ui;color:#152d42;background:#fbfaf5}h1{font: bold clamp(31px,6vw,57px)/1.1 Georgia;margin:.4em 0}small{color:#006959;font-weight:700;letter-spacing:.09em}section{border-top:1px solid #b7c6c7;margin-top:28px;padding-top:10px}.cards{display:grid;grid-template-columns:repeat(auto-fit,minmax(138px,1fr));gap:10px;margin:18px 0}.cards div{background:#e4eeea;padding:12px}strong{display:block;font-size:26px}input{width:min(68%,510px);vertical-align:middle;accent-color:#006959}button,select{font:inherit;color:inherit;background:white;border:1px solid #9caaaf;border-radius:4px;padding:6px 10px;margin:3px}button[aria-pressed=true]{background:#153b56;color:white}.bad{color:#963508}#tiles{display:grid;grid-template-columns:repeat(4,1fr);gap:5px;margin:16px 0}.tile{background:#e0e8eb;text-align:center;font-family:monospace;padding:8px 1px}.hit{background:#a44818;color:white}.zero{background:#153b56;color:white}output{font-weight:bold}code{font-size:15px;overflow-wrap:anywhere}</style>
<small>OBELISK   /   ARITHMETIC FIELD</small><h1>How one return forces repairs</h1>
<p>Hold the public schedule fixed across widths. Loading one block gives the small controller a way to keep every return order legal.</p>
<section><h2>01　Scale the schedule</h2>
<label>t <input id="t" type="range" min="2" max="128" value="8"> <output id="tv"></output></label><div class="cards" id="numbers" aria-live="polite"></div>
<p id="bounds"></p><p>The guarantee is a lower bound. Odd and even neighbors can have the same guarantee.</p></section>
<section><h2>02　Move the cut</h2>
<p>Four-bit algebra control. Both edge orders sum to 0001. The same projected operator A has rows 0010, 0100, 0000, 0000. This checks the projection step in isolation.</p>
<div id="orders"><button id="trap">Adversarial order</button><button id="safe">Safe order</button></div>
<p><label>Edges cleared <input id="cut" type="range" min="0" max="4" value="2"> <output id="cv"></output></label></p>
<code id="edges"></code><div id="tiles"></div><p aria-live="polite" id="explain"></p>
<p>The blue tile is zero. Rust tiles are additional solutions of v = PAv. P clears the selected coordinates in the return basis. Each doubling of the kernel size requires another rank of repair.</p></section>
<section><h2>03　Follow a six-prime word</h2><label>Native replay <select id="run"></select></label>
<p><label>Input <input id="s" type="range" min="0" max="63" value="37"> <output id="sv"></output></label></p>
<label>Edge <input id="step" type="range" min="0" max="27" value="9"> <output id="ev"></output></label>
<div class="cards" id="actor"></div><p id="state" aria-live="polite"></p>
<p>The two orders share their first 25 edges. This smaller controller example has a spare public row. It does not assert a six-axis price gap.</p></section>
<script>
const C=CONTROL, runs=PLANS, $=id=>document.getElementById(id), bits=(x,k=4)=>x.toString(2).padStart(k,'0');
function cards(id,obj){$(id).innerHTML=Object.entries(obj).map(([a,b])=>'<div>'+a+'<strong>'+b+'</strong></div>').join('')}
function scale(){let t=+$('t').value,m=15*t+13,k=2*t+1,r=2*k+1,g=2*Math.floor(t/2);$('tv').value=t;
cards('numbers',{'Rank':r,'Observations':m,'Narrow turns':2*m+2,'Extra turns ≥':g});
$('bounds').textContent='At width '+r+' the optimum is '+(2*m+2)+'. From width '+(3*k+1)+' the optimum lies between '+(2*m+2+g)+' and '+(2*m+2+2*k)+' turns.'}
let order='trap';
function dot(a,b){return (a&b).toString(2).split('1').length%2^1}
function act(M,x){return M.reduce((a,d,i)=>a|(dot(d,x)<<i),0)}
function draw(){const c=+$('cut').value,R=C[order]; $('cv').value=c;
for(let id of ['safe','trap'])$(id).setAttribute('aria-pressed',order===id);
$('edges').textContent=R.slice(0,c).map(x=>bits(x)).join(' ')+' | '+R.slice(c).map(x=>bits(x)).join(' ');
let n=0;$('tiles').replaceChildren();
for(let x=0;x<16;x++){let ok=act(R,x)===((act(R,act(C.A,x))>>c)<<c);let div=document.createElement('div');div.className='tile '+(!x?'zero':ok?'hit':'');div.textContent=bits(x)+(ok?' ✓':'');$('tiles').append(div);if(ok)n++}
$('explain').className=n>1?'bad':'';$('explain').textContent=n+' solution'+(n===1?' · invertible':'s · singular')+' · required rank ≥ '+Math.log2(n)}
for(let id of ['safe','trap'])$(id).onclick=()=>{order=id;draw()};
for(let key of Object.keys(runs))$('run').add(new Option(key,key));
function replay(){let p=runs[$('run').value],s=+$('s').value,e=+$('step').value,x=0,y=s;
for(let block of p.blocks.slice(0,e))for(let [u,v] of block)for(let w of [0,v])if(dot(u,y)^dot(w,x)){x^=u;y^=w}
$('sv').value=s;$('ev').value=e;let d=[3,5,11,13,19,29].reduce((a,q,i)=>y>>i&1?a*q:a,1);
cards('actor',{'Prepared':bits(y,6),'Mask':bits(p.masks[e],6),'Sensor':dot(p.sensor,y),'Target':dot(p.masks[e],s)});
$('state').textContent=(e===27?'Home':e===0?'Initial':'Read '+e)+' · dual '+bits(x,6)+' · D = '+d+' · '+(2*e)+' turns'}
$('t').oninput=scale;$('cut').oninput=draw;for(let id of ['s','step','run'])$(id).oninput=replay;scale();draw();replay();
</script></html>'''
from bridge import P
html=html.replace('[3,5,11,13,19,29]',json.dumps(P))
Path('temporal.html').write_text(html.replace('CONTROL',json.dumps(C)).replace('PLANS',json.dumps(json.loads(Path('temporal.json').read_text()))))
