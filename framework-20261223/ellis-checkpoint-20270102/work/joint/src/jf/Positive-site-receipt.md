# Sharp linear site-occurrence receipt

Independent conditional mathematical result, independently reproduced in [Blueprint 14](https://github.com/WILLxORxBILLY/obelisk-everything/commit/1274c60b47f27716492fbb9215e398ef33a8589f). No intrinsic site binding, physical implementation, or literature-priority claim.

## The theorem
Let V=F2^(2m) with hyperbolic quadratic form q(x,y)=x·y and polar form B. Only positive actors a with q(a)=1 are allowed. On an actual installed recipient v, a genuine effective F18 transvection changes v by a because T_a(v)-v=B(a,v)a=a. Ineffective or omitted turns change by zero. Assume trusted local before/after capture; one of s distinct sites changes, or none, with a positive actor. The objective is identifying the actual site or none, not the actor, not its operand identity, not a full history. A fixed linear bank applies C_i:V→F2^b to the actual change at each site and adds outputs; only one is nonzero. This is an information/readout model permitting trusted linear aggregation, not a proof of native .obl implementation, independently available site access or free physical measurement. Multiple same-site events, arbitrary bypasses of the tap and untrusted capture are outside this model.

Single-site detection: ker C may contain no q-positive vectors, hence is totally singular (q=0 on every vector; polar B vanishes there by the quadratic identity). Nondegenerate B gives dim ker C≤m. The y projection attains rank m because any positive actor has y≠0. For m=4 this is just four fixed linear measurements. Distinguishing every positive actor from each other requires rank 2m when m≥2: for d≠0, |{a:q(a)=q(a+d)=1}|=2^(2m-2)−2^(m-1)>0. Derive by multiplying indicator (1−(-1)^q)/2; sum (-1)^q=2^m by factoring hyperbolic coordinates, and cross-term sum (-1)^(q(a)+q(a+d)) is zero by nondegenerate B. Thus each nonzero kernel vector collides two positive actors. For m=4, 8 bits necessary and sufficient; not 4. A known actor can be detected by one suitable reader, different contract.

Site classification: C_i must avoid q-positive kernel; its d-dimensional kernel K is singular, d≤m. For d≥1 all cosets outside K^perp contain q-positive vectors (function q along a K-coset is nonconstant affine whenever B(a,K)≠0). Thus at least 2^(2m−d)−2^(2m−2d) different nonzero outputs. With z=2^(m−d) between 1 and 2^(m−1), this is 2^m z−z²≥2^m−1. For d=0 the image has |q-positive|=2^(2m−1)−2^(m−1)≥2^m−1 for m≥2. All s positive image sets disjoint and exclude zero, hence 2^b≥1+s(2^m−1). For m=4, s=63, 2^b≥946 ⇒ b≥10.

Attainment: use F64=F2[z]/(z^6+z+1), inject F2^4 as low polynomial coordinates, choose distinct α_i∈F64 for i=0..62. Set C_i(x,y)=(y, α_i y)∈F2^4×F64. For a positive actor y≠0; zero means none; ratio of second component to y uniquely gives site. At each site all 15 nonzero y appear (choose x with x·y=1). 945 nonzero codes, 7560 positive actor/site combinations (120/site), exactly 10 fixed linear bits. Under single-change model, this identifies site, not the actor (8 possible x for each nonzero y). An arbitrary downstream computation cannot create absent trusted binding; the bank would be fooled if its physical capture were spoofed. For multiple distinct active sites at most t, investigate moments Σ_i α_i^j y_i, 0≤j<2t; Vandermonde implies injectivity on t-sparse records with distinct sites and nonzero field weights, with first moment in 4 bits and subsequent moments in 6 bits, total 12t−2; this records aggregate distinct sites, not event order. Repetition at same site may cancel, so terminal receipt is not full occurrence witness. This extension was proposed, not yet native tested.

## Exact executable check (JavaScript)
```js
function mul(a,b){let r=0;while(b){if(b&1)r^=a;b>>=1;a<<=1;if(a&64)a^=0x43;}return r;}
const nzInv=Array.from({length:63},(_,i)=>i+1).every(a=>Array.from({length:63},(_,i)=>i+1).some(b=>mul(a,b)===1));
const parity=x=>{let p=0;while(x){p^=1;x&=x-1;}return p};
let active=[];for(let x=0;x<16;x++)for(let y=0;y<16;y++)if(parity(x&y))active.push([x,y]);
let codes=new Map(),errors=0;for(let site=0;site<63;site++)for(let [x,y] of active){let c=y|(mul(site,y)<<4);if(c===0||codes.has(c)&&codes.get(c)!==site)errors++;codes.set(c,site)}
console.log({fieldNonzeroElementsInvertible:nzInv,positiveActors:active.length,allEventCases:63*active.length,distinctNonzeroCodes:codes.size,collisionsBetweenSites:errors,minimumBits:Math.ceil(Math.log2(1+63*15))});
```
Result: true, 120, 7560, 945, 0, 10.

