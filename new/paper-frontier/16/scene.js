import * as T from 'three'
import {OrbitControls} from 'three/addons/controls/OrbitControls.js'
import {GLTFExporter} from 'three/addons/exporters/GLTFExporter.js'
const $=id=>document.getElementById(id),N=id=>+$(id).value,idx=id=>$(id).selectedIndex,seq=n=>Array.from({length:n},(_,i)=>i),D=window.DATA
const ink='#17283a',muted='#516579',teal='#007575',wine='#a9371d',blue='#3c5e93',gold='#ffb06a',ice='#8de5db',light='#b1c5d8'
const colors=['#ffb060','#69d9ca','#abacff','#f092ad','#6bc5ff','#d3de7c','#ee734e','#b490da','#e5f7ff','#76ba77','#ecb6ec','#d5ad83']
const col=i=>colors[i%colors.length]
const save=(data,file,type='text/plain')=>{let a=document.createElement('a');a.href=URL.createObjectURL(new Blob([data],{type}));a.download=file;a.click();setTimeout(()=>URL.revokeObjectURL(a.href),3500)}
const options=(id,L)=>$(id).innerHTML=L.map((a,i)=>'<option value="'+i+'">'+a+'</option>').join('')
const V=(...a)=>new T.Vector3(...a),box=$('plane')
let gl
try{gl=new T.WebGLRenderer({antialias:true,alpha:true,preserveDrawingBuffer:true})}catch{}
const canvas=gl?gl.domElement:document.createElement('canvas')
box.append(canvas)
const scene=new T.Scene(),camera=new T.OrthographicCamera(-5,5,4,-4,.01,1000),control=new OrbitControls(camera,canvas)
control.enablePan=false;control.minZoom=.5;control.maxZoom=8
const key=new T.DirectionalLight(0xfff2dc,2.2);key.position.set(3,6,5)
const rim=new T.DirectionalLight(0x9dcdff,2.6);rim.position.set(-3,-4,-3)
scene.add(new T.HemisphereLight(0xd8ecff,0xa0b3d5,1.65),key,rim)
const rails=new T.Group(),layer=new T.Group(),floor=new T.Group()
scene.add(rails,layer,floor)
function clear(group){for(let o of group.children){o.geometry.dispose();o.material.dispose()}group.clear()}
function wire(parent,P,c,opacity=1){
 const geom=new T.BufferGeometry().setFromPoints(P)
 let l=new T.Line(geom,new T.LineBasicMaterial({color:c,transparent:true,opacity}));parent.add(l);return l
}
function sphere(parent,pt,c,r){
 let l=new T.Mesh(new T.SphereGeometry(r,20,14),new T.MeshStandardMaterial({color:c,roughness:.43,metalness:.16}));l.position.copy(pt);parent.add(l);return l
}
let n,E,W,P,H,A,L,selected=-1,kind,sceneName,playing=false,time,form,raw=[]
const demo=[9,5,6,10,13,14,17,18,21,22,25,26]
const names=demo.map(n=>'Uniform star · '+n).concat(['Cycle · 7','Broom 8','Two forks 8','Broom 10','Star 5'])
options('which',names)
const xy=(i,m,r=1)=>[r*Math.cos(i*2*Math.PI/m),r*Math.sin(i*2*Math.PI/m)]
function data(reset=true){
 let u=idx('which');sceneName=names[u];kind=u<demo.length?'star':u==demo.length?'circle':'tree'
 $('whichloop').style.display=kind=='tree'?'':'none'
 if(kind=='star'){
  n=demo[u];E=seq(n-1).map(i=>[0,i+1]);W=D.stars[n].spokes
 }else if(kind=='circle'){
  n=7;E=seq(n).map(i=>[i,(i+1)%n]);let pal=q=>q.concat(q.slice(0,-1).reverse());let B=[...pal([0,1,2]),...pal([6,5,4,3])];W=B.concat(B)
 }else{
  let t=D.tree[sceneName];E=t.edges;n=E.length+1
  if(reset){options('member',t.rows.map(([l],i)=>'#'+(i+1)+' · '+l+' calls'));$('member').selectedIndex=t.rows.length-1}
  W=t.rows[idx('member')][1]
 }
 P=kind=='circle'?seq(n).map(i=>xy(i,n)):seq(n).map(i=>i?xy(i-1,n-1):[0,0])
 if(kind=='tree'&&sceneName.startsWith('Broom'))P=[[-.6,0],[-.97,.5],[-.97,-.5],[-.1,0],[.44,0],[.95,0],[.95,-.59],[.4,-.59],[-.1,-.59],[-.1,-1]].slice(0,n)
 if(sceneName=='Two forks 8')P=[[-.65,0],[-1,.58],[-1,-.58],[-.22,0],[.22,0],[.65,0],[1,.58],[1,-.58]]
 L=W.length
 let a=seq(n);H=[a]
 for(let i of W){let [u,v]=E[i];a=a.slice();[a[u],a[v]]=[a[v],a[u]];H.push(a)}
 if(!a.every((x,i)=>x==i))throw Error('unclosed orbit')
 $('frame').max=L;$('frame').value=L;selected=-1
 $('focus').innerHTML=['All',...seq(n)].map((i,j)=>'<button style="border-left-color:'+(j?col(i):light)+'" aria-label="Follow '+i+'">'+i+'</button>').join('')
 ;[...$('focus').children].forEach((b,i)=>b.onclick=()=>{selected=i-1;highlight();step()})
 $('headline').textContent=kind=='star'?(n==9?'One crossing for every pair':n%2?'The full crossing graph':'Two cliques, one closed walk'):kind=='tree'?'Transport a square through a fork':'Opposite windings on a circle'
 $('explain').textContent=kind=='star'?(n%2?(n==5?'The five-label case needs two extra calls. All 528 rooted ten-step Euler tours leave three labels displaced.':'Every unordered pair occurs once. The final placement is identity, yet every two-label input receives a negative sign.'):'The final crossing graph has two odd cliques. The extra calls connect the two parts without changing crossing parity. Each three-label input contains either one or three odd pairs.'):kind=='tree'?'The trajectory uses a shortest independent loop on the two-subset layer. An incident edge swaps its endpoint tokens, even on a miss. Only the odd pairs persist.':'The two marked labels 0 and 3 wind twice in opposite directions. Pair parity clears, but the winding sign survives on subsets containing exactly one of them.'
 rebuild();home()
}
function position(i,t){
 let [x,y]=P[H[Math.min(L,Math.floor(t))].indexOf(i)],a=t-Math.floor(t)
 if(!a)return V((t-L/2)*A,y,x)
 let [u,v]=P[H[Math.ceil(t)].indexOf(i)],d=Math.hypot(u-x,v-y),p=a*a*(3-2*a),b=d?16*a*a*(1-a)**2*(kind=='star'?5/28:.16)/d:0
 return V((t-L/2)*A,y+(v-y)*p+b*(u-x),x+(u-x)*p-b*(v-y))
}
function rebuild(){
 clear(rails);clear(floor)
 A=idx('axial')?16/28:5.7/L
 $('geometry').textContent=idx('axial')?'16 mm / call':'FITTED TIME AXIS'
 let r=kind=='star'&&idx('axial')?.48/28:Math.min(.023,3.1/L)
 raw=[]
 for(let i=0;i<n;i++){
  let cv=new T.Curve();cv.getPoint=u=>position(i,u*L);cv.getPointAt=cv.getPoint
  let geo=new T.TubeGeometry(cv,L*12,r,8,false)
  let m=new T.Mesh(geo,new T.MeshStandardMaterial({color:col(i),roughness:.38,metalness:.17}))
  m.name='Token '+i;rails.add(m)
  raw.push(seq(L*8+1).map(h=>position(i,h/8)))
 }
 const dx=L*A/2
 for(let i of [0,L]){
  const x=i?dx:-dx
  for(let [a,b] of E)wire(floor,[a,b].map(j=>V(x,P[j][1],P[j][0])),'#63849e',.45)
  for(let j=0;j<n;j++)sphere(floor,position(j,i),col(j),.045)
 }
 wire(floor,[V(-dx,-1.24,0),V(dx,-1.24,0)],light,.55)
 for(let t=0;t<=L;t+=Math.ceil(L/24))wire(floor,[V((t-L/2)*A,-1.24,0),V((t-L/2)*A,-1.18,0)],light,.65)
 highlight();step()
}
function highlight(){
 rails.children.forEach((o,i)=>{let m=o.material;m.transparent=selected>=0&&i!=selected;m.opacity=m.transparent?.09:1;m.depthWrite=!m.transparent;m.needsUpdate=true})
 ;[...$('focus').children].forEach((b,i)=>b.setAttribute('aria-pressed',selected==i-1))
}
function home(pos=[.47,.38,1]){
 camera.position.set(...pos).normalize().multiplyScalar(300);camera.zoom=1;camera.lookAt(0,0,0);control.update();resize()
}
function resize(){
 const w=box.clientWidth,h=box.clientHeight;if(!w||!h)return
 const ratio=w/h,d=idx('axial')&&Math.abs(camera.position.x)>299?1.4:Math.max(1.83,(L*A*.5+.75)/ratio)
 Object.assign(camera,{left:-d*ratio,right:d*ratio,top:d,bottom:-d});camera.updateProjectionMatrix()
 if(gl){gl.setPixelRatio(Math.min(2.4,devicePixelRatio));gl.setSize(w,h,false)}
 else{canvas.width=w*2;canvas.height=h*2;$('projection').textContent='SOFTWARE PROJECTION'}
 render()
}
function render(){
 if(gl){gl.render(scene,camera);return}
 let c=canvas.getContext('2d');camera.updateMatrixWorld();c.clearRect(0,0,canvas.width,canvas.height)
 function line(q,color,w){c.beginPath();for(let p of q){let a=p.clone().project(camera);c.lineTo((1+a.x)*canvas.width*.5,(1-a.y)*canvas.height*.5)}c.strokeStyle=color;c.lineWidth=w;c.stroke()}
 raw.forEach((q,i)=>line(q,selected<0||selected==i?col(i):'#43526a',4))
 if(L){let x=(N('frame')-L/2)*A;line([V(x,-1.2,0),V(x,1.2,0)],ice,3)}
}
control.addEventListener('change',render)
let svg
function begin(w,h,bg,title){svg='<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 '+w+' '+h+'" font-family="Liberation Sans,Arial,sans-serif" role="img" aria-label="'+title+'"><rect width="100%" height="100%" fill="'+bg+'"/>'}
function txt(x,y,t,c=ink,f=15,a='start',weight=400){svg+='<text x="'+x+'" y="'+y+'" text-anchor="'+a+'" fill="'+c+'" font-size="'+f+'" font-weight="'+weight+'">'+t+'</text>'}
function line(x,y,u,v,c,w=1,dash=''){svg+='<path d="M'+x+' '+y+'L'+u+' '+v+'" fill="none" stroke="'+c+'" stroke-width="'+w+'" stroke-dasharray="'+dash+'"/>'}
function dot(x,y,c,r){svg+='<circle cx="'+x+'" cy="'+y+'" r="'+r+'" fill="'+c+'"/>'}
function rect(x,y,w,h,c){svg+='<rect x="'+x+'" y="'+y+'" width="'+w+'" height="'+h+'" fill="'+c+'"/>'}
function done(id){$(id).innerHTML=svg+'</svg>'}
function step(){
 let t=N('frame'),x=(t-L/2)*A
 clear(layer);layer.position.x=0
 let ring=seq(81).map(i=>V(x,...xy(i,80,1.125)))
 wire(layer,ring,ice)
 for(let [a,b] of E)wire(layer,[a,b].map(j=>V(x,P[j][1],P[j][0])),light,.39)
 H[t].forEach((v,i)=>sphere(layer,position(v,t),col(v),v==selected?.115:.076))
 render()
 let B=seq(n).map(()=>seq(n).fill(0)),k=0,reps=0,u,v
 for(let l=0;l<t;l++){
  let [a,b]=E[W[l]];u=H[l][a];v=H[l][b];B[u][v]++;B[v][u]++
  k+=B[u][v]%2?1:-1;reps+=B[u][v]>1?1:0
 }
 let fixed=H[t].filter((a,i)=>a==i).length,mode=idx('view')
 $('steptext').textContent=t?'CALL '+t+'   /   '+u+' ↔ '+v:'READY'
 $('carry').textContent=t==L?'Closed · '+L+' calls':t?'Prefix '+t+' / '+L:'Start'
 $('clock').textContent=t+' / '+L
 $('stats').innerHTML=[['Calls completed',t],['Labels home',fixed+' / '+n],['Odd pairs',k],['Repeated crossings',reps]].map(([a,b])=>'<div><span>'+a+'</span><b>'+b+'</b></div>').join('')
 begin(392,380,'#0a1726','Crossing record')
 txt(196,24,['ORIGINAL LABELS   /   MOD 2','SLOTS   /   OCCUPANTS','PAIR MULTIPLICITY'][mode],ice,14,'middle',700)
 let Q=seq(n).map(i=>{let [a,b]=mode==1?P[i]:xy(i,n);return [196+a*151,203-b*151]})
 if(mode==2){
  let dx=306/n
  for(let i=0;i<n;i++){
   txt(44+(i+.5)*dx,47,i,light,12,'middle');txt(28,56+(i+.5)*dx,i,light,12,'middle')
   for(let j=0;j<n;j++){let a=B[i][j],x=44+j*dx,y=52+i*dx;rect(x,y,dx-1,dx-1,i==j?'#0a1726':a==0?'#1e3043':a%2?ice:gold);if(a)txt(x+dx/2,y+dx/2+4,a,ink,Math.min(dx*.7,15),'middle',700)}
  }
 }else{
  if(mode)for(let [i,j] of E)line(...Q[i],...Q[j],'#677d99',2)
  else for(let i=0;i<n;i++)for(let j=0;j<i;j++)if(B[i][j]%2){let hi=i==selected||j==selected;line(...Q[i],...Q[j],hi?gold:selected<0?'#549f9e':'#293e55',hi?3:n>15?1:1.55)}
  Q.forEach(([x,y],i)=>{let a=mode?H[t][i]:i;dot(x,y,col(a),n>17?12:15);txt(x,y+5,a,ink,n>17?12:15,'middle',700)})
 }
 done('cut')
 $('details').textContent=mode==1?'Node numbers follow the moving labels.':mode==2?'Teal counts are odd. Amber counts cancel.':'Edges show label pairs exchanged an odd number of times.'
 return [t,k,fixed]
}
const parity=x=>{let a=0;for(;x;x&=x-1)a^=1;return a}
const [G,r,word]=D.F.seven,Y=D.F.guards
function run(h,t){
 let x=0,b=0,hit=0
 for(let j=0;j<t;j++){let i=+word[j];hit=((h>>i)&1)^parity(G[i]&x);if(hit){b^=parity(x&G[i]&(-2<<i));x^=1<<i}}
 return [x,b,h^G.reduce((z,g,i)=>z^(parity(x&g)<<i),0),hit]
}
function fiber(){
 let j=N('panelindex'),panel=D.panels.panels[j];$('panelprice').textContent=(j+1)+' of 288   ·   '+D.panels.prices[j]+' setup calls from fresh starts'
 let t=N('depth'),a=+word[t-1],m=idx('track'),count=0,minus=0,trace=0
 $('len').textContent=t+' / 55'
 $('sequence').innerHTML='<strong>'+word.slice(0,t)+'</strong>'+word.slice(t)
 begin(1120,462,'white','Seven actors and their 63 live guards')
 txt(22,29,'COMPARISON GRAPH',teal,15,'start',700)
 txt(370,29,'63 STARTING GUARDS    /    CURRENT BITS AND SIGN',teal,15,'start',700)
 txt(1092,29,'CALL  '+t+'  /  55',ink,16,'end',700)
 line(22,45,1092,45,'#cad5da')
 const P=[[41,143],[152,143],[234,143],[152,78],[94,143],[297,95],[297,192]]
 G.forEach((g,i)=>G.forEach((_,j)=>{if(i<j&&(g>>j&1))line(...P[i],...P[j],a==i||a==j?wine:'#9eb0bc',3)}))
 P.forEach(([x,y],i)=>{dot(x,y,i==a?wine:ink,19);txt(x,y+6,i,'white',17,'middle',700)})
 txt(24,249,'Last actor',muted);txt(301,249,t?a:'—',wine,18,'end',700)
 const R=Y.map(h=>[h,...run(h,t)]).sort((a,b)=>a[0]-b[0])
 R.forEach(([h,x,b,y,hit],k)=>{
  const X=366+245*Math.floor(k/21),z=82+16.45*(k%21)
  let mark=panel.includes(h)
  if(!x)count++;minus+=b;if(mark)trace^=b
  if(k%21==0){txt(X,66,'h',muted,13);for(let i=0;i<7;i++)txt(X+52+i*17,66,i,muted,12,'middle');txt(X+189,66,'sign',muted,12,'middle')}
  if([mark,hit,!x][m])rect(X-10,z-10,4,12,'#e08630')
  txt(X+25,z,h,muted,12,'end')
  for(let i=0;i<7;i++)rect(X+46+i*17,z-10,13,12,y>>i&1?teal:'#e7eef0')
  txt(X+189,z+1,b?'−':'+',b?wine:muted,15,'middle',700)
 })
 ;[['Returned masks',count+' / 63'],['Negative parities',minus],['Panel XOR',trace]].forEach(([s,v],i)=>{line(23,264+43*i,302,264+43*i,'#cfdbdd');txt(24,293+43*i,s);txt(301,293+43*i,v,i==2?wine:teal,18,'end',700)})
 txt(24,427,'Amber marks the selected rows.',muted,14)
 done('fdisplay')
 $('summary').textContent=t==55?'Every live mask returns. '+R.filter(([h,x,b])=>b&&panel.includes(h)).length+' of the seven panel parities are negative. Their XOR is one.':'At this prefix '+count+' of 63 starting masks have returned. The seven selected starting guards use the same call order.'
 return [count,minus,trace]
}
function law(){
 let mode=idx('chart'),max=mode==1?8:N('limit')
 $('limit').disabled=mode==1
 const f=n=>mode==2?4*n*(n-3)+(n-3)*(n-4)*(n-1):mode==1?55:n*(n-1)/2
 let start=mode==0?5:4,top=f(max),X=n=>86+(n-start)*622/(max-start),Y=y=>362-266*y/top
 begin(1110,432,'white','Exact costs by family')
 txt(20,31,['Shortest uniform word','Universal maximum · last relation','Minimum total calls for one basis'][mode],ink,22,'start',700)
 txt(1086,31,'CALLS',teal,15,'end',700)
 for(let j=0;j<=4;j++){let x=Math.round(top*j/4);line(85,Y(x),710,Y(x),'#d3dddf');txt(76,Y(x)+5,x,muted,14,'end')}
 let lines=mode==1?[[wine,'All graphs',n=>({4:12,6:28,8:55})[n]],[teal,'Trees',n=>4*n-4],[blue,'Odd cycles',n=>4*n-8]]:
 mode==2?[[wine,'Broom',f],[teal,'Star',n=>4*n*(n-3)]]:
 [[teal,'N ≡ 1  (mod 4)',n=>n%4==1?D.stars[n].length:0],[wine,'N ≡ 2  (mod 4)',n=>n%4==2?D.stars[n].length:0]]
 for(let j=0;j<lines.length;j++){
  let [c,label,fn]=lines[j],last
  for(let n=start;n<=max;n++){
   if(mode==1&&n%2)continue;let a=fn(n);if(!a)continue
   let p=[X(n),Y(a)]
   if(last)line(...last,...p,c,2.1)
   dot(...p,c,mode==1?6:max<40?4:2.4)
   if(mode==1&&!(n==4&&j==1))txt(p[0]+(j==0?6:9),p[1]+(j==0?-17:j==1?-6:15),a,c,15,j==0?'middle':'start',700)
   last=p
  }
  line(775,120+j*39,805,120+j*39,c,3)
  txt(823,125+j*39,label,c,18,'start',700)
 }
 let ticks=mode==1?[4,6,8]:[...new Set(seq(7).map(i=>Math.round(start+i*(max-start)/6)))]
 for(let i of ticks)txt(X(i),387,i,muted,14,'middle')
 txt(399,417,mode==1?'Ambient binary dimension d':'Vertices N',ink,15,'middle')
 ;[['Only admissible sizes shown.','Odd sizes use layer two.','Even sizes use layer three.'],['Exact through d = 8.','Lines connect integer cases.','No extrapolation.'],['Fixed layer p = 2.','Only branching trees.','Fresh start per word.']][mode].forEach((s,j)=>txt(775,274+25*j,s,muted,16))
 done('ldisplay')
 $('ltext').textContent=['The complete crossing graph and the two-clique graph have different leading costs. The five-label exception and the bridge penalties are included.','The 55-call example lives in dimension eight with seven independent actors. A tree in the same ambient dimension needs at most 28 calls for its last basis direction.','The star is quadratic in vertex count. A broom can require cubic total length to buy the same number of independent signs.'][mode]
}
function slide(t,angle){
 const a=N('frame')
 if(angle!==undefined){camera.position.set(.58*Math.cos(angle),.35+.16*Math.sin(2*angle),1).normalize().multiplyScalar(300);camera.lookAt(0,0,0)}
 layer.position.x=(t-a)*A
 H[a].forEach((v,i)=>{
  let m=layer.children[E.length+1+i]
  m.position.copy(position(v,t));m.position.x-=layer.position.x
  m.scale.setScalar(t>a&&E[W[a]]?.includes(i)?1.32:1)
 })
 render()
}
function stop(){if(playing)step();playing=false;$('play').textContent='Play'}
function tick(dt){
 if(!playing)return
 if(dt-time>=1000/+$('speed').value){$('frame').value=N('frame')+1;step();time=dt;if(N('frame')==L)stop()}
 if(playing){slide(N('frame')+Math.max(0,Math.min(.999,(dt-time)*+$('speed').value/1000)));requestAnimationFrame(tick)}
}
$('play').onclick=()=>{if(playing)return stop();if(N('frame')==L){$('frame').value=0;step()}playing=true;$('play').textContent='Pause';time=performance.now();requestAnimationFrame(tick)}
$('which').onchange=()=>{stop();data()}
$('member').onchange=()=>{stop();data(false)}
$('view').onchange=step;$('frame').oninput=()=>{stop();step()}
$('axial').onchange=()=>{rebuild();home()}
$('prev').onclick=()=>{stop();$('frame').value=N('frame')-1;step()}
$('next').onclick=()=>{stop();$('frame').value=N('frame')+1;step()}
$('home').onclick=()=>home();$('end').onclick=()=>home([1,0,0]);$('side').onclick=()=>home([0,0,1])
$('png').onclick=()=>{render();canvas.toBlob(b=>save(b,'rails.png','image/png'))}
$('glb').onclick=async()=>{
 let model=rails.clone()
 model.children.forEach((a,i)=>{a.material=new T.MeshStandardMaterial({color:col(i),roughness:.5});a.name='Label '+i})
 model.scale.set(.028,.028,.028)
 const b=await new GLTFExporter().parseAsync(model,{binary:true});save(b,'labels.glb','model/gltf-binary')
}
$('csv').onclick=()=>save(['call,slotA,slotB,labelA,labelB',...W.map((i,t)=>[t+1,...E[i],...E[i].map(j=>H[t][j])].join(','))].join('\n'),'crossings.csv','text/csv')
for(let [b,id] of [['sv','cut'],['fsave','fdisplay'],['lsave','ldisplay'],['rsave','rdisplay']])$(b).onclick=()=>save($(id).innerHTML,id+'.svg','image/svg+xml')
$('back').onclick=()=>{$('depth').value=N('depth')-1;fiber()};$('advance').onclick=()=>{$('depth').value=N('depth')+1;fiber()};$('complete').onclick=()=>{$('depth').value=55;fiber()}
$('track').onchange=$('depth').oninput=fiber
$('chart').onchange=$('limit').oninput=law
$('toggle').onclick=()=>{if($('prior').children.length){$('prior').innerHTML='';$('toggle').textContent='Open embedded atlas';return}
 let frame=document.createElement('iframe');frame.title='Checkpoint 15';frame.srcdoc=D.prior;$('prior').append(frame);$('toggle').textContent='Close earlier atlas'}
