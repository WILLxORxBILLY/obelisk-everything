"""Regenerate privacy.html offline with python3 -B privacy.py (Python 3.9+).
The page embeds the compiled words and independently computed trace hashes.
"""
from pathlib import Path
import json
from borrow import Compiler, Private, pair

B = [[pair(i, j) for j in range(16)] for i in range(16)]
OPS = ['tx', 'ty', 'tw', 'fx', 'fy', 'fw', 'xy', 'yx', 'xw', 'wx', 'yw', 'wy',
       'Xy', 'Yx', 'Xw', 'Wx', 'Yw', 'Wy']


def checksum(gates, a, y, w, private):
    """Include every intermediate state, and 0, 1 or 2 for no comparison."""
    runs = [[a, y, w], [a ^ 4, y, w]]
    digest = 2166136261
    mismatches = 0
    crossed = False
    for kind, index, mask, compare, live in gates:
        prev = None
        for r in runs:
            direction = mask if kind == -1 else r[kind]
            bit = B[r[index]][direction] if compare else 2
            if bit:
                r[index] ^= direction
            packet = r[0] | (r[1] << 4) | (r[2] << 8) | (bit << 12)
            digest = ((digest ^ packet) * 16777619) & 0xffffffff
            if prev is not None:
                mismatches += prev != bit
                if live and not crossed:
                    assert (prev != bit) == (not private and y >= 8)
                    crossed = True
            prev = bit
    assert crossed and bool(mismatches) == (not private and y >= 8)
    assert runs == [[a ^ 4, y, w], [a, y, w]]
    return digest


def compile_data():
    data = {}
    for private, engine in enumerate([Compiler(4), Private(4)]):
        for a in range(16):
            if a & 4:
                continue
            word = engine.private_word(a) if private else engine.compile(a)[0]
            code = ''.join(chr(65 + OPS.index(op)) + str(v) for op, v in word)
            gates = [('xyw'.find(op[0].lower()), 'xyw'.index(op[1]), v,
                      op[0] == 'f' or op[0].isupper(), op[0].isupper())
                     for op, v in word]
            checks = [checksum(gates, a, y, w, private)
                      for y in range(16) for w in range(16 if private else 1)]
            data[private*16+a] = [code, checks]
    return {'ops': OPS, 'programs': data}


