"""Offline counterfactual controller with exact charge and frame traces."""
from pathlib import Path
import json
ink,teal,rust='#152f43','#00675d','#af361b'
svg=['<svg xmlns="http://www.w3.org/2000/svg" width="1080" height="592" viewBox="0 0 1080 592" role="img" aria-label="A single coefficient revealed one read late forces two additional turns.">']
def rect(x,y,w,h,c):svg.append(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" fill="{c}"/>')
def label(x,y,t,size=20,c=ink,font='sans-serif',anchor='start'):
    svg.append(f'<text x="{x}" y="{y}" font-family="{font}" font-size="{size}" text-anchor="{anchor}" fill="{c}">{t}</text>')
rect(0,0,1080,592,'#faf8f1')
label(45,46,'ARITHMETIC FIELD    /    ONE HIDDEN COEFFICIENT',17,teal)
label(42,107,'A two-turn price for one late bit',49,ink,'serif')
label(45,153,'Both branches start with masks 2, 4, 3. Read four asks either 5 or 7. Sensor 1 must return home.',20)
for j,s in enumerate(['Read 1','Read 2','Read 3','Repair','Read 4','Read 5','Return']):
    label(293+94*j,216,s,18,ink,'sans-serif','middle')
for i,(s,word) in enumerate([('A  ·  known',[3,7,5,None,7,3,5]),('B  ·  known',[3,7,1,None,3,7,5]),('B  ·  late',[3,7,5,4,3,7,5])]):
    y=244+78*i
    label(46,y+39,s,23)
    for j,x in enumerate(word):
        col=rust if j==3 else (teal if j==2 else ink)
        rect(251+94*j,y,84,58,col if x else '#eae6dc')
        label(293+94*j,y+39,str(x) if x else '–',26,'white' if x else ink,'monospace','middle')
    label(927,y+38,'14 turns' if i==2 else '12 turns',22,rust if i==2 else ink)
rect(44,490,988,1,'#bcc5c1')
label(45,529,'Each numbered tile is a prepared update direction in the three-bit basis. Each move costs two F18 turns.',18)
label(45,560,'The late policy commits to 5 at read three. Direction 4 switches to the other frame without another read.',18)
svg.append('</svg>')
Path('pattern.svg').write_text('\n'.join(svg)+'\n')
Path('pattern.html').write_text("""<!doctype html><html lang=en><meta charset=utf-8><meta name=viewport content="width=device-width,initial-scale=1">
<title>The cost of a late bit</title>
<style>
body{font:17px/1.5 system-ui;color:#152f43;background:#faf8f1;max-width:1000px;margin:4vw auto;padding:0 4vw}
small,strong{color:#00675d}h1,h2{font:normal clamp(36px,6vw,60px)/1.08 Georgia;margin:.35em 0}h2{font-size:29px}
section,header{border-top:1px solid #97afad;padding:15px 0}
select,button{background:white;color:inherit;cursor:pointer;font:inherit;margin:4px 6px 5px 0;padding:7px 10px;border-radius:4px;border:1px solid #728886}
label{display:inline-block}#strip{display:flex;flex-wrap:wrap;gap:4px;margin:14px 0}
#strip button{flex:1;min-width:85px;margin:0;padding:9px;background:#152f43;color:white;border:none}
#strip button.special{background:#af361b}#strip button.active{outline:3px solid #008d82;outline-offset:1px}
#strip span{font:14px monospace;display:block;padding-top:9px}
output{display:block;padding:15px;background:#e1eee8;border-left:5px solid #00675d;margin:10px 0}
#price{font:30px Georgia}#state{font-family:monospace}svg{width:100%;height:auto}input{width:100%}
</style>
<header><small>OBELISK &nbsp; / &nbsp; 06 &nbsp; / &nbsp; PUBLIC RELATIONS</small>
<h1>The cost of a late bit</h1>
Two lists share the same first three questions. One coefficient decides whether the fourth is 5 or 7. Delay that bit by a single read and watch the controller repair its choice.</header>
<section>
<label>Fourth mask <select id=world><option value=B>7 · branch B</option><option value=A>5 · branch A</option></select></label>
<label>Reveal <select id=when><option value=late>At read 4</option><option value=early>Before read 3</option></select></label>
<label>Input <select id=s></select></label>
<p id=price></p><div id=hint></div>
<div id=strip></div>
<label for=slide>Inspect the turns</label><input type=range min=0 id=slide>
<output id=state aria-live=polite></output>
<button id=fail>Try B without repairing</button><button id=reset>Replay the valid policy</button>
<p>Tiles show the actor pair (u,0) and (u,v) as (u,v). Each crosses two turns. A nonzero dual part at a read invalidates that boundary. The collision check tests all eight inputs even when the selected one looks fine.</p>
</section><section><h2>Why the choice matters</h2>
PLATE
<p>These rows use directions in a common input basis. The interactive tiles above give the actual actors in the moving frame. Both views refer to the same execution. The lower bound ranges over all legal inputs and reveal histories.</p>
</section>
<script>
const data=DATA,$=s=>document.getElementById(s);
let ops=[],bad=false;
const parity=(a,b)=>((a&b).toString(2).split('1').length-1)%2;
function simulate(s,t){
 let x=0,y=s;
 for(let i=0;i<t;i++){let [u,v]=ops[i>>1].pair;if(i%2===0)v=0;
 if(parity(u,y)^parity(v,x)){x^=u;y^=v}}
 return [x,y];
}
function inspect(t){
 $('slide').value=t;
 const [x,y]=simulate(+$('s').value,t),step=t?ops[(t-1)>>1]:null;
 let rest='start';
 if(t%2)rest='between turns';
 else if(t){
   const wrong=Array.from({length:8},(_,s)=>s).filter(s=>{let [u,v]=simulate(s,t);return u!==0||parity(v,1)!==parity(step.mask,s)});
   rest=wrong.length?wrong.length+' inputs fail this boundary':(t===2*ops.length?'restored on all inputs':step.label+' · all inputs agree');
 }
 $('state').textContent='Turn '+t+' · dual '+x+' · prepared '+y+' · '+rest;
 [...$('strip').children].forEach((b,i)=>b.classList.toggle('active',i===((t-1)>>1)));
}
function render(fail=false){
 bad=fail;
 let late=$('when').value==='late',B=$('world').value==='B';
 const name=bad?'Collision':B?(late?'HiddenB':'KnownB'):'KnownA';
 const plan=data[name];ops=[];
 plan.blocks.forEach((block,i)=>block.forEach((pair,j)=>{
   const repair=j+1<block.length;
   ops.push({pair,label:repair?'Repair':i==5?'Return':'Read '+(i+1),mask:plan.masks[repair?i:i+1]});
 }));
 $('price').textContent=bad?'Invalid fifth read':2*ops.length+' turns · 5 reads';
 $('hint').textContent=bad?'The attempted fifth move leaves a dual residual on half the cube.':late&&B?'The third read used the A prefix. Repair before asking 7.':late?'The A prefix happened to fit. This run needs no repair.':'Use the branch-specific prefix at the third read.';
 $('strip').replaceChildren();
 ops.forEach((o,i)=>{let b=document.createElement('button');b.innerHTML=o.label+'<span>('+o.pair.join(', ')+')</span>';b.onclick=()=>inspect(2*i+2);
 if(o.label==='Repair'||(bad&&i===ops.length-1))b.className='special';$('strip').append(b)});
 $('slide').max=ops.length*2;inspect(ops.length*2)
}
$('s').innerHTML=Array.from({length:8},(_,i)=>'<option>'+i+'</option>').join('');
$('s').value=5;$('world').onchange=$('when').onchange=()=>render();
$('s').onchange=$('slide').oninput=()=>inspect(+$('slide').value);
$('fail').onclick=()=>{$('world').value='B';$('when').value='late';render(true)};
$('reset').onclick=()=>render();render()
</script></html>""".replace('PLATE','\n'.join(svg)).replace('DATA',json.dumps(json.loads(Path('pattern.json').read_text()))))
