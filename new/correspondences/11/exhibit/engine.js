import * as T from "three";
import {RoomEnvironment} from 'three/examples/jsm/environments/RoomEnvironment.js';
import data from './tables.json';
export const $=id=>document.getElementById(id),ink='#132e36',turq='#008778',orange='#d45a1d',gold='#b7883b',mid='#556e77',pale='#bac9c8',seq=n=>Array.from({length:n},(_,i)=>i);
export const tx=(x,y,s,n=14,c=ink,a='middle',font='monospace')=>'<text x="'+x+'" y="'+y+'" font-family="'+font+'" font-size="'+n+'" text-anchor="'+a+'" fill="'+c+'">'+s+'</text>',line=(x,y,X,Y,c=mid,w=1,d='')=>'<line x1="'+x+'" y1="'+y+'" x2="'+X+'" y2="'+Y+'" stroke="'+c+'" stroke-width="'+w+'" stroke-dasharray="'+d+'"/>',box=(x,y,w,h,c,r=2)=>'<rect x="'+x+'" y="'+y+'" width="'+w+'" height="'+h+'" rx="'+r+'" fill="'+c+'"/>',dot=(x,y,r,c)=>'<circle cx="'+x+'" cy="'+y+'" r="'+r+'" fill="'+c+'"/>';
const canvas=$('model'),stage=$('stage'),ann=$('ann'),cam=new T.OrthographicCamera(-100,100,100,-100,1,800),scene=new T.Scene(),root=new T.Group(),V=(...a)=>new T.Vector3(...a),up=V(0,1,0);
let gl,flat=false,stamp=[],segments=[],yaw=.32,pitch=.24,zoom=1,id=0,rotate=false,labels=true,drag,extra=false,drawFn,w,h,last=0,gloss;
const meshes={},mats=new Map();
scene.add(root);cam.position.z=450
try{
 if(location.search.includes('vector'))throw 0
 gl=new T.WebGLRenderer({canvas,alpha:true,antialias:true,preserveDrawingBuffer:true})
 gl.setPixelRatio(Math.min(devicePixelRatio,2));gl.toneMapping=T.ACESFilmicToneMapping;gl.toneMappingExposure=1.1
 const env=new RoomEnvironment(),pm=new T.PMREMGenerator(gl);gloss=pm.fromScene(env,.025);scene.environment=gloss.texture;scene.environmentIntensity=1.3;pm.dispose();env.dispose()
 const key=new T.DirectionalLight(0xfff7e8,2.05);key.position.set(-1,1.6,1);scene.add(key);
 const rim=new T.DirectionalLight(0xc7edff,2);rim.position.set(.5,.6,-1);scene.add(rim)
}catch(e){gl=null}
function mat(c,metal=.58){
 const k=c+metal;if(!mats.has(k))mats.set(k,new T.MeshStandardMaterial({color:c,roughness:.27,metalness:metal}));return mats.get(k)
}
function put(g,m,p){
 if(!gl)return
 let o=new T.Mesh(g,m);o.position.copy(p);root.add(o);return o
}
function ball(p,r,c){
 segments.push({p,r,c})
 if(!gl)return
 put(meshes.ball??=new T.SphereGeometry(1,56,36),mat(c,.72),p).scale.setScalar(r)
}
function rod(a,b,r,c,metal=.5){
 segments.push({a,b,r,c})
 if(!gl)return
 const d=b.clone().sub(a),o=put(meshes.tube??=new T.CylinderGeometry(1,1,1,40),mat(c,metal),a.clone().lerp(b,.5))
 o.scale.set(r,d.length(),r);o.quaternion.setFromUnitVectors(up,d.normalize())
}
function beam(a,b,r,c,style=0){
 let d=b.clone().sub(a).normalize(), k=extra&&id===0?14:5
 rod(a.clone().addScaledVector(d,k),b.clone().addScaledVector(d,-k),r,c)
 for(const [P,s] of [[a,1],[b,-1]]){
   let pos=t=>P.clone().addScaledVector(d,s*t)
   rod(pos(15),pos(20),r+1.15,style?c:'#9dadb2',.79)
   rod(pos(21.25),pos(22.7),r+1,ink)
   if(style===2)rod(pos(24),pos(25.45),r+1,ink)
 }
}
const pt=k=>{let [x,y,z]=data.points[k];return V(x,z,-y).multiplyScalar(extra?1.24:1)}
const mark=(p,name,c=ink,offset=1)=>stamp.push({p,name,c,offset})
export function assembly(C,focus){
 const N=data.H
 for(let [i,a] of N.entries())for(let b of N.slice(i+1)){
    let k=a^b,n=C.indexOf(k),P=pt(a),Q=pt(b),r=n>=0?3.9:2.25,clr=n<0?'#94a3a7':n<2?turq:orange
    if(focus>=0&&focus!==n){r=1.02;clr='#b6c1c0'}
    beam(P,Q,r,clr,n<0?0:n<2?1:2)
    if(n>=0)mark(P.clone().lerp(Q,.5),'pqrs'[n]+'  '+k,n<2?'#006b61':'#a63811',.4)
 }
 for(let a of N){
    const n=C.indexOf(a),c=n>=0?(n<2?turq:orange):a===96?'#db9a34':'#374c58';
    ball(pt(a),a===96?10:8,c)
    mark(pt(a),n>=0?'pqrs'[n]+'  '+a:'H '+a,n>=0?(n<2?'#006b61':'#a63811'):ink,1.2)
 }
}
export function tetra(m,signs){
 const P=[V(-61,46,31),V(-61,-46,-31),V(61,46,-31),V(61,-46,31)]
 for(let n of seq(4)){
   let a=P[n>>1],b=P[2+(n%2)],on=m>>n&1
   if(on)beam(a,b,2.35,'#9a7131')
   else if(!extra)for(let f=0;f<13;f++)rod(a.clone().lerp(b,f/13),a.clone().lerp(b,(f+.43)/13),.56,'#87999f')
 }
 for(let i of [0,2])beam(P[i],P[i+1],4.3,i?orange:turq,i?2:1)
 P.forEach((p,i)=>{let c=i<2?turq:orange;ball(p,10,c);mark(p,(signs>>i&1?'−':'+')+'pqrs'[i],i<2?'#006b61':'#a63811')})
}
export function rack(rack){
 let pts=rack.bank.map((v,i)=>V(66*Math.sin(i*2*Math.PI/rack.bank.length),58*Math.cos(i*2*Math.PI/rack.bank.length),i%2?22:-22))
 for(let [i,j] of rack.edges)rod(pts[i],pts[j],1.7,'#788c91')
 pts.forEach((p,i)=>{ball(p,7.6,rack.second[i]?orange:rack.first[i]?turq:mid);mark(p,String(rack.bank[i]))})
}
function point(p){let q=p.clone().applyEuler(root.rotation);return [w/2+q.x*w/(2*cam.right),h/2-2-q.y*h/(2*cam.top),q.z]}
function vector(){
 let sc=w/(2*cam.right)
 return segments.map(s=>{
   if(s.p){let [x,y,z]=point(s.p);return [z+3,dot(x,y,s.r*sc,s.c)]}
   let [x,y,z]=point(s.a),[X,Y,Z]=point(s.b);return [(z+Z)/2,line(x,y,X,Y,s.c,2*s.r*sc)]
 }).sort((a,b)=>a[0]-b[0]).map(t=>t[1]).join('')
}
function overlay(){
 let z='',boxes=[],small=w<500
 const near=segments.filter(t=>t.a&&t.a.distanceTo(t.b)>30).map(t=>[point(t.a),point(t.b)])
 if(labels) for(let {p,name,c,offset} of stamp){
   let [x,y]=point(p),a=Math.atan2(y-h/2,x-w/2),L=name.length*7.45+14,u,v,score=1e8;
   for(let d of [29,44,64,90,114,150])for(let i of seq(20)){
     let b=a+i*Math.PI/10,X=x+d*Math.cos(b),Y=y+d*Math.sin(b),cost=d*.18+5*(1-Math.cos(a-b))
     if(X<L/2+6||X>w-L/2-6||Y<36||Y>h-62)continue
     for(let [x0,y0,W]of boxes)if(Math.abs(X-x0)<(L+W)/2+4&&Math.abs(Y-y0)<26)cost+=1500
     for(let t of stamp){let [x0,y0]=point(t.p);if(Math.abs(X-x0)<L/2+12*t.offset&&Math.abs(Y-y0)<12+12*t.offset)cost+=90}
     for(let [[xa,ya],[xb,yb]] of near){
      let dx=xb-xa,dy=yb-ya,t=Math.min(1,Math.max(0,((X-xa)*dx+(Y-ya)*dy)/(dx*dx+dy*dy)))
      if(Math.abs(X-xa-dx*t)<L/2+6&&Math.abs(Y-ya-dy*t)<16)cost+=75
     }
     if(cost<score){score=cost;u=X;v=Y}
   }
   if(u===undefined)continue
   boxes.push([u,v,L]);z+=line(x,y,u,v,c,1)+dot(x,y,2.3,c)+box(u-L/2,v-11,L,22,'#fffef8',3)+tx(u,v+4,name,12,c)
 }
 return z
}
function render(){
 if(flat||!w)return
 let sc=Math.min((h-96)/(id===0?143:160),(w-62)/181)*zoom/(extra&&id===0?1.18:1)
 cam.top=h/2/sc;cam.bottom=-cam.top;cam.right=w/2/sc;cam.left=-cam.right;cam.updateProjectionMatrix()
 root.rotation.set(pitch,yaw,id===0?-.84:0,'ZXY')
 let bg='<defs><radialGradient id="shadow"><stop stop-color="#243839" stop-opacity=".19"/><stop offset="1" stop-color="#4b6665" stop-opacity="0"/></radialGradient></defs>';
 let y=h*.813;
 bg+='<ellipse cx="'+w*.5+'" cy="'+y+'" rx="'+w*.31+'" ry="'+h*.095+'" fill="url(#shadow)"/>'
 for(let k of [1,1.045])bg+='<ellipse cx="'+w*.5+'" cy="'+y+'" rx="'+Math.min(.4*w,88*sc)*k+'" ry="'+(h*.083*k)+'" fill="none" stroke="#7a9396" stroke-opacity=".5" stroke-width=".7" stroke-dasharray="'+(k===1?'none':'1 6')+'"/>'
 $('under').innerHTML=bg
 if(gl)gl.render(scene,cam)
 ann.innerHTML=(gl?'':vector())+overlay()
}
function size(){w=stage.clientWidth;h=stage.clientHeight;if(gl&&!flat)gl.setSize(w,h,false);render()}
function build(){root.clear();stamp=[];segments=[];drawFn();size()}
let under=document.createElementNS('http://www.w3.org/2000/svg','svg')
under.id='under';under.style.cssText='position:absolute;inset:0;width:100%;height:100%;pointer-events:none';canvas.before(under)
new ResizeObserver(size).observe(stage)
export function sceneFor(i,fn){
 if(id!==i){id=i;extra=false;rotate=false;$('spin').setAttribute('aria-pressed','false');home()}
 drawFn=fn;flat=typeof fn==='string';stage.classList.toggle('flat',flat)
 canvas.hidden=flat;ann.style.display=flat?'none':'block';under.style.display=flat?'none':'block';document.querySelector('.tool').hidden=flat;$('graphic').hidden=!flat
 $('extra').hidden=i!==1&&i!==0;$('extra').textContent=i?'Hide misses':'Explode';$('extra').setAttribute('aria-pressed',extra)
 if(flat)$('graphic').innerHTML=fn
 else build()
}
function home(){yaw=id===0?.23:-.25;pitch=id===0?.40:.24;zoom=1}
function animate(t){if(!rotate||flat)return;if(t-last>33){yaw+=Math.min(t-last,80)*.00035;last=t;render()}requestAnimationFrame(animate)}
function spin(v){if(rotate===v)return;rotate=v;$('spin').setAttribute('aria-pressed',v);if(v)requestAnimationFrame(animate)}
$('spin').onclick=()=>spin(!rotate)
$('pose').onclick=()=>{spin(false);home();render()}
$('extra').onclick=()=>{extra=!extra;$('extra').setAttribute('aria-pressed',extra);build()}
$('labels').onclick=()=>{labels=!labels;$('labels').setAttribute('aria-pressed',labels);render()}
$('more').onclick=()=>{zoom=Math.min(2.4,zoom*1.14);render()}
$('less').onclick=()=>{zoom=Math.max(.56,zoom/1.14);render()}
canvas.onpointerdown=e=>{spin(false);canvas.setPointerCapture(e.pointerId);drag=[e.clientX,e.clientY,yaw,pitch]}
canvas.onpointermove=e=>{if(drag){yaw=drag[2]+.009*(e.clientX-drag[0]);pitch=drag[3]+.009*(e.clientY-drag[1]);render()}}
canvas.onpointercancel=canvas.onlostpointercapture=canvas.onpointerup=()=>drag=null
canvas.onkeydown=e=>{if(e.key.startsWith('Arrow')){e.preventDefault();yaw+=.16*((e.key==='ArrowRight')-(e.key==='ArrowLeft'));pitch+=.16*((e.key==='ArrowDown')-(e.key==='ArrowUp'));render()}}
canvas.tabIndex=0;home()
export const view=()=>({yaw,pitch,zoom,labels,extra,renderer:flat?'SVG':gl?'WebGL2':'Vector'})
export function aim(a,b,k=1){spin(false);yaw=a;pitch=b;zoom=k;render()}
export function saveFile(name,blob){const a=document.createElement('a'),url=URL.createObjectURL(blob);a.href=url;a.download=name;a.click();setTimeout(()=>URL.revokeObjectURL(url),2000)}
export async function exportView(state){
 spin(false);render()
 const img=document.createElement('canvas');img.width=w*2;img.height=(h+74)*2;let g=img.getContext('2d');g.scale(2,2);g.fillStyle='#e9eeeb';g.fillRect(0,0,w,h+74);g.fillStyle=ink;g.font='16px Georgia';g.fillText(document.querySelector('h1').textContent,18,26,w-32);g.translate(0,36);
 async function draw(e){
   let svg=e.cloneNode(true),rect=e.getBoundingClientRect(),stageRect=stage.getBoundingClientRect()
   svg.setAttribute('width',rect.width);svg.setAttribute('height',rect.height)
   let a=new Image();a.src='data:image/svg+xml;charset=utf-8,'+encodeURIComponent(new XMLSerializer().serializeToString(svg));await a.decode();g.drawImage(a,rect.x-stageRect.x,rect.y-stageRect.y,rect.width,rect.height)
 }
 if(flat)await draw($('graphic').querySelector('svg'))
 else{await draw(under);if(gl)g.drawImage(canvas,0,0,w,h);await draw(ann)}
 g.font='12px monospace';g.fillText('OBELISK  /  11     '+document.querySelector('.stamp').textContent+'     '+$('index').textContent,16,h+20,w-32)
 const name='Obelisk11-'+(state.page+1)
 img.toBlob(b=>saveFile(name+'.png',b));saveFile(name+'.json',new Blob([JSON.stringify({state,view:view(),source:'1bf0a661'},null,2)],{type:'application/json'}))
}
