"""Standalone vector plate and responsive integer calculator."""
from pathlib import Path
from late import bill
from math import log10
out=['''<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1120 518" role="img" aria-labelledby="tt">
<title id="tt">Late selection saves a leading half observation per unit k. Adaptive intersections fund the extra row support.</title>
<style>text{font:17px system-ui;fill:#123549}.m{font-size:14px}.big{font-size:32px;font-weight:680}.h{font-size:20px;font-weight:bold}.teal{fill:#006e63;font-weight:bold}.rust{fill:#a04221;font-weight:bold}</style>
<rect width="1120" height="518" fill="#fafaf5"/>
<text x="40" y="43" class="teal">OBELISK    /    F18     •     ODD RANK</text>
<text x="40" y="91" class="big">One sweep clears the old load and places the next</text>
<path stroke="#adbfbd" d="M40 117H1080 M632 143V473"/>
<text x="40" y="160" class="h">A    Sufficient observations divided by k</text>
<text x="668" y="160" class="h">B    Where the leading cost goes</text>''']
for j in range(6):
    y=418-40*j
    out.append(f'<path d="M96 {y}H596" stroke="#d9e1de"/><text x="84" y="{y+5}" text-anchor="end">{8.5+.2*j:.1f}</text>')
for j in range(5):
    x=96+125*j
    out.append(f'<text x="{x}" y="449" text-anchor="middle">10<tspan dy="-6" font-size="13">{4+2*j}</tspan></text>')
samples=[bill(round(10**(4+i/32))) for i in range(257)]
for key,color in [('previous','#a04221'),('observations','#006e63')]:
    pts=' '.join(f"{96+500*i/256:.2f},{418-200*(p[key]/p['k']-8.5):.2f}" for i,p in enumerate(samples))
    out.append(f'<polyline points="{pts}" stroke="{color}" stroke-width="4" fill="none"/>')
