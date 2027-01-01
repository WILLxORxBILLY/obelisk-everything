import * as T from 'three'
import {OrbitControls} from 'three/examples/jsm/controls/OrbitControls.js'
const {cases,scale,rot}=window.DATA,$=s=>document.getElementById(s),R=n=>Array.from({length:n},(_,i)=>i),ck=b=>{if(!b)throw Error('failed identity')},fmt=n=>n.toLocaleString('en-US')
const ink='#143441',g='#007968',o='#ba4a20',u='#546da8',f='#e1ecee',white='#fff'
const txt=(x,y,t,c=ink,s=15,a='start',w=500)=>'<text x="'+x+'" y="'+y+'" font-size="'+s+'" font-weight="'+w+'" fill="'+c+'" text-anchor="'+a+'">'+t+'</text>'
const rect=(x,y,w,h,c)=>'<rect x="'+x+'" y="'+y+'" width="'+w+'" height="'+h+'" fill="'+c+'"/>'
const line=(x,y,X,Y,c,w=1)=>'<path d="M'+x+' '+y+'L'+X+' '+Y+'" stroke="'+c+'" stroke-width="'+w+'"/>'
const dot=(x,y,r,c,stroke=c)=>'<circle cx="'+x+'" cy="'+y+'" r="'+r+'" stroke="'+stroke+'" fill="'+c+'" stroke-width="2"/>'
const svg=(w,h,z)=>'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 '+w+' '+h+'" style="font-family:DejaVu Sans,sans-serif">'+rect(0,0,w,h,white)+z+'</svg>'
function options(el,vals,v){$(el).replaceChildren(...vals.map(x=>new Option(x[0],x[1])));$(el).value=v}
const host=$('stage'),colors=[0x32c9b0,0x80a8e6,0xffaa69,0xd4f7cc,0xf38885]
let gl,cam,scene,orbit,root,bar,timer,c,N,m,W,L,steps
function render(){if(gl)gl.render(scene,cam)}
function resize(){if(!gl)return
 let w=host.clientWidth,h=host.clientHeight,r=w/h,v=Math.max(27,55/r)
 Object.assign(cam,{top:v,bottom:-v,left:-r*v,right:r*v});cam.updateProjectionMatrix();gl.setSize(w,h);render()}
