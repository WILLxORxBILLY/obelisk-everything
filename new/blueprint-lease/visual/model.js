'use strict'
const seq=n=>Array.from({length:n},(_,i)=>i), bit=(x,i)=>x>>i&1
const sum=xs=>xs.reduce((a,b)=>a+b,0), xor=xs=>xs.reduce((a,b)=>a^b,0)
const bits=(n,x)=>seq(n).map(i=>bit(x,i)), fmt=n=>n.toLocaleString('en-US')
const weight=x=>{let k=0;while(x){k++;x&=x-1}return k}
const apply=(m,x)=>xor(m.filter((_,i)=>bit(x,i))), dot=(x,y)=>weight(x&y)%2
const test=(ok,s='identity failed')=>{if(!ok)throw Error(s)}

const actors={6:[140,538,553,708,884],8:[23,142,178,212]}
const gram={6:[36,20,11,4,2,1,128,64,512,256],8:[22,41,73,134,97,146,148,104]}
const msk=r=>(1<<r)-1
const frame=(r,u)=>seq(r).map(i=>u&&i<4?[14,13,11,7][i]:1<<i)
const b=(r,a,v)=>dot(apply(gram[r],a),v)
const t=(r,a,v)=>v^(a*b(r,a,v))
const walk=(r,x,rev=false)=>{
 let a=actors[r].slice()
 if(rev)a.reverse()
 return [x,...a.map(v=>x=t(r,v,x))]
}
const lift=(r,x)=>walk(r,x).at(-1), ret=(r,x)=>walk(r,x,true).at(-1)
const aux=x=>lift(6,x)>>6
const origin=(r,u)=>{
 let v=frame(r,u),S=xor(v.map(w=>t(r,w,7)^7)),C=xor(v.map(w=>t(r,t(r,w,7)^7,39)^39))
 return {S,C,hit:b(r,S,C)}
}
const faults={valid:'Complete visit',swap:'Swapped routes',skip:'Missing last',miss:'Missed first tap',extra:'Two extra visits',duplicate:'Duplicate first for last',permutation:'Reverse order',wrap:'Four extras',clone:'Clone at first site',move:'Clone plus moved tap',bypass:'Two hidden extras',damaged:'Corrupt one value',stall:'No END'}
function capture(r,u,fault){
 let actor=frame(r,u), letters=seq(r), violation=['move','bypass'].includes(fault)
 if(fault==='skip')letters.pop()
 if(fault==='permutation')letters.reverse()
 if(fault==='duplicate')letters[r-1]=0
 if(fault==='extra'||fault==='wrap')letters.push(...seq(fault==='extra'?2:4).map(()=>0))
 if(fault==='damaged')actor[0]^=1
 // Event targets in V + pairs. Original tap reads e_j of the change.
 let w=gram[r].length,start=seq(r).map(i=>1<<(w+2*i+1)),target=start.slice(),visits=0,dead=false,parity=0,words=seq(r).map(()=>0)
 const a=i=>actor[i]|(1<<(w+2*i))
 const turn=(i,s)=>s^(a(i)*(b(r,actor[i],s&msk(r))^bit(s,w+2*i+1)))
 let rows=letters.map((ask,k)=>{
   let site=fault==='swap'&&k<2?1-k:ask
   let diverted=k===0&&['move','clone'].includes(fault)
   let before=diverted?start[site]:target[site]
   let during=k===0&&fault==='miss'?before:turn(site,before)
   if(!diverted||fault==='move')target[site]=during
   let change=(diverted&&fault==='clone'||site!==ask)?0:during^before
   let tag=bit(change,w+2*site), good=site===ask&&tag, repeat=bit(visits,ask)
   if(!good||repeat)dead=true
   if(good){visits|=1<<ask;parity^=1<<ask;words[ask]^=change&msk(r)}
   return {ask,site,tag,good,repeat,dead,word:change&msk(r),diverted,before,during}
 })
 words=target.map((t,i)=>(t^start[i])&msk(r))
 let gramOK=words.every((a,i)=>words.every((w,j)=>dot(a,w)===+(i===j)))
 let end=fault!=='stall',count=rows.length,extra=fault==='bypass'?2:0,mod=parity===msk(r)&&count%4===r%4
 let sticky=!dead&&visits===msk(r),ok=sticky&&gramOK&&end
 for(let s of [...rows].reverse())if((!s.diverted||fault==='move')&&s.before!==s.during)target[s.site]=turn(s.site,target[s.site])
 test(start.every((x,i)=>target[i]===x))
 return {rows,actor,words,count,extra,gramOK,dead,sticky,mod,ok,violation,end,visits,parity}
}


function compute(r,u,q,damage=false){
 let a=frame(r,u),lifted=q.map(x=>lift(r,x)),back=lifted.map((x,i)=>ret(r,damage&&!i?x&msk(r):x))
 let lanes=a.map(v=>{
   let bits=lifted.map(x=>b(r,v,x))
   return {v,bits,p:bits[0]&bits[1],answer:bits[0]&bits[1]&bits[2]}
 })
 let value=xor(lanes.map(l=>l.p*l.v)),raw=xor(lanes.map(l=>l.answer)),ok=back.every((x,i)=>x===q[i])
 test(dot(value,q[2])===raw)
 return {a,lifted,lanes,value,raw,back,ok,packet:ok?[1,raw]:[0,0]}
}
function lifetime({r,u,q,budget,fresh,changed,breakAt}){
 let closed=false,remaining=budget
 return seq(8).map(i=>{
    let f=changed&&i>=3?!u:u, held=fresh?f:u, candidate=compute(r,held,q),live=compute(r,f,q),valid=!closed&&remaining>0
    let fault=valid&&(i+1===breakAt||fresh&&f!==u)
    let ok=valid&&!fault
    let reason=closed?'Terminal':!remaining?'Expired':fault?fresh&&f!==u?'Changed':'Failed check':'Delivered'
    if(valid)remaining--
    closed=!ok
    return {i,contacts:valid&&fresh?r:0,answer:ok?candidate.raw:null,reference:live.raw,remaining,reason,fault,ok}
 })
}
function entropyData(xs,keep,damaged,lag){
 let release=xs.map(x=>damaged?+(aux(x)===0):bit(keep,aux(x)))
 let counts=[0,1].map(a=>[0,1].map(s=>sum(xs.map((_,i)=>+(release[i]===a&&dot(xs[(i+lag)%xs.length],51)===s)))))
 let signed=j=>sum(xs.map((_,i)=>release[i]*(1-2*dot(xs[(i+j)%xs.length],51))))
 let sums=seq(16).map(signed)
 return {counts,sums,release}
}
const defaults=()=>({r:6,u:true,q:[21,4,8],fault:'valid',damage:false,step:5,changed:true,budget:5,fresh:false,breakAt:0,keep:1+32+2048+16384,lag:4,refusal:false,metric:'turns',choice:'matched',schedule:'stagger',scale:16})

