"""Self-contained width bounds, arbitrary permutation lab and replay comparison."""
from pathlib import Path
import json
p=json.loads(Path('flags.json').read_text())
plate=['''<svg xmlns="http://www.w3.org/2000/svg" width="1060" height="498" viewBox="0 0 1060 498" role="img" aria-labelledby="title">
<title id="title">Two swaps need one repair direction when separated and two when overlapping</title>
<rect width="1060" height="498" fill="#faf9f5"/>
<style>text{font:16px Arial,sans-serif;fill:#142e41}.big{font-size:35px;font-weight:bold}.bold{font-size:20px;font-weight:bold}.num{text-anchor:middle}.note{font-size:15px;fill:#476373}</style>
<text x="46" y="46" style="fill:#086654;font-weight:bold;letter-spacing:2px">OBELISK  /  BASIS RETURNS</text>
<text x="46" y="95" class="big">The peak determines the repair cost</text>
<text x="46" y="130">Same starting frame and five return edges. Each colored bar marks the cuts missing one independent column.</text>
<path d="M46 155H1014 M530 175V435" stroke="#becbcc"/>''']
for tag,x,order in [('Apart',48,'1  2  3  4  5'),('Together',562,'1  3  2  4  5')]:
    data=p['Prime'+tag]
    plate.append(f'<text class="bold" x="{x}" y="199">{tag}   ·   {data["return_turns"]} return turns</text><text x="{x}" y="232">Edge order   {order}</text>')
    for i,h in enumerate(data['defects']):
        u=x+35+i*73
        plate.append(f'<path d="M{u} 253v94" stroke="#cdd8dd"/><text class="num" x="{u}" y="373">{i}</text><text class="num" x="{u}" y="323" style="font-weight:bold">{h}</text>')
    for j,(a,b,v) in enumerate(data['intervals']):
        color=['#00715d','#a64815'][j]
        plate.append(f'<rect rx="5" x="{x+9+73*a}" y="{253+24*j}" width="{52+73*(b-a)}" height="18" fill="{color}"/>')
    plate.append(f'<text x="{x}" y="414" class="note">Cut index below, missing dimensions above</text>')
