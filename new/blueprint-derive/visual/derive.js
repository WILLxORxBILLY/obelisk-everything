// Consume only this run's ordered bank, closure rounds and placement.
const {rows:R,rounds:W,axes:H,form:F}=bank
const alphabet='ABCDE', nums=n=>Array.from({length:n},(_,k)=>k), A=nums(5), ix=nums(R.length)
const id=h=>R.findIndex(r=>r.h===h), word=i=>R[i].h||'ε', G=[...new Set(R.map(r=>r.g))].sort((x,y)=>x-y)
const counts=xs=>new Set(xs).size, byG=Object.fromEntries(G.map(g=>[g,ix.filter(i=>R[i].g===g)]))
const bit=(m,k)=>m>>k&1, wt=m=>m?bit(m,0)+wt(m>>1):0
const guard=(g,a)=>F.reduce((s,v,k)=>s^(bit(g,k)*(wt(v&H[a])%2)),0)
const menu=i=>A.filter(a=>R[i].next[a]>=0), initials=menu(0)
const term=ix.filter(i=>R[i].p!==null)
function classes(values){
  const seen=new Map()
  return values.map(x=>{let k=JSON.stringify(x);if(!seen.has(k))seen.set(k,seen.size);return seen.get(k)})
}
const nextLayer=v=>classes(R.map((r,i)=>[v[i],...r.next.map(j=>v[j]??-1)]))
function stable(v){
 const rounds=[v]
 for(;;){const n=nextLayer(v);if(counts(n)===counts(v))return rounds;rounds.push(v=n)}
}
const legal=stable(R.map(r=>0)), thin=stable(classes(R.map(r=>r.p)))
const legalID=legal.at(-1)
const parity=i=>{
 let s=0,h=R[i].h.replace('E','')
 for(let u=0;u<h.length;u++)for(let v=u+1;v<h.length;v++)s^=+(h[u]>h[v])
 return s
}
const freq=a=>a.reduce((o,k)=>(o[k]=(o[k]??0)+1,o),{})
const twins=a=>Object.values(freq(a)).reduce((z,n)=>z+n*(n-1)/2,0)
const pairs=ix.flatMap(j=>ix.slice(0,j).filter(i=>R[i].g===R[j].g).map(i=>[i,j]))
function view(i){
 if(i<0)return 'denied'
 return R[i].g+' / '+(R[i].p===null?'open':R[i].p?'−':'+')
}
function step(i,a){return i<0?-1:R[i].next[a]}
// Paired breadth-first search gives a shortest distinction or exhausts all pairs.
function separate(i,j){
 const todo=[[i,j,'']],seen=new Set()
 for(const [l,r,s] of todo){
  if(view(l)!==view(r))return s
  const sig=l+'|'+r
  if(l===r||seen.has(sig))continue
  seen.add(sig)
  for(const a of A)todo.push([step(l,a),step(r,a),s+alphabet[a]])
 }
 return null
}
const horizon=pairs.map(([i,j])=>W.findIndex(v=>v[i]!==v[j]))
const splitAt=k=>pairs[horizon.indexOf(k)]
const deep=splitAt(W.length-1)
const maskDiff=(i,j)=>nums(9).reduce((m,k)=>m+((R[i].h[k]!==R[j].h[k])<<k),0)
const requirements=[([i,j])=>R[i].q!==R[j].q,()=>true,([i,j])=>legalID[i]!==legalID[j]].map(test=>{
 const all=pairs.filter(test).map(([i,j])=>({i,j,m:maskDiff(i,j)}))
 const masks=Array.from(new Set(all.map(x=>x.m)))
 const prime=masks.filter(m=>!masks.some(n=>m!==n&&(m&n)===n))
 const sufficient=nums(512).filter(m=>prime.every(z=>m&z))
 const best=Math.min(...sufficient.map(wt))
 return {all,prime,sufficient,best,opts:sufficient.filter(m=>wt(m)===best)}
})
const pinned=nums(9).filter(k=>requirements[0].prime.includes(1<<k))
const free=nums(9).filter(k=>!pinned.includes(k))
// A table of incoming edges is reconstructed from the quotient, not from a reverse-label log.
const Q=new Map()
for(const [i,r] of R.entries()){
 if(!Q.has(r.q))Q.set(r.q,{q:r.q,g:r.g,n:0,base:r.c-r.j,pred:[],next:r.next.map(k=>k<0?-1:R[k].q)})
 Q.get(r.q).n++
}
const states=Array.from(Q.values())
for(const q of states)for(const a of A){
 const d=Q.get(q.next[a]);if(d)d.pred.push({src:q.q,a,n:q.n})
}
for(const d of states){
 let offset=0
 for(const e of d.pred.sort((x,y)=>x.a-y.a)){e.off=offset;offset+=e.n}
}
const byGrade=g=>states.filter(s=>s.g===g).sort((a,b)=>a.base-b.base)
function decode(g,c){
 const q=byGrade(g).find(s=>s.base<=c&&c<s.base+s.n)
 if(!q)return null
 const j=c-q.base,e=q.pred.find(x=>x.off<=j&&j<x.off+x.n)
 return {q,j,e}
}
function pop(g,c){
 const d=decode(g,c)
 if(!d||!d.e)return null
 const {j,e}=d, p=Q.get(e.src)
 return [p.g,p.base+j-e.off,e.a]
}
function push(g,c,a){
 const d=decode(g,c)
 if(!d)return null
 const t=Q.get(d.q.next[a]);if(!t)return null
 const e=t.pred.find(v=>v.a===a&&v.src===d.q.q)
 return [t.g,t.base+e.off+d.j,a]
}
const rowid=(g,c)=>R.findIndex(r=>r.g===g&&r.c===c)
const key=i=>[R[i].g,R[i].c]
const root=key(0), g0=R[0].g, unfinished=byG[g0].filter(i=>R[i].p===null)
const prices=G.map(g=>[byGrade(g).length,byG[g].length,byG[g].length+byG[g].filter(i=>R[i].p!==null).length])
const faults=(i,u)=>[u^R[i].p,u]
const termOrder=term.slice().sort((i,j)=>R[i].c-R[j].c)
const pack=(i,u)=>R[i].c|(u<<6)
const roleCard=i=>menu(i).length
const roles=nums(4).map(k=>[ix.filter(i=>roleCard(i)===k).length,states.filter(s=>s.next.filter(v=>v>=0).length===k).length])
const labels=i=>menu(i).map(a=>alphabet[a]).join(' ')||'closed'
const defaults=tab=>({tab,left:deep[0],right:deep[1],probe:requirements[0].opts[0],target:0,horizon:W.length-1,
  sign:deep[0],live:key(id('ABCDEDABC')),event:'Ready to pop',open:0,fault:id('ABCDEDABC'),u:1,roster:'E',circuit:false,slots:false,context:id('A'),f:1,g:3,r:1,timing:7,layout,mode:0})


