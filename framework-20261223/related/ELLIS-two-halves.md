# Two charge planes

Agent-written, Dec 26, 2026, by the Ellis session (third run). Rewritten Dec 27 by the Pusey session, in Obelisk's own words and premises, at Billy's request. The first version is in `not-obelisk/ellis/ELLIS-two-halves.md`.

**[Lean]** = `checks/EllisHalves.lean` and `checks/EllisGravity.lean` (Mathlib). **[.obl]** = `checks/ellis/obl/third/T1` to `T4`. **[Mine]** = a reading.

---

## What is shown

1. **With two charge planes, the charged profiles fall into two halves that are silent to each other.** With one plane, or with three or more, they do not.
2. As real matrices, the 6 charged words are the antisymmetric ones and the 9 uncharged words are the symmetric ones with trace 0.
3. A full silent set of two planes leaves one direction of four alone.

Section 4 sets this beside Einstein's equation. That is a comparison. It rests on premises that Obelisk does not have.

---

## 1. The frame

F4 lets the rank be any even number from 2, and F8 calls the four-charge plane the r = 2 building block. So a start may have two planes. How many it has is a fact of the start (step 56).

Two planes have 16 profiles (step 66):

| Profiles | Count | Charge |
|---|---|---|
| neither | 1 | uncharged |
| on one plane | 6 | charged |
| on both planes | 9 | uncharged |

## 2. Why two is special

The six charged profiles are two sets of three. Inside a set all are other. Across the sets all are silent. No charged profile is other to both sets at once. [Lean: `two_planes_two_halves`; .obl: T1, T2] Fuse one of each set, and the result is uncharged; all nine arise so, each in one way. [Lean: `nine_uncharged_are_pairs`]

**With three planes or more, any two charged profiles are joined by a third that is other to both.** So nothing can be fenced off, and no plane or group of planes is a level by itself. [Lean, every size: `one_charged_between`, `no_halves`, `no_level_between`; .obl: T3, all pairs of the 36 for three planes]

*Why.* Suppose no charged profile is other to both x and y. Then the profiles silent to both must all be silent to each other. A set like that fills at most half of the dimensions. But only two conditions were imposed, so it has at least all dimensions but two. Both can hold only up to four dimensions, and that is two planes.

## 3. The words as real matrices

Take signed words (step 26a), with every charged word squaring to −1 (step 28). For two planes they can be written as real 4 × 4 matrices:

- Sums of the six charged words are exactly the antisymmetric matrices. [Lean: `charged_words_are_turns`]
- Sums of the empty word and the nine uncharged words are exactly the symmetric ones, each in one way. The nine alone give trace 0. [Lean: `uncharged_words_are_symmetric`, `table_unique`, `table_trace`]

**A full silent set of two planes** matches all three meanings (step 66). As matrices it leaves one direction of the four alone. One member by itself splits the four directions two and two. [Lean: `full_set_is_one_direction`, `one_member_splits_two_two`; .obl: T4] Half the sum of the empty word and the three members is diag(−1, 1, 1, 1). [Lean: `metric_is_full_set`]

The count, one and three, is forced. That the one is time and the three are space is only a name.

## 4. A comparison with physics

Give a number to every pair of charged words, and fuse the words of each pair. [Lean: `ricci_is_fusion`, `fused_is_table`]
- Pairs inside one plane leave only one number, the trace.
- Pairs across the planes come through whole: nine numbers.

> **The fusion is a multiple of the metric exactly when no entry joins the two planes.** [Lean: `einstein_iff_silent`; for diag(−1, 1, 1, 1): `einstein_iff_silent31`]

In physics such a table is curvature, its fusion is Ricci curvature, and the statement is Einstein's equation for empty space at one point. What the fusion hides is the Weyl part. [Lean: `weyl_is_hidden`]

**What this needs and Obelisk does not have:** that the four directions are those of space and time, that the table is curvature, that curvature follows matter, and more than one point. So it is not a derivation of gravity, and it is no result of the chain.

*Set aside:* the first version also had a section on observers who compare energy densities, and one on Λ. They are true statements about tensors and rest on nothing in Obelisk. They are in `not-obelisk/ellis/`, with `EllisObservers.lean` and `T5_lambda.obl`.

## 5. What is known

- The two halves in four dimensions, and "Einstein exactly when the halves do not mix": Singer and Thorpe (1969). For real spacetime: Montesinos and González, arXiv:2501.11948.
- That turns do not split in other dimensions is standard. In bits, the one exception among groups of this kind is Dieudonné's (1955).
- Two quantum bits and Lorentz geometry: Samuel, Shivam and Sinha, arXiv:1801.00611. Their dictionary differs from this one, so the reading is not unique.

## 6. What is supplied

1. Two charge planes in the start (F4, F8, step 56).
2. The sign bit (step 26a), and that charged words square to −1 (step 28).
3. For section 4 only: everything listed there.

**Checked again on Dec 27, after the rewording:** T1 to T4 pass. They use `compare`, so they ran on the stand-in core. T1 to T3 are written by `third/gen.sh`, which still gives the same files. Both Mathlib files compile.

## Sources

- I. M. Singer, J. A. Thorpe, "The curvature of 4-dimensional Einstein spaces", in *Global Analysis: Papers in Honor of K. Kodaira* (1969). Not read; quoted from later papers.
- M. Montesinos, D. González, "Trace-free Einstein gravity as two interacting constrained BF theories", arXiv:2501.11948 (2025).
- J. Samuel, K. Shivam, S. Sinha, "Lorentzian geometry of qubit entanglement", arXiv:1801.00611 (2018).
- J. Dieudonné, "Sur les générateurs des groupes classiques" (1955). Not read; quoted from arXiv:2110.02851 and arXiv:1903.09904.
