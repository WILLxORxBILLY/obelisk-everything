"""Deterministic standalone plate and browser lab. No external data."""
from pathlib import Path
import json
parts=['''<svg xmlns="http://www.w3.org/2000/svg" width="1100" height="582" viewBox="0 0 1100 582" role="img" aria-labelledby="t">
<title id="t">A fourth axis lets four of twelve independent future questions miss the stored column.</title>
<style>text{font-family:Arial,sans-serif;fill:#162c40;font-size:18px}.sm{font-size:15px}.hd{font-size:20px;font-weight:bold}.big{font-size:38px;font-weight:bold}.key{fill:#00715e;font-size:15px;font-weight:bold;letter-spacing:2px}</style>
<rect width="1100" height="582" fill="#fcfaf4"/>
<text x="48" y="51" class="key">OBELISK    /    CAUSAL DISCLOSURE</text>
<text x="48" y="107" class="big">One more axis changes what can stay hidden</text>
<text x="48" y="148">Ask x, b, y, x, b + y and restore. After the second read the controller can store a change invisible to b and x.</text>
<path d="M48 177H1052 M550 200V440 M48 466H1052" stroke="#b9c4c9"/>
<text x="48" y="219" class="hd">A    Three axes</text><text x="592" y="219" class="hd">B    Four axes</text>''']
for n,x in [(3,48),(4,592)]:
    for i,y in enumerate(range(4,1<<n)):
        cx=x+22+(i%4)*66
        cy=264+47*(i//4)
        parts.append(f'<rect x="{cx-22}" y="{cy-19}" width="57" height="36" rx="6" fill="{"#006e60" if y&4 else "#ae431f"}"/><text x="{cx+6}" y="{cy+4}" style="font:16px monospace;text-anchor:middle;fill:white">{y:0{n}b}</text>')
    parts.append(f'<text x="{x+294}" y="274" class="big">{12 if n==3 else 14} turns</text><text x="{x+294}" y="303" class="sm">Worst-case optimum</text>')
parts.append('''<text x="48" y="405" class="hd">4 of 4 possible y detect the change</text>
<text x="48" y="433" class="sm">The only nonzero hidden column is forced into view.</text>
<text x="592" y="405" class="hd">4 of 12 possible y miss the change</text>
<text x="592" y="433" class="sm">One admissible miss already forces two extra turns.</text>
<rect x="48" y="490" width="16" height="16" rx="3" fill="#006e60"/><text x="74" y="504">Detects</text>
<rect x="174" y="490" width="16" height="16" rx="3" fill="#ae431f"/><text x="200" y="504">Misses</text>
<text x="318" y="504">Each tile is a legal question mask. Counts describe possibilities, without probabilities.</text>
<text x="48" y="548" class="sm">Coordinates b = 1, x = 2, stored column z = 4. The larger game admits more placements. A fixed three-axis instance can still be padded.</text>
</svg>''')
Path('dimension.svg').write_text('\n'.join(parts)+'\n')
html='''<!doctype html><html lang="en"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Dimension and disclosure · Obelisk</title>
<style>
*{box-sizing:border-box}body{max-width:1040px;margin:auto;background:#fcfaf4;color:#162c40;font:17px/1.5 system-ui;padding:clamp(14px,4vw,46px)}
h1,h2{font:700 clamp(32px,5vw,60px)/1.06 Georgia;letter-spacing:-.02em;margin:18px 0}h2{font-size:32px}
header,footer{font:bold 14px system-ui;letter-spacing:1px;color:#006e60}section{border-top:1px solid #bdc6ca;margin:30px 0;padding:8px 0}
.row{display:grid;gap:14px;grid-template-columns:repeat(auto-fit,minmax(min(185px,100%),1fr));margin:16px 0}
input,select,button{font:inherit;accent-color:#006e60;cursor:pointer}select,input[type=range]{width:100%;padding:6px}label,small{font-size:15px}article{background:#162c40;color:white;border-radius:12px;padding:18px}article:first-child{background:#006e60}
b{display:block;font-size:28px}#tiles,#walk{display:flex;gap:6px;flex-wrap:wrap;max-height:270px;overflow:auto;padding:5px}
button{border:1px solid #839297;border-radius:6px;background:white;color:#162c40;padding:7px 10px}button.active{outline:3px solid #14283e;outline-offset:1px}#tiles button{font:16px monospace;color:white;border:none;background:#006e60}#tiles .miss{background:#ae431f}
.note{padding:15px;background:white;border-left:4px solid #006e60;margin:16px 0;overflow-wrap:anywhere}a{color:inherit}#walk .repair{border:2px dashed #ae431f}button:focus-visible{outline:3px solid #b68900}
</style><header>ARITHMETIC FIELD &nbsp; / &nbsp; DIMENSION</header><h1>Can a future question miss a stored change?</h1>
<p>Ask x, b, y, x, b + y. Each new label arrives just before its first read. The first two moves can leave a change along z even though the sensor has returned to b. Choose the dimension and see which independent questions y can detect z.</p>
<div class="row"><label>Prepared axes · <output id="width"></output><input id="n" type="range" min="3" max="8" value="3"></label><label>Stored column z<select id="z"></select></label></div>
<div class="row"><article>Worst-case optimum<b id="cost"></b></article><article>Detect z<b id="yes"></b></article><article>Miss z<b id="no"></b></article></div>
<small>Green tiles detect the change. Rust tiles miss it. Select a possible y to inspect the parity. The game price includes the worst placement, independently of the selected tile.</small>
<div id="tiles"></div><div class="note" id="explain" aria-live="polite"></div>
<p>With b = 1 and x = 2, z has two low zero bits. The controller chooses it before y arrives. On three axes the nonzero choice is unique. On larger carriers the upper-bound policy can simply return to identity on read two and pay for a final correction.</p>
<section><h2>One exchange on six primes</h2>
<p>Five independent outward questions arrive one by one. Compare a descending return to one that exchanges the final two questions. Replay each pair of F18 turns and try omitting the correction at the summit.</p>
<div class="row"><label>Sensor<select id="sensor"><option>Prime</option><option>Dyadic</option></select></label><label>Return order<select id="order"><option value="Exchange">4, 3, 1, 2</option><option value="Reverse">4, 3, 2, 1</option></select></label>
<label>Input · <output id="state"></output><input type="range" id="s" min="0" max="63" value="2"></label></div>
<label><input type="checkbox" id="omit"> Omit the two-turn repair</label>
<div class="row"><article>Executed turns<b id="turns"></b></article><article>Restored inputs<b id="restored"></b></article></div>
<div id="walk"></div><div id="read" class="note" aria-live="polite"></div>
<small>Each step represents two turns. The repair has no observation. The arithmetic check uses nonsquares modulo 313 for the prime sensor and residues 3 or 5 modulo 8 for the dyadic sensor.</small></section>
<footer><a href="DIMENSION.md">PROOF</a> &nbsp; / &nbsp; <a href="dimension.svg">PLATE</a> &nbsp; / &nbsp; <a href="dimension.json">ACTORS</a></footer>
<script>
const plans=DATA,el=x=>document.getElementById(x),num=x=>+el(x).value,put=(x,t)=>el(x).textContent=t;
function dot(x,y){let z=x&y,r=0;while(z){r^=1;z&=z-1}return r}
function setup(){
 let n=num('n');put('width',n);el('z').replaceChildren();
 for(let z=4;z<(1<<n);z+=4)el('z').add(new Option(z.toString(2).padStart(n,0),z));
 draw();
}
function draw(){
 let n=num('n'),z=num('z'),a=0,b=0,box=el('tiles');box.replaceChildren();
 for(let y=4;y<(1<<n);y++){
   let ok=dot(z,y),button=document.createElement('button');button.textContent=y.toString(2).padStart(n,0);
   button.title=ok?'Detects':'Misses';if(ok)a++;else {b++;button.className='miss'}
   button.onclick=()=>{box.querySelectorAll('button').forEach(t=>t.classList.remove('active'));button.classList.add('active');
     put('explain','y = '+y+' and z = '+z+' give y · z = '+ok+'. '+(ok?'This question detects the change.':'This question leaves the change invisible.'))};
   box.append(button)
 }
 put('cost',(n==3?12:14)+' turns');put('yes',a+' of '+(a+b));put('no',b+' of '+(a+b));
 (box.querySelector('.miss')||box.firstChild).click()
}
let selected=100;
const sq=new Set(Array.from({length:313},(_,i)=>i*i%313));
function run(p,s,omit){
 let x=0,y=s,trace=[];
 for(let i=0;i<p.positions.length;i++){
  const repair=i==6&&p.repair;
  if(omit&&repair)continue;
  if(i)for(let [u,v] of p.blocks[i-1])for(let z of [0,v])if(dot(u,y)^dot(z,x)){x^=u;y^=z}
  const D=[3,5,11,13,19,29].reduce((q,f,j)=>q*((y>>j)&1?f:1),1),bit=p.sensor==2?+!sq.has(D%313):+[3,5].includes(D%8);
  if(x||bit!=dot(p.sensor,y)||(!omit&&bit!=dot(s,p.masks[i])))throw Error('actor mismatch');
  trace.push({i,y,D,bit,want:dot(s,p.masks[i]),name:!i?'Start':repair?'Repair':p.positions[i]?'a'+p.positions[i]:'End'})
 }
 return trace
}
function display(){
 let p=plans[el('sensor').value+el('order').value],s=num('s');put('state',s);
 el('omit').disabled=!p.repair;if(!p.repair)el('omit').checked=false;
 let omit=el('omit').checked,trace=run(p,s,omit);selected=Math.min(selected,trace.length-1);
 put('turns',2*(trace.length-1));put('restored',Array.from({length:64},(_,i)=>+(run(p,i,omit).at(-1).y==i)).reduce((a,b)=>a+b)+' / 64');
 el('walk').replaceChildren();
 trace.forEach((t,i)=>{let b=document.createElement('button');b.textContent=t.name;b.className=(i==selected?'active ':'')+(t.name=='Repair'?'repair':'');b.onclick=()=>{selected=i;display()};el('walk').append(b)});
 let r=trace[selected];put('read','Turn '+2*selected+' · prepared '+r.y+' · D = '+r.D+' · '+(r.name=='End'?(r.y==s?'restored':'restoration failed'):p.reads.includes(r.i)?'read '+r.bit+' · expected '+r.want:'no read'))
}
el('n').oninput=setup;el('z').oninput=draw;el('s').oninput=display;
for(let k of ['order','sensor','omit'])el(k).oninput=()=>{selected=100;display()};
setup();display();
</script></html>'''
Path('dimension.html').write_text(html.replace('DATA',json.dumps(json.loads(Path('dimension.json').read_text()),separators=(',',':')))+'\n')

def chart():
    parts=['''<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1100 530" width="1100" height="530" role="img" aria-labelledby="t">
<title id="t">The last possible increase in the worst-case price occurs at 2r minus 1 axes for every rank r at least three.</title>
<style>text{font:17px Arial,sans-serif;fill:#162c40}.small{font-size:15px}.value{text-anchor:middle;fill:white;font-weight:bold}</style>
<rect width="1100" height="530" fill="#fcfaf4"/>
<text x="45" y="51" style="font-weight:bold;fill:#006e60;letter-spacing:2px">OBELISK    /    EXACT STABILIZATION</text>
<text x="45" y="103" style="font-size:37px;font-weight:bold">The last increase occurs at 2r − 1 axes</text>
<text x="45" y="139">Optimal F18 turns in the sharp family. Each row uses a fixed rank r and the same release calendar across widths.</text>
<text x="45" y="190" style="font-weight:bold">Rank r</text><text x="195" y="190" style="font-weight:bold">Prepared axes n</text>''']
    for n in range(3,16):
        x=195+65*(n-3)
        parts.append(f'<text x="{x+29}" y="221" style="text-anchor:middle">{n}</text>')
        for r in range(3,8):
            y=236+42*(r-3)
            if n==3:parts.append(f'<text x="70" y="{y+23}">{r}</text>')
            if n<r:continue
            color='#006e60' if n<2*r-1 else '#ae431f'
            cost=6*r-2+2*int(n>=2*r-1)
            parts.append(f'<rect x="{x}" y="{y}" width="58" height="34" rx="5" fill="{color}"/><text x="{x+29}" y="{y+23}" class="value">{cost}</text>')
    parts.append('''<rect x="45" y="474" width="16" height="16" fill="#006e60"/><text x="71" y="488">Every late row detects a stored column</text>
<rect x="482" y="474" width="16" height="16" fill="#ae431f"/><text x="509" y="488">A late row can miss them all</text>
<text x="842" y="488" class="small">Blank cells cannot fit r</text></svg>''')
    return '\n'.join(parts)+'\n'

Path('threshold.svg').write_text(chart())
path=Path('dimension.html')
panel='''<section><h2>The exact threshold for rank r</h2>
<p>The example above changes at four axes. A longer family delays the increase to the last possible width. Use r − 1 independent rows and store one hidden column per outward excursion. A final independent row can avoid all of them as soon as the hidden space is too large to cover.</p>
<div class="row"><label>Rank r · <output id="rv"></output><input id="rank" type="range" min="3" max="24" value="4"></label><label>Prepared axes · <output id="nv"></output><input id="axes" type="range" min="4" max="10" value="6"></label></div>
<div class="row"><article>Worst-case turns<b id="sharp"></b></article><article>Last increase at<b id="limit"></b></article><article>Hidden dimensions<b id="space"></b></article></div>
<div id="bound" class="note" aria-live="polite"></div><a href="threshold.svg">View the threshold chart</a></section>
'''
js='''function threshold(){
 let r=num('rank'),k=r-1;el('axes').min=r;el('axes').max=2*r+2;let n=num('axes');
 put('rv',r);put('nv',n);put('sharp',6*r-2+2*(n>2*k));put('limit',2*r-1);put('space',n-k);
 put('bound',k+' available columns, '+(n-k)+' hidden dimensions. '+(n>2*k?'A later row can avoid every stored change. A repair costs two turns.':'The columns cover the hidden space. No extra turn is needed.'));
}
el('rank').oninput=threshold;el('axes').oninput=threshold;threshold();'''
path.write_text(path.read_text().replace('<section><h2>One exchange',panel+'<section><h2>One exchange').replace('</script>',js+'</script>'))
