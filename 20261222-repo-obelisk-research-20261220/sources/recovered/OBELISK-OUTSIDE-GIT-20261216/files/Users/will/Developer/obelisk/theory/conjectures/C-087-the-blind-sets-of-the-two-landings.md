# C-087 The blind sets of the two landings and their overlap: what both miss is exactly the (+, −, −, +) squares

```text
id: C-087
status: proved
approval: W-106
aliases: []
claim-map: []
lean: [Obelisk/ShadowKernel.lean, Obelisk/LandingKernel.lean]
assumptions: [one flat slice through the centre line; the records' place lattice (C-057), unit place weights; the Two-points landing at an even split, the records' encoding of W-097, W-098 and W-100 (half of a place's sending where its arm down meets the surface, half where its arm across meets it; a surface place lands whole on its own band); the flat landing of C-086 and the conserving profiles c_k/N, agents' readings of a what-if, not rulings; for item 5, any landing in which each surface place lands wholly, with nonzero weight, on its own band; amounts sent by fixed places, nothing moving; nothing round the axis]
```

Agent-written 2026-11-14 UTC by alpha-trion for the head session `b7231f99` (**tracker #221**), on Will's typed direction to make the breakthroughs the baseline (ledger `dec-20261114-b7231f99-msg-8360`), under his rule entered by W-105 (TC-044): he defines what the things are, mathematics determines what follows, how the fields and the boundary behave is derived and tested, never picked. Source: `records/runs/20261114-foundations-onslaught/01_DEC_HODGE_SHADOW_KERNEL.md`, sections S2, S3, S4 and S6 (session `22fdf85b`, filed under tracker #217), script `track1_verify.py` (checks S2, S3-a, S3-b, S4, S6-a to S6-d-NEG; exact rational arithmetic except S6-c). `proved` means proved by hand in the source and checked by its script, with the Lean named per item; item 6 is checked only and is marked so. **No landing is chosen, nothing is adopted.** No definition is motivated by Canonicle or any other application. Not yet independently reviewed under the tracker.

## Where it comes from, and what it settles

**A picture first.** *Before*: two ways a place's sending could reach the surface. Two points: half at each cast point. Flat: the whole sending on every band between them. Each is blind to n(n−1)/2 directions of pattern. *After*: the patterns both are blind to are exactly the records' little (+, −, −, +) squares (C-069), no more and no fewer. Each landing misses n − 1 further patterns, all touching the surface. Two points can only paint back "a number at the down end plus the same kind of number at the across end" (fields the mirror leaves unchanged); the flat landing only "a height at the far end minus a height at the near end" (fields the mirror turns over). Together they make every field obeying the records' lattice rule, and the squares are what pairs to zero with every such field. If instead a place's sending is conserved over its stretch, the plain squares become visible and what hides is the same swirl measured per unit of stretch.

## Statement

Notation as in C-086; dn_k(e), ac_k(e) the down and across readings of C-069; sq_w the unit squares.

1. **Two points.** K_tp e(k) = ½(dn_k(e) + ac_k(e)) has rank n and a blind set of dimension n(n−1)/2. (records' `LandingKernel.landing_finrank`, C-069 item 5; not new)
2. **The overlap.** ker K_tp ∩ ker K_flat = {e : dn_k(e) = 0 and ac_k(e) = 0 for all k} = span{sq_w}, of dimension (n−1)(n−2)/2. Complements: ker K_flat = span{sq_w} ⊕ span{T_m}, T_m = (m,m) + (m+1,m+1) − (m+1,m); ker K_tp = span{sq_w} ⊕ span{U_m}, U_m = (m,m) + (m+1,m+1) − 2(m+1,m), 0 ≤ m ≤ n−2. (by hand, from C-086 item 1 and C-069's `ker_readings`; check S3-a, exact, n = 2 to 9)
3. **Together.** ker K_tp + ker K_flat is the hyperplane annihilated by σ(i,j) = (−1)^i + (−1)^j, the one field both landings see that neither kernel explains, a lattice artefact with no smooth limit; in the continuum the two visible sectors meet only in zero. (by hand; S3-a, S3-b)
4. **What each sees.** Visible(Two points) = {a(i) + a(j)}, visible(flat) = {B(i+1) − B(j)}, each of dimension n; both lie in the split fields F(i) + G(j) (the records' lattice rule W2, dimension 2n − 1), together they make all of them, and the unit squares span the annihilator of the split fields (C-069's `perp_ker_iff`). (by hand; S4, exact, n = 2 to 9)
5. **Conserving profiles.** If place a → b puts c_k/N_ab on band k ∈ [a, b), c_k > 0, N_ab = Σ_{k=a}^{b−1} c_k, then e is invisible exactly when e/N is a circulation, and no unit square is invisible, for any positive c and any n. Any landing in which each surface place lands wholly, with nonzero weight, on its own band has rank n and blind dimension n(n−1)/2 (records' `landing_surjective`), with smallest invisible support exactly 3 places; without that hypothesis the count fails (rank 3, kernel 7 at n = 4 for two named landings). (by hand; S6-a, S6-b, S6-d-NEG)
6. **Angle-even profile (checked only).** No square is hidden; only the n − 1 surface triangles survive; the overlaps with the Two-points and flat blind sets have dimensions (n−1)(n−2)/2 + 1 and (n−1)(n−2)/2 − 1 for 3 ≤ n ≤ 12. Checked in floating point, n ≤ 12; proof open. (S6-c)

## Why it matters for tests

- The count n(n−1)/2 is the same for every landing of the kind in item 5, so a count of hidden directions cannot tell such landings apart (C-088 item 4).
- Which patterns hide depends on the landing; under conserving profiles the squares are not what the landing destroys.

## What failed (from the source)

- The brief's "the (+, −, −, +) squares are what Shadow destroys" holds for the flat profile only; it is false once a place's sending is conserved over its stretch (item 5; source table of claims, S3a against S6a).

## Proof status and limits

- **Lean.** Item 1 is the records' `LandingKernel` (C-069); C-086's `ShadowKernel` is the input to item 2. Items 2 to 5 are by hand and checked exactly; item 6 is checked only. Nothing new here is in Lean.
- **One flat slice, unit place weights.** Nothing round the axis. No landing and no profile is chosen; each Shadow profile is a free choice nothing Will has said fixes.
- This is a statement about encodings. It gives no meaning to any item Will holds.
