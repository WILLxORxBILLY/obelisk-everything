import * as T from 'three'
import {OrbitControls} from 'three/addons/controls/OrbitControls.js'
const $=x=>document.getElementById(x),v=x=>+$(x).value,html=(x,t)=>$(x).innerHTML=t,
num=(x,i=2)=>String(x).padStart(i,'0'),on=(x,f)=>$(x).onclick=f
let chart=()=>DATA.chart[$('chart').selectedIndex],mode=()=>$('mode').selectedIndex
let id=12,k=0,flips=new Set,isolated=false,base=false,aut=false
let wrap=$('space'),canvas=document.createElement('canvas');wrap.prepend(canvas)
let gl=canvas.getContext('webgl2',{antialias:true,alpha:true,preserveDrawingBuffer:true})
let renderer=gl?new T.WebGLRenderer({canvas,context:gl,alpha:true,antialias:true,preserveDrawingBuffer:true}):null
let ctx=gl?null:canvas.getContext('2d')
const vec=p=>new T.Vector3(...p),pts=DATA.model.pts.map(vec)
const cam=new T.OrthographicCamera(-1,1,1,-1,1,2000),scene=new T.Scene()
const group=new T.Group;scene.add(group)
cam.position.set(540,132,211)
const orbit=new OrbitControls(cam,canvas);orbit.enablePan=false;orbit.minZoom=.48;orbit.maxZoom=3.6;orbit.autoRotateSpeed=.8
scene.add(new T.HemisphereLight(0xe6faff,0x36556b,1.66))
for(let [p,c,i] of [[[3,6,4],0xfff5db,3],[[1,-4,-2],0x80cafd,1.7],[[-4,1,3],0xffffff,3]]){
 let l=new T.DirectionalLight(c,i);l.position.copy(vec(p));scene.add(l)
}
const sphere=new T.SphereGeometry(1,40,28),cyl=new T.CylinderGeometry(1,1,1,24)
let W,H,labels=[],draw=[],paused=false
function resize(){
 W=wrap.clientWidth;H=wrap.clientHeight
 const b=171*Math.max(1,W/H),r=Math.min(devicePixelRatio,2)
 Object.assign(cam,{left:-b,right:b,top:b*H/W,bottom:-b*H/W});cam.updateProjectionMatrix()
 if(gl){renderer.setPixelRatio(r);renderer.setSize(W,H)}
 else{canvas.width=W*r;canvas.height=H*r;canvas.style.width=W+'px';canvas.style.height=H+'px';ctx.setTransform(r,0,0,r,0,0)}
 paint()
}
const proj=x=>{let p=x.clone().project(cam);return [(p.x+1)*W/2,(1-p.y)*H/2,p.z]}
function paint(){
 if(!W)return
 cam.updateMatrixWorld()
 if(gl)renderer.render(scene,cam)
 else{
   ctx.clearRect(0,0,W,H);let a=cam.zoom*W/(cam.right-cam.left)
   for(let [x,y,r,c,o]of draw.sort((u,v)=>proj(v[0])[2]-proj(u[0])[2])){
    let [i,j]=proj(x);ctx.globalAlpha=o
    if(y){ctx.strokeStyle=c;ctx.lineWidth=2*r*a;ctx.beginPath();ctx.moveTo(i,j);ctx.lineTo(...proj(y).slice(0,2));ctx.stroke()}
    else{let g=ctx.createRadialGradient(i-r*a*.4,j-r*a*.45,0,i,j,r*a);g.addColorStop(0,'white');g.addColorStop(.5,c);g.addColorStop(1,'#284052');ctx.fillStyle=g;ctx.beginPath();ctx.arc(i,j,r*a,0,Math.PI*2);ctx.fill()}
   }
 }
 let used=[]
 for(let [p,e]of labels){
   let [x,y]=proj(p);let ok=x>15&&x<W-15&&y>49&&y<H-46
   if(used.some(([a,b])=>Math.abs(x-a)<41&&Math.abs(y-b)<21))ok=false
   if(ok)used.push([x,y])
   e.style.display=ok?'block':'none';e.style.left=x+'px';e.style.top=y+'px'
 }
}
function part(p,q,r,color,opacity=1){
 draw.push([p,q,r,color,opacity])
 if(!gl)return
 const m=new T.Mesh(q?cyl:sphere,new T.MeshStandardMaterial({color,roughness:.29,metalness:.38,opacity,transparent:opacity<1,depthWrite:opacity>=1}))
 m.position.copy(p);m.scale.setScalar(r)
 if(q){let d=q.clone().sub(p);m.position.lerp(q,.5);m.scale.y=d.length();m.quaternion.setFromUnitVectors(vec([0,1,0]),d.normalize())}
 group.add(m)
}
function strut(x,y,c,r,o){
 let p=x.clone().lerp(y,.5),u=y.clone().sub(x).normalize()
 part(x,y,r,c,o);part(p.clone().addScaledVector(u,-3.5),p.clone().addScaledVector(u,3.5),1.83*r,c,o)
}
function label(x,t,col){let e=document.createElement('span');e.textContent=t;e.style.color=col;$('labels').append(e);labels.push([x,e])}
function model(){
 let C=chart(),f=C.F[id]
 for(let m of group.children)m.material.dispose()
 group.clear();draw=[];labels=[];html('labels','')
 let hot=f.ring[k%4]
 const gold='#ffbc47',ice='#4ddfc6',rust='#ff755b',steel='#82abc5'
 if(base){
  let h=[vec([0,0,0]),...pts.slice(0,4)]
  h.forEach((p,i)=>{part(p,null,12,i===f.center?ice:steel);label(p,'H '+C.H[i],'#fff')})
  C.V.forEach(([a,b],i)=>{let active=f.ring.includes(i),act=f.actors.includes(i)
    strut(h[a],h[b],act?ice:active?gold:steel,active||act?2.8:1.4,1)
    label(h[a].clone().lerp(h[b],.5),C.G[i],act?ice:active?gold:'#d1e7f4')
  })
 }else{
  let order=[...f.ring,...f.actors,...C.G.map((_,i)=>i).filter(i=>!f.ring.includes(i)&&!f.actors.includes(i))]
  for(let i of order){
    let active=f.ring.includes(i),act=f.actors.includes(i),c=i===hot?'#fff5bb':active?gold:act?ice:steel
    part(pts[i],null,i===hot?13:11,c,active?1:isolated?.065:act?.96:.68)
    if(!isolated||active)label(pts[i],C.G[i],active?'#ffe3a2':act?'#88ffdf':'#c4dfef')
  }
  C.E.forEach(([a,b],i)=>{
    let j=f.sides.indexOf(i),active=j>=0,quarter=mode()===3&&C.phase[i]%2
    strut(pts[a],pts[b],quarter?'#ff79ce':active?(j===k%4?ice:gold):flips.has(i)?rust:steel,active?2.9:quarter?2.3:1.45,active||quarter?1:isolated?.035:.48)
  })
 }
 html('viewname',base?'Five axes · grades on edges':'Ten grades · 30 transitions')
 html('base',base?'Order complex':'K₅ axes');html('isolate',isolated?'Show all':'Isolate')
 paint()
}
function advance(){
 if(aut){orbit.update();requestAnimationFrame(advance)}
}
function stop(){aut=false;orbit.autoRotate=false;html('orbit','Orbit')}
orbit.addEventListener('change',paint);orbit.addEventListener('start',stop)
on('orbit',()=>{if(aut)return stop();aut=true;orbit.autoRotate=true;html('orbit','Pause');advance()})
on('front',()=>{
 stop();base=false;isolated=true
 let p=chart().F[id].ring.map(i=>pts[i]),u=p[1].clone().sub(p[0]),w=p[3].clone().sub(p[0])
 let t=p.reduce((a,b)=>a.add(b),vec([0,0,0])).multiplyScalar(.25)
 orbit.target.copy(t);cam.position.copy(t).addScaledVector(u.cross(w).normalize(),550)
 cam.zoom=Math.min(2.3,125/Math.max(...p.map(q=>q.distanceTo(t))));cam.updateProjectionMatrix();orbit.update();model()
})
function resetCam(){stop();cam.position.set(540,132,211);cam.zoom=1;orbit.target.set(0,0,0);cam.updateProjectionMatrix();orbit.update()}
on('base',()=>{base=!base;isolated=false;resetCam();model()})
on('isolate',()=>{base=false;isolated=!isolated;resetCam();model()})
on('save',()=>{
 paint();let t=document.createElement('canvas');t.width=canvas.width;t.height=canvas.height
 let c=t.getContext('2d');c.fillStyle='#102939';c.fillRect(0,0,t.width,t.height);c.drawImage(canvas,0,0);c.scale(t.width/W,t.height/H);c.textAlign='center';c.font='bold 15px monospace'
 for(let [p,e]of labels)if(e.style.display!='none'){
 let [x,y]=proj(p);c.strokeStyle='#142737';c.lineWidth=4;c.strokeText(e.textContent,x,y+5);c.fillStyle=e.style.color;c.fillText(e.textContent,x,y+5)}
 c.fillStyle='white';c.fillText('PAIRFOLD / '+$('chart').value+' / '+$('pair').textContent,W/2,28)
 let a=document.createElement('a');a.href=t.toDataURL();a.download='order-'+id+'.png';a.click()
})
function trace(j){
 let C=chart(),r=0,s=0,y=0,out=[[0,0]]
 if(mode()===3){
   let f=C.F[j]
   f.sides.forEach((e,i)=>{s=(s+C.phase[e]*(f.ring[i]<f.ring[(i+1)%4]?1:-1)+2*flips.has(e)+4)%4;out.push([0,[0,2,1,3][s]])})
   return out
 }
 for(let e of C.F[j].sides){
    let a=C.actor[e],t=C.colors[a]
    if(mode()===2){s^=[0,r,r^y][t];r^=+(t===0);y^=+(t===1)}
    else {s^=C.sign[e];if(mode()){if(a===C.F[0].actors[1])s^=r;r^=+(a===C.F[0].actors[0])}}
    s^=+flips.has(e)
    out.push([r+y*2,s])
 }
 return out
}
function tbl(H,R){return '<table><thead><tr>'+H.map(t=>'<th>'+t+'</th>').join('')+'</tr></thead><tbody>'+R.map(r=>'<tr>'+r.map(t=>'<td>'+t+'</td>').join('')+'</tr>').join('')+'</tbody></table>'}
function svg(h,s){return '<svg viewBox="0 0 510 '+h+'" role="img" xmlns="http://www.w3.org/2000/svg" font-family="system-ui">'+s+'</svg>'}
function text(x,y,t,c='#163648',a=16){return '<text x="'+x+'" y="'+y+'" font-size="'+a+'" fill="'+c+'" font-weight="600" text-anchor="middle">'+t+'</text>'}
const box=(x,y,w,h,c)=>'<rect x="'+x+'" y="'+y+'" width="'+w+'" height="'+h+'" fill="'+c+'" rx="5"/>'
function dual(){
 let C=chart(),outer=[2,6,7,3,4],inner=[8,1,0,5,9],xy=[],a='',b=''
 for(let i=0;i<5;i++){
  let t=i*2*Math.PI/5-Math.PI/2
  for(let [j,z]of [[outer[i],191],[inner[i],91]])xy[j]=[250+z*Math.cos(t),240+z*Math.sin(t)]
 }
 C.F.forEach((f,j)=>{
  let [u,v]=f.actors,[x,y]=xy[u],[X,Y]=xy[v],g=outer.includes(u)&&outer.includes(v)
  let color=j===id?'#da850f':g?'#983267':'#397179'
  a+='<g style="cursor:pointer" data-pair="'+j+'"><title>Face '+j+' · actors '+C.G[u]+' and '+C.G[v]+'</title><line x1="'+x+'" y1="'+y+'" x2="'+X+'" y2="'+Y+'" stroke="'+color+'" stroke-width="'+(j===id?9:g?5:3)+'"/><line x1="'+x+'" y1="'+y+'" x2="'+X+'" y2="'+Y+'" stroke="transparent" stroke-width="17"/></g>'
 })
 xy.forEach(([x,y],i)=>{b+='<circle cx="'+x+'" cy="'+y+'" r="20" fill="'+(C.F[id].actors.includes(i)?'#ac5a06':'#163648')+'"/>'+text(x,y+5,C.G[i],'white',14)})
 html('petersen',svg(428,a+b))
 html('cycle','Outer actors    '+[...outer,outer[0]].map(i=>C.G[i]).join(' → '))
 let D=C.F[id].sides.map(e=>{
  let face=C.dual[e].find(i=>i!==id)
  return [C.E[e].map(i=>C.G[i]).join(' ↔ '),C.F[face].actors.map(i=>C.G[i]).join(' · '),['+1','i','−1','−i'][C.phase[e]]]
 })
 html('twins',tbl(['Shared side','Other pair','Root'],D))
 html('edge','Selected pair   '+C.F[id].actors.map(i=>C.G[i]).join(' · '))
}
$('petersen').onclick=e=>{let g=e.target.closest('[data-pair]');if(g)choose(+g.dataset.pair)}

