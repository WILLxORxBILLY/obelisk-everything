import * as T from 'three'
import {OrbitControls} from 'three/examples/jsm/controls/OrbitControls.js'
const {TB,P,G,M,W,A,H}=window.DATA,$=s=>document.getElementById(s),R=n=>Array.from({length:n},(_,i)=>i),ck=b=>{if(!b)throw Error('failed identity')},fmt=n=>n.toLocaleString('en-US')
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
const paths=[[0,6,5,3,0],[7,1,2,4,7]],vs=R(8).map(j=>new T.Vector3(...[2,1,0].map(i=>bit(j,i)?15:-15)))
let arrows=[]
if(gl){
 const mat=c=>new T.MeshStandardMaterial({color:c,roughness:.39})
 function solid(shape,c,pt){let m=new T.Mesh(shape,mat(c));m.position.copy(pt);scene.add(m);return m}
 function rod(x,y,r,c){let v=y.clone().sub(x),m=solid(new T.CylinderGeometry(r,r,v.length(),16),c,x.clone().lerp(y,.5));m.quaternion.setFromUnitVectors(new T.Vector3(0,1,0),v.normalize());return m}
 vs.forEach((x,i)=>{for(let j of [1,2,4])if(!(j&i))rod(x,vs[i^j],.095,0x6e889c)})
 paths.forEach((path,j)=>path.slice(0,4).forEach((v,i)=>{
  let a=vs[v],b=vs[path[i+1]],c=colors[2*j],d=b.clone().sub(a).normalize()
  solid(new T.SphereGeometry(1.36,32,24),c,a)
  let m=rod(a,b,.39,c),cone=solid(new T.ConeGeometry(1.26,3.6,32),c,a.clone().lerp(b,.73));cone.quaternion.setFromUnitVectors(new T.Vector3(0,1,0),d)
  arrows.push([m,cone,c,i])
  let s=document.createElement('canvas');s.width=192;s.height=80;let ctx=s.getContext('2d')
  ctx.font='600 56px monospace';ctx.fillStyle='#ffffff';ctx.textAlign='center';ctx.fillText(v.toString(2).padStart(3,'0').replaceAll('0','a').replaceAll('1','b'),96,59)
  let tag=new T.Sprite(new T.SpriteMaterial({map:new T.CanvasTexture(s),depthTest:false}));tag.position.copy(a).multiplyScalar(1.205);if(v===7||v===0)tag.position.y+=(v===7?3.8:-3.8);tag.scale.set(7.2,3,1);scene.add(tag)
 }))
 reset()
}
$('home').onclick=()=>reset();$('flat').onclick=()=>reset(true)
$('png').onclick=()=>{render();let a=document.createElement('a');a.href=gl.domElement.toDataURL();a.download='comparison.png';a.click()}
const pairs=TB.sites.flatMap((a,i)=>TB.sites.slice(i+1).map(b=>[a,b]))
options('pair',pairs.map((p,i)=>[p.join('  /  '),i]),7)
options('term',TB.terms.map((t,i)=>[t.map((q,j)=>'xyz'[j]+(q+1)).join(' '),i]),1)
function loops(dry=false){
 let e=val('edge')-1,[a,b]=pairs[val('pair')],t=TB.terms[val('term')],term=v=>+t.every((k,i)=>bit(v[i],k))
 let z='',total=0
 for(let [j,path] of paths.entries()){
  let y=44+48*j,c=j?o:g
  z+=txt(14,y,j?'B   /   b first':'A   /   a first',c,16)
  path.forEach((v,i)=>{
   const name=x=>[2,1,0].map(k=>bit(x,k)?'b':'a').join(''),xyz=x=>[2,1,0].map(k=>bit(x,k)?b:a)
   let x=166+176*i;z+=txt(x,y,name(v),c,17,'middle',700)
   if(i<4){let sign=i%2?(term(xyz(v))^term(xyz(path[i+1]))):0
    total^=sign
    z+=rect(x+32,y-22,112,30,i===e?'#f9e09e':f)+txt(x+88,y,(i%2?'R':'L')+(sign?'   −1':'   +1')+'   →',ink,16,'middle')}
  })
 }
 ck(total===term([a^b,a^b,a^b]))
 $('product').textContent='Step '+(e+1)+'   ·   f('+ (a^b)+') = '+total+'   ·   product '+(total?'−1':'+1')
 for(let [m,n,c,i] of arrows)for(let x of [m,n])x.material.color.set(i===e?0xffd03d:c)
 if(dry!==true)render();put('loop',119,z)
}
function matrix(){
 let d=$('direction').value,inv=d==='inv',row=val('row')-1,z='',n=0
 TB[d].forEach((a,i)=>{let x=BigInt(a)
 if(i===row)z+=rect(54,24+5*i,460,5,'#fdd892')
 for(let j=0;j<92;j++)if((x>>BigInt(j))&1n){if(i===row)n++;z+=rect(54+5*j,24+5*i,4.85,4.85,i===row?o:(inv?j:i)<36?g:u)}
 if(i%10===0)z+=txt(46,31+5*i,i+1,ink,12,'end')+txt(57+5*i,18,i+1,ink,12,'middle')})
 z+=txt(555,62,inv?'Inverse over GF(2)':'Binary readout',ink,25)+txt(555,108,inv?'Rows are coefficients':'Rows are measurements',g,19)
 ;['36 paired loops  ·  green','56 swap ratios  ·  blue','Columns in the forward map','8 linear   /   28 quadratic','56 cubic coefficients','Eight initial masks give rank 84.','Add mask 3 to reach rank 92.','No vacuum atom is needed.'].forEach((s,i)=>z+=txt(555,154+38*i,s,ink,17))
 $('bits').textContent='Row '+(row+1)+'  ·  '+n+' nonzero entries'
 put('matrix',502,z)
}
function delay(){
 let n=val('size'),r=val('rank'),e=k=>k*(256-k)/(255*(k*k+(256-k)**2)),x=k=>58+1.65*(k-1),y=p=>292-113000*p
 let z=txt(36,35,'Delayed set membership',ink,20)+txt(535,35,'One record for linear menus',ink,20)
 for(let i=0;i<=4;i++){let p=i*.0005;z+=line(57,y(p),478,y(p),f,2)+txt(51,y(p)+4,(100*p).toFixed(2)+'%',ink,12,'end')}
 for(let k=1;k<255;k++)z+=line(x(k),y(e(k)),x(k+1),y(e(k+1)),g,3)
 for(let k of [1,64,128,192,255])z+=txt(x(k),317,k,ink,14,'middle')
 z+=dot(x(n),y(e(n)),5,o)+txt(50,351,'k = '+n+'   /   quantum error '+(100*e(n)).toFixed(6)+'%',g,17)
 z+=txt(50,381,'All singleton tests, immediate error 1/510',o,16)
 M.slice(1).forEach(([i,a,b])=>{let v=1-a/b,y=59+32*(i-1)
 z+=txt(550,y+14,i,ink,15)+rect(580,y,265*v*255,18,i===r?o:u)+txt(849,y+14,((b-a)+'/'+b),ink,14)})
 put('delay',402,z+txt(539,351,'r = '+r+'   /   error '+(100*(1-M[r][1]/M[r][2])).toFixed(6)+'%',o,17)+txt(539,381,'Bars show error as a fraction of 1/255.',ink))
}
const B=(x,y)=>G.reduce((a,m,i)=>a^(bit(x,i)*par(m&y)),0)
const q=x=>G.reduce((a,m,i)=>a^(bit(x,i)*par(m&x&((1<<i)-1))),par(x))
let bins=R(16).map(()=>[])
for(let x of R(256)){
 let i=P.first.reduce((s,m,j)=>s+(B(m,x)<<j),0),[t,c]=P.tail[i]
 bins[i].push(x);ck(q(x)===t.reduce((s,m)=>s^B(m,x),c))
}
function sensor(){
 let a=val('label'),z=txt(20,25,'Fibre',ink)+txt(90,25,'Sixteen possible labels per fibre',ink)+txt(618,25,'Tail masks',ink)+txt(774,25,'XOR offset',ink)
 bins.forEach((arr,i)=>{
 let y=42+27*i,c=arr.includes(a),[t,b]=P.tail[i]
 z+=rect(15,y-2,904,27,c?'#ffedcd':white)+txt(54,y+16,i,ink,16,'end')
 arr.forEach((x,j)=>z+=rect(88+31*j,y,30,22,a===x?o:q(x)?g:f)+txt(103+31*j,y+16,x,q(x)||x===a?white:ink,12,'middle'))
 z+=txt(618,y+16,t.join(', ')||'none',ink,15)+txt(804,y+16,b,ink,15)
 if(c)z+=txt(25,507,'z = '+a+'    /    reads '+[...P.first,...t].map(m=>m+'→'+B(m,a)).join('   ')+'    /    q = '+q(a),o,17)
 })
 put('sensor',530,z)
}
let s=txt(22,27,'Symmetric fourth tensors',ink,19)+txt(320,27,'Flat',g,16)+txt(605,27,'Stabilizer',u,16)
;['Radial  ·  1','Trace image  ·  135','Harmonic zero  ·  50','Harmonic singular  ·  1,890','Charged  ·  1,800'].forEach((v,i)=>{
 let y=52+38*i;s+=txt(22,y+16,v,ink,16)
 ;[[1,27,0,28,40],[1,27,5,63,0]].forEach((t,j)=>s+=rect(320+285*j,y,3.65*t[i],21,j?u:g)+txt(320+285*j+3.65*t[i]+7,y+16,t[i],ink,15))
})
put('mass',286,s+txt(22,268,'Mass in units of 1/96. Assign both traces and charge to flat. Each class succeeds on 68/96.',ink,17))
let drawHistory=()=>{}
function guard(){
 let d=val('step'),m=val('layer'),err=0,z=txt(27,31,'Residual after '+d+' calls',ink,20)+txt(507,31,'Retained full lifts   /   log₁₀',ink,20)
 for(let j of R(11)){
  let x=0,y=bit(1181,j)*1181
  for(let i of W.slice(0,d))x^=((+(i===j))^par(A[i]&x))<<i
  if(x!==y)err+=1<<j
  z+=txt(67+32*j,61,j,[2,7,10,5,0].includes(j)?g:ink,16,'middle',700)+txt(40,88+32*j,j,ink,14,'end')
  for(let i of R(11)){let b=bit(x,i),bad=bit(x^y,i);z+=rect(52+32*j,68+32*i,30,30,bad?o:b?g:f)+txt(67+32*j,89+32*i,b,b||bad?white:ink,15,'middle')}
 }
 z+=txt(35,450,'Failed columns   /   '+(R(11).filter(i=>bit(err,i)).join(', ')||'none'),o,17)
 let X=i=>532+i*5.73,Y=v=>399-41*Math.log10(v)
 for(let j of R(8)){let y=399-41*j;z+=line(532,y,915,y,f,2)+txt(522,y+4,'10^'+j,ink,13,'end')}
 for(let i of [0,15,30,45,60])z+=txt(X(i),421,i,ink,13,'middle')
 z+=line(X(m),70,X(m),400,ink)
 H.forEach((arr,j)=>{let c=[o,g,u,'#71225e'][j]
 arr.slice(1).forEach(([i,n,v])=>z+=line(X(i-1),Y(arr[i-1][2]),X(i),Y(v),c,2.7))
 z+=dot(X(m),Y(arr[m][2]),4,c)+txt(495,453+24*j,['131   all','131   pruned','133   pruned','135   pruned'][j]+'   /   layer '+m+'   /   '+fmt(arr[m][2]),c,16)})
 drawHistory(d);if(d===155)ck(err===834)
 put('guard',547,z+txt(35,482,'Target  ·  r rᵀ     /     r = 1181',ink))
}
for(let [fn,ids] of [[loops,['pair','term','edge']],[matrix,['direction','row']],[delay,['size','rank']],[sensor,['label']],[guard,['step','layer']]]){
 fn();for(let id of ids)$(id).oninput=fn
}
for(let [id,delta] of [['prev',-1],['next',1],['end',155]])$(id).onclick=()=>{$('step').value=val('step')+delta;guard()}
window.proof={gl:!!gl,loops,delay,guard,sensor}
options('column',[['All eleven',-1],...R(11).map(j=>['Guard '+j,j])],-1)
const history=$('history')
if(gl){
 const renderer=new T.WebGLRenderer({antialias:true,preserveDrawingBuffer:true})
 history.append(renderer.domElement)
 renderer.setPixelRatio(Math.min(2,devicePixelRatio))
 const sc=new T.Scene(),ca=new T.OrthographicCamera(-40,40,40,-40,.1,1000)
 sc.background=new T.Color(0x0c2231)
 const oc=new OrbitControls(ca,renderer.domElement)
 oc.minZoom=.6;oc.maxZoom=8
 const show=()=>renderer.render(sc,ca)
 oc.addEventListener('change',show)
 function view(plan=false){ca.position.set(plan?0:119,plan?0:71,plan?100:76);oc.target.set(0,0,0);ca.zoom=1;oc.update();show()}
 function fit(){let w=history.clientWidth,h=history.clientHeight,r=w/h,v=Math.max(35,36/r)
 Object.assign(ca,{top:v,bottom:-v,left:-r*v,right:r*v});ca.updateProjectionMatrix();renderer.setSize(w,h);show()}
 new ResizeObserver(fit).observe(history);fit()
 $('iso').onclick=()=>view();$('plan').onclick=()=>view(true)
 $('save').onclick=()=>{show();let a=document.createElement('a');a.href=renderer.domElement.toDataURL();a.download='errors-'+val('step')+'.png';a.click()}
 const pos=(i,j,d)=>new T.Vector3((j-5)*2.95,(5-i)*2.95,(d-77.5)*.28)
 let planes=[0,155].map((k,j)=>{
 let path=[[0,0],[0,10],[10,10],[10,0],[0,0]].map(([x,y])=>pos(x,y,0))
 let r=new T.Line(new T.BufferGeometry().setFromPoints(path),new T.LineBasicMaterial({color:j?0xffdc91:0x667887}));sc.add(r);return r})
 const states=R(11).map(j=>{let x=0;return [0,...W.map(i=>x^=((+(i===j))^par(A[i]&x))<<i)].map(v=>v^(bit(1181,j)*1181))})
 const traces=states.map((arr,j)=>{
  let c=[2,7,10,5,0].includes(j)?0x37ddc6:0xff975f
  let path=[],counts=[]
  arr.forEach((v,k)=>{for(let i of R(11))if(bit(v,i))path.push(pos(i,j,k-.46),pos(i,j,k+.46));counts.push(path.length)})
  let line=new T.LineSegments(new T.BufferGeometry().setFromPoints(path),new T.LineBasicMaterial({color:c,transparent:true,opacity:.52}))
  sc.add(line)
  let dots=R(11).map(i=>{let m=new T.Mesh(new T.SphereGeometry(.76,16,12),new T.MeshBasicMaterial({color:c}));sc.add(m);return m})
  return {arr,line,counts,dots}
 })
 drawHistory=d=>{
  let n=0
  traces.forEach(({arr,line,counts,dots},j)=>{
    let use=val('column')<0||val('column')===j
    line.visible=use;line.geometry.setDrawRange(0,counts[d])
    dots.forEach((m,i)=>{m.visible=!!(use&&bit(arr[d],i));if(m.visible){m.position.copy(pos(i,j,d));n++}})
  })
  planes[1].position.z=d*.28
  $('actual').textContent='Call '+d+'   /   '+n+' visible error bits'
  show()
 }
 view()
 $('column').oninput=()=>drawHistory(val('step'))
 drawHistory(val('step'))
}else{history.textContent='WebGL unavailable. Read the exact error matrix above.';for(let id of ['column','iso','plan','save'])$(id).disabled=true}
$('back').onclick=$('prev').onclick;$('ahead').onclick=$('next').onclick
