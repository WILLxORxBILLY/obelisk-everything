"""Offline calculator and complete local test explorer."""
from pathlib import Path
from interleave import bill
svg=['''<svg xmlns="http://www.w3.org/2000/svg" width="1100" height="585" viewBox="0 0 1100 585" role="img" aria-labelledby="desc">
<title id="desc">Two schedules attain the maximum. At rank 201 the interleaved schedule takes 6337 observations and forces 200 extra turns.</title>
<style>text{font:16px Arial,sans-serif;fill:#152f41}.head{font-weight:bold;font-size:20px}.muted{font-size:14px;fill:#486272}.mid{text-anchor:middle}</style>
<rect width="1100" height="585" fill="#fbfaf5"/>
<text x="44" y="45" style="font-weight:bold;letter-spacing:2px;fill:#006b60">OBELISK   /   EXACT ODD-RANK EXTREMUM</text>
<text x="44" y="98" style="font-weight:bold;font-size:37px">Every delayed choice can preserve a new error</text>
<text x="44" y="135">At rank 201 the two schedules both force 200 extra F18 turns. Interleaving cuts the reads from 30,401 to 6,337.</text>
<path d="M44 162H1056 M598 187V529" stroke="#bccecd"/>
<text x="44" y="210" class="head">A    Reads to force the full penalty</text>
<text x="635" y="210" class="head">B    Inside one 40-read round</text>''']
for i in range(5):
    y=475-55*i
    svg.append(f'<path d="M107 {y}H547" stroke="#cedbd9"/><text class="muted" x="98" y="{y+5}" text-anchor="end">{8000*i:,}</text>')
for i in range(0,101,20):
    svg.append(f'<text x="{107+i*4.4}" y="500" class="mid">{2*i+1}</text>')
for color,values in [('#9a461e',[k*(3*k+4)+1 for k in range(1,101)]),('#006b60',[bill(k)['observations'] for k in range(1,101)])]:
    line=' '.join(f'{107+(k+1)*4.4:.1f},{475-m*220/32000:.2f}' for k,m in enumerate(values))
    svg.append(f'<polyline points="{line}" fill="none" stroke="{color}" stroke-width="3.5"/><circle cx="547" cy="{475-values[-1]*220/32000:.2f}" r="5" fill="{color}"/>')
svg.append('''<text x="288" y="287" style="fill:#9a461e;font-weight:bold">Reload every round</text>
<text x="430" y="415" style="fill:#006b60;font-weight:bold">Interleaved</text>
<text class="mid" x="326" y="536">Odd rank</text>''')
for i,(cnt,label,why,color) in enumerate([(2,'Commit','One response must serve every late test.','#193b54'),(16,'Test','Expose a pair that cannot both be fixed.','#9a461e'),(20,'Retain and refresh','Protect one input while rebuilding storage.','#006b60'),(2,'Restrict future rows','Keep the new displacement independent.','#445e96')]):
    x=635+sum([2,16,20,2][:i])*10
    y=320+60*i
    svg.append(f'<rect x="{x}" y="246" width="{10*cnt-2}" height="34" fill="{color}"/><rect x="635" y="{y-12}" width="14" height="14" fill="{color}"/><text x="662" y="{y}" style="font-weight:bold">{cnt}   ·   {label}</text><text x="662" y="{y+22}" class="muted">{why}</text>')
