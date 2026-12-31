# Convergence to equal weight, worked on as far as it goes (Dec 31; corrected after audit N10)

Agent-written, 2026-12-31 (UTC). Billy: "Force convergence next". This takes the Open item in `../STATE.md` ("Still open: convergence from every start is checked, not proved"), which the sweep (`OPEN-SWEEP.md`) found open in the collection as well. Check: `../tools/convergence_check.py` (log beside it). Audit: `../audit-20261228/N10.jsonl` (17 findings: 1 high, 4 medium, 12 low; all applied here).

## The question
- **The share map.** Both the session's round process and repeat rounds approach one map on shares, once new items swamp the old ones. The new share of a meaning m is proportional to the sum, over the positive pairs {p, q} of the family with p + q = m, of the product of their shares.
- **The map is a limit.** That the processes follow it in the limit is the ledger's S6: "A session-supplied approximation: heuristic, checked against the exact process on only two 4-item starts, not proved" (`../PREMISE-LEDGER.md` l.82).
  - Neither process follows it exactly. Repeat rounds keep the old counts, and the round process adds cross terms with older items.
  - One-round deviations shrink fast: on the path of 4 they are 7 × 10^−3, 2 × 10^−4 and 3 × 10^−7 (audit N10).
- **What this file studies is the map itself.** Convergence of the map from every interior share vector would give the processes' convergence only through S6.
- **The map rests on choices.** It exists only given the session-built processes: the round process with S0 to S6, readings W and I, and premise P2, or repeat rounds with `ENLISTMENT.md` §5's ingredients, both with counts per meaning (S2). None of these is forced.
- **The claim worked on:** from every interior share vector, on every connected family with more than 3 meanings, the shares tend to equal weight. At 3 meanings, unequal shares swing for ever between a split and its reciprocal, and equal shares stay put.

## What the deep pass had
- **Equal weight is a fixed point:** every meaning of a connected family is produced by the same number of pairs (`CONTRACTS.md` §4).
- **On connected families with more than 3 meanings it attracts nearby:** contraction ratios, proved for the full and edges families (`contraction_ratio_check.py`). At 3 meanings the ratio is 1.
- **Convergence along the process's own paths** was seen from every start checked, and four quantities moved toward equal weight along those paths (`monotone_check.py`).
- **From some shares, each of the four moves the wrong way in one step, already at rank 4.**
  - Audit J-13 found this on the elliptic rank-4 set, from largest/smallest ratios of about 8 to 19 (`audit-20261226/J.jsonl`).
  - `two_step_log_check.log` shows it for the sum of logs on both rank-4 families, also over two steps.
  - The two-step sum of logs falls from a ratio of 44 on edges with 9 marks (`region_counterexample_check.py`).

## 1. Edges families: the map is "square the matrix, delete the diagonal"
- **The matrix form.** Edges on n marks have the pairs of marks as meanings, with the parity of their overlap as the comparison. Write the shares as a symmetric n × n matrix X: the share of {i, j} goes in places (i, j) and (j, i), with zeros on the diagonal.
  - The pairs producing {i, j} are {i, k} and {k, j}, for every other mark k. So the new share of {i, j} is proportional to the (i, j) entry of X squared.
  - So the map is: square the matrix, set its diagonal to zero, rescale. Checked exactly on random shares, 5 to 8 marks.
  - At n = 4 the pairs are not the meanings: a pair and its complement have the same profile, and the family has 3 meanings.
- **This covers the smallest connected families.** At rank 4 there are two (`3-studies/otherness/Otherness-Actuality/Zoom/Classification.md` l.13, l.17 and l.19):
  - the elliptic set, which is edges on 5 marks;
  - the full family, which is edges on 6 marks, taken modulo the all-ones vector.

  Every connected start of up to 5 items with more than 3 meanings reaches one of them (checked by audit N10). The hyperbolic set at rank 6 is edges on 8 marks.

## 2. Proved, about the share map: on edges families equal weight is the only interior fixed point
**Theorem.** On edges on n marks, with n = 3 or n ≥ 5: if every share is positive and the share map leaves the shares unchanged, then all shares are equal. (At n = 4, the 3-meaning family, its only interior fixed point is also equal weight.)

**Proof.**
- **Setup.**
  - A fixed point means X² minus its diagonal D equals κX for some positive number κ. The diagonal entry D(i, i) is the sum of the squares of row i, which is positive.
  - X has positive entries off the diagonal, so it has a Perron eigenvector v of length 1 with all entries positive: Xv = λv, with λ > 0 a simple eigenvalue.