out.append('''<text x="336" y="303" class="rust">Earlier schedule → 9</text>
<text x="336" y="396" class="teal">Late selection → 8.5</text>
<text x="96" y="486" class="m">k on a log scale   ·   Rank r = 2k + 1</text>
<text x="669" y="219">First block</text>
<text x="1060" y="219" text-anchor="end" class="h">4.5k</text>
<rect x="670" y="239" width="390" height="36" fill="#006e63"/>
<text x="669" y="307">All later stages</text>
<text x="1060" y="307" text-anchor="end" class="h">4k</text>
<rect x="670" y="327" width="346.67" height="36" fill="#408d99"/>
<text x="670" y="408">Each group protects about k/2 inputs.</text>
<text x="670" y="441" class="m">Leading terms only. The finite bill includes the</text>
<text x="670" y="463" class="m">reserve rows, marker costs and the final reset.</text></svg>''')
plate=''.join(out)
Path('late.svg').write_text(plate+'\n')
html='''<!doctype html><html lang="en"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Late selection • F18</title>
<style>
*{box-sizing:border-box}body{font:16px/1.55 system-ui;background:#fafaf5;color:#123549;max-width:1150px;padding:3vw;margin:auto}
h1{font-size:clamp(28px,4vw,48px);line-height:1.06;margin:14px 0}h2{line-height:1.14;font-size:23px}header{font-weight:700;letter-spacing:2px;color:#006e63}
section{border-top:1px solid #bacbc7;padding:10px 0 16px}button,input{max-width:100%;font:inherit;color:inherit;border:1px solid #77938e;border-radius:6px;padding:5px;background:white}button{cursor:pointer;margin:2px 5px 2px 0}button[aria-pressed=true]{background:#006e63;color:white}label{display:inline-block;margin:4px 12px 4px 0}
#cards{display:grid;grid-template-columns:repeat(auto-fit,minmax(190px,1fr));gap:10px;margin:18px 0}
#cards div,#detail,#potential{padding:13px;background:#e1efe8;overflow-wrap:anywhere;border-left:4px solid #006e63}strong{display:block;font-size:21px}#detail{margin-top:12px}#err{color:#a04221}svg{width:100%;height:auto} @media(max-width:680px){svg{display:none}}
</style><main><header>OBELISK   /   F18</header><h1>Loading before the test rows are known</h1>
<p>At rank 2k + 1 the new schedule forces 2k extra turns. Its leading cost is 8.5k observations. This is a sufficient count. The unrestricted minimum is open.</p>
<section><h2>Exact observation bill</h2>
<label>k <input id="k" type="number" min="1" max="1000000000000" value="1000000"></label>
<button onclick="setK(100)">100</button><button onclick="setK(1000)">1,000</button><button onclick="setK(1000000)">1 million</button>
<div id="err" role="alert"></div><div id="cards"></div><div id="report" aria-live="polite"></div>
<h2>Follow the sweeps</h2><p>Choose a stage to see what the narrow controller stores and how many observations it spends. The calculator picks the cheapest proved stopping point, including an immediate reset to the earlier schedule.</p>
<div id="stages"></div><div id="detail"></div></section>
<section><h2>Why an extra row can be affordable</h2><p>Let c count test rows already in the loaded space. A step can lose two dimensions to the protected input and its inverse error. When c is small, each new working row also replenishes that overlap. Explore the worst allowed change.</p>
<label>Initial overlap c <input id="c" type="range" min="0" max="24" value="5"></label>
<label>Number of test rows <select id="mode"><option value="2">Two</option><option value="1">One</option></select></label>
<p id="potential" aria-live="polite"></p><p>The illustration uses a threshold of 12. The theorem chooses it from k. The final sweep pays for the support left after all steps.</p></section>
'''+plate+'''<p>Setup of a universal table may take exponential time. All counts are for prescribed F18 observations and turns. There is no time or hardware comparison here.</p></main>
<script>
const $=x=>document.getElementById(x),fmt=x=>x.toLocaleString('en-US')
function batch(m){let j=Math.ceil(Math.sqrt(m-1)),l=Math.ceil((m-1)/j);return 1+Math.floor((m-j-l-4)/2)}
function fast(m,i){
 let v=m-2*i+(i?1:0);if(v>=220)return true
 let a=BigInt(v),n=BigInt(m)
 return n*(n+1n)/2n*(i?1n+a+a*(a-1n)/2n+a*(a-1n)*(a-2n)/6n:1n)<=(1n<<(a-4n))
}
function first(m){
 let t=batch(m),lo=1,hi=t
 while(lo<hi){let j=Math.floor((hi+lo)/2);if(fast(m,j))lo=j+1;else hi=j}
 return 2*m+3+6*t-lo
}
function prior(m){
 let n=1
 while(m>=10){n+=first(m);m-=batch(m)}
 return n+m*(m+1)+5*m
}
let stages=[]
function setK(k){$('k').value=k;calc()}
function calc(){
 let k=$('k').valueAsNumber
 for(let id of ['cards','stages','report','detail','err'])$(id).replaceChildren()
 if(!(Number.isInteger(k)&&k>=1&&k<=1e12)){$('err').textContent='Choose a whole number from 1 to 1 trillion.';return}
 let base=prior(k),best=base,l=k>=10?batch(k):0,s=k-l,r=Math.ceil(Math.sqrt(k)),h=(64n*BigInt(k)**2n).toString(2).length,reserve=x=>5*Math.ceil(Math.sqrt(Math.min(k,2*x)))+h+12
 let seq=[],tail=k
 stages=[]
 if(l&&s>=reserve(s)){
  let spent=first(k)
  seq.push([k,l,k,spent])
  while(s>=reserve(s)){
   let j=1+Math.floor((s-reserve(s))/2)
   let cap=Math.min(k,s+j+(seq.length===1?Math.max(0,h-(k-2*l)):h)),cost=5*j+cap+3
   seq.push([s,j,cap,cost]);spent+=cost;s-=j
   if(spent+prior(s)<best){tail=s;best=spent+prior(s);stages=seq.slice()}
  }
 }
 stages.push([tail,0,0,prior(tail)])
 $('cards').innerHTML=[['Earlier',base],['New bill',best],['Saved',base-best],['Reads per k',(best/k).toFixed(5)]].map(([t,x])=>'<div>'+t+'<strong>'+fmt(x)+'</strong></div>').join('')
 $('report').textContent='Rank '+fmt(2*k+1)+' · narrow '+fmt(2*best+2)+' turns · wide '+fmt(2*best+2+2*k)+' turns.'
 stages.forEach(([a,j],i)=>{let b=document.createElement('button');b.textContent=j?'Stage '+(i+1):'Reset and finish';b.onclick=()=>show(i);$('stages').append(b)})
 show(0);return best
}
function show(i){
 let [s,j,c,cost]=stages[i]
 Array.from($('stages').children).forEach((el,t)=>el.setAttribute('aria-pressed',t===i))
 $('detail').textContent=j?'Start with '+fmt(s)+' loaded rows. Protect '+fmt(j)+' inputs and sweep '+fmt(c)+' slots. Total '+fmt(cost)+' observations.':'The earlier construction completes the last '+fmt(s)+' acquisitions in '+fmt(cost)+' observations, including the final label.'
}
function potential(){
 let c=+$('c').value, r=+$('mode').value+ +(c<12), d=c+r-2, growth=r-1,charge=growth-Math.min(12,d)+Math.min(12,c)
 $('potential').textContent='c = '+c+' → '+d+'. New independent rows '+r+'. Support grows by '+growth+'. After crediting overlap, the charge is '+charge+'.'
 return charge
}
$('k').oninput=calc;$('c').oninput=$('mode').oninput=potential;calc();potential()
</script></html>'''
Path('late.html').write_text(html+'\n')
