# Reference integrity: exact fault price and clean-return obstruction
2027-01-01 UTC. Follow-on to [one trusted terminal child](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2f2a5a5c5caa77229c934483508b95004b6443fb/new/joint-acquisition-frontier/ORIGINAL-EIGHT-TERMINAL-WITNESS-20270101.md) and the [original-eight gate](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d49caaaf20aca1e1b27137e36eb16ce3cf09aec3/new/joint-acquisition-frontier/EIGHT-TO-GATE-20270101.md).

## Scoped theorem
Grant genuine positive births with stable version binding, with ordered product at birth and central-sign reads of grade-zero words. At the terminal observation cut the returned target sign relative to its initial value is arbitrary and at most one **non-target** resident signed representative has flipped since all births. No readout error, no collective fault, no unpriced physical sensor. Let X have grade 128. Use distinct held partners 36, 67 and 8 (E) or 11 (U), all of which hit X before the gate and are unchanged by its accepted target turns. Children W_i = X A_i have grades 164, 195 and 136 or 139. The closed product W_i^-1 X' A_i gives r_i = theta XOR epsilon_i, with at most one epsilon_i nonzero.

Three such children are sufficient by majority and necessary even granting all current terminal closed products, within the original nine-role grade bank plus k genuine retained ordered-product births. The old target is a coloop, so the old invariant products are blind to theta. Each new birth adds exactly one independent relation; if births are chained, triangular elimination makes independent child-sign errors the coordinate vectors of the k new relation syndromes. Opposite target signs differ in at most k coordinates. Radius-one binary Hamming balls intersect for k <= 2; the two target signs then have identical complete invariant-product outcomes in allowed worlds. Three separate direct children give distance three. This does not establish a lower bound for independent temporal or non-invariant observations.

If only a single residual flip TOTAL is promised (either target or reference), two children suffice: 11 means target, 00/01/10 mean no target flip. One does not distinguish. Thus 10/11/12 usable roles for the trusted, exclusive single fault, arbitrary target plus one reference fault menus respectively. Separated structural skeletons 24/26/28 actions (22 base plus two actions per child), excluding all signed corrections, reads and the separately authenticated refusal. An action skeleton is not a clean recovery guarantee.

Given an admitted read of a product of two closed relations as one binary observation, two adaptive reads suffice for theta: read r1 XOR r2, then r1 if equal, otherwise r3. One linear read or two fixed linear reads cannot compute majority on all eight attained syndromes: there is a nonzero common kernel translation, and majority has no nonzero translation period. Three fixed individual reads suffice.

## Why recovering theta is not recovering the machine
The installed nine-role E/U banks have one independent H relation (the five grades 36, 67, 96, 99, 100). Call its *change* from the faithful baseline h. The twelve-role bank has rank 8, hence exactly four independent binary relation coordinates (h,r1,r2,r3). The original H baseline sign is fixed for the stipulated ordered product; alternatively retain its known signed comparison explicitly and charge that resource. In the order of coordinates shown, the single-flip syndrome columns are:

| Resident | h | r1 | r2 | r3 |
|---|---:|---:|---:|---:|
| target X | 0 | 1 | 1 | 1 |
| partner 36 | 1 | 1 | 0 | 0 |
| partner 67 | 1 | 0 | 1 | 0 |
| partner 8 / 11 | 0 | 0 | 0 | 1 |
| child 164 | 0 | 1 | 0 | 0 |
| child 195 | 0 | 0 | 1 | 0 |
| child 136 / 139 | 0 | 0 | 0 | 1 |
| each of 96,99,100 | 1 | 0 | 0 | 0 |
| each of other original two roles | 0 | 0 | 0 | 0 |

