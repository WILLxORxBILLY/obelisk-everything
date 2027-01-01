'use strict';
const $=x=>document.getElementById(x),L=n=>Array.from({length:n},(_,i)=>i),each=(n,f)=>L(n).map(f).join(''),put=(i,t)=>$(i).innerHTML=t;
const ink='#122d3b',green='#008579',red='#d85926',gold='#ce9833',muted='#bacbc7';
const z0={plan:891,rail:1,want:1,tab:0,move:0,m:1,p:0,pos:42,mark:2,explode:0,route:1,h:255,case:0,i:9,j:24,cut:9,u:1,v:2,bank:0,step:4,detour:0,mode:1,col:3,pass:1,a:1,b:1,l:1,r:1,k:0,tick:15,law:0,n:1,x:2,y:5},s={...z0};
const btn=(k,i,a)=>'<button data-key="'+k+'" data-val="'+i+'" aria-pressed="'+(s[k]==i)+'" class="'+(s[k]==i?'active':'')+'">'+a+'</button>',sel=(k,v)=>'<div class="opts">'+v.map((a,i)=>btn(k,i,a)).join('')+'</div>',cap=a=>'<label class=label>'+a+'</label>',pick=(k,v)=>'<select aria-label="'+k+'" data-control="'+k+'">'+v.map((d,i)=>'<option '+(s[k]==i?'selected':'')+' value='+i+'>'+d+'</option>').join('')+'</select>';
const tip=(a,b=0)=>'<div class="tag '+(b?'warn':'')+'">'+a+'</div>',math=a=>'<div class=math>'+a+'</div>',range=(k,n)=>'<input type=range min=0 max='+n+' value='+s[k]+' aria-label="'+k+'" data-control="'+k+'">',row=(...t)=>'<div class=row>'+t.join('')+'</div>',tab=(headers,rows,now=-1)=>'<table><tr>'+headers.map(x=>'<th>'+x+'</th>').join('')+'</tr>'+rows.map((a,i)=>'<tr class="'+(i==now?'sel':'')+'">'+a.map(x=>'<td>'+x+'</td>').join('')+'</tr>').join('')+'</table>',sign=x=>x?'−':'+';
const sv=(w,h,b)=>'<svg viewBox="0 0 '+w+' '+h+'" role="img">'+b+'</svg>',text=(x,y,t,c=ink,sz=15,anchor='middle')=>'<text x="'+x+'" y="'+y+'" text-anchor="'+anchor+'" font-size="'+sz+'" style="fill:'+c+'">'+t+'</text>',rect=(x,y,w,h,c,r=0,a='')=>'<rect x="'+x+'" y="'+y+'" width="'+w+'" height="'+h+'" rx="'+r+'" fill="'+c+'" '+a+'/>',line=(x,y,X,Y,c=muted,d=1)=>'<path d="M'+x+' '+y+'L'+X+' '+Y+'" stroke="'+c+'" stroke-width="'+d+'"/>';
const R=data.proof,gate=data.gate,W=Object.keys(gate.sigs),B=(x,y)=>[22,41,73,134,97,146,148,104].reduce((v,a,i)=>v^(x>>i&1)*par(a&y),0),par=x=>x?1^par(x&(x-1)):0,q=(x,h=255)=>par(x&h)^L(8).reduce((m,i)=>m^((x>>i&1)*B(1<<i,x&((1<<i)-1))),0);
const tables=L(44).map(i=>L(44).map(j=>[1,1]));for(let [a,b,g,k] of gate.comps){let i=W.indexOf(a),j=W.indexOf(b);tables[i][j]=tables[j][i]=[g,k]}
const gamma=()=>Number(R.H[s.u][s.v]<0),bank=()=>s.bank?'U':'E',wrd=()=>R[bank()],bankSwitch=()=>sel('bank',['E bank','U bank']);
let facts={},stepKey,stepMax,playing=0,home,az=null,el,zoom,center,span,drag,items=[],materials=[],geo=[],caches,root,cam,renderer,scene,labels=[];
const V=(...p)=>new THREE.Vector3(...p),area=$('scene');
try{
 renderer=new THREE.WebGLRenderer({antialias:true,alpha:true,preserveDrawingBuffer:true});
 renderer.setPixelRatio(Math.min(devicePixelRatio,2));renderer.domElement.setAttribute('aria-label','Rotate by dragging. Select a part for details.');
 area.insertBefore(renderer.domElement,$('tags'));scene=new THREE.Scene();cam=new THREE.OrthographicCamera(-1,1,1,-1,.01,2000);
 scene.add(new THREE.HemisphereLight(0xfffefa,0xb4c5cd,1.65));
 for(let [x,y,z,k]of [[40,100,35,2.0],[-30,40,-30,1.15]]){let l=new THREE.DirectionalLight(0xfffcf3,k);l.position.set(x,y,z);scene.add(l)}
}catch{renderer=null}
function obj(g,c,pos,name,alpha=1){
 let m=new THREE.MeshStandardMaterial({color:c,roughness:.53,metalness:.12,transparent:alpha<1,opacity:alpha,depthWrite:alpha==1});
 let o=new THREE.Mesh(g,m);materials.push(m);geo.push(g);o.position.copy(pos);o.name=name||'';root.add(o);if(name)items.push(o);return o
}
const ball=(p,r,c,name,a)=>obj(new THREE.SphereGeometry(r,20,14),c,p,name,a),block=(p,x,y,z,c,name,a)=>obj(new THREE.BoxGeometry(x,y,z),c,p,name,a);
function rod(a,b,r,c,name,alpha){
 let l=a.distanceTo(b);if(l<.0001)return;
 let o=obj(new THREE.CylinderGeometry(r,r,l,10),c,V().lerpVectors(a,b,.5),name,alpha);
 o.quaternion.setFromUnitVectors(V(0,1,0),V().subVectors(b,a).normalize());return o
}
function label(p,t,c=ink){let e=document.createElement('span');e.style.background=c;e.textContent=t;$('tags').append(e);labels.push([p,e])}
function initialize(a,b,w,y=0){if(!renderer)return false;home=[a,b,1];span=w;center=V(0,y,0);if(az===null)[az,el,zoom]=home;root=new THREE.Group();scene.add(root);renderer.domElement.classList.remove('hide');return true}
function draw(){
 if(!root)return;let w=area.clientWidth,h=area.clientHeight,aspect=w/h;
 renderer.setSize(w,h,false);let m=span/zoom/2*Math.max(1,aspect/1.62);
 cam.left=-m;cam.right=m;cam.top=m/aspect;cam.bottom=-m/aspect;cam.position.set(600*Math.sin(az)*Math.cos(el),600*Math.sin(el),600*Math.cos(az)).add(center);cam.lookAt(center);cam.updateProjectionMatrix();
 renderer.render(scene,cam);
 for(let [p,e] of labels){let v=p.clone().project(cam);e.style.left=(v.x+1)*50+'%';e.style.top=(1-v.y)*50+'%';e.style.display=Math.abs(v.x)>.955||Math.abs(v.y)>.91?'none':''}
}
new ResizeObserver(()=>{if(root)draw()}).observe(area);
function release(){
 if(root){scene.remove(root);root=null}
 for(let o of [...geo,...materials])o.dispose();
 items=[];materials=[];geo=[];labels=[];put('tags','');put('under','');put('cursor','');
 if(renderer)renderer.domElement.classList.add('hide')
}
if(renderer){
 let c=renderer.domElement;
 c.onpointerdown=t=>{c.setPointerCapture(t.pointerId);drag=[t.clientX,t.clientY,az,el]};
 c.onpointermove=t=>{if(!drag)return;az=drag[2]-(t.clientX-drag[0])*.008;el=Math.min(1.564,Math.max(-1.55,drag[3]+(t.clientY-drag[1])*.007));draw()};
 c.onpointerup=t=>{if(!drag)return;let moved=Math.hypot(t.clientX-drag[0],t.clientY-drag[1]);drag=null;if(moved>4)return;
 let b=c.getBoundingClientRect(),r=new THREE.Raycaster();r.setFromCamera({x:2*(t.clientX-b.left)/b.width-1,y:1-2*(t.clientY-b.top)/b.height},cam);
 let o=r.intersectObjects(items,false)[0]?.object;if(o)put('cursor',o.name)};
 c.onpointercancel=()=>drag=null;
 c.onwheel=t=>{if(t.ctrlKey||t.metaKey||t.shiftKey){t.preventDefault();zoom=Math.max(.45,Math.min(4,zoom*Math.exp(-t.deltaY*.002)));draw()}}
}
function glb(){
 if(caches)return caches;
 const arr=Uint8Array.from(atob(CAD),c=>c.charCodeAt(0)),l=new DataView(arr.buffer).getUint32(12,true),g=JSON.parse(new TextDecoder().decode(arr.slice(20,20+l)));
 function attr(j){let a=g.accessors[j],v=g.bufferViews[a.bufferView],n=a.type=='SCALAR'?1:3,C=({5126:Float32Array,5123:Uint16Array,5125:Uint32Array})[a.componentType];return new THREE.BufferAttribute(new C(arr.buffer,28+l+(v.byteOffset||0)+(a.byteOffset||0),a.count*n),n)}
 return caches=g.nodes.map(n=>{let p=g.meshes[n.mesh].primitives[0],a=p.attributes,gg=new THREE.BufferGeometry();gg.setAttribute('position',attr(a.POSITION));gg.setAttribute('normal',attr(a.NORMAL));if(p.indices!==undefined)gg.setIndex(attr(p.indices));let col=g.materials[p.material].pbrMetallicRoughness?.baseColorFactor||[1,1,1];
 let mat=new THREE.MeshStandardMaterial({color:new THREE.Color(...col.slice(0,3)),roughness:.58,metalness:.12,side:THREE.DoubleSide});
 let o=new THREE.Mesh(gg,mat);o.scale.setScalar(1000);o.name=(n.extras.caption||n.name).replaceAll('_',' ')+'  ·  layer '+n.extras.level;return [n,o]})
}
