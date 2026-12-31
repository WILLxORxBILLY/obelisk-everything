# Three defects, one preservation law: the transport/entropy bridge

31 Dec 2026. Extends [Marked-Geometry](Marked-Geometry.md) on the actually published Blueprint rank-six transport. This licenses neither a new primitive nor a real physical geometry. It gives an exact bridge and exact counterexamples to identifying comparison rank with information loss.

## 1. The reversible defect is not itself Shannon loss

Let V be r-dimensional over F2 with alternating nonsingular B. D:V→V is invertible. Its comparison defect Δ(x,y)=B(x,y)+B(Dx,Dy) is alternating, rank q. The minimal reversible extension theorem gives E of dimension q and a surjective linear F:V→E such that Δ=F* B_E, ker F=rad Δ. The initialized returning carrier can send x to (Dx,Fx), then reverse it.

**Even with q>0, D is bijective.** If the entire visible value Dx is retained, F(x) is determined by it; H(FX|DX)=H(X|DX)=0 for any law of X. The four-dimensional auxiliary in Blueprint rank6 is necessary to conserve the alternating comparison under reversible transport, not because four classical bits are invariably hidden or lost. A free clean reset of that auxiliary in the symplectic extension is impossible for q>0, even when its value is logically recoverable from Dx. This separates information recoverability (F15), reversible physical/mathematical realization, and the allowed cost of uncomputation (F12/F14).

## 2. Exact conditional entropy, force, and future comparisons on one record

Let R linear be the declared retained record on X (it may be a partial linear reading of Dx, since D is invertible). K=ker R, with dim k=r−rank R. Put Z=rad Δ, dimension z=r−q, and d=dim(K∩Z). Define

    h = dim F(K) = k−d.

For every attained record value b, F sends its affine fibre to an affine translate of F(K), each point with exactly 2^d preimages. For uniform X on V,

    H(FX|R)=h,
    H(X|R,FX)=d,
    H(X|R)=h+d=k.

These are exact classical entropies in bits. For any other distribution supported on the declared domain, H(FX|R)≤h; equality holds iff the conditional image is uniform on each positive-mass affine fibre. Probability-free F15 force still quantifies over **all** admissible cases, not merely positive-mass cases of an arbitrary law. For full-support laws, conditional entropy zero is equivalent to fibre constancy, but intermediate entropy depends on weights. Without full support, entropy zero may coexist with an opposing admissible case.