- **The diagonal is constant.** Then X²v = λ²v, and also X²v = κXv + Dv = κλv + Dv. So Dv = (λ² − κλ)v. Since D is diagonal and every entry of v is positive, every diagonal entry of D equals λ² − κλ. So D is a constant multiple of the identity.
- **Two eigenvalues.** So X² − κX is a constant multiple of the identity, every eigenvalue of X solves the same quadratic equation, and X has at most two distinct eigenvalues. The other eigenvalue θ fills the remaining n − 1 dimensions, so X − θI = (λ − θ)vvᵀ.
- **Equal weight.** The diagonal of X is zero, so θ + (λ − θ)v(i)² = 0 for every i. So all entries of v are equal, and X is a multiple of the all-ones matrix minus the identity: equal weight. ∎

Audit N10 checked every step and found no earlier copy of the theorem in the collection or the deep pass.

**Beyond edges families.** A fixed-point search found only equal weight on the two non-edges families tested, the elliptic set and the full family at rank 6. That is evidence for those two only. The map also has fixed points on the boundary, for example 1/3 on the three pairs of a triangle of marks, or equal shares on the 6 pairs within 4 marks (audit N10).

## 3. Why these quantities do not prove convergence, even on the smallest families
The quantities tried, one step at a time:
- the sum of log shares and the entropy, both largest at equal weight;
- the sum of squares and the largest/smallest ratio, both smallest at equal weight;
- Φ, the largest eigenvalue squared over the sum of all squared eigenvalues.
  - Φ is at most (n − 1)/n, with equality only at equal weight. *Proof:* the other eigenvalues sum to minus the largest, so their squares sum to at least the largest squared over n − 1. Equality needs two eigenvalues, which gives equal weight as in §2.

What happens:
- **From moderately lopsided shares on 5 marks,** each moves away from equal weight in one step: entropy and the sum of logs fall, the sum of squares and the ratio rise, and Φ falls. The largest/smallest ratios run from 3.7 (the ratio) to 54 (the sum of logs). One step leaves the largest share below 0.4, so nothing concentrates (checked exactly, or to 60 digits; the point of audits J-13 and N10).
- **From very lopsided shares on both rank-4 families** (largest/smallest about 5 × 10^8, the edge of the search box), the first four move away from equal weight too. From the sum-of-logs, entropy and sum-of-squares witnesses, one step puts more than 99% of the weight on one meaning (`tools/data/convergence_witnesses.json`).
- **Two-step versions** of all five fail too, and so does P/|x|³, the usual quantity for this kind of map (audit N10). P sums, over the lines {a, b, a + b}, the product of the three shares, and the share map is its normalized gradient.
- **What this does and does not show.** None of these quantities moves toward equal weight at every step, so none of them proves convergence. That says nothing about what a proof needs.

## 4. The turn version, for comparison
- The collection's Redrawing Theorem proves convergence for the turn version on the full family, with full support (`OPEN-SWEEP.md`, item 13).
- One step of its proof is that the sum of the largest k shares never rises, because the turn version is a mixture of rearrangements. Its proof also needs its cut argument ("**1. A cut cannot lose its crossing controllers too quickly.**").
- The adding map is the turn version without the term that keeps an item when its drawn partner is silent (audit N9). Without that term the map is not a mixture of rearrangements, and the largest shares can rise (§3).

## Verdict
- **Proved, about the share map:**
  - on every edges family (n = 3 or n ≥ 5), which includes both connected families at rank 4, the only interior fixed point is equal weight;
  - on connected families with more than 3 meanings, equal weight attracts nearby (the deep pass's contraction ratios).
- **Checked, not proved:**
  - convergence from every start up to 6 items and from random larger tables (the deep pass, through the processes);
  - a unique interior fixed point on the elliptic set and the full family at rank 6.
- **Open (not proved):** convergence of the share map from every interior share vector, on every connected family with more than 3 meanings. Nothing found refutes it.
- **What remains for a proof:** show that every interior orbit stays away from the boundary, and that equal weight is the only limit set in the interior: no cycle, no invariant curve, no other recurring set. Whether the matrix form helps with that is open.

## Limits
- The share map is the processes' limit only through S6, a session heuristic.
- The fixed-point search and the witness searches are numerical; the witnesses are then checked exactly, or to 60 digits.
- The uniqueness proof covers edges families only.
