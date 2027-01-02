# Core LXXXIV — A coordinate-free tractable frontier for native product force

2027-01-02, 17:05 UTC. Derived here. Not a claim of a new general branch-decomposition method. This is the exact resource specialization to the native signed comparison/product layer. Source: [Core LXXXIII](../core-concordance-v1/core83-positive-product-force-complexity.js) at ea70958fdc0ec3645f155b417c4ad8071c3d0c67 proves the unrestricted NP/coNP/#P obstruction. We now give a complementary uniform algorithm with a structurally defined tractable class, independent of coordinate basis.

## Theorem

Let V be an n-dimensional binary vector space with nondegenerate native alternating comparison B. Each finite observed query is a predicate on one or two linear readings B(a,x), B(b,x). This includes the positive charged product read B(a,x)B(b,x)=r where Q(a)=Q(b)=B(a,b)=1. Linear reading and any demanded product can be added as further leaves. No scalar probabilities, metric, Hilbert space or extra physical capabilities are required.

Take any rooted binary tree whose leaves are the specified query predicates. For a node t, let S_t be the span of its operand vectors and O_t the span of all operands outside its subtree. Define I_t=S_t ∩ O_t and w=max_t dim I_t. Then:

* Exact counting of the source grades satisfying the record takes O(m 2^(2w) poly(n,m)) bit operations for a supplied decomposition with m leaves (counts have at most n+1 bits). Tables require O(m 2^w poly(n)) bits, including backpointers.
* Feasibility and the forced value of a demanded native predicate follow by counting its two outcomes; both zero means infeasible, one zero means forced, neither zero means not forced. A witness can be returned by retaining a compatible backpointer and extending the resulting functional. The added query leaf is included in w.
* If no constraints on source grades are supplied beyond these predicates, the exact global count includes the multiplicity 2^(n−dim S_root). A zero record's nonzero-grade count is this count minus one if the zero grade satisfies it. Additional source charge-sector constraints are not automatically included.
* The bound is invariant under invertible coordinate changes of the operand space. A uniform family with polynomial-time supplied decompositions of logarithmic w is polynomial-time countable; fixed w costs polynomial time. This does not settle P versus NP, give efficient decomposition discovery, or apply to the unrestricted hardness family without such a width bound.

## Derivation

A grade x induces a linear functional λ(v)=B(v,x). By nondegeneracy every functional on V comes from exactly one grade. Restriction onto any subspace S is surjective and has 2^(n−dim S) extensions.

For each node, D_t(α) is the number of functionals on S_t satisfying all its leaf predicates and restricting to α on I_t. A leaf has a span of rank at most two and is initialized exactly. At an internal node with children A,B, put J=S_A∩S_B. J is contained in both I_A and I_B. Two child functionals glue uniquely to a functional on S_A+S_B if and only if they agree on J. Moreover I_t⊆I_A+I_B: for v∈I_t write v=a+b with a∈S_A,b∈S_B; since v lies in O_t, a=v+b belongs to O_A and b=v+a belongs to O_B. So the parent's restriction is determined by compatible boundary functionals even before choosing their internal extensions.

For each pair α_A,α_B agreeing on J, compute its restriction α to I_t along that sum, and add D_A(α_A)D_B(α_B) to D_t(α). The gluing is a bijection between compatible child functionals and parent functionals, hence no double counting or missing assignments. Gaussian elimination on the operand masks computes all intersections and restriction maps. At the root I=0; multiply the resulting table entry by the number of extensions to V. There are at most 2^w entries per child and at most 2^(2w) pairs. Integer multiplication is polynomial in n. This is the proof, not just an observed scaling result.

## Exact relation to the critical binary exponential and composition

