import * as T from 'three'
import {OrbitControls} from 'three/examples/jsm/controls/OrbitControls.js'
const {stock,scale,tour,signs}=window.DATA,$=s=>document.getElementById(s),R=n=>Array.from({length:n},(_,i)=>i),ck=b=>{if(!b)throw Error('failed identity')},fmt=n=>n.toLocaleString('en-US')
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
 reset();new ResizeObserver(resize).observe(host)
}catch(e){gl=null;host.innerHTML='WebGL unavailable. The exact product list and plates remain available.';$('png').disabled=true}
const {g:G,r,roots:V,dag}=stock,bit=(x,i)=>x>>i&1,p=x=>{let b=0;while(x){b^=1;x&=x-1}return b},val=k=>+$(k).value
const B=(x,y)=>G.reduce((v,a,i)=>v^(bit(x,i)&p(a&y)),0)
let D={},parents={},levels=R(6).map(()=>[]),pos={}
for(let i of R(11)){D[1<<i]=0;levels[0].push(1<<i)}
for(let [a,b,z] of dag){ck((a^b)===z&&B(a,b));parents[z]=[a,b];let d=1+Math.max(D[a],D[b]);D[z]=d;levels[d].push(z)}
levels.forEach((xs,d)=>xs.sort((a,b)=>a-b).forEach((x,j)=>{let a=Math.PI*2*j/xs.length+.37*d;pos[x]=new T.Vector3((d-2.5)*18,18*Math.sin(a),14*Math.cos(a))}))
options("axis",[["All seven",0],...V.map((x,i)=>["T"+(i+1)+" · "+x,x])],0)
function build(){
 const h=val('layer'),a=val('axis'),live=new Set()
 function visit(x){if(live.has(x))return;live.add(x);(parents[x]||[]).forEach(visit)}
 ;(a?[a]:V).forEach(visit)
 const ok=x=>D[x]<=h&&live.has(x),shown=dag.filter(t=>ok(t[2]))
 $('explain').textContent='Layer '+h+' / 5   •   '+shown.length+' products   •   '+V.filter(ok).length+' dispatched axes ready'+(a?'   •   selected mask '+a+' needs depth '+D[a]:'')
 $('list').textContent=shown.map(([a,b,z])=>'L'+D[z]+'    '+a+' ⊕ '+b+' = '+z+'    B = 1').join('\n')||'Inputs only'
 if(!gl)return
 if(root){scene.remove(root);root.traverse(a=>{a.geometry?.dispose();a.material?.map?.dispose();a.material?.dispose()})}
 root=new T.Group();scene.add(root)
 for(let x of live)if(ok(x)){
   const end=V.includes(x),col=end?0xffae5b:(D[x]?0x80a8e6:0x32c9b0)
   let node=new T.Mesh(new T.SphereGeometry(end?1.38:1.02,22,15),new T.MeshStandardMaterial({color:col,roughness:.52}))
   node.position.copy(pos[x]);root.add(node)
   if(end||a){
     const c=document.createElement("canvas");c.width=192;c.height=68
     const k=c.getContext('2d');k.fillStyle='#0c2231df';k.fillRect(0,0,192,68);k.font='bold 48px monospace';k.textAlign='center';k.fillStyle=end?'#ffbf7e':'#b8e9ed';k.fillText(x,96,51)
     const s=new T.Sprite(new T.SpriteMaterial({map:new T.CanvasTexture(c),depthTest:false}));s.position.copy(pos[x]);s.position.y+=2.4;s.scale.set(7,2.5,1);s.renderOrder=5;root.add(s)
   }
   for(let y of parents[x]||[]){
    let j=pos[y],k=pos[x],d=(k.x-j.x)*.44
    let path=new T.CubicBezierCurve3(j,j.clone().add(new T.Vector3(d,0,0)),k.clone().add(new T.Vector3(-d,0,0)),k)
    root.add(new T.Mesh(new T.TubeGeometry(path,30,.119,6,false),new T.MeshBasicMaterial({color:col,transparent:true,opacity:a?.94:.69})))
   }
 }
 render()
}
$('reset').onclick=()=>reset();$('layer').oninput=$('axis').onchange=build;build()
function save(name,url){let a=document.createElement('a');a.href=url;a.download=name;a.click()}
$('csv').onclick=()=>save('stock.csv','data:text/csv;charset=utf-8,'+encodeURIComponent('a,b,sum,depth\n'+dag.map(([a,b,z])=>[a,b,z,D[z]].join(',')).join('\n')))
$('png').onclick=()=>{render();save('stock.png',gl.domElement.toDataURL())}
$('data').onclick=()=>save('experiment.json','data:application/json;charset=utf-8,'+encodeURIComponent(JSON.stringify(DATA)))
let del=-1
const buttons=V.map((v,i)=>{let b=document.createElement('button');b.onclick=()=>{del=del===i?-1:i;matrix()};$('drop').append(b);return b})
function matrix(){
 let v=V.slice(0,val('calls')).filter((_,i)=>i!==del),z=''
 buttons.forEach((b,i)=>{b.textContent=(i===del?'✕ ':'')+'T'+(i+1)+' · '+V[i];b.style.color=i===del?o:g})
 let x=R(11).map(i=>v.reduce((s,a)=>s^((bit(a,i)^B(a,s))*a),0)),t=R(11).map(i=>bit(r,i)*r),e=x.map((a,i)=>a^t[i])
 ;[x,t,e].forEach((X,j)=>{
  let h=j*306+16;z+=txt(h,24,['Paid action','Target   r rᵀ','Difference'][j],ink,18,'start',700)
  for(let k of R(11)){
    z+=txt(h+36+21*k,50,k,ink,12,'middle')+txt(h+11,70+k*21,k,ink,12,'middle')
    for(let i of R(11))z+=rect(h+26+21*i,56+21*k,19,19,bit(X[i],k)?[g,u,o][j]:f)
  }
 })
 let count=0
 for(let a of R(2048))if(e.reduce((s,y,i)=>s^(bit(a,i)*y),0))count++
 $('matrix').innerHTML=svg(910,302,z);$('loss').textContent=v.length+' turns applied   •   '+count+' of 2,048 guards disagree'
 return count
}
$('calls').oninput=matrix;$('restore').onclick=()=>{del=-1;$('calls').value=7;matrix()};ck(!matrix())
function strip(){
 let i=val('rotate'),s=signs.readings[i].map(BigInt);ck((s[0]^s[1])===s[2])
 const pairs=[]
 for(let j of R(10))for(let k of R(10))if(k>j)pairs.push([j,k])
 let v=txt(14,23,'Cyclic start '+i,ink,17,'start',700)+txt(180,23,'Linear · 10',ink,15)+txt(316,23,'Polar pairs · 45',ink,15)+txt(918,23,'Rank',ink,15,'end')
 for(let j of R(3)){
   let y=44+33*j,a=k=>Number(s[j]>>BigInt(k)&1n);v+=txt(14,y+15,['Normalized','Repeat phase','Coherent'][j],ink,15)
   for(let k of R(55)){
    let t=k<10?a(k):a(k)^a(pairs[k-10][0])^a(pairs[k-10][1])
    if(j===2&&k>=10)ck(!t)
    v+=rect(180+k*12.5+(k>=10?11:0),y,10,22,t?[u,o,g][j]:f)
   }
   v+=txt(918,y+16,signs.ranks[j],ink,16,'end',700)
 }
 for(let j of R(3)){
  let h=14+j*305;v+=txt(h,182,['Normalized','Repeat phase','Coherent'][j],ink,15,'start',700)
  for(let [k,l] of pairs){
    let a=t=>Number(s[j]>>BigInt(t)&1n),b=a(k)^a(l)^a(10+pairs.findIndex(t=>t[0]===k&&t[1]===l))
    for(let [x,y] of [[k,l],[l,k]])v+=rect(h+20*x,198+20*y,18,18,b?[u,o,g][j]:f)
  }
 }
 $('strip').innerHTML=svg(940,412,v);$('phase').textContent='Distinct readings over 169 starts   •   '+signs.distinct.join(' / ')+'   •   polar ranks   '+signs.polarRanks.join(' / ')
}
$('rotate').oninput=strip;$('next').onclick=()=>{$('rotate').value=(val('rotate')+1)%169;strip()};strip()
const tours=[tour.bare,...tour.middle,tour.paid]
function grid(){
 let j=val('bank'),w=tours[j],i=val('time'),[a,v,s,m]=w[i],acc=w.slice(0,i+1).reduce((z,x)=>z|x[3],0)
 let z=txt(10,24,'Step '+i+' / '+(w.length-1),ink,17,'start',700)+txt(345,24,'Complete lines seen at each step',ink,17,'start',700)
 for(let k of R(9)){
   let x=10+102*(k%3),y=48+74*Math.floor(k/3),live=tour.local.includes(v[k])
   z+=rect(x,y,97,69,live?g:f)+txt(x+48,y+21,'from '+tour.grid[k],live?white:ink,12,'middle')+txt(x+48,y+51,(s[k]?'−':'+')+v[k],live?white:ink,21,'middle',700)
 }
 let dx=502/w.length
 for(let l of R(6))z+=txt(350,89+l*31,['R1','R2','R3','C1','C2','C3'][l],ink,14)
 w.forEach(([x,v,s,m],k)=>{
  let xx=388+dx*k
  z+=txt(xx+dx/2,55,x||'I',i===k?o:ink,13,'middle',700)
  for(let l of R(6))z+=rect(xx,68+31*l,dx-3,28,bit(m,l)?g:f)
  if(k===i)z+=rect(xx,257,dx-3,5,o)
 })
 $('grid').innerHTML=svg(920,285,z);$('visited').textContent='Current mask '+m+'   •   cumulative '+acc+' / 63   •   '+(i===w.length-1?'signed reset verified':'actor '+(a||'identity'))
 return acc
}
$('bank').onchange=()=>{$('time').max=tours[val('bank')].length-1;$('time').value=Math.floor(+$('time').max/2);grid()}
$('time').oninput=grid;$('rewind').onclick=()=>{$('time').value=0;grid()};$('last').onclick=()=>{$('time').value=$('time').max;grid()};grid()
function growth(){
 let k=val('size'),X=i=>100+76*i,Y=n=>367-Math.log10(n)*41,z=txt(15,23,'Algebraic operations and depth · log scale',ink,17,'start',700)
 for(let i of R(8)){let y=Y(10**i);z+=txt(75,y+5,'10^'+i,ink,14,'end')+line(86,y,890,y,f,2)}
 z+=line(X(k),40,X(k),367,o,1)
 for(let j of [3,1,2]){
  const col=j===3?u:j===1?g:'#647681',y=i=>Y(scale[i][j]+(j===1?7:0))
  for(let i of R(scale.length)){if(i)z+=line(X(i-1),y(i-1),X(i),y(i),col,2.6);z+=dot(X(i),y(i),k===i?5:3,col)}
 }
 for(let i of R(scale.length))z+=txt(X(i),392,scale[i][0],ink,14,'middle')
 z+=txt(480,419,'Ambient dimension  d = L + 8',ink,15,'middle')
 z+=txt(115,57,'Fixed controller',u,15)+txt(330,57,'Stock and turns',g,15)+txt(570,57,'Depth','#647681',15)
 let [d,w,h,c]=scale[k];$('growth').innerHTML=svg(910,430,z);$('price').textContent='d = '+d+'   •   '+fmt(c)+' original calls   •   '+fmt(w)+' products + 7 turns   •   depth '+h
}
$('size').oninput=growth;growth()
window.proof={gl:!!gl,matrix,grid,strip}


