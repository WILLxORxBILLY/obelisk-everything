# The last reversible step

**An exact conditional choice, and an obstruction to compulsory time.**

In a family of two perfect combinations on 90 occurrences, an unmarked comparison record reaches a state where precisely one strict, symmetry-respecting enlargement preserves the origin. One step later no such enlargement exists. Retaining every possible comparison as an unmarked set can destroy the recoverability of the very pair that generated it.

## The recovery law

Throughout, use **Obelisk.recovery_iff_constant_on_fibres** from [Obelisk/Recovery.lean](Obelisk/Recovery.lean). For a reading r and target T there exists an exact decoder on reachable readings iff

    r(x) = r(y)  implies  T(x) = T(y).

Every collision and repair price below is for this test, with T the actual unordered original pair on the same occurrences. For a pre-erasure side label s apply that very theorem to (r,s). An r-fibre with h different targets requires h distinct label values there. Conversely, if no fibre has more than h targets, number its targets independently within each fibre. The augmented reading is constant in target on each fibre and the theorem gives recovery. This is a minimum classical alphabet with a fixed codebook, not a claim that abstract numbering is an equivariant instrument. A native marking construction is given separately. Side information computed only after erasure cannot help.

## 1 · The stationary witness theorem

Represent each possible origin by x. If r recovers x, then id ∘ r has exactly the same fibres. By Obelisk.recovery_iff_constant_on_fibres it still recovers x. All future comparisons remain computable whenever they were computable before. Even a requirement that every comparison be available admits a static table of the corresponding functions. It says nothing about when any function is invoked.

The witness also works at each of the two local records separately. Holding both unchanged keeps their local ambiguity and joint recoverability. Thus the impossibility of forgetting globally does not oblige the system to move. This argument applies without first assuming a time parameter. Once transitions are allowed, identity is one admissible transition.

## 2 · The comparison family

Write Rᵢ for the matching joining eₓ to oₓ₋ᵢ on two lists indexed modulo 45. Each list has 45 occurrences. The original pair is {R₋₈,R₈}. Their alternating overlay is a single cycle because 16 is a unit. The lists and the scale are proof coordinates. Any alternating 90-cycle has this form after renaming.

Compare two matchings by going halfway around each alternating component to pair opposite occurrences. Denote this operation by ★. Two alternating steps translate the even list by j−i. The half-length m = 45/gcd(45,j−i) is odd. After m steps the partner index is i−(m−1)(j−i)/2 = (i+j)/2 modulo 45. Hence Rᵢ ★ Rⱼ = R₍ᵢ₊ⱼ₎/₂, where the whole subscript is the modular midpoint.

A balanced sixteen-leaf tree with 8+j leaves of index 8 and the others of index −8 produces j. Taking j = ±3, ±5 gives the two reflected local records. Their generated subgroups have orders 15 and 9. Each loses the original slope even if the center is known. For example, multiplying by 16 fixes ±3 and multiplying by 8 fixes ±5 as a set, while each changes ±8. Those are explicit equal-reading, unequal-target witnesses under Obelisk.recovery_iff_constant_on_fibres. Jointly the signs agree because 15 and 9 share 3, and the lcm is 45. In detail a multiplier preserving both pairs must be ±1 modulo 15 and ±1 modulo 9, with compatible signs modulo 3. It is therefore ±1 modulo 45. The two pairs can be distinguished even after removing their slot names by their different orders.

**Why the coordinate calculation covers arbitrary relabellings.** Close the initial set under ★. The result is the full family F of 45 matchings, as also seen below. Every later set here still generates F. A relabelling carrying one such set to another carries its closure with it. On a fixed F, every induced permutation f preserves midpoints. Subtract f(0) to obtain g. Then g(x/2)=g(x)/2, so g(2x)=2g(x), and doubling a midpoint proves additivity. Thus f(i)=v+ui for a unit u. Conversely eₓ ↦ eᵤₓ and oₓ ↦ oᵤₓ₋ᵥ implement each affine map. Within a fixed F the origins are exactly

    T(v,u) = {R_(v−8u), R_(v+8u)}.

The midpoint identifies v and 8 is invertible, so u is determined up to sign. There are 45 × 12 = 540 targets. Different F cannot collide in any reading below because taking closure reconstructs F. This is a computation over actual aligned origins, not a count of abstract shapes.

## 3 · The four holes theorem

**Added dynamics.** Let M(S) contain every midpoint of two entries in S, allowing repetitions. Retain only the resulting set. Thus S is included by idempotence, but old and new entries have no age, multiplicities, provenance, ports or persistent labels. Even the split into sectors is absent. Each next round is an additional scheduling rule. The alternative of retaining the expression tree has different fibres.

Starting at S₀ = {±3,±5}, the following are exact in the reference coordinates.

| Round | Size | Contents |
|---|---:|---|
| 0 | 4 | ±3, ±5 |
| 1 | 9 | 0, ±1, ±3, ±4, ±5 |
| 2 | 21 | 0, ±1 through ±5, ±18 through ±22 |
| 3 | 41 | all except ±6 and ±17 |
| 4 | 45 | all |

