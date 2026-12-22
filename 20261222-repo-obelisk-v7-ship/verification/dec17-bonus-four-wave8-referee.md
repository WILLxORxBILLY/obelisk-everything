# Referee check: bonus-round four before Wave 8 (seven-edit, end-to-end horizon, complex pair shell, seven-row LCS)

17 December. Read-only. Parent folders were copied to scratch and the four study folders frozen (561 files, SHA-256). No `lean` or `lake` process ran, and no C++ was compiled or run. Lean was audited as source text against saved logs; only single-threaded Python was run. Four independent readers took one item each. The referee personally read:
- the `Device` structure and the two horizon statements;
- the `threshold` statement and the README import sentence;
- the 133/134 example;
- the missing constraint in `bound.cpp` against `completion.cpp`.

At the end all 561 files were byte-identical to the live folders, and no files had been added.

## Verdict

| Item | Verdict |
|---|---|
| 1 seven-edit | **Proved.** The all-k law, attainment and unique recovery hold for every m and every 1 ≤ k ≤ 2^(m−2). One wrong number in REPORT prose. |
| 2 end-to-end horizon | **Upper bound closed** from the physical `Device` alone, for every d. The lower bound (2d+1 least) is not in Lean. |
| 3 complex pair shell | **The W₂ ≥ 1/√29 floor is formal and unconditional.** The G₂ bound is a narrower site-level Lean statement; the bridge to G₂ and "→ 0" are written. |
| 4 seven-row LCS | **The 256 witness is confirmed.** The ≤ 256 closure for all ≤ 7-equation systems is plausible but not established: `bound.cpp` accepts invalid certificates, and several branches are prose only. |

## 1. `location-completion/obelisk-quadratic-reduction/seven-edit`

- **The headline theorems.** `allK`, `intrinsicLaw` and `witnesses` give:
  - the law T ≥ k·T₁ − k(k−1);
  - equality exactly for (k, k−1) edits at distance 2k − 1, with a unique nearest hyperbolic base;
  - attainment for every (m, k) with 1 ≤ k ≤ 2^(m−2).
- **The hypotheses are the problem's own setup.** `witnesses` satisfies all of them, including equality, so nothing is vacuous and no certificate is assumed. The top of the range closes (slack (q − 4k)(q + 2) = 0). m ≥ 2 follows from 1 ≤ k ≤ 2^(m−2).
- **Independent enumeration agrees.**
  - m = 2, exhaustive: minimum T₁ = 3, attained by exactly 60 sets.
  - m = 3, all 13,230 distance-3 sets around one base: minimum 2T₁ − 2 = 18, with exactly the 4,200 edit-pattern sets at equality.
  - m = 4: about 12,000 random edits never fell below the law.
  - The witnesses hit the law for k = 1 to 8.
- **REPORT §2 has a wrong number** (checked by the referee). With P = {17, 19, 21, 23} and R = {1, 16, 18}, two lines are hit twice ({1, 16, 17} and {1, 18, 19}), so the count is 134, not 133. The value 133 belongs to R = {1, 16, 9}, the example in the interactive view. The point being made stands.
- **Narrower by design.** k = 2 needs m ≥ 3, and k = 3 needs m ≥ 4, so the theorem does not re-cover the earlier m = 2 and m = 3 boundaries, which stay separate theorems. Outside the range the law can fail: at m = 2, distance ≥ 5 gives minimum 4, not 3.
- **Mild overclaim.** "Exact minimum repair" is formally only "14 distinct labels need 4 bits". The 14-value spectrum is prose plus finite checks, which the REPORT admits.
- **Audit.**
  - The join reproduces `SevenEditBoundary.lean` byte for byte.
  - No forbidden tactics, three trivial `decide`s, standard axioms, no warnings.
  - The imported compiled modules predate the build, and all checksums verify.
  - `audit.py` does not grep for `unsafe`, `extern` or `set_option`; a manual grep finds none.

## 2. `SignArrow-3e80/Reveal/obelisk-clock-reduction/sharp/end-to-end-lean`

- **The upper bound is closed.** `twoPortVisibility` proves ker E_{2d+1} = S for every d and every finite-dimensional complex space. `visibilityAfter` gives the same at every later length, and `twoPortHorizon` gives horizon ≤ 2d + 1.
- **`Device H d` has only physical fields** (read by the referee):
  - a positive rank;
  - P, T and U;
  - unitarity, the split of U, the projectors summing to the identity, orthogonality and hermiticity;
  - routing, fibre size d, and fairness.

  It is byte-identical to the original `ConfinementClock.lean`.
- **The earlier hypotheses are now constructed inside the proof:** the spectral data, the frame, gate compression, positivity and the alphabet laws. No main theorem takes them as hypotheses, and the file declares no classes.
- **The lower bound (2d+1 least) is not formalized for any d.** Lean constructs no `Device`; the d = 2 and d = 3 witnesses are permutation toys, as the Report says. So `twoPortHorizon` alone would also hold if the horizon were smaller; the substantive theorem is `twoPortVisibility`.
- **Minor.** "total" is the sum of the arc subspaces jointly invariant under both step operators. Lean never proves it equals the largest U-invariant arc subspace, though the earlier 5d theorem anchors it.
- **Audit.**
  - Bundling reproduces `Standalone.lean` byte for byte, and all 128 checksums verify.
  - The compiled file has all 362 names and no `sorryAx`.
  - 83 axiom reports, all standard, with no warnings.
  - Heartbeats are raised up to 2.4M.
  - `Standalone` imports only `Obelisk.Recovery` and Mathlib.
- **Report.md has no material overstatement.**

## 3. `public-record-magic-limit/.../separation/complex-pair-shell`

