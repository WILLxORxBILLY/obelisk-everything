import * as T from 'three'
import {OrbitControls} from 'three/examples/jsm/controls/OrbitControls.js'
const {cases,tail}=window.DATA,$=s=>document.getElementById(s),R=n=>Array.from({length:n},(_,i)=>i),N=R(9),b=(x,j)=>x>>j&1,p=x=>{let a=0;while(x){a^=1;x&=x-1}return a},check=v=>{if(!v)throw Error('control failed')},fmt=x=>x.toLocaleString('en-US')
const ink='#16354b',sea='#087d77',red='#c04d26',fog='#e1ecef'
const txt=(x,y,s,size=15,color=ink,a='start',wt=500)=>'<text x="'+x+'" y="'+y+'" text-anchor="'+a+'" font-size="'+size+'" font-weight="'+wt+'" fill="'+color+'">'+s+'</text>'
const rect=(x,y,w,h,col,r=0)=>'<rect x="'+x+'" y="'+y+'" width="'+w+'" height="'+h+'" rx="'+r+'" fill="'+col+'"/>'
const line=(x,y,X,Y,col=ink,w=1)=>'<path d="M'+x+' '+y+'L'+X+' '+Y+'" stroke="'+col+'" stroke-width="'+w+'" fill="none"/>'
const dot=(x,y,r,col,c=col,w=0)=>'<circle cx="'+x+'" cy="'+y+'" r="'+r+'" fill="'+col+'" stroke="'+c+'" stroke-width="'+w+'"/>'
const svg=(w,h,z)=>'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 '+w+' '+h+'" style="font-family:DejaVu Sans,sans-serif">'+rect(0,0,w,h,'#fff')+z+'</svg>'
function save(name,text){const a=document.createElement('a');a.download=name;a.href=URL.createObjectURL(new Blob([text],{type:'text/csv'}));a.click();setTimeout(()=>URL.revokeObjectURL(a.href),5000)}
function sequence(c){
 let X=N.map(()=>0),states=[X]
 for(let a of c.w){let i=+a;X=X.slice();X[i]^=N.reduce((v,j)=>v^(b(c.g[i],j)?X[j]:0),1<<i);states.push(X)}
 for(let i of N){check(X[i]===b(c.r,i)*c.r);check(c.g[i]===c.p.reduce((v,x)=>v^(b(x,i)*x),0))}
 c.states=states
 for(let h=0;h<512;h++)check(probe(c,h,75).s===c.signs[h])
 check(c.ans.reduce((a,x)=>a^x)===1)
}
function probe(c,h,t){
 let x=0,s=0
 for(let k=0;k<t;k++){let i=+c.w[k];if(b(h,i)^p(c.g[i]&x)){x^=1<<i;s^=p((x&c.g[i])>>(i+1))}}
 check(x===c.states[t].reduce((v,y,i)=>v+(p(y&h)<<i),0))
 return {s,x,y:c.g.reduce((v,g,i)=>v^(p(g&x)<<i),h)}
}
cases.forEach(sequence)
let c=cases[0],scene,cam,renderer,ctrl,mesh,grid
const host=$('stage')
function camera(u=1.2,v=1,w=1.8){if(!cam)return;cam.zoom=1;cam.position.set(100*u,100*v,100*w);ctrl.target.set(0,0,0);cam.lookAt(ctrl.target);ctrl.update();fit()}
function fit(){
 if(!cam)return
 let w=host.clientWidth,h=host.clientHeight,r=w/h,l=Math.max(46,30/r)
 Object.assign(cam,{top:l,bottom:-l,left:-l*r,right:l*r})
 cam.updateProjectionMatrix();renderer.setSize(w,h);render()
}
function render(){if(renderer)renderer.render(scene,cam)}
try{
 renderer=new T.WebGLRenderer({antialias:true,preserveDrawingBuffer:true});renderer.setPixelRatio(Math.min(2,devicePixelRatio));host.append(renderer.domElement)
 scene=new T.Scene();scene.background=new T.Color(0x0c2334)
 cam=new T.OrthographicCamera(-45,45,45,-45,.1,1500)
 ctrl=new OrbitControls(cam,renderer.domElement);ctrl.addEventListener('change',render);ctrl.minZoom=.5;ctrl.maxZoom=7
 scene.add(new T.HemisphereLight(0xe7ffff,0x7395ad,2.3))
 let sun=new T.DirectionalLight(0xfff5da,2.6);sun.position.set(40,90,30);scene.add(sun)
 mesh=new T.InstancedMesh(new T.BoxGeometry(3.2,1,3.2),new T.MeshStandardMaterial({roughness:.37,metalness:.16}),256);mesh.frustumCulled=false;scene.add(mesh)
 grid=new T.GridHelper(36,9,0x87babe,0x87babe);scene.add(grid)
 let base=new T.GridHelper(36,9,0x386777,0x386777);base.position.y=-37.5;scene.add(base)
 let edge=new T.LineSegments(new T.EdgesGeometry(new T.BoxGeometry(36,75,36)),new T.LineBasicMaterial({color:0x588095}));scene.add(edge)
 camera();new ResizeObserver(fit).observe(host)
}catch(e){host.innerHTML='<p style="padding:50px 20px">WebGL unavailable. The exact two-dimensional slice and numerical controls remain active.</p>';renderer=null;cam=null}
function draw3(t){
 if(!renderer)return
 let k=0,m=new T.Matrix4()
 for(const [i,j,a,end]of c.bars){
  if(a>t||(+$('row').value!==-1&&+$('row').value!==i))continue
  let d=Math.min(end,t)
  m.makeScale(1,d-a+1,1);m.setPosition((j-4)*4,(a+d-1)/2-37.5,(i-4)*4)
  mesh.setMatrixAt(k,m);mesh.setColorAt(k++,new T.Color(i===j?0xf79c45:(end>=t?0x40e3c8:0x228aab)))
 }
 mesh.count=k;mesh.instanceMatrix.needsUpdate=true;if(mesh.instanceColor)mesh.instanceColor.needsUpdate=true
 grid.position.y=t-37.42;render()
}
$('reset').onclick=()=>camera();$('top').onclick=()=>camera(0,2,.0001);$('side').onclick=()=>camera(0,0,2)
$('png').onclick=()=>{if(!renderer)return;let a=document.createElement('a');a.download='section.png';a.href=renderer.domElement.toDataURL();a.click()}
N.forEach(i=>$('row').add(new Option('Row '+i,i)))
let timer;function stop(){clearInterval(timer);$('play').textContent='Play';timer=null}
function show(){
 let t=+$('time').value,h=Math.min(511,Math.max(0,Math.round(+$('guard').value))),X=c.states[t],{s,x,y}=probe(c,h,t)
 draw3(t)
 let z=txt(12,22,'Comparison graph',16,ink,'start',700)+txt(281,22,'Hit matrix  X('+t+')',16,ink,'start',700)
 let pos=c===cases[0]?[[72,160],[182,62],[183,176],[113,98],[45,213],[235,78],[216,220],[58,102],[169,117]]:[[66,172],[49,62],[205,207],[130,117],[38,221],[99,49],[236,153],[74,113],[172,161]]
 for(let i of N)for(let j of N)if(i<j&&b(c.g[i],j))z+=line(...pos[i],...pos[j],'#67929f',3)
 for(let i of N){
  let [a,d]=pos[i];if(t&&+c.w[t-1]===i)z+=dot(a,d,20,'none',red,2)
  z+=dot(a,d,14,b(x,i)?sea:'#fff',b(y,i)?'#ff9839':ink,b(y,i)?4:1.5)+txt(a,d+5,i,14,b(x,i)?'white':ink,'middle',700)
  let xx=303+i*23,yy=55+i*23
  z+=txt(xx+10,47,i,13,ink,'middle')+txt(288,yy+15,i,13,ink,'middle')
  for(let j of N)z+=rect(303+23*j,yy,21,21,b(X[i],j)?(i===j?red:sea):fog,2)
 }
 z+=txt(9,274,'Fill  x    •    Gold rim  y    •    Red ring  call',12)+txt(293,274,'rows  i     /     columns  j',13)
 $('snap').innerHTML=svg(528,286,z)
 $('at').textContent=t+' / 75 calls'
 $('digits').innerHTML=c.w.slice(0,Math.max(0,t-1))+(t?'<mark>'+c.w[t-1]+'</mark>':'')+c.w.slice(t)
 $('status').innerHTML='<b>'+(p(c.r&h)?'Off orbit':h?'Live guard':'Inactive zero')+'</b> &nbsp; · &nbsp; mask '+x+' &nbsp; · &nbsp; guard now '+y+' &nbsp; · &nbsp; sign '+(s?'−':'+')
 ;[...$('probes').children].forEach((el,i)=>el.classList.toggle('active',h===c.p[i]))
}
function at(t){$('time').value=t;show()}
function guard(h){$('guard').value=h;show()}
function update(){
 c=cases[+$('case').value];$('probes').replaceChildren()
 c.p.forEach((h,i)=>{let el=document.createElement('button');el.textContent=h+(c.ans[i]?' −':' +');el.className=c.ans[i]?'neg':'pos';el.onclick=()=>guard(h);$('probes').append(el)})
 guard(c.p[c.ans.indexOf(1)]);layers()
}
$('time').oninput=show;$('case').onchange=update;$('guard').oninput=show;$('guard').onchange=()=>guard(Math.min(511,Math.max(0,Math.round(+$('guard').value))))
$('live').onclick=()=>guard(c.p[0]);$('off').onclick=()=>guard(c.r&-c.r)
$('prev').onclick=()=>{stop();at(+$('time').value-1)};$('next').onclick=()=>{stop();at(+$('time').value+1)}
$('row').onchange=show
$('play').onclick=()=>{if(timer)return stop();if(+$('time').value===75)at(0);$('play').textContent='Pause';timer=setInterval(()=>{at(+$('time').value+1);if(+$('time').value===75)stop()},175)}
$('csv').onclick=()=>save('prefix.csv',['paid,actor,'+N.map(i=>'row'+i).join(','),...c.states.map((v,t)=>[t,c.w[t-1]??'',...v].join(','))].join('\n'))
function layers(){
 const j=+$('depth').value,x=i=>80+20*i,y=n=>289-Math.log10(n)*23
 let z=txt(45,32,'Exact reachable matrices  •  log₁₀ count',20,ink,'start',700)
 for(let i=0;i<=10;i+=2)z+=line(80,y(10**i),842,y(10**i),fog,2)+txt(66,y(10**i)+5,i,14,ink,'end')
 for(let i=0;i<=38;i+=2)z+=txt(x(i),313,i,13,ink,'middle')
 for(let [idx,C]of cases.entries()){
  let color=idx?red:sea,last=[80,y(1)]
  C.frames.forEach(([d,f,n])=>{let X=x(d),Y=y(n);z+=line(...last,X,Y,color,2.5)+dot(X,Y,d===j?5:1.8,color);last=[X,Y]})
  z+=dot(543+145*idx,26,5,color)+txt(556+145*idx,32,idx?'Case B':'Case A',16,color)
 }
 z+=line(x(j),51,x(j),292,ink,1)+txt(80,345,'Depth  j',15)+txt(840,345,j===38?'First intersection   •   37 + 38 = 75':'Disjoint through depth '+j,17,j===38?red:sea,'end',700)
 $('front').innerHTML=svg(898,366,z)
 const [d,f,n,u]=c.frames[j-1];$('layer').textContent='Depth '+d+'   /   '+fmt(n)+' matrices   /   '+fmt(f)+' frames through this depth   /   '+(u?'meet':'disjoint')
}
$('depth').oninput=layers;update()