For each z'∈V, the family of binary questions Δ(X,z') is exactly the family of linear measurements of FX, since F is onto and B_E nondegenerate. The condition for forcing a particular such answer is B_E(F(K),F(z'))=0. The number of forced nonzero independent *question labels* in E* is 2^{q−h}−1, so among uniformly weighted nonzero questions the unforced fraction is

    (2^q−2^{q−h})/(2^q−1), for q>0.

Every sign Y_ℓ=(-1)^{ℓ(FX)} has the original signed involution T_ℓ acting by multiplication on functions of X. This is not the F18 turn D on V. Let P be conditional expectation onto functions of R. On im P the Dec21 residual is

    P−(PT_ℓP)^2 = PT_ℓ(I−P)T_ℓP.

Its value on each record fibre is 1−m_ℓ(b)^2, where m_ℓ(b)=E[Y_ℓ|R=b]. For uniform X and linear R this is exactly 0 when forced and 1 otherwise, on every fibre; conditional binary entropy on the same fibre is exactly the same 0 or 1. This gives an honest common operator/record/entropy law: for this linear uniform setting, average signed compression defect and conditional binary entropy equal the unforced fraction above. The rank h counts joint independent hidden auxiliary questions, not their unweighted count; F15 supplies the exact structural criterion. For arbitrary positive law, use the actual m_ℓ(b) and h2((1+m_ℓ(b))/2); they need not be equal. No physical distribution is inferred from a uniform enumeration.

If the requirement is to recover all X given the existing record and retained FX, the least *extra fixed classical* alphabet is 2^d: the remaining collision fibre is an affine translate of K∩Z. A linear complement to the measured rows attains d bits. If a continuing system needs all those distinctions, F21 asks for its entire future/refusal signature, and F14 may impose exact trace and actual occurrence evidence in addition; these d bits don't pay for arbitrary histories or controller operations.

## 3. The intrinsic form rank, its restriction and record uncertainty are distinct

Let H=F(K), dim h. Then rank(Δ|_K)=rank(B_E|_H)≤h; h−rank(B_E|_H) is the radical dimension of the restricted form on H. In particular H can be nonzero isotropic, yielding Δ|_K=0 while several independent signs are not forced. The ambient rank q of Δ does not change when the downstream record changes. For any rank-m linear record:

    max(0,q−m) ≤ h ≤ min(q,r−m),

and both ends attainable by choosing K with largest or smallest intersection with rad Δ. This is the exact joint relation under the specified unrestricted linear records, not a record selection algorithm or a claim that the cone chooses an entropy maximum.

## 4. Complete census on the actual rank-six carrier

Published D=[32,16,8,52,10,9], Δ=[4,4,3,48,8,8], F=[1,1,2,4,8,8], rad Δ={0,3,48,51}. The rank q=4 comparison obstruction persists for every record. The checker exhausts all 2,825 subspaces K of F2^6, hence every linear record kernel, and all nonzero auxiliary parities.

| Record rank m | kernels | min H(FX|R) | max H(FX|R) | kernels with zero restricted Δ yet positive hidden entropy |
|---:|---:|---:|---:|---:|
| 0 | 1 | 4 | 4 | 0 |
| 1 | 63 | 3 | 4 | 0 |
| 2 | 651 | 2 | 4 | 15 |
| 3 | 1,395 | 1 | 3 | 195 |
| 4 | 651 | 0 | 2 | 330 |
| 5 | 63 | 0 | 1 | 60 |
| 6 | 1 | 0 | 0 | 0 |

At rank4, for example, the *same* transport supports a record with no hidden auxiliary entropy, 90 kernels with one hidden bit, and 560 with two. In 240 of the latter the hidden auxiliary subspace is isotropic, so every pair in it compares silently despite the two hidden bits. On the full record the hidden entropy is zero even though rank Δ stays four. This illustrates why the Dec21 compression defect requires a declaration of future questions: a scalar geometric signature by itself cannot fix a record's entropy.

### All-rank combinatorial count

For general (r,q) with z=r−q, fix record rank m, k=r−m, h=k−d. Number of K with dim(K∩Z)=d and prescribed h-dimensional image H in E is

    [z choose d]_2 · 2^{(z−d)h}.

Choose the intersection and then the graph of a linear map H→Z/(K∩Z), after a splitting of V. Count h-dimensional H of restricted pairing rank 2s in q-dimensional E as follows. Set t=h−2s. Choose its radical, an isotropic t-space, in

    I(q,t)= ∏_{i=0}^{t−1}(2^{q−i}−2^i)/(2^t−2^i)

ways (count ordered independent mutually silent vectors). In its orthogonal quotient, dimension q−2t, choose a nondegenerate 2s-space, in

    |Sp(q−2t,2)| / (|Sp(2s,2)| |Sp(q−2t−2s,2)|)

ways by completing symplectic bases. Its preimage uniquely gives H. Multiplying all three factors gives the exact number of kernels with joint entropy h and restricted defect rank 2s. Impermissible dimensions contribute zero. These standard finite-field counts were independently instantiated and agree in every bin of the actual 2,825-case census. This permits a precise *mathematical* law over uniformly chosen rank-m record kernels if that is the desired sampling experiment; it does not say that natural processes choose them uniformly.

[Exact finite checker](transport-entropy-check.mjs) and [outputs](transport-entropy-checks.json). Written all-rank proof and computational controls, not fresh Lean or native execution. 

## 5. Larger synthesis: the direction of travel

The original midnight chain is preservation before geometry: incidence → force → continuations → signed loss → quarter-turn and entropy → actor and cost. The new rank-six/eight experiment is a chance to connect this chain to the actual language/algorithm rather than juxtapose theorems. The key new shared object is the *joint* description of what survives from a specific operated source to a continuing receiver. There are three independent axes of evidence: mathematical possibility, exact actual response/permission, and history of enacted interactions. They must not be collapsed.

The twelve sessions are coherent when treated as different parts of one proof obligation:
- **Origin** and **Blueprint** now attack how source and comparison become executable geometric transport. A witnessed effective operation can supply a marked actor; fixed-source continuity is still a separate actual relation. Actual rank8 short transport and rank6 non-symplectic obstruction now give precise falsification cases.
- **OBL** has a compositional Boolean normal form and exact Force/degree and adaptive/fixed-width results. Its next job is to use those native operations to represent the witness and compute the *same* record/continuation classes, including refused requests. The 32-word dictionary is not a separate primitive axiom system.
- **Observer, Dynamics, Integration, Ground, Hidden, Symmetry** have the certification, shared-realization, adversarial query cost, actual-record/reversal price and common-population construction needed for the end-to-end theorem. Their individual optima cannot be multiplied unless the same implementation and prior justify it. If the next native experiment succeeds, direct each to a distinct layer, rather than ask all of them to reprove quadratic acquisition.
- **Entropy** must connect the same actual operation and records to the Dec21 geometric maximum. §1–4 give a precise candidate bridge and a falsifier. The original 4382 words/294 names/512 phases cannot be replaced by a uniform binary fixture and treated as a recovery of the historical law. Test maps and weights; an actual external realization needs its own evidence.
- **Explain and Papers** should constrain the real/physical side: exact actual-list Finster crossing proof remains open; external results in Clifford, Grassmann, Frobenius, finite-field symplectic and quantum zero-error theory show that the value is in the reduction/interface and its measured consequence, not renaming classical results.

### Latest Claude cross-check (four branches advanced from 19:45 custody pins)
The [deep-pass state](https://github.com/WILLxORxBILLY/obelisk-everything/blob/claude/modest-ramanujan-xt1cwm/deep-pass-20261222/STATE.md) (blob 1e3d539943795a7424307a2db543f0b4cdebacaf) incorporates the Drive backfill. It explicitly treats past decisions as nonbinding hypotheses. The [Dec31 fold-in](https://github.com/WILLxORxBILLY/obelisk-everything/blob/claude/modest-ramanujan-xt1cwm/deep-pass-20261222/BACKFILL-20261231.md) reports 203 delivered Drive files, 179 manifest-hash verified small files, 21 large objects read on MacBook, 22 Codex branch pins and 1,548 research Markdown files. This is Claude's reported audit, not direct access to its native conversation or a full later branch read.

It reinforces two distinctions:
1. [Enlistment](https://github.com/WILLxORxBILLY/obelisk-everything/blob/claude/modest-ramanujan-xt1cwm/deep-pass-20261222/open-questions/ENLISTMENT.md): a generated F7 profile is not itself a permitted boundary port; pair-locality can force admission of a positive generated pair only once the relevant actual encounter and admission premise exist. It cannot force that anyone performs the act. Each-pair-once reads a history, not just profiles. The new geometry proof must compile to supported profile operations and actual declared source contracts instead of silently promoting every generated actor to a native port.
2. [Convergence](https://github.com/WILLxORxBILLY/obelisk-everything/blob/claude/modest-ramanujan-xt1cwm/deep-pass-20261222/open-questions/CONVERGENCE.md): sharp explicit local basin for a specified pair-product count share map, and exact interval-audited transition into the basin for both finite census processes (1,475 certificates), without relying on their limiting-map heuristic. For arbitrary starts, global convergence remains open; the counting process and its enactment schedule are explicitly supplied, not forced. Even in a symmetry-transitive frame family the invariant mathematical uniform counting measure is not automatically an actual time law. This is a high-value complementary attack on precisely the entropy step we still cannot skip.

The framework walkthrough's [CHAIN](https://github.com/WILLxORxBILLY/obelisk-everything/blob/claude/obelisk-framework-walkthrough/framework-20261223/CHAIN.md) still ends with text calling historical choices binding and saying "Everything else is forced." This conflicts with the deep-pass backfill of the author's Dec30 instruction not to treat decisions as binding. Preserve those choices as named hypotheses, including the probability/selection assumptions; accept their mathematical consequences only within that formulation. The author's actual Dec31 comment also denies that memory fundamentally requires a prior occurrence. The correct distinctions are *available structure/retained discrimination*, *predictive state of a declared process*, and *evidence of actual historical occurrence*: a static record can serve future questions without any past event; a trace claim specifically requires actual occurrence evidence.

The algorithm walkthrough and Beal source remain as in the [first-principles audit](PRIMITIVES-AUDIT.md#7-latest-claude-side-audit-three-advancing-branches-since-the-1945-custody-snapshot): prove local cost rather than treat a reported user choice as a universal law; its internal reversible implementation has exact produce=1 under the named model. Beal's unresolved global rational collision questions are a precise independent instance of the Force principle; no necessity or convergence extrapolation. The next round should use those as stress tests, not turn either into a new primitive.

## 6. Strategic recommendation

Finish the three live bridge tasks before fanning out. Then run a coordinated formal acceptance through **obl research** (one canonical source-language expression for geometry/record/continuation), **Review math and physics plugins** (common lawful implementation and provenance-vs-value refusal counterexamples), **Check What to Pursue Next** (joint cost converse for the same service, not another isolated scalar bound), and **hidden return** (actual reusable state, trace and inverse, exact auxiliary price). After that Ground/Dynamics/Symmetry can test robustness and common realization on the same fixture; Explain/Papers can attempt a genuinely external mathematical correspondence; ask the Claude process lane for a global share-convergence proof or explicit counterexample under one fully disclosed execution law. Do not require all 12 engines to run for its own sake. The critical goal is a continuous proof/provenance path between primitive theory, .obl semantics, compiled execution, retained distinctions, and the specific geometric entropy experiment. This is a candidate unification rather than a universal theory or a demonstrated physical advantage.
