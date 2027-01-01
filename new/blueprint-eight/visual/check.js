
const pinned=JSON.parse(require('fs').readFileSync('../pins/eight-to-gate-results-20270101.json'))
requireGate(histories.length===44&&distinct.length===16&&histories.filter(x=>x.sig).length===16,'count')
requireGate(new Set(distinct.map(h=>h.abcd.join(''))).size===16,'four probe code')
requireGate(distinct.every(h=>(h.cuts[0]^h.cuts[1])===h.sig),'two probe theorem')
requireGate(histories.filter(h=>(h.cuts[0]^h.cuts[1])!==h.sig).length===20,'broad probe failures')
for(const p of pinned.runs){
  const r=trace({...defaults(),tag:p.tag,iface:9,history:p.mode?otherRoute:first})
  requireGate(equal(p.final,r.bank.after)&&p.sign===r.rel[1],'peer installation')
  let steps=r.steps.filter(s=>s.kind!=='read'&&s.kind!=='repair')
  requireGate(equal(p.events.map(s=>s.v),steps.map(s=>s.after)),'peer grades')
  for(let [k,s] of steps.entries())if(p.events[k].D)requireGate(equal(dependency(s.after),p.events[k].D),'peer dependence')
}
let count=0
for(let tag of ['E','U'])for(let iface of [9,10])for(let h of histories)for(let fault=0;fault<=8;fault++)for(let fix of [0,1]){
  const r=trace({...defaults(),tag,history:h.w,iface,fault,fix})
  const miss=r.gate[4],b=r.bank.after
  requireGate(rank(b.filter((_,i)=>i!==7))===7&&rank([...b.filter((_,i)=>i!==7),164])===8,'target coloop')
  requireGate(miss.hit===0&&equal(miss.before.after,miss.after)&&equal(miss.before.ph,miss.ph)&&
              equal(miss.before.versions,miss.versions)&&equal(miss.before.graph,miss.graph),'miss changes nothing')
  requireGate(!dot(miss.after[miss.alternate],miss.after[7]),'substitution')
  requireGate(r.cost===(iface===10?24:22)&&r.repairs===(h.sig^+(fault>0))*(fix?6:1)&&r.read===11-iface,'price')
  if(iface===10)requireGate(r.W[0]===164,'ordered witness')
  count++
}
console.log('Independent atlas checks passed · 4 pinned runs, 16/44 fibres, '+count+' combinations of bank, interface, history, sign fault and repair')

