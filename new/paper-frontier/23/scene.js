import * as T from 'three'
import {OrbitControls} from 'three/examples/jsm/controls/OrbitControls.js'
const {roots,project,table,mass,scaling,windows,G,perf}=window.DATA,$=s=>document.getElementById(s),R=n=>Array.from({length:n},(_,i)=>i),ck=b=>{if(!b)throw Error('failed identity')},fmt=n=>n.toLocaleString('en-US')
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
function reset(flat=false){if(!gl)return;cam.position.set(flat?0:14,flat?0:20,132);orbit.target.set(0,0,0);cam.zoom=1;orbit.update();resize()}
try{
 gl=new T.WebGLRenderer({antialias:true,preserveDrawingBuffer:true});gl.setPixelRatio(Math.min(2,devicePixelRatio));host.append(gl.domElement)
 scene=new T.Scene();scene.background=new T.Color(0x0c2231)
 cam=new T.OrthographicCamera(-50,50,25,-25,.1,1000)
 orbit=new OrbitControls(cam,gl.domElement);orbit.minZoom=.6;orbit.maxZoom=10;orbit.addEventListener('change',render)
 scene.add(new T.HemisphereLight(0xf6ffff,0x718494,2))
 let lamp=new T.DirectionalLight(0xfff9e3,3);lamp.position.set(-20,70,65);scene.add(lamp)
 reset();new ResizeObserver(resize).observe(host)
}catch(e){gl=null;host.innerHTML='WebGL unavailable. The exact grade records and plates remain available.';$('png').disabled=true}