const {cfg,inst}=bank,layout=inst.layouts.findIndex(v=>String(v)===String(H))
const pos=(x,y)=>F.reduce((s,v,k)=>s^(bit(x,k)*(wt(v&y)%2)),0)
function access(seq,adaptive=false){
 let ids=nums(inst.layouts.length),node=inst.adaptive,chain=[]
 for(const test of inst.calibration){
  if(adaptive&&!Array.isArray(node))break
  const [a,p]=adaptive?node:test,z=pos(inst.layouts[seq][a],p)
  ids=ids.filter(i=>pos(inst.layouts[i][a],p)===z)
  chain.push({a,p,z,ids})
  if(adaptive)node=node[2+z]
 }
 return chain
}
function install(tag){
 const v=cfg.roots[tag].slice(),trace=[{v:v.slice(),f:'Original eight'}]
 const add=f=>trace.push({v:v.slice(),f})
 v.push(v[0]^v[1]);add('Positive birth at 8 from slots 0 and 1')
 v[8]^=v[6];add('Silent write at 8 by held slot 6')
 for(const [a,x] of inst.paths[tag].path){
  v[x]^=v[a];add('Turn   '+a+' → '+x+'    ·    slot '+x+' now holds '+v[x])
 }
 return trace
}
const order=[7,0,1,2,3,4,5,6]


// Contexts for reuse of a whole factor. Generated from words, with no imported action table.
const factors=[...new Set(cfg.cases.flatMap(h=>nums(h.length+1).flatMap(k=>nums(k+1).map(s=>h.slice(s,k)))))].sort()
const address=new Map(R.map((r,i)=>[r.h,i]))
const readPrefix=s=>address.get(s)??-1
const acts=factors.map(h=>R.map(r=>readPrefix(r.h+h)))
acts.push(R.map(()=>-1)) // append an impossible factor
const transform=classifier=>classes(acts.map(tr=>tr.map(i=>classifier[i]??-1)))
const laws=[legalID,W.at(-1),ix].map(v=>({starts:counts(v)+1,cols:transform(v)}))
const slots=(l,a,r)=>[l,l+a,l+a+r].map(readPrefix)


// This is the generated 47-output Boolean DAG. The execution branch takes no prefix,
// state ID, predecessor row, or reverse label. Only the ten input bits feed the DAG.
const net=bank.net
function evaluate(g,c){
 const pins=net.probes.map(a=>guard(g,a)),reg=nums(net.w).map(k=>bit(c,k))
 const wires=[0,pos(cfg.roots.E[0],cfg.roots.E[1]),...pins,...reg]
 for(const [op,a,b] of net.nodes)wires.push(op==='other'?wires[a]^wires[b]:wires[a]&wires[b])
 const out=net.roots.map(i=>wires[i])
 const bits=(i,n)=>out.slice(i,i+n).reduce((s,v,k)=>s+(v<<k),0)
 return {pins,reg,wires,out,end:out[0],sign:out[1],offers:A.map(a=>[out[2+7*a],bits(3+7*a,6)]),back:[out[37],bits(38,3),bits(41,6)]}
}
function runCircuit(g,c,issue){
 const z=evaluate(g,c),[ok,a,d]=issue===null?z.back:[z.offers[issue][0],issue,z.offers[issue][1]]
 return ok?[g^(guard(g,a)*H[a]),d,a]:null
}