function update(){
 dual()
 let C=chart(),f=C.F[id],q=f.actors.map(a=>C.G[a]),r=f.ring.map(a=>C.G[a]),sol=C.F.map((_,j)=>trace(j)[4][1])
 html('total',sol.reduce((a,b)=>a+b,0)+' of 15 negative')
 html('matrix',C.F.map((f,i)=>'<button data-j="'+i+'" class="'+(sol[i]?'yes':'no')+(i===id?' sel':'')+'">'+f.actors.map(t=>C.G[t]).join(' · ')+'<b>'+(sol[i]?'−':'+')+'</b></button>').join(''))
 html('pair','Actors '+q.join(' and '));html('ring',r.concat(r[0]).join(' → '))
 html('position','Turn '+k+' / 4')
 html('sides',f.sides.map((e,i)=>'<button data-e="'+e+'" class="'+(flips.has(e)?'neg':'')+'">'+r[i]+'↔'+r[(i+1)%4]+'<br>'+(flips.has(e)?'undo':'flip')+'</button>').join(''))
 html('explain',['A scalar flip changes exactly two faces. The count must stay even.','One extra two-valued index lets two transitions anticommute. All 15 signs now fit when no edges are flipped.','Two extra bits let each actor use one fixed signed permutation, independent of target.','Five magenta transitions carry ±i. The remaining 25 use signs. No four exceptions suffice.'][mode()])
 html('extra','Gold marks the selected circuit. Mint highlights the next transition and its actor pair. A flip changes the scalar on both traversals.')
 if(mode()===3)html('extra','Traversal in reverse takes the inverse. The fourth-root rule is a formal extension of the native alphabet.')
 let t=trace(id)
 html('tracker',tbl(['Turn','Grade','Actor','Index','Sign'],t.map(([u,s],i)=>[i===k?'▶ '+i:i,r[i%4],i?q[(i-1)%2]:'—',u,['+','−','i','−i'][s]])))
 const choice=$('support').selectedIndex,p=f.actors.flatMap(a=>C.V[a].map(t=>choice===2?C.H[t]:C.H[t]^C.H[f.center]))
 if(choice===1){p[0]^=q[1];p[1]^=q[1]}
 let body=''
 for(let i=0;i<2;i++)for(let j=0;j<2;j++)body+='<line x1="104" y1="'+(42+75*i)+'" x2="380" y2="'+(42+75*j)+'" stroke="'+(choice===1?'#dfe8eb':'#c34a2c')+'" stroke-width="3" '+(choice===1?'stroke-dasharray="5 6"':'')+'/>'
 p.forEach((a,i)=>{let x=i<2?104:380,y=42+75*(i%2);body+=box(x-40,y-20,80,40,'#153648')+text(x,y+6,a,'white',19)})
 html('parents',svg(165,body+text(242,82,choice===1?'silent':'', '#75543f')))
 html('context',['Common centre '+C.H[f.center]+'. All four cross comparisons hit. Each actor needs three different such pairs across its three partners.','Shift the first pair by '+q[1]+'. Every cross comparison vanishes. This step needs general XOR.','One fixed pair of complementary axes per actor. These five axes lie outside the positive closure.'][choice])
 let minus=+(choice!==1)^+$('arm').checked
 html('fork',svg(215,[['Grade',r[2],r[2]],['Signed action','Ad(D)','Ad(D)'],['Relative word','D',minus?'−D':'D'],['Added read','sum '+(minus?'0':'2D'),'diff '+(minus?'2D':'0')]].map(([t,x,y],i)=>box(0,4+i*53,508,47,i===3?'#f9e6c2':'#edf4f5')+text(94,34+i*53,t)+text(265,34+i*53,x)+text(420,34+i*53,y)).join('')))
 html('verdict',($('shadow').checked?'Replacement':'Original')+' · identical ordinary records · '+(minus?'difference':'sum')+' survives')
 model()
}
function choose(i){id=(i+15)%15;k=0;resetCam();update()}
$('matrix').onclick=e=>{let b=e.target.closest('button');if(b)choose(+b.dataset.j)}
$('sides').onclick=e=>{let j=e.target.closest('button');if(j){let i=+j.dataset.e;if(flips.has(i))flips.delete(i);else flips.add(i);update()}}
on('prev',()=>choose(id-1));on('next',()=>choose(id+1))
on('walk',()=>{k=(k+1)%5;update()});on('rewind',()=>{k=0;update()})
on('reset',()=>{flips.clear();update()})
on('fail',()=>{let i=chart().F.findIndex((_,i)=>!trace(i)[4][1]);if(i>=0)choose(i);else html('extra','All fifteen checks agree with the requested minus.')})
for(let t of ['arm','support','shadow','chart','mode'])$(t).onchange=()=>{if(t==='chart'||t==='mode'){flips.clear();k=0}update()}
function bank(){
 const j=$('bank').selectedIndex,ex=$('seed').checked&&j>1
 $('seed').disabled=j<2
 let a=DATA.paths[[0,1,ex?3:2,ex?5:4][j]]
 html('passes',tbl(['Pass','Held','L','K','Rank'],a.passes.map(([x,y,t,z],i)=>[i+1,x+' · '+y,t,z,a.dims[i]])))
 html('status','Inputs '+a.seed.join('  ')+'   /   '+a.passes.length*a.n+' resident visits')
 html('desc',a.perp.length?'Rank seven is final here. Grade 142 exchanges 14 and 128 while fixing every available grade. Enable secondary 3 to break this symmetry.':'Every coordinate is expressible under the promised frame. Producing a matching profile cannot certify the identity of its physical source.')
 let h=''
 a.dims.forEach((d,i)=>{h+=text(39,54+i*58,'P'+(i+1))
  for(let r=0;r<a.n;r++)h+=box(80+r*51,27+i*58,44,39,r<d?'#11867b':'#d6dfe0')+text(102+r*51,54+i*58,r<d?'1':'·',r<d?'white':'#32596c')})
 html('blocks',svg(220,h+text(253,212,'Independent directions after each pass')))
}
$('bank').onchange=$('seed').onchange=bank
const D=DATA.tap,colors=['#dae8e9','#aacdcd','#75aeaf','#448690','#285064','#142d49','#b56531','#9b3626','#661329']
html('heat',D.age.map((a,i)=>'<button style="background:'+colors[a]+'" title="Start '+i+' · lag '+a+'" aria-label="Start '+i+' lag '+a+'" data-i="'+i+'"></button>').join(''))
function timeline(){
 let i=v('start'),d=v('deadline')
 for(let b of $('heat').children){b.classList.toggle('current',+b.dataset.i===i);b.style.opacity=D.age[b.dataset.i]>d?.5:1}
 html('key',D.hist.map(([a,n])=>'<b style="background:'+colors[a]+';color:'+(a<3?'#163442':'white')+'">lag '+a+' × '+n+'</b>').join(''))
 html('hist','Through lag '+d+'  ·  '+D.age.filter(a=>a<=d).length+' / 512 starts covered.   Start '+i+' first hits at +'+D.age[i]+'.')
 let plan=$('plan').selectedIndex,slots=plan?DATA.audit.schedules[plan-1].path:Array.from({length:9},(_,j)=>j)
 $('deadline').disabled=!!plan
 let L=slots.map(j=>D.profiles[(i+j)%512])
 if(plan){
  for(let b of $('heat').children)b.style.opacity=1
  html('hist','512 / 512 covered · start '+i+' first scheduled hit at +'+slots[L.findIndex(x=>(x&142).toString(2).split('1').length%2===0)]+'.')
 }
 html('planinfo',plan?'This fixed schedule minimizes the last lag for its call budget. Computing just the mask from shared raw taps uses '+DATA.audit.schedules[plan-1].raw+' distinct historical bits. The successful profile itself must also be available.':'The full prefix reaches all 512 starts at lag 8. Seven well-chosen calls attain this deadline. Switch schedules to see the exact tradeoff.')
 html('row',tbl(['Offset',...slots],[['Grade',...L],['B(142, X)',...L.map(x=>(x&142).toString(2).split('1').length%2?0:1)]]))
}
$('heat').onclick=e=>{if(e.target.dataset.i){$('start').value=e.target.dataset.i;timeline()}}
$('plan').onchange=$('deadline').oninput=$('start').oninput=timeline;on('worst',()=>{$('start').value=221;timeline()})
$('old').ontoggle=()=>{if($('old').open&&!$('embed').children.length){let f=document.createElement('iframe');f.title='Checkpoint 13';f.srcdoc=decodeURIComponent(escape(atob(DATA.old)));$('embed').append(f)}}
new ResizeObserver(resize).observe(wrap);update();resize();bank();timeline()
document.body.dataset.ready=gl?'webgl':'canvas'
