"""Offline plate and interactive grid test. No network resources."""
from pathlib import Path
import json
data=json.loads(Path('overlap-pair.json').read_text())
hist=data['history']
hist=hist+[[hist[-1][0]+1,hist[-1][1]-2,hist[-1][2]]]
out=['''<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1060 490" role="img" aria-labelledby="title">
<title id="title">Six legal mixed rounds at k = 80. Required chart support grows by one each round and working space falls by two.</title>
<rect width="1060" height="490" fill="#fbfaf4"/>
<style>text{font:16px system-ui;fill:#1e3847}.big{font-size:30px;font-weight:650}.strong{font-size:19px;font-weight:bold}.fine{font-size:14px}.teal{fill:#006b62;font-weight:bold}.rust{fill:#9f441c;font-weight:bold}</style>
<text x="38" y="42" class="teal">OBELISK   /   F18      •      REACHABLE HISTORIES</text>
<text x="38" y="87" class="big">Constant overlap still costs one more row per round</text>
<path stroke="#91a3ae" d="M38 110H1022 M635 137V453"/>
<text x="40" y="151" class="strong">A    Dimensions along a legal path</text>
<text x="669" y="151" class="strong">B    Where the support grows</text>''']
for j in range(20,61,10):
    y=398-(j-20)*5
    out.append(f'<path d="M75 {y}H477" stroke="#d2dadd"/><text x="60" y="{y+5}" text-anchor="end">{j}</text>')
for i in range(7):out.append(f'<text x="{76+66*i}" y="425" text-anchor="middle">{i}</text>')
for j,color,title in [(0,'#006b62','Support'),(1,'#9f441c','Working'),(2,'#435c94','Overlap')]:
    path=' '.join(f'{76+i*66},{398-5*(r[j]-20)}' for i,r in enumerate(hist))
    out.append(f'<polyline fill="none" stroke="{color}" stroke-width="3" points="{path}"/>')
    for i,r in enumerate(hist):
        y=398-5*(r[j]-20)
        out.append(f'<circle cx="{76+i*66}" cy="{y}" r="{4 if i else 3}" fill="{color}"/>')
    out.append(f'<text x="488" y="{y+5}" style="fill:{color};font-weight:bold">{title} {hist[-1][j]}</text>')
out.append('''<text x="75" y="460" class="fine">Completed mixed rounds    ·    k = 80    ·    sampled prefix</text>
<text x="669" y="208">Two independent test rows enter.</text>
<text x="669" y="247">One input constraint removes a row.</text>
<text x="669" y="297" class="teal">51 + 2 × 6 − 6 = 57</text>
<path d="M670 324H1005" stroke="#91a3ae"/>
<text x="669" y="362">The inverse displacement removes</text>
<text x="669" y="388">a second working direction.</text>
<text x="669" y="433" class="rust">51 − 2 × 6 = 39</text></svg>''')
svg=''.join(out)
Path('overlap.svg').write_text(svg+'\n')
html='''<!doctype html><html lang="en"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Reachable overlaps</title>
<style>*{box-sizing:border-box}body{margin:auto;padding:1.2rem;max-width:1000px;font:17px/1.55 system-ui;color:#1e3847;background:#fbfaf4}svg{width:100%;height:auto}section{padding:1rem;background:white;border:1px solid #cedad6;border-radius:10px;margin:1rem 0}h1,h2{line-height:1.2}button{border:1px solid #648181;background:white;color:#143f46;padding:.6em;font:inherit;border-radius:.35em;margin:.15em;cursor:pointer}button[aria-pressed=true]{background:#006b62;color:white}input{vertical-align:middle;max-width:98%}#grid{display:grid;grid-template-columns:repeat(3,minmax(0,80px))}strong,output{color:#006b62;font-weight:bold}.fine{font-size:.9em}</style>
<main><h1>The overlap can stay fixed</h1><p>Follow a matched F18 prefix at k = 80. The opening protects 29 inputs. Six further rounds force six independent displacements. The sample uses smaller reserves than the uniform guarantee.</p>
'''+svg+'''<section><h2>Inspect a return</h2><label>Mixed rounds completed <input id="step" type="range" min="0" max="6" value="3"></label><p id="numbers" aria-live="polite"></p>
<p>The full sampled prefix uses 398 observations including its final sweep. Closing those frames costs 796 narrow and 866 wide turns including the observations. These are replay costs for this prefix.</p></section>
<section><h2>Test the affine obstruction</h2><p>Toggle the bits of a candidate correction matrix at zero. The grid has two rows and three columns. Any selected column must consist entirely of ones. The selected row must equal the input row.</p>
<div id="grid"></div><button id="zero">Clear all</button><button id="fill">Fill all</button>
<p id="reason" aria-live="polite"></p>
<p>Hidden dimension <input aria-label="Hidden dimension" id="dim" type="range" min="1" max="8" value="4"></p>
<output id="bound"></output><p class="fine">The threshold of three is sharp for the abstract grid rule. Other F18 menus may use different rules.</p></section></main>
<script>
const rows=DATA, $=x=>document.getElementById(x), bits=[1,0,0,0,0,0]
function draw(){
 let k=+$('step').value, [s,w,c]=rows[k]
 $('numbers').textContent='Round '+k+' · support '+s+' · working '+w+' · overlap '+c+' · protected inputs '+(29+k)
 for(let i=0;i<6;i++){let b=$('bit'+i);b.textContent=bits[i];b.setAttribute('aria-pressed',!!bits[i])}
 let a=[0,3].find(t=>!bits.slice(t,t+3).some(Boolean)), p= a===undefined ? 2 : 3
 $('reason').textContent=p===3?'Row '+(a/3+1)+' is zero. Hold its three entries at zero. This rules out every column.':'Both rows contain a one. Preserve a mismatch with the input at one such position per row. This rules out every row.'
 let d=+$('dim').value
 $('bound').textContent='Dimension '+d+' · '+p+' constraints · '+(d>p?'A nonzero input escapes every selection.':'This constraint count alone gives no obstruction.')
 return p
}
bits.forEach((_,i)=>{let b=document.createElement('button');b.id='bit'+i;b.setAttribute('aria-label','Row '+(1+Math.floor(i/3))+', column '+(1+i%3));b.onclick=()=>{bits[i]^=1;draw()};$('grid').appendChild(b)})
$('zero').onclick=()=>{bits.fill(0);draw()};$('fill').onclick=()=>{bits.fill(1);draw()};$('step').oninput=$('dim').oninput=draw;draw()
</script></html>'''.replace('DATA',json.dumps(hist))
Path('overlap.html').write_text(html+'\n')