data();fiber();law();new ResizeObserver(resize).observe(box)
window.inspect16={slide,step,law,fiber,data,home,render,gl:!!gl,names}

const families=[['Star · 5 vertices',D.tree['Star 5'].rows.map(a=>a[0]),teal],['Broom · 8 vertices',D.tree['Broom 8'].rows.map(a=>a[0]),blue],['Cycle with leaf · 6 actors',D.F.six[1].map(a=>a[0]),teal],['Trace · 7 actors',D.lengths,wine]]
function ranks(){
 begin(1110,410,'white','Exact dimensions by length threshold')
 const t=N('cutoff'),X=n=>263+n*13.2
 $('budget').textContent=t+' calls'
 txt(18,29,'KERNEL RANK',muted,15,'start',700)
 for(let i of [0,8,12,16,20,24,28,32,36,40,44,48,52,55]){txt(X(i),29,i,muted,14,'middle');line(X(i),39,X(i),380,'#e6edf0')}
 line(X(t),37,X(t),380,'#cf7434',1.8,'4 4')
 families.forEach(([label,L,c],j)=>{
  let y=108+j*88,dy=2.87
  txt(18,y-32,label,ink,18,'start',700)
  txt(18,y-10,'Last gain at '+L.at(-1)+' calls',muted,15)
  let v=0;for(let i=0;i<=55;i++){
   if(i<55)line(X(i),y,X(i+1),y,'#bbcbd4')
   let b=L.filter(l=>l<=i).length
   if(b!==v){line(X(i),y-v*dy,X(i),y-b*dy,c,2.6);dot(X(i),y-b*dy,c,3)}
   if(i<55){line(X(i),y-b*dy,X(i+1),y-b*dy,c,2.6);if(i<t&&b)rect(X(i),y-b*dy,13.25,b*dy,['#daeeec','#dde6f5','#daeeec','#f4e0dc'][j])}
   v=b
  }
  let b=L.filter(l=>l<=t).length
  dot(X(t),y-b*dy,'#e08137',5);txt(1085,y-22,b+' / '+L.length,c,18,'end',700)
 })
 done('rdisplay')
}
$('cutoff').oninput=ranks;$('jump').onclick=()=>{let gains=families.flatMap(q=>q[1]).filter(a=>a>N('cutoff'));$('cutoff').value=gains.length?Math.min(...gains):0;ranks()}
ranks()
$('panelindex').oninput=fiber
$('best').onclick=()=>{$('panelindex').value=D.panels.prices.indexOf(D.panels.price);$('track').selectedIndex=0;fiber()}
$('native').onclick=()=>{$('panelindex').value=0;$('track').selectedIndex=0;fiber()}
