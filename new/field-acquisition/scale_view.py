"""Self-contained comparison plate and exact advice experiment."""
from pathlib import Path
import json
plate=['''<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1060 540" width="1060" height="540" role="img" aria-labelledby="t">
<title id="t">Each unmatched return adds two turns. One late bit costs two times half the number of cells rounded up.</title>
<rect width="1060" height="540" fill="#fbfaf6"/>
<style>text{font-family:Arial,sans-serif;fill:#162e42;font-size:17px}.small{font-size:14px}.strong{font-weight:700;letter-spacing:1px}.num{text-anchor:middle;font-size:15px}</style>
<text x="44" y="53" style="font-size:32px;font-weight:700">The price of choosing the return path late</text>
<text x="44" y="86">A single word of checkpoints must serve both paths. Every unmatched cut adds two turns.</text>
<path d="M44 110H1016 M578 140V480" stroke="#bcc8cd"/>
<text x="44" y="157" class="strong">A   /   Six binary choices</text>
<text x="618" y="157" class="strong">B   /   Worst-case premium</text>''']
for i in range(6):
    x=200+58*i
    plate.append(f'<text x="{x+14}" y="198" class="num">{i+1}</text>')
    for k,j in enumerate([int(i>=3),0,1]):
        y=237+61*k
        plate.append(f'<rect x="{x-13}" y="{y-17}" width="53" height="34" rx="8" fill="#e6eaeb"/>')
        for a in range(2):
            color=('#16354e' if k==0 else '#008374' if j==int(i>=3) else '#c34c20') if a==j else '#fff'
            plate.append(f'<circle cx="{x+27*a}" cy="{y}" r="9" fill="{color}"/>')
for j,label in enumerate(['Checkpoints','Return A','Return B']):
    plate.append(f'<text x="44" y="{243+61*j}">{label}</text>')
plate.append('''<circle cx="52" cy="418" r="7" fill="#008374"/><text x="67" y="423">Shared stop</text>
<circle cx="225" cy="418" r="7" fill="#c34c20"/><text x="240" y="423">Unmatched choice</text>
<text x="44" y="468" class="strong">40 turns known   /   46 turns hidden</text>
<text x="618" y="193" class="small">Extra F18 turns</text>''')
for v in range(0,17,4):
    y=427-13*v
    plate.append(f'<path d="M655 {y}H1007" stroke="#d1dada"/><text x="631" y="{y+5}" class="num">{v}</text>')
