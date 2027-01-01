import * as T from 'three'
import {OrbitControls} from 'three/examples/jsm/controls/OrbitControls.js'
import {RoomEnvironment} from 'three/examples/jsm/environments/RoomEnvironment.js'
import {mergeGeometries} from 'three/examples/jsm/utils/BufferGeometryUtils.js'
const V=(...a)=>new T.Vector3(...a)
const el=s=>document.getElementById(s)
const tints=[0x10acae,0xeb5b19,0x5a7686,0xb2a1ff,0xe5ecf0,0x334b61,0x7994a3]
export function bench(onselect){
 const canvas=el('space'),scene=new T.Scene(),camera=new T.OrthographicCamera(-12,12,8,-8,.1,180)
 const renderer=new T.WebGLRenderer({canvas,alpha:true,antialias:true,preserveDrawingBuffer:true})
 renderer.setPixelRatio(Math.min(devicePixelRatio,2))
 renderer.toneMapping=T.ACESFilmicToneMapping;renderer.toneMappingExposure=.87
 const room=new RoomEnvironment(),pm=new T.PMREMGenerator(renderer)
 scene.environment=pm.fromScene(room,.02).texture;scene.environmentIntensity=.91;room.dispose();pm.dispose()
 const light=new T.DirectionalLight(0xfff4dc,2.25);light.position.set(-8,6,12);scene.add(light)
 const edge=new T.DirectionalLight(0x8cbfff,2.9);edge.position.set(3,-8,5);scene.add(edge)
 const ctl=new OrbitControls(camera,canvas);ctl.enablePan=false;ctl.minZoom=.55;ctl.maxZoom=3;ctl.zoomSpeed=.62;ctl.rotateSpeed=.7
 const mats=tints.map((color,i)=>new T.MeshStandardMaterial({color,metalness:i===4?.82:i===5?.82:.47,roughness:i===4?.24:.34,emissive:i<2||i===3?color:0,emissiveIntensity:.16}))
 let obj=new T.Group(),tags=[],pick=[],w=1,h=1,len=16,high=8,d,c,n,layout=[],tube=[],pointer
 scene.add(obj)
 const paint=()=>{
   if(!w||!h||!d)return
   camera.updateMatrixWorld()
   for(const [elem,p] of tags){
     let q=p.clone().project(camera)
     elem.style.left=(q.x+1)*w*.5+'px';elem.style.top=(1-q.y)*h*.5+'px'
     elem.style.display=Math.abs(q.x)>.93||Math.abs(q.y)>.79?'none':'block'
   }
   renderer.render(scene,camera)
 }
 const resize=()=>{
   w=canvas.clientWidth;h=canvas.clientHeight
   if(!w||!h)return
   renderer.setSize(w,h,false)
   let scale=Math.max((len+5.6)/w,(high+4.5)/(h-75))
   camera.left=-scale*w/2;camera.right=scale*w/2;camera.top=scale*h/2;camera.bottom=-scale*h/2
   camera.updateProjectionMatrix();paint()
 }
 function view(az=-.29,alt=-.55){
   camera.position.set(az*42,alt*42,42);camera.up.set(0,1,0);camera.zoom=1;ctl.target.set(0,0,.6);camera.lookAt(ctl.target);ctl.update();resize()
 }
 ctl.addEventListener('change',paint)
 function label(p,s,cl=''){
   let a=document.createElement('span');a.className='float '+cl;a.textContent=s;el('overlay').append(a);tags.push([a,p])
 }
 let bucket
 function build(data,cut,layout0,names,sign,reset){
   d=data;c=cut;n=d.ops.length;layout=layout0
   len=n*3.15;high=(layout.length-1)*2.25
   pick=[];tube=[];tags=[];el('overlay').replaceChildren()
   obj.children.forEach(m=>m.geometry.dispose());obj.clear()
   bucket=mats.map(()=>[])
   function part(g,color,p,r){
     if(r)g.applyQuaternion(r)
     g.translate(p.x,p.y,p.z);bucket[color].push(g)
   }
   function rod(a,b,r,color,r2=r){
     let v=b.clone().sub(a)
     part(new T.CylinderGeometry(r2,r,v.length(),22),color,a.clone().lerp(b,.5),new T.Quaternion().setFromUnitVectors(V(0,1,0),v.normalize()))
   }
   const along=new T.Quaternion().setFromUnitVectors(V(0,0,1),V(1,0,0))
   const point=(j,i)=>V(i*3.15-len/2,high/2-layout.indexOf(j)*2.25,0)
   function node(j,i){
     let p=point(j,i),r=d.cuts[i],a=Boolean(r.path[j]&64),color=i>c?2:a?1:0
     function ring(dx,r,t,m){part(new T.TorusGeometry(r,t,8,36),m,p.clone().add(V(dx,0,0)),along)}
     rod(p.clone().add(V(-.39,0,0)),p.clone().add(V(.39,0,0)),.31,5)
     for(let q of [-1,1]){
       ring(q*.345,.302,.055,4)
       ring(q*.21,.316,.031,color)
       ring(q*.46,.202,.038,6)
     }
     rod(p.clone().add(V(0,0,.12)),p.clone().add(V(0,0,.42)),.265,4)
     rod(p.clone().add(V(0,0,.42)),p.clone().add(V(0,0,.49)),.206,color,.167)
     part(new T.TorusGeometry(.181,.025,8,28),color,p.clone().add(V(0,0,.466)))
     if(i===c)ring(0,.52,.037,3)
     if(i<n){
       let l=point(j,i+1)
       rod(p,l,.175,5);rod(p.clone().add(V(.53,0,0)),l.clone().add(V(-.53,0,0)),.179,i<c?color:2)
       for(let f of [.21,.79]){
         part(new T.TorusGeometry(.184,.027,8,18),4,p.clone().lerp(l,f),along)
       }
     }
     pick.push({j,i,p:p.clone().add(V(0,0,.45))})
     if(i===0)label(p.clone().add(V(-1.14,0,.16)),names[j])
     if(i===n)label(p.clone().add(V(1.14,0,.16)),names[j])
     if(i===c)label(p.clone().add(V(.08,-.78,.15)),sign(r.values[j]),a?'glow':'')
   }
   for(let i=0;i<=n;i++){
     let axis=point(layout[0],i).x
     rod(V(axis,-high/2-.6,-.67),V(axis,high/2+.6,-.67),i===c?.047:.019,i===c?3:5)
     if(w>510||n<7)label(V(axis,high/2+1.23,0),i===0?'IN':i===n?'OUT':String(i).padStart(2,'0'),'date')
     for(const j of layout)node(j,i)
   }
   for(let j=0;j<n;j++){
     let [a,b]=d.ops[j],p=point(a,j),q=point(b,j+1),height=1.35+.17*Math.abs(p.y-q.y)
     let curve=new T.CubicBezierCurve3(p.clone().add(V(0,0,.47)),p.clone().add(V(.34,0,height+1)),q.clone().add(V(-.34,0,height+1)),q.clone().add(V(0,0,.47)))
     let m=j>=c?2:d.cuts[j].path[a]&64?1:0
     let geom=new T.TubeGeometry(curve,48,.105,14,false)
     part(geom,m,V(0,0,0))
     for(let t of [.105,.87])rod(curve.getPointAt(t),curve.getPointAt(t+.044),.147,4)
     rod(curve.getPointAt(.5),curve.getPointAt(.61),.28,m,.016)
     tube.push(curve)
   }
   let base=-1.22
   for(let j=0;j<layout.length+2;j++){
     let y=high/2+(1-j)*2.25
     rod(V(-len/2-1,y,base),V(len/2+1,y,base),.009,5)
   }
   for(let i=0;i<=n;i++){
     let x=i*3.15-len/2
     rod(V(x,-high/2-1,base),V(x,high/2+1,base),.009,5)
   }
   for(let m=0;m<bucket.length;m++){
     if(!bucket[m].length)continue
     const ar=bucket[m].map(g=>g.index?g.toNonIndexed():g)
     obj.add(new T.Mesh(mergeGeometries(ar),mats[m]))
     for(let g of ar)g.dispose()
   }
   if(reset)view();else resize()
 }
 const ray=new T.Raycaster()
 canvas.addEventListener('pointerdown',e=>{pointer=[e.clientX,e.clientY]})
 canvas.addEventListener('pointerup',e=>{
   if(!pointer||Math.hypot(e.clientX-pointer[0],e.clientY-pointer[1])>6)return
   const rect=canvas.getBoundingClientRect()
   ray.setFromCamera(new T.Vector2((e.clientX-rect.left)*2/w-1,1-(e.clientY-rect.top)*2/h),camera)
   const hit=pick.filter(v=>ray.ray.distanceToPoint(v.p)<.56).sort((a,b)=>a.p.distanceTo(camera.position)-b.p.distanceTo(camera.position))[0]
   if(hit)onselect(hit.i,hit.j)
 })
 new ResizeObserver(resize).observe(el('view'))
 return {view,build,paint,resize}
}
