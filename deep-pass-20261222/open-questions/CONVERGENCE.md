# Forcing convergence to equal weight (Dec 31)

Agent-written, 2026-12-31 (UTC). Billy: "Force convergence next". This takes the Open item in `../STATE.md` ("Still open: convergence from every start is checked, not proved"), which the sweep (`OPEN-SWEEP.md`) found open in the collection as well. Check: `../tools/convergence_check.py` (log beside it). This file goes to its own audit before it is reported.

## The question
- **The share map.** In the long run, both the session's round process and repeat rounds follow one map on shares. The new share of a meaning m is proportional to the sum, over the positive pairs {p, q} of the family with p + q = m, of the product of their shares.
  - In repeat rounds, counts grow like squares at each round, so the counts already present soon count for nothing beside the new ones.
  - In the round process, the newest items soon outnumber all older ones.
  - This is the map the deep pass's contraction ratios and region checks study (`contraction_ratio_check.py`, `region_counterexample_check.py`).
- **The claim to force:** from every interior share vector, on every connected family with more than 3 meanings, the shares tend to equal weight. At 3 meanings they swing for ever (`one_qubit_check.py`).
- **What the deep pass had:**
  - equal weight is a fixed point (every meaning of a connected family is produced by the same number of pairs, `CONTRACTS.md` §4);
  - it attracts nearby (contraction ratios, proved for the full and edges families);
  - convergence was seen from every start checked;
  - every candidate proof quantity failed somewhere: sum of logs, entropy, sum of squares, and largest/smallest share (`monotone_check.py`, `region_counterexample_check.py`, on edges with 9 and 11 marks).

## 1. Edges families: the map is "square the matrix, delete the diagonal"
- Edges on n marks have the pairs of marks as meanings, with the parity of their overlap as the comparison. Write the shares as a symmetric n × n matrix X, with the share of {i, j} in places (i, j) and (j, i), and zeros on the diagonal.
- The pairs producing {i, j} are {i, k} and {k, j}, for every other mark k. So the new share of {i, j} is proportional to the sum over k of X(i, k) × X(k, j), which is the (i, j) entry of X squared.
- So the share map is: square the matrix, set its diagonal to zero, rescale. Checked exactly on random shares, 5 to 8 marks.
- **This covers the smallest connected families.** At rank 4 there are two: the elliptic set, which is edges on 5 marks, and the full family, which is edges on 6 marks (the classification's coincidences, `3-studies/otherness/Otherness-Actuality/Zoom/Classification.md` l.19). Every connected start of up to 5 items with more than 3 meanings reaches one of them. The hyperbolic set at rank 6 is edges on 8 marks.

## 2. Proved: on edges families, equal weight is the only interior fixed point
**Theorem.** On edges on n marks (n ≥ 3), if every share is positive and the share map leaves the shares unchanged, then all shares are equal.

**Proof.**
- **Setup.**
  - A fixed point means X² minus its diagonal D equals κX for some positive number κ. The diagonal entry D(i, i) is the sum of the squares of row i, which is positive.
  - X has positive entries off the diagonal, so it has a Perron eigenvector v with all entries positive: Xv = λv, with λ > 0, and λ is a simple eigenvalue.
- **The diagonal is constant.** Then X²v = λ²v, and also X²v = κXv + Dv = κλv + Dv. So Dv = (λ² − κλ)v. Since D is diagonal and every entry of v is positive, every diagonal entry of D equals λ² − κλ. So D is a constant multiple of the identity.
- **Two eigenvalues.** Then X² − κX is a constant multiple of the identity, so every eigenvalue of X solves the same quadratic equation, and X has at most two distinct eigenvalues.
  - Since λ is simple, the other eigenvalue θ fills the remaining n − 1 dimensions, and X − θI = (λ − θ)vvᵀ.
- **Equal weight.** The diagonal of X is zero, so θ + (λ − θ)v(i)² = 0 for every i. So all entries of v are equal, and X is a multiple of the all-ones matrix minus the identity: equal weight. ∎

**Beyond edges families.** A Newton search for fixed points, stable or not, found only equal weight on six families (edges on 5, 6 and 7 marks, the elliptic and hyperbolic sets at rank 6, and the full family at rank 6; between 30 and 53 converged runs each). For the full family at rank 6 and above, and for the quadratic sets other than those that are edges families, this is evidence, not proof.

## 3. Why no ready-made quantity proves convergence, even on the smallest families
- **The four quantities fail on the rank-4 families too.** On both rank-4 families, sum of logs, entropy, sum of squares and largest/smallest each rise in one step from a saved share vector. These vectors have a largest/smallest share of about 5 × 10^8 (checked exactly, or to 60 digits; `tools/data/convergence_witnesses.json`).
- **Concentrate, then spread.** From those vectors, one step puts more than 99% of the weight on a single meaning, because two heavy meanings that compare positively feed all their weight into their product. The next steps spread it out again.
- **A spectral quantity also fails.** The largest eigenvalue squared, divided by the sum of all squared eigenvalues, is at most (n − 1)/n, with equality only at equal weight.
  - *Proof of the bound:* the other eigenvalues sum to minus the largest, so their squares sum to at least the largest squared over n − 1. Equality needs two eigenvalues, which gives equal weight as in §2.
  - But it can fall in one step, from 0.5 to 0.25 on 5 marks (checked to 60 digits).
- **So a proof cannot rest on any of these quantities falling at each step.** It must follow the concentrate-then-spread cycle far from equal weight.

## 4. The turn version, for comparison
- The collection's Redrawing Theorem proves convergence for the turn version on the full family (`OPEN-SWEEP.md`, item 13), by a quantity that falls at each step: the sum of the largest k shares.
- The adding map is the turn version without the term that keeps an item when its drawn partner is silent (audit N9). That term is what makes the turn version a mixture of rearrangements, and so it is what makes the largest shares unable to grow.
- Without it, the largest shares can jump, as in §3.

## Verdict
- **Forced (proved):**
  - on every edges family, which includes both connected families at rank 4, the only interior fixed point is equal weight;
  - equal weight attracts nearby (the deep pass's contraction ratios).
- **Checked, not proved:**
  - convergence from every start: every start up to 6 items, and the random larger tables (the deep pass);
  - a unique fixed point on the non-edges families tested.
- **Not forced:** convergence from every start, on any family. Nothing found refutes it, and no proof is reached. The obstruction is now exact: far from equal weight the map concentrates and then spreads, so every standard quantity, and the spectral one, moves the wrong way somewhere.
- **The next step for a proof,** for edges families, is to use the matrix form. With the unique fixed point and the local attraction in hand, what remains is to show that no orbit stays lopsided for ever and that there is no other cycle. The matrix form gives Perron–Frobenius tools for both.

## Limits
- "The long run follows the share map" holds once counts are large. Early rounds also carry the counts already present.
- The Newton search and the witnesses are numerical searches; the witnesses are then checked exactly, or to 60 digits.
- The uniqueness proof covers edges families only.