function echo(){
 const b=val('phasebit'),k=val('drift'),win=Math.max(k,100-k),x=536+k*3.44,y=83+(100-win)*3.3
 let z=txt(12,27,'Off-sheet probe     P  →  Φ(P)  →  Φ′Φ(P)',ink,18,'start',700)
 ;['Sector','First','Stable','Flipped'].forEach((a,i)=>z+=txt(58+114*i,75,a,ink,16,'middle',700))
 for(let t of [0,1]){
   const values=['t = '+t,(b?'−':'+')+(t?'JP':'P'),(t?'−':'+')+'P',(t?'+':'−')+'P']
   values.forEach((a,i)=>{let x=10+114*i,h=90+63*t;z+=rect(x,h,97,52,i<2?f:i===2?g:o)+txt(x+49,h+32,a,i<2?ink:white,19,'middle',700)})
 }
 z+=txt(12,258,'Probability',ink,16)+txt(286,258,(100-k)+'%',g,16,'middle')+txt(400,258,k+'%',o,16,'middle')
 z+=txt(534,27,'Optimal worst-case success',ink,18,'start',700)+txt(523,90,'1',ink,14,'end')+txt(523,253,'½',ink,14,'end')
 z+=line(536,83,536,248,ink)+line(536,248,880,248,ink)+line(536,83,708,248,u,4)+line(708,248,880,83,u,4)+line(x,y,x,248,o,2)+dot(x,y,6,o)
 for(let a of [0,50,100])z+=txt(536+3.44*a,273,a+'%',ink,14,'middle')
 z+=txt(708,307,'Probability of a radical flip',ink,15,'middle')
 $('echo').innerHTML=svg(919,326,z)
 $('success').textContent='Two uses   '+win+'%   •   one use with both calibrations   50%   •   '+(k===50?'no information':k<50?'keep the sign':'invert the sign')
 return win
}
$('phasebit').onchange=$('drift').oninput=echo;echo();window.proof.echo=echo