svg.append('</svg>')
Path('interleave.svg').write_text('\n'.join(svg)+'\n')
Path('interleave.html').write_text('''<!doctype html><html lang="en"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Full penalty | Obelisk</title>
<style>*{box-sizing:border-box}body{max-width:970px;margin:auto;padding:clamp(14px,4vw,48px);font:17px/1.55 system-ui;color:#152f41;background:#fbfaf5}h1{font:bold clamp(32px,6vw,56px)/1.08 Georgia}small{font-weight:700;letter-spacing:2px;color:#006b60}section{border-top:1px solid #bccecd;margin-top:28px}h2{font-size:23px}input{width:min(65%,460px);accent-color:#006b60}output{font-weight:bold}.cards{display:grid;grid-template-columns:repeat(auto-fit,minmax(140px,1fr));gap:10px;margin:16px 0}.cards div{padding:12px;background:#e1efea;font-size:15px}strong{display:block;font-size:24px}button{padding:6px 9px;background:white;color:inherit;border:1px solid #a9c1c2;border-radius:4px;font:inherit;margin:2px}button:hover{background:#d9ece8}button.on{background:#193b54;color:white}#tests{display:grid;grid-template-columns:repeat(auto-fit,minmax(93px,1fr));gap:6px}.tile{text-align:center;padding:7px;background:#ddefe8}.fail{background:#9a461e;color:white}.note{background:#e6edf4;padding:12px 16px}code{overflow-wrap:anywhere}label{display:block;margin:10px 0}</style>
<small>OBELISK  /  INTERLEAVED RETURNS</small><h1>The full odd-rank penalty</h1>
<p>Delaying two choices makes an error survive. Increasing the allowed placements from the minimum width to saturation raises the exact worst-case price by one turn per rank above one.</p>
<section><h2>01　Scale the schedule</h2><label>k <input type="range" id="k" min="1" max="1000" value="100"> <output id="kv"></output></label>
<div id="cost" class="cards" aria-live="polite"></div><p id="compare"></p>
<p>Choose a block to see its cost. The tail uses individually closed rounds and a final observation.</p>
<div id="blocks"></div><p class="note" id="details"></p></section>
<section><h2>02　Try to pass the late test</h2>
<p>At block size 13 there are 14 ordinary tests and one special test. Commit once. A successful response must pass all of them. Each tile shows the determinant of the two-column test. Zero means the adversary can preserve a new error.</p>
<button id="low">Small carrier</button><button id="high">Large carrier</button><div id="lo">
<label>Storage q <input id="q" type="range" min="1" max="8191" value="28"> <output id="qv"></output></label>
<button id="one">Special case</button><button id="alt">Second selector</button></div>
<div id="hi" hidden><p>Toggle the projected response bits. The two moves must be chosen before the test index and bit arrive.</p><div id="bits"></div>
<button id="escape">Pass every ordinary test</button><label><input id="special" style="width:auto" type="checkbox" checked> Include the special test</label></div>
<p id="status" class="note" role="status"></p><div id="tests"></div><p id="explain"></p></section>
<section><h2>03　What is measured</h2><p>Prices are exact minimax counts of binary F18 turns for this schedule, including pointwise restoration. The local experiment checks one decision after the old-row test. Computation time, a physical device and the best linear coefficient are separate questions.</p></section>
<script>
const $=id=>document.getElementById(id),fmt=n=>n.toLocaleString('en-US');
function scale(){let k=+$('k').value,m=k,reads=1,list=[];$('kv').value=k;
while(m>=13){let l=Math.floor((m-9)/4);list.push([m,l]);reads+=5*m+1+40*l;m-=l}
let tail=1;for(let i=1;i<=m;i++)tail+=3*i+4;reads+=tail-1;
let old=k*(3*k+4)+1;
$('cost').innerHTML=Object.entries({'Rank':2*k+1,'Observations':reads,'Small turns':2*(reads+1),'Large turns':2*(reads+1+k),'Extra turns':2*k}).map(([a,b])=>'<div>'+a+'<strong>'+fmt(b)+'</strong></div>').join('');
$('compare').textContent='Widths '+fmt(2*k+1)+' and '+fmt(4*k+1)+'. The earlier balanced schedule uses '+fmt(old)+' observations for the same increase.';
$('blocks').replaceChildren();
function tab(t,msg){let b=document.createElement('button');b.textContent=t;b.onclick=()=>{for(let e of $('blocks').children)e.className='';b.className='on';$('details').textContent=msg};$('blocks').append(b)}
for(let [u,l] of list)tab('m '+u,(u+1)+' load reads + '+l+' rounds × 40 + '+4*u+' clearing reads = '+(5*u+1+40*l)+'. The block preserves '+l+' independent errors.');
tab('Tail',m+' small rounds and one final read use '+tail+' observations.');$('blocks').firstChild.click();return reads}
let high=false, w=0,v=0;
function bit(x,i){return (x>>i)&1}function parity(x){let y=0;while(x){x&=x-1;y^=1}return y}
function draw(){
 $('low').className=high?'':'on';$('high').className=high?'on':'';$('lo').hidden=high;$('hi').hidden=!high;
 let q=+$('q').value;$('qv').value=q;let jhit=-1,s=0;let passed=0,count=0;
 function pair(j){return j===6?[0,0]:[1<<(1+(2*j+1)%12),1<<(1+(2*j+2)%12)]}
 if(q!==1)for(let j=0;j<6;j++){let [a,b]=pair(j);if((a|b)&q){jhit=j;s=(a&q)?0:1;break}}
 $('tests').replaceChildren();function tile(name,d){let e=document.createElement('div');e.className='tile'+(d?'':' fail');e.textContent=name+' · '+d;$('tests').append(e);passed+=d;count++}
 let dw=w&63,dv=v&63,aw=bit(w,6);dw|=(1^aw^parity(dw))<<6;dv|=(bit(v,6)^parity(dv))<<6;
 for(let j=0;j<=6;j++){let [a,b]=pair(j);let gi=[7,8,9].find(i=>!bit(a|b,i));let x=1|(j<6?2<<j:0);
 for(let p of [0,1]){let d;if(high)d=1^bit(dv,j)^(p&(bit(dw,j)^(bit(dv,j)&aw)));
 else {let u=+(j===jhit),val=u&parity(q&(x^(s<<gi))),xi=p^parity(q&(x^(p*a))),eta=parity(q&((1<<gi)^(p*b)));d=1^val^(u&(xi^(s&eta)))}
 tile('d'+((j+1)%7)+' / '+p,d)}}
 if(!high||$('special').checked)tile('Special',high?1^aw:1);
 $('status').textContent=passed+' of '+count+' tests passed. '+(high?(count>passed?'The adversary has a failing branch.':'The missing branch matters.'):(jhit<0?'Use the special storage direction.':'Choose d'+(jhit+1)+' and selector '+s+'.'));
 $('explain').textContent=high?'The large carrier faces a placement that annihilates the stored change. This panel assumes the old rows already passed their checks.':'The nonzero storage pattern selects a difference before either test alternative is announced.';
 for(let b of $('bits').children)b.className=bit(b.dataset.side==='w'?w:v,+b.dataset.i)?'on':'';
 return [passed,count]}
for(let side of ['w','v'])for(let i=0;i<7;i++){let b=document.createElement('button');b.dataset.side=side;b.dataset.i=i;b.textContent=(i===6?(side==='w'?'a':'b'):'r'+(i+1))+side;b.onclick=()=>{if(side==='w')w^=1<<i;else v^=1<<i;draw()};$('bits').append(b)}
$('escape').onclick=()=>{w=64;v=0;draw()};$('alt').onclick=()=>{$('q').value=8;draw()};$('one').onclick=()=>{$('q').value=1;draw()};$('low').onclick=()=>{high=false;draw()};$('high').onclick=()=>{high=true;draw()};$('k').oninput=scale;$('q').oninput=$('special').oninput=draw;scale();draw();
</script></html>''')