This yields seven distinct reference-side syndrome classes, including no fault, and fourteen joint classes when theta is arbitrary. Four independent fixed reads identify these classes exactly; fewer than four binary reads cannot identify all fourteen classes, even adaptively in the worst case. But complete invariant access cannot distinguish the third partner from its child; nor any of the three unpaired H roles from each other; nor either remaining original coloop from no fault. For example, hold theta fixed and flip only 8 (E) or flip only its child 136 instead. Their complete invariant syndromes coincide. A common fixed signed correction cannot restore both full states to their respective identical faithful baseline, because correction acts injectively on the signed bank until lawful closure. Even allowing closure of the child after making its relation agree does not guarantee original signed restoration: flipping the wrong member of the indistinguishable pair makes the relation agree but changes the retained original. A further independent trusted observation or restriction is necessary. This is a separation between detecting an error, locating the cause, discharging a witness, and recovering the original signed state.

## Exact minimal replay
Run this plain JS in Node. It checks the actual partner pairings, all 15 nonzero grade-zero relations in each twelve-role layout against the span of the four declared basis vectors, their precise columns, all allowed error words, and the adaptive/fixed observations. It is a finite proof replay, not an assertion of physical sensor realization or minimized interleaved receiver.

```js
const rows=[22,41,73,134,97,146,148,104];
const pop=x=>{let n=0;while(x){x&=x-1;n++}return n},par=x=>pop(x)%2;
const B=(x,y)=>rows.reduce((z,r,k)=>z^(((x>>k)&1)*par(r&y)),0);
const H=[36,67,96,99,100], banks={E:[1,96,100,8,16,99,36,128,67],U:[14,96,11,100,16,99,36,128,67]};
const assert=(x,msg)=>{if(!x)throw Error(msg)};
for(const [tag,v] of Object.entries(banks)){
 const p=[36,67,tag==='E'?8:11], full=v.concat(p.map(x=>x^128));
 assert(p.every(x=>B(128,x)===1),'partners');
 const basis=[v.reduce((a,x,i)=>a^(H.includes(x)?1<<i:0),0),...p.map((x,i)=>(1<<7)|(1<<v.indexOf(x))|(1<<(9+i)))];
 const span=new Set(Array.from({length:16},(_,k)=>basis.reduce((s,b,j)=>s^((k>>j&1)?b:0),0)));
 assert(span.size===16,'basis independent');
 for(let j=0;j<4096;j++){const z=full.reduce((s,x,i)=>s^((j>>i&1)?x:0),0);assert((z===0)===span.has(j),'kernel');}
 const col=full.map((x,i)=>basis.reduce((s,r,j)=>s|((r>>i&1)<<j),0));
 const refs=new Set([0,...col.filter((_,i)=>i!==7)]);assert(refs.size===7,'classes');
 const joint=new Set([...refs,...[...refs].map(x=>x^col[7])]);assert(joint.size===14,'joint classes');
 assert(col[7]===14&&col[v.indexOf(p[2])]===col[11],'target / alias');
 for(const theta of [0,1])for(const e of refs){const r=(e^(theta?14:0))>>1;assert((pop(r)>=2?1:0)===theta,'majority');const a=r&1,b=r>>1&1,c=r>>2&1;assert((a===b?a:c)===theta,'adaptive');}
 console.log(tag,{p,full,basis,col,refClasses:refs.size,jointClasses:joint.size});
}
for(let k=1;k<=3;k++){const n=1<<k;const overlap=Array.from({length:n},(_,x)=>x).filter(x=>pop(x)<=1&&pop(x^(n-1))<=1);assert((overlap.length===0)===(k===3),'distance');}
for(let a=0;a<8;a++)for(let b=0;b<8;b++){const m=new Map();let conflict=false;for(let r=0;r<8;r++){const y=par(a&r)+2*par(b&r),z=pop(r)>=2;if(m.has(y)&&m.get(y)!==z)conflict=true;m.set(y,z)}assert(conflict,'fixed-two');}
console.log('ALL CHECKS PASS');
```

## Research routing
Origin: protect genuine version succession, not just repeated equal reads. Blueprint / Correspondences / Pusey: test lawful signed birth, read and clean discharge in the actual native contract, including the partner-child alias. Games: add distinct target-decision versus complete restoration rows, with explicit correction and reference-integrity costs. Entropy: conditional sign uncertainty from the three-relation and four-relation quotients; no imposed probability law. This extends the five already-running Codex assignments and Pusey without restarting them. No new claim of forced occurrence, actual physical phase observation, or general availability of a ternary witness.