const joins=DATA.joins
options('cap',joins.map(([b],i)=>[b,i]),0)
function plot(){
 let j=val('cap'),z=txt(16,26,'Calls    /    budget + least silent correction',ink,16,'start',700)+txt(579,26,'Full pairs joined   ·   log₁₀',ink,16,'start',700)
 joins.forEach(([b,n,t,w,c,q],i)=>{
    let y=50+i*61
    if(j===i)z+=rect(0,y-5,936,54,f)
    z+=txt(22,y+28,b,ink,17,'start',600)+rect(80,y,2.28*b,44,u)+rect(80+2.28*b,y,2.28*q,44,o)+txt(190,y+28,b,white,18,'middle',700)+txt(417,y+28,q,white,18,'middle',700)+txt(480,y+28,'= '+c,ink,18)
    z+=rect(580,y+8,34*Math.log10(t),28,g)+txt(580+34*Math.log10(t)+9,y+28,fmt(t),ink,15)
    ck(b+q===c)
 })
 let [b,n,t,w,c,q]=joins[j];$('joins').innerHTML=svg(940,61+61*joins.length,z);$('pairCount').textContent=fmt(n)+' unordered meetings    •   largest list '+w+' full lifts   •   least total '+c
}
$('cap').onchange=plot;plot()
