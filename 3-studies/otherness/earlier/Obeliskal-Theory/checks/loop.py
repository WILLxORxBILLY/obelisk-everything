"""Build the standalone, exact-coordinate rank-one model with the atlas renderer."""
from pathlib import Path
import os
os.chdir(Path(__file__).resolve().parent.parent)
s=Path('Atlas.html').read_text()
header=s[:s.index('<main>')].replace('· Plates','· A phase around a loop').replace('</style>', '''
.mark{color:var(--copper);font-variant-numeric:tabular-nums}aside label{margin:9px 0 2px}aside p{margin:11px 0}#math{font:19px Georgia,serif;line-height:1.45}#copy{max-width:65ch}aside #snap{margin:7px 0 2px}aside button{font-size:14px}#state{min-height:0;font-size:21px}button:disabled{opacity:.5}#legend{gap:12px}figcaption{max-width:68ch;margin:18px auto 0;font-size:14px;color:#345464}.m{font:19px Georgia,serif}section{grid-template-columns:minmax(0,1fr) minmax(335px,32%)}.label{margin-top:17px;font-weight:600}#test{min-height:55px}#test,#readout{font-size:15px}h1{margin:8px 0 12px}#offset{font-size:15px}@media print{figcaption{display:none}}input:hover{cursor:pointer}
</style>''')
main='''<main><header><b>The Obeliskal Theory of Otherness</b><small>Quantum geometry &nbsp; / &nbsp; Research note C</small></header>
<div class="bar"><div><button id="fair">Three fair transitions</button><button id="all">All phases</button><button id="impossible">No shared carrier</button></div><div><button id="home">Home view</button><button id="save">Export SVG</button><button id="png">8K PNG</button></div></div>
<section><figure><svg id="view" tabindex="0" aria-label="Real and imaginary loop phase with the determinant of the Gram matrix as height. Drag to rotate or use arrow keys. Plus and minus zoom." viewBox="0 0 900 630" xmlns="http://www.w3.org/2000/svg"></svg>
<div id="legend"></div>
<figcaption>Read the horizontal circle as a unit complex phase. A point on the tilted curve has that phase’s Gram determinant as its height. The thin stems lead back to height zero. A negative height rules out the triple, even in arbitrarily many dimensions. Drag to rotate or use the arrow keys. Scroll to zoom.</figcaption></figure>
<aside><span class="k" id="tag">Rank one &nbsp; / &nbsp; Three complex lines</span><h1>Which way did it turn?</h1>
<p id="copy">Each pair tells you a probability. Choose three of them and ask which phases a single shared space permits.</p>'''
for i,d in enumerate(['12','23','31']):
 main+='<label for="p'+str(i)+'">p<sub>'+d+'</sub> &nbsp; <output class="mark" id="o'+str(i)+'"></output></label><input type="range" min="1" max="99" value="50" id="p'+str(i)+'">'