plate.append('''<text x="47" y="469">The common six-turn setup gives 18 and 20 turns in total. Both orders restore all 64 input states.</text></svg>''')
Path('flags.svg').write_text('\n'.join(plate)+'\n')
html='''<!doctype html><html lang="en"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Obelisk | Return price</title>
<style>*{box-sizing:border-box}body{font:17px/1.55 system-ui;color:#142e41;background:#faf9f5;max-width:930px;margin:auto;padding:clamp(16px,4vw,52px)}h1{font: bold clamp(31px,6vw,54px)/1.1 Georgia}h2{font-size:23px;border-top:1px solid #becbcc;padding-top:24px;margin-top:34px}small{font-weight:700;letter-spacing:2px;color:#086654}button,select{font:inherit;color:inherit;background:white;border:1px solid #b2c2c9;border-radius:4px;padding:6px 12px;margin:3px}button:hover{background:#def0ea}button:disabled{opacity:.45}input{width:min(63%,440px);accent-color:#00715d}output{font-weight:bold}#bars{display:flex;gap:4px;align-items:end;height:110px;margin:24px 0}#bars div{flex:1;display:grid;place-items:center;font-weight:bold;color:white;background:#086654}#bars .nothing{background:#dae4e7;color:#142e41}#bars .peak{background:#a64815}.box{padding:14px 18px;margin-top:14px;background:#e1edea;font-weight:bold}code{white-space:normal;overflow-wrap:anywhere}</style>
<small>OBELISK　/　RETURN PRICE</small>
<h1>When can a repair be reused?</h1>
<p>Two coordinate pairs start swapped. The controller can reuse a direction as soon as the earlier missing column is available again.</p>
<h2>01　Reorder the five return edges</h2>
<p>Choose a preset or select two numbers to swap their positions. The missing columns are counted at each cut from 0 through 5.</p>
<button id="apart">Separate swaps</button><button id="together">Overlap swaps</button>
<p id="order"></p><div id="bars"></div><div id="bill" class="box" role="status"></div>
<p>The frame and setup are fixed. A return takes ten compulsory turns and twice the peak number of missing columns.</p>
<h2>02　Check a six-axis replay</h2>
<label>Word <select id="word"></select></label><p><label>Input <input id="input" type="range" min="0" max="63" value="39"> <output id="iv"></output></label></p>
<label>Frame <input id="frame" type="range" min="0" max="7" value="3"> <output id="fv"></output></label>
<p id="trace" role="status" class="box"></p><p>Frame 1 follows the six-turn setup. Frame 6 reaches the home label. Frame 7 completes pointwise restoration. Bit 0 is at the right.</p>
<h2>03　Compare widths for the temporal menu</h2>
<label>t <input id="t" type="range" min="2" max="64" value="8"> <output id="tv"></output></label>
<p><label>Extra axes <input id="s" type="range" min="0" max="18" value="15"> <output id="sv"></output></label></p>
<div id="price" class="box" role="status"></div><p id="limit"></p>
<p>The unrestricted odd-rank maximum permits other schedules. The gap between the bounds at some intermediate widths remains open.</p>
<script>
const plans=DATA,$=id=>document.getElementById(id),bits=x=>x.toString(2).padStart(6,'0');
let order=[1,2,3,4,5],active=-1;
function cuts(){
 let scores=[],swap=[0,2,1,4,3,5];$('order').replaceChildren();
 order.forEach((d,i)=>{let b=document.createElement('button');b.textContent=d;b.disabled=i===active;b.onclick=()=>{if(active<0)active=i;else{[order[i],order[active]]=[order[active],order[i]];active=-1}cuts()};$('order').append(b)});
 $('bars').replaceChildren();
 for(let i=0;i<=5;i++){let seen=new Set(order.slice(0,i).concat(order.slice(i).map(j=>swap[j])));scores.push(5-seen.size)}
 let m=Math.max(...scores);
 scores.forEach((s,i)=>{let b=document.createElement('div');b.className=s===m?'peak':s?'':'nothing';b.style.height=(32+s*37)+'px';b.textContent=s;b.title='Cut '+i;$('bars').append(b)});
 $('bill').textContent='Peak '+m+' · '+(10+2*m)+' return turns · '+(16+2*m)+' total';return m}
$('apart').onclick=()=>{order=[1,2,3,4,5];active=-1;cuts()};$('together').onclick=()=>{order=[1,3,2,4,5];active=-1;cuts()};
for(let key of Object.keys(plans))$('word').add(new Option(key,key));
function dot(a,b){let v=a&b,r=0;while(v){r^=1;v&=v-1}return r}
function run(){let p=plans[$('word').value],s=+$('input').value,i=+$('frame').value,x=0,y=s;
 for(let block of p.blocks.slice(0,i))for(let [u,v] of block)for(let w of [0,v])if(dot(u,y)^dot(w,x)){x^=u;y^=w}
 $('iv').value=s;$('fv').value=i;
 let a=dot(p.sensor,y),b=dot(p.masks[i],s);
 $('trace').textContent='Prepared '+bits(y)+' · dual '+bits(x)+' · sensor '+a+' · expected '+b+' · '+(2*p.blocks.slice(0,i).flat().length)+' turns';
 return !x&&a===b&&(i<7||y===s)}
function bounds(){let t=+$('t').value;$('s').max=2*t+3;let s=+$('s').value,r=4*t+3,m=15*t+13,a=2*(m+1+Math.min(t,Math.ceil(s/2))),b=2*(m+1+Math.min(t,s));
 $('tv').value=t;$('sv').value=s;
 $('price').textContent='Rank '+r+' · width '+(r+s)+' · '+m+' observations · '+(a===b?'exactly '+a:a+' to '+b)+' turns';
 $('limit').textContent='From width '+(6*t+2)+' the penalty is exactly '+(2*t)+' turns. The maximum over unrestricted menus at this rank is '+(4*t+2)+'.';return [a,b]}
for(let id of ['word','input','frame'])$(id).oninput=run;
$('t').oninput=$('s').oninput=bounds;cuts();run();bounds();
</script></html>'''
Path('flags.html').write_text(html.replace('DATA',json.dumps(p)))
