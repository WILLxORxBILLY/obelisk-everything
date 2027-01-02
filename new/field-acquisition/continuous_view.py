from pathlib import Path
plate=['''<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1080 496" role="img" aria-labelledby="t">
<title id="t">Four paired returns. A consecutive order costs zero extra turns, and opening all four at once costs six. At k=100 a full penalty at 302 reads needs at least 50 even insertions.</title>
<rect width="1080" height="496" fill="#faf9f4"/>
<style>text{fill:#193349;font:16px system-ui,sans-serif}.a{font-size:30px;font-weight:700}.b{font-size:19px;font-weight:700}.g{fill:#006c62;font-weight:700}.r{fill:#a14023;font-weight:700}.s{font-size:14px}</style>
<text x="38" y="42" class="g">OBELISK   /   F18      •      CONTINUOUS REPAIR</text>
<text x="38" y="87" class="a">Order controls repair cost. Disclosure controls the gap.</text>
<path d="M38 112H1042 M552 135V460" stroke="#abb8be"/>
<text x="38" y="151" class="b">A    Same paired rows, different cuts</text>
<text x="588" y="151" class="b">B    Independent even insertions required</text>
<text x="38" y="179">Open pairs by cut   ·   k = 4   ·   fixed load</text>
<text x="588" y="179">Compulsory price   ·   k = 100   ·   full gap</text>''']
for i in range(5):
    y=383-40*i
    plate.append(f'<path d="M73 {y}H495" stroke="#d2dadd"/><text x="48" y="{y+6}">{i}</text>')
for i in range(9):
    plate.append(f'<text x="{73+i*52}" y="406" text-anchor="middle">{i}</text>')
for points,color in [([0,1,2,3,4,3,2,1,0],'#a14023'),([0,1,0,1,0,1,0,1,0],'#006c62')]:
    pairs=[(73+i*52,383-y*40) for i,y in enumerate(points)]
    line=' '.join(f'{x},{y}' for x,y in pairs)
    plate.append(f'<polyline fill="none" stroke="{color}" stroke-width="3.5" points="{line}"/>')
    for x,y in pairs:plate.append(f'<circle cx="{x}" cy="{y}" r="4.5" fill="{color}"/>')
for i in range(6):
    y=383-32*i
    plate.append(f'<path d="M630 {y}H1028" stroke="#d2dadd"/><text x="596" y="{y+5}">{10*i}</text>')
for m in (302,326,350,374,400):
    x=635+(m-302)*3.93
    plate.append(f'<text x="{x}" y="406" text-anchor="middle">{m}</text>')