main+='''<label for="s">Phase θ &nbsp; <output class="mark" id="degree"></output></label><input id="s" type="range" min="-180" max="180" value="45" step=".1"><div><button id="snap">Find a rank-two phase</button> <button id="flip">Reverse phase</button></div>
<div role="status" aria-live="polite"><p class="result" id="state"></p><p id="readout"></p><div class="k">The Obelisk test</div><p id="test"></p></div></aside></section>
<footer><div class="note"><div class="m">det G = 1 − p₁₂ − p₂₃ − p₃₁ + 2√(p₁₂ p₂₃ p₃₁) cos θ</div>Numerical display with a 10⁻¹⁰ zero tolerance. The vertical scale adapts to the determinant range. The angle shown is rounded.</div><a href="output/pdf/Otherness.pdf#page=36">The rank-r argument</a> <a href="Atlas.html#9">Plate 9</a> <a href="Read.html">Reading room</a></footer></main>
<script>'''
js=s[s.index("'use strict'"):s.index("function render()")].replace('let idx=0','let idx=17')
js+='''
const settings=()=>[0,1,2].map(i=>+el('p'+i).value/100),rad=Math.PI/180,eps=1e-10;
function model(a,b,c){
 let d=1-a-b-c,k=2*sqrt(a*b*c),q=-d/k;
 return {d,k,q,det:t=>d+k*cos(t),edge:q>1+eps||q< -1-eps?null:Math.acos(Math.max(-1,Math.min(1,q)))}
}
const fmt=(x,d=4)=>Number(x.toFixed(d)).toString();
let theta;
function render(){
 let ps=settings(),m=model(...ps),{d,k,det,q,edge}=m,t=theta,z=det(t),r=sin(t),bound=edge===null?null:edge/rad;
 ps.forEach((v,i)=>el('o'+i).textContent=v.toFixed(2));
 el('degree').textContent=fmt(t/rad,3)+'°';el('snap').disabled=edge===null;
 let result=z < -eps?'Impossible on any carrier':z>eps?'Minimum dimension 3':'Minimum dimension 2';
 result+='  ·  det G = '+fmt(z,6);
 el('state').style.color=z< -eps?A:T;
 let admissible=q>1+eps?'No admissible phase':q<=-1?'Every phase is admissible':'Admissible when |θ| ≤ '+fmt(bound,3)+'°';
 el('readout').textContent=admissible+'. The required real part is at least '+fmt(q,6)+'.'+(q>1?'':' Worst error for Im H, even with det G, is '+fmt(sqrt(1-Math.max(q,0)**2),5)+'.');
 el('test').textContent=z < -eps?'This example cannot witness a collision. Choose a phase on the allowed arc.':Math.abs(r)>eps?'The same probabilities and determinant give imaginary parts '+fmt(r)+' and '+fmt(-r)+'. A reading of the sign separates these two cases.':q>1-eps?'The admissible phase is uniquely zero. The pair record suffices here.':'Reversal fixes this phase. Other phases are possible at the same three probabilities.';
 const unit=Math.max(.25,Math.abs(d)+k),height=v=>.95*v/unit,xy=t=>[cos(t),sin(t),0],pt=t=>[cos(t),sin(t),height(det(t))];
 let legend=[[T,'Allowed arc'],[A,'Excluded arc'],[Y,'Rank 2'],[P,'Chosen phase'],[C,'Reversed phase']];
 batch=[];labels=[];size=201;axis([1.35,0,0],'Re H');axis([0,1.35,0],'Im H');axis([0,0,1.26],'det G');
 ring(1,0,G,1.9,.65);
 for(let j=0;j<24;j++){let a=tau*j/24;line(xy(a),pt(a),G,1,.44)}
 for(let j=0;j<480;j++){
  const x=tau*j/480,y=tau*(j+1)/480,on=det((x+y)/2)>=0;
  if(on||j%6<4)line(pt(x),pt(y),on?T:A,on?6:4,on?1:.85)
 }
 for(let a of [t,-t]){
   let c=a===t?P:C;line(origin,xy(a),c,2.8,.82);line(xy(a),pt(a),c,3,.9,true);
   dot(xy(a),c,4);dot(pt(a),c,10,Math.abs(r)<eps?'θ':a===t?'θ':'−θ');
   if(Math.abs(r)<eps)break;
 }
 if(edge!==null){dot(xy(edge),Y,Math.abs(z)<=eps?5:7);dot(xy(-edge),Y,Math.abs(z)<=eps?5:7)}
 if(Math.abs(r)>eps)line(pt(t),pt(-t),P,2,.68,true);
'''
js+=s[s.index("let html=batch.sort"):s.index("const pages=")]
js+='''
function viewDefault(){yaw=-.78;pitch=.55;zoom=1;render()}
function setAngle(a){theta=a;S.value=a/rad;render()}
function preset(x,y,z,angle){[x,y,z].forEach((a,i)=>el('p'+i).value=a);setAngle(angle*rad)}
el('fair').onclick=()=>preset(50,50,50,45);
el('all').onclick=()=>preset(20,20,20,90);
el('impossible').onclick=()=>preset(90,90,10,0);
el('flip').onclick=()=>setAngle(-theta);
el('snap').onclick=()=>{let a=model(...settings()).edge;if(a!==null)setAngle(theta<0?-a:a)};
for(let i=0;i<3;i++)el('p'+i).oninput=render;
S.oninput=()=>setAngle(+S.value*rad);el('home').onclick=viewDefault;
'''
js+=s[s.index('function scale(z)'):s.index('S.oninput=render;')]
js+=s[s.index('let held;V.onpointerdown'):s.index('change(Math.min(pages.length')]
js+='theta=45*rad;viewDefault();</script></html>'
Path('Loop.html').write_text(header+main+js)
