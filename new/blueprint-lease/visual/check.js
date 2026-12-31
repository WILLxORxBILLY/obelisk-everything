
function eq(a,b){test(JSON.stringify(a)===JSON.stringify(b),JSON.stringify({a,b}))}
for(let r of [6,8]){
 for(let i=0;i<1<<r;i++) {
    let z=lift(r,i)
    eq(ret(r,z),i)
    eq(apply(gram[r],z)&msk(r),i)
    for(let j=0;j<1<<r;j++)eq(b(r,j,z),b(r,lift(r,j),i))
 }
 for(let u of [false,true]){
   for(let fault of Object.keys(faults)){
    let a=capture(r,u,fault)
    eq(a.ok,['valid','permutation','move','bypass'].includes(fault))
    if(fault==='wrap')eq(a.mod,true)
   }
   let f=origin(r,u)
   eq([f.S,f.C,f.hit],(r===6?[[59,58,1],[59,48,0]]:[[118,100,1],[118,109,0]])[+u])
   for(let i=0;i<1<<r;i++){
     let a=compute(r,u,[i,msk(r),51])
     eq(a.value,i);eq(a.packet,[1,dot(i,51)])
   }
 }
}
for(let [i,x,y,z,h,s,p] of phases){
 eq([i,x],phases[i].slice(0,2))
 eq([x,aux(x),dot(x,51),x&1,+(z===0)],[y&63,z,h,s,p])
}
let xs=phases.map(row=>row[1])
eq(entropyData(xs,defaults().keep,false,0).sums.slice(0,5),[0,0,0,0,-12])
eq(entropyData(xs,0,true,0).counts,[[228,256],[28,0]])
let hist=seq(5).map(()=>0)
let census=seq(16).map(i=>entropyData(xs,1<<i,false,0).sums)
for(let mask=1;mask<32768;mask++){
  for(let j=0;j<5;j++){
    if(sum(seq(16).map(i=>bit(mask,i)*census[i][j])))break
    hist[j]++
  }
}
eq(hist,[528,38,1,1,0])
for(let budget=0;budget<=8;budget++)for(let breakAt=0;breakAt<=8;breakAt++)for(let fresh of [true,false]){
 let rows=lifetime({...defaults(),budget,breakAt,fresh})
 eq(rows.filter(t=>t.ok).length,Math.min(fresh?3:8,budget,breakAt?breakAt-1:8))
}
let turns=bill('stagger','turns','matched').map(x=>x.overall)
eq(turns.slice(0,3),[91920,146387,8*(72+12*6)+6*(80+12*8)])
eq(bill('stagger','sites','matched')[2].overall,96)
for(let metric of Object.keys(metrics))for(let c of ['matched','6','8'])for(let s of ['stagger','parallel','serial'])for(let row of bill(s,metric,c))test(Number.isSafeInteger(row.overall))
console.log('Two charts, four frames, all phase rows, 32767 tag splits, 162 lifetime tests and matched turn totals verified')