for i in range(1,17):
    x=643+i*22
    h=26*((i+1)//2)
    plate.append(f'<rect x="{x-8}" y="{427-h}" width="16" height="{h}" fill="{"#c34c20" if i==6 else "#16354e"}"/>')
    if not i%2:plate.append(f'<text x="{x}" y="450" class="num">{i}</text>')
plate.append('''<text x="744" y="480">Binary choices (t)</text>
<text x="44" y="514" class="small">Independent outward labels   /   Opposite returns   /   Exact restoration   /   Every dimension n ≥ 2t + 2</text></svg>''')
Path('scale.svg').write_text('\n'.join(plate)+'\n')
html='''<!doctype html><html lang="en"><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<title>The late bit · Obelisk</title>
<style>
*{box-sizing:border-box}body{max-width:1000px;margin:auto;background:#faf9f5;color:#16354e;font:17px/1.5 system-ui;padding:clamp(12px,4vw,48px)}h1{font: bold clamp(36px,6vw,66px)/1.05 Georgia;margin:12px 0 20px}h2{font: bold 28px Georgia;margin:10px 0}header,footer{color:#006f63;font-size:14px;font-weight:700;letter-spacing:1px}section{border-top:1px solid #bfcaca;padding:24px 0;margin-top:12px}.grid{display:grid;grid-template-columns:repeat(auto-fit,minmax(min(170px,100%),1fr));gap:12px;margin:20px 0}label,small{font-size:15px}input,select{display:block;width:100%;accent-color:#00796b;font:inherit;padding:5px}article{background:#16354e;color:white;border-radius:10px;padding:16px}article:last-child{background:#006f63}b{font-size:30px;display:block}#cells{display:grid;grid-template-columns:repeat(auto-fit,minmax(38px,1fr));gap:5px;margin:15px 0}#cells span{background:#d7eae5;color:#075c53;text-align:center;border-radius:4px;padding:8px 0;font-weight:bold}#cells span.miss{background:#f7dfcf;color:#983c15}#walk{display:flex;flex-wrap:wrap;gap:8px;margin:18px 0}button{border:1px solid #537180;border-radius:6px;background:#fff;color:#16354e;padding:7px 10px;font:inherit;cursor:pointer}button.active{background:#16354e;color:white}button.stop{border:2px dashed #b34d24}#state{background:white;border-left:4px solid #00796b;padding:14px;overflow-wrap:anywhere}a{color:inherit}
</style><header>OBELISK &nbsp; / &nbsp; ARITHMETIC FIELD</header>
<h1>What is one late bit worth?</h1>
<p>Two possible return paths share every step of the climb. Reveal the choice at the summit and the controller may have to make extra stops. Increase the number of possible paths, then give the controller some advance information.</p>
<section><h2>Balanced advice</h2>Each of t cells offers d positions. A return selects the same letter in every cell. Advice splits the letters as evenly as possible.
<div class="grid"><label>Cells t · <output id="tv"></output><input type="range" id="t" min="1" max="64" value="6"></label><label>Letters d · <output id="dv"></output><input type="range" id="d" min="2" max="16" value="2"></label><label>Advice bits · <output id="hv"></output><input type="range" id="h" min="0" max="4" value="0"></label></div>
<div class="grid"><article>Known turns<b id="known"></b></article><article>Worst-case turns<b id="price"></b></article><article>Extra turns<b id="extra"></b></article></div>
<div id="summary"></div>
<label>Return within a largest group<select id="letter"></select></label>
<div id="cells"></div><small>Letters are the chosen checkpoints in outward order. Green matches the return. Rust marks a cut requiring a separate stop.</small><p id="actual" aria-live="polite"></p>
</section><section><h2>Inspect the six-prime replay</h2>
Seven scheduled questions on the original bank. Each button advances to a clean boundary. Dashed stops have no sensor call.
<div class="grid"><label>Sensor<select id="sensor"><option>Prime</option><option>Dyadic</option></select></label>
<label>Disclosure<select id="mode"><option>Hidden</option><option>Public</option></select></label>
<label>Return<select id="branch"><option>A</option><option>B</option></select></label>
<label>Input · <output id="sv"></output><input id="s" type="range" min="0" max="63" value="19"></label></div>
<div id="walk"></div><div id="state" aria-live="polite"></div>
<p><small>Prepared bits select factors 3, 5, 11, 13, 19, 29. The independent integer check uses nonsquares modulo 313 or classes 3 and 5 modulo 8. Sensor values at unscheduled stops are diagnostic only.</small></p>
</section><footer>EXACT DISCRETE MODEL &nbsp; / &nbsp; <a href="SCALE.md">PROOF</a> &nbsp; / &nbsp; <a href="scale.svg">PLATE</a></footer>
<script>
const plans=PLANS, el=id=>document.getElementById(id), val=id=>+el(id).value, put=(id,x)=>el(id).textContent=x;
function update(){
 let t=val('t'),d=val('d'),h=val('h'),g=Math.ceil(d/2**h),b=2*(t*d+2+t),a=2*(t-Math.floor(t/g));
 for(let id of ['t','d','h'])put(id+'v',val(id));
 put('price',b+a);put('known',b);put('extra','+'+a);
 put('summary','At most '+g+' possible returns remain. '+(t*d+t+1)+' reads require at least '+(t*d+2)+' prepared axes under independence.');
 let select=el('letter'),j=Math.min(val('letter'),g-1);select.replaceChildren();
 for(let i=0;i<g;i++)select.add(new Option(String.fromCharCode(65+i),i));select.value=j;
 let lost=0;el('cells').replaceChildren();
 for(let i=0;i<t;i++){let x=document.createElement('span');x.textContent=String.fromCharCode(65+i%g);if(i%g!=j){x.className='miss';lost++}el('cells').append(x)}
 put('actual','This return uses '+(b+2*lost)+' turns with '+lost+' extra stops.');
}
const parity=(a,b)=>{let x=a&b,r=0;while(x){r^=1;x&=x-1}return r};
const sq=new Set(Array.from({length:313},(_,i)=>i*i%313));
function run(p,s,k){
 let x=0,y=s;
 for(let block of p.blocks.slice(0,k))for(let [u,v] of block)for(let z of [0,v]){
   if(parity(u,y)^parity(z,x)){x^=u;y^=z}
 }
 let D=[3,5,11,13,19,29].reduce((z,q,i)=>z*((y>>i)&1?q:1),1);
 let bit=p.sensor==2?+!sq.has(D%313):+[3,5].includes(D%8);
 if(x||bit!=parity(s,p.masks[k])||bit!=parity(p.sensor,y)||(k==p.blocks.length&&y!=s))throw Error('certificate mismatch');
 return {y,D,bit}
}
let step=6;
function inspect(){
 let p=plans[el('mode').value+el('sensor').value+el('branch').value],s=val('s');put('sv',s);
 step=Math.min(step,p.blocks.length);el('walk').replaceChildren();
 p.positions.forEach((j,i)=>{let b=document.createElement('button');b.textContent=i==0?'Start':j==0?'Restore':'a'+j;
 b.className=(i==step?'active ':'')+(j&&!p.reads.includes(i)?'stop':'');b.onclick=()=>{step=i;inspect()};el('walk').append(b)});
 let {y,D,bit}=run(p,s,step);
 put('state','Turn '+2*step+' of '+p.turns+' · prepared '+y+' · D = '+D+' · '+(p.reads.includes(step)?'read '+(1+p.reads.indexOf(step))+' = '+bit:step==p.blocks.length?'restored':'no read')+' · mask '+p.masks[step]);
}
for(let id of ['d','t','h','letter'])el(id).oninput=update;
for(let id of ['sensor','mode','branch','s'])el(id).oninput=inspect;
update();inspect();
</script></html>'''
Path('scale.html').write_text(html.replace('PLANS',json.dumps(json.loads(Path('scale.json').read_text()),separators=(',',':')))+'\n')
