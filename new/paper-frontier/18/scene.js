import * as T from 'three'
import {OrbitControls} from 'three/examples/jsm/controls/OrbitControls.js'
const {cases,old,native,fixture}=window.DATA,$=s=>document.getElementById(s),R=n=>Array.from({length:n},(_,i)=>i),ck=b=>{if(!b)throw Error('failed identity')},fmt=n=>n.toLocaleString('en-US')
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
function paint(){
 let t=+$('time').value-1,{k,ev}=L,[a,b,e,ages,wait]=ev[t]
 if(gl){bar.position.x=96*((steps[t]-.5)/W.length-.5);render()}
 $('title').textContent='Cut event '+(t+1)+' of '+k
 $('label').textContent='Step '+steps[t]+' / '+W.length+'   •   '+e+' older residents overtaken by this arrival'
 let z=txt(187,21,'Age',g,17,'end',700)+txt(264,21,'Wait',u,17,'start',700)+txt(226,21,'Slot',ink,13,'middle')
 let h=Math.min(32,256/m)
 for(let j=0;j<m;j++){
  let y=33+j*h,x=180/k
  z+=rect(206-x*ages[j],y,ages[j]*x,h-3,ages[j]===a?g:'#84c9bc')+rect(246,y,x*wait[j],h-3,wait[j]===b?u:'#a9bce6')
  z+=txt(226,y+h*.67,N-m+j+1,ink,Math.min(15,h*.77),'middle')+txt(200-ages[j]*x,y+h*.67,ages[j],g,Math.min(13,h*.75),'end')+txt(250+wait[j]*x,y+h*.67,wait[j],u,Math.min(13,h*.75))
 }
 $('clocks').innerHTML=svg(460,h*m+47,z)
 $('holds').innerHTML='Second-oldest age <b>'+a+'</b> + longest wait <b>'+b+'</b> = <b>'+(a+b)+'</b> &lt; '+k+'. The longest wait can belong to the oldest arrival.'
 let X=i=>45+(i+.5)*1015/k,Y=v=>153-111*v/k
 z=txt(46,20,'Age + wait',ink,16,'start',700)+txt(319,20,'Age',g)+txt(418,20,'Wait',u)+txt(1050,20,'Ceiling  k = '+k,o,16,'end',700)+line(45,42,1060,42,o,2)
 for(let j of [0,1])z+=txt(34,Y(j*k)+5,j*k,ink,13,'end')
 for(let i=0;i<k;i++){
  let [s,v]=ev[i];z+=rect(X(i)-450/k,Y(s),900/k,153-Y(s),g)+rect(X(i)-450/k,Y(s+v),900/k,Y(s)-Y(s+v),u)
 }
 z+=line(X(t),36,X(t),157,o,3)+txt(X(t),177,t+1,o,15,'middle',700)
 $('events').innerHTML=svg(1100,187,z)
 $('price').innerHTML='<b>'+L.I+'</b> overtakes &nbsp; · &nbsp; <b>'+L.S+'</b> deeper swaps &nbsp; · &nbsp; '+L.S+' + '+L.I+' ≥ '+k*(m-1)+' &nbsp; · &nbsp; 2 × '+L.I+' ≤ '+k*(k-2*m+2)
}
function pause(){clearInterval(timer);timer=null;$('play').textContent='Play'}
function choose(refresh=true){
 pause();c=cases[+$('scale').value];N=c.N;let mode=$('kind').value
 if(refresh){options('suffix',R(N-2).map(i=>[i+2,i+2]),Math.ceil(N*.65));options('wire',[['All',-1],...R(N).map(i=>[i+1,i])],-1)}
 m=+$('suffix').value;L=c[mode][m-2];W=mode==='full'?c.W:c.P
 steps=W.map((v,i)=>v===N-m+6?i+1:0).filter(Boolean);ck(steps.length===L.k)
 $('time').max=L.k;$('time').value=Math.ceil(L.k*.33)
 $('detail').textContent=mode==='full'?'The word uses '+W.length+' calls on dimension '+(N+7)+'. Spikes mark bursts of exchanges between long intervals of head work.':'These '+W.length+' swaps meet the temporal reachability test. They cannot realize the full trace with a fixed linear head at large N.'
 build();paint()
}
$('time').oninput=paint;$('kind').onchange=()=>choose(false);$('scale').onchange=()=>choose();$('suffix').onchange=()=>choose(false);$('wire').onchange=build
$('iso').onclick=()=>reset();$('flat').onclick=()=>reset(true)
function move(d){$('time').value=(+$('time').value-1+d+L.k)%L.k+1;paint()}
$('prev')?.addEventListener('click',()=>move(-1));$('back').onclick=()=>move(-1);$('next').onclick=()=>move(1)
$('play').onclick=()=>{if(timer)return pause();$('play').textContent='Pause';timer=setInterval(()=>move(1),310)}
$('events').onclick=e=>{let r=$('events').getBoundingClientRect();$('time').value=Math.floor(((e.clientX-r.left)*1100/r.width-45)*L.k/1015)+1;paint()}
$('csv').onclick=()=>{let s=['event,step,second_age,max_wait,overtakes,ages,waits',...L.ev.map(([a,b,e,A,B],i)=>[i+1,steps[i],a,b,e,A.join(' '),B.join(' ')].join(','))].join('\n')
 let a=document.createElement('a');a.download='ledger.csv';a.href=URL.createObjectURL(new Blob([s]));a.click();setTimeout(()=>URL.revokeObjectURL(a.href),500)}
