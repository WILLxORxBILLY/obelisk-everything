# Statement and Proof Scope (`DEPARTURES.md`)

This file records the exact boundary between each standalone `Challenge.lean`
specification in this repository and its companion manuscript. Every
`Challenge.lean` file imports only `Mathlib.*`, states all definitions used by
its theorems, and is checked against `Solution.lean` by `lake comparator` and
`leanchecker --fresh` under Lean `4.36.0` using only `propext`, `Quot.sound`,
and `Classical.choice`.

## 1. `parity-wyner` (*Wyner Common Information of Noisy Parity*)
- **Formalized in `Challenge.lean` (`7` theorems):**
  `decomp_nonempty`, `wyner_eq`, `wyner_pair`, `unique_tangent`,
  `wyner_explicit_unique`, `finite_attainment` (including explicit optimality
  `∀ D', info D ≤ info D'` over all finite auxiliary decompositions), and
  `kappa_div_tendsto`.
- **Written deductions in the manuscript (not part of `Challenge.lean`):**
  - The Carathéodory / support-counting bound `|W| ≤ 1 + 2^(n-1)` on the size
    of an attaining auxiliary alphabet (Lean quantifies over arbitrary finite
    types `[Fintype W]`).
  - Uniqueness of the minimizing chord and strict-convexity characterization of
    the equality cases for optimizing mixtures.
  - Activation asymptotics as `n → ∞` beyond `kappa n / n → log 2`.

## 2. `hc4-nine` (*2-adic Walsh divisibility and the multiplicative complexity of small cycle polynomials*)
- **Formalized in `Challenge.lean` (`4` theorems):**
  `noEight` (no ordered XOR-AND circuit with `s ≤ 8` products and scalar affine
  output computes `hc4`), `noSevenTwo` (no ordered XOR-AND circuit with `s ≤ 7`
  products, two affine outputs, and an arbitrary Boolean decoder `f : Pair → K`
  computes `hc4`), `nine_gate_witness` (an explicit 9-product circuit for
  `sample`, together with `∃ x, sample x ≠ hc4 x`), and `hc4_upper` (an
  explicit 15-product circuit computing `hc4` on all `4,096` inputs).
- **Written proofs and finite computations in the manuscript:**
  - The 20-arc five-vertex bounds `J_1(HC_5) ≥ 16` and `J_2(HC_5) ≥ 15`.
  - The multi-output disjoint-cubic non-amortization curve
    `J_w(F_m) = 2m - floor(2(w-1)/3)`.

## 3. `rectangular-harper` (*Sharp Complex Schatten Contractions and Quantum Harper Inequalities on Even Clifford Algebras*)
- **Formalized in `Challenge.lean` (`4` theorems):**
  `rectangular` (`S(E, F) ≤ min(2rs, rs + r + s)` for arbitrary self-adjoint
  Clifford generator families and orthonormal frames), `rankEight`
  (`S(E, F) * log 2 ≤ (r + s) * log (r + s)` for `r + s ≤ 8`),
  `projectionHarper` (quiet orthogonal-frame energy inequality for
  `0 < r + s ≤ 8`), and `projection_witness` (rank-two Pauli attainment).
- **Separate formal modules & written proofs in the manuscript:**
  - Identifying the abstract frame energy `G.energy E F n` with the normalized
    number-operator trace `Tr(P N(P))` in the irreducible `2n`-generator
    representation, and the reversal proof for density `p ≥ 1/8`, are written
    proofs in the manuscript.
  - Complex even-subalgebra Schatten contractions (`2 → 4`, `2 → 3`, `3/2 → 2`)
    and modified logarithmic Sobolev entropy rates are proved in the manuscript.

## 4. `two-port-visibility` (*Carrier-Algebra Memory Undercut, Fusion-Index Locking, and `2d+1` Confinement Horizons in Monitored Quantum Processes*)
- **Formalized in `Challenge.lean` (`4` theorems):**
  `twoPortVisibility` (`ker E_{2d+1} = total`), `visibilityAfter`
  (`ker E_n = total` for all `n ≥ 2d + 1`), `twoPortHorizon`
  (`settles d (horizon d) ∧ horizon d ≤ 2d + 1`), and `clock_witness`
  (six-site cyclic shift at site dimension `d = 1`).
- **Written proofs and finite checks in the manuscript:**
  - The matching single-`6d`-cycle permutation lower-bound construction proving
    `horizon d = 2d + 1` for all `d ≥ 1`.
  - Monitored stochastic schedule divisibility (`scheduleIff`), carrier-algebra
    memory undercut (`M_2 ⊕ M_2 → M_4`, `1 → h_2(1/4)`), and Tambara–Yamagami
    fusion-index locking.
