'use strict'
const seq=n=>Array.from({length:n},(_,i)=>i), bit=(x,i)=>x>>i&1
const sum=xs=>xs.reduce((a,b)=>a+b,0), xor=xs=>xs.reduce((a,b)=>a^b,0)
const bits=(n,x)=>seq(n).map(i=>bit(x,i)), fmt=n=>n.toLocaleString('en-US')
const weight=x=>{let k=0;while(x){k++;x&=x-1}return k}
const apply=(m,x)=>xor(m.filter((_,i)=>bit(x,i))), dot=(x,y)=>weight(x&y)%2
const test=(ok,s='identity failed')=>{if(!ok)throw Error(s)}
function rank(columns){
 let pivots={}
 for(let a of columns)while(a){
   let i=31-Math.clz32(a)
   if(!pivots[i]){pivots[i]=a;break}
   a^=pivots[i]
 }
 return Object.keys(pivots).length
}
const map6=[36,20,11,4,2,1], map8=[22,41,73,134,97,146,148,104]
const lifted=[96,80,136,308,522,521,68,131,304,651]
const actorLists={paper:[512,832,192,73,125,948,3,515,26,164,1,236,97],seven:[759,319,884,832,704,97,82],five:[140,538,553,708,884],eight:[23,142,178,212],best7:[1020,756,97,836,790,268,880],alt8:[43,77,113,232]}
const model=(name,actors)=>{
 let r=['eight','alt8'].includes(name)?8:6,n=r===6?10:8,R=(1<<r)-1,A=r===6?[...map6,128,64,512,256]:map8
 const pair=(a,b)=>dot(apply(A,a),b), turn=(a,v)=>v^(a*pair(a,v))
 const fwd=v=>actors.reduce((p,a)=>turn(a,p),v)
 const rev=v=>actors.reduceRight((p,a)=>turn(a,p),v)
 const D=v=>apply(r===6?[32,16,8,52,10,9]:map8,v)
 const aux=v=>fwd(v)>>r
 const axis=seq(r).map(i=>1<<i)
 const matrix=h=>axis.map(v=>sum(axis.map((w,i)=>h(v,w)<<i)))
 const initial=matrix(pair), carried=matrix((v,w)=>pair(D(v),D(w)))
 const defect=carried.map((v,i)=>v^initial[i])
 const images=seq(1<<r).map(v=>fwd(v)), restored=images.map(v=>rev(v&R))
 const correct=sum(restored.map((v,i)=>+(v===i)))
 function track(x,discard=false){
    let y=x
    const step=actor=>{
       const h=pair(actor,y)
       y=turn(actor,y)
       return {v:y,actor,h}
    }
    let path=[{v:x,actor:null,h:null},...actors.map(step)]
    if(discard)y&=R
    let cut=y
    path.push(...[...actors].reverse().map(step))
    return {path,cut,discard}
 }
 return {name,r,n,R,A,axis,actors,turn,fwd,rev,D,aux,pair,initial,carried,defect,correct,track}
}
const programs=Object.fromEntries(Object.entries(actorLists).map(([name,list])=>[name,model(name,list)]))
const atoms=(r,u)=>[...(u?[14,13,11,7]:[1,2,4,8]),...seq(r-4).map(i=>16<<i)]

function echo(m,u,X,Y,Z,flat=false){
 let {r,R,D,fwd,rev,pair,turn}=m
 let inputs=[X,Y,Z], states=inputs.map(fwd), [x,y,z]=states.map((v,i)=>flat&&i===0?v&R:v)
 const pulses=r===6?[D(R)]:[3,252]
 function pass(w,W){
   let lanes=(Array.isArray(u)?u:atoms(r,u)).map(a=>{
     let v=a,b=w
     for(let p of pulses)v=turn(p,v)
     let changed=v
     for(let p of [...pulses].reverse())v=turn(p,v)
     test(v===a&&v!==changed,'pulse')
     let h=[v,x,v,v,x,v].map(t=>b=turn(t,b)),d=h[1]^h[2]
     test(w===h.at(-1)&&d<=R,'return')
     return {a,changed,h,d,v}
   })
   let raw=xor(lanes.map(l=>l.d)),fix=W^X*pair(x,w),q=raw^fix
   test(q===xor(lanes.map(l=>l.v*dot(X,l.v)*dot(W,l.v))),'decoded value')
   return {lanes,raw,fix,q}
 }
 const first=pass(y,Y), feedback=fwd(first.q)
 const second=pass(feedback,first.q)
 test(second.q===first.q&&pass(x,X).q===X&&rev(feedback)===first.q)
 test(states.every((v,i)=>rev(v)===inputs[i]))
 return {x,y,z,inputs,states,pulses,first,feedback,second,out:pair(first.q,z)}
}