function reset(flat=false){if(!gl)return;cam.position.set(flat?0:34,flat?0:55,132);orbit.target.set(0,0,0);cam.zoom=1;orbit.update();resize()}
try{
 gl=new T.WebGLRenderer({antialias:true,preserveDrawingBuffer:true});gl.setPixelRatio(Math.min(2,devicePixelRatio));host.append(gl.domElement)
 scene=new T.Scene();scene.background=new T.Color(0x0c2231)
 cam=new T.OrthographicCamera(-50,50,25,-25,.1,1000)
 orbit=new OrbitControls(cam,gl.domElement);orbit.minZoom=.6;orbit.maxZoom=10;orbit.addEventListener('change',render)
 scene.add(new T.HemisphereLight(0xf6ffff,0x718494,2))
 let lamp=new T.DirectionalLight(0xfff9e3,3);lamp.position.set(-20,70,65);scene.add(lamp)
 bar=new T.Mesh(new T.BoxGeometry(.4,41,8),new T.MeshBasicMaterial({color:0xff935d,opacity:.73,transparent:true}));scene.add(bar)
 reset();new ResizeObserver(resize).observe(host)
}catch(e){gl=null;host.innerHTML='WebGL unavailable. The event plots and data are still active.'}
function build(){
 if(!gl)return
 if(root){scene.remove(root);root.traverse(a=>{if(a.geometry)a.geometry.dispose();if(a.material)a.material.dispose()})}
 root=new T.Group();scene.add(root)
 const Y=i=>36*(i/(N-1)-.5),X=i=>96*(i/W.length-.5),cut=Y(N-m-.5)
 const plane=new T.Mesh(new T.BoxGeometry(98,.18,10),new T.MeshBasicMaterial({color:0xffb067,transparent:true,opacity:.65}))
 plane.position.y=cut;root.add(plane)
 let slots=R(N),positions=[R(N)]
 for(let a of W){
  if(a>=7)[slots[a-7],slots[a-6]]=[slots[a-6],slots[a-7]]
  positions.push(R(N).map(i=>slots.indexOf(i)))
 }
 for(let i=0;i<N;i++){
  let pts=[new T.Vector3(-48,Y(i),0)]
  for(let k=0;k<W.length;k++){
   let a=positions[k][i],b=positions[k+1][i],D=b-a
   if(!D&&k+2<=W.length&&positions[k+2][i]===b)continue
   for(let t of (D?[.2,.4,.5,.6,.8,1]:[1]))pts.push(new T.Vector3(X(k+t),Y(a+D*t*t*(3-2*t)),D*3*16*t*t*(1-t)*(1-t)))
  }
  // Parameterize by segment so even a short crossing receives the same sampling.
  let path=new T.Curve();path.getPoint=t=>{let z=t*(pts.length-1),a=Math.min(Math.floor(z),pts.length-2);return pts[a].clone().lerp(pts[a+1],z-a)}
  path.getPointAt=path.getPoint
  let pick=+$('wire').value,dim=pick>=0&&i!==pick
  let geo=new T.TubeGeometry(path,2*(pts.length-1),Math.max(.063,1.98/N),7,false)
  let mesh=new T.Mesh(geo,new T.MeshStandardMaterial({color:colors[i%5],opacity:dim?.09:1,transparent:dim,roughness:.38,depthWrite:!dim}));root.add(mesh)
 }
 render()
}
const pay={early:g,late:u,input:'#aa5526',output:'#844283'}
const kind={early:'Resident · first rank',late:'Resident · quotient rank',input:'Two initial wires',output:'A final wire',flat:'Unchanged order',down:'Decreasing order',up:'Other increase',head:'Within head',cut:'Boundary exchange'}
const when=(t)=>60+900*t/W.length
function update(){
 let v=+$('time').value,[t,r,k,p,P,s,delta,change,U,D,V]=c.rows[v-1]
 if(gl){bar.position.x=96*((t-.5)/W.length-.5);render()}
 $('type').textContent=kind[k]
 $('at').textContent='Call '+t+' / '+W.length+'    •    actor '+r+'    •    p = '+p+'    •    V = '+V
 const slotX=i=>40+i*435/Math.max(1,m-1)
 let a=txt(10,19,'Near → far   /   pivot labels',ink,16)
 P.forEach((l,i)=>{
   const y=41+115*(c.n-l)/(c.n+8+c.j)
   a+=line(slotX(i),176,slotX(i),y,'#d5dde2',1.5)+dot(slotX(i),y,Math.min(13,185/m),l<=0?'#77858c':l<=p?o:g)
   a+=txt(slotX(i),y+4,l,white,Math.min(13,179/m),'middle',700)
   a+=txt(slotX(i),199,s[i]<0?'I':s[i],ink,Math.min(14,185/m),'middle')
 })
 $('instant').innerHTML=svg(512,237,a+txt(10,228,'Entry call    •    I = initial resident',ink,15))
 $('detail').textContent='Green tests use initial coordinates. Rust tests target final slots. Gray marks the remaining basis. At this call the flag adjustment is '+change+' and the operation changes V by '+delta+'.'
 let z='',x=when
 for(let i=0;i<5;i++){
   let y=211-37*i
   z+=line(60,y,960,y,f)+txt(49,y+4,Math.round(c.S*.6*i/4),ink,12,'end')
 }
 const y=v=>211-148*v/(c.S*.6)
 let up='M60 211',dn=up,prior=0
 c.rows.forEach(([t,r,k,p,P,s,delta,change,U,D,V])=>{
    if(p!==prior)z+=line(x(t),32,x(t),280,'#d69821',2)
    prior=p
    up+='L'+x(t)+' '+y(U);dn+='L'+x(t)+' '+y(D)
    if(pay[k])z+=line(x(t),238+Object.keys(pay).indexOf(k)*13,x(t),248+Object.keys(pay).indexOf(k)*13,pay[k],2)
 })
 z+=txt(60,20,'Increasing exchanges',g,16,'start',700)+txt(300,20,'Decreasing exchanges',u,16,'start',700)+txt(960,20,'Cumulative exterior counts',ink,15,'end')
 z+='<path d="'+up+'" fill="none" stroke="'+g+'" stroke-width="2.5"/><path d="'+dn+'" fill="none" stroke="'+u+'" stroke-width="2.5"/>'
 z+=line(x(v),30,x(v),289,ink,1.4)+dot(x(v),y(U),4,g)+dot(x(v),y(D),4,u)
 ;['Raw','Quot.','Input','Final'].forEach((a,i)=>z+=txt(49,248+13*i,a,Object.values(pay)[i],12,'end',700))
 for(let j=0;j<=4;j++){let t=Math.floor(W.length*j/4);z+=txt(x(t),311,t,ink,14,'middle')}
 $('history').innerHTML=svg(1000,321,z)
 $('bill').textContent='At call '+v+'   •   '+U+' increases and '+D+' decreases. Full period   •   '+c.S+' exterior swaps, '+c.I+' input payments, '+c.A+' internal payments and '+c.F+' final payments.'
}
function life(){
 let s=+$('resident').value,E=c.E[s],x=when
 let z=rect(x(s),33,x(E.stop)-x(s),30*c.n+8,'#def3eb')+line(x(c.f.at(-1)),32,x(c.f.at(-1)),43+30*c.n,o,1.7)
 c.f.forEach((a,i)=>{
   let y=52+30*i,b=c.l[i],high=i>=E.cut
   z+=txt(39,y+4,i+1,ink,14,'middle')+line(60,y,960,y,'#cedde0')
   z+=line(60,y,x(a),y,high?g:'#9eb1b8',5)+line(x(b),y,960,y,high?u:'#9eb1b8',5)
   z+=dot(x(a),y,5,high?g:'#9eb1b8')+dot(x(b),y,5,high?u:'#9eb1b8')
 })
 z+=txt(60,20,'First departure',g,16,'start',700)+txt(480,20,'Lifetime  '+s+' → '+E.stop,ink,16,'middle')+txt(960,20,'Final entry',u,16,'end',700)
 $('life').innerHTML=svg(1000,61+c.n*30,z)
 $('explain').textContent='Labels above '+E.cut+' are high. The shaded interval contains '+E.need+' high first exits. The rust line ends input collection. This resident earns '+E.pre+' rank gains before the line and '+E.post+' quotient gains after it. The quotient excludes '+E.miss+' ordinary gains.'
}
function choose(){
 c=cases[+$('case').value];({W,N}=c);m=N-c.j
 $('time').max=W.length;$('time').value=Math.min(55,W.length)
 options('wire',[['All',-1],...R(N).map(i=>[i+1,i])],-1)
 let res=Object.keys(c.E);options('resident',res.map(i=>[i,i]),res.sort((a,b)=>c.E[b].need-c.E[a].need)[0])
 build();update();life();windowchart()
}
options('case',cases.map((a,i)=>['d = '+(a.N+7)+' · start '+a.start+' · cut '+a.j,i]),0)
$('case').onchange=choose;$('wire').onchange=build;$('resident').onchange=life
$('flat').onclick=()=>reset(true);$('iso').onclick=()=>reset()
function set(t){$('time').value=t;update()}
$('prev').onclick=()=>set(+$('time').value-1);$('next').onclick=()=>set(+$('time').value+1)
$('visit').onclick=()=>set($('resident').value)
$('history').onclick=e=>{let b=$('history').getBoundingClientRect();set(Math.round((((e.clientX-b.left)/b.width)*1000-60)*W.length/900))}
$('time').oninput=update
function jump(fn){let i=+$('time').value;set((c.rows.find((r,k)=>k>=i&&fn(r,k))||c.rows.find(fn)||[1])[0])}
$('jump').onclick=()=>jump(r=>pay[r[2]])
$('change').onclick=()=>jump((r,k)=>r[3]!== (c.rows[k-1]?.[3]||0))
$('csv').onclick=()=>{
 let s='call,actor,kind,p,pivots,entries,delta,flagDelta,U,D,V\n'+c.rows.map(r=>r.map(x=>Array.isArray(x)?x.join(' '):x).join(',')).join('\n')
 let a=document.createElement('a');a.download='ledger.csv';a.href=URL.createObjectURL(new Blob([s]));a.click();setTimeout(()=>URL.revokeObjectURL(a.href),500)}
