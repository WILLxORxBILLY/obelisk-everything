"""Offline release-calendar explorer and vector result plate."""
from itertools import permutations
from pathlib import Path
from ordered import compile_order
import json

ink,teal,rust='#162f43','#006d67','#ae391c'
svg=['<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1060 550" width="1060" height="550" role="img" aria-label="Independent questions cost twelve, sixteen or twenty turns depending on disclosure">']
def rect(x,y,w,h,c):svg.append(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" fill="{c}"/>')
def text(x,y,s,size=18,c=ink,font='sans-serif'):
    svg.append(f'<text x="{x}" y="{y}" fill="{c}" font-size="{size}" font-family="{font}">{s}</text>')
rect(0,0,1060,550,'#faf8f2')
text(42,46,'ARITHMETIC FIELD    /    EXACT MINIMAX    /    SIX DATA AXES',16,teal)
text(40,108,'The price of seeing the next question',47,ink,'serif')
text(43,147,'Five independent requests at a fixed sensor. Each disclosure group adds a return trip.',20)
for i,(what,cuts) in enumerate([('All known',[0]),('In pairs',[0,2,4]),('One at a time',list(range(5)))]):
    y=218+i*100
    text(42,y+12,what,20)
    x=223
    for t in range(5):
        rect(x,y-21,58,48,teal)
        text(x+21,y+11,str(t+1),21,'white')
        x+=63
        if t==4 or t+1 in cuts:
            rect(x,y-21,58,48,rust)
            text(x+19,y+11,'R',21,'white')
            x+=68
    text(906,y+13,str(10+2*len(cuts))+' turns',24)
rect(43,494,20,20,teal)
text(75,511,'Two turns to the numbered request',17)
rect(437,494,20,20,rust)
text(470,511,'Two turns back to the original carrier',17)
svg.append('</svg>')
Path('order.svg').write_text('\n'.join(svg)+'\n')
panels={}
for seq in permutations([2,3,4,6]):
    p=compile_order(3,1,seq)
    panels[''.join(map(str,seq))]=[p['turns'],p['blocks']]
Path('order.html').write_text("""<!doctype html><html lang=en><meta charset=utf-8><meta name=viewport content="width=device-width, initial-scale=1">
<title>When a question arrives</title>
<style>
body{max-width:960px;margin:4vw auto;padding:0 4vw;background:#faf8f2;color:#162f43;font:17px/1.52 system-ui}
h1,h2{font:normal clamp(34px,5vw,60px)/1.12 Georgia;margin:.4em 0}h2{font-size:30px}
header,section{border-top:1px solid #93aba8;padding:16px 0}
small,b{color:#006d67}button,select{font:inherit;background:white;color:inherit;border:1px solid #597771;border-radius:4px;padding:6px 10px;margin:4px 4px 4px 0;cursor:pointer}
#chart{display:grid;grid-template-columns: minmax(100px,180px) repeat(5,1fr);align-items:center;gap:5px;margin:22px 0}
#chart div{text-align:center;background:#e7e5df;padding:6px 0}#chart .on{background:#006d67;color:white}#chart .anchor{background:#ae391c;color:white}
output{display:block;background:#e2eee8;border-left:4px solid #006d67;padding:14px;margin:14px 0}
#cost{font:30px Georgia}#moves{display:flex;flex-wrap:wrap;gap:5px}article{background:#162f43;color:white;padding:12px;min-width:95px;flex:1}
article span{display:block;font-size:15px}article.plus{background:#ae391c}code{overflow-wrap:anywhere}
</style><header><small>OBELISK &nbsp; / &nbsp; 05 &nbsp; / &nbsp; DISCLOSURE</small>
<h1>When a question arrives</h1>
The same five requests can cost a controller 12 to 20 turns to guarantee. Set the earliest slot when each mask is known. The schedule is public. The masks arrive later.</header>
<section><h2>Five independent requests</h2>
<button id=all>All known</button><button id=pair>In pairs</button><button id=late>One at a time</button>
<div id=chart></div>
<p>Each row shows a request's visibility through its deadline. Orange cells mark the slot when the controller plans that group.</p>
<output><div id=cost aria-live=polite></div><div id=explain></div></output>
<p>The bound is a worst case over independent masks with an independent sensor. Groups follow the original order. Intermediate returns cost turns and require no extra sensor call.</p></section>
<section><h2>What if the order itself changes?</h2>
Keep the sensor at mask 1. Choose an order for masks 2, 3, 4 and 6. All four are now known before the first turn.
<p><label>Order <select id=perm></select></label> <button id=swap>Swap middle masks</button></p>
<div id=moves></div><output id=why></output>
Each pair (u,v) denotes the actors (u,0) then (u,v). An orange move contains a second pair. Its location can depend on the compiler's choice of optimum.</section>
<script>
const $=x=>document.getElementById(x), data=PANELS;
let release=[0,0,2,2,4];
function render(){
 let cuts=[];release.forEach((r,i)=>{if(!i||r>cuts.at(-1))cuts.push(i)});
 let h='<b>Reveal at</b>'+[1,2,3,4,5].map(x=>'<div>'+x+'</div>').join('');
 release.forEach((r,i)=>{
 let c=cuts.filter(v=>v<=i).at(-1);
 h+='<label>Q'+(i+1)+' <select aria-label="Reveal question '+(i+1)+'" id=r'+i+'>'+Array.from({length:i+1},(_,j)=>'<option value='+j+(j==r?' selected':'')+'>'+(j+1)+'</option>').join('')+'</select></label>';
 for(let t=0;t<5;t++)h+=t==c?'<div class=anchor>●</div>':t>=r&&t<=i?'<div class=on>–</div>':'<div>·</div>';
 });
 $('chart').innerHTML=h;
 release.forEach((v,i)=>$('r'+i).onchange=e=>{release[i]=+e.target.value;render()});
 $('cost').textContent=(10+2*cuts.length)+' turns · '+cuts.length+' group'+(cuts.length==1?'':'s');
 $('explain').textContent='Plan at '+cuts.map(i=>'Q'+(i+1)).join(', ')+'. Save '+(10-2*cuts.length)+' turns against one-at-a-time disclosure.';
 return cuts.length;
}
$('all').onclick=()=>{release=[0,0,0,0,0];render()};
$('late').onclick=()=>{release=[0,1,2,3,4];render()};
$('pair').onclick=()=>{release=[0,0,2,2,4];render()};
$('perm').innerHTML=Object.keys(data).map(x=>'<option value="'+x+'">'+x.split('').join(' → ')+'</option>').join('');
function show(){
 const seq=$('perm').value, [turns,blocks]=data[seq],route='1'+seq+'1';
 $('moves').innerHTML=blocks.map((B,i)=>'<article class="'+(B.length>1?'plus':'')+'">'+route[i]+' → '+route[i+1]+B.map(x=>'<span>('+x.join(', ')+')</span>').join('')+'</article>').join('');
 $('why').textContent=turns+' turns. '+(turns==12?'Mask 2 lies between the two other members of a zero-XOR triple. Both edges must share a direction at the lower bound, which is impossible.':'The odd triples do not fit between consecutive marks. A five-move closed schedule exists.');
}
$('perm').onchange=show;$('swap').onclick=()=>{let x=$('perm').value;$('perm').value=x[0]+x[2]+x[1]+x[3];show()};
render();show()
</script></html>""".replace('PANELS',json.dumps(panels)))