A universal boundary interface admitting every linear continuation on I must distinguish all 2^dim(I) boundary functionals: if two differ, some v∈I evaluates differently. Conversely these values suffice to glue *all* internal functionals to all external functionals, as proved above. The nontrivial signed reports on I are exactly its 2^dim(I)−1 nonzero linear characters; the dual states are the 2^dim(I) assignments (no probability premise). This is the precise binary exponential at a composition cut. It is a worst-case universal interface lower bound, not a claim each constrained family realizes every α or that every optimizer must store a dense table. A specific record can retain fewer reachable classes; hardware occurrence, memory persistence, coherent physical implementation, and temporal causal generation are independent of this mathematical equivalence.

A coordinate listing can make every row dense while leaving w unchanged; disjoint operand spans give w=0 even after applying a dense global invertible change of coordinates. Thus a coordinate graph alone can conceal an easy native problem. Conversely a short expression or low output entropy does not certify low interface dimension. LXXXIII's hard family shows exactly why a uniform scalable approach must bound the actual compositional cut rather than infer a fast procedure from the existence of a force outcome. This unifies the algebraic count and the earlier port/sharing and continuation-record work without identifying their distinct resource models.

## Verification

Independent exhaustive comparison with the DP on 700 arbitrary binary product/linear target cases (185,672 grade evaluations) and 320 cases with actual positive charged operand pairs in split quadratic spaces of ranks 4,6,8,10 (108,800 grade evaluations). All passed; first suite maximum interface width 10. Test implementation uses small 32-bit masks and BigInt counts; the proof uses unrestricted Gaussian elimination. These are fresh local exact algebra tests, not fresh native Rust/Lean or hardware results.

## Latest board ties

