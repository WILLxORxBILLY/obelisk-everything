# Referee check of the unrestricted seven-mode entropy proof

17 December, 07:10 to 08:20. Folder checked: `obelisk-v7/research/v7/seven-mode-proof/` (four papers, three verifiers). The eight proof files were byte-identical at the start and end of the check. The referee read the main paper and its verifier; three independent readers each took one companion paper. Read-only; all code ran in scratch copies.

## Verdict

**Main theorem (`unrestricted.tex`): no error found.** Every even Hermitian X on seven modes satisfies D(X) ≤ E(X). Each analytic step was re-derived, the verifier matches the paper and replays, an independent re-implementation agrees, and direct optimization found no counterexample.

**One companion paper has a real error (`shifted.tex`, "All scalar shifts").** Its Lemma 2, fourth inequality, is false, and its own Theorem 1 is unproved as written. The main theorem does not use that inequality or that theorem, and it implies the companion's statement as a special case. Nothing downstream breaks.

## The error in `shifted.tex`

- **Where.** Section 3, proof of Lemma 2, the bound on the commutator: "the operator norm of the commutator with U is at most 2√k ... This gives ‖[Z,U]‖² ≤ 8y² + 12p²."
- **What is true.** Squaring 2√k gives 4k, so the bound is 16y² + 24p². Both constants are attained.
- **Witness, confirmed by the referee on 128×128 matrices.** Y = normalized (c₁†c₂†c₃†c₄† + h.c.), pure degree 4; U = (h₁+h₂+h₃+h₄)/2. Then ‖[Y,U]‖² = 16.0, against the paper's 8. The sextic analogue gives 24.0, against 12.
- **The lemma's inequality itself fails.** For Z = qU + √(1−q²)Y and h = q, the left side exceeds the printed right side for q above about 0.762 (q = 0.9: 2.751 against 1.921). With 16 and 24 in place of 8 and 12 it holds in every test.
- **Effect on that paper's certificate (reader's finding, not re-run by the referee).** 566 of its 1,816 rows use this inequality. With the corrected constants the exact mass cover fails at 15 of the 341 shift nodes (i = 5, 6, 7, 8, 12, 14, 16, 20, 21, 22, 23, 24, 27, 28, 30), which leaves shifts in roughly [0.2, 1.55] unproved by that paper.
- **The statement is still true if the main theorem is.** On the witness matrices D − E ≤ −0.39 at every shift from 0 to 2.
- **Not used downstream.** `unrestricted.tex` has neither (z − hu)⁴ nor z⁴ among its features, and `unrestricted.py` imports only arithmetic helpers from `shifted.py`. `arbitrary-n.tex` and `unrestricted-eight.tex` do not use the commutator bound.

## Main paper, section by section (referee)

| Section | Content | Result |
|---|---|---|
| 2 | N = 7 − B; matrix M (row sums 7, entries ≤ 1, opposite sectors); E formula; E(\|X\|) ≤ E(X); attainment; stationarity equation | Re-derived; confirmed on matrices |
| 3 | Bound on the largest eigenvalue; trace and hinge bounds; five-case table | Re-derived; table values recomputed, all on the safe side |
| 4 | Three mixed-moment inequalities; degree-raising constants | Re-derived; 220 matrix inputs, none violated; true operator norms equal the paper's formula at equal weights at every degree |
| 5 | Sixteen features; reduction of six norms to a quadratic form | Re-derived, including every sign condition |
| 6 | Extremal and direct comparisons; interpolation between shifts | Re-derived; margins cover the chord error at every node, including the mesh change at 15 |
| 7 | Verifier | Read line by line against the paper: exact integers and fractions, rounding always on the safe side, failures raise. Replay in scratch reproduces the recorded counts |
| 8, 9 | Tail near scalars | Re-derived line by line |

Independent tests by the referee:
- Re-implementation of both finite assertions from the paper's text, in floating point: all 155 extremal rows and 46 of 355 direct nodes; scalar margins ≥ 4.8 × 10⁻⁶; best-row cost ≤ −2.3 × 10⁻³ on 54,167 domain points and ≤ −2.4 × 10⁻⁴ (with margin) on the direct nodes.
- Direct search for a counterexample over the full even algebra: 30 free starts, largest D/E reached 0.9974, drifting toward the scalars; at 11 fixed scalar fractions from 0 to 0.999, largest D/E = 0.99990, rising monotonically toward 1.

## What the main proof borrows, and who checked it

| Borrowed result | Source | Checked by | Result |
|---|---|---|---|
| No violation when the quadratic part is at most 1/32 of the nonscalar mass | `seven-mode.tex` | reader | Correct, in exactly the form cited |
| Degree-raising bound | `shifted.tex` Lemma 1 | reader and referee | Correct and sharp. Stated only for quartics; the proof covers every degree, but the general statement is not written out |
| Spectral coupling; moment facts (19/7, 541/49, 1.310, 1.917) | `shifted.tex` | reader and referee | Correct |
| Bernstein comparison method | `shifted.tex` Section 5 | reader and referee | Sound |
| Interpolation between shifts | `shifted.tex` Section 6 | reader and referee | Correct, including the changed constants 30 and 17 |
| Taylor bound near scalars | `three-degrees.tex` Section 6 | reader and referee | Correct |

`seven-mode.tex` and `three-degrees.tex`: no error found by their readers. Both theorems hold with wide slack under optimization (E − D ≥ 1.035 V against a claimed V/8; D − E ≤ −0.99 against a claimed −0.01).

## Thin margins and small gaps (none an error)

- The last line of the tail closes with a margin of 0.0033. The tail bound itself first fails near shift 21.5; the paper uses it from 24.
- Scalar comparisons close with margins near 5 × 10⁻⁶ on a grid. The exact check covers them.
- `unrestricted.py` checks the older constants (27 and 16) on one line where this paper uses 30 and 17. The needed inequality holds by hand (18.33 > 17).
- `seven-mode.tex` Lemma 2: one range is closed by the certificate, not by the sentence given.
- The verifier's third "PASS" line in `verify.py` names more than its code checks.
- `MANIFEST.sha256` does not list `verify.py`, `three.py`, `replay.py`, `verify_all.py` (copied in at 06:18). The certificate folder's own manifest does, and the hashes match.

## Limits

- The exact certificates were replayed with the authors' code. The referee's re-implementation is floating point and sampled 46 of 355 direct nodes. Nobody has re-implemented the five million exact node checks independently.
- The optimizations are multi-start local searches, not proofs of optimality.
- No proof assistant has checked the analytic steps. The papers were checked against their TeX, not their PDFs.
- The failure of the corrected all-shifts certificate at 15 nodes is the reader's result; the referee confirmed the false bound and the false lemma, not the re-run of the cover.
