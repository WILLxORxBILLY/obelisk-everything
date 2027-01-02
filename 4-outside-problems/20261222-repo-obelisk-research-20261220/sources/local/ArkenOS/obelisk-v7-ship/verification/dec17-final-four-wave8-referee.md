# Referee check: final four before Wave 8 (Harper/facets, HC₄, LCS incidence/triangle, separation/boundaries)

17 December. Read-only. Parent folders were copied to scratch and the six study folders frozen (491 files, SHA-256). No `lean` or `lake` process ran; Lean was audited as source text against saved logs, and only single-threaded Python was run. Four independent readers took one item each; the referee checked the flagged README lines and the integer-k arithmetic personally.

## Verdict

| Item | Verdict |
|---|---|
| 1 Rectangular Harper / Cl₁₀ facets | (a) Lean faithful, no hidden or vacuous hypotheses. (b) 3,208 squares and 1,782 facets confirmed exactly. (c) `dyadic.md`, `tensor.md` re-derive line by line. |
| 2 HC₄ kernel and scaling | (a) J₁(HC₄) ≥ 9 and J₂(HC₄) ≥ 8 genuinely proved over all `Dag 12 8` / `Dag 12 7`. (b) Circuits check. (c) J₁(HC₅) ≥ 16 is a valid written proof, not formalized. |
| 3 LCS incidence / triangle | (a) V ≥ 12: no gap found, but a long prose case analysis, not mechanized. (b) 128 ceiling verified, lower bound for general unitaries. Minimality narrower than it sounds. |
| 4 Separation / shell / boundaries | (a) Genuine, non-vacuous, narrower than the README in three places. (b) Both boundaries proved end to end for every m. |

## 1. `fourth-moment-all-n/dyadic-harper-and-lean`

- **(a) `RectangularHarper.lean` is faithful.**
  - S ≤ min(2rs, rs + r + s) holds for arbitrary orthonormal frames, in any finite-dimensional complex inner-product space, with any number of CAR letters.
  - `rectangular` needs neither E ⟂ F nor parity, so it is more general than required.
  - Random and ascent tests: maximum excess 5·10⁻¹⁵, and the bound is attained.
  - No forbidden tactics. The raised limits (lines 711–712) apply only to `table`, a kernel `decide` over 81 integer cases. Standard axioms; timestamps consistent.
- **The Lean bound is R·log₂R, not the cube values, and it is not sharp.**
  - The maximum of min(2rs, rs + r + s) over r + s = R is 11, 15, 19 for R = 5, 6, 7 (checked by the referee). The discrete-cube values are 10, 14, 18, and R·log₂R is 11.61, 15.51, 19.65.
  - The bound is tight only at R = 2, 4, 8. No document claims the cube values, and none flags the gap.
- **`projectionHarper` is `rankEight` plus normalisation.** Its n is a free parameter that cancels. "energy = Tr(P N(P))" in the Clifford sense is written mathematics, as `WALL-entry.md` says.
- **(b) Confirmed exactly.**
  - The 21 identities (3,208 squares, all weights positive) pass an independent exact test at 315 Gaussian-rational unitary points. A 1/1000 perturbation of a target fails.
  - An independent double-description run reproduces exactly 1,782 facets. They equal the orbit of the 21 representatives under a 144-element group, verified equivariant on the unitary family.
  - This proves hull membership for the two-triple family only.
- **"Consequently (P) holds on the entire family" (`facets.md`) depends on three earlier-step facts:**
  - the reduction from the overlap matrix to w (`triples.md`);
  - the graph-50 switch (`certify.py`);
  - the cube.

  Their replays match byte for byte, but they were not audited independently this pass.
- **(c) Every step of `dyadic.md` and `tensor.md` re-derives.**
  - The split inequality: 2·10⁵ random samples.
  - The ideal positivity at n = 6, 7, 8: an independent enumeration gives 17 / 104 / 1,828 / 199,114 ideals, all PSD.
  - The tensor identity: checked numerically.
  - The all-index closure: exhaustive for u, v < 300.
  - No counterexample was found. The seven-mode "except possibly k = 2 on nine splits" relies on `seven.json` duals, checked only by replay.

## 2. `multi-cut-complexity/hc4-kernel-and-scaling`

- **(a) The two Lean lower bounds hold.** `noEight` and `noSevenTwo` exclude every circuit with 8 AND gates, and every 7-gate circuit with any 2-bit decoder.
  - Gate operands are arbitrary affine forms over the inputs and earlier gates, with XOR free.
  - Both theorems assume full truth-table equality, so they are not vacuous, and no certificate is taken as a premise. The one explicit certificate is a polynomial identity checked by `ring`; `decide` runs over at most 2⁶ cases. The 4M heartbeats are a time budget.
  - Standard axioms; `SinkRankTwo` was not rebuilt after the log.
- **Wording overclaim:** "Neither exclusion takes … circuit normal form as a premise". `Dag` is the standard XOR-AND normal form: it loses nothing, but its equivalence with gate-level circuits is not formalized. Padding to exactly 8 gates is prose, though trivial.
- **(b) Verified with an independent evaluator.**
  - Both 9-AND circuits match W/8 mod 8 on 4,096/4,096 frequencies and mod 16 on only 2,460.
  - `hc4_upper.json` computes HC₄ with 15 ANDs on all 4,096 inputs.
  - HC₄ therefore lies in 9…15, and nine gates remain open, as the REPORT says.
- **(c) J₁(HC₅) ≥ 16 (and J₂ ≥ 15) is a valid written proof with verified computation, not formalized.**
  - Every step re-derives, and every u = 0…10 fails at s = 15.
  - 400 random-circuit falsification tests passed.
  - One load-bearing detail: `scaling.py` drops rank-0 directions, which is valid only because it asserts that h = 0 is the only rank-0 direction. Dropping nonzero rank-0 directions produces a false exclusion on a real circuit.