[Papers correspondence 27](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3c73af1df93dd9059a37dc08d7b0c58c6cca9f3b/new/correspondences/27/README.md) closes a stationary hidden-qubit comparison deadline (42 raw contacts, no retry/postselection) with explicit physical assumptions; its qutrit counterexample shows dimensions cannot be conflated. [Vacuum service](https://github.com/WILLxORxBILLY/obelisk-everything/blob/702ec88646fb58cc62f9d46149d1c1e0e04536a2/new/vacuum-continuum/service/CONTEXT.md) derives parity of surviving order under its insertion contract. [Native Arithmetic](https://github.com/WILLxORxBILLY/obelisk-everything/blob/981637e0a0a330bda137e02b85fdfc7c9809d6b9/new/field-acquisition/GRID.md) improves observation cost to a linear coefficient of 20. The reduction here addresses computational feasibility of the finite observation record, not the time for either physical acquisition or actual occurrence. Next: extract width certificates directly from the native expression grammar and compare the original 8/16 port fixtures, the actual geometric layouts, and published hard families, keeping decision/search/count/physical costs distinct.

## Reproducibility

Save this code as core84.js and run node core84.js.

```js
// Core LXXXIV: coordinate-invariant interface DP, finite GF(2) test.
// All masks are small fixed-width test fixtures, not an unbounded solver.
const parity=x=>{let p=0;while(x){p^=1;x&=x-1}return p};
const msb=x=>31-Math.clz32(x);
function basis(rows){let h=[];for(let x of rows){while(x){let i=msb(x);if(h[i])x^=h[i];else{h[i]=x;break}}}return h.filter(Boolean)}
function coord(rows,x){let h=[];for(let j=0;j<rows.length;j++){let y=rows[j],c=1<<j;while(y){const i=msb(y);if(h[i]){y^=h[i][0];c^=h[i][1]}else{h[i]=[y,c];break}}}
let c=0;while(x){let i=msb(x);if(!h[i])return null;x^=h[i][0];c^=h[i][1]}return c}
function intersection(a,b){let h=[],out=[];for(let j=0;j<a.length+b.length;j++){let x=j<a.length?a[j]:b[j-a.length],c= j<a.length?1<<j:0;
while(x){const i=msb(x);if(h[i]){x^=h[i][0];c^=h[i][1]}else{h[i]=[x,c];break}}
if(!x&&c){let y=0;for(let k=0;k<a.length;k++)if(c>>k&1)y^=a[k];out.push(y)}}return basis(out)}
function read(rows,code,x){let c=coord(rows,x);if(c===null)throw Error("not in span");return parity(c&code)}
function sig(rows,code,targets){let s=0;targets.forEach((x,j)=>s|=read(rows,code,x)<<j);return s}
function add(map,k,v){map.set(k,(map.get(k)||0n)+v)}
function count(n,leaves){let peak=0,joins=0;function solve(ls,outside){
const S=basis(ls.flatMap(l=>l.rows)),I=intersection(S,outside);
peak=Math.max(peak,I.length);let table=new Map();
if(ls.length===1){for(let code=0;code<1<<S.length;code++)if(ls[0].ok(ls[0].rows.map(x=>read(S,code,x))))add(table,sig(S,code,I),1n);return {S,I,table}}
let k=ls.length>>1,A=ls.slice(0,k),B=ls.slice(k),SA=basis(A.flatMap(l=>l.rows)),SB=basis(B.flatMap(l=>l.rows));
let a=solve(A,basis([...outside,...SB])),b=solve(B,basis([...outside,...SA]));
let J=intersection(a.I,b.I),combined=[...a.I,...b.I];
for(let [u,p] of a.table)for(let [v,q] of b.table){joins++;if(sig(a.I,u,J)!==sig(b.I,v,J))continue;
let code=u|(v<<a.I.length);add(table,sig(combined,code,I),p*q)}
return {S,I,table}}
let root=solve(leaves,[]);return {count:(root.table.get(0)||0n)*(1n<<BigInt(n-root.S.length)),peak,joins}}
let state=1907;function rnd(n){state=(Math.imul(state,1664525)+1013904223)>>>0;return (state>>>8)%n}
let cases=0,grades=0,maxWidth=0;for(let i=0;i<350;i++){let n=2+rnd(9),m=1+rnd(16),leaves=[];for(let j=0;j<m;j++){let a=1+rnd((1<<n)-1),b=1+rnd((1<<n)-1),v=rnd(2);leaves.push({rows:[a,b],ok:([x,y])=>x*y===v})}
let target=1+rnd((1<<n)-1);for(let v of [0,1]){let L=[...leaves,{rows:[target],ok:([x])=>x===v}];let exact=0n;for(let x=0;x<1<<n;x++)if(L.every(l=>l.ok(l.rows.map(a=>parity(a&x)))))exact++;
let dp=count(n,L);if(dp.count!==exact)throw Error("DP disagreement");maxWidth=Math.max(maxWidth,dp.peak);cases++;grades+=1<<n}}
let nativeCases=0,nativeGrades=0;
for(let n of [4,6,8,10]){
 const h=n/2,M=(1<<h)-1,polarRow=a=>(a>>h)|((a&M)<<h),q=a=>parity((a&M)&(a>>h));
 let charged=[];for(let a=1;a<1<<n;a++)if(q(a))charged.push(a);
 for(let trial=0;trial<40;trial++){let L=[];let m=1+rnd(14);for(let j=0;j<m;j++){let a=charged[rnd(charged.length)],bs=charged.filter(b=>parity(polarRow(a)&b));let b=bs[rnd(bs.length)],v=rnd(2);L.push({rows:[polarRow(a),polarRow(b)],ok:([x,y])=>x*y===v})}
 let t=charged[rnd(charged.length)],row=polarRow(t); for(let v of [0,1]){let R=[...L,{rows:[row],ok:([x])=>x===v}],exact=0n;for(let x=0;x<1<<n;x++)if(R.every(l=>l.ok(l.rows.map(a=>parity(a&x)))))exact++;let d=count(n,R);if(d.count!==exact)throw Error("native mismatch");nativeCases++;nativeGrades+=1<<n;}}
}
console.log({cases,grades,maxWidth,nativeCases,nativeGrades});

```
