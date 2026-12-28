# Referee check: `nineteen-mode-and-single-graph`, cubic width curve, `sp-cocycle-lean`, `lean-ceiling`

17 December. Read-only. The four parent folders were copied to scratch so relative manifests resolve, and the 279 package files were hashed. No `lean` or `lake` process ran (Wave 7 in progress); Lean was audited as source text against saved logs, and only single-threaded Python was run. Five independent readers took one part each.

## Verdict

- **Overlap bound and Harper for rank ≤ 8 in every dimension: correct.**
- **Graph G is valid, so (P) holds for the Cl₁₀ 3×7 matrix: correct.** The disk and neighbourhood results are proved but worded too broadly.
- **Cubic width curve: correct as far as re-derived.** But every lower bound for m ≥ 3 rests on hand proofs only; Lean covers the quadratic law and an abstract step.
- **Symplectic population: all four claims faithfully in Lean, for all sizes.** The mathematics is classical.
- **Stabilizer ceiling: the 16.829440% bound is a genuine exact Lean theorem over the formal class.** The witness is not linked to it in Lean, the cocycle bound is the textbook one, and the class is wider than "stabilizer".

## 1a. `nineteen-mode-and-single-graph/harper.md`: the overlap bound

- **Proved, in any finite dimension:** S = Σᵢ‖E*γᵢF‖² ≤ min(2rs, rs + r + s) for isometries E, F in opposite parity sectors. Every step was re-derived by hand. 2rs is trivial; rs + r + s comes from stationarity at a global maximum.
- **Consequence:** τ(P·N(P)) ≥ τ(P)·log₂(1/τ(P)) for every nonzero even projection of rank ≤ 8, in every n. The overlap bound stays below the Harper bound for every split with r + s ≤ 8; equality holds at R = 1, 2, 4, 8.
- **Also proved:** even two-level spectra with smaller multiplicity ≤ 8 satisfy the edge inequality.
- **Numerics, n = 4 to 8, every split:** no excess beyond 2.5 × 10⁻¹⁴ (rounding). Equality is attained at (1, s), (2, 2) and (4, 4); the (2, 6) case at n = 8 did not fully converge.
- **"R = 16, n = 68" is correct.** The refereed compression note sharpened the cutoff to 4^(k−1) + k (68 at k = 4) from the earlier 4^(k−1) + k + 1. Rank 16 is open for every n ≥ 8. Settling it at n = 68 would settle rank 16 in every dimension, but not universal Harper.
- **Minor.**
  - The README headline omits "even".
  - Its two-level sentence omits three conditions the notes state: zero counts as a value, the density must be even, and (P) needs a further Jensen step.
  - `harper.py` checks only seven frames exactly; `verify11.py` is one certificate at n = 11, correctly called redundant. Universality rests on the hand proof.
  - Harper bounds the internal weight S/2, not the crossing weight.

## 1b. `graph.md`, `extensions.md`, `triples.md`

- **G is valid.** Each of the 49 rows is a 2×2 mutual information, hence nonnegative. The rows sum exactly to H − Σ_edges F, since G is 5-regular; all 177 subset coefficients match in exact arithmetic.
- **(P) holds for the Cl₁₀ 3×7 matrix** in this basis pair, for all probability vectors and supports. The mixture (16 recursive matchings, G and its relabeling, 2q ≈ 1.39222%) adds up exactly in all 256 entries. Unrestricted five-mode (P) remains open, as stated.
- **U(2) doublet disk: proved, worded wrongly.**
  - The 10 certified vertices all have x ≥ 1/2, so their hull does not contain the disk (for example (0, 1)).
  - The 10 negated vertices, from swapping labels 12 and 29, are needed. `extensions.md` says so in one sentence; `certify.py` does not check it. The reader checked it exactly.
  - The README's "Ten rational vertices cover the full disk" and "all ten disk polygon vertices" are wrong: the polygon has 20 vertices.
- **Open 2-basis neighbourhood: proved, but not around the original frame.** It is a ball of radius about 4.9 × 10⁻⁷ centred at a basis pair about 0.025 from the original. The constants were re-derived.
- **`triples.md`.**
  - The fixed-coordinate-line theorem is proved; this family does not contain the original frame.
  - The 21-orbit facet description relies on the authors' completeness check, which passes; an independent enumeration did not finish.
  - The 256 exact pairs were reproduced.
  - Both triples free is open, as stated.

## 2. `multi-output-amortization` and `obelisk-sink-reduction`

**Model:** XOR-AND circuits counting AND gates only, a panel of at most w affine outputs, an arbitrary unbilled decoder. F_m = ⊕ aᵢbᵢcᵢ on 3m variables.

| Claim | Proved how | Check |
|---|---|---|
| J₁(F_m) = 2m | hand, all m | re-derived; SAT confirms m = 1, 2 |
| J₂ = 2m, J₃ = 2m − 1 (m ≥ 2) | hand, all m | re-derived; m = 2 verified earlier; m = 3 not machine-checked |
| J_w = 2m − ⌊2(w−1)/3⌋ (w ≤ 3m − 2), then 1, 0: lower bound | hand, all m | re-derived step by step (restriction, McEliece divisibility, Gauss-sum expansion, mod-4 rigidity); consistent at m = 1, 2 (2,1,0 and 4,4,3,2,1,0) |
| same: upper bound | hand plus Python, m ≤ 6 | independent constructions match for m ≤ 5 |
| quadratic law J_w = k − ⌊(w−1)/2⌋ | Lean, at circuit/panel level | matches |
| coset-restriction type bound | Lean (`coset_bound`, `operand_types`) | matches; for F_m it gives only about s ≥ (3m − w)/2 |
| cubic curve | not in Lean | |

