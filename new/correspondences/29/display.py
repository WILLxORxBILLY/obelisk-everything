"""Rebuild the SVG plate and the self-contained interactive examination."""
import json,runpy
from math import log2
from pathlib import Path
d=runpy.run_path('incidence.py')
P,B,M,A=[d[k] for k in 'PBMA']
def rank(n):return [1,3,9,26][n] if n<4 else 4*2**n
navy='#102f42';teal='#057464';red='#bd4329';dim='#466373'
s=['<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1120 688" role="img" aria-label="Basis incidence certificate and packet ranks"><rect width="1120" height="688" fill="#fcfaf5"/>']
def txt(x,y,v,size=16,c=navy,anchor='start',extra=''):
    s.append(f'<text x="{x}" y="{y}" fill="{c}" font-family="Arial,sans-serif" font-size="{size}" text-anchor="{anchor}" {extra}>{v}</text>')
def line(x,y,X,Y,c=dim,w=1):
    s.append(f'<path d="M{x} {y} L{X} {Y}" stroke="{c}" stroke-width="{w}"/>')
txt(42,38,'O B E L I S K    /    2 9      +      C O M P O S I T I O N',14,teal)
txt(42,85,'What survives when local descriptions share a system?',37)
line(42,109,1076,109)
txt(42,149,'01    Charge labels across frames',23)
txt(42,177,'28 binary bases × 28 point–line labels',16,dim)
txt(42,202,'Each row selects one orthonormal triple.',15,dim)
for i in range(28):
    c=A[0][i]-A[4][i]
    txt(59,224+i*12,'+' if c==1 else '−' if c else '·',14,[dim,teal,red][c],'middle',f'id="r{i}"')
    for j in range(28):
        s.append(f'<rect id="p{i}_{j}" x="{74+12*j}" y="{215+12*i}" width="10" height="10" fill="{([navy,teal,red][c] if M[i][j] else "#e1e7e7")}"/>')
txt(429,239,'BASIS SUM',13,dim)
txt(429,272,'+  add',17,teal)
txt(429,302,'−  subtract',17,red)
txt(429,332,'·   omit',17,navy)
txt(429,399,'|det M|',15,dim)
txt(429,436,'768',32)
txt(42,587,'Nine sums minus nine sums give 2(v₀ − v₄).',18,navy,extra='id="diff"')
txt(42,616,'A common sum forces two orthogonal units to agree.',16,dim)
line(554,141,554,627,'#bccace')
txt(586,149,'02    One shared hidden qubit',23)
txt(586,177,'Operator rank in bits   /   log₂ scale',16,dim)
X=lambda n:625+39*(n-1)
Y=lambda r:536-15*log2(r)
for b in (0,5,10,15,20):
    y=536-15*b
    txt(610,y+5,b,14,dim,'end')
    line(620,y,1064,y,'#ced9d9')
for n in range(1,13):
    txt(X(n),558,n,14,dim,'middle')
    for f,c in ((lambda k:3**k,red),(rank,teal)):
        if n>1:line(X(n-1),Y(f(n-1)),X(n),Y(f(n)),c,2.7)
        s.append(f'<circle cx="{X(n)}" cy="{Y(f(n))}" r="3.7" fill="{c}"/>')
