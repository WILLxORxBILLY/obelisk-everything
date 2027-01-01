const A=require('node:assert/strict')
A.deepEqual(windows.map(row=>row.map(g=>g.errors)),[[96,230,94],[87,166,0],[0,0,0],[0,0,0]])
A.deepEqual(windows.map(row=>row.map(g=>g.count)),[[16,16,128],[176,237,512],[390,499,512],[512,512,512]])
A.equal(new Set(phaseKeys).size,512)
A.equal(absoluteMinimum('count',512),39)
A.equal(absoluteMinimum('errors',0),13)
A.equal(absoluteMinimum('loss',0),39)
A.equal(sync[11].errors,2)
A.equal(sync[37].loss,2)
A.equal(sync[37].keys[1],sync[37].keys[41])
A.deepEqual(candidates(1,41,2).both,[151])
A.notEqual(h(1),h(151))
const span=m=>range(16).map(n=>m.reduce((s,k,t)=>(n>>t&1)?s^k:s,0))
A.deepEqual(span(six).filter(k=>span(eight).includes(k)).sort(),[0,57])
let stats={plausible:0,bad:0,flips:0}
for(const i of all){
 A.equal(samples[i][0],samples[i][1]&63)
 A.equal(common(0,i),f(i,57))
 A.equal(common(1,i),f(i,57))
 const {a,b,joint}=answer(i,i)
 for(const row of [a,b,joint]) A.equal(toBit(row),h(i))
 for(const j of all){
   const bad=toBit(answer(i,j).joint)^h(i)
   if(bad!==(f(i,73)^f(j,73)))throw Error('wrong correction')
   stats.flips+=bad
   if(candidates(i,j,2).both.length){stats.plausible++;stats.bad+=bad}
 }
}
A.deepEqual(stats,census)
A.deepEqual(census,{plausible:4963,bad:1449,flips:131072})
console.log('512 starts, 262144 ordered pairs, 4963 legal-looking records, 1449 legal-looking errors')
console.log('Common mask 57 alone determines h after 13 and the phase index and mask 73 after 39')
