"""Build a dependency-free explorer and a vector plate with exact census data."""
import json
from pathlib import Path
from math import comb,prod,factorial
from zero import compile_tour

def penalty(n,k):
    if k<3 or k>n+1:return 0
    return prod(2**n-2**j for j in range(k-1))*(2**(k-1)-k)//factorial(k)

data=json.loads(Path('zero.json').read_text())
sweeps=[compile_tour(3,1,[j+2 for j in range(6) if i>>j&1]) for i in range(64)]
ink='#132f40'
teal='#007568'
rust='#b03b1f'
parts=['<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1020 540" width="1020" height="540" role="img" aria-label="Four-bit panels by size with counts requiring two extra turns">',
       '<rect width="1020" height="540" fill="#faf9f3"/>']
def label(x,y,t,size=18,color=ink,align='start',face='sans-serif'):
    parts.append(f'<text x="{x}" y="{y}" font-family="{face}" text-anchor="{align}" font-size="{size}" fill="{color}">{t}</text>')
def rect(x,y,w,h,col):
    parts.append(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" fill="{col}"/>')
label(45,42,'ZERO EXTRA AXES     /     EXACT CENSUS     /     n = 4',15,teal)
label(42,90,'Which panels cost two more turns?',44,face='serif')
label(45,129,'All 32,767 nonempty subsets of 15 masks. The fixed sensor belongs to the subset.',19)
for j in range(4):
    y=425-72*j
    rect(98,y,862,1,'#c8d0cb')
    label(84,y+6,str(j*2000),15,align='end')
for k in range(1,16):
    x=126+57*(k-1)
    bad=penalty(4,k)
    good=comb(15,k)-bad
    rect(x-19,425-.036*good,38,.036*good,teal)
    if bad:
        rect(x-19,425-.036*(good+bad),38,.036*bad,rust)
        label(x,414-.036*(good+bad),f'{bad:,}',17,rust,'middle')
    label(x,451,str(k),16,align='middle')
label(527,481,'Number of distinct masks, including the sensor',17,align='middle')
rect(138,503,18,18,teal)
label(168,518,'30,464 at the base cost',17)
rect(520,503,18,18,rust)
label(550,518,'2,303 with one odd dependency',17)
parts.append('</svg>')
svg='\n'.join(parts)
Path('zero.svg').write_text(svg+'\n')
Path('zero.html').write_text("""<!doctype html><html lang="en"><meta charset=utf-8><meta name=viewport content="width=device-width,initial-scale=1">
<title>Closing the panel · arithmetic field</title>
<style>
body{max-width:1050px;padding:0 4vw;margin:3vw auto;background:#faf9f3;color:#132f40;font:17px/1.55 system-ui}
h1,h2{font:normal clamp(32px,5vw,60px)/1.1 Georgia;margin:12px 0}h2{font-size:29px}
section{border-top:1px solid #94aaa8;padding:18px 0}small,strong{color:#007568}
button,select{font:inherit;padding:6px 10px;border:1px solid #53716d;color:inherit;background:white;cursor:pointer;border-radius:5px;max-width:100%;margin:4px 3px 4px 0}
[aria-pressed=true]{background:#007568;color:white}#price{font:bold 26px Georgia;margin:18px 0}output{display:block;background:#e0eee8;padding:14px}#route{display:flex;flex-wrap:wrap;gap:4px;margin:10px 0}#route button{min-width:44px}#route .here{background:#132f40;color:white}
svg{width:100%;height:auto}input{vertical-align:middle;width:min(100%,440px)}code{overflow-wrap:anywhere}
</style>
<small>ARITHMETIC FIELD &nbsp; / &nbsp; 04</small>
<h1>How many turns to come home?</h1>
<p>Choose a panel of binary questions. Each uses one fixed sensor. Every two-turn move changes the question while clearing the dual half. The last move restores the starting state.</p>
<section><label>Panel <select id=sample><option value=free>Build a three-bit panel</option><option value=RankTwo>Smallest obstruction</option><option value=Plane>All seven masks</option><option value=Dense>All fifteen masks</option><option value=Historical>Historical · 313</option><option value=Dyadic>Historical · 2 over K</option></select></label>
<div id=editor>Sensor 1 is fixed. Toggle the other masks.<br><span id=choices></span></div>
<div id=price aria-live=polite></div><p id=reason></p>
<label>Input <select id=state></select></label> <button id=reset>Return to start</button>
<div id=route></div><label>Turn <input type=range min=0 value=0 id=step></label>
<output id=live></output>
<p>Mask numbers use low-bit-first coordinates. The repeated final sensor marks restoration. Only even slots are clean read boundaries in the schedule. The two historical tours here are freely reordered. The separate fault study uses the earlier fixed orders.</p></section>
<section><h2>The exact exception</h2>
<p>A panel pays two extra turns precisely when it has one nonempty subset with XOR zero and that subset has odd size. For a single mask the cost is zero. In the chart, labels count the exceptions at each size.</p>
PLATE</section>
<script>
const presets=PRESETS, sweeps=SWEEPS, $=id=>document.getElementById(id);
let mask=3,p;
const dot=(x,y)=>(x&y).toString(2).split('1').length%2===0?1:0;
function go(t){
 $('step').value=t;let x=0,y=+$('state').value;
 for(let i=0;i<t;i++){
   let [u,v]=p.ops[i>>1];if(!(i%2))v=0;
   if(dot(u,y)^dot(v,x)){x^=u;y^=v}
 }
 const j=t>>1;
 [...$('route').children].forEach((e,i)=>e.className=i==j?'here':'');
 $('live').textContent='Turn '+t+' / '+p.turns+' · dual '+x+' · prepared '+y+' · '+(t%2?'between reads':t==p.turns?'restored':'sensor returns '+dot(p.sensor,y)+' for mask '+p.masks[j]);
 return [x,y]
}
function render(){
 const key=$('sample').value;
 p=key=='free'?sweeps[mask]:presets[key];
 $('editor').hidden=key!='free';
 $('choices').replaceChildren();
 for(let i=0;i<6;i++){
   const b=document.createElement('button');b.textContent=i+2;b.setAttribute('aria-pressed',!!(mask>>i&1));b.onclick=()=>{mask^=1<<i;render()};$('choices').append(b)
 }
 const k=new Set(p.masks).size;
 const extra=p.turns>2*k;
 $('price').textContent=p.turns+' turns · '+k+' distinct masks · nullity '+p.nullity;
 $('price').style.color=extra?'#b03b1f':'#007568';
 $('reason').textContent=extra?'One odd dependency forces an extra visit. The compiler returns to the sensor inside the route.':k==1?'The sensor already asks the required question.':'The lower bound is attained. Each distinct change costs exactly two turns.';
 $('route').replaceChildren();
 p.masks.forEach((r,i)=>{let b=document.createElement('button');b.textContent=r;b.title='Go to boundary '+i;b.onclick=()=>go(2*i);$('route').append(b)});
 $('state').innerHTML=Array.from({length:1<<p.n},(_,i)=>'<option>'+i+'</option>').join('');
 $('state').value=1;$('step').max=p.turns;go(0);
}
$('sample').onchange=render;$('step').oninput=()=>go(+$('step').value);$('state').onchange=$('step').oninput;$('reset').onclick=()=>go(0);
render()
</script></html>""".replace('PLATE',svg).replace('PRESETS',json.dumps(data)).replace('SWEEPS',json.dumps(sweeps)))
