# Exact unlabelled rollback: convert the continuation quotient to a reversible controller
2027-01-01 UTC. Joint follow-up to [85-state source-labelled monitor](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9a652b98542d64ab4f6da00224f9d3893a2ee053/new/joint-acquisition-frontier/FORCED-CONTINUATION-MONITOR-20270101.md), [Origin 71–73](https://github.com/WILLxORxBILLY/obelisk-everything/blob/903b2aaf61d9b33f5c8a7ea1db4a243c593c6c6c/new/relational-origin/SUCCESSION.md), [Entropy orbit](https://github.com/WILLxORxBILLY/obelisk-everything/blob/codex/entropy-geometric-frontier-20261228-5d1b7f0/new/entropy-geometric-frontier-20261228/service/Orbit.md).

The 85-state monitor has per-actual-action injectivity. That is not a globally invertible machine unless the actual action label survives. The next exact result removes that *inverse-side* input, accounting for the missing record.

## General constructive theorem
Let Q be the deterministic finite residual quotient of the prefix graph of a fixed-length finite admissible language, preserving visible grade and required terminal answers. Assign every state its depth, determined by the residual suffix length. Let N(q) count distinct prefixes reaching q. The initial N=1; for any later state
```
N(q) = sum over incoming labelled edges e=(p,a,q) of N(p).
```
Zero paths are not feasible. Assign the incoming edges of each q a fixed order and disjoint integer intervals [o_e,o_e+N(p)) whose union is [0,N(q)). Represent the actual prefix by (q,j), with j an integer in [0,N(q)). At a real admitted action a into q', set
```
(q,j,a) -> (q',o_(q,a,q')+j).
```
This is a bijection between reachable decorated source-action pairs and noninitial decorated states. Inverse: find the unique interval containing the returned index, retrieve its predecessor **and actual label**, subtract its offset. No supplied reverse action, external clock or whole history tape. This is a fixed lookup-table carrier; the label is still supplied at real forward transfer. A fabricated label would defeat the physical contract. Relative source binding and actual protected writes remain the Origin requirement.

Lower bound: if the controller must recover every distinct actual prefix by unlabelled inversion, two prefixes in the same q cannot share its retained index. Therefore N(q) states in its fibre are necessary for any such representation. The algorithm attains them all, and the maximum N gives the sharp fixed additional alphabet. The index is an online, incremental rank, not an offline ranking of the completed word. No probability is involved. It is a general finite-DAG path enumerative code; the distinct contribution here is the exact jointly derived Obelisk controller, not a claim this general coding idea is new.

## Exact original-eight gate specialization
Build the 44 histories from actual current alternating B comparisons; strict subset has 16 and displayed pair has 2. Use the signed residual quotient, so the terminal state already includes the faithful formal sign.

| Family | Signed quotient states | Terminal multiplicities (+,−) | Largest inverse-index alphabet | Additional fixed bits at peak |
|---|---:|---:|---:|---:|
| Two | 13 | 1,1 | 1 | 0 |
| Strict 16 | 33 | 8,8 | 8 | 3 |
| Broad 44 | 85 | 28,16 | 28 | 5 |

The broad quotient has two three-way incoming merges, so a local fixed reverse-edge label would need up to two bits on that edge; retaining one separately packed index never needs more than five bits, whereas per-edge rounded binary codes accumulate six on some routes. Joint coding of grade, quotient, and index requires max 59 mutually distinct state distinctions on one grade (six additional bits), not four plus five: the latter counts independent fixed fields and overcharges peak occupancy. The full decorated state count is the prefix count, 231. No independent free register is asserted. The terminal quotient and index give the 44 possible histories; if one retains only sign then the lost information cannot be recreated by clean reversal.

With m successive independent 44-history requests, if their formal sign vector is retained and every actual word must later be recovered, worst-case conditional record is 28^m (all positive), hence ceil(m log2 28) bits, attained by sequential mixed-radix packing using the known terminal sign of each completed block to choose radix 28 or 16. If no sign vector is retained, 44^m alternatives require ceil(m log2 44). The finite single-block inverse index can be reused; the output record cannot be erased for free. These are exact combinatorial capacities under the same actual-label contract, not claims about the rate of a physical source or physical signed comparison.

## Connection to entropy and game theory
Entropy's Orbit result independently establishes that a finite reversible transducer on equal input/output alphabets, without output side information, can universally reshape positive rational empirical frequencies only by permutation. Its reversible smoothing construction exports an edit bit. The rollback index plays the analogous role here: legal compression may be done inside the device, but actual history that is erased from the visible state must either return from the outside or be retained in its fibre. The exact rank intervals are a constructive resource ledger for information loss on the declared service, and a direct adversarial indistinguishability lower bound. F09 supplies the sign-defect read on a coarser quotient; it does not supply the missing record. An actual event with no payload change (E) still changes the residual state and participates in the reverse code; if the event is omitted, a value-only verifier cannot establish that the actual label was delivered. This is the precise seam between occurrence, force, signed algebra, information and executable reversal.

## Replay
Run the following JS in Node. It independently builds the language, reconstructs the exact signed quotient, verifies all interval sizes against prefix multiplicities, and forward-ranks and unlabelled-reverses every one of the 319 prefixes across the three families. All intervals are exhausted without collisions.
```js
const H=[36,96,67,99,100],rows=[22,41,73,134,97,146,148,104];
const par=x=>{let n=0;while(x){x&=x-1;n^=1}return n},B=(x,y)=>rows.reduce((z,r,k)=>z^(((x>>k)&1)*par(r&y)),0),check=(x,m)=>{if(!x)throw Error(m)};
const words=[];function walk(x,w,ct,s){if(w.length===4&&B(x,H[4]))return;if(w.length===8){check(x===128,"return");words.push({w:w.slice(0,4).join("")+"4"+w.slice(4).join(""),s});return}for(let a=0;a<4;a++)if(ct[a]<2&&B(x,H[a])){let d=ct.slice();d[a]++;walk(x^H[a],[...w,a],d,s^w.filter(i=>i>a).length%2)}}walk(128,[],[0,0,0,0],0);
for(const [name,ws] of Object.entries({two:words.filter(({w})=>w==="012343012"||w==="012343210"),strict:words.filter(({w})=>new Set(w.slice(0,4)).size===4),broad:words})){
const P=new Map();for(let {w,s} of ws)for(let k=0;k<=w.length;k++){let u=w.slice(0,k);if(!P.has(u))P.set(u,[]);P.get(u).push([w.slice(k),s])}
const Q=new Map(),pQ=new Map();for(let [u,ls] of P){const g=[...u].reduce((q,a)=>q^(a==="4"?0:H[+a]),128),key=JSON.stringify([g,ls.sort((a,b)=>JSON.stringify(a).localeCompare(JSON.stringify(b)))]);if(!Q.has(key))Q.set(key,{id:Q.size,depth:u.length,g,future:ls,next:{},prev:{},n:0,off:{},prefixes:[]});const q=Q.get(key);q.prefixes.push(u);pQ.set(u,q)}
const states=[...Q.values()];for(let [u,q] of pQ)for(let a of "01234")if(pQ.has(u+a)){const v=pQ.get(u+a);check(!(a in v.prev)||v.prev[a]===q.id,"per-label inverse");q.next[a]=v.id;v.prev[a]=q.id}
for(let q of states.slice().sort((a,b)=>a.depth-b.depth)){let off=0;for(let [a,k] of Object.entries(q.prev).sort()){q.off[a]=off;off+=states[k].n}q.n=q.depth?off:1;check(q.n===q.prefixes.length,"multiplicity")}
const visit=states.map(()=>new Set());for(const [u,expected] of pQ){let q=states[0],i=0;for(let a of u){const v=states[q.next[a]];i+=v.off[a];q=v}check(q===expected&&i<q.n,"forward");check(!visit[q.id].has(i),"collision");visit[q.id].add(i);
let back="";while(q.depth){let entry=Object.entries(q.prev).find(([a,j])=>q.off[a]<=i&&i<q.off[a]+states[j].n);check(entry,"inverse partition");let [a,j]=entry;back=a+back;i-=q.off[a];q=states[j]}check(i===0&&back===u,"exact reverse")}
check(visit.every((v,i)=>v.size===states[i].n),"exhaustive");
console.log(name,JSON.stringify({prefixes:P.size,states:states.length,peak:Math.max(...states.map(q=>q.n)),terminal:states.filter(q=>q.depth===9).map(q=>[q.future[0][1],q.n]),maxIn:Math.max(...states.map(q=>Object.keys(q.prev).length))}));
}

```