points=[]
for m in range(302,402):
    x=635+(m-302)*3.93
    y=383-3.2*((402-m)//2)
    if points:points.append((x,points[-1][1]))
    points.append((x,y))
line=' '.join(f'{x:.2f},{y:.2f}' for x,y in points)
plate.append(f'<polyline fill="none" stroke="#35589a" stroke-width="3" points="{line}"/>')
plate.append('''<text x="49" y="443" class="g">Paired   +0 turns</text><text x="262" y="443" class="r">All open   +6 turns</text>
<text x="49" y="468" class="s">Worst placement after full disclosure of the return</text>
<text x="594" y="443" class="b">Scheduled observations M</text>
<text x="594" y="468" class="s">Lower bound only   ·   2E + M ≥ 401</text></svg>''')
Path('continuous.svg').write_text('\n'.join(plate))
Path('continuous.html').write_text('''<!doctype html><html lang="en"><meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1"><title>F18 · Continuous returns</title>
<style>
*{box-sizing:border-box}body{background:#faf9f4;color:#193349;max-width:960px;margin:auto;padding:clamp(14px,4vw,40px);font:17px/1.55 system-ui,sans-serif}
h1{font-size:clamp(30px,5vw,48px);line-height:1.08;margin:.5em 0}h2{font-size:23px;line-height:1.2}b,small{color:#006c62}small{font-weight:700;letter-spacing:.09em}
button,input{font:inherit;accent-color:#006c62}button{background:white;border:1px solid #8097a2;border-radius:6px;padding:6px 12px;cursor:pointer;color:inherit;margin:3px}
button[aria-pressed=true]{background:#193349;color:white}button.sel{outline:3px solid #a14023}button:focus-visible{outline:3px dashed #3563af}
input{max-width:100%;vertical-align:middle}label{display:block;margin:14px 0;font-weight:600}
section{border-top:1px solid #aebbc0;margin-top:24px;padding:10px 0}output{display:block;background:#e0f1ec;padding:12px;border-left:4px solid #006c62;margin:14px 0;font-weight:650}
#bars{height:155px;display:flex;align-items:end;gap:2px;background:linear-gradient(transparent 49%,#d0d9db 50%,transparent 51%);border-bottom:1px solid #678}
#bars span{flex:1;background:#167b74}#bars span.hot{background:#b04725}
#edges button{min-width:44px;font-size:15px;padding:6px}#edges{padding:7px 0}
</style>
<small>OBELISK &nbsp; / &nbsp; F18 &nbsp; · &nbsp; CUT LAB</small>
<h1>What does an unfinished pair cost?</h1>
<p>Fix a narrow load on k old rows. Each pair contains Yᵢ and Uᵢ + Yᵢ. The home edge is the sum of the U rows. It covers one open pair at every cut. Each additional open pair at the peak costs two turns in the worst placement.</p>
<section><h2>1 &nbsp; Reorder the same return</h2>
<label>Pairs <input id="k" type="range" min="1" max="24" value="6"> <span id="n"></span></label>
<button id="close">Close each pair</button><button id="all">Open all first</button><button id="zig">Overlap two</button>
<p>Choose two tiles to swap. A prime marks the second edge of a pair. Dark tiles are before the cut.</p>
<div id="edges"></div>
<label>Cut <input id="cut" type="range" min="0"> <span id="pos"></span></label>
<div id="bars" role="img" aria-label="Open pairs by cut"></div>
<output id="price" aria-live="polite"></output>
<p>Setup and the final home movement are included. The controller learns the entire return after the fixed load. These prices do not force a width gap.</p></section>
<section><h2>2 &nbsp; Test a full-gap budget</h2>
<p>Separate game with arbitrary public menus and compulsory narrow price. A wide controller assigns one to each announced basis label. It adds a column when an even label kills all its current columns. Those labels are independent.</p>
<label>k <input type="range" min="1" max="1000" value="100" id="rank"> <span id="r"></span></label>
<label>Observations M <input type="range" min="302" max="401" value="302" id="m"> <span id="reads"></span></label>
<output id="need" aria-live="polite"></output>
<p>The inequality is necessary. Feasibility at the chosen budget is open in general. If every word admits a common hitting column, the full penalty is impossible for any M.</p>
</section>
<script>
const el=id=>document.getElementById(id)
let word=[],pick=-1
function order(mode){
 const k=+el('k').value,A=Array.from({length:k},(_,i)=>i+1)
 word=mode===0?A.flatMap(x=>[x,-x]):mode===1?A.concat(A.map(x=>-x)):[1,...A.slice(1).flatMap(x=>[x,1-x]),-k]
 pick=-1;el('cut').max=2*k;el('cut').value=k;draw()
}
function draw(){
 const k=word.length/2,c=+el('cut').value
 el('edges').replaceChildren();el('bars').replaceChildren()
 let seen=new Set(),o=[0]
 word.forEach((x,i)=>{
  const a=Math.abs(x),btn=document.createElement('button')
  if(seen.has(a))seen.delete(a);else seen.add(a)
  o.push(seen.size)
  btn.textContent=a+(x<0?'′':'');btn.setAttribute('aria-pressed',i<c)
  btn.setAttribute('aria-label','Edge '+(i+1)+' pair '+a+(x<0?' second':' first'))
  if(i===pick)btn.className='sel'
  btn.onclick=()=>{if(pick<0)pick=i;else{[word[pick],word[i]]=[word[i],word[pick]];pick=-1}draw();el('edges').children[i].focus()}
  el('edges').append(btn)
 })
 const peak=Math.max(...o),extra=2*(peak-1)
 o.forEach((x,i)=>{let bar=document.createElement('span');bar.style.height=(3+145*x/k)+'px';bar.title='Cut '+i+' · '+x+' open';if(i===c)bar.className='hot';el('bars').append(bar)})
 el('bars').setAttribute('aria-label','Open pairs at each cut '+o.join(', '))
 el('pos').textContent=c+' / '+word.length+' · '+o[c]+' open'
 el('n').textContent=k
 el('price').textContent='Peak '+peak+' open · '+extra+' extra turns · '+(3*k+1)+' observations · '+(6*k+4+extra)+' total turns'
 return peak
}
function budget(reset){
 const k=+el('rank').value,m=el('m')
 if(reset){m.min=3*k+2;m.max=4*k+1;m.value=m.min}
 el('r').textContent=k;el('reads').textContent=m.value
 const E=Math.ceil((4*k+1-m.value)/2)
 el('need').textContent='At least '+E+' independent even insertions on some switched play.'
 return E
}
el('k').oninput=()=>order(1);el('cut').oninput=draw
;['close','all','zig'].forEach((id,i)=>el(id).onclick=()=>order(i))
el('rank').oninput=()=>budget(true);el('m').oninput=()=>budget(false)
order(1);budget(true)
</script></html>''')