txt(625,207,'Independent ports',16,red)
txt(833,207,'One resident',16,teal)
txt(843,581,'Successive 010 packets',14,dim,'middle')
txt(586,615,'3 packets   /   rank 26   /   27 possible sign strings',18,navy,extra='id="state"')
s.append(f'<circle id="pick" cx="{X(3)}" cy="{Y(26)}" r="10" stroke="{navy}" stroke-width="2" fill="none"/>')
line(42,640,1076,640)
txt(42,667,'Fano antiflags • Coxeter neighborhood geometry',14,dim)
txt(586,667,'Generic ranks • open memory boundaries • conditioned on 010',14,dim)
svg='\n'.join(s+['</svg>'])
Path('Plate.svg').write_text(svg+'\n')
html="""<!doctype html><html lang="en"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Obelisk 29 · Shared systems</title>
<style>body{background:#102f42;color:#fcfaf5;max-width:1120px;margin:2em auto;font:17px/1.5 system-ui}svg{width:100%;display:block}main{display:grid;grid-template-columns:1fr 1fr;gap:2em;margin:1.4em}select,input,button{font:inherit;accent-color:#87e4c9}output{display:block;color:#99edd7;margin-top:12px;font-weight:600}button{border:none;background:#fcefca;padding:4px 10px;border-radius:4px;cursor:pointer}a{color:#99edd7}h2{font-size:19px} @media(max-width:730px){main{grid-template-columns:1fr}section{overflow-x:auto}svg{width:900px}}</style>
<section>"""+svg+"""</section><main><div><h2>01 / Try a different pair of charges</h2>
<label>Label A <select id="a"></select></label> <label>B <select id="b"></select></label>
<output id="proof"></output><p>Indices are zero-based. Each label (x, f) gives two three-bit integers with f(x) = 1 over the binary field. Multiply the marked rows by their signs and add. All other columns cancel. Equal row sums would force equal vectors.</p>
<label>Inspect basis <select id="basis"></select></label><output id="inspect"></output>
<p>Allow the common charge to miss its ideal overlap of 1, keeping its norm √3 and every triple orthonormal. The best worst overlap is 0.9803732570. This limit concerns just the stated relaxation.</p></div>
<div><h2>02 / Change the memory boundary</h2><label>Packets <input id="n" type="range" min="1" max="12" value="3"></label>
<p><button id="one">One resident</button> <button id="pairs">Pair packets</button> <button id="all">Separate all</button></p>
<div id="cuts"></div><output id="out"></output><p>Check a gap to expose independent boundary indices there. Each separate segment contributes its own factor. The plot compares the two extremes. The ring marks the shared chain.</p><p>These are possible amplitude directions before decoding. A sign string can have positive weight even when its row depends on the others. Exposing ports is a tensor operation. It does not describe resetting a physical device.</p></div></main>
<script>
const [P,B,M,A]="""+json.dumps([P,B,M,A],separators=(',',':'))+""";
const el=id=>document.getElementById(id);
for(let [id,data] of [['a',P],['b',P],['basis',B]])data.forEach((p,i)=>el(id).add(new Option(i+' ('+p.join(',')+')',i)));
el('b').value=4;
function charges(){
let a=+el('a').value,b=+el('b').value,k=+el('basis').value;
let w=A[a].map((x,i)=>x-A[b][i]),cols=M[0].map((_,j)=>M.reduce((s,r,i)=>s+w[i]*r[j],0));
if(!cols.every((v,j)=>v===2*((j===a)-(j===b))))throw Error('certificate');
w.forEach((z,i)=>{let c=z>0?'#057464':z<0?'#bd4329':'#102f42',t=el('r'+i);t.textContent=z>0?'+':z<0?'−':'·';t.setAttribute('fill',c);
M[i].forEach((v,j)=>el('p'+i+'_'+j).setAttribute('fill',v?c:i===k?'#f5d498':'#e1e7e7'))});
let count=w.filter(Boolean).length;
el('diff').textContent=count?count+' signed rows give 2(v'+a+' − v'+b+').':'Same label • all terms cancel.';
el('proof').textContent=count?count/2+' positive and '+count/2+' negative rows. Net coefficients verified.':'Choose distinct labels to compare.';
el('inspect').textContent='Row '+k+' selects columns '+M[k].flatMap((v,i)=>v?[i]:[]).join(', ')+'. Its multiplier is '+w[k]+'.';
}
const R=n=>n<4?[1,3,9,26][n]:4*2**n;
function packets(mode){
let n=+el('n').value;
if(typeof mode==='string'){el('cuts').replaceChildren();for(let i=1;i<n;i++){let l=document.createElement('label'),x=document.createElement('input');x.type='checkbox';x.checked=mode==='all'||(mode==='pairs'&&i%2===0);x.onchange=packets;l.append(x,' '+i+' | '+(i+1)+'  ');el('cuts').append(l)}}
let seg=[],start=0;document.querySelectorAll('#cuts input').forEach((x,i)=>{if(x.checked){seg.push(i+1-start);start=i+1}});seg.push(n-start);
let r=seg.reduce((p,k)=>p*R(k),1);
el('pick').setAttribute('cx',625+39*(n-1));el('pick').setAttribute('cy',536-15*Math.log2(R(n)));
el('state').textContent=n+' × 010   /   rank '+R(n)+'   /   '+3**n+' possible sign strings';
el('out').textContent='Lengths '+seg.join(' + ')+' → rank '+r+' of '+3**n+'. Minimum segments for full rank '+Math.ceil(n/2)+'. Branch contacts '+14*n+'.';
}
for(let i of ['a','b','basis'])el(i).onchange=charges;
for(let i of ['one','pairs','all'])el(i).onclick=()=>packets(i);
el('n').oninput=()=>packets('one');charges();packets('one')
</script></html>"""
table="""<h2>03 / The one-bit repair</h2>
<p>The same three unit directions must occur once each in every row. Gold outlines mark the four corrected occurrences. Try removing the tag. The baseline is the unmodified per-label lookup.</p>
<label>Decoder <select id="mode"><option>Use frame bit</option><option>Baseline only</option><option>Force bit zero</option><option>Force bit one</option></select></label>
<output id="score"></output><div id="board" style="display:grid;grid-template-columns:repeat(auto-fit,minmax(200px,1fr));gap:7px;margin-top:1em"></div>
<p>Row numbers are bases. Each tile shows the label above the output direction. Four rows send a 1 bit. Only three rows need changes. Inspect any row by selecting it.</p>
<script>
const base="""+json.dumps(runpy.run_path('repair.py')['C'])+""";
function fix(){
let mode=el("mode").selectedIndex,ok=0,edits=0;
el("board").replaceChildren();
M.forEach((r,j)=>{
let row=document.createElement('button'),tags=[0,1,17,25],tag=mode===0?Number(tags.includes(j)):Number(mode===3),values=new Set();
row.style='display:flex;align-items:center;justify-content:space-between;color:white;padding:9px;background:#254357';
row.innerHTML='<span style="font-size:14px">B'+j+'<br>bit '+(mode===1?'–':tag)+'</span>';
r.forEach((hit,i)=>{if(!hit)return;
let v=base[i];if(mode!==1)v=(tag?({12:2,2:0}):({4:0,13:2}))[i]??v;
let ch=v!==base[i];edits+=Number(ch);values.add(v);
row.innerHTML+='<span style="border-radius:4px;width:32px;background:'+['#057464','#6d5695','#375986'][v]+';outline:2px solid '+(ch?'#ffcc56':'transparent')+'"><small>'+i+'</small><br><b>'+v+'</b></span>';
});
ok+=Number(values.size===3);
row.innerHTML+=values.size===3?'✓':'×';if(values.size<3)row.style.background='#9d3626';
row.onclick=()=>{el('basis').value=j;charges();el('inspect').scrollIntoView({block:'center'})};
el('board').append(row)
});el('score').textContent=ok+' / 28 exact triples · '+edits+' entries changed';
}
el('mode').onchange=fix;fix()
</script>"""
html=html.replace('</html>','<div style="margin:1.4em">'+table+'</div></html>')
Path('Atlas.html').write_text(html+'\n')
