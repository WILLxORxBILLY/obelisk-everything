'use strict'
const $=s=>document.getElementById(s),v=s=>+$(s).value,put=(s,x)=>$(s).textContent=x,fmt=x=>x.toLocaleString('en-US')
const seq=n=>Array.from({length:n},(_,i)=>i),sum=r=>r.reduce((a,b)=>a+b,0),Q=z=>{let [a,b=1]=String(z).split('/');return a/b}
const G='#067467',R='#bd4920',B='#3d55c0',I='#182d45',P='#e9eff3',W='#fff',L='#bac9d3',Y='#ffcf77'
const txt=(x,y,t,c=I,n=15,a='middle')=>'<text x="'+x+'" y="'+y+'" text-anchor="'+a+'" fill="'+c+'" font-size="'+n+'" font-weight="560">'+t+'</text>'
const box=(x,y,w,h,c,r=4)=>'<rect x="'+x+'" y="'+y+'" width="'+w+'" height="'+h+'" rx="'+r+'" fill="'+c+'"/>'
const line=(x,y,z,t,c=L,w=1)=>'<path stroke="'+c+'" stroke-width="'+w+'" d="M'+x+' '+y+' L'+z+' '+t+'"/>'
const dot=(x,y,c,r=5)=>'<circle cx="'+x+'" cy="'+y+'" r="'+r+'" fill="'+c+'"/>'
const draw=(id,h,s)=>$(id).innerHTML='<svg role="img" aria-label="'+$(id).closest('article').querySelector('h3').textContent+'" viewBox="0 0 500 '+h+'">'+s+'</svg>'
const options=(id,a,n=0)=>{$(id).innerHTML=a.map((t,i)=>'<option value="'+i+'">'+t+'</option>').join('');$(id).value=n}
const A=data.audit,{types:T,records:C}=data.frontier,H=data.thresholds
const live=(c,t,full)=>64-sum(c.cells.map(([i,u])=>u.length*((full?H[i]:T[i].stair).filter(x=>x.tick<=t).length-1)))
options('rec',C.map(c=>c.id===18?'18 · constant control':c.id+' · '+c.action.length+' labels'),9)
function price(){
 let c=C[v('rec')],e=v('err'),b=v('pay'),m=64*(v('extra')+1),width=[e<500?64:c.klass,live(c,e,false),live(c,e,true)],d=width.map(x=>b*(64+(m-1)*x))
 put('errV',(e/1000).toFixed(3));['classic','sg','xg'].forEach((x,i)=>put(x,fmt(d[i])))
 let h='',X=j=>42+.85*j,Y=k=>205-(k-40)*6.9
 for(let i of [40,48,56,64])h+=line(42,Y(i),467,Y(i))+txt(33,Y(i)+5,i,I,14,'end')
 for(let j of [0,100,200,300,400,500])h+=txt(X(j),227,j/1000)
 h+=line(X(e),24,X(e),208,I)
 ;[R,G,B].forEach((c0,k)=>{
  h+=txt(9+164*k,16,['Classical','Sign','Full input'][k],c0,15,'start')
  let a=k===0?[500]:Array.from(new Set(c.cells.flatMap(([i])=>(k===1?T[i].stair:H[i]).map(x=>x.tick)))).sort((a,b)=>a-b)
  let u=64,s='M42 '+Y(u)
  for(let j of a){u=k===0?48:live(c,j,k===2);s+=' H'+X(j)+' V'+Y(u)}
  h+='<path fill="none" stroke="'+c0+'" stroke-width="2.4" d="'+s+' H467"/>'+dot(X(e),Y(width[k]),c0,5)
 })
 draw('stair',237,h)
 put('priceNote','Live widths per payload unit are '+width.join(', ')+' in legend order. The horizontal axis shows worst loss on the 0.001 grid.')
 let y=0,t=''
 ;['Classical','Quantum · sign','Quantum · full input'].forEach((z,i)=>{
  y=32+i*71
  t+=txt(7,y,z,I,16,'start')+txt(490,y,fmt(b*64)+' + '+fmt(b*(m-1)*width[i]),I,16,'end')+box(7,y+13,480,20,P)+box(7,y+13,480*d[i]/(m*64*b),20,[R,G,B][i])
 })
 draw('ledger',235,t)
 put('bill','One success bank expands to 64 values. '+(m-1)+' failed banks must keep the live width. Totals include payload ×'+b+' for one active name. Source input is separate.')
}
function tick(a){let [p,q=1]=String(a).split('/');return Math.floor((1000*p+(+q)-1)/q)}
function queries(){
 let k=v('paid'),e=v('risk'),choice=A.small.map(t=>t.filter(([a])=>tick(a)<=e).at(-1)[1]),points=[14,14,14,14,14,e===500?2:3,e===500?1:2]
 put('paidV',k);put('riskV',(e/1000).toFixed(3))
 let g=txt(8,18,'Classical',R,16,'start')+txt(150,18,'Quantum',G,16,'start')
 seq(7).forEach(i=>{
  let x=12+69*i;if(k===i)g+=box(x-4,31,67,244,P)
  ;[points[i],choice[i]].forEach((n,j)=>{let y=237-12*n;g+=box(x+j*29,y,25,237-y,j?G:R)+txt(x+13+j*29,y-8,n)})
  g+=txt(x+26,261,i)
 })
 draw('panel',282,g)
 put('qNote','At '+k+' paid bits the closed price per payload unit is '+fmt(14+127*points[k])+' classical and '+fmt(14+127*choice[k])+' quantum. The deadline is seven events.')
 let h=''
 A.cell[k].forEach((u,i)=>{
  let Y=32+i*71,x0=[0,4,5,51][i],o=A.orbits.find(o=>o[0]===x0)
  h+=txt(4,Y+5,i===2?'−':'+',i===2?R:G,20,'start')
  u.forEach((a,j)=>{
    let x=52+58*j
    if(j)h+=line(x-36,Y,x-20,Y,I,2)
    h+=dot(x,Y,i===2?R:G,20)+txt(x,Y+5,o[j],W)+txt(x,Y+40,a)
  })
  if(u.length<7)h+=txt(62+58*u.length,Y+5,'↺ '+u.length+' step'+(u.length===1?'':'s'),I,15,'start')
 })
 draw('orbits',292,h)
 put('orNote','Issued parity masks · '+(A.panels.slice(0,k).join(', ')||'none')+'. A reply block selects one reversible finish gate.')
}
options('type',T.map((t,i)=>'Cell '+(i+1)+' · + ('+t.A.join(', ')+')   − ('+t.B.join(', ')+')'),9)
function modes(){
 let i=v('type'),t=T[i],z=t.stair.at(-1),l=t.B[0]
 $('cut').max=z.r;let r=v('cut'),s=t.stair[r],w=H[i][r]
 put('cutV',r+' / '+z.r)
 let h=txt(10,19,'Positive',G,15,'start')+txt(148,19,'Negative',R,15,'start')+txt(290,19,'Can share',B,15,'start')
 let scale=196/Math.max(t.A.length,t.B.length)
 for(let k=0;k<l;k++){
  let x=23+460/l*k
  ;[t.A.filter(a=>a*k%l===0).length,t.B.length,t.caps[k]].forEach((n,j)=>{
   for(let p=0;p<n;p++)h+=box(x+j*16,244-scale*(p+1),13,scale-3,[G,R,B][j],2)
  })
  h+=txt(x+22,268,k)
 }
 draw('spectrum',277,h)
 put('modeNote','Return frequencies 0 to '+(l-1)+'. Whole cycles save at most '+t.klass+' positions. Common modes save '+z.r+'.')
 let p=''
 ;[Q(s.sign),Q(w.hi)].forEach((a,j)=>{
  let y=32+j*88
  p+=txt(6,y,j?'All input decisions':'Sign decisions',I,16,'start')+txt(488,y,j?a.toFixed(7):s.sign,j?B:G,17,'end')
  p+=box(6,y+14,479,22,P)+box(6,y+14,958*a,22,j?B:G)
 })
 draw('cuts',182,p)
 put('cutNote',w.flow?'Uniform diagonal attainable. A full decision needs enough amplitude on each input.':'Uniform sharing fails. Short cycles compete for the same low frequencies. The sharp full-input threshold uses two different amplitude losses.')
}
let events=[1,2,3,4,5,6,0]
function monitor(){
 let mask=0,s=''
 events.forEach((n,i)=>{
  if(n)mask^=1<<(n-1)
  let x=14+68*i
  s+=box(x,23,54,48,n?I:R)+txt(x+27,55,n||'#',W,21)+txt(x+27,95,mask.toString(2).padStart(6,'0'),I,12)+txt(x+27,119,(i+1)%2,G,16)
 })
 s+=txt(10,150,'Role parity above · count modulo two below',I,15,'start')
 draw('timeline',170,s)
 let ok=mask===63&&events.length%2===0
 put('status',(ok?'ACCEPT':'REJECT')+' at END · '+events.length+' events. '+(mask===63&&!ok?'All six roles are odd, but the count exposes an extra event.':ok?'Every role contributed exactly once.':'One or more required roles have even parity.'))
 let h=''
 for(let j=0;j<128;j++){
  let x=10+(j%16)*30,y=7+26*Math.floor(j/16)
  h+=box(x,y,25,21,j===63?G:P)
  if(j===mask+64*(events.length%2))h+=dot(x+12,y+10,j===63?Y:R,7)
 }
 draw('banks',224,h)
}
seq(9).forEach(i=>{
 let b=document.createElement('button');b.textContent=i<6?i+1:i===6?'#':i===7?'Back':'Clear'
 b.onclick=()=>{if(i<7){if(events.length<7)events.push(i===6?0:i+1)}else if(i===7)events.pop();else events=[];monitor()}
 $('buttons').appendChild(b)
})
const bit=(x,k)=>x.toString(2).length&&((x&k).toString(2).split('1').length-1)%2
function info(reset){
 let t=$('view').value,j=$('target').selectedIndex,by={}
 let f=x=>bit(x,3)+2*bit(x,4)+4*bit(x,8)+8*bit(x,48)
 let label=x=>({name:0,record:C[9].labels[x],ordinary:bit(x,15),lift:bit(x,60),joint:bit(x,15)+2*bit(x,60),request:bit(x,51),tag:f(x),fault:+!f(x)})[t]
 for(let x of A.phases){let a=label(x);by[a]??=[0,0];by[a][bit(x,j?1:51)]++}
 let z=Object.keys(by)
 if(reset)options('label',z,z.length-1)
 let sel=z[v('label')],h='',g=''
 A.phases.forEach((x,i)=>h+=box(3+i%32*15.5,6+Math.floor(i/32)*15.5,13,13,label(x)!=sel?P:bit(x,j?1:51)?R:G,2))
 draw('field',259,h)
 put('cellNote','Label '+sel+' contains '+by[sel][0]+' positive and '+by[sel][1]+' negative phases.')
 let height=Math.min(56,285/z.length)
 z.forEach((a,i)=>{
  let [p,n]=by[a],y=8+i*height
  g+=txt(22,y+13,a,I,13)+box(45,y,300*p/(p+n),15,G,2)+box(45+300*p/(p+n),y,300*n/(p+n),15,R,2)+txt(490,y+13,p+' / '+n,I,14,'end')
 })
 draw('split',height*z.length+18,g)
 let u=1-sum(Object.values(by).map(([p,n])=>(p-n)**2/(p+n)))/512
 if(t!=='record'&&Math.abs(u-Q(A.areas[t][j].area))>1e-10)throw Error(t)
 put('areaNote','Relative area U/w = '+(t==='record'?u.toFixed(6):A.areas[t][j].area)+'. '+(u===1?'Every cell is fair. The crossing survives.':'At least one conditional sign is biased. The crossing is lost.'))
}
for(let [ids,fn] of [['rec err pay extra',price],['paid risk',queries],['type cut',modes],['view target',()=>info(true)],['label',()=>info(false)]]){
 for(let id of ids.split(' '))$(id).oninput=fn
 fn()
}
monitor()
$('save').href=URL.createObjectURL(new Blob([JSON.stringify(data)],{type:'application/json'}))
function guards(){
 const a=$('guard').selectedIndex,z=v('reader')
 put('readerV',z)
 let h=txt(8,33,'Input',I,15,'start')+txt(242,33,'0')+txt(411,33,'5')
 ;['Actual sign','All-context answer','Paid lawful guard','Promised answer'].forEach((s,i)=>{
   let y=74+49*i;h+=txt(8,y,s,I,14,'start')
   ;[0,5].forEach((x,j)=>{
    let sign=bit(x,51),r=bit(x,z),out=[sign,a===sign?r:'Refuse',sign,r][i]
    h+=box(176+j*169,y-25,134,37,out==='Refuse'?R:i===2?B:G)+txt(243+j*169,y,out,W,16)
   })
 })
 draw('outcomes',247,h)
 put('guardnote',bit(5,z)?'This reader also separates the two legal values. The common guard still forces exactly one refusal.':'Both legal numerical outputs are zero. A common guard still forces exactly one refusal.')
 let p=''
 ;[['Six paid taps','Current input X'],['Calibration','Public f, private state'],['Contribution letters','Validity and count'],['Private reply or ⊥','FINISH gate'],['Late question','Refusal or value']].forEach(([l,r],i)=>{
  let y=6+52*i
  p+=box(3,y,202,38,P)+txt(104,y+24,l,I,15)+line(205,y+19,249,y+19)+txt(242,y+24,'→',I,18)
  p+=box(252,y,242,38,i===3?B:I)+txt(373,y+24,r,W,15)
  if(i<4)p+=line(373,y+38,373,y+52,I,2)
 })
 draw('pipes',270,p)
}
$('reader').oninput=$('guard').oninput=guards
guards()
function episodes(){
 let k=v('extraK'),ws=A.small.map(t=>t[0][1])
 let shared=ws.map(d=>14+127*d),multi=ws.map((d,j)=>14+(128**(1+j)-1)*d)
 put('extraKV',k)
 let X=i=>65+66*i,Y=t=>244-4.7*Math.log2(t/128)
 let h=txt(5,18,'Single roster',G,15,'start')+txt(202,18,'One per reply + base',R,15,'start')
 for(let y of [256,4096,65536,1048576,16777216,268435456,4294967296,68719476736,1099511627776,17592186044416,281474976710656]){
  if(Math.log2(y)%8===0)h+=line(55,Y(y),466,Y(y))+txt(50,Y(y)+4,'2^'+Math.log2(y),I,13,'end')
 }
 h+=line(X(k),29,X(k),249,B)
 ;[shared,multi].forEach((a,i)=>{let c=i?R:G
   a.forEach((d,j)=>{if(j)h+=line(X(j-1),Y(a[j-1]),X(j),Y(d),c,2);h+=dot(X(j),Y(d),c,j===k?7:4)})
 })
 seq(7).forEach(i=>h+=txt(X(i),269,i))
 draw('plotE',281,h)
 let g=''
 ;[['Paid bits',k],['Live width',ws[k]],['Separate monitor banks',128**(1+k)],['Shared roster total',shared[k]],['Separate rosters total',multi[k]]].forEach(([s,n],i)=>{
  let y=37+i*49
  g+=txt(7,y,s,I,15,'start')+txt(490,y,fmt(n),i===3?G:i===4?R:B,17,'end')+line(6,y+12,490,y+12,P)
 })
 draw('readE',257,g)
 put('eNote','The success bank needs 14 positions. Each other bank needs '+ws[k]+'. All values are per payload unit.')
}
$('extraK').oninput=episodes
episodes()