$('png').onclick=()=>{if(gl){let a=document.createElement('a');a.download='carriers.png';a.href=gl.domElement.toDataURL();a.click()}}
$('png').disabled=!gl
function windowchart(){
 let z='',dx=880/c.n,top=Math.max(1,...c.windows)
 c.windows.forEach((v,i)=>{
  let x=70+dx*i,l=c.L[i]
  z+=rect(x,206-v*165/top,dx*.82,165*v/top,'#adc2df')+rect(x,206-l*(l-1)/2*165/top,dx*.82,l*(l-1)/2*165/top,g)+txt(x+dx*.41,228,i+1,ink,15,'middle')+txt(x+dx*.41,198-v*165/top,'×'+l,ink,13,'middle')
 })
 $('short').innerHTML=svg(990,245,z+txt(70,18,'Available swaps',u,16,'start',700)+txt(390,18,'Pair floor',g,16,'start',700)+txt(740,18,'× departures',ink,16))
 $('windowinfo').textContent='For each first exit i, count surviving internal residents that leave by the next '+c.h+' first exits and before collection ends. Total demand '+c.short+'. A group of L departures needs at least L(L−1)/2 slots of inward travel. Blue bars measure available swaps in that window.'
}
choose()
function plot(){
 let i=+$('size').value,x=t=>60+t*58,y=t=>328-253*(t-.7)/1.3,z=''
 for(let v of [.75,1,1.25,1.5,1.75,2])z+=line(60,y(v),930,y(v),v===2?ink:f,1.4)+txt(49,y(v)+4,v,ink,14,'end')
 z+=line(x(i),52,x(i),330,ink)
 ;[o,u,g,"#863f80"].forEach((col,k)=>{
   z+=txt(60+240*k,23,['Causal','Flag · 19','Windows · 20','Controller'][k],col,17,'start',700)
   let last
   scale.forEach((v,t)=>{
     let Y=y(v[k+1]/v[0]**2)
     if(t)z+=line(x(t-1),last,x(t),Y,col,2)
     z+=dot(x(t),Y,t===i?5:3,col);last=Y
     if(!k)z+=txt(x(t),350,5+t,ink,14,'middle')
   })
 })
 $('graph').innerHTML=svg(990,389,z+txt(495,380,'Dimension exponent   /   d = 2ⁿ',ink,16,'middle'))
 let [d,a,old,b,w,h]=scale[i];b=Math.max(old,b)
 $('finite').textContent='d = '+fmt(d)+'   •   '+fmt(b)+' ≤ path price ≤ '+fmt(w)+'   •   normalized interval '+(b/d**2).toFixed(5)+' to '+(w/d**2).toFixed(5)+'   •   '+fmt(h)+' improved steps'
}
$('size').oninput=plot;plot()
let mask=15
function classify(){
 const C=rot.codes.map(v=>v&mask),z0=txt(14,26,'Start',ink,15);let z=z0
 C.forEach((v,i)=>{
 let x=128+78*i,bad=C.filter(w=>w===v).length>1
 z+=txt(x,26,rot.guard[i],ink,16,'middle')+txt(x,225,v,bad?o:g,17,'middle',700)
 if(bad)z+='<rect x="'+(x-29)+'" y="38" width="58" height="200" fill="none" stroke="'+o+'" stroke-width="2"/>'
 R(4).forEach(j=>z+=dot(x,62+j*39,11,v>>j&1?g:white,mask>>j&1?g:'#cdd8dd'))
 })
 rot.starts.forEach((s,j)=>{z+=txt(28,67+j*39,s,ink,17);$('toggles').children[j].classList.toggle('active',!!(mask>>j&1))})
 $('codes').innerHTML=svg(990,245,z+txt(14,225,'Code',ink,15))
 $('distinct').textContent=new Set(C).size+' distinguishable classes of 11. Filled circles encode negative signs. Codes retain the original bit positions.'
}
rot.starts.forEach((t,j)=>{let b=document.createElement('button');b.textContent='Start '+t;b.onclick=()=>{mask^=1<<j;classify()};$('toggles').append(b)})
classify()
window.audit19={gl:!!gl,choose,set,life,plot,classify}