HTML = r'''<!doctype html>
<html lang="en"><head><meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Can a swap keep a secret? · Obelisk</title>
<style>
:root{color-scheme:dark;--ground:#091625;--line:#2c4257;--panel:#0e2033;--ink:#faf3de;--a:#56e0cf;--b:#ffae69;--muted:#a7bbcc;--mono:ui-monospace,Menlo,Consolas,monospace}
*{box-sizing:border-box}body{margin:0;background:var(--ground);color:var(--ink);font:15px/1.5 system-ui,sans-serif}main{width:min(1180px,94%);margin:auto;padding:20px 0 50px}
a{color:var(--a);text-underline-offset:4px}nav,.row,.inputs,.transport,.legend{display:flex;align-items:center;flex-wrap:wrap;gap:9px}nav,.row{justify-content:space-between}nav{border-bottom:1px solid var(--line);padding-bottom:14px}nav a{text-decoration:none}.eyebrow,nav a,label span,.kicker{font:600 11px/1.4 system-ui;letter-spacing:.13em;text-transform:uppercase;color:var(--muted)}nav a{color:var(--a)}h1{font:400 clamp(34px,5vw,60px)/1.08 Georgia,serif;letter-spacing:-.04em;margin:20px 0 7px}p{margin:0;color:var(--muted)}.intro{font-size:16px;color:#cedeeb}.inputs{margin:19px 0 14px;gap:16px;align-items:end}label span,.kicker{display:block;margin-bottom:5px}
button,select{border:1px solid #3a536b;background:#12283c;color:var(--ink);padding:10px 13px;border-radius:5px;font:550 13px/1.25 system-ui;cursor:pointer;min-height:39px}select{font:13px var(--mono);min-width:113px}button:hover,select:hover{border-color:var(--a)}button:focus-visible,select:focus-visible,svg:focus-visible,input:focus-visible{outline:2px solid var(--a);outline-offset:3px}button:disabled,select:disabled{cursor:default;opacity:.46}.choice{display:flex}.choice button{border-radius:0 5px 5px 0}.choice button:first-child{border-radius:5px 0 0 5px}.choice button[aria-pressed=true],#play{color:#061823;border-color:var(--a);background:var(--a)}.inputs .spacer{flex:1}.frame{border:1px solid var(--line);border-radius:10px;overflow:hidden;background:var(--panel)}.op{padding:14px 20px;border-bottom:1px solid var(--line)}.op b{font:600 17px var(--mono)}.op .kicker{margin-bottom:4px}.result{text-align:right}.count{font:600 22px var(--mono)}.scenes{display:grid;grid-template-columns:1fr 1fr}.scene{display:block;width:100%;touch-action:none;cursor:grab;user-select:none}.scene:active{cursor:grabbing}.scene+svg{border-left:1px solid var(--line)}svg{display:block;max-width:100%;height:auto}.legend{padding:9px 17px 12px;border-top:1px solid var(--line);font-size:12px;color:var(--muted)}.legend button{margin-left:auto;font-size:12px;min-height:28px;padding:5px 9px;background:none}.legend i{display:inline-block;border:1px solid var(--ink);width:10px;height:10px;border-radius:50%}.timeline{margin:13px 0 0;padding:12px 16px 14px;border:1px solid var(--line);border-radius:9px}.timeline .kicker{margin:0}.timeline svg{cursor:crosshair;width:100%;height:65px;margin:6px 0 0}.tape{display:grid;grid-template-columns:24px auto;align-items:center}.channels{font:600 12px/19px var(--mono);margin-top:4px}.channels div:nth-child(1){color:var(--a)}.channels div:nth-child(2){color:var(--b)}input[type=range]{width:100%;margin:1px 0 7px;accent-color:var(--a);cursor:ew-resize}.transport{gap:6px}.transport button{font-size:12px;min-height:35px;padding:8px 11px}.transport output{font:13px var(--mono);margin-left:auto}.hint{color:var(--muted);font-size:12px}
.detail{display:grid;grid-template-columns:1fr 1fr;gap:30px;margin:25px 2px 0}.detail h2{font:400 25px Georgia,serif;margin:0 0 8px}.detail p{font-size:14px;color:#c5d4e1}.detail code{font-family:var(--mono);color:var(--ink)}.foot{font-size:12px;border-top:1px solid var(--line);padding-top:14px;margin-top:24px}#description{font-size:14px}.status{font-size:13px}.inputline{display:flex;flex-wrap:wrap;gap:10px}.a{color:var(--a)}.b{color:var(--b)}.sr{position:absolute;left:-10000px}
@media(max-width:790px){.scenes,.detail{grid-template-columns:1fr}.scene+svg{border:0;border-top:1px solid var(--line)}.inputs{gap:10px}.inputs .spacer{display:none}.op{padding:12px}.result{text-align:left}.intro{font-size:15px}.count{font-size:16px}.timeline{padding:10px}.scene{max-height:355px}select{min-width:85px;padding:8px;font-size:12px}.inputs label span{font-size:10px}.hint{font-size:11px}.legend button{margin-left:0}.detail{gap:18px}.transport output{margin:7px 0 0}.eyebrow,nav a{font-size:10px}}
@media(max-width:480px){.inputline{width:100%;gap:6px}select{max-width:107px}.inputs .choice{width:100%}.choice button{flex:1}.inputs>div:first-child{width:100%}.inputs .spacer{display:none}#download{margin-left:auto}.legend{padding:9px}.transport button{padding:6px 9px;min-height:36px}.result{border-top:1px solid var(--line);width:100%;padding-top:6px}}
</style></head>
<body><main>
<nav><a href="Index.html#borrow">← The borrowing proofs</a><span class="eyebrow">Obelisk &nbsp; / &nbsp; Four-bit addresses</span></nav>
<h1>Can a swap keep a secret?</h1>
<p class="intro">Start two runs at opposite ends of the same swap. Both restore the memory they borrow. Do their comparison bits agree?</p>
<section class="inputs" aria-label="Initial conditions">
<div><span class="kicker">Workspace</span><div class="choice"><button id="one" aria-pressed="true">One borrower</button><button id="two" aria-pressed="false">Two borrowers</button></div></div>
<div class="inputline">
<label><span>Input pair X</span><select id="pair"></select></label>
<label><span>Borrower Y</span><select id="y"></select></label>
<label><span>Borrower W</span><select id="w"></select></label>
</div><div class="spacer"></div><button id="download">↓ Export SVG</button>
</section>
<section class="frame">
<div class="op row"><div><span class="kicker" id="instruction">Current instruction</span><b id="gate"></b><p id="description"></p></div><div class="result"><div class="count" id="count"></div><p class="status" id="outcome"></p></div></div>
<div class="scenes">
<svg class="scene" id="left" viewBox="0 0 550 334" tabindex="0" role="img" aria-label="Run A. Drag or use the arrow keys to rotate."></svg>
<svg class="scene" id="right" viewBox="0 0 550 334" tabindex="0" role="img" aria-label="Run B. Drag or use the arrow keys to rotate."></svg>
</div>
<div class="legend"><i></i> Previous value of the changed register &nbsp; · &nbsp; Drag either view or use its arrow keys to rotate both. Labels are decimal addresses.<button id="reset">Reset view</button></div>
</section>
<section class="timeline">
<div class="row"><span class="kicker">Complete transcript</span><span class="hint">Bright 1 &nbsp;·&nbsp; Dim 0 &nbsp;·&nbsp; Blank, no test &nbsp;·&nbsp; Δ disagreement</span></div>
<div class="tape"><div class="channels" aria-hidden="true"><div>A</div><div>B</div><div>Δ</div></div><div>
<svg id="track" viewBox="0 0 1100 62" preserveAspectRatio="none" role="img" aria-label="Comparison histories and differences by gate"></svg>
<input type="range" id="step" min="0" max="1" aria-label="Instruction number"></div></div>
<div class="transport"><button id="start">Start</button><button id="prev" aria-label="Previous instruction">←</button><button id="play">Play</button><button id="next" aria-label="Next instruction">→</button><button id="live">First live flip</button><button id="diff">Next difference</button><button id="end">Finish</button><output id="position"></output></div>
</section>
<div class="detail"><section><h2>Reading the cubes</h2><p>The four bits give sixteen addresses. The left cube holds 0–7, the available fixed references. The right holds 8–15. Within a cube, an edge changes one of the three low bits. Numbers inside the register strip show all four bits. A gate can jump several edges at once. The view shows the exact state after the selected gate.</p></section>
<section><h2>Why the extra memory matters</h2><p id="why"></p></section></div>
<p class="foot" id="foot"></p>
<noscript>This local interactive diagram needs JavaScript.</noscript>
</main>
<script>
'use strict';
const source=__PROGRAMS__;
const $=id=>document.getElementById(id), bits=x=>x.toString(2).padStart(4,'0'), fmt=x=>x.toLocaleString('en-US');
const ivory='#faf3de', aqua='#56e0cf',orange='#ffae69',muted='#a7bbcc',black='#091625',panel='#0e2033';
let mode=0,a=11,y=8,w=3,frames=[],step=0,first=0,leaks=[],tests=0,timer=0,yaw=.61,pitch=-.39,drag=null;
const symp=(u,v)=>((u&(v>>1)&5)^(v&(u>>1)&5));
function test(u,v){let m=symp(u,v);return (m^(m>>2))&1}
function trace(mode,a,y,w){
 if(!mode)w=0;
 const [code,hashes]=source.programs[16*mode+a], rows=[[a,y,w],[a^4,y,w]], frames=[{r:rows.map(v=>[...v]),b:[2,2]}];
 let index=0,tests=0,first=0,leaks=[],hash=2166136261;
 for(let pos=0;pos<code.length;pos+=2){
  let op=source.ops[code.charCodeAt(pos)-65], dst='xyw'.indexOf(op[1]), src='xyw'.indexOf(op[0].toLowerCase()), mask=+code[pos+1];
  let live=op[0]===op[0].toUpperCase(), compare=live||op[0]==='f';
  let f={op,dst,src,mask,live,compare,b:[],r:[],u:[]};
  index++;
  if(live&&!first)first=index;
  if(compare)tests++;
  for(let r of rows){
   let u=src===-1?mask:r[src], b=compare?test(r[dst],u):2;
   f.u.push(u);f.b.push(b);
   if(b)r[dst]^=u;
   f.r.push([...r]);
   hash=Math.imul(hash^(r[0]|r[1]<<4|r[2]<<8|b<<12),16777619)>>>0;
  }
  if(f.b[0]!==f.b[1])leaks.push(index);
  frames.push(f);
 }
 if(hashes[mode?y*16+w:y]!==hash)throw Error('Gate replay failed');
 return {frames,leaks,tests,first};
}
for(let i=0;i<16;i++){
 if(!(i&4))$('pair').add(new Option(i+' ↔ '+(i^4),i));
 for(const k of ['y','w'])$(k).add(new Option(i+' · '+bits(i),i));
}
$('pair').value=a;$('y').value=y;$('w').value=w;
function stop(){clearInterval(timer);timer=0;$('play').textContent='Play'}
function number(v){return Math.round(v*10)/10}
function txt(x,y,s,size=13,fill=ivory,anchor='start',bold=500,mono=false){
 return '<text x="'+number(x)+'" y="'+number(y)+'" font-family="'+(mono?'Menlo,Consolas,monospace':'Arial,sans-serif')+'" font-size="'+size+'" font-weight="'+bold+'" text-anchor="'+anchor+'" fill="'+fill+'">'+s+'</text>';
}
function line(x,y,u,v,col,width=1,other=''){return '<line x1="'+number(x)+'" y1="'+number(y)+'" x2="'+number(u)+'" y2="'+number(v)+'" stroke="'+col+'" stroke-width="'+width+'" '+other+'/>'}
function box(x,y,w,h,c,r=0){return '<rect x="'+number(x)+'" y="'+number(y)+'" width="'+number(w)+'" height="'+number(h)+'" rx="'+r+'" fill="'+c+'"/>'}
function dot(x,y,r,c,stroke='none',sw=0){return '<circle cx="'+number(x)+'" cy="'+number(y)+'" r="'+r+'" fill="'+c+'" stroke="'+stroke+'" stroke-width="'+sw+'"/>'}
function project(i){
 let x=i&1?1:-1, y=i&4?-1:1, z=i&2?1:-1;
 let X=x*Math.cos(yaw)+z*Math.sin(yaw),Z=z*Math.cos(yaw)-x*Math.sin(yaw);
 return {x:(i<8?138:412)+X*61, y:147+(y*Math.cos(pitch)-Z*Math.sin(pitch))*61,z:y*Math.sin(pitch)+Z*Math.cos(pitch), i};
}
function panelSVG(k){
 const f=frames[step],prev=frames[Math.max(0,step-1)].r[k],r=f.r[k],colors=[aqua,orange],c=colors[k],id=k?'B':'A';
 let s=box(0,0,550,334,panel)+txt(18,26,'RUN '+id+'    /    '+bits(frames[0].r[k][0]),14,c,'start',700,true);
 let testText=!step?'Initial state':!f.compare?'No test':('B('+prev[f.dst]+', '+f.u[k]+') = '+f.b[k]);
 s+=txt(532,26,testText,16,ivory,'end',600,true);
 s+=txt(18,49,'0–7',12,muted,'start',600,true)+txt(293,49,'8–15',12,muted,'start',600,true);
 let pts=Array.from({length:16},(_,i)=>project(i)),edges=[];
 for(const p of pts)for(const bit of [1,2,4])if(!(p.i&bit)){
  let q=pts[p.i+bit];edges.push([p,q]);
 }
 for(let [p,q] of edges.sort((a,b)=>a[0].z+a[1].z-b[0].z-b[1].z)){
  let d=(p.z+q.z)/2;
  s+=line(p.x,p.y,q.x,q.y,d<0?'#37536b':'#648097',d<0?1.15:1.55);
 }
 if(step&&prev[f.dst]!==r[f.dst]){
  let p=pts[prev[f.dst]],q=pts[r[f.dst]];
  s+=line(p.x,p.y,q.x,q.y,c,1.45,'stroke-dasharray="4 5"');
  s+=dot(p.x,p.y,16,'none',ivory,1.2);
 }
 let active=r.slice(0,mode+2);
 pts.sort((p,q)=>(+active.includes(p.i))-(+active.includes(q.i))||p.z-q.z);
 for(const p of pts){
  let tag=active.map((v,i)=>v===p.i?'XYW'[i]:'').join('');
  if(!tag){ s+=dot(p.x,p.y,10,black,'#3b5871',.9)+txt(p.x,p.y+4,p.i,12,p.z<0?'#8fa8bc':'#d1dfed','middle',500,true);continue}
  const radius=tag.length>1?17:14;
  s+=dot(p.x,p.y,radius+4,panel,c,.7)+dot(p.x,p.y,radius,c)+txt(p.x,p.y+5,tag,14,black,'middle',800,true);
 }
 const width=(550-36-8*(mode+1))/(2+mode);
 for(let j=0;j<mode+2;j++){
  let x=18+j*(width+8);
  s+=box(x,259,width,57,(step&&f.dst===j)?'#1c374b':black,5);
  s+=txt(x+12,281,'XYW'[j],14,c,'start',700,true)+txt(x+width-12,281,bits(r[j]),16,ivory,'end',600,true);
  s+=txt(x+12,303,prev[j]!==r[j]?prev[j]+' → '+r[j]:'value '+r[j],13,muted,'start',500,true);
 }
 return s;
}
function views(){
 $('left').innerHTML=panelSVG(0);$('right').innerHTML=panelSVG(1);
}
function chart(){
 let paths=['','','','',''],n=frames.length-1;
 for(let i=1;i<=n;i++){
  let f=frames[i];if(!f.compare)continue;
  let x=number((i-1)*1100/n),l=number(i*1100/n)-x;
  for(let j=0;j<3;j++){
   if(j===2&&f.b[0]===f.b[1])continue;
   paths[j===2?4:2*j+f.b[j]]+='M'+x+' '+(4+j*19)+'h'+number(l)+'v14H'+x+'Z';
  }
 }
 return box(0,0,1100,62,black)+paths.map((p,i)=>'<path fill="'+['#245053',aqua,'#67442e',orange,ivory][i]+'" d="'+p+'"/>').join('')+'<line id="marker" stroke="#ffffff" y1="0" y2="62" stroke-width="2.2"/>';
}
function show(i){
 step=Math.max(0,Math.min(frames.length-1,i));
 $('step').value=step;
 let f=frames[step],n=frames.length-1,desc='';
 let x=1100*step/n;$('marker').setAttribute('x1',x);$('marker').setAttribute('x2',x);
 $('position').textContent='Gate '+fmt(step)+' / '+fmt(n);
 $('instruction').textContent=!step?'Before the first gate':('Gate '+fmt(step)+'   ·   '+(f.live?'Live flip':f.compare?'Fixed flip':f.src>=0?'Register addition':'Fixed addition'));
 let dst='XYW'[f.dst],src=f.src<0?f.mask:'XYW'[f.src];
 $('gate').textContent=!step?'X starts at '+a+' or '+(a^4):dst+' ← '+(f.compare?'T('+src+', '+dst+')':dst+' ⊕ '+src);
 if(step===0)desc='The borrowers start with the same values in both runs.';
 else if(step===n)desc='Swap complete. The borrowed values have returned to their starting points.';
 else if(!f.compare)desc='The target changes by bitwise XOR. This gate reads no comparison.';
 else desc=f.b[0]!==f.b[1]?'The comparison bits differ. Only run '+(f.b[0]?'A':'B')+' adds the direction.':('Both runs read '+f.b[0]+'. '+(f.b[0]?'Each adds its direction.':'Both keep the target unchanged.'));
 $('description').textContent=desc;
 $('prev').disabled=$('start').disabled=!step;$('next').disabled=$('end').disabled=step===n;
 views();
}
function load(){
 stop();a=+$('pair').value;y=+$('y').value;w=+$('w').value;
 $('one').setAttribute('aria-pressed',!mode);$('two').setAttribute('aria-pressed',!!mode);
 $('w').disabled=!mode;
 ({frames,leaks,tests,first}=trace(mode,a,y,w));
 $('step').max=frames.length-1;$('track').innerHTML=chart();$('diff').disabled=!leaks.length;
 $('count').textContent=fmt(leaks.length)+' / '+fmt(tests)+' tests differ';
 $('count').style.color=leaks.length?orange:aqua;
 $('outcome').textContent=leaks.length?'First difference at gate '+first:'The full test histories agree';
 $('why').textContent=mode?'Live flips compare only the two borrowers. They agree across runs whenever a live flip is applied. The entire executed test sequence stays identical, even if one could distinguish the inputs by asking a different question.':'With one borrower, the first live flip reveals the difference exactly when Y starts at 8–15. Try Y = '+(y>=8?y-8:y+8)+' to reverse that outcome, or choose two borrowers to keep every executed test identical for any starting memory.';
 $('foot').innerHTML='Verified against the Python trace for this input. All eight swaps differ by 4 under XOR. A flip adds its direction when its comparison bit is 1. B pairs bits 0 with 1 and 2 with 3 in both orders, counting from the right. It adds the four bit products modulo two. <a href="borrow.py">Compiler</a> · <a href="privacy.py">Replay generator</a>.';
 show(first);
}
$('one').onclick=()=>{mode=0;load()};$('two').onclick=()=>{mode=1;load()};
for(const k of ['pair','y','w'])$(k).onchange=load;
function seek(i){stop();show(i)}
$('start').onclick=()=>seek(0);$('end').onclick=()=>seek(frames.length-1);
$('next').onclick=()=>seek(step+1);$('prev').onclick=()=>seek(step-1);
$('live').onclick=()=>seek(first);$('diff').onclick=()=>seek(leaks.find(i=>i>step)||leaks[0]);
$('step').oninput=e=>seek(+e.target.value);
$('track').onclick=e=>{const r=e.currentTarget.getBoundingClientRect();seek(Math.ceil((e.clientX-r.left)/r.width*(frames.length-1)))};
$('play').onclick=()=>{if(timer){stop();return}if(step===frames.length-1)show(0);$('play').textContent='Pause';timer=setInterval(()=>{show(step+1);if(step===frames.length-1)stop()},105)};
$('reset').onclick=()=>{yaw=.61;pitch=-.39;views()};
function rotate(dx,dy){yaw+=dx;pitch=Math.max(-1.55,Math.min(1.55,pitch+dy));views()}
for(const id of ['left','right']){
 let s=$(id);
 s.onpointerdown=e=>{s.setPointerCapture(e.pointerId);drag=[e.clientX,e.clientY]};
 s.onpointerup=s.onpointercancel=s.onlostpointercapture=()=>drag=null;
 s.onpointermove=e=>{if(!drag)return;rotate((e.clientX-drag[0])*.009,(e.clientY-drag[1])*.009);drag=[e.clientX,e.clientY]};
 s.onkeydown=e=>{if(!e.key.startsWith('Arrow'))return;e.preventDefault();rotate(e.key==='ArrowRight'?.09:e.key==='ArrowLeft'?-.09:0,e.key==='ArrowDown'?.09:e.key==='ArrowUp'?-.09:0)};
}
function snapshot(){
 let out=box(0,0,1160,576,black);
 out+=txt(26,35,'OBELISK   /   '+(mode?'TWO BORROWERS':'ONE BORROWER')+'   ·   Y = '+y+(mode?'   W = '+w:''),13,muted,'start',700);
 out+=txt(26,68,$('position').textContent+'    '+$('gate').textContent,20,ivory,'start',600,true);
 out+=txt(1134,68,$('count').textContent,20,leaks.length?orange:aqua,'end',600,true);
 for(let k=0;k<2;k++)out+='<g transform="translate('+(26+k*558)+' 88)">'+panelSVG(k)+'</g>';
 out+='<g transform="translate(36 440)">'+$('track').innerHTML+'</g>';
 ['A','B','Δ'].forEach((n,i)=>out+=txt(16,456+i*19,n,13,[aqua,orange,ivory][i],'start',700,true));
 out+=txt(26,529,'A and B show all executed tests. Bright = 1, dim = 0. The third line marks disagreement. The cursor selects the current gate.',14,muted);
 out+=txt(26,554,'Each cube shows eight addresses. The left cube contains the fixed references. A ring marks the old address of a moved value.',14,muted);
 return '<svg xmlns="http://www.w3.org/2000/svg" width="1160" height="576" viewBox="0 0 1160 576">'+out+'</svg>';
}
$('download').onclick=()=>{stop();let link=document.createElement('a');link.href=URL.createObjectURL(new Blob([snapshot()],{type:'image/svg+xml'}));link.download='swap-'+a+'-'+(a^4)+'-gate-'+step+'.svg';link.click();setTimeout(()=>URL.revokeObjectURL(link.href),1000)};
load();
</script></body></html>'''

if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Enable checks by running without -O.')
    data = compile_data()
    assert sum(len(v[1]) for v in data['programs'].values()) == 2176
    Path(__file__).with_name('privacy.html').write_text(
        HTML.replace('__PROGRAMS__',json.dumps(data,separators=(',',':'))),
        encoding='utf-8')
    print('16 words and 2176 paired trajectories verified.')