- **W₂ ≥ 1/√29 is formal.**
  - `vectorCertificate` (= 29) is unconditional: an explicit construction from blocks 1 + 1 + 9 + 18, valid for every r.
  - `Wfloor` applies Cauchy–Schwarz, and `allPairs` covers every pair.
  - W₂ itself is not defined in Lean. The step to unordered pairs is a short sound prose step (the comparison bit is unchanged when endpoints are swapped).
  - Rebuilt for r = 1 to 4: |h|² = 29, zero orthogonality violations, exact −1/8 near products.
- **The G₂ side is narrower.** `signedEstimate` bounds expectation sums of site-level operator products in one state, in a real inner-product interface. It does not mention the operator norm or C*-algebras, and it does not cover pair-level systems that do not come from site operators.
  - Three steps are written: the bridge to G₂, the step from expectations to the norm, and representation independence.
  - The README boundary paragraph discloses this; the boxed headline does not.
- **"G₂ → 0" is not a Lean theorem** (read by the referee). `threshold` is generic algebra: from 3k⁴ ≤ |D| and t⁴·|D| ≤ 3 it concludes k·t ≤ 1. It never references `signedEstimate`, and no limit statement exists.
  - Strict separation needs r > 2,523 = 3·29², which is correct arithmetic.
  - No small case can test the separation: the bound is nontrivial only from r = 4.
- **The fixed-weight claims are written.** `Pair.lean` does not import `Shell`; `pairToLists` gives exponent t², not C(t,2), on a different structure.
- **README "imports no previous research file": correct.** The sentence says the file is standalone against the v7 library cache, and `Obelisk.Recovery` is that core library. It is used only for an axiom print.
- **Audit.**
  - No forbidden tactics and no heartbeat overrides; standard axioms.
  - There is no `Pair.log`. The evidence is the warnings-as-errors build script, timestamps (source 13:31:14, compiled file and receipt 13:31:34), and a compiled file with every name and no `sorryAx`.
  - `verify.py` reproduces byte for byte and does not overclaim.

## 4. `relationship-quotient/obelisk-lcs-reduction/seven-rows`

- **(a) The 22-variable, 7-equation witness is confirmed.**
  - Explicit 256×256 matrices pass every row: involutions, commutation, signs.
  - The incidence rank is 6, the only dependency is rows 1–5 (odd), and the system is classically inconsistent.
  - The signed exchange matrix is unique, of rank 16, so d_Pauli = 256 (independent GF(2) elimination).
  - d_unitary ≥ 256 is a valid prose argument with no Pauli assumption. It imports the pentagram (K₅) normal form from earlier work, and nothing in it is machine-checked.
- **(b) Case tree: structurally complete, but not established to referee standard.**

  | Branch | How proved |
  |---|---|
  | Classical | trivial |
  | Shortest odd dependency of length 3–4 | imported prose (planarity) |
  | Fewer than 7 rows | padding, prose |
  | Length 7 | ≤ 128 (previous pass) |
  | Length 6 with a dependent extra row | empty or duplicate (re-derived) |
  | Length 6 with a private variable | ≤ 8, prose |
  | Length 6, no private variable | ≤ 16 via two prose theorems plus `verify6` (rerun, not independent) |
  | Length 5, two private rows | = 8, prose |
  | Length 5, one private row | ≤ 64, **prose only, no certificate, unchecked** |
  | Length 5, no private row | Two-Family Trace Theorem plus `completion.cpp` (lower) and `bound.cpp` (upper) |

  Multiple odd dependencies, rank deficiency, repeated variables and larger rows are handled; no missing branch was found.
- **`bound.cpp` accepts invalid certificates (GAP; repaired, and the bound survives).**
  - `completion.cpp` line 65 rejects configurations with disjoint mandatory edges unless z = 1 (`FOR(a,m&~z)if(D[a]&m)good=false;`). `bound.cpp`'s `check()` has no such test (confirmed by the referee).
  - The rule is necessary.
  - A port of `bound.cpp` reproduces 143,960 / 8,507 / 7,870. But an independent realization check finds 1,091 of the 16,377 accepted keys invalid, all with an anticommuting pair inside row 6.
  - With the constraint added, 867 of those keys get valid alternatives. The other 224 arise only from configurations no real system produces.
  - So the 8 × 32 = 256 bound survives recomputation, but `bound.log` as shipped is not a valid certificate.
- **Reproduced:** `completion.log` (153,839 families, with an exact rank histogram) by an independent Python reimplementation. A sample of the certificates was verified exhaustively (4,941 families, including all 288 with ≥ 64 completions).
- **Unchecked prose:**
  - the one-private-row ≤ 64 theorem;
  - shared-case homogenization;
  - the six-row Small Sector and Two-Puncture theorems;
  - the trace-rotation half of the Two-Family Trace Theorem;
  - necessity of the tag table;
  - all Triangle imports.
- **Overclaims.**
  - README line 7, "A strict gap needs at least eight equations", is unqualified, and §1 repeats it as settled. It depends on the unchecked prose above.
  - `Probe.lean` is described as using "the guarded compiled action and recovery theorem", but those say nothing about dimension.
- **Lean.** `Probe.lean` proves seven row facts by kernel `decide` on 16-bit Pauli words, matched to `sharp.json`, with axiom `propext` only. Neither (a)'s lower bound nor any of (b) is in Lean; the README admits this.
- **Novelty (from memory).** No published ≤ 7-equation 256 ceiling or d_unitary = d_Pauli result is known.

## Limits

- No Lean was compiled and no C++ was built or run.
- Kernel acceptance rests on saved logs and compiled-file inspection.
- Not checked: the descent lemma (item 1), the full representation-independence proof (item 3), the item 4 prose branches listed above, and `completion.cpp` certificates outside the sample.
- Novelty judgements are from memory.