let chosen=127
function viewtree(){
 let a=window.DATA.trees[+$('example').value],i=+$('leaf').value,l=a.leaves[i],x=j=>30+928*j/(a.W.length-1),v=a.V[i],z='',cost=1
 let span=Math.max(...a.matches.map(([j,k])=>k-j))
 for(let [j,k]of a.matches){
  if(j===k)continue
  let hit=j<l&&l<k
  if(hit)cost+=2
  let Y=205-185*Math.sqrt((k-j)/span)
  z+='<path d="M'+x(j)+' 205 C'+x(j)+' '+Y+' '+x(k)+' '+Y+' '+x(k)+' 205" stroke="'+(hit?o:'#99aec4')+'" fill="none" stroke-width="'+(hit?2:1.5)+'"/>'
 }
 let key=0
 a.leaves.forEach((t,k)=>{
   let y=236+26*(k%2)
   z+=dot(x(t),205,4,k===i?o:g)+line(x(t),211,x(t),y-13,g)+txt(x(t),y,k+1,k===i?o:g,14,'middle',700)
 })
 $('arch').innerHTML=svg(990,276,z+txt(28,19,'Call pairs  /  '+a.W.length+' positions',ink,16,'start',700)+txt(954,19,'Leaf '+(i+1)+'   •   actor '+a.W[l],o,16,'end',700))
 let sum=R(a.G.length).map(()=>0)
 a.V.forEach((v,j)=>{if(chosen>>j&1)sum=sum.map((a,t)=>a^(v>>t&1?v:0))})
 let m=a.G.length,h=163/m
 z=''
 ;[a.G,R(m).map(t=>v>>t&1?v:0),sum,R(m).map(t=>a.r>>t&1?a.r:0)].forEach((Y,k)=>{
  let X=55+234*k;z+=txt(X+81,20,['Comparison','Selected square','Binary sum','Target'][k],ink,16,'middle',700)
  Y.forEach((y,j)=>R(m).forEach(t=>z+=rect(X+t*h,36+j*h,h-1,h-1,(y>>t&1)?[u,o,g,ink][k]:f)))
 })
 $('tensor').innerHTML=svg(990,212,z)
 let good=sum.every((x,j)=>x===(a.r>>j&1?a.r:0))
 $('treeinfo').textContent='Root mask '+v+'   •   '+cost+' calls for this branch alone   •   radical '+a.r+'   •   '+(good?'Residual matches exactly.':'Incomplete residual.')
 R(7).forEach(j=>$('terms').children[j].classList.toggle('active',!!(chosen>>j&1)))
}
R(7).forEach(j=>{let b=document.createElement('button');b.textContent='Leaf '+(j+1);b.onclick=()=>{chosen^=1<<j;viewtree()};$('terms').append(b)})
options('example',window.DATA.trees.map((a,i)=>[['Ten A','Ten B','Sparse A','Sparse B','Sparse C','Sparse D','Path · d = 12'][i]+'   /   '+a.W.length+' calls',i]),6)
options('leaf',R(7).map(i=>[i+1,i]),3)
$('example').onchange=()=>{chosen=127;viewtree()};$('leaf').onchange=viewtree
viewtree()
