'use strict'
const raw=Uint8Array.from(atob("RAWBASE"),s=>s.charCodeAt(0))
const buf=new DataView(raw.buffer)
const Y=Array.from({length:8192},(_,j)=>buf.getBigUint64(8*j,true))
const check=(x)=>{if(!x)throw Error('Contradiction in raw audit')}
const bit=(x,i)=>Number((x>>BigInt(i))&1n)
const kOf=i=>i>>3,req=i=>i&7,tag=i=>'('+kOf(i)+', '+req(i)+')'
const next=i=>Number((Y[i]>>48n)&1023n),hit=i=>bit(Y[i],47)
const delta=i=>Y[i]^(BigInt(kOf(i))<<48n)
function route(i){
 if(!hit(i))return i
 const one=Number((Y[i]>>58n)&31n)
 check(one>0&&(one&(one-1))===0)
 return 8*next(i)+(req(i)===5?Math.log2(one):5)
}
const R=Y.map((_,i)=>route(i))
const states=Array.from({length:1024},(_,j)=>j)
const A=states.filter(k=>Y.slice(8*k,8*k+8).some((y,j)=>delta(8*k+j)!==0n))
const packets=A.flatMap(k=>Array.from({length:8},(_,a)=>8*k+a))
Y.forEach((_,i)=>check(R[R[i]]===i&&kOf(R[i])===next(i)&&(R[i]!==i)===!!hit(i)))
check(A.length===231&&packets.reduce((t,q)=>t+hit(q),0)===460)
const answers=Array.from({length:8},(_,a)=>Array.from({length:64},(_,j)=>A.reduce((v,k,i)=>v|BigInt(bit(delta(8*k+a),j))<<BigInt(i),0n)))
const pins=Array.from({length:11},(_,j)=>A.reduce((v,k,i)=>v|BigInt(j===10?1:k>>j&1)<<BigInt(i),0n))
function rank(rows){
 const b={}
 for(let v of rows)while(v){
  let k=v&-v
  if(!b[k]){b[k]=v;break}
  v^=b[k]
 }
 return Object.keys(b).length
}
const Q=answers.flat(),I=answers[7],base=[...I,...pins]
const dims=[rank(pins),rank(I),rank(Q),rank(base),rank([...Q,...pins])]
check(String(dims)==='11,47,53,57,58')
const W=[67,76,115,124]
const parity=(a,j)=>W.reduce((v,k)=>v^bit(delta(8*k+a),j),0)
function rotation(order){
 const cs=[...order].map(Number),c=[]
 check(cs.length===8&&new Set(cs).size===8&&cs.every(j=>j<8))
 cs.forEach((a,j)=>c[a]=cs[(j+1)%8])
 return i=>(i&~7)+c[req(i)]
}
function analyse(order,rotating=true){
 const C=rotating?rotation(order):i=>i
 let tour=[],classes=[],levels=[Uint16Array.from(Y,(_,i)=>hit(i))],w=-1,u=-1
 let q=packets[0]
 do{tour.push(q);q=C(R[q]);check(tour.length<=packets.length)}while(q!==packets[0])
 let mismatch=!rotating?0:tour.filter((j,h)=>h<tour.length/2&&hit(j)!==hit(tour[h+tour.length/2])).length
 if(rotating)check(tour.length===1848&&mismatch>0)
 classes.push(2)
 while(classes.at(-1)!==1848){
  let p=levels.at(-1),t=new Map(),d=new Uint16Array(8192)
  for(let i of packets){
   let x=(p[i]*1848+p[R[i]])*1848+p[C(i)]
   if(!t.has(x))t.set(x,t.size)
   d[i]=t.get(x)
  }
  if(t.size===classes.at(-1))break
  classes.push(t.size);levels.push(d)
 }
 let points=new Map()
 let depth=levels.length-1
 if(depth>0){
  for(let i of packets){
   let x=levels[depth-1][i]
   if(points.has(x)&&levels[depth][points.get(x)]!==levels[depth][i]){u=points.get(x);w=i;break}
   points.set(x,i)
  }
  check(u>=0)
 }else{u=packets[0];w=packets.find(i=>i!==u&&hit(i)===hit(u))}
 let pair=[[u,w]],word=''
 for(let j=depth-1;j>=0;j--){
   let p=levels[j],e=p[R[u]]!==p[R[w]]
   const g=i=>e?R[i]:C(i)
   u=g(u);w=g(w);pair.push([u,w]);word+=e?'R':'C'
   check(p[u]!==p[w])
 }
 return {tour,mismatch,classes,depth,levels,pair,word}
}
const el=id=>document.getElementById(id),put=(id,v)=>el(id).textContent=v
const hx=x=>x.toString(16).padStart(16,'0').toUpperCase(),binary=(x,n)=>x.toString(2).padStart(n,'0')
function preview(){
 let k=+el('key').value,a=+el('cmd').value
 if(!Number.isInteger(k)||k<0||k>1023||el('key').value===''){put('msg','Enter an integer key from 0 through 1023.');return}
 let x=8*k+a,d=R[x],live=A.includes(k),success=hit(x)
 let type=success?(a===5?'Accepted pop':'Accepted push'):(!live?'Unused key':a>5?'Reserved idle':'Denied')
 let out=el('fault').checked?8*next(x)+a:d,back=R[out]
 put('msg',type+'   ·   '+(back===x?'packet restored':'wrong packet after undo'))
 el('msg').className=back===x?'ok':'bad'
 put('receipt',hx(Y[x]))
 put('choice',binary(Number(Y[x]>>58n&31n),5))
 put('success',success)
 put('pop',bit(Y[x],63))
 put('reply',hx(Y[x]&((1n<<47n)-1n)).slice(-12))
 ;[x,out,back].forEach((p,i)=>{
  put('q'+i,tag(p));put('s'+i,binary(kOf(p),10)+' · '+binary(req(p),3))
 })
 put('defect',el('fault').checked?(success?'The original request was copied forward. It now names the wrong edge at the new key.':'This control passes because a fixed point never changes the request.'):'The updated request carries the reverse instruction. Both idle codes keep their own identities.')
 el('apply').onclick=()=>select(kOf(out),req(out))
 el('undo').onclick=()=>select(kOf(back),req(back))
 el('choices').innerHTML=''
 for(let j=0;j<8;j++){
  const b=document.createElement('button'),t=8*k+j
  b.innerHTML='<b>'+j+'</b><br>'+(hit(t)?'→ '+next(t):j>5?'Idle':'Still')
  b.className=j===a?'active':hit(t)?'edge':''
  b.onclick=()=>{el('cmd').value=j;preview()}
  el('choices').appendChild(b)
 }
}
function select(k,a){el('key').value=k;el('cmd').value=a;preview()}
let live
function cycleRank(tour){
 const n=tour.length,idx=new Map(tour.map((p,i)=>[p,i]))
 const edges=tour.map((p,i)=>[i,idx.get(R[p])]).filter(([i,j])=>i<j)
 check(edges.length===230&&edges.every(([i,j])=>(i-j)%8===0))
 const deg=x=>x.toString(2).length-1
 function gcd(a,b){
  while(b){
   if(a<b)[a,b]=[b,a]
   if(!b)return a
   a^=b<<BigInt(deg(a)-deg(b))
  }
  return a
 }
 const v=tour.reduce((x,p,i)=>x|(BigInt(hit(p))<<BigInt(i)),0n)
 let d=gcd(v,(1n<<BigInt(n))|1n),s=n-deg(d),t=0
 while(d!==257n&&t<6){
  ++t
  let w=(v<<BigInt(t)&((1n<<BigInt(n))-1n))|(v>>BigInt(n-t))
  for(let [j,k] of edges)if(bit(w,j)!==bit(w,k))w^=(1n<<BigInt(j))|(1n<<BigInt(k))
  d=gcd(d,w)
 }
 check(d===257n)
 return [s,t,n-deg(d)]
}
function frame(){
 let t=+el('time').value,pair=live.pair[t],depth=live.depth
 put('callout','Step '+t+' / '+depth+'   ·   '+live.classes[t].toLocaleString('en-US')+' classes through depth '+t)
 put('left',tag(pair[0])+' → '+hit(pair[0]))
 put('right',tag(pair[1])+' → '+hit(pair[1]))
 put('trail',live.word.slice(0,t)||'Start')
 put('nextcall',t<depth?'Next call   '+live.word[t]:depth?'The sensor now differs.':'No future distinction.')
 put('caption',t===depth&&depth?'This pair agreed under every shorter continuation. Both commands were tested at every depth.':depth?'The two packets still agree on the success bit. The chart counts all packet classes.':'R alone preserves the success bit. All accepted packets stay equivalent for this question.')
 let points=live.classes.map((k,i)=>(i/Math.max(1,depth)*500+50)+','+(180-k*162/1848)).join(' ')
 el('line').setAttribute('points',points)
 el('dot').setAttribute('cx',50+t*500/Math.max(depth,1))
 el('dot').setAttribute('cy',180-live.classes[t]*162/1848)
 put('xlab',depth?'Depth '+depth:'')
}
function update(){
 let x=el('rot').value
 if(x==='manual')x=el('manual').value
 if(x!=='off'&&!/^[0-7]{8}$/.test(x)||x!=='off'&&new Set(x).size!==8){put('warn','Use each digit 0–7 exactly once. The previous result remains visible.');return}
 put('warn','');el('manual').value=x==='off'?'01234567':x
 live=analyse(x,x!=='off')
 let [baseRank,trials,finalRank]=x==='off'?[1,0,1]:cycleRank(live.tour)
 put('baseRank',baseRank);put('trials',trials);put('finalRank',finalRank)
 put('rotation',x==='off'?'R only':[...x].join(' → ')+' ↻')
 put('metric1',live.depth)
 put('metric2',x==='off'?'—':live.mismatch)
 put('metric3',live.classes.at(-1))
 el('time').max=live.depth;el('time').value=live.depth
 el('time').disabled=!live.depth;frame()
}
function witness(){
 let a=+el('action').value,j=+el('column').value
 if(!Number.isInteger(j)||j<0||j>63||el('column').value===''){put('gain','Choose a bit from 0 through 63.');return}
 let d=rank([...base,answers[a][j]])
 put('gain',d===58?'Repairs the gap.':'Leaves the gap.')
 el('gain').className=d===58?'ok':'bad'
 put('span','Rank '+d+' / '+dims[4]+' with the new column')
 el('wires').innerHTML=''
 for(let k of W){
  let x=delta(8*k+a),v=bit(x,j)
  el('wires').innerHTML+='<div><small>KEY '+k+'</small><b class="'+(v?'yes':'')+'">'+v+'</b></div>'
 }
 put('odd','XOR = '+parity(a,j))
 el('repair').innerHTML=''
 for(let i=0;i<64;i++){
  const b=document.createElement('button')
  b.textContent=i;b.className=(parity(a,i)?'edge ':'')+(i===j?'active':'');b.title='Inspect bit '+i
  b.onclick=()=>{el('column').value=i;witness()};el('repair').appendChild(b)
 }
}
function init(){
 el('key').oninput=el('cmd').onchange=el('fault').onchange=preview
 document.querySelectorAll('[data-pair]').forEach(b=>b.onclick=()=>{el('fault').checked=false;select(...b.dataset.pair.split(','))})
 el('rot').onchange=update
 el('custom').onclick=()=>{el('rot').value='manual';update()}
 el('time').oninput=frame
 el('plus').onclick=()=>{el('time').stepUp();frame()}
 el('minus').onclick=()=>{el('time').stepDown();frame()}
 el('action').onchange=el('column').oninput=witness
 select(5,0);update();witness()
}
if(typeof document!=='undefined')init()
