import * as T from 'three'
import {OrbitControls} from 'three/examples/jsm/controls/OrbitControls.js'
const {C,M,W,A,H}=window.DATA,$=s=>document.getElementById(s),R=n=>Array.from({length:n},(_,i)=>i),ck=b=>{if(!b)throw Error('failed identity')},fmt=n=>n.toLocaleString('en-US')
const ink='#143441',g='#007968',o='#ba4a20',u='#546da8',f='#e1ecee',white='#fff'
const txt=(x,y,t,c=ink,s=15,a='start',w=500)=>'<text x="'+x+'" y="'+y+'" font-size="'+s+'" font-weight="'+w+'" fill="'+c+'" text-anchor="'+a+'">'+t+'</text>'
const rect=(x,y,w,h,c)=>'<rect x="'+x+'" y="'+y+'" width="'+w+'" height="'+h+'" fill="'+c+'"/>'
const line=(x,y,X,Y,c,w=1)=>'<path d="M'+x+' '+y+'L'+X+' '+Y+'" stroke="'+c+'" stroke-width="'+w+'"/>'
const dot=(x,y,r,c,stroke=c)=>'<circle cx="'+x+'" cy="'+y+'" r="'+r+'" stroke="'+stroke+'" fill="'+c+'" stroke-width="2"/>'
const svg=(w,h,z)=>'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 '+w+' '+h+'" style="font-family:DejaVu Sans,sans-serif">'+rect(0,0,w,h,white)+z+'</svg>'
function options(el,vals,v){$(el).replaceChildren(...vals.map(x=>new Option(x[0],x[1])));$(el).value=v}
const host=$('stage'),colors=[0x32c9b0,0x80a8e6,0xffaa69,0xd4f7cc,0xf38885]
let gl,cam,scene,orbit,root
function render(){if(gl)gl.render(scene,cam)}
function resize(){if(!gl)return
 let w=host.clientWidth,h=host.clientHeight,r=w/h,v=Math.max(34,36/r)
 Object.assign(cam,{top:v,bottom:-v,left:-r*v,right:r*v});cam.updateProjectionMatrix();gl.setSize(w,h);render()}