- **Main gap.** For m ≥ 3 every cubic lower bound rests on written proofs only. No Lean proof, and no script checks any lower bound for m ≥ 3; the scripts check upper bounds and lemma ingredients.
- **Overclaim.** The REPORT says "the finite checks exercise the written proof and impose no upper cutoff". They exercise upper bounds only.
- **`Sink.lean`'s `signedRigid`: the hypotheses carry the circuit content.** The expansion, the mod-4 identity and the rank bound are all assumptions.
- **Audit.**
  - No forbidden tactics.
  - `Width.lean`: standard axioms, warnings as errors, no warnings.
  - `Sink.lean`: `maxHeartbeats` 2,000,000; a 32-case `decide +kernel`.
  - In (A), `replay.log` is older than the final `lean.log`, which postdates the source.
- **Novelty.** c∧(F_m) = 2m is likely folklore (restriction plus divisibility). The free-decoder width curve is plausibly new but niche (reader confidence about 60%).

## 3. `Otherness-Actuality/Population/sp-cocycle-lean`

| Claim | Lean theorem | Status |
|---|---|---|
| displacement-rank parity d(gh) ≡ d(g) + d(h) mod 2 | `orthogonalParity` | matches; covers orthogonal spaces of dimension ≥ 8 only (2m ≥ 6 is assumed on the smaller space) |
| seven lifted transvections over an isotropic 3-space multiply to T_r ≠ I | `anyFlat` | matches; any order |
| uniqueness of the lift L_x = T_[x]·T_r | `populationUnique`, `onTurns` | matches |
| ker(push) = {0}, or {0, all-ones} when 4 divides N | `edgeKernel` | matches, both directions |

- **All for every qualifying size, not by computation.** Independent GF(2) computations agree: all 135 isotropic 3-spaces at 2m = 6, random samples at 8 and 10. At m = 2 there are two different lifts (groups of order 720), which confirms m ≥ 3 is needed.
- **Classical mathematics** (reader confidence high).
  - (a) is Dickson's invariant.
  - (c) amounts to Sp(2m, 2) having no nontrivial map to Z/2 for m ≥ 3 (simplicity).
  - (b) is a one-line identity; at m = 3 it is −1 in the E₇ Weyl group as a product of 7 orthogonal reflections.
  - (d) follows from the definitions.
- **Minor.**
  - "Composed with Collective.iffTest" is a round trip with no content.
  - The README says three v7 modules are imported; the source imports two Mathlib modules plus `Transvection` and `Collective`. The provenance hashes do not cover those, though neither changed after the compile.
- **Audit.** No forbidden tactics or raised limits; 155 axiom lines, standard axioms, no warnings.

## 4. `public-record-magic-limit/lean-ceiling`

| Claim | Status |
|---|---|
| 16.829440% ceiling for all stabilizer strategies with unlimited memory | matches: the exact rational 13148/78125, proved for every flag set, memory size, reader and block structure; all 185 dual inequalities kernel-checked. The reduction from operational stabilizer encoders to the formal class is a written argument (judged correct and standard) |
| LP optimum attained | narrower: at the LP level; the construction is prose |
| 23.807681% three-qubit witness | the number is correct (exactly 0.2380768072, all 28 pairs; the explicit 128-input instrument is trace-preserving); but `threeQubit` proves facts about integer sums only and builds no instrument in the ceiling's model, so "hence strictly above the stabilizer ceiling" joins two unconnected facts. `Function.Injective levels` is vacuous |
| (n − d + 1)·V² ≤ 1 | narrower: Lean proves k·r² ≤ 1 for k abstract anticommuting involutions (the textbook bound); k = n − d + 1 and the physical link are not in Lean |
| δ_c = 0 | not in Lean; it just says contrast ≤ k^(−1/2) → 0 |

- **The class is wider than "stabilizer".** The bound needs only flat magnitude on an affine support with arbitrary phases, so it also binds hypergraph and T-phase states. The witness wins through unequal amplitudes, not "magic" in general.
- **Minor.** Lean covers only n = 8, ε = 1/5. "50 theorems" is 24 results plus 26 helpers.
- **Audit.** No forbidden tactics. Standard axioms; timestamps consistent. `Obelisk.Primitives` (the locked core file) is imported but unused.
- **Novelty.** Flat amplitudes on affine supports (Dehaene–De Moor; Van den Nest) and the anticommuting bound are classical. The separation on this task looks new but elementary (moderate confidence).

## Limits

- No Lean was compiled; kernel acceptance is taken from saved logs.
- Native and engine binaries were not run.
- Optimizations are local searches up to n = 8.
- Imported refereed results (compression, product equivalence, recursive-matching validity) were taken as given.
- Novelty judgements are from memory, without a literature search.
