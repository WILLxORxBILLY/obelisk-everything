# The least public grade audit

[Native search](replay.py) · [Charged audit](Audit.obl) · [Dual controls](replay.log) · [Lean components](Audit.lean) · [Incoming commits](delta.json) · [Dependency fragment](graph.json)

## 1. What is forced

The [December 21 direction experiment](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md#L3274-L3460) distinguishes four operations. A positive pair has one fused grade in either direction. The two ordered products of turns can nevertheless be distinguished by a named probe. The primitive unmarked exchange cannot select a participant. Even one ordered product permits three factorizations. The historical [Direction](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/obl-direction-29580/Direction.obl) and [Order](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/obl-direction-29580/Order.obl) programs passed again, including the distinct ordered readings 1 and 0. Here the two chosen actors are mutually silent. Their grade actions commute, so the historical order test has lost its premise.

**Question.** What is the finest static grade tag that can persist through every permitted command without revealing a movement inside a protected orbit? For the [Master II spectral experiment](../../routed/branches/SILENCE.md) in its minimal lift, a deterministic grade-only tag may escape exactly when it is invariant on every A and C edge. Each such grade edge is realized on some basis pair. Identifying every edge identifies every path. This asks for a grade orbit identifier. It does not authenticate a bearer or certify that a command occurred.

On the original eight the exact answer is **70 orbit labels**, **seven output bits**, **seven raw linear probes** and **one shared Boolean product**. When the [optimal signed auxiliary value](../../routed/LIFT.md) j is already computed, the audit needs **zero additional products**. Uniform counting on grades leaves 14/15 bits of grade uncertainty given the complete audit.

### General theorem

Let B be a nondegenerate binary alternating form in n=2m dimensions, n≥4. Fix its quadratic refinement q with sum of (−1)^q equal to σ2^m, and put X={x:q(x)=1}. Take r≥1 linearly independent, pairwise B-orthogonal actors aᵢ in X and issue any finite word of their F18 turns. Let K be their span. For a deterministic invariant record L let ambiguity be the maximum number of **orbits** in any one fibre on X.

1. The minimal alphabet at ambiguity one has size
   M = (3ʳ 2^(n−2r) − σ 2^(m−r))/2.
   The exact fixed binary length with arbitrary encoding is ⌈log₂ M⌉.
2. With free affine operations on the grade bits and at most k shared binary products, the least ambiguity over all invariant outputs of any finite length is **2^max(r−1−k,0)**. All outputs may share products in any acyclic order.
3. For full recovery of the orbit the least number of fixed linear probes of x, even with arbitrary postprocessing, is **n−1**. The bound can be met simultaneously with r−1 products, giving n−1 output bits. This output length need not minimize arbitrary encodings.

**Proof.** Write hᵢ=B(aᵢ,x) and w=weight(h). Since all hits are invariant and the actors are independent, the orbit has exactly 2^w elements. In a coset x+K,

    q(x+Σ dᵢ aᵢ) = q(x)+Σ(1+hᵢ)dᵢ.

For h other than all ones exactly half of its 2^(n−r) elements are odd, by translation in an inactive direction. The remaining h has 2^(n−r−1)−σ2^(m−1) odd elements by subtraction. Summing these counts divided by 2^w uses Σ_h 2^(−w)=(3/2)^r and proves part 1. A minimum alphabet is attained by indexing the orbits.

Take n−r probes with common kernel K and r−1 more coordinates pᵢ dual to all aⱼ, omitting the last one. Output the first probes together with

    zᵢ=(1+hᵢ)pᵢ,   i=1,…,min(k,r−1).

Each hᵢ vanishes on K and so is available from the first probes. The guarded probes are invariant. Inside a coset, the inactive coordinates alone determine the orbit. The charge equation fixes their total parity. If some inactive coordinates are still hidden this removes one remaining bit, giving the claimed upper bound. If none are hidden the orbit is already known.

For the lower bound the coset a₁+K consists of jointly silent grades before charge restriction. Its 2^(r−1) odd points are distinct singleton orbits. Every invariant affine function has linear part killing K. In fact for each i some x in X has hᵢ=1, since the degree 2^(n−2)−σ2^(m−1) is positive. For any family of invariant outputs their span modulo affine functions has dimension at most k, because each gate adds at most one column. On the silent coset the subspace of invariant affine functions restricts to constants. Thus the span of the restricted outputs modulo constants has dimension at most k, yielding at most 2^k labels there. Pigeonholing proves part 2.

For part 3 let D be the common kernel of the probes. Every nonzero difference occurs on X, in (2ⁿ−2σ2^m)/4 ordered pairs by expanding the two odd indicators and shifting the quadratic sum. A difference outside K joins distinct orbits. If d in K uses two or more actors, take h with exactly two zero positions, both within its support. At least one x in X has those hits. Now x+d is odd by the charge equation and its inactive coordinates differ. Therefore no such d can be in D. A subspace consisting of zero and single actors has dimension at most one. This proves part 3. ∎

The linear probe list is chosen by elimination in O(n³) binary field operations. A dense explicit matrix implementation on a multitape Turing machine can use O(n⁴) bit steps by scanning O(n²) stored bits for each of O(n²) row operations. Evaluation of the displayed record uses O(n²) binary operations. A shortest relabeling is a separate encoding task. Neither enumeration of 2ⁿ grades nor the existence of a nonuniform selector is charged as a constant-time query here.

## 2. What is supplied

Orthogonality, charge and sharp tests are distinct. The theorem starts after choosing a refinement and legal actors and assumes the complete odd case bank. It prices static observations on a known grade. Revealing a raw probe that changes within an orbit before calculating the final tag is unsafe. In particular, giving the decoder access to a varying comparison does not grant permission to send it to an outside recorder. New commands require repeating the edge test. Allowing **every** odd actor on J8 makes the action transitive. Indeed for B(x,y)=1 the odd actor x+y takes x to y, and two distinct silent grades have 24 common neighbours by the [production graph](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f4df5f9af2e26689f2ff2fbde1c09416ef673cae/new/joint-acquisition-frontier/CHARGED-PRODUCTION-MEASURE-20270102.md). Only a constant grade audit then survives all edges. A sensor with no common labelled frame cannot use these masks without further calibration.

## 3. Minimum repair on the eight

Following the [governing test](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/algorithm-20261223/ALGORITHM.md#L928-L1010) and [§4.1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/algorithm-20261223/ALGORITHM.md#L1143-L1215), replay starts with the native production tree from Master II. The reader evaluates both actual turns and all 120 comparisons, then the driver enumerates the orbits from those returned successors. The target is their ordered index. Among 32 invariant comparison probes the greedy increasing basis is 1,7,8,19,97,128. The native coverage test gives 54 labels and a first collision at indices (0,5), grades **1 and 7**. These two fixed points have identical safe affine answers. The missing distinction has both values on that fibre.

The driver tries each produced comparison under the inactive guard for actor 1. Of the candidates, 32 both resolve the twin and remain invariant. The first is 34. Put p=B(34,x), f=B(2,x), j=f+h₁p. Then

    (1+h₁)p = p+f+j.

Both spellings are checked, as are both coverage directions, failure under every output deletion and equality after native closure. The guard uses the supplied unit. The shared spelling assumes access to j and the two comparisons at the current grade. Its intermediate operands may not escape. This same output repairs the sixteen silent doubletons, leaving 32 singleton, 32 two-grade and six four-grade orbits.

**Critical exponential and entropy.** The 70 codes in seven bits force **every** nonzero difference by the [critical cover theorem](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/3-studies/memory-and-records/earlier/minimum-recovery/critical-cover/README.md). Equivalently a translate of 70 codes overlaps in at least 12 words. Here each difference occurs at least twelve times even counted as unordered orbit pairs, by [direct tally](replay.log). The audit distinguishes all orbit pairs while intentionally erasing 68 unordered pairs of distinct grades. Thus 127 reports, 128 available binary names and 70 used names have different meanings.

For the [equal-count convention](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/3-studies/memory-and-records/earlier/minimum-recovery/entropy/Counting.md), H(X|audit)=Ew=r(2^(n−2)−σ2^(m−1))/|X| by orbit sizes and the degree formula. On J8 this is 14/15 bits. Hence H(audit)=log₂120−14/15. On the two-point fair twin bank the six probes are [orthogonal to the difference](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/3-studies/computation/pnp-resume-01a29159/orthogonality/README.md), making the opposite target uncertain by exactly one bit. The added sign column is orthogonal to the constant there. These averages need a counting convention. The covering inequalities do not.

## 4. Next irreducible reduction

Can the shared spelling be enacted as a physical record with only the final invariant output escaping, each temporary comparison reversible and its source still bound after every use? Mere logical determination of j does not construct a recorder. An all-hit permanent transcript on the preparation itself is already excluded by [the earlier loading obstruction](../../routed/LIFT.md). With a larger command menu, recompute the connected components **before** buying the tag.

## Sources, corrections and complexity

The [ledger](delta.json) compares the [last Master II sample](../../routed/refs-final.tsv) with [this intake](../refs-in.tsv), replacing only its own earlier tip by the completed Master II release. Seven of 52 heads changed, 30 distinct incoming commit IDs including merged history and 244 net paths counted by branch. An incoming object reachable through a merge can have been seen earlier on another head. Every title and path count is mechanical inventory. Proof review was selective.

* [Claude framework audit 18](https://github.com/WILLxORxBILLY/obelisk-everything/blob/bc7803c13f13f28cb217796a8de477b12caca898/framework-20261223/closure/PRIMITIVE-CLOSURE-AUDIT.md) expressly retains the real-frequency premise in the conditional time-signature argument. [Atlas 11](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2f54241cf3c2a056275edd1ed4b3a6db663aaf6d/deep-pass-20261222/visual-atlas/RESULTS.md) now uses convergence at complete rounds and a conditional full-run limit in Proposition 13. Read the audit conclusion and compared the atlas theorem revisions. Our equal-count convention does not supply a limit on a freely ordered run.
* [Turok’s rank-eight converse](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8ad5dc682a772105d2a1f0ea2e164fb81a417ccd/framework-20261223/checks/turok/joint-pauli/Pauli.lean) uses exactly this chart. Its field, square root of −1, paired comparison premises, nonzero sum of four labels and equality on every lifted conjugation are material hypotheses. Read the instantiation. A Mathlib rebuild was outside this replay. [Claude’s GM₂ note](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6b658af3cb75eb4926d106e218f86448e3dc91dd/deep-pass-20261222/candidates-20270101/CROSS-FAMILY.md) retains the paper 03 determinant premise. [Our extension](Marginal.md) proves a sharp trace estimate with a nonzero commuting skew block allowed. General W remains unresolved. The [historical paper dossier](../../history/README.md) retains the earlier priority corrections.
* [Fork report 26](https://github.com/WILLxORxBILLY/obelisk-everything/blob/50d438997cea195fe69162715aee8b94fe0c14a6/new/fork-beal/after/fives26/REPORT.md) leaves 4,453 versus 4,454 open. Its [14-coordinate layout](https://github.com/WILLxORxBILLY/obelisk-everything/blob/50d438997cea195fe69162715aee8b94fe0c14a6/new/fork-beal/after/fives26/probes/README.md) applies the exact shift-kernel obstruction even with final affine corrections. Cancelling the last product in a nonzero output parity leaves only twelve raw directions for a seven-product decoder, too few for the specified layout. Our raw-probe proof tests pair differences with no bypass correction. The newer report's condition of at least **two products taking earlier values** is weaker than needing two wholly unrestricted gates. With just one dependent gate, movement to the end is legitimate. For six gates with at least one free operand each, the [Master II qualification](../../routed/branches/CLOSING.md) on reordering still applies. Read the report, corner argument and selected shift proof passages. We have not verified the full solver.
* The [standard asymptotic theorem](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/3-studies/obl-language/fundamental-9d56c052/lean/StandardComplexity.lean#L1406-L1458) needs pairs escaping every fixed polynomial-time language eventually, separated by one NP language at every stage. Here there is a direct uniform algorithm for orbit equality under the stated promises. Compute h and solve for membership of x+y in the span of actors active at x. A nonlinear probe lower bound under a fixed record contract does not establish an escaping sequence. The [coordinated board](https://github.com/WILLxORxBILLY/obelisk-everything/blob/98474f95c671f7ba8bc43123c2b982c4122d6f6f/new/joint-acquisition-frontier/NEXT-IDLE-WAVE-20270102-0048.md) and [incoming physics links](../../incoming/20270102-physics-and-whole-board.md) are preserved alongside this branch sample.

### Reproduce

From this directory use the [historical build and declared dependency replacement](../../native/README.md), Git with the pinned objects, Python 3.12 with SymPy 1.14 and Lean 4.36. Set BIN to the absolute path of obelisk-lang.

```bash
set -eo pipefail
python3 -B replay.py "$BIN" | diff replay.log -
lean -DwarningAsError=true Audit.lean | diff lean.log -
```

The native executions are repeated byte-for-byte. The reversed challenge files fail at every reversed judgment with exit 2. The unreversed run exits 0. The graph and ledger are compared to regenerated versions. The [Lean log](lean.log) checks six declarations using at most propext. They cover the Boolean sharing, invariance, detection, list parity recovery and a directional derivative identity. The dimension arguments and matrix estimate are written proofs. No current-session verification of every historical proof is claimed.
