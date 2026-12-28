# Review of T1 (what the Shadow landing cannot see)

Reviewer-written, 2026-11-14. Independent check: `/tmp/obelisk-foundations-onslaught-20261114/checks/t1_independent.py` (output `t1_independent_out.txt`, 1.4 s). Mutants: `t1_mutant_M1.py` to `t1_mutant_M9.py` (made by `make_mutants_t1.py`). Lean output: `t1_lean_out.txt`.

## Verdict: pass with changes

The core linear algebra holds. I rebuilt it from the statements alone, with exact rational elimination, before reading the owner's script, and extended it to n = 1 and up to n = 9. The kernels, their intersection, the σ field, the d'Alembert identity, the hidden-dimension tables, the lumping theorem, the wall-square leak and the H_K identification all agree with the owner. The one numerical disagreement is a label. The switching gains quoted in S8c and in the headline belong to the equal-share conserving Shadow (c_k = 1), not the "area-conserving" one named in S8c. Some headline sentences say more than the evidence supports. Two important checks verify less than their printed descriptions say, and two mutants survive.

## Lean

`sh OUT/lean_scratch/leanc.sh OUT/lean_scratch/ShadowKernel.lean` compiled with exit 0 in about 11 s. The file contains no `sorry`. Both theorems report only `[propext, Classical.choice, Quot.sound]`. The Lean is narrower than S1: it proves only S1 item 1, the running-total identity, plus the fact that the divergence sums to zero. It works over ℤ-valued arrow functions on `range N` × `range N`, with the hypothesis that e a b = 0 when b ≤ a. It says nothing about the kernel's dimension, the triangle span, the lattice of places or Two points. The table's wording "(identity also in Lean scratch)" is accurate. Any reading of the Lean as covering S1 items 2 and 3 would be wrong.

## Findings (most severe first)

1. **S8c, major: the landing is mislabelled.** S8c says 1/λ is "1.2734 for the area-conserving flat Shadow at n = 4", with 1.3516 at n = 6. The script computes these with `K_cons(n, [1]*n)`, the equal-share conserving Shadow (each band of the stretch gets 1/(i−j+1)).
   - My independent eigvalsh and power-iteration runs, with D = diag((2k+1)/n²), give the following:

     | landing | n = 2 | n = 4 | n = 6 |
     |---|---|---|---|
     | equal share | 1.0463 | 1.2734 | 1.3516 |
     | area-conserving (c_k = 2k+1) | 0.8481 | 1.0647 | 1.1522 |
     | Two points | 1.0463 | 1.2199 | 1.3153 |

   - "At n = 2 the two landings are literally the same map" is false for the area-conserving landing: its place (1,0) lands 1/4 and 3/4. It is true only for equal share. Mutant M7, which swaps in the area-conserving landing, is caught only by S8-c2a.
   - Correction: rename the landing in S8c to "the equal-share conserving Shadow, c_k = 1". The conclusion "same ratio, different switch" stands under either landing (and at n = 3: 1.1459 against 1.1885).
