"""Offline observation bounds and local proof calculator."""
from pathlib import Path
from reach_game import price
from grid import bill
svg=['''<svg xmlns="http://www.w3.org/2000/svg" width="1120" height="565" viewBox="0 0 1120 565" role="img" aria-labelledby="rtitle">
<title id="rtitle">Observed costs through rank 1001 and a five-read round. The unrestricted minimum is open.</title>
<style>text{font:16px Arial,sans-serif;fill:#18384a}.key{font-weight:bold;font-size:19px}.tick{font-size:14px;fill:#436173}</style>
<rect width="1120" height="565" fill="#fafaf6"/>
<text x="42" y="45" style="font-weight:bold;letter-spacing:2px;fill:#076c65">OBELISK     /     ARITHMETIC FIELD     •     F18</text>
<text x="42" y="96" style="font-weight:bold;font-size:36px">One protected input cuts the cost of a return</text>
<text x="42" y="132">At rank 1,001 both menus force 1,000 extra turns. The shorter schedule uses 5,072 observations.</text>
<path stroke="#b0c5c6" d="M42 159H1078 M650 180V521"/>
<text class="key" x="42" y="201">A    Observations for the full penalty</text>
<text class="key" x="684" y="201">B    The short round</text>''']
for i in range(5):
    y=474-i*58
    svg.append(f'<path d="M106 {y}H605" stroke="#cedcda"/><text x="97" y="{y+4}" text-anchor="end" class="tick">{2750*i:,}</text>')
for k in range(0,501,100):
    svg.append(f'<text x="{105+k}" y="496" text-anchor="middle" class="tick">{2*k+1:,}</text>')
def points(f,back=False):
    return ' '.join(f'{105+k},{474-232*f(k)/11000:.2f}' for k in (range(500,0,-1) if back else range(1,501)))
def upper(k):return price(k)['observations']
def lower(k):return 3*k+1
svg.append(f'<polygon fill="#d8ece3" points="{points(upper)} {points(lower,True)}"/>')
for fn,color in [(lambda k:bill(k)['observations'],'#a44822'),(upper,'#076c65'),(lower,'#18384a')]:
    svg.append(f'<polyline fill="none" stroke="{color}" stroke-width="3" points="{points(fn)}"/>')
svg.append('''<text x="472" y="261" style="fill:#a44822;font-weight:bold">Grid   10,667</text>
<text x="368" y="357" style="fill:#076c65;font-weight:bold">Short schedule   5,072</text>
<text x="358" y="424" style="font-weight:bold">Lower bound   1,501</text>
<text x="200" y="534">Odd rank r   ·   Shading shows the open gap</text>''')
for i,label in enumerate(['b + y','a','d','d + R','C + R']):
    c='#18384a' if i<2 else '#076c65'
    x=684+78*i
    svg.append(f'<rect x="{x}" y="244" width="73" height="49" rx="4" fill="{c}"/><text x="{x+36}" y="275" style="fill:white;font-weight:bold" text-anchor="middle">{label}</text>')
