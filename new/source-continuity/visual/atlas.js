import * as T from 'three'
import {OrbitControls} from 'three/examples/jsm/controls/OrbitControls.js'
import {RoundedBoxGeometry} from 'three/examples/jsm/geometries/RoundedBoxGeometry.js'
import {RoomEnvironment} from 'three/examples/jsm/environments/RoomEnvironment.js'
import D from './payload.json'
const $=s=>document.getElementById(s),html=(i,h)=>$(i).innerHTML=h,txt=(i,t)=>$(i).textContent=t,v=(...a)=>new T.Vector3(...a),line=(...a)=>a.map(p=>v(...p))
const pal=['#48dfe7','#ff8650','#a598ff','#9edb63','#fdd379','#ef8ec4','#6cafff','#e6d7c1'],white='#d9ebf7',gold='#deb573',muted='#65859c',dark='#263e51',steel='#c3d1d8'
let tab=0,clock=3,showNames=true,frame=0,playing=false,limit=3,cut=false,focus=0,roster='E8',edge=3,shift=0,switching=1,pattern=15,baseW=120,baseH=185
const stage=$('stage'),scene=new T.Scene(),cam=new T.OrthographicCamera(-1,1,1,-1,.1,3000),webgl=!location.hash.includes('flat')&&stage.getContext('webgl2',{antialias:true,alpha:true,preserveDrawingBuffer:true})
let renderer,flat
if(webgl){
 renderer=new T.WebGLRenderer({canvas:stage,antialias:true,preserveDrawingBuffer:true,alpha:true,context:webgl})
 renderer.setPixelRatio(Math.min(devicePixelRatio,2))
 renderer.toneMapping=T.ACESFilmicToneMapping;renderer.toneMappingExposure=1.15
 let pm=new T.PMREMGenerator(renderer),env=new RoomEnvironment()
 scene.environment=pm.fromScene(env,.04).texture;scene.environmentIntensity=.65;env.dispose();pm.dispose()
 scene.add(new T.HemisphereLight(0xc5edff,0x645e51,1))
 for(const [pos,c,m] of [[[90,160,130],0xffffff,2.1],[[-110,50,-90],0x8ce7ff,3.1],[[100,-50,-70],0xffb788,2]]){
   let l=new T.DirectionalLight(c,m);l.position.set(...pos);scene.add(l)
 }
}else flat=stage.getContext('2d')
const ctrl=new OrbitControls(cam,stage)
ctrl.enablePan=false;ctrl.minZoom=.55;ctrl.maxZoom=4;ctrl.zoomSpeed=.7;ctrl.rotateSpeed=.7
const board=new T.Group();scene.add(board)
let tags=[],motors=[],strokes=[],W=1,H=1,proj=p=>{let q=p.clone().project(cam);return [(1+q.x)*W/2,(1-q.y)*H/2,-q.z]}
const mats=new Map()
function surface(col,metal=.36,op=1){
 let id=col+' '+metal+' '+op
 if(!mats.has(id))mats.set(id,new T.MeshStandardMaterial({color:col,metalness:metal,roughness:metal>.5?.26:.33,emissive:col,emissiveIntensity:metal<.5?.115:.025,transparent:op<1,opacity:op,depthWrite:op===1,side:op<1?T.DoubleSide:T.FrontSide}))
 return mats.get(id)
}
function mesh(geo,col,pos,metal,op){
 let o=new T.Mesh(geo,surface(col,metal,op));o.position.copy(pos);board.add(o);return o
}
function tag(p,text,c=white,style=''){
 let el=document.createElement('div');el.className='tag '+style;el.textContent=text;el.style.setProperty('--tag',c);$('overlay').append(el);tags.push({el,p,text,c})
}
function ball(p,r,c,metal=.27){
 let b=mesh(new T.SphereGeometry(r,24,16),c,p,metal);strokes.push({get:()=>[b.position],c,r});return b
}
function disc(p,r,h,c,op=1){
 let o=mesh(new T.CylinderGeometry(r,r,h,40),c,p,.65,op)
 strokes.push({get:()=>[p],r,c,op});return o
}
function box(p,x,y,z,c,rad=0,op=1){
 let o=mesh(rad?new RoundedBoxGeometry(x,y,z,2,rad):new T.BoxGeometry(x,y,z),c,p,.53,op)
 strokes.push({get:()=>{let a=o.position;return y>x?[v(a.x,a.y-y/2,a.z),v(a.x,a.y+y/2,a.z)]:[v(a.x-x/2,a.y,a.z),v(a.x+x/2,a.y,a.z)]},c,r:Math.min(x,y)/2,op});return o
}
function link(path,r,c,opacity=1,metal=.22){
 let shape=path.length>2?new T.CatmullRomCurve3(path):new T.LineCurve3(...path)
 let o=mesh(new T.TubeGeometry(shape,Math.max(1,path.length*1.4|0),r,14,false),c,v(),metal,opacity)
 strokes.push({get:()=>path,c,r,op:opacity});return o
}
function clear(){
 for(let o of board.children)o.geometry.dispose()
 board.clear();motors=[];tags=[];strokes=[];html('overlay','')
}
function draw(){
 if(tab===7)return
 cam.updateMatrixWorld()
 if(renderer)renderer.render(scene,cam)
 else{
  flat.clearRect(0,0,W,H);let list=[],unit=H/(cam.top-cam.bottom)*cam.zoom
  for(let z of strokes){
    const ps=z.get().map(proj);if(ps.length===1)ps.push(ps[0])
    for(let j=1;j<ps.length;j++)list.push([ps[j-1],ps[j],z])
  }
  list.sort(([a],[b])=>a[2]-b[2])
  for(let [a,b,s] of list){
    flat.lineCap='round';flat.globalAlpha=s.op||1
    flat.beginPath();flat.moveTo(a[0],a[1]);flat.lineTo(b[0]+.001,b[1])
    flat.lineWidth=Math.max(1,2*s.r*unit);flat.strokeStyle=s.c;flat.stroke()
  }
  flat.globalAlpha=1
 }
 let used=[]
 for(let {el,p,text} of tags){
  let [x,y]=proj(p),w=11+text.length*7
  let ok=showNames&&x>w/2&&x<W-w/2&&y>8&&y<H-8&&!used.some(([X,Y,b])=>Math.abs(x-X)<(w+b)*.5&&Math.abs(y-Y)<21)
  el.style.display=ok?'block':'none';if(ok){used.push([x,y,w]);el.style.left=x+'px';el.style.top=y+'px'}
 }
}
function resize(){
 if(tab===7)return
 W=$('scene').clientWidth;H=$('scene').clientHeight
 if(renderer)renderer.setSize(W,H,false)
 else{stage.width=W*2;stage.height=H*2;flat.setTransform(2,0,0,2,0,0)}
 let h=Math.max(baseH,baseW*H/W)/2;cam.top=h;cam.bottom=-h;cam.right=h*W/H;cam.left=-cam.right;cam.updateProjectionMatrix();draw()
}
function reset(front=false){
 cam.zoom=1;cam.up.set(0,1,0);ctrl.target.set(0,0,0)
 cam.position.copy((front?v(0,0,1):[v(.43,.26,1),v(.21,.22,1),v(.29,.28,1),v(.52,.69,1),v(.45,.15,1),v(.35,.31,1),v(.21,.13,1)][tab]).normalize().multiplyScalar(445))
 ctrl.update();resize()
}
ctrl.addEventListener('change',draw)
new ResizeObserver(resize).observe($('scene'))
function push(id,name,fn,on,cls=''){
 let b=document.createElement('button');b.textContent=name;b.className=cls;b.onclick=fn
 if(on!==undefined)b.setAttribute('aria-pressed',on)
 $(id).append(b);return b
}
const tone=(i,s)=>'<span style="color:'+pal[i]+'">'+s+'</span>',digits=L=>L.map(x=>x.toString()).join(' · '),perm=p=>p.map(i=>tone(i,'ABCDEFGH'[i])).join(' &nbsp; '),grid=M=>'<div class="squares" style="grid-template-columns:repeat('+M.length+',1fr)">'+M.map(r=>M.map((_,i)=>'<i class="'+(r>>i&1?'hit':'')+'">'+(r>>i&1)+'</i>').join('')).join('')+'</div>'
const tbl=(head,rows,i=-1)=>'<table><thead><tr>'+head.map(t=>'<th>'+t+'</th>').join('')+'</tr></thead><tbody>'+rows.map((r,j)=>'<tr class="'+(j==i?'hot':'')+'">'+r.map(t=>'<td>'+t+'</td>').join('')+'</tr>').join('')+'</tbody></table>'
function section(title,body){return '<div class="block"><small>'+title+'</small>'+body+'</div>'}
const summary=(a,b,c)=>html('notes','<div>'+[a,b,c].map((s,i)=>'<p><small>'+['Read the figure','What follows','Boundary'][i]+'</small>'+s+'</p>').join('')+'</div>')
const rigs=()=>tab===2?[D.paths[roster].rows[edge]]:tab===1?D.paths.Twins.rows:[focus===2?{...D.plane,trace:D.plane.trace.map(z=>({...z,p:[0,1]}))}:D.plane]
function xloc(i,n){return 30*(i-(n-1)/2)}
function rig(R,dx,label){
 let n=R.trace[0].g.length,N=R.word.length,wide=30*n+14
 let height=tab===2?Math.min(330,42*N):126,h=height/N,r=Math.min(2.55,h*.14)
 const Y=j=>h*j-height/2,X=i=>dx+xloc(i,n)
 function point(a,b,s,t){
   let u=Math.max(0,Math.min(1,(t-4/42)*42/34)),ang=Math.PI*u
   return v((X(a)+X(b))/2+(X(a)-X(b))*.5*Math.cos(ang),Y(s+t),(X(b)-X(a))*.5*Math.sin(ang))
 }
 let mask=focus===1
 for(let j of [0,N]){
  let y=Y(j)+(j?3:-3)
  box(v(dx,y,0),wide,6,48,dark,2.5,cut?.16:1)
  for(let i=0;i<n;i++){
   let x=X(i),k=R.trace[j].p[i],c=mask?steel:pal[k]
   disc(v(x,y+3.7,0),7.8,1.6,steel)
   disc(v(x,y+4.5,0),5.85,.7,gold);disc(v(x,y+5.8,0),3.3,2.3,c)
   disc(v(x,y-3.3,0),5,1,gold)
   tag(v(x,y+(j?13:-12),0),mask?''+R.trace[j].g[i]:'ABCDEFGH'[k]+' · '+R.trace[j].g[i],c)
  }
  for(let f of [-1,1])for(let g of [-1,1]){
   let x=dx+f*(wide/2-8)
   disc(v(x,y+3,g*16),2.8,.55,steel);disc(v(x,y+3.3,g*16),1.28,.7,dark)
  }
 }
 if(label)tag(v(dx,Y(N)+33,0),label,white,'text')
 for(let j=0;j<N;j++){
  const [a,b]=R.trace.slice(j,j+2)
  for(let i=0;i<n;i++){
   const k=a.p[i],l=b.p.indexOf(k),color=mask?muted:pal[k]
   let path=Array.from({length:i==l?2:43},(_,m)=>point(i,l,j,m/(i==l?1:42)))
   link(path,r,color,cut&&i===l?.23:1)
   if(j>0&&N<16)disc(v(X(i),Y(j),0),4.4,2.8,gold)
  }
  if(tab==0){
   tag(v(dx-57,Y(j)+h*.48,0),'R'+(j+1),white,'text')
   if(j>0)tag(v(dx+59,Y(j),0),digits(a.g),white)
  }
 }
 let plane=box(v(dx,0,0),wide-3,.65,44,'#5bc9ee',0,.19)
 let orbs=Array.from({length:n},(_,i)=>ball(v(),Math.min(4.1,h*.22),mask?white:pal[i]))
 motors.push(t=>{
   let j=Math.min(N-1,Math.floor(t)),u=t-j
   plane.position.y=Y(t)
   orbs.forEach((o,k)=>o.position.copy(point(R.trace[j].p.indexOf(k),R.trace[j+1].p.indexOf(k),j,u)))
 })
}
function renderRails(){
 baseW=tab===0?173:tab===1?362:295
 baseH=tab===2?Math.min(330,42*limit)+91:218
 rigs().forEach((r,i)=>rig(r,tab===1?(i?84:-84):0,tab===1?(i?'II   /   RIGHT PAIR':'I   /   LEFT PAIR'):''))
 html('legend',focus===2?'Fixed carriers · two writes per step · read upward':focus?'Neutral rails · path identities remain in the audit table.':'<span class="c">A</span> &nbsp;<span class="o">B</span> &nbsp;·&nbsp; Path labels follow crossing routes &nbsp; · &nbsp; Read upward')
 txt('key',tab===2?roster+'   /   '+limit+' positive crossings':'Axonometric    /    entry below')
}
function reportRails(t){
 let r=rigs()[0],a=r.trace[t]
 if(tab===0){
   html('report','<p>At a positive contact, R sends (a, b) to (a ⊕ b, a). '+(focus===2?'Each carrier stays in place as its grade changes.':'Incoming A travels to the second slot on the first crossing.')+'</p>'+
    tbl(['Step','Grades','Paths','Hit'],r.trace.map((z,i)=>[i,digits(z.g),perm(z.p),1]),t)+
    '<div class="readout"><b>'+['Entry','One positive crossing','Two positive crossings','Exact return of both grades'][t]+'</b><br>Slot 1 now holds grade '+a.g[0]+'. Its '+(focus===2?'stationary carrier':'crossing path')+' began at '+tone(a.p[0],'AB'[a.p[0]])+'.</div>'+
    section('Same boundary, different internal act','<p>Two positive writes in fixed slots also give (a ⊕ b, a). In that implementation the slot carriers stay put. No port comparison distinguishes the implementations at the boundary.</p>')+
    '<div class="row"><span class="chip c">reuse ✓</span><span class="chip c">reversible ✓</span><span class="chip o">covers path ✗</span></div>')
 }else if(tab===1){
  let b=rigs()[1].trace[t]
  html('report','<div class="stat">'+(t===3?'Same grades':'Step '+t+' / 3')+'</div>'+
   tbl(['Rig','Grades','Paths'],[['I',digits(a.g),perm(a.p)],['II',digits(b.g),perm(b.p)]])+
   '<div class="matrix">'+grid(a.B)+'<div><small>Shared record</small><p>All ordered comparisons coincide, at every step. The intermediate grades differ.</p></div></div>'+
   '<div class="readout">At step 3 the first route ends in slot <b>2</b> on rig I and slot <b>1</b> on rig II. A single reported pair choice separates the two.</div>'+
   section('Exact ambiguity','<p>Two isolated hot pairs. Three unresolved crossings. One additional bit to identify the final routing. This presumes the crossing convention.</p>'))
 }else{
  let m=D.paths[roster]
  html('report','<div class="stat">'+m.order.toLocaleString('en-US')+'</div><p>different path permutations above this exact ordered return. A record identifying all of them needs at least <b>'+Math.ceil(Math.log2(m.order))+' bits</b> at this cut.</p>'+
  '<div class="matrix">'+grid(a.B)+'<div><small>Current Gram matrix</small><p>Step '+t+' of '+limit+'. Each teal cell is a positive comparison.</p></div></div>'+
  tbl(['','Values in slot order'],[['Entry',digits(m.F)],['Now',digits(a.g)],['Paths',perm(a.p)]])+
  '<div class="readout">This loop exchanges '+r.trace.at(-1).p.flatMap((x,i)=>x===i?[]:[tone(i,'ABCDEFGH'[i])]).join(' and ')+'. Every final profile returns exactly. The complete sequence of Gram matrices resolves every step in this connected bank.</div>')
 }
}
function receipts(){
 baseW=340;baseH=180
 const L=D.service[+switching].data
 L.forEach((a,i)=>{
  const x=(i-28)*5
  for(let j=0;j<3;j++){
    const z=39-j*39,bit=j==0?a.source==='U':j==1?a.packet[1]:a.visible
    let h=bit?32:6,c=j===0?(bit?pal[2]:pal[1]):bit?pal[0]:muted
    if(j===2&&a.packet[1]!=bit)c=gold
    box(v(x,h/2-26,z),3.9,h,13,c,.8,cut&&j===0?.14:1)
  }
 })
 let plane=box(v(0,1,0),1.3,65,112,white,0,.68)
 motors.push(t=>plane.position.x=(t-28)*5)
 for(let i=0;i<3;i++)tag(v(-146,20,39-i*39),['Bank','True','Seen'][i])
 tag(v(-114,36,18),'11 prefix reads',pal[2]);tag(v(47,36,18),'46 suffix reads',white)
 txt('key','57 scalar commands   ·   U at setup')
 html('legend','Height codes U or 1. Low means E or 0. Gold marks a flipped bit.')
}
function receiptText(t){
 let a=D.service[+switching].data[t],b=D.service[0].data[t]
 html('report','<div class="stat">57 / 57</div><p>delivered replies agree with the stable U run. The controller returns U in both cases.</p>'+
 tbl(['Slot '+t,'Held','Experiment'],[['Bank','U',a.source],['Masks',b.q,a.q],['Result',b.packet[1],a.packet[1]],['Delivered',b.visible,a.visible],['Status',b.packet[0],a.packet[0]]])+
 '<div class="readout">'+(t<11?'The universal four-coordinate restriction is being acquired. Slots 0 and 2 are flipped.':'The first argument misses the four switched coordinates. Both banks return the same product vector.')+'</div>'+
 section('Cost of the complete run','<p>6,185 native turns, including setup. The bank label is available to the harness only.</p>'))
}
const H0=[36,67,96,99,100]
function square(){
 baseW=224;baseH=220
 const P=line([0,75,0],[-68,0,17],[0,0,-62],[68,0,17],[0,-75,0])
 for(let i=0;i<5;i++){
   let p=P[i],q=H0[i]^shift,c=shift?pal[1]:pal[2]
   ball(p,6.4,c);tag(p.clone().multiplyScalar(1.19),''+q,c)
   for(let j=0;j<i;j++){
     let y=H0[i]^H0[j],edge=[7,39,103,71].includes(y),active=y===[7,39,103,71,7][Math.floor(clock+1e-6)]
     let z=P[j],m=p.clone().lerp(z,.5)
     let color=active?pal[1]:edge?pal[0]:muted
     link([p,z],active?2.55:edge?1.6:.8,color,cut&&!edge?.12:1)
     ball(m,active?4:2.3,color)
     if(!cut||edge)tag(m,''+y,color)
   }
 }
 txt('key','K₅    /    edge = XOR of its two endpoint labels')
 html('legend','Teal marks the selected cycle. Orange marks the current grade or shifted axes.')
}
function squareText(t){
 let q=36^shift,a=D.seeds.find(s=>s.value===q)
 html('report','<div class="stat">'+(shift?'36 → 45':'36')+'</div><p>'+(shift?'Add 9 to every axis. Each edge XOR is unchanged.':'The five missing axes are a mathematical completion of the ten positive grades.')+'</p>'+
 '<div class="row">'+[7,39,103,71,7].map((a,i)=>'<span class="chip '+(t===i?'o':'')+'">'+a+'</span>').join('→')+'</div>'+
 tbl(['Reader','36','45'],[['Edge hits',4,4],['Closure',15,15],['E output',0,0],['U output',0,1]],shift?3:-1)+
 '<div class="readout">C(3,4,'+q+') '+(a.separates?'separates E and U with a shifted axis.':'agrees on both banks with the true axis.')+'</div><p>None of the 5 genuine axes and 40 of the 75 shifted ones distinguish these banks in the homogeneous menu.</p>')
}
function contacts(){
 baseW=235;baseH=189
 const P=line([-60,46,-22],[-60,-46,22],[60,46,22],[60,-46,-22]),a=D.contact[pattern]
 P.forEach((p,i)=>{ball(p,7,pal[i]);tag(p.clone().multiplyScalar(1.29),('pqrs'[i])+' · '+a.parents[i],pal[i])})
 link(P.slice(0,2),2.45,steel);link(P.slice(2,4),2.45,steel)
 for(let i=0;i<4;i++){
   let x=P[i>>1],y=P[2+(i&1)],on=pattern>>i&1
   if(!cut||on)link([x,y],on?1.9:.56,on?pal[1]:muted,on?1:.4)
 }
 txt('key','Two positive parent pairs   /   binary cross matrix')
 html('legend','Silver = paired · orange = cross hit · hairline = silent')
}
function contactText(t){
 const a=D.contact[pattern],rank=a.rank
 html('report','<div class="matrix">'+grid([pattern&3,pattern>>2])+'<div><small>Rank '+rank+' · mask '+pattern+'</small><p>Term signs &nbsp; <b>'+a.ratio.map(x=>x<0?'−':'+').join(' ')+'</b></p></div></div>'+
 '<div class="readout">'+(pattern===15?'UV = −VU. Full conjugations agree.':!pattern?'UV = VU. The pairs are silent.':a.grade?'Signed and grade actions differ.':'Grade actions agree. The signed actions differ.')+'</div>'+
 '<p>First scalar power of UV &nbsp; <strong>'+a.power+'</strong> &nbsp; · &nbsp; <b>'+(rank===1?'−1':'+1')+'</b></p><div class="grid" id="masks"></div>'+
 section('What the sign means','<p>All 16 cross patterns occur on generated parents. These signs are predictions under the signed lift. The native grade engine has no independent phase reader.</p>'))
 D.contact.forEach((a,i)=>push('masks',[0,1,2,3].map(j=>i>>j&1).join(''),()=>{pattern=i;refresh()},i===pattern))
}
let excess=1,option=1
function tariff(){
 const menu=D.tariff[excess],count=menu.length
 baseH=334;baseW=308
 rig(menu[0],-72,'I    /    BASELINE')
 rig(menu[option],72,'II    /    SELECTED')
 txt('key','Three roles   /   same six calls in order')
 html('legend','W = two fixed writes   ·   R = one write and a swap')
 for(let k=0;k<=6;k++)push('ctl',k+6+' turns',()=>{excess=k;option=+(D.tariff[k].length>1);refresh()},excess===k)
 let sel=document.createElement('select')
 sel.setAttribute('aria-label','Implementation of the second rig')
 sel.innerHTML=menu.map((r,i)=>'<option value="'+i+'">II · '+recipe(r)+'</option>').join('')
 sel.value=option;sel.onchange=()=>{option=+sel.value;refresh()};$('ctl').append(sel)
 summary('Read upward. Both runs have ordered addresses 0, 1, 1, 1, 0, 0. Choose the total number of writes and then a realization for the right rig.',
 'Each boundary gives exactly the same ordered grades for all implementations. Even the aggregate number of swaps agrees at fixed cost.',
 'This menu admits only the two shortest recipes for the two routing choices. Each write is an effective turn. Neither routing nor work is a source sensor.')
}
const recipe=r=>r.word.map((_,i)=>r.mask>>i&1?'W':'R').join('')
function tariffText(j){
 const m=D.tariff[excess],n=new Set(m.map(z=>z.trace.at(-1).p.join())).size
 html('report','<div class="stat">'+n+' final '+(n===1?'routing':'routings')+'</div><p>'+m.length+' possible programs with '+(6+excess)+' turns and '+(6-excess)+' swaps. The two rigs show '+(option?'different programs.':'the same program.')+'</p>'+
 tbl(['Rig','Recipe','Now','Final'],[0,option].map((i,k)=>['I'.repeat(k+1),recipe(m[i]),perm(m[i].trace[j].p),perm(m[i].trace.at(-1).p)]))+
 '<div class="readout">Grades at step '+j+' on both rigs &nbsp; <b>'+digits(m[0].trace[j].g)+'</b></div>'+
 section('Resolve the carrier','<p>In the closed two-role implementation model, an odd number of turns at a call forces a swap. The sum over all calls only fixes overall parity. At this cost, identifying the final assignment requires '+Math.ceil(Math.log2(n))+' extra bits.</p>'))
}
let last=-1
function set(t){
 clock=Math.min(limit,Math.max(0,t))
 $('slider').value=clock
 let j=Math.min(limit,Math.floor(clock+1e-6))
 $('step').value=j+' / '+limit
 if(j!==last){
  last=j
  if(tab<=2)reportRails(j)
  if(tab===3)receiptText(j)
  if(tab===4)squareText(j)
  if(tab===5)contactText(j)
  if(tab===6)tariffText(j)
  if(tab===4){clear();square()}
 }
 motors.forEach(m=>m(clock));draw()
}
function stop(){playing=false;txt('run','Play');cancelAnimationFrame(frame)}
function play(){
 if(playing){stop();return}
 if(clock>=limit)set(0)
 playing=true;txt('run','Pause');let t=performance.now(),start=clock
 function loop(u){
  if(!playing)return
  set(start+(u-t)/(tab===3?220:tab===2?450:1300))
  if(clock>=limit){stop();return}
  frame=requestAnimationFrame(loop)
 }
 frame=requestAnimationFrame(loop)
}
const pages=[
 ['One return','Which source came back?','Two positive operands return to their exact ordered values after three crossings. Follow the colored paths from the lower plate to the upper one.','The smallest positive return'],
 ['Equal records','Identical comparisons, different routes.','Two three-step histories begin and end on identical four-slot banks. Scrub both rigs to see the hidden difference.','Which pair crossed?'],
 ['Full banks','Every permutation fits the endpoint','Choose the installed bank and a generator. Each loop uses only positive adjacent crossings. Together the loops generate the entire permutation group.','How many path assignments?'],
 ['57 receipts','The bank changes. The result holds.','The display separates facts the harness knows from the scalar bits the learner receives. Choose a command to compare two exact native runs.','What does the learner see?'],
 ['Ten grades','A shifted axis can be the useful one','The ten generated grades are the pairwise differences of five missing axes. Move all five by the same shift and follow the original four-step cycle.','An authentic axis or a substitute?'],
 ['Signed order','What a crossing sign can tell us','Choose a matrix. Each diagram uses four independent grades with a positive contact on each side.','Do the orders agree?'],
 ['Equal work','Does the total work identify the source?','Both rigs carry out the same six ordered pair updates. Change the internal recipe for the second rig and compare the carrier that returns to each slot.','Which assignments survive?'],
 ['Prior experiments','The acquisition notebook','Explore the original interactive figures, including the decoder, cost envelopes, translation verifier and the 512-phase trace.','']
]
function refresh(home=false){
 stop();clear();html('ctl','');last=-1
 $('layout').hidden=tab===7;$('archive').hidden=tab!==7;$('notes').hidden=tab===7;$('snap').hidden=tab===7
 let pg=pages[tab]
 txt('title',pg[1]);txt('lead',pg[2]);txt('question',pg[3]);txt('suptitle','0'+(tab+1)+'   /   '+pg[0])
 Array.from($('nav').children).forEach((a,i)=>a.setAttribute('aria-pressed',i===tab))
 if(tab===7){if(!$('archive').srcdoc)$('archive').srcdoc=D.old;return}
 document.querySelector('.scrub').hidden=tab===5
 limit=tab<=2?rigs()[0].word.length:tab===3?56:tab===4?4:tab===6?6:0
 $('slider').max=limit;$('slider').step=tab===3||tab===4?1:.01
 if(tab<3){
   renderRails()
   if(tab===2){
    for(let k of ['E6','U6','E8','U8'])push('ctl',k,()=>{roster=k;edge=0;clock=0;refresh(true)},roster===k)
    let s=document.createElement('select');s.setAttribute('aria-label','Exposed generator')
    s.innerHTML=D.paths[roster].rows.map((r,i)=>'<option value="'+i+'">Expose '+(i+1)+'–'+(i+2)+' · '+r.word.length+' steps</option>').join('')
    s.value=edge;s.onchange=()=>{edge=+s.value;clock=0;refresh(true)};$('ctl').append(s)
   }
   push('ctl','Color by path',()=>{focus=0;refresh()},focus===0)
   if(tab===0)push('ctl','Fixed carriers',()=>{focus=2;refresh()},focus===2)
   push('ctl','Hide path labels',()=>{focus=1;refresh()},focus===1)
   summary('Each junction implements one positive pair update. A bead gives the location along the drawing. Grade values change only at discrete steps.',
    ['The grade pair has period three. A path transported by the crossing has period six. A returned grade can therefore carry either path.','The two isolated pairs let the same observed history hide different routing. Three steps are minimal for this equal-length return.','The hot words shown generate 720 or 40,320 answers at the return. The program computes each permutation by exchanging the corresponding path indices.'][tab],
    'Paths are a declared routing convention. Heights encode the order of operations. Pitch, colors and distance are drawing choices. No physical source tag is read.')
 }else if(tab===3){
    receipts();['Hold U','Switch to E'].forEach((q,i)=>push('ctl',q,()=>{switching=i;refresh()},i===switching))
    push('ctl','First switch',()=>{stop();set(11)})
    summary('The near row is the resident. Next is the calculated bit, and the back row is the delivered bit. The moving sheet selects a slot.','After the prefix, every product agrees on the queried arguments. A hidden switch can preserve the whole transcript.','The substitution is applied between launches. The harness observes the bank label. The controller sees a single delivered scalar per command.')
 }else if(tab===4){
   square();for(let z of [0,9])push('ctl',z?'Shift all by 9':'Original axes',()=>{shift=z;refresh()},z===shift)
   summary('The pair sums label edges. All ten can be produced from the selected chart. The five endpoints require additional access.','The shifted table is isomorphic to the unshifted table. The outside reader can nevertheless produce a different answer.','The bipyramid is a graph layout. Equal distances and angles carry no algebraic meaning.')
 }else{
   if(tab===6)tariff();else {contacts();summary('Rows are p, q. Columns are r, s. Each of four hits reverses one sign when the product order is reversed.','A negative first scalar power occurs precisely at binary cross rank one, including eight mixed cases with delayed reversal.','No state space, sampling law or physical comparison of phases is assumed. This panel uses conditional signed arithmetic.')}
 }
 if(home)reset()
 set(clock)
}
pages.forEach(([name],i)=>push('nav',name,()=>{tab=i;clock=[3,3,0,11,0,0,6,0][i];cut=false;focus=0;showNames=true;$('xray').setAttribute('aria-pressed',false);$('tags').setAttribute('aria-pressed',true);refresh(true)},false).innerHTML='<b>0'+(i+1)+'</b>'+name)
$('run').onclick=play;$('slider').oninput=e=>{stop();set(+e.target.value)}
$('prev').onclick=()=>{stop();set(Math.ceil(clock)-1)};$('next').onclick=()=>{stop();set(Math.floor(clock)+1)}
$('front').onclick=()=>reset(true);$('iso').onclick=()=>reset();$('zoom').onclick=()=>{cam.zoom=1;resize()}
$('tags').onclick=()=>{showNames=!showNames;$('tags').setAttribute('aria-pressed',showNames);draw()}
$('tags').setAttribute('aria-pressed',true)
$('xray').onclick=()=>{cut=!cut;$('xray').setAttribute('aria-pressed',cut);refresh()}
$('snap').onclick=()=>{
 draw()
 let out=document.createElement('canvas'),z=out.getContext('2d')
 out.width=2*W;out.height=2*(H+94);z.scale(2,2);z.fillStyle='#0c1a25';z.fillRect(0,0,W,H+94);z.drawImage(stage,0,49,W,H)
 z.font='bold 14px monospace';z.fillStyle=white;z.fillText('OBELISK   /   '+pages[tab][0].toUpperCase()+'   /   '+$('step').value,16,29)
 for(let {el,p,c,text} of tags)if(el.style.display!=='none'){
  let [x,y]=proj(p);z.textAlign='center';z.fillStyle='#091521';z.fillRect(x-z.measureText(text).width/2-3,y+39,z.measureText(text).width+6,19);z.fillStyle=c;z.fillText(text,x,y+53)
 }
 z.textAlign='left';z.fillStyle=pal[0];z.font='12px monospace';z.fillText('cf2eac38  /  diagram only  /  '+(tab===2?roster+' #'+(edge+1):tab===5?'matrix '+pattern:tab===4?'shift '+shift:tab===3?['hold','switch'][switching]:tab===6?recipe(D.tariff[excess][option]):focus===2?'fixed carriers':'crossing rule'),16,H+75)
 let a=document.createElement('a');a.href=out.toDataURL();a.download='Obelisk-'+tab+'-'+Math.floor(clock)+'.png';a.click()
}
txt('method',(renderer?'WebGL 2  /  studio lighting':'Canvas  /  projected traces')+'    ·    schematic geometry')
refresh(true)
window.ready=true