2. **Headline, major (wording): "The mixing starts at the squares that touch the surface" is unqualified.**
   - S8f establishes it only for the told-apart readings. Deep squares stay invisible at first order (the records' valve). That every wall square leaks is checked, not proved: by the owner for n = 4..7, by me exactly for n = 4..8 in all three media.
   - For the flat Shadow, S8g itself refutes the general form. Under item 6's own medium with a varying profile, and under down 1 / across 2, hidden patterns that are zero on the surface leak at the first tick.
   - Correction: "For the told-apart readings, the first-tick leak is exactly at the squares with a surface corner (one direction proved, the other checked for n ≤ 8). For the flat Shadow, the leak is confined to the surface only under the cut-point rate condition of S8g."
3. **S8e, minor: the check does not test "every hidden pattern becomes visible".** S8-e asserts only that the final hidden dimension is below n(n−1)/2. Mutant M8 truncates the profile to two ticks, leaving final dimensions [2, 5, 9] and [3, 6, 10], and still passes 33/33. The zeros in the table come from printed lists only. The claim itself is true: my own generator, written from `TheWall.halfRate`/`wallRate`, reproduces every tabled profile exactly. It also gives 0 for n = 3 and n = 7 in every case except Two points under the symmetric medium, always within n ticks. Correction: assert final dimension = 0 and the tabled lists.
4. **S8c, minor: the quoted gains are not pinned by any check.** Mutant M6 changes the band weights from (2k+1)/n² to (2k+2)/n². The gains move to 1.0480 against 1.0736, and every check still passes. Correction: assert the quoted values.
5. **S5, minor: the off-by-one checks cannot fail on the d'Alembert side.**
   - In S5-c-NEG, `pch = [½·int(2 <= k <= 1)]` is identically zero, so it compares a constant.
   - In S5-b, `dual_ok` compares `Mcols[n+k]` with the same formula that built it.
   - The off-by-one statement itself is true: the second channel touches i − j interior cut points, against i − j + 1 bands for S1, and 0 against 1 for a surface place. I checked this exactly for n = 1..9, and M9 is caught through the rank and image tests. It is an indexing fact, the dual grid, not a substantive refutation, and that is how the owner describes it.
   - S5's "the even split and the flat profile are forced" holds only for the chosen data (u, p), with p built from the place one step off the surface. A one-sided choice of data, which the owner cites from p03, gives a different transpose.
6. **S6 summary bullet, minor: "n(n−1)/2 for every profile" drops the hypothesis.** S6.2 states it: every surface place lands whole, with nonzero weight, on its own band. Without it the count fails at n = 4. A landing that gives surface places nothing (the d'Alembert second channel itself) has rank 3 and kernel 7. A conserving profile with c_1 = 0 has rank 3. S6.1 does state c_k > 0. Correction: write "for every profile in which each surface place lands, wholly, on its own band" in the bullet and the headline ("for every landing of this kind").
7. **S7d, minor (wording): the medium is item 6's, but the label conflicts with the records.**
   - Line by line, the script's `half_rate_L(n,p,q,p,q)` is `TheWall.halfRate p q` (wallRate = coneRate(nbRate p q, nbRate p q), divided by coneA). It is therefore exactly the medium of C-084 item 4, which is approved-text item 6, with p, q ≥ 0 and in continuous time.
   - The counterexample stands, rebuilt independently with a trust-region dual solver and a separate random search over n = 3, 4:
     - 13 of 400 cases rise with a = 1, with dH/dt up to 1.738;
     - 8 of 400 rise with half-place weights, with dH/dt up to 3.508;
     - even all rates equal to 1 rise in 6 of 200 cases;
     - RK4 integration of the largest cases confirms that H increases monotonically (0.33806 to 0.37203, and 0.93832 to 1.00257, over t ∈ [0, 0.02]);
     - the Two-points control never rises (max dH/dt −2.47 over 100 cases).
   - But C-084 uses "a medium the same in every direction round the axis" for the trunk encoding that does not meet item 4's premise. Calling item 6's condition "the same in every direction" invites that confusion. Item 6 never claimed anything about a Shadow measure, so "does not carry over" is all the counterexample shows.
   - Correction: write "half cells, one non-negative rate profile on both kinds of link (item 6's condition)".
8. **Headline, minor (wording): three narrower points.**
   - "The switch and the ladder ... depend only on what the surface sees" holds for C-052's sending map only under S8b's stated hypothesis, that what reaches each patch is Ke and that stores depend on e only through it. The headline drops this.
   - "Computed exactly for up to six bands" also covers the persistent walk, which was computed only for n ≤ 5.
   - "Unequal rates" rests on one profile, down 1 / across 2. I added a shifted across profile under Two points, n = 4, hidden dimensions 6, 3, 1, 0, which also mixes back. That supports the claim but does not prove it in general.
9. **S6c, minor: the intersection formulas are not asserted.** The formulas (n−1)(n−2)/2 ± 1 appear only in printed numbers. The printed numbers match them, and the owner marks them OPEN.

## Claims I confirmed independently (exact unless stated)

- S1 and S2, n = 1..9: rank n, kernel n(n−1)/2, triangle relations span the Shadow kernel.
- S3a and S3c, n = 1..9: the intersection has dimension (n−1)(n−2)/2 and equals the span of the unit squares. The sum of the kernels has dimension #places − 1. σ lies in both row spaces, and the two row spaces meet in one dimension.
- S5a and the bijection: rank 2n−1. The continuum formula holds exactly for analytic F and G (error 1e−16).
- S6b, random positive non-conserving stretch profiles, n = 2..7: rank n, and no pair of places is invisible together.
- S7b and S7c: H_K for Two points with half-place weights equals sharedInfo(fold e), computed from the Lean definitions (`TheWall.fold`, `RectangleSplit.productPart`, `relEnt`), with max difference 1.6e−14 over n = 2..6. With unit weights the minimum gap is 0.047. One off-surface place of amount m gives m log 2.
- S8d: K_tp L = L₁ K_tp for random non-negative rational profiles, n = 2..6, and also for negative rates.
- S8e table: every entry matches, and n = 3 and n = 7 were added.
- S8f: checked for n = 4..8.
- S8c: the same-ratio, different-gain conclusion.

Proofs read and followed: S1 (1) to (3), S3 (1) and (3), S5 and S7 (2). I found no gap. In S7 (1), coercivity needs y in the relative interior of the cone of rows, and e > 0 gives that. S8g's proof sketch was not verified by me.

## Mutation table

| id | change | caught by |
|---|---|---|
| M1 | flat Shadow stretch j..i → j..i−1 | S1-a, S1-b, S3-a, S4, S5-c, S7-d |
| M2 | one corner sign of the unit square flipped | S3-a, S4, S5-b, S8-f |
| M3 | half-place weight 0.5 → 0.6 | S7-a |
| M4 | p_k = 2v_k − u_k − u_{k+1} → 2v_k − 2u_k | S5-a |
| M5 | half-cell weight 1/2 → 2/3 in the exact medium | S8-d, S8-d2 |
| M6 | band weights (2k+1)/n² → (2k+2)/n² in S8c | NOT CAUGHT |
| M7 | S8c Shadow → area-conserving | S8-c2a only |
| M8 | hidden_profile stops after 2 ticks | NOT CAUGHT |
| M9 | d'Alembert second channel j..i−1 → j..i | S5-b |

## What I did not check

- S6c, the angle-even profile and its intersection dimensions (floats).
- S8g's proof and the S8-g2 counterexamples.
- The four-heading walk, S8h (agent encoding).
- S3-b, the asymptotics of the staggered functional.
- S7b part 3, H_K for the told-apart readings against C-074's outBack.
- S7d's Pythagoras and uniqueness checks.
- The Hodge dictionary section beyond what S1 and S4 cover.
- The novelty claims against p03 and the records.
- Whether Will's quoted question matches the decision ledger.
- The S8b loop run.