Each row follows by taking pair sums and multiplying by 23 modulo 45. The finite calculation is reproduced by [replay.py](replay.py), including a direct traversal of every alternating component. All four missing entries are currently available as interactions, since 0 paired with 12, 33, 34, 11 produces 6, −6, 17, −17 respectively.

From S₃ recover F by closure and take its four missing entries. Their mean is the center v since 4 is invertible. The pair of offsets of additive order 45 is ±17u, and the other has order 15. Invert 17 and multiply by 8 to obtain the target. These constructions respect coordinate changes. They can be computed by ★ and equality tests since doubling about a known center is inverse to halving on the finite family. Earlier sets recover S₃ by repeated M. By Obelisk.recovery_iff_constant_on_fibres every reading through round three therefore has one target per fibre.

## 4 · The forced extension theorem

Assume a deterministic renaming-equivariant update on the unmarked S₃ alone, retaining every present matching, adding only accessible matchings within F, with no external mark, arbitrary ordering, coin or side information. Require exact recovery and **strict** enlargement. These last constraints define the problem. They are not pairing identities.

Reflection about v preserves the input, so the added subset must be a union of the two reflected pairs. Both pairs are individually definable by their orders. The four options are exhaustive. Here ±d means v±du.

| Addition | Missing afterwards | Targets per reading | Minimum labels | Fixed bits |
|---|---|---:|---:|---:|
| none | ±6 and ±17 | 1 | 1 | 0 |
| ±6 | ±17 | 1 | 1 | 0 |
| ±17 | ±6 | 3 | 3 | 2 |
| both | none | 540 | 540 | 10 |

**Direct application of Obelisk.recovery_iff_constant_on_fibres.** For the first two rows the preceding ±17 decoder works. In row three the midpoint of the holes gives v, and their offset gives u up to sign modulo 15. The twelve unit representatives modulo sign split into four triples

    (1,14,16)   (2,13,17)   (4,11,19)   (7,8,22).

For each center every triple yields identical holes and three distinct original pairs. The augmented reading is constant in target on fibres exactly when the side label separates each triple. Its index within the triple suffices. In the final row F is independent of v and u. All 540 targets share the same reading. The augmented fibre test requires and permits 540 labels, one per target. These labels must be supplied before the merge. For the three-way case a single marked matching v+u would depend on a sign convention. The abstract label count makes no such physical convention necessary for the lower bound.

Only adding ±6 gives strict enlargement and recovery. The choice fixes the new **set**, not a unique microscopic pair of operands. At the resulting 43-entry state reflection exchanges the last two holes. Any further strict equivariant enlargement fills both. It cannot preserve the origin without additional memory. Ordinary all-pairs closure would skip the safe intermediate and go directly from 41 to 45.

**Native repair at saturation.** Against Obelisk.recovery_iff_constant_on_fibres, one distinguished entry of F has only 45 choices, so it cannot separate the 540 targets. Two unordered marks suffice. Distinguish the pair ±17 as it is filled. Its midpoint and invertible offset recover the origin, making the augmented reading target-constant on every fibre. Thus precisely two distinguished matching entries are necessary and sufficient in this marking model. Neither is an original edge. All 540 admissible marked pairs are realized. This is a representation of the required information, not a prediction that marks appear.

## 5 · The reversible growth theorem

Take any two deterministic readings r and s of the origin that both recover it. Equality of r implies equality of origin, hence equality of s, and conversely. Applying Obelisk.recovery_iff_constant_on_fibres in both directions gives decoders between the reachable readings. In particular the safe 41 → 43 transition can be undone by reconstructing the origin and regenerating the 41 entries. Its inverse is equivariant on the image. Alternating the two maps provides a genuinely changing reversible model if deletions are allowed.

For an arbitrary deterministic update k on readings, Obelisk.recovery_iff_constant_on_fibres says exactly that reversal on the reachable image fails iff two different prior readings merge under k. Every later function of that merged state remains equal on the witness pair. In this experiment all readings are functions of the origin, so such a merge defeats exact persistence. In a larger system an unrelated detail may be lost while this target survives.

Strict inclusion orders the permitted growing records and rules out cycles by cardinality. It is a chosen orientation of the update rules. It does not supply an information-theoretic arrow. The safe move is reversible and the irreversible moves violate the demand. If both unmarked strict progress and exact persistence are imposed forever, there is no model in this finite family.

## Verification boundary

[Arrow.lean](Arrow.lean) imports a byte-identical local copy of the v7 core recovery theorem. It proves the stationary witness, persistence of failure, finite repair criterion, exact 3 and 540 prices, unique strict choice, single-mark obstruction, mutual recovery and irreversible-merge equivalence. The concrete Lean readings are normalized fibre indices. Index 12v + j uses the twelve representatives above in order, so the coarse reading is integer division by three. The matching-to-index identification is a written proof and exhaustive Python check, not kernel formalized. No claim of an autonomous physical clock follows.

Run `sh check.sh`, `python3 replay.py`, then `node test.js` here. Lean uses 4.36.0, one job, warnings as errors. The Python script regenerates the offline [interactive figure](index.html) from template.html. The display check tests all 548 selectable cases in a mock DOM. The screen layout was also checked in headless Chrome. See [Lean output](lean.txt), [matching checks](checks.txt) and [display checks](interface.txt).
