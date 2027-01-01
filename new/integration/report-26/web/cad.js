const $=id=>document.getElementById(id),mint='#67e6cb',gold='#ffc178',blue='#93caff',vio='#c1b0ff',fg='#edf6f6';
const el=$('cad'),PI=Math.PI;
let live=false,render,az=.35,tilt=.79,solo=0;
const shifts=[[0,0,0],[-25,0,46],[-10,0,76],[5,0,39],[25,20,65],[25,-22,31]];
const aim=[[0,0,14,360],[-110,0,30,191],[-59,0,34,200],[4,0,31,200],[81,30,35,149],[81,-29,34,147]];
const mods=['Assembly','Input','Source','Cut','Tests','Return']
function material(k,m) {
 if(k.startsWith('label'))return k==='label'+frame.label?'amber':'teal'
 if(k.startsWith('probe'))return k==='probe'+frame.pos?'amber':'blue'
 if(k.startsWith('cell'))return +k.slice(4)<frame.display.length?'sea':'hull'
 if(k.startsWith('trit'))return k==='trit'+frame.trit?'amber':'edge'
 if(/^act[A-E]$/.test(k))return k==='act'+frame.letter?'amber':'teal'
 return m
}
function init3(){
 const T=THREE,gl=el.getContext('webgl2',{antialias:true,alpha:true,preserveDrawingBuffer:true});
 if(!gl)return cpu();
 const r=new T.WebGLRenderer({canvas:el,context:gl,alpha:true,antialias:true}),s=new T.Scene(),cam=new T.OrthographicCamera(-200,200,120,-120,1,2500);
 r.setPixelRatio(Math.min(devicePixelRatio,2));
 cam.up.set(0,0,1);
 const groups=mods.map(()=>{let m=new T.Group();s.add(m);return m});
 let mats={},geo={},items=[],type=[];
 for(const [k,[c,m,b]]of Object.entries(mesh.pal))mats[k]=new T.MeshStandardMaterial({color:'#'+c,roughness:Math.max(.25,b),metalness:m*.36})
 for(const [k,[v,f]]of Object.entries(mesh.shapes)){
   let q=new T.BufferGeometry();q.setAttribute('position',new T.Float32BufferAttribute(v.flat(),3));q.setIndex(f.flat());q.computeVertexNormals();geo[k]=q
 }
 for(const [g,k,m,v,h]of mesh.parts){
   let z=new T.Mesh(geo[h],mats[m]);z.position.set(...v);groups[g].add(z);items.push([z,k,m])
 }
 let cache={};
 function ink(t,m){
   let id=t+m;if(cache[id])return cache[id]
   let c=document.createElement('canvas'),ctx=c.getContext('2d');c.width=96*t.length;c.height=136;
   ctx.fillStyle='#'+mesh.pal[m][0];ctx.font='bold 104px Arial';ctx.textAlign='center';ctx.textBaseline='middle';ctx.fillText(t,c.width/2,70);
   const tex=new T.CanvasTexture(c);tex.colorSpace=T.SRGBColorSpace;tex.anisotropy=4;
   return cache[id]=new T.MeshBasicMaterial({map:tex,transparent:true,depthWrite:false})
 }
 for(const [g,t,x,y,z,h,m]of mesh.texts){
   let v=new T.Mesh(new T.PlaneGeometry(h*.94*t.length,h*1.33),ink(t,m));v.position.set(x,y,z+.09);groups[g].add(v)
   if(g===5&&y===-16)type.push(v)
 }
 s.add(new T.HemisphereLight(0xe6faff,0x90aacc,1.6));
 for(let [x,y,z,f,c]of [[-210,-250,380,2.05,0xfff5e4],[160,170,200,2.2,0xcbe6ff],[220,-260,90,.8,0xffe3bb]]){
  let l=new T.DirectionalLight(c,f);l.position.set(x,y,z);s.add(l)
 }
 return (w,h,a,x,y,z)=>{
   if(el.width!==Math.floor(w*r.getPixelRatio())||el.height!==Math.floor(h*r.getPixelRatio()))r.setSize(w,h,false)
   cam.left=-a/2;cam.right=a/2;cam.top=h/w*a/2;cam.bottom=-cam.top;cam.updateProjectionMatrix();
   cam.position.set(x+800*Math.cos(tilt)*Math.sin(az),y-800*Math.cos(tilt)*Math.cos(az),z+800*Math.sin(tilt));cam.lookAt(x,y,z)
   groups.forEach((o,j)=>{o.visible=!solo||solo===j;o.position.set(...shifts[j].map(v=>solo?0:v*$('explode').value/100))})
   for(let [o,k,m]of items)o.material=mats[material(k,m)]
   type.forEach((o,j)=>{o.visible=!!frame.display[j];if(o.visible)o.material=ink(frame.display[j],'ink')})
   r.render(s,cam)
 }
}
// No WebGL: project the convex footprint of each CAD part, shaded by module.
function cpu(){
 const ctx=el.getContext('2d');
 function hull(p){
  p.sort(([x,y],[u,v])=>x-u||y-v)
  let q=[];
  for(let w of p){while(q.length>=2){
   let [a,b]=q.at(-2),[c,d]=q.at(-1);if((c-a)*(w[1]-b)>(d-b)*(w[0]-a))break;q.pop()
  }q.push(w)}q.pop();return q
 }
 return(w,h,a,x,y,z)=>{
  $('viewtype').textContent='CAD / CPU · CONVEX PREVIEW'
  el.width=2*w;el.height=2*h;
  const t=Math.cos(az),u=Math.sin(az),c=Math.cos(tilt),s=Math.sin(tilt),k=2*w/a;
  function proj([X,Y,Z]){X-=x;Y-=y;Z-=z;return [w+k*(t*X+u*Y),h+k*(s*(u*X-t*Y)-c*Z),c*(u*X-t*Y)+s*Z]}
  let shape={},list=[]
  for(let [g,id,m,p,j]of mesh.parts)if(!solo||g===solo){
    if(!shape[j]){let pts=mesh.shapes[j][0].map(([i,l,r])=>proj([i+x,l+y,r+z]));shape[j]=hull(pts).concat(hull(pts.map(([x,y])=>[-x,-y])).map(([x,y])=>[-x,-y]))}
    let [X,Y,d]=proj(p.map((v,j)=>v+(solo?0:shifts[g][j]*$('explode').value/100)))
    list.push([d,X,Y,shape[j],material(id,m)])
  }
  for(let [d,X,Y,q,m]of list.sort((a,b)=>a[0]-b[0])){
    ctx.beginPath();for(let [i,j]of q)ctx.lineTo(i+X-w,j+Y-h)
    ctx.closePath();ctx.fillStyle='#'+mesh.pal[m][0];ctx.fill();ctx.strokeStyle='#081724';ctx.stroke()
  }
 }
}
function redraw(){
 if(!live)return
 if(!render)render=init3()
 let [x,y,z,a]=aim[solo],p=solo?0:$('explode').value/100
 $('module').textContent=mods[solo]+'  /  '+frame.mode+' · '+frame.code
 render(el.clientWidth,el.clientHeight,(a+p*106)*100/$('zoom').value,x,y,z+p*32)
}
function orbit(on=true){
 live=on;el.hidden=!on;$('studio').hidden=on;$('live').textContent=on?'Studio plate':'Orbit 3D';
 $('viewtype').textContent=on?'LIVE / ORTHOGRAPHIC':'PLATE A  /  FIXED CALIBRATION';
 if(!on)$('module').textContent='ABCDEDCBA  ·  07 / 09 / +'
 redraw()
}
$('home').onclick=()=>{tilt=.79;az=.35;$('explode').value=0;$('zoom').value=100;part(0)}
$('live').onclick=()=>orbit(!live);$('plan').onclick=()=>{tilt=PI/2-.001;az=0;orbit()}
$('zoom').oninput=()=>orbit();$('explode').oninput=()=>{if(solo)part(0);orbit()}
let down=null;el.onpointerdown=e=>{el.setPointerCapture(e.pointerId);down=[e.clientX,e.clientY,az,tilt]}
el.onlostpointercapture=()=>down=null
el.onpointermove=e=>{if(down){az=down[2]-(e.clientX-down[0])*.009;tilt=Math.max(.08,Math.min(1.57,down[3]+(e.clientY-down[1])*.008));redraw()}}
