# Native square-class parity and robust Gödel-lane acquisition

2027-01-02. Revives the original v6 **Gödel / joint-port arithmetic** program that was not substantively integrated into the recent work. Source: [OPEN.md, Gödel lane + native joint ports](https://github.com/WILLxORxBILLY/obelisk-v6/blob/5ef91bb9c3c6b99046c3fd0d788605ac82b76e89/OPEN.md#L1918), [QuaternionSplit](https://github.com/WILLxORxBILLY/obelisk-v6/blob/5ef91bb9c3c6b99046c3fd0d788605ac82b76e89/core/ObeliskV6/Forms/QuaternionSplit.lean), [SetpointRatio](https://github.com/WILLxORxBILLY/obelisk-v6/blob/5ef91bb9c3c6b99046c3fd0d788605ac82b76e89/core/ObeliskV6/Bridges/SetpointRatio.lean). The old results include equality-only cost 2^n−1, direct coordinate n (matching arbitrary binary information lower bound), rational inert-prime valuations and non-semialgebraic depth parity. This extends that exact law to all linear parity queries and optimally error-correcting panels directly through the specified rational fold. It is a number-theoretic observation theorem, not a proof of undecidability of arbitrary arithmetic, source occurrence or P≠NP.

## 1. Every binary parity becomes a single composed native compatibility query

Fix distinct odd primes p₁,…,pₙ (in the historical model inert for sqrt2), and represent hidden s∈F2^n by positive rational square class d_s=∏ pᵢ^{sᵢ}, up to nonzero rational squares. For a rational anticommuting pair the old joint-port criterion is splitting of (Q,d_s)_Q, equivalently d_s is a norm from Q(sqrt Q).

Given any parity mask a∈F2^n, choose two distinct primes q,r, outside all pᵢ, both ≡1 mod8 and with
```
(q/pᵢ)=(r/pᵢ)=(-1)^{aᵢ}.
```
They exist by Chinese remainder plus Dirichlet's theorem (choose unit residues for all pᵢ with the prescribed Legendre signs). Put Q=qr. For every data prime pᵢ the Hilbert symbol (Q,d_s)_{pᵢ}=(Q/pᵢ)^{sᵢ}=1. At q or r it is (d_s/q) or (d_s/r); quadratic reciprocity (q,r≡1 mod4) makes each exactly (-1)^{a·s}. At any other odd prime both arguments are units and the local symbol is one; at 2 Q≡1 mod8 is a square in Q₂; at infinity both arguments positive. The usual ternary local-global criterion for x²−Qy²=d_s z² (or quadratic norm/Hilbert criterion) therefore gives
```
Joint(Q,d_s) iff a·s=0.
```
There is no z=0 nonzero rational solution because nonsquare Q forces x=y=0 in that case. Hence a true parity query is represented by one composed partner ratio Q. External classical inputs: Dirichlet theorem, quadratic reciprocity, local Hilbert symbol formula, Hasse–Minkowski. See [MIT Dirichlet lecture](https://math.mit.edu/classes/18.785/2021fa/LectureNotes18.pdf) and [quadratic reciprocity/Hilbert context](https://www.math.columbia.edu/~chaoli/doc/ExplicitReciprocity.html); the local/global quadratic theorem is the same scope cited by historical v6. No claimed bit-polynomial time prime construction from Dirichlet alone.

At cylinder r=1, choose partner depth h=2/(Q+1); its setpoint ratio is (2−h)/h=Q. The v6 fold composition in x=1−h multiplies ratios, so the two independently found prime ratios assemble by exactly one ratio-multiplying fold. This is where the native algebraic rule enters, not a new dictionary primitive. It is the specified rational model; the exact later .obl interpreter invocation is a proof obligation, not reported as completed.

### Why one prime is not the same query

For one q≡1 mod8 outside the data primes with the same mask, the pᵢ places independently obstruct whenever aᵢ=sᵢ=1. Thus a single such prime reads NOR of the queried support, not XOR:
```
Joint(q,d_s) iff aᵢ sᵢ=0 for every i.
```
The symbol at q gives parity automatically zero if all pᵢ pass. Consequently a single prime realizes an arbitrary coordinate or the trivial predicate but cannot realize parity on two or more selected positions (set two selected bits to1). Within this positive squarefree ratio family whose prime factors are 1 mod8 and avoid data primes, **two prime factors are necessary and sufficient** for every nontrivial noncoordinate parity. The two-prime fold cancels the independent local obstructing symbols at all data primes while preserving the parity on its two new primes. This is a concrete arithmetic compositional reduction. Does not cover partners ramified at the data primes or arbitrary sign/field variants.

## 2. Optimal robust acquisition from actual rational port queries

Assume only the returned binary compatibility values can suffer at most one adversarial erroneous read, with exact stored ratios known, chosen access and exact Hilbert predicates otherwise. Let m=n+r, where r is the smallest nonnegative integer with 2^r≥n+r+1. Then **m native parity reads are both necessary and sufficient**, including deterministic adaptive policies in the worst-case binary-response model.

Sufficiency: take r×m binary parity-check matrix consisting of r independent columns and n other distinct nonzero columns (possible precisely if m≤2^r−1). This defines a systematic length-m, dimension-n code with distance at least3 because no column is zero and no two equal. Each systematic input or parity coordinate is a linear functional of s, available via the construction above (one prime for single bit, two for other parity). The standard syndrome identifies the one wrong coordinate. 
Necessity: for fixed m deterministic binary adaptive queries, each input yields m+1 distinct transcripts from no lie or one lie at any of the m positions (the first differing lie position distinguishes them). Correct decoding requires disjoint transcript sets for 2^n inputs. Thus 2^m≥2^n(m+1). Early stopping can be padded to m. This proves exact optimum matching the code. No free prime-search cost, input-state preparation, finite numerical precision or physical noise channel is silently included. The parity-read abstraction is the same kind of explicit scope as Master III's noisy invariant-orbit labels, now on the arithmetic signature.

With general fixed linear-code distance d, the same construction implements every binary linear encoding; any e erasures/t wrong reads can be corrected if d>e+2t. Ordinary coding theory bounds remain independent of arithmetic geometry. Exact n-bit reusable memory lower bound from v6 still stands for lossless future queries.

## 3. Actual six-prime original lane

Data p=(3,5,11,13,19,29). The exact checker `native-arithmetic-parity-check.js` enumerates pairs of prime partners for all 64 masks (largest selected prime17449), verifies the local symbol signs on all 4096 states/masks, and builds a [10,6,3] readout. The six single-bit ratios and four composite parity ratios:
| mask (decimal) | factors | native cylinder depth |
|---:|---|---|
|1|1049|2/1050|
|2|313|2/314|
|4|3769|2/3770|
|8|6961|2/6962|
|16|4801|2/4802|
|32|5641|2/5642|
|27|977·2777|2/2713130|
|45|2969·3209|2/9527522|
|14|457·1657|2/757250|
|48|1609·2161|2/3477050|

Exact distance3 checked across all64 codewords; all704 no-error/one-error transcripts distinct across states, exactly 64·11. Nine bits impossible (2^9<64·10). Partner depths for some XOR queries are very close to zero: this exposes the real physical problem, not a free precision resource. Earlier native valuation parity nonsemialgebraicity means no finite absolute measurement tolerance can simply substitute for exact rational access without an input separation/height/error hypothesis. The next theorem should derive the tradeoff between bounded rational height/depth away from degeneracy, robust parity availability and bit/time cost of compilation. Connect to original entropy-scale-collapse, critical exponential and standard complexity without identifying physical detection with exact Hilbert symbols.

Proof uses standard arithmetic prerequisites, exact finite residue replay. No fresh Lean compilation, native interpreter execution, physical observation or worldwide novelty claim. Suggested route: current reducibility/obl research + a dedicated arithmetic/field foundations lane; Master IV consumes only scoped typed parity-read compiler.