function reset(flat=false){if(!gl)return;cam.position.set(flat?0:72,flat?0:49,132);orbit.target.set(0,0,0);cam.zoom=1;orbit.update();resize()}
try{
 gl=new T.WebGLRenderer({antialias:true,preserveDrawingBuffer:true});gl.setPixelRatio(Math.min(2,devicePixelRatio));host.append(gl.domElement)
 scene=new T.Scene();scene.background=new T.Color(0x0c2231)
 cam=new T.OrthographicCamera(-50,50,25,-25,.1,1000)
 orbit=new OrbitControls(cam,gl.domElement);orbit.minZoom=.6;orbit.maxZoom=10;orbit.addEventListener('change',render)
 scene.add(new T.HemisphereLight(0xf6ffff,0x718494,2))
 let lamp=new T.DirectionalLight(0xfff9e3,3);lamp.position.set(-20,70,65);scene.add(lamp)
 reset();new ResizeObserver(resize).observe(host)
}catch(e){gl=null;host.innerHTML='WebGL unavailable. The exact comparison records and plates remain available.';$('png').disabled=true}
const val=id=>+$(id).value,put=(id,h,z)=>$(id).innerHTML=svg(950,h,z)
const bit=(x,i)=>x>>i&1, par=x=>x?1^par(x&(x-1)):0
let word=W,P=[2,7,10,5,0],Y=R(11).map(j=>[0]),target=j=>bit(1181,j)*1181
W.forEach((i,k)=>Y.forEach((p,j)=>p.push(p[k]^(((i===j)^par(A[i]&p[k]))<<i))))
ck(W.length===159&&Y.map((p,j)=>(p[159]!==target(j))<<j).reduce((a,b)=>a+b)===832)
options("col",[["All",-1],["Five projected",-2],...R(11).map(i=>[i,i])],-1)
const wt=x=>x?1+wt(x&(x-1)):0
let trails=[]
if(gl){
 for(let j of R(11)){
  let z=(j-5)*5,pts=Y[j].map((x,t)=>new T.Vector3(t*.52-41,wt(x)*3-13,z))
  let path=new T.Line(new T.BufferGeometry().setFromPoints(pts),new T.LineBasicMaterial({color:P.includes(j)?colors[0]:colors[1]}))
  let dot=new T.Mesh(new T.SphereGeometry(.96,24,16),new T.MeshStandardMaterial())
  let base=new T.Line(new T.BufferGeometry().setFromPoints([-41,42].map(x=>new T.Vector3(x,-13,z))),new T.LineBasicMaterial({color:0x324654}))
  scene.add(path,dot,base);trails.push({dot,path,pts,base})
 }
}
function trace(){
 let t=val('step'),sel=val('col'),bad=[],vis=j=>sel===-1||sel===j||(sel===-2&&P.includes(j))
 $('price').textContent=t+' / '+word.length+(t?'   ·   actor '+word[t-1]:'')
 let z=txt(22,28,'Full displacement',ink,18,'start',700)+txt(355,28,'Required',ink,18,'start',700)+txt(690,28,'Difference   /   XOR',ink,18,'start',700)
 for(let j of R(11)){
  let x=Y[j][t],r=target(j),c=P.includes(j)?g:u
  if(x!==r)bad.push(j)
  if(gl){
   let a=trails[j];a.path.geometry.setDrawRange(0,t+1);a.dot.position.copy(a.pts[t]);a.dot.material.color.setHex(x===r?colors[3]:colors[2])
   a.path.visible=a.dot.visible=a.base.visible=vis(j)
  }
  for(let h of R(3)){
   let X=40+332*h
   z+=txt(X+10+22*j,53,j,vis(j)?c:'#abc',13,'middle')
   z+=txt(X-10,73+20*j,j,ink,13,'end')
   for(let i of R(11))z+=rect(X+22*j,59+20*i,20,18,!vis(j)?'#f7f8f9':bit([x,r,x^r][h],i)?(h===2?o:c):f)
  }
 }
 render();put('matrix',295,z)
 $('mismatch').textContent='Guards across · actors down    /    '+bad.filter(vis).length+' visible failures    /    all failed guards  '+(bad.join(', ')||'none')
}
$('step').oninput=$('col').onchange=trace
for(let [id,v] of [['home',0],['end',999],['minus',-1],['plus',1]])$(id).onclick=()=>{$('step').value=Math.abs(v)===1?val('step')+v:v;trace()}
$('flat').onclick=()=>reset(true);$('iso').onclick=()=>reset()
$('png').onclick=()=>{render();let a=document.createElement('a');a.download='trace-'+val('step')+'.png';a.href=gl.domElement.toDataURL();a.click()}
function menu(){
 let n=val('case')-1,x=C[n],z='',cc={'1':'#9ccbd2','4':'#516799','14':'#188075','61':'#c47c49','614':'#893e42'}
 $('which').textContent=(n+1)+' / 45     '+x.groups.join(' · ')
 $('word').textContent=x.word
 for(let i of R(3)){
  let X=12+310*i
  for(let j of R(8))z+=txt(X+49+31*j,60,'L'+j,j===2||j===3?o:ink,13,'middle',700)
  for(let k of R(15)){
   let ix=15*i+k,y=72+20*k
   if(ix===n)z+=rect(X,y-2,285,21,'#f9cb72')
   z+=txt(X+28,y+13,ix+1,ink,12,'end')
   C[ix].groups.forEach((v,j)=>z+=rect(X+35+31*j,y,29,17,cc[v])+txt(X+49+31*j,y+13,v,v==='1'?ink:white,12,'middle'))
  }
 }
 for(let [i,l] of Object.keys(cc).entries())z+=rect(25+96*i,10,18,18,cc[l])+txt(51+96*i,25,l)
 z+=txt(526,25,'L2 · 93 · L3   becomes a single left prefix',o,16)
 let suffix=['93805','93805','93','9380','938','93','9','']
 let y=402
 for(let j of R(8)){
  let X=67+j*116
  z+=txt(X,y,x.groups[j],cc[x.groups[j]],20,'middle',700)
  R(suffix[j].length).forEach(k=>{let Y=y+28+k*24
   if(k)z+=line(X,Y-24,X,Y,'#afc7ce',2)
   z+=dot(X,Y,10,ink)+txt(X,Y+5,suffix[j][k],white,13,'middle')})
 }
 z+=dot(299,478,10,'#fff',o)+txt(299,483,'8',o,13,'middle')+txt(299,509,'omitted',o,13,'middle')
 put('cases',545,z)
}
$('case').oninput=menu
function layers(){
 let m=val('round'),[fwd,hit,back]=H[val('mode')][m],x=i=>74+835*i/m,y=n=>280-28*Math.log10(1+n)
 let z=txt(19,24,m+' rounds   /   budget '+(val('mode')<2?163:167),ink,17)+txt(320,24,'Projected '+(hit?'hit':'miss'),g,17)+txt(607,24,hit?'Full search   ·   zero returns':'Full search unnecessary',o,17)
 for(let i of [0,2,4,6,8])z+=line(74,280-i*28,920,280-i*28,f,2)+txt(66,285-28*i,i?'10^'+i:'0',ink,13,'end')
 for(let i of R(m+1)){
  z+=rect(x(i)-11,y(fwd[i]||0),10,280-y(fwd[i]||0),g)+rect(x(i)+1,y(back[i]||0),10,280-y(back[i]||0),o)+txt(x(i),301,i,ink,14,'middle')
 }
 put('layers',343,z+txt(72,332,'Boundary index     /     green   forward keys     ·     orange   reverse matrices     /     log₁₀(1 + count)',ink,15))
}
$('round').oninput=$('mode').onchange=layers
let alpha=0
function memory(best=false){
 let [d,e,b,n,p,w]=M[val('dim')-1],last=d===255
 if(best){alpha=w||0;$('mix').value=alpha*1e6}else alpha=val('mix')/1e6
 $('mix').disabled=last
 let fp=last?e:(1-alpha)/(255*d)+p*alpha,fn=last?e:n*alpha
 if(best)ck(Math.abs(fp-fn)<1e-12&&Math.abs(fn-e)<1e-12)
 $('point').textContent=d+' dimensions  ·  '+Math.ceil(Math.log2(d))+' qubits suffice  ·  optimum '+(100*e).toPrecision(7)+'%'
 $('readout').textContent=last?'Full simplex, acceptance scaled by 65025 / 65026':(100*alpha).toFixed(4)+'% tilted  ·  false accept '+(100*fp).toPrecision(5)+'%  ·  miss '+(100*fn).toPrecision(5)+'%  ·  worst / optimum '+(Math.max(fp,fn)/e).toFixed(4)
 let z=txt(17,28,'Optimal worst error',ink,18,'start',700)+txt(525,28,last?'Final measurement':'Competing errors  /  optimum',ink,18,'start',700)
 let x=v=>86+367*Math.log2(v)/8,y=v=>285-226*Math.log10(1e5*v)/2.4
 for(let a of [1,2,4,8,16,32,64,128,255])z+=txt(x(a),309,a,ink,14,'middle')+line(x(a),48,x(a),285,f)
 for(let a of [.00001,.0001,.001])z+=line(83,y(a),455,y(a),f,2)+txt(73,y(a)+5,(100*a)+'%',ink,14,'end')
 for(let [k,v] of M.slice(1))z+=line(x(k-1),y(M[k-2][1]),x(k),y(v),g,3)
 z+=dot(x(d),y(e),6,o)+txt(270,338,'Coherent dimension  ·  log₂ scale',ink,14,'middle')
 if(!last){
  let a=1/(255*d*e),m=Math.max(a,n/e),Y=r=>285-227*r/m,X=r=>556+362*r
  for(let r of [0,1,m])z+=line(555,Y(r),920,Y(r),f,2)+txt(544,Y(r)+5,r.toFixed(2),ink,13,'end')
  z+=line(X(0),Y(a),X(1),Y(p/e),u,3)+line(X(0),Y(0),X(1),Y(n/e),o,3)+line(X(alpha),46,X(alpha),285,ink,1.5)
  z+=dot(X(w),Y(1),7,'white',g)+dot(X(alpha),Y(fn/e),4,o)+dot(X(alpha),Y(fp/e),4,u)
  for(let r of [0,.25,.5,.75,1])z+=txt(X(r),309,r,ink,14,'middle')
  z+=txt(556,338,'Tilted share',ink,14)+txt(702,338,'false accept',u)+txt(865,338,'miss',o)
 }else z+=txt(520,168,'Equal rates of 1 / 65,026',g,25)
 put('memory',355,z)
}
$('dim').oninput=$('best').onclick=()=>memory(true);$('mix').oninput=()=>memory(false)
trace();menu();layers();memory(true)
window.proof={gl:!!gl,memory,trace,menu,layers}
const {live,w169}=window.DATA
let wide=false
function roc(){
 let [d,err,b]=M[val('dim')-1],k=Math.sqrt(1-d/256),l=(1-k)/d,v=1-l,p=(d-1)*l*l
 let s0=((v*v+p)/v)**2,s1=((v*v+p/b)/v)**2,f1=(1+p/(v*b)**2-s1)/255
 function risk(s){
  if(d===255||s<=s0)return s/255**2
  if(p&&s<s1)return (1-s+(Math.sqrt(s)-v)**2/p)/255
  return f1+(s-s1)*(1/(255*d)-f1)/(1-s1)
 }
 let start=wide?0:Math.max(0,1-Math.max(.0001,(1-s0)*1.4))
 let mx=risk(1),min=risk(start),y=t=>271-214*(risk(t)-min)/(mx-min),x=t=>112+780*(t-start)/(1-start)
 let z=txt(22,28,'False accepts × 65,025  /  d = '+d,ink,17,'start',700)+txt(469,28,'Scaled',u)+txt(570,28,'Tilted',g)+txt(655,28,'Mixture',o)+txt(778,28,'Minimax',ink)
 for(let i of R(5)){
   let a=min+i*(mx-min)/4,s=start+i*(1-start)/4
   z+=line(112,271-i*53.5,894,271-i*53.5,f,2)+txt(99,276-i*53.5,(a*65025).toPrecision(5),ink,13,'end')+txt(x(s),295,s.toFixed(6),ink,14,'middle')
 }
 let col=s=>d===255||s<=s0?u:s<s1?g:o
 let prev=start
 for(let j=1;j<=950;j++){
  let t=start+(1-start)*j/950;z+=line(x(prev),y(prev),x(t),y(t),col(t),3);prev=t
 }
 let s=start+(1-start)*val('sense')/1000
 z+=dot(x(1-err),y(1-err),6,ink)+line(x(s),48,x(s),271,ink,1)+dot(x(s),y(s),7,'white',col(s))+txt(506,328,'Required detection probability',ink,15,'middle')
 ck(Math.abs(risk(1-err)-err)<1e-11)
 $('rate').textContent='True positive '+s.toFixed(7)+'  ·  false positive '+risk(s).toPrecision(7)+'  ·  miss '+(1-s).toPrecision(5)
 put('roc',343,z)
}
$('dim').oninput=()=>{memory(true);roc()}
$('sense').oninput=roc;$('range').onclick=()=>{wide=!wide;$('range').textContent=wide?'Magnify':'Full range';roc()}
const signs=live.guards.map(y=>w169.map((_,j)=>{
 let x=0,b=0,c=0
 for(let k of R(169)){
  let i=w169[(k+j)%169]
  if((bit(y,i)^par(x&A[i]))){b^=par((x&A[i])>>(i+1));c^=bit(x,i);x^=1<<i}
 }
 ck(x===0);return b+2*(b^c)
}))
function route(show=true){
 let i=val('label')-1,z='',dep=0
 for(let j of [0,1]){
  let node=live.tree,pool=R(1023),x=j*469+17,d=0,c=j?o:g
  z+=txt(x,25,j?'Corrected · fixed':'Normalized · adaptive',c,19,'start',700)
  for(let [t,k] of ['Round','Offset','Zero','One','Bit'].entries())z+=txt(x+[24,97,182,303,420][t],57,k,ink,14,'middle')
  while(pool.length>1){
   let off=j?live.coherent[d]:node[0],a=bit(signs[i][off],j),b=[[],[]]
   for(let l of pool)b[bit(signs[l][off],j)].push(l)
   let y=84+d*28
   if(show){
    z+=txt(x+24,y,d+1,ink,15,'middle')+txt(x+97,y,off,ink,15,'middle')
    for(let n of [0,1]){
     let X=x+145+n*119
     z+=rect(X,y-13,97*Math.log2(b[n].length+1)/10,16,n===a?c:f)+txt(X+102,y,b[n].length,ink,13,'start')
    }
    z+=dot(x+420,y-5,11,c)+txt(x+420,y,a,white,14,'middle',700)
   }
   pool=b[a];if(!j)node=node[1+a]
   d++;ck(d<12)
  }
  ck(pool[0]===i&&(j||node===i))
  if(!j)dep=d
 }
 if(show){
  put('route',389,z)
  $('live').textContent='Mask '+live.guards[i]+'   ·   '+dep+' adaptive rounds   ·   10 fixed corrected readings'
 }
 return dep
}
$('label').oninput=()=>route()
window.proof.route=route
roc();route()
function mul(a,b){
 let r=0;while(a){if(a&1)r^=b;b<<=1;if(b>=16)b^=19;a>>=1}return r
}
const hex=t=>t.toString(16).toUpperCase().padStart(2,'0')
function design(){
 let a=val('first'),b=val('second')
 if(a===b){b=(a+1)%256;$('second').value=b}
 let d=a^b,S=new Set(R(16).map(t=>a^mul(t,d&15)^(mul(t,d>>4)<<4)))
 ck(S.size===16&&S.has(a)&&S.has(b))
 let z=txt(24,24,'A shared line for '+hex(a)+' and '+hex(b),ink,18,'start',700)
 for(let k of R(16)){
   z+=txt(58+24*k,58,hex(k)[1],ink,14,'middle')+txt(32,86+24*k,hex(k)[1],ink,14,'end')
   for(let j of R(16)){
    let t=k*16+j,x=58+24*j,y=81+24*k
    z+=dot(x,y,t===a||t===b?9:S.has(t)?6.8:4.2,S.has(t)?o:'#88bfb9',t===a||t===b?ink:S.has(t)?o:'#88bfb9')
   }
 }
 z+=txt(492,45,'Exact classical register sizes',ink,19,'start',700)
 for(let [i,[size,n,bits]] of [[1,32640,15],[3,5440,13],[15,272,9],[255,1,0]].entries()){
  let y=99+i*72
  z+=txt(492,y,'d = '+size,ink,16)+txt(592,y,fmt(n)+' outcomes',ink,16)+txt(910,y,bits+' bits',ink,16,'end')
  z+=rect(492,y+12,418,11,f)+rect(492,y+12,418*bits/15,11,i===2?o:g)
 }
 z+=txt(492,395,'Every direction gives 16 disjoint lines.',g,16)+txt(492,422,'17 directions × 16 lines = 272 reports.',g,16)
 $('pair').textContent='Line members in hex   ·   '+Array.from(S).sort((i,j)=>i-j).map(hex).join('  ')
 put('design',467,z)
}
$('first').oninput=$('second').oninput=design;design()
function graph(){
 let {b,rows,summary:[m,count,big,best]}=window.DATA.stats[val('budget')]
 let top=rows.length-1
 $('radius').max=top
 let i=val('radius'),x=k=>55+510*k/top,y=v=>315-27*Math.log10(v)
 let z=txt(20,27,'Budget '+b,ink,18,'start',700)+txt(187,27,'Ball',u)+txt(261,27,'Requested',g)+txt(395,27,'Full matrices',o)
 for(let j of [0,2,4,6,8,10])z+=line(55,315-j*27,570,315-j*27,f,2)+txt(49,320-j*27,j?'10^'+j:1,ink,13,'end')
 for(let a of [0,10,20,30,40,50,60,top])z+=txt(x(a),338,a,ink,14,'middle')
 z+=line(x(i),43,x(i),315,ink,1)
 for(let [s,c] of [[2,u],[5,o],[4,g]]){
  for(let j=1;j<=top;j++)z+=line(x(j-1),y(rows[j-1][s]),x(j),y(rows[j][s]),c,2.5)
  z+=dot(x(i),y(rows[i][s]),4,c)
 }
 z+=rect(599,14,339,333,'#f3f8f6')+txt(619,44,'Layer '+i,ink,19,'start',700)
 for(let [j,[a,k]] of [['New states',1],['Ball',2],['Opposite pairs',3],['Requested',4],['Full matrices',5],['Largest list',6]].entries())z+=txt(619,77+27*j,a)+txt(917,77+27*j,fmt(rows[i][k]),ink,16,'end',700)
 z+=line(614,230,918,230,'#bbcfc9')+txt(619,258,'Final meetings')+txt(917,258,fmt(m),ink,16,'end')+txt(619,290,'Lift pairs')+txt(917,290,fmt(count),ink,16,'end')+txt(619,323,'Minimum completed',g)+txt(917,323,best,g,21,'end',700)
 put('join',368,z)
 $('joinval').textContent='Largest endpoint list  '+big+'   ·   retained correction minimum  '+summaryAt(val('budget'))+'   ·   outside budget  '+b
}
function summaryAt(i){return window.DATA.stats[i].summary[4]}
$('budget').onchange=()=>{$('radius').max=window.DATA.stats[val('budget')].rows.length-1;$('radius').value=$('radius').max;graph()}
$('radius').oninput=graph;graph()

$('trial').onchange=()=>{
 word=val('trial')?w169:W
 Y=R(11).map(j=>[0])
 word.forEach((i,k)=>Y.forEach((p,j)=>p.push(p[k]^(((i===j)^par(A[i]&p[k]))<<i))))
 if(val('trial'))ck(Y.every((p,j)=>p[169]===target(j)))
 for(let [j,a] of trails.entries()){
   a.pts=Y[j].map((x,t)=>new T.Vector3(t*82.68/word.length-41,wt(x)*3-13,(j-5)*5))
   a.path.geometry.dispose();a.path.geometry=new T.BufferGeometry().setFromPoints(a.pts)
 }
 $('step').max=word.length;$('step').value=word.length;trace()
}