let a,paths,prices,transport
tail.forEach((v,i)=>{if(v.w)$('size').add(new Option('d = '+v.d,i))})
$('size').value=4
function scaling(){
 const x=d=>80+(Math.log2(d)-1)*89,y=n=>347-Math.log10(n)*46
 let z=txt(45,31,'Transport across dimensions',22,ink,'start',700)+txt(846,30,'Logarithmic axes',14,ink,'end')
 for(let j=0;j<=6;j++)z+=line(80,y(10**j),856,y(10**j),fog,2)+txt(68,y(10**j)+5,fmt(10**j),13,ink,'end')
 for(let j=1;j<=9;j++)z+=txt(x(2**j),373,2**j,14,ink,'middle')
 z+=txt(80,401,'Dimension  d',14)+txt(80,60,'Calls',14)
 for(let [key,color]of [['bound',sea],['cost',red]]){
  let prev
  for(let v of tail){
   let pt=[x(v.d),y(v[key])];if(prev)z+=line(...prev,...pt,color,2.3)
   z+=dot(...pt,a===v?5.2:2.6,color);prev=pt
  }
 }
 for(let [d,m]of [[4,12],[6,28],[8,55],[10,75]])z+=dot(x(d),y(m),4,ink)
 z+=dot(81,347,4,ink)+txt(93,339,'0',13,ink)
 for(let [k,col,title]of [[0,ink,'Exact B(d)'],[1,red,'Constructed word'],[2,sea,'Forced transport']])z+=dot(125,88+24*k,4,col)+txt(136,93+24*k,title,15,col)
 z+=txt(846,402,'Zero at d = 2 placed on baseline',13,ink,'end')
 $('scale').innerHTML=svg(904,418,z)
}
function halt(){clearInterval(transport);transport=null;$('fill').textContent='Play'}
function path(){
 halt();a=tail[+$('size').value];let n=a.d-7,U=Array(n).fill(0),cost=0,x=Array(a.g.length).fill(0)
 let adj=a.g.map(g=>{let v=[],i=0,g0=BigInt(g);while(g0){if(g0&1n)v.push(i);g0>>=1n;i++}return v})
 // The chain is generated symbolically, avoiding rounded bitmasks at high dimension.
 for(let i=7;i<x.length;i++)adj[i]=[i===7?3:i-1,...(i+1<x.length?[i+1]:[])]
 paths=[U.slice()];prices=[0]
 for(let i of a.w){
  let hit=adj[i].reduce((v,j)=>v^x[j],+(i===3))
  if(hit){x[i]^=1;if(i===3)U[0]^=1;if(i>=7){U[i-7]^=1;U[i-6]^=1}}
  paths.push(U.slice());let val=U.reduce((v,k,j)=>v+k*(j+1),0);check(Math.abs(val-cost)<=1);prices.push(val);cost=val
 }
 check(cost===a.bound&&a.cost===a.w.length)
 $('instant').max=a.cost;$('instant').value=a.cost
 scaling();paint()
}
function paint(){
 let t=+$('instant').value,u=paths[t],n=u.length,cv=$('rail'),w=cv.width=Math.max(750,Math.round(cv.clientWidth*2)),h=cv.height=510,g=cv.getContext('2d')
 g.fillStyle='#102d40';g.fillRect(0,0,w,h)
 for(let i=0;i<w;i++){
  let A=Math.floor(i*paths.length/w),B=Math.max(A+1,Math.floor((i+1)*paths.length/w))
  for(let j=0;j<n;j++){
   let v=0;for(let k=A;k<B;k++)v+=paths[k][j]
   if(v){g.fillStyle='rgba(51,215,181,'+(v/(B-A))+')';g.fillRect(i,Math.floor(j*480/n),1,Math.ceil(480/n))}
  }
 }
 let k=0;a.parts.forEach((v,i)=>{g.fillStyle=['#eda44d','#f9d699','#e57b55','#8498de'][i%4];g.fillRect(k*w/a.cost,487,v*w/a.cost,23);k+=v})
 g.fillStyle='white';g.fillRect(Math.min(w-3,t*w/a.cost),0,3,h)
 $('cost').textContent='Call '+fmt(t)+' / '+fmt(a.cost)+'  ·  Φ = '+fmt(prices[t])+' / '+fmt(a.bound)+'  ·  '+u.reduce((x,y)=>x+y)+' of '+n+' bits filled'
 let z=txt(12,30,'Position weights  1 … '+n,17,ink,'start',700),dx=860/n
 for(let i=0;i<n;i++){z+=rect(15+i*dx,50,dx-1,40,u[i]?sea:fog,2)
 if(n<33||i%5===0)z+=txt(15+(i+.5)*dx,77,i+1,n<33?15:10,u[i]?'#fff':ink,'middle')}
 $('bits').innerHTML=svg(900,110,z)
}
$('rail').onclick=e=>{$('instant').value=Math.round(e.offsetX/$('rail').clientWidth*a.cost);paint()}
$('instant').oninput=paint;$('size').onchange=path
$('fill').onclick=()=>{if(transport)return halt();if(+$('instant').value===a.cost)$('instant').value=0
 $('fill').textContent='Pause';transport=setInterval(()=>{$('instant').value=+$('instant').value+Math.ceil(a.cost/260);paint();if(+$('instant').value===a.cost)halt()},60)}
$('end').onclick=()=>{halt();$('instant').value=a.cost;paint()}
$('download').onclick=()=>save('transport.csv',['paid,actor,potential,bits_nearest_first',...paths.map((u,t)=>[t,a.w[t-1]??'',prices[t],u.join('')].join(','))].join('\n'))
path();window.addEventListener('resize',paint)
$('test').textContent='1,024 guard runs checked  ·  2 residual matrices  ·  2 Gram panels  ·  '+(renderer?'WebGL online':'planar mode')
window.verify={gl:!!renderer,cases,get phi(){return prices.at(-1)}}
