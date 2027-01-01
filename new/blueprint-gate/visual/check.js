// Verify arithmetic for both independently recomputed routes of every layout.
// The expected receipts below are never supplied to the interactive explorer.
const fs=require('fs'),loadPin=f=>JSON.parse(fs.readFileSync('../pins/'+f+'.json','utf8')),
      expected=loadPin('nine-role-gate-results-20270101'),
      pp=loadPin('all-seeds-shortest-replay'),fixed=loadPin('simultaneous-axis-replay').simultaneous,
      full=pp.E.paths.concat(pp.U.paths),counts={}
let flips=0, stale=0, total=0, touched=0
for(let [k,p] of records.entries()){
  for (let reverse of [false,true]){
    let r=trace(p,reverse),w=signedTrace(r)
    total++
    requireGate(equal(r.held,p[3]?fixed[k-270].final:full[k].final),'installed')
    requireGate(equal(mask(r.path[4],r.order),[0,1,0,1,0]),'refusal vector')
    requireGate(r.inversions===(reverse?12:9),'inversions')
    requireGate(w.repair===1-(+reverse),'formal sign')
    requireGate(equal(r.test.map(s=>s.q),[1,1,1,1,0,1,1,1,1]),'acceptance')
    if(p[3]){
      const v=expected.ten.runs[(k-270)*2+(+reverse)]
      requireGate(equal([v.tag,v.h,v.sign,v.grades,v.counts,v.slots,v.success,v.refusals,v.ok],
        [r.tag,r.seed,r.sign,r.path,r.counts,r.slots,r.writes,1,true]),'fixed layouts')
    }else{
      let rec=expected.all.results[k], got=reverse?rec.positive:rec.negative
      requireGate(equal([r.tag,r.seed,r.ops.length],[rec.tag,rec.seed,rec.turns]),'path identity')
      requireGate(equal([r.target,r.held[r.target],r.prep?36:null,r.order,r.sign,r.writes,1,true],
        [got.target,got.initial,got.prep,got.order,got.sign,got.writes,got.refusals,got.ok]),'arbitrary layouts')
      let key=r.tag+'/'+r.writes
      if(!reverse)counts[key]=(counts[key]||0)+1
      if(r.stale.length)touched++
      if(r.test[4].staticBit)flips++
      stale+=r.stale.length
    }
    // Verify each inverse write restores the correct prior state and role.
    for(let i=0;i<r.start;i++){
      const f=r.steps[i],b=r.steps.at(-1-i)
      requireGate(f.i===b.i&&f.j===b.j&&equal(f.before,b.after)&&f.inSign===b.outSign,'setup inverse')
    }
  }
}
requireGate(equal(counts,expected.all.counts)&&equal(stats.preps,['E 191','E 248','E 255']),'census')
requireGate(equal(shifted.map(s=>({z:s.z,detect:s.bits,read:s.read})),expected.ten.shifts),'shifts')
requireGate(stale===4338&&total===560&&shifted.length===16&&stats.events===12756&&stats.steps===13296,'totals')
console.log('Pinned route receipts matched · 540 arbitrary + 20 fixed')
console.log('Mutable graph, live profiles, signed repair and reversal matched for every route')
console.log('540-route ledger ·',stats.steps,'attempts,',stats.events,'writes,',stale,'static mismatches across',touched,'routes')
console.log('False positives on refused E from static pair lookup ·',flips,'of 540')
console.log('All 16 common-shift prefixes matched')
