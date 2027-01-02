from pathlib import Path
from grid import bill
from interleave import bill as previous
s=['''<svg xmlns="http://www.w3.org/2000/svg" width="1100" height="535" viewBox="0 0 1100 535" role="img" aria-labelledby="title">
<title id="title">Observations for the full dimension penalty. Grid and previous upper bounds compared with a necessary lower bound.</title>
<style>text{font:16px Arial,sans-serif;fill:#173348}.h{font-weight:bold;font-size:20px}.tick{fill:#4a6374;font-size:14px}</style>
<rect width="1100" height="535" fill="#fbfaf5"/>
<text x="40" y="45" style="font-weight:bold;letter-spacing:2px;fill:#006859">OBELISK    /    ARITHMETIC FIELD     •     F18</text>
<text x="40" y="95" style="font-size:36px;font-weight:bold">How many observations force the full penalty?</text>
<text x="40" y="128">Each construction forces r − 1 extra turns. The shaded interval remains open at general odd rank.</text>
<path stroke="#b9cccf" d="M40 152H1055 M614 174V493"/>
<text class="h" x="40" y="192">A    Observations by odd rank</text>
<text class="h" x="652" y="192">B    One 14-read round</text>''']
for i in range(4):
    y=451-68*i
    s.append(f'<path d="M98 {y}H565" stroke="#c8d7d5"/><text class="tick" x="89" y="{y+5}" text-anchor="end">{2000*i:,}</text>')
for k in range(0,101,20):
    s.append(f'<text class="tick" text-anchor="middle" x="{98+4.67*k}" y="475">{2*k+1}</text>')
def line(fn,rev=False):
    return ' '.join(f'{98+4.67*k:.2f},{451-.034*fn(k):.2f}' for k in (range(100,0,-1) if rev else range(1,101)))
def top(k):return bill(k)['observations']
def bottom(k):return (5*k+3)//2
s.append(f'<polygon fill="#d8eae3" points="{line(top)} {line(bottom,True)}"/>')
for fn,color in [(lambda k:previous(k)['observations'],'#9c4623'),(top,'#006859'),(bottom,'#173348')]:
    s.append(f'<polyline points="{line(fn)}" stroke="{color}" fill="none" stroke-width="3"/>')
s.append('''<text x="372" y="254" style="fill:#9c4623;font-weight:bold">Earlier   6,337</text>
<text x="408" y="360" style="fill:#006859;font-weight:bold">Grid   2,346</text>
<text x="416" y="428" style="font-weight:bold">Necessary   251</text>
<text x="330" y="505" text-anchor="middle">Rank r</text>''')
for i in range(14):
    x=652+28*i
    color='#173348' if i<2 else '#9c4623' if i<5 else '#006859'
    s.append(f'<rect x="{x}" y="225" width="25" height="38" rx="3" fill="{color}"/><text text-anchor="middle" x="{x+12}" y="250" style="fill:white;font-size:14px">{i+1}</text>')
for i,(label,detail) in enumerate([('Commit on two reads','Choose both directions before seeing the test.'),('Test on three reads','A late choice can expose a singular pair.'),('Refresh on nine reads','Protect one input through all later changes.')]):
    s.append(f'<text x="652" y="{307+73*i}" class="h">{label}</text><text x="652" y="{331+73*i}">{detail}</text>')
