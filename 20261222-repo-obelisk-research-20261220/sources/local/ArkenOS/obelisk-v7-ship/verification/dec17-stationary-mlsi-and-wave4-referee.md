# Referee check: `stationary-and-mlsi` package and the words of commits `3737f335`, `8af03847`

17 December. Read-only. The package was copied to scratch and hashed; all code ran on the copy. The referee read `density.md` and re-derived its main chain by hand; four independent readers took one piece each. The commits were read with read-only git; no Lean was built.

## Part 1. `obelisk-v6-wt/fourth-moment-all-n/stationary-and-mlsi/`

**Verdict: no mathematical error found.** Defects are of labelling and reproducibility only.

### `density.md`

| Statement | Note's status | Referee status | Worst numerical case (n = 1 to 5) |
|---|---|---|---|
| Δⱼ = ln 2 − χⱼ; M has row and column sums n, entries in [0,1] | proved | correct | errors ≤ 10⁻¹³ |
| (2) ½Σⱼχⱼ ≤ Σ M·F, by Golden–Thompson | proved | correct; integrals re-derived, zero eigenvalues covered | largest excess 3.5 × 10⁻¹⁴ over about 2,750 inputs |
| (3) ⇒ Σⱼ Δⱼ ≥ 2D | proved | correct (m ln 2 = 2 ln d and the factor ½ both right) | |
| One arbitrary block: factor 2 and Tr(Nρ ln ρ) ≥ 4D when one block has an occupation eigenbasis in any rotated frame | proved, pointwise | correct; Han's inequality used in the right direction | min ratio 2.0000 and ≥ 4.000 |
| Same on the whole even algebra for n ≤ 3 | proved | correct (the spin group acts as the full unitary group on a sector for n = 2, 3; only one block needs diagonalizing) | largest excess of (3): 2.7 × 10⁻¹⁵ |
| Extension to commuting-word eigenbases | proved | correct | 2 × 10⁻¹⁵ |
| Two disjoint coordinate sets; commuting words | proved | correct | |
| 2Δⱼ ≤ Tr[(ρ − Eⱼρ) ln ρ] | proved, faithful ρ | correct | |
| (3) ⇒ Ent(X²) ≤ τ(XNX) at X = √(dρ) | proved | correct; scalar inequality and its derivative verified | |
| Rank-one block; both ranks ≤ 2 | proved, pointwise | correct | |
| **Σⱼ Δⱼ ≥ (4/3)·D and D(e^(−tN)ρ) ≤ exp(−8t/(3 ln 2))·D for all even densities** | proved, given `cubic.md` | **correct** | observed minima 2.000 and 4.01 |
| Σⱼ Δⱼ ≥ mD/(m − 1); eigenvalue ratio ≤ e² gives rate 4 | proved | correct | |
| (3) for general eigenbases, n ≥ 4 | **open** | open; no counterexample in 880 optimizations (n = 4, 5, 6) | all converge to equality cases |
| Unrestricted factor 2 and rate 4 | **open** | open; no counterexample | |

The note opens with a correction that withdraws the earlier unrestricted factor-2 proof and states that the purification argument gives only constant 1. That matches the referee's earlier finding.

### `product.md`, `counterexamples.md`, `stations.md`

- **(3) ⇔ (P), including proper support faces: correct.** On weights from real even densities (n = 2 to 4) neither is violated; on abstract weights they fail together in every case tried, with the (P) sum equal to the exponential of the minimum defect of (3).
- **The counterexamples are genuine and exact.** Every value was recomputed independently in exact fractions and confirmed on dense matrices.

| | m = 16 | m = 24 (extended Golay) |
|---|---|---|
| E | 428749/32 | 134757/512 |
| L − 2E | −1088291/3744 | −3558537/69632 |
| G − 4E | +12414073097/1752192 | −173773257/4734976 |
| D/E on the same X | 0.729 | 0.709 |

  - L ≥ 2E is false on positive commuting elements, already at m = 16.
  - G ≥ 4E is false at m = 24 only; at m = 16 it holds. The note reports this sign correctly.
  - So the open sufficient inequality of `constant-one/stationary.md` is refuted, and that route to constant one is closed as stated.
  - Neither example is a stationary point, and D ≤ E holds on both, so constant one is untouched. The note and README say exactly this.
- **`stations.md`:** proved statements check by hand and on explicit matrices (m = 6, 8, 10); searches are labelled as evidence; open items are labelled open.

### Labelling and reproducibility