const val=x=>+$(x).value, A=Object.keys(roots).map(Number),parent=[-1,0,0,2,0,4,5,6],idx=R(8)
const C=idx.map(i=>idx.map(j=>i===j?2:(parent[i]===j||parent[j]===i?-1:0)))
const sum=a=>a.reduce((x,y)=>x+y,0),inner=(a,b)=>sum(idx.map(i=>roots[a][i]*sum(idx.map(j=>C[i][j]*roots[b][j]))))
const mask=R(256).filter(x=>x&&!roots[x])
options('s',mask.map(x=>[x,x]),144)
let pairs=[]
function choose(){
 let s=val('s');pairs=A.filter(a=>a<(a^s)&&roots[a^s]).map(a=>[a,a^s])
 ck(pairs.length===28)
 options('pair',pairs.map(([a,b],i)=>[(i+1)+' · '+a+' ↔ '+b,i]),0)
 $('coords').textContent=pairs.map(([a,b],i)=>[i+1,a,b,roots[a],roots[b]].join('    ')).join('\n')
 rebuild()
}
function rebuild(){
 const i=val('pair'),[a,b]=pairs[i]
 $('detail').textContent='Root lines '+a+' ⊕ '+b+' = '+val('s')+'   •   inner product '+inner(a,b)+'   •   squared wedge norm 4'
 let z=txt(15,32,'Collision basis   /   wedge Gram matrix',ink,20,'start',700)+txt(15,65,'Rows and columns follow the pair selector. Diagonal 4, all other entries 0.',ink,15)
 let gram=0
 pairs.forEach(([x,y],j)=>pairs.forEach(([u,v],k)=>{
  let d=inner(x,u)*inner(y,v)-inner(x,v)*inner(y,u)
  ck(d===(j===k?4:0))
  z+=rect(15+12*k,85+12*j,11,11,d?j===i?o:g:(j===i||k===i?'#facbb6':f))
 }))
 z+=txt(405,112,'Selected root coordinates',g,18,'start',700)
 for(let [j,x] of [a,b].entries()){
 z+=txt(405,156+45*j,x,ink,18)
 roots[x].forEach((d,k)=>{z+=rect(477+52*k,132+45*j,49,34,d?g:f)+txt(502+52*k,155+45*j,d,d?white:ink,16,'middle')})
 }
 z+=txt(405,260,'Simple roots   /   charged masks',g,18,'start',700)
 let px=[589,589,510,431,668,747,826,905],py=[311,388,311,311,311,311,311,311]
 idx.slice(1).forEach(j=>z+=line(px[j],py[j],px[parent[j]],py[parent[j]],ink,3))
 idx.forEach(j=>z+=dot(px[j],py[j],23,white,g)+txt(px[j],py[j]+6,DATA.basis[j],ink,15,'middle',700))
 $('gram').innerHTML=svg(960,438,z)
 if(!gl)return
 if(root){scene.remove(root);root.traverse(t=>{t.geometry?.dispose();t.material?.dispose()})}
 root=new T.Group();scene.add(root)
 function pt(x,t=1){let [a,b,c]=project[x];return new T.Vector3(a,b,c*val('depth')/100).multiplyScalar(t*22)}
 let marks=new Set(pairs.flat())
 for(let x of A)for(let sign of [-1,1]){
  let hot=x===a||x===b
  let item=new T.Mesh(new T.SphereGeometry(hot?1.25:marks.has(x)?.55:.31,16,12),new T.MeshStandardMaterial({color:x===a?0xffd071:x===b?0xff7861:marks.has(x)?0x41d2bd:0x9eafc2}))
  item.position.copy(pt(x,sign));root.add(item)
 }
 for(let [x,y] of pairs)for(let sign of [-1,1]){
   root.add(new T.Line(new T.BufferGeometry().setFromPoints([pt(x,sign),pt(y,sign)]),new T.LineBasicMaterial({color:x===a?0xffd071:0x33797a})))
 }
 let corners=[pt(a),pt(b),pt(a,-1),pt(b,-1)]
 let poly=new T.BufferGeometry().setFromPoints(corners);poly.setIndex([0,1,2,0,2,3])
 root.add(new T.Mesh(poly,new T.MeshBasicMaterial({side:T.DoubleSide,color:0xffbd59,transparent:true,opacity:.29})))
 for(let x of [a,b])root.add(new T.Line(new T.BufferGeometry().setFromPoints([pt(x),pt(x,-1)]),new T.LineBasicMaterial({color:0xffcb8d})))
 render()
}
$('home').onclick=()=>reset();$('flat').onclick=()=>{ $('depth').value=0;rebuild();reset(true)}
$('png').onclick=()=>{render();let a=document.createElement('a');a.href=gl.domElement.toDataURL();a.download='E8-'+val('s')+'-'+val('pair')+'.png';a.click()}
$('s').onchange=choose;$('pair').onchange=rebuild;$('depth').oninput=rebuild
choose()
const N=348364800,E=N*256,delta=784/N,end=(1-delta)/(256-delta)
function curve(){
 const x=t=>100+797*t,error=t=>(delta+(Math.sqrt((1-t*end)*(1-delta))-Math.sqrt(255*t*end))**2)/256
 const y=t=>88-(Math.log10(t)+2)*41
 let z=txt(12,29,'Twelve calls   /   one shared report',ink,21,'start',700)+txt(12,57,'Signed error probability  ·  log scale',o)
 for(let i=2;i<=8;i++)z+=line(100,y(10**-i),900,y(10**-i),f,2)+txt(85,y(10**-i)+5,'10⁻'+i,ink,14,'end')
 for(let j=0;j<=5;j++)z+=txt(x(j/5),370,(1e9*end*delta*j/5).toFixed(2),ink,15,'middle')
 let t=val('share')/1000
 z+='<polyline fill="none" stroke="'+o+'" stroke-width="3" points="'+R(1001).map(i=>x(i/1000)+','+y(error(i/1000))).join(' ')+'"/>'
 z+=line(x(t),y(error(t)),x(t),350,g,1.5)+dot(x(t),y(error(t)),6,g)+txt(496,408,'Grade errors per billion trials',ink,16,'middle',600)
 z+=txt(500,225,'Both axes show error. Lower is better.',ink,15,'middle')+txt(500,253,'Zero grade errors   →   1 in 256 signed errors',o,15,'middle',700)
 $('scores').textContent=(100*t).toFixed(1)+'%   •   grade error '+(t*end*delta).toExponential(6)+'   •   signed error '+error(t).toExponential(6)
 $('curve').innerHTML=svg(960,428,z)
 return error(t)
}
$('exact').onclick=()=>{$('share').value=0;curve()};$('best').onclick=()=>{$('share').value=1000;curve()};$('share').oninput=curve;curve()
function steps(){
 const k=val('calls'),[,x,y]=table[k]
 $('fractions').textContent=k+' calls   •   grade error '+fmt(x)+' / '+fmt(N)+'   •   signed error '+fmt(y)+' / '+fmt(E)
 let z=txt(12,30,'Separate optima   /   error by query budget',ink,21,'start',700)+txt(12,61,'Grade',g,16,'start',700)+txt(100,61,'Signed',o,16,'start',700)+txt(924,61,'Bar length gives decimal orders of error reduction',ink,15,'end')
 table.slice(0,14).forEach(([i,x,y])=>{
 let a=50+65*i
 if(i===k)z+=rect(a-27,78,58,295,'#eef3f6')
 for(let [j,t] of [x/N,y/E].entries()){
 let b=t?-Math.log10(t)*27:250
 z+=rect(a-19+23*j,335-b,17,Math.max(2,b),j?o:g)
 if(!t)z+=txt(a-10+23*j,106,'✓',white,13,'middle',700)
 }
 z+=txt(a+1,362,i,i===k?o:ink,17,'middle',700)
 })
 z+=txt(480,405,'Calls   ·   check marks indicate exact recovery',ink,15,'middle')
 $('steps').innerHTML=svg(960,420,z)
}
$('calls').oninput=steps;steps()
function growth(){
 let m=val('m'),z=txt(12,32,'Calls required for certainty',ink,21,'start',700)+txt(590,32,'Rank distribution at m = '+m,ink,20,'start',700)
 for(let i of [0,8,16,24,32])z+=line(47,340-i*8,523,340-i*8,f,2)+txt(35,345-i*8,i,ink,14,'end')
 for(let i=2;i<=32;i++){
 let x=23+15*i
 z+=line(x,340-i*8,x,340-(i+(1-i%2))*8,ink,2)+dot(x,340-i*8,3,g)+dot(x,340-(i+(1-i%2))*8,4,'none',o)
 if(i%4===0)z+=txt(x,367,i,ink,14,'middle')
 if(i===m)z+=line(x,350,x,340-i*8,'#8899ad',2)
 }
 z+=txt(190,400,'Half dimension m',ink)+txt(590,91,'Probability under uniform forms',ink,14)
 let r=scaling[m],w=330/r.length
 r.forEach((v,i)=>{let h=215*v;z+=rect(590+w*i,340-h,w-3,h,g)+txt(590+w*(i+.5),362,i*2,ink,12,'middle')})
 z+=txt(755,399,'Binary rank',ink,15,'middle')+txt(57,65,'●  Grade',g,15,'start',700)+txt(164,65,'○  Signed',o,15,'start',700)
 $('rank').textContent='m = '+m+'   •   grade '+m+'   •   signed '+(2*Math.floor(m/2)+1)
 $('growth').innerHTML=svg(960,414,z)
}
$('m').oninput=growth;growth()
options('gap',R(4).map(i=>['Gap '+(i+1),i]),1)
function gaps(){
 let k=val('gap'),z=txt(12,32,'Five consecutive nines   /   one missing three',ink,21,'start',700)
 for(let j of R(4)){
 let y=89+j*60
 if(k===j)z+=rect(8,y-26,938,52,'#ebf3f3')
 z+=txt(24,y+5,'Gap '+(j+1),ink,14)
 for(let i of R(5)){
 let x=120+130*i
 if(i<4)z+=line(x,y,x+130,y,'#b9cecd',2)+dot(x+65,y,15,i===j?o:white,i===j?o:g)+txt(x+65,y+5,i===j?'×':'3',i===j?white:g,16,'middle',700)
 z+=dot(x,y,18,ink)+txt(x,y+5,'9',white,15,'middle',600)
 }
 z+=txt(722,y+5,windows[j]+' surviving residuals',windows[j]?g:o,16,'start',700)
 }
 z+=txt(15,328,'Projected positions only. Left groups, eights, zero and the inserted six are included in the test.',ink,15)
 $('gaps').innerHTML=svg(960,346,z)
 let v=txt(12,30,'Completed-round states   /   149-call cap',ink,21,'start',700)
 for(let j=0;j<=8;j+=2)v+=line(66,351-j*34,903,351-j*34,f,2)+txt(52,357-j*34,'10^'+j,ink,14,'end')
 perf.filter(a=>a.length>1).forEach(([m,...a],i)=>{
 let color=[u,'#b58116','#8c5882',o,g,ink,'#707e81'][i],x=j=>85+j*37,y=t=>t?351-34*Math.log10(t):373
 v+='<polyline points="'+a.map((t,j)=>x(j)+','+y(t)).join(' ')+'" fill="none" stroke-width="2" stroke="'+color+'"/>'
 a.forEach((t,j)=>v+=dot(x(j),y(t),2,color))
 v+=txt(90+i*125,65,'m = '+m,color,14,'start',700)
 })
 v+=txt(53,378,'0',ink,14,'end')+txt(480,415,'Round number   ·   terminal zeros shown below logarithmic axis',ink,15,'middle')
 for(let j=1;j<=23;j+=2)v+=txt(85+(j-1)*37,395,j,ink,12,'middle')
 $('layers').innerHTML=svg(960,435,v)
}
$('gap').onchange=gaps;gaps()
window.proof={gl:!!gl,curve,growth,steps,gaps,choose}