svg=''.join(s)+'</svg>'
Path('grid.svg').write_text(svg+'\n')
Path('grid.html').write_text('''<!doctype html><html lang="en"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>F18 observation bounds</title>
<style>
*{box-sizing:border-box}body{background:#fbfaf5;color:#173348;margin:0 auto;padding:3vw;max-width:1150px;font:17px/1.45 system-ui}svg{width:100%;height:auto}h1{font-size:clamp(24px,4vw,40px);line-height:1.15}section{border-top:1px solid #98b5b2;padding:18px 0}input,button,select{border-radius:6px;border:1px solid #537078;background:white;color:inherit;padding:8px;font:inherit;max-width:100%}button{cursor:pointer;margin:2px}button[aria-pressed=true]{color:white;background:#006859}.cards{display:grid;grid-template-columns:repeat(auto-fit,minmax(175px,1fr));gap:10px;margin:16px 0}.cards div{padding:12px;border-left:4px solid #006859;background:#e3efe9}strong{display:block;font-size:25px}#track{display:flex;height:26px;margin:12px 0}#track i{border-right:1px solid white}small{color:#42586a}#msg{color:#973917}summary{cursor:pointer} @media(max-width:600px){svg{display:none}}
</style><main><h1>Full width penalty at odd rank</h1>
<p>The grid forces a gap of 2k turns between width 2k + 1 and saturation. Compare its length with a necessary bound. Only k = 1 has a certified minimum here.</p>
<section><label>Rank parameter k <input type="number" min="1" max="1000000" id="k" value="100"></label>
<button onclick="setK(1)">Exact case</button><button onclick="setK(100)">Rank 201</button>
<p id="msg" role="alert"></p><div id="summary" aria-live="polite"></div><div class="cards" id="cards"></div></section>
<section><h2>Where the reads go</h2><p>Each block opens with m hidden directions. Each round retains one additional error. Select a block to see the cost.</p>
<div id="blocks"></div><div id="track"></div><div id="detail" aria-live="polite"></div></section>
<section><h2>Can the wide controller pass?</h2>
<p>In one grid row the base test forces dv = 0. Set the remaining three pairs of evaluations. A cell passes if G = U S. The checksum asks whether the same identity reverses on the sum when U is active.</p>
<label><input id="u" type="checkbox" checked> U active</label> <button onclick="reset()">Pass the cells</button>
<div id="bits"></div><p id="test" aria-live="polite"></p><small>With U inactive, this row can pass. The special test and the sum of the d rows prevent turning every row off.</small></section>
'''+svg+'''<p>All counts use ordered clean reads and pointwise closure. The chart ends at rank 201. The calculator includes the final observed label and excludes the implicit return.</p></main>
<script>
const $=id=>document.getElementById(id), fmt=n=>n.toLocaleString('en-US')
let blocks=[]
function setK(k){$('k').value=k;calc()}
function calc(){
let k=$('k').valueAsNumber,ok=Number.isInteger(k)&&k>0&&k<=1e6
$('msg').textContent=ok?'':'Enter a whole number from 1 to 1,000,000.'
for(let id of ['summary','cards','blocks','detail','track'])$(id).replaceChildren()
if(!ok)return
let m=k,n=1
blocks=[]
while(m>=10){
let j=Math.ceil(Math.sqrt(m-1)),l=Math.ceil((m-1)/j),r=1+Math.floor((m-l-j-4)/2)
blocks.push([m,r,m+1,14*r,2*m-1,l,j]);n+=3*m+14*r;m-=r}
let t=3*m*(m+1)/2+4*m+1
blocks.push([m,m,0,t,0,0,0]);n+=t-1
$('summary').textContent='Rank '+fmt(2*k+1)+' · Grid turns from '+fmt(2*n+2)+' to '+fmt(2*n+2+2*k)+' · Increase '+fmt(2*k)
let a=[['Necessary',k==1?5:Math.ceil((5*k+2)/2)],['Grid schedule',n],['Best shown',Math.min(n,k==1?5:k*(3*k+4)+1)]]
$('cards').innerHTML=a.map(([l,v])=>'<div>'+l+'<strong>'+fmt(v)+'</strong></div>').join('')
blocks.forEach((x,i)=>{let el=document.createElement('button');el.textContent=x[5]?'Block '+(i+1):'Tail';el.onclick=()=>show(i);$('blocks').append(el)})
show(0);return n
}
function show(i){
let [m,r,a,b,c,l,j]=blocks[i]
Array.from($('blocks').children).forEach((el,k)=>el.setAttribute('aria-pressed',i===k))
$('track').innerHTML=[a,b,c].map((v,k)=>'<i style="flex:'+v+';background:'+['#173348','#9c4623','#006859'][k]+'"></i>').join('')
$('detail').textContent=l?fmt(m)+' axes · '+l+' × '+j+' grid · '+fmt(a)+' load + '+fmt(r)+' × 14 rounds + '+fmt(c)+' clear = '+fmt(a+b+c):r+' individual rounds plus final observation · '+b+' reads'
}
for(let i=0;i<3;i++)$('bits').innerHTML+='<p>Cell '+(i+1)+' <label><input type="checkbox" id="g'+i+'"> G</label> <label><input type="checkbox" id="s'+i+'"> S</label> <span id="o'+i+'"></span></p>'
function reset(){for(let el of $('bits').querySelectorAll('input'))el.checked=false;test()}
function test(){let u=+$('u').checked,sum=u,fail=0
for(let i=0;i<3;i++){let miss=+$('g'+i).checked^(u&+$('s'+i).checked);sum^=miss;fail+=miss;$('o'+i).textContent=miss?'Fails':'Passes'}
$('test').textContent='Checksum '+(sum?'fails':'passes')+' · '+(fail+sum)+' failed tests out of four.';return fail+sum}
$('bits').onchange=$('u').onchange=test;$('k').oninput=calc;calc();test()
</script></html>''')
