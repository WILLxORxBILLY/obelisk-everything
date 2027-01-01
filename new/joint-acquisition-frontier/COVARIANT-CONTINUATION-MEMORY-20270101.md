# Covariant continuation memory — January 1 evening

## Result

We can transport historical comparison-span information under the original F18 operation while retaining no individual historical grade or selected coordinate frame. The minimum such record, for a full simultaneous subset-rank service, is exactly one subspace of the current comparison image. This gives a direct bridge between the relational-state theorem, OBL Report 23, the Dec21 information-defect programme, and standard binary matroid complexity.

Sources: [relational continuation theorem](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7d38eda279c3640ef6e23567fee118f00a62fa43/new/continuation/Proof.md), [Report 23](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ce21ee528958022e965d54ea2a2ae08ef388832c/new/fork-beal/after/dynamic23/REPORT.md), [closed-actor history width](https://github.com/WILLxORxBILLY/obelisk-everything/blob/61ad61e0d0934deb9e783fc261231998e677d163/new/joint-acquisition-frontier/CLOSED-ACTOR-HISTORY-WIDTH-20270101.md), [post-wave reconciliation](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a5674e35e382949b30663547a56f094c88867582/new/joint-acquisition-frontier/POST-WAVE-CONVERGENCE-20270101.md), and [Blueprint 28](https://github.com/WILLxORxBILLY/obelisk-everything/tree/3715d7ccca74d20d581dd4c8623802b26e3f0c5d/new/blueprint-incidence).

## Exact setting

Let occupied grades v_1,...,v_n in a binary alternating space span S. G is their current symmetric zero-diagonal comparison matrix. Use the comparison-profile map f_v:S→F_2^n, p↦(B(v_i,p))_i. Its kernel is the radical of the restricted form on S; its image is im G. **We measure rank only in this comparison image**, not literal grade rank if the radical is nontrivial. A declared optional observation appends the current comparison profile of a chosen grade to a historical collection. Its span is W ≤ im G. This is a deterministic rank-query service, without statistical weights, persistent external labels, or an assumed clock.

## Theorem A — covariant memory update

A legal total F18 operation i→j uses a=G_ij and v'_j=v_j+a v_i. Let E=I+a e_j e_i^T over F_2 (i≠j), so E²=I. Then
  G' = E G E^T,
  f_{v'}(p)=E f_v(p),
  W' = E W.
When the new observation is the updated grade at role k, append G'e_k:
  W_next = E W + span(G'e_k).
The new answer is zero iff G'e_k ∈ E W; otherwise the rank grows by one.
For any p in S the profile transforms by the same E by bilinearity. The span S is unchanged since E is invertible. Thus all past profile relations and all gains from a selected future profile are preserved under transport. Induction gives exact execution under any sequence of turns and optional observations. A fixed comparison basis or historical grade identity is not needed to compute this update. Only the subspace and current comparison coordinates survive. If individual historical answers or literal grade identity were requested, this record need not suffice.

## Theorem B — sharp minimality under a full subset-rank menu

Fix G. Write g_i=G e_i. Suppose at a common cut any subset I of current role profiles may be observed with no compulsory extra observations (or the same test can be performed after a clean return with the corresponding profiles transported). The desired cumulative rank increment is
  rho_W(I)=dim(W+span{g_i:i∈I})−dim W.
Then rho_W=rho_W' iff W=W'. Indeed the g_i span im G. Their projected columns in (im G)/W give a labeled binary representable matroid whose rank function is rho_W. From each minimal dependent subset (circuit), its indicator is a kernel vector: over F_2 the sole nonzero scalar is 1. Every vector in the kernel of the matrix with these projected columns decomposes into circuit indicators by removing a minimal dependent subset from its support. Therefore rho_W determines the kernel K_W⊂F_2^n, and W=G K_W. This proves necessity and sufficiency.

For r=rank G, if all W≤im G are attained at that cut, the exact number of states is the sum of the Gaussian binomial coefficients G_2(r), hence ceil(log2 G_2(r)) = r²/4+O(1) bits (even r; in general floor(r²/4)+O(1)). The constant-order remainder follows by bounding each Gaussian coefficient by a constant times 2^{k(r−k)}, then summing a convergent discrete Gaussian. Ranks 2,4,6,8 give 5,67,2825,417199 states respectively. If only some subspaces arise, count only those. For the original fixed grammar, arbitrary subset queries or arbitrary attained W have NOT been established. Report23 distinguishes 125 actual states from 137 under the larger record; restricted attainable continuations need the exact incidence quotient from the prior note rather than Theorem B's full-menu conclusion.

The key reduction is that an actual relation-changing event simultaneously moves the coordinate frame of old comparison memory, and adds a new direction only when the selected observed grade supplies one. This is a finite counterpart of a covariant memory record: old distinctions follow the comparison frame, not a material bearer. It is mathematically conditional on observing selected profiles. It does not establish physical occurrence, coherent quantum phase, or a history record that must survive independent of what is queried.

## Exact independent finite check

The following V8 program enumerates every symmetric zero-diagonal binary matrix on 2–5 roles, every subspace of its comparison image, verifies injectivity of all subset-rank responses, and checks the rank-preserving F18 transport and next observation gain against the pre-turn expression. No native interpreter or Lean re-run in this note. No random sample.

```js
function pop(x){x>>>=0;x-=(x>>>1)&0x55555555;x=(x&0x33333333)+((x>>>2)&0x33333333);return (((x+(x>>>4))&0x0F0F0F0F)*0x01010101)>>>24}
function dim(s){return Math.log2(pop(s))}
function has(s,x){return !!(s&(1<<x))}
function ext(s,x){let t=s;for(let u=s>>>0;u;u=(u&(u-1))>>>0){let y=31-Math.clz32(u&-u);t|=1<<(x^y)}return t>>>0}
function elements(s){let a=[];for(let u=s>>>0;u;u=(u&(u-1))>>>0)a.push(31-Math.clz32(u&-u));return a}
function run(nmax){let summary=[];for(let n=2;n<=nmax;n++){let N=1<<n,pair=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)pair.push([i,j]);let stats={n,graphs:0,subspaces:0,signature_checks:0,turn_checks:0,gain_checks:0,counts_by_rank:{}};for(let g=0;g<1<<pair.length;g++){let c=Array(n).fill(0);pair.forEach(([i,j],k)=>{if((g>>k)&1){c[i]|=1<<j;c[j]|=1<<i}});let im=1;for(const v of c)im=ext(im,v);let D=dim(im);let subs=new Set([1]);for(let x of elements(im)){for(let s of [...subs])subs.add(ext(s,x))}let sigs=new Set();stats.graphs++;stats.subspaces+=subs.size;stats.counts_by_rank[D]=subs.size;for(let w of subs){let sig=[];for(let m=0;m<N;m++){let t=w;for(let j=0;j<n;j++)if((m>>j)&1)t=ext(t,c[j]);sig.push(dim(t)-dim(w));stats.signature_checks++}let sk=sig.join(",");if(sigs.has(sk))throw Error("collision");sigs.add(sk);for(let i=0;i<n;i++)for(let j=0;j<n;j++)if(i!==j){let active=(c[i]>>j)&1;let perm=x=>x^((active&&((x>>i)&1))?1<<j:0);let wp=0;for(let x of elements(w))wp|=1<<perm(x);wp>>>=0;let cp=c.map((v,k)=>perm(k===j&&active?v^c[i]:v));if(dim(wp)!==dim(w))throw Error("rank");stats.turn_checks++;for(let k=0;k<n;k++){let v=cp[k];let gain=dim(ext(wp,v))-dim(wp);let old=k===j&&active?c[k]^c[i]:c[k];if(gain!==Number(!has(w,old)))throw Error("gain");stats.gain_checks++}}}}summary.push(stats)}return summary}
console.log(JSON.stringify(run(5),null,2))
```

Output (1,098 graphs; 61,026 subspaces with graph multiplicity; 1,918,968 subset-rank evaluations; 1,203,492 transports; 5,992,368 gain checks):

```json
[
  {
    "n": 2,
    "graphs": 2,
    "subspaces": 6,
    "signature_checks": 24,
    "turn_checks": 12,
    "gain_checks": 24,
    "counts_by_rank": {
      "0": 1,
      "2": 5
    }
  },
  {
    "n": 3,
    "graphs": 8,
    "subspaces": 36,
    "signature_checks": 288,
    "turn_checks": 216,
    "gain_checks": 648,
    "counts_by_rank": {
      "0": 1,
      "2": 5
    }
  },
  {
    "n": 4,
    "graphs": 64,
    "subspaces": 2052,
    "signature_checks": 32832,
    "turn_checks": 24624,
    "gain_checks": 98496,
    "counts_by_rank": {
      "0": 1,
      "2": 5,
      "4": 67
    }
  },
  {
    "n": 5,
    "graphs": 1024,
    "subspaces": 58932,
    "signature_checks": 1885824,
    "turn_checks": 1178640,
    "gain_checks": 5893200,
    "counts_by_rank": {
      "0": 1,
      "2": 5,
      "4": 67
    }
  }
]
```

Prior art: binary matroid representability uniqueness is classical, e.g. [Oxley, Matroid Theory](https://www.math.ens.psl.eu/~benoist/refs/Oxley.pdf), the fundamental-circuit representation argument. [Kashyap](https://doi.org/10.1137/070691152) relates matroid pathwidth and trellis complexity. The combination with F18 transported profile memory and the actual legal menu is the Obelisk-specific question, not a claim of novelty of linear algebra or binary matroid uniqueness.

## Next attacks

A. OBL + Blueprint + reducibility: compute the minimal reachable subspace/quotient updates using the actual original-eight menu, not arbitrary supplied columns. Charge observation acquisition and synthesis as separate uniform computational resources. Establish exactly when the full-subset model is attainable with lawful clean composition and when 125 vs 137 persists.

B. Entropy + relational continuation: apply this transport formula to the original 512-phase carrier and the archived sixth-actor attachment. Determine whether its missing distinction is a transported relational observation, a distinct order-dependent term, or an independent premise. Reproduce Report45 countermodel and five balance sums under the same native operations. No measure assumption to make the conclusion work.

C. Origin + observer + PairFold + dynamics: determine which signed data would require an additional relative orientation beyond this transported unsigned record. Compare the reconstructed five-point exchange to the ternary split/recombine and actual admitted contact turns. Distinguish signed algebra, conditional dynamical law and physical quantum realization; test whether a local potential descends to a common quotient. Do not assume actual hardware behavior.

All exact branch headlines unchanged since the preceding pass other than parent synthesis. Accessible 15 Codex history timestamps unchanged; all twelve Claude heads unchanged. Main and consolidated untouched. No new external session prompts transmitted. Subsequent archival delta should include this report.
