const check=require('node:assert/strict')
for(let dimension of [6,8])for(let rev of [false,true]){
  const {pairs,loop,r}=origin({...state(),dimension,rev})
  check.deepEqual(loop,dimension===8?[7,39,103,71,7]:[7,39,55,23,7])
  check.equal(r,dimension===8?4:6)
  check.deepEqual(pairs.map(a=>[a.rank,digits(a.m)]),[[3,'1001'],[4,'0011'],[4,'1111'],[4,'0000'],[4,'0000']].slice(0,pairs.length))
  for(let x of pairs)check.deepEqual(x.int,[1,1])
  check.deepEqual(pairs[2].actors,pairs[3].actors)
}
let census=[0,0,0]
for(let m=0;m<16;m++)for(let signs=0;signs<16;signs++){
 const {uv,vu,k}=classes({m,signs})
 const same=uv.every((s,i)=>s===vu[i]),opposite=uv.every((s,i)=>s!==vu[i])
 check.equal(k,same?'Silent':opposite?'Graded':'Mixed')
 census[+same+2*(+opposite)]++
}
check.deepEqual(census,[224,16,16])
function strings(n){return Array.from({length:(2<<n)-1},(_,i)=>(i+1).toString(2).slice(1).replaceAll('0','U').replaceAll('1','V'))}
function direct(word,c,cut=0,g=0){
 let sign=0;
 for(let i=0;i<word.length;i++){
   if(i>=cut)sign^=bit(g,word[i]==='U'?0:1)
   for(let j=i+1;j<word.length;j++)if(word[i]==='V'&&word[j]==='U')sign^=c
 }
 return sign
}
let checked=0
for(let c of [0,1]){
 const seen=new Set()
 for(let a of strings(8)){
   const h=effect(a,c)
   check.equal(h.z,direct(a,c))
   check.equal(effect(a+[...a].reverse().join(''),c).id,0)
   seen.add(h.id)
 }
 check.equal(seen.size,c?8:4)
 for(let a of strings(4))for(let b of strings(4)){
   if(effect(a,c).p!==effect(b,c).p)continue
   for(let cut=0;cut<=Math.max(a.length,b.length);cut++)for(let flip=0;flip<4;flip++)for(let fix=0;fix<5;fix++){
     const {actual,fixed}=lease({c,a,b,flip,cut,fix}), expected=g=>direct(a,c,cut,g)^direct(b,c,cut,g)
     const observed=g=>[0,g%2,g>>1,g,(g%2)^(g>>1)][fix]
     let cert=true
     for(let g=0;g<4;g++)if(observed(g)===observed(flip)&&expected(g)!==expected(flip))cert=false
     check.equal(actual,expected(flip));check.equal(fixed,cert);checked++
   }
 }
}
for(let scenario in situations)for(let quota=0;quota<=5;quota++)for(let live of [true,false])for(let step=1;step<=5;step++){
 let h=history({scenario,quota,live,step})
 check.equal(h.filter(t=>t.ok).length,Math.min(quota,scenario==='revoked'||live&&['copy','stop'].includes(scenario)?step-1:5))
 check.ok(h.every((r,j)=>!j||h[j-1].ok||!r.ok))
 if(scenario==='new')check.deepEqual(h.map(t=>t.ans),history({scenario:'stable',quota,live,step}).map(t=>t.ans))
}
for(let r of [6,8])for(let metric in metrics){
 const {values,rows}=prices({r,metric})
 check.ok(values.every(Number.isSafeInteger))
 check.ok(rows.every(row=>row.calls===4&&row.word==='UVUV'&&row.sites===r*row.captures))
}
console.log('Both ranks, 256 signed cross cases, 1022 words and inverse, '+checked+' sign decisions, 300 leases and 12 program prices verified')