1. **`constant-one/entropy.md` still carries the withdrawn theorem with no erratum.** `density.md` says "No change to the original file is needed to apply this correction", but a reader of `entropy.md` alone sees "Theorem … hold in all dimensions". The withdrawal exists only in `density.md` and the README.
2. README: "sharp amplitude entropy on the one-block and small-rank classes" is proved only at the positive root X = √(dρ); `density.md` says so, the README does not.
3. `Tr(Nρ ln ρ) ≥ 4D` is stated without the faithfulness hypothesis its proof uses.
4. `run_checks.py` passes its five sub-checks, but its final hash stage needs the parent folders; "69 prior files byte-identical" could not be reproduced from an isolated copy. Its pinned hashes of the sibling notes differ from the copies refereed earlier (those notes gained definitions after that check).
5. No packaged script tests (3) on general eigenbases for n ≥ 4; `numerical.py` samples five states per n.
6. `witness.py` is exact (fractions, no logarithms). `independent.py` at m = 16 and `verify_codes.py` are floating point.

## Part 2. Words against registered statements

### `3737f335`, `core/ObeliskV6/Bridges/TwoBoundaryReadings.lean`

**The module backs every headline claim.** All 82 theorems are in `WALL.md` with standard axioms. Both directions of each "exactly" are registered and there is a registered witness.

| Claim | Backing | Verdict |
|---|---|---|
| "Prove the two-reading criterion" | `options_iff`, `short_iff` | match |
| "Two readings that disagree exist exactly for a regular Q₈ × C₂ history and bulk matching C76" | `options_iff` (`forces`, `two_exist`) | match; "C76" is the registered `twist` by the repository's naming |
| "Agreement on C versus AB determines agreement everywhere" | `distinguishing` | match |
| "At most two classes", "no third reading" | `at_most_two` | match |
| "No letter symmetry is assumed" | no permutation hypothesis anywhere | match |
| "Each legal kit shares a binary order observation with the history" (`STATUS.md`) | definition of `Reading` | **a requirement worded as a result**; false as a universal statement (`Privilege.independent` registers a legal kit with no shared bit) |
| "The C₄ ⋊ C₄ control with D₈ has exactly one" | `exact_one`, `readings_witness` | narrower: one specific decoration; not every D₈ decoration |
| "C_Q ≤ 1.5 bits" under "Majorana bound in every dimension" (`STATUS.md`) | written proof | qualifier "for parity-invariant mixtures" dropped |

Side items in the same commit, all handled correctly: Hastings and O'Donnell are now cited in the eight-mode paper (the diff against the reviewed copy is exactly those paragraphs); the gap in `arbitrary-n.tex` Theorem 3 is repaired by excluding k = 2 through spectral symmetry; the seven-mode commutator error is recorded and the shifted paper is no longer relied on; the sharp decay rate is called a numerical conjecture; the eight-mode result and the cubic bound are presented as written proofs, with nothing in `WALL.md`.

### `8af03847`, `ObeliskV6/Analysis/Substrate/Exterior*.lean`

**The words match the Lean statements closely and keep Lean apart from written proof.** 73 theorems in `WALL.md`, standard axioms, no `native_decide`.

- The statements are about actual complex matrices with Mathlib's trace, for any frame of m anticommuting Hermitian generators with traceless words; that hypothesis is proved for a concrete frame at every m. The local factorisation is symbolic and the lift to all m is a proved induction.
- Registered: the exact two-squares identity for the deficit (`even_deficit`); the weighted fourth moment for one uniform parameter (`even_weighted`); the fourth-moment bound in trace form for Hermitian even X (`even_E4`); |τ(Y³)|² ≤ τ(X²)³ (`even_cubic`); optimality of the per-letter attenuation (`sharp_rates`).
- Not registered, and labelled as written: complex even X, any Schatten norm, the 3/2-to-2 dual, the interpolation, the entropy inequalities, the C_Q bounds.

Mild points: the commit message's "weighted … identity" and "sharp trace endpoints" do not flag the uniform-parameter, Hermitian-only and trace-of-cube restrictions; `even_cubic` gives no 3-norm bound for any class of X (no positivity in the modules), which the README says; `weighted_fourth` bounds only the real part; the header of `ExteriorEndpoints` says "sharp" though sharpness is in `ExteriorSharp`; `sharp_rates` quantifies over coordinate inputs with no registered lemma placing them under `even_E4`'s exact hypotheses.

## Limits

- Optimizations are multi-start local searches; n ≤ 5 (a few runs at 6).
- Readers of the commits did not build Lean; guard files and `WALL.md` were taken as the record. That the registered `twist` is C76 was taken on the repository's naming.
- `failed-splits.md` and the graph, radial, partition and shared scripts were read, not re-run.