$('png').onclick=()=>{if(gl){let a=document.createElement('a');a.download='carriers.png';a.href=gl.domElement.toDataURL();a.click()}}
options('scale',cases.map((v,i)=>[v.N,i]),1);choose()
function scale(){
 const d=8+4*(+$('dimrange').value),x=v=>53+87*Math.log2(v/12),y=v=>315-42*v
 let z=txt(12,24,'Calls / d²',ink,17,'start',700)+txt(580,24,'d = '+d,o,17,'end')
 for(let j=0;j<=6;j++)z+=line(53,y(j),612,y(j),f,2)+txt(40,y(j)+5,j,ink,14,'end')
 for(let j=0;j<=6;j++)z+=txt(53+j*87,341,12*2**j,ink,14,'middle')
 for(let [kind,col] of [['new',o],['floor',g],['old',u]]){
  let last
  for(let [v,z0] of kind==='old'?old.slice(1):R(256).map(i=>[12+i*4,0])){
   let score=kind==='old'?z0:kind==='new'?2*v*v-12*v+13:1.5*(v-9)**2
   let pt=[x(v),y(score/(v*v))]
   if(last)z+=line(...last,...pt,col,kind==='old'?2:3)
   if(v===d||kind==='old')z+=dot(...pt,v===d?4:2,col)
   last=pt
  }
 }
 z+=line(x(d),46,x(d),315,ink)+txt(600,369,'Dimension • log scale',ink,14,'end')
 $('chart').innerHTML=svg(640,385,z)
 $('dim').textContent=d;$('numbers').textContent='Floor '+fmt(Math.ceil(1.5*(d-9)**2))+'   /   Constructed '+fmt(2*d*d-12*d+13)
}
$('dimrange').oninput=scale;scale()
$('bands').innerHTML=svg(550,163,txt(18,22,'Leading coefficient',ink,17,'start',700)+['Causal relaxation','Universal maximum','Three passes required'].map((a,i)=>txt(16,62+i*37,a)+line(305,56+i*37,482,56+i*37,i===1?ink:f,3)+(i!==2?dot(305,56+i*37,5,g):'')+(i!==0?dot(482,56+i*37,5,o):'')).join('')+txt(305,23,'1.5',g,17,'middle')+txt(482,23,'2',o,17,'middle'))
function receipt(j){
 let [A,B]=[[native.whole,native.broken],[native.leftstep,native.rightstep],[native.leftcanon,native.rightcanon]][j]
 let z=txt(12,34,'Probe',ink,17)+txt(12,80,'Complete',ink,17)+txt(12,123,'Deleted',ink,17),count=0
 fixture.Y.forEach((v,i)=>{let x=180+i*76;if(A[i]!==B[i]){z+=rect(x-30,45,60,97,'#fff1df');count++}
 z+=txt(x,34,v,ink,16,'middle')+dot(x,74,12,A[i]?g:white,g)+dot(x,117,12,B[i]?o:white,o)})
 ck(count===(j===2?7:0));$('probes').innerHTML=svg(990,152,z)
 $('receipt').textContent=['All eleven signs agree, including eight probes whose endpoint mask is 4 instead of 0.','Append actor 1. Without endpoint correction, the native slot signs still agree.','Same continuation. Cancelling the known ordered output representative separates seven of eleven readings.'][j]
 for(let el of $('modes').children)el.classList.toggle('active',+el.value===j)
}
for(let el of $('modes').children)el.onclick=()=>receipt(+el.value)
receipt(0);$('info').textContent=gl?'WebGL active • five sizes • two routing models':'Planar mode'
window.inspect18={gl:!!gl,get k(){return L.k}}