svg.append('''<text x="684" y="323" class="key">1–2    Commit</text>
<text x="684" y="348">Two moves share one visible direction.</text>
<text x="684" y="393" class="key">3–5    Learn the test and return</text>
<text x="684" y="418">Fix one input and keep a slot for the next round.</text>
<text x="684" y="463" class="key">At the block boundary</text>
<text x="684" y="488">Clear in chronological order in m + 3 reads.</text>
<text x="684" y="525" class="tick">Edges shown for a cell or checksum. C = b + y + a.</text></svg>''')
plate=''.join(svg)
Path('reach.svg').write_text(plate+'\n')
Path('reach.html').write_text('''<!doctype html><html lang="en"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Reachable F18 frames</title>
<style>
*{box-sizing:border-box}body{font:17px/1.5 system-ui;background:#fafaf6;color:#18384a;max-width:1150px;margin:auto;padding:3vw}svg{width:100%;height:auto}h1{font-size:clamp(24px,4vw,40px);line-height:1.15}
section{border-top:1px solid #adbebd;padding:1em 0}input,button{max-width:100%;font:inherit;background:white;border:1px solid #8ba3a4;padding:6px;border-radius:5px;color:inherit}
button{cursor:pointer;margin:3px}button[aria-pressed=true]{background:#076c65;color:white}#cards{display:grid;grid-template-columns:repeat(auto-fit,minmax(168px,1fr));gap:10px;margin:16px auto}#cards div{border-left:4px solid #076c65;background:#e1efe9;padding:12px}strong{display:block;font-size:24px}
#status,#cuts{padding:10px;background:#e1efe9;margin:14px auto}#status[data-bad=true]{background:#f6e4db}#err{color:#a44822}label{margin-right:15px;display:inline-block}input[type=checkbox]{width:18px;height:18px} @media(max-width:640px){svg{display:none}}
</style><main><h1>How many reads force the full width penalty?</h1>
<p>At odd rank r = 2k + 1 the short schedule forces 2k extra turns. Its leading term is 9k observations. Every public menu needs at least 3k + 1. Only k = 1 has a certified minimum here.</p>
<section><label>k <input id="k" type="number" min="1" max="1000000" value="100"></label>
<button onclick="setK(1)">Exact case</button><button onclick="setK(500)">Rank 1,001</button>
<div id="err" role="alert"></div><div id="cards"></div><div id="details" aria-live="polite"></div></section>
<section><h2>Explore the schedule</h2><p>Each round protects one input. A sixth read is used when the short signal cannot encode the old-row test. Select a block to see its bill.</p>
<div id="blocks"></div><div id="cuts"></div></section>
<section><h2>Try the three return edges</h2>
<p>U and Rw are the two evaluations of the committed direction. X is the adjusted bit on the tested input. Toggle the adjustment to see whether an intermediate frame becomes singular.</p>
<label><input id="u" type="checkbox" checked> U</label><label><input id="r" type="checkbox" checked> Rw</label><label><input id="x" type="checkbox"> X</label>
<label><input id="repair" type="checkbox" checked> Apply adjustment</label>
<div id="status" aria-live="polite"></div><p>The small policy excludes U = X = 1 with Rw = 0 by its choice of grid cell. The other seven triples must all pass.</p></section>
'''+plate+'''<p>The chart uses the upper schedule and the unrestricted lower bound. Counts include the final observed label. The implicit home edge is charged in turns.</p></main>
<script>
const $=x=>document.getElementById(x),fmt=x=>x.toLocaleString('en-US')
let blocks=[]
function setK(k){$('k').value=k;calc()}
function fits(m,i){
 let v=m-2*i+(i?1:0);if(v>=110)return true
 let a=BigInt(v),n=BigInt(m)
 return n*(n+1n)/2n*(i?1n+a+a*(a-1n)/2n+a*(a-1n)*(a-2n)/6n:1n)<=(1n<<(a-4n))
}
function calc(){
 let k=$('k').valueAsNumber,ok=Number.isInteger(k)&&k>=1&&k<=1000000
 for(let key of ['cards','blocks','details','cuts'])$(key).replaceChildren()
 $('err').textContent=ok?'':'Choose a whole number from 1 through 1,000,000.'
 if(!ok)return
 blocks=[];let m=k,n=0
 while(m>=10){
 let j=Math.ceil(Math.sqrt(m-1)),l=Math.ceil((m-1)/j),rounds=1+Math.floor((m-j-l-4)/2)
 let a=1,c=rounds;while(a<c){let t=(a+c)>>1;if(fits(m,t))a=t+1;else c=t}
 let cost=2*m+4+6*rounds-a; n+=cost;blocks.push([m,a,rounds-a,cost]);m-=rounds}
 let tail=m*(m+1)+5*m+1;n+=tail;blocks.push([m,0,0,tail])
 let data=[['Odd rank',2*k+1],['Necessary',k===1?5:3*k+1],['Short schedule',n],['Extra turns',2*k]]
 $('cards').innerHTML=data.map(([t,v])=>'<div>'+t+'<strong>'+fmt(v)+'</strong></div>').join('')
 $('details').textContent=(k===1?'The separate five-read witness is optimal. ':'')+'Short schedule turns from '+fmt(2*n+2)+' at minimum width to '+fmt(2*n+2+2*k)+' at saturation.'
 blocks.forEach((b,i)=>{let el=document.createElement('button');el.textContent=b[1]?'Block '+(i+1):'Tail';el.onclick=()=>show(i);$('blocks').append(el)})
 show(0);return n
}
function show(i){let [m,a,b,c]=blocks[i]
 Array.from($('blocks').children).forEach((el,k)=>el.setAttribute('aria-pressed',i===k))
 $('cuts').textContent=a?fmt(m+1)+' load + '+fmt(a)+' × 5 + '+fmt(b)+' × 6 + '+fmt(m+3)+' clear = '+fmt(c):m+' individual rounds and the last observation · '+fmt(c)+' reads'}
function test(){
 let [u,r,x,on]=['u','r','x','repair'].map(t=>+$(t).checked),b=on*((u|r)^(u&x))
 let f=u&(1^x^b),g=r^(x&u)^(b&r)
 $('status').dataset.bad=!!(f||g)
 $('status').textContent='Adjustment bit '+b+' · '+(u&&x&&!r?'Excluded by the selector':f?'First cut singular':g?'Second cut singular':'Both cuts invertible')
 return f||g
}
for(let e of document.querySelectorAll('input[type=checkbox]'))e.onchange=test
$('k').oninput=calc;calc();test()
</script></html>''')