- **Not checked:** REPORT §2 subcases, and `slices.py` (calls binaries).
- **Novelty:** the valuation bound is folklore. The +1 from second-order 2-adic structure is not a standard technique, but the results are modest.
- **Note:** the reader ran package scripts with the numpy interpreter from the existing `obelisk-v6-wt` venv. Nothing was written outside its work folder; the frozen hashes are unchanged.

## 3. `relationship-quotient/obelisk-lcs-reduction/incidence` and `/triangle`

- **(a) V ≥ 12: no counterexample and no unjustified pruning, but the decisive steps are prose.**
  - **Justified pruning:** every rule was traced and is proved, not assumed: row weight ≥ 3, pair distance ≥ 3, column merging, scalar/unused removal, degree ≥ 3, m ≤ n + 1 ≤ 12, normalisation, canonical signatures.
  - **Reproduction:**
    - all scripts rerun byte-identical;
    - the closure engine made 0 false derivations in 138,117 commutations over 3,000 random magic-square systems;
    - an independent planar count matches (1,823,707 planar graphs, 5,712 triangulations).
  - **Prose-only steps:** the neighbourhood bound, the reduction to 252 prefixes, "One-Reflection Replacement", and the model reconstructions. They lean on `BOUNDS.md`, which was only partly re-derived in the previous pass.
  - **"Peres-free" does not appear in the package.** The README claims the bound for every binary LCS ("Both statements are independent of Peres rays"), which is stronger than the request's wording.
- **d_unitary = d_Pauli ≤ 128 when the shortest odd dependency uses all 7 rows** holds only for systems with exactly seven equations.
- **(b) The 128 ceiling is verified.**
  - The 20-variable, 7-equation system has an exact 128-dimensional solution, checked as explicit matrices.
  - **The lower bound covers every unitary solution.** A picture-group argument forces the 8 face operators to commute and to be flipped in pairs by the 12 edges. That gives 2⁷ orthogonal sectors, with no Pauli assumption and no enumeration.
  - All 358 branch certificates were rebuilt as explicit matrices.
- **Minimality is narrower than "Octahedral Ceiling" suggests.**
  - Within the length-7 branch, 20 variables are necessary for 128. But a second, non-octahedral 20-variable witness (graph 54767) exists.
  - Six-equation systems are capped at 8 only by the `BOUNDS.md` hand proof.
  - 7-equation systems with a shortest dependency of length 5 or 6 are open, as the README itself says.
- **`triangle/README.md` overclaims.** Line 160, "A shortest odd dependency of length seven cannot separate the dimensions", drops the "exactly seven equations" hypothesis of its own line 3.
- **Lean:** neither claim is in Lean. The `Probe.lean` files check literal tables and trivial facts; they are clean, with standard axioms and raised heartbeats.
- **Novelty (from memory):** no known prior 7-row 128 ceiling or V ≥ 12 bound.

## 4. `separation` / `shell` and `obelisk-quadratic-reduction`

- **(a) Genuine and non-vacuous.** `Lift.separation`: for every k there is a finite simple graph with W ≥ 1/2 and G ≤ 1/k in every C*-representation.
- **Narrower than the README:**
  - **W = 1/2 is proved only as W ≥ 1/2.** The upper half is a written four-clique argument, acknowledged in the README.
  - **G ≤ 6·(27/32)^p is weak in its integer-k form.** `upperLift` needs 6k·27^p ≤ 32^p, which allows k = 0 at p = 3, 5, 7, k = 1 at p = 11, 13, and k ≥ 2 only from p = 17 (checked by the referee). `verify.py`'s "k = 9 at p = 11" is not Lean-certified, and it prints "W = 1/2" without computing it. The asymptotic result stands.
  - **The shell README's "fails on completion, even after arbitrary re-encoding" rests on written arguments.**
    - Lean proves W ≤ N^(−1/2) only for the two-block, neutral-core subfamily, plus an abstract transfer lemma.
    - The pair-to-list exponent is t², not C(t,2).
    - Nothing about G is formal there.

    The README's scope section admits this.
- **(b) Both boundaries are proved end to end for every m ≥ 2.** 2·T₁ − 2 and 3·T₁ − 6 have no certificate hypotheses and no fixed-m `decide`.
  - The reader's enumeration agrees:
    - all 3,003 sets at m = 2;
    - at m = 3, the distance-5 minimum is 24 = 3·T₁ − 6, attained by exactly 41,160 sets;
    - the formulas hold for m = 2…6.
  - The counts 41,160 and 1,481,760 and the rank-four orbit sizes are enumerated or written, not Lean.
- **Audit:**
  - no forbidden tactics in the eleven files;
  - one raised heartbeat setting;
  - standard axioms;
  - the build order is consistent;
  - joining the component files reproduces the monolithic files byte for byte.

## Integrity

- All 491 frozen files are byte-identical to the live folders at the end.
- **New work appeared after the freeze (13:02):** `separation/complex-pair-shell/` (15 files) and `obelisk-quadratic-reduction/seven-edit/` (135 files, including `SevenEditBoundary.lean` and fresh `.olean` files built 13:12–13:17).
  - These are not from this pass, which ran no Lean.
  - They were not refereed.
  - Their `.olean` times show Lean builds ran at 13:12–13:17, while this pass asked for none.

## Limits

- No Lean compiled; kernel acceptance is taken from saved logs.
- Native and engine binaries were not run.
- Not audited this pass: the `triples.md`/`certify.py`/cube steps behind (P), the `seven.json` duals, the 3,845 six-row exclusions, and the `BOUNDS.md` proofs beyond what was used.
- Novelty judgements are from memory.
