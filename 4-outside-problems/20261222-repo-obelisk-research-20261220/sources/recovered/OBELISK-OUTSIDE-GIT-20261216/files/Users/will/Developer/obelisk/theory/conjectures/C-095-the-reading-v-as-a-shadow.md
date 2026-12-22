# C-095 The reading V as a shadow: the cone as the state space of one yes-or-no question, and what one reading hides

```text
id: C-095
status: open
aliases: []
claim-map: []
lean: [Obelisk/ConeStateSpace.lean]
assumptions: [C-082's encoding, not adopted: a fact as a real system with three outcomes, is (0), isn't (1) and neither (2); a table ρ is a real symmetric positive semidefinite 3×3 matrix of trace one; its point has horizontal coordinates z = ρ00 − ρ11 and x = 2ρ01 and height h = ρ22 (the weight on "neither"), so that depth below A is 1 − h, the total weight not on "neither"; real tables only, no complex phases; the is-versus-isn't axis n is the direction of the horizontal coordinate z, a sideways direction of the cone, not its upright axis; ω := B/(1 − h), the normalised is/isn't block (the state conditional on the answer not being "neither"), a different object from the table ρ; entropies in bits, and every entropy in part 3 is ω's, not ρ's; part 5 is a reading recorded and not adopted]
```

Agent-written 2026-11-14 UTC by alpha-trion for the head session `b7231f99` (**tracker #221**), on Will's pasted direction of 2026-11-14 as relayed by the head (a paste drafted with his Gemini advisor, which says in terms not to treat it as a ruling to rewrite the approved text): record it as candidate mathematics plus a reading that is **not adopted**. **Status `open`:** parts 2 and 3 are exact statements, checked by `records/runs/20261114-baseline-records/v_shadow_check.py` (exact rational arithmetic where the statement is algebraic, floating point for the entropies; 10 of 10 checks pass after the correction of 2026-11-14; 8 of 8 at first filing) and resting on C-082's Lean where named; part 1 is a clarification, not a theorem; parts 4 and 5 are recorded readings. **The full derivation of the 2×2 Hermitian (Stokes) cone and of the gap between the two entropies, with Lean, is in progress under tracker #225 (a worker session Will opened, not merged); this record will point to it once it is merged, and builds none of it.** Nothing in `theory/CURRENT-POSITION.md`, `theory/APPROVALS.jsonl` or the State Law changes. The three-answer reading of the cone (C-082) is itself not adopted. No definition is motivated by Canonicle or any other application. Reviewed under the tracker by starscream (pass with changes, `records/runs/20261114-baseline-records/review.md`); the findings that touch this record are applied as dated corrections that keep the first wording visible.

## Where it comes from, and what it settles

**A picture first.** Take one point inside the cone, at depth 1 − h below A and distance r from the centre line. Read off one yes-or-no question, is against isn't: you get a number V between −1 and 1, the shadow of the point on the is-versus-isn't direction. *Before*: V looks like the state. *After*: V is one shadow of it. Two very different points cast V = 0: a point on the centre line (given that the answer is not "neither", it is split evenly between is and isn't and is as indefinite as it can be), and a point on the boundary standing across (given that, it is fully definite, just not along this question). The one reading says "one bit of uncertainty" for both; the uncertainty of the normalised is/isn't block, the state given that the answer is not "neither", is one bit for the first and zero for the second. What the single reading hides is that difference, and it is never negative. The uncertainty of the whole three-answer table is a different number, which also depends on the weight on "neither" and on entries a point of the cone does not fix; it is not treated here (part 3, item 5).

*Corrected 2026-11-14 (agent-written, alpha-trion, tracker #221; starscream's review, `records/runs/20261114-baseline-records/review.md`, finding 2):* this picture first said "the state is split evenly", "the state is fully definite" and "the state's own uncertainty is one bit for the first and zero for the second". That is true of the normalised 2×2 block, not of C-082's 3×3 table: the centre-line table with h = ½, diag(¼, ¼, ½), has 1.5 bits.

## 1. Four quantities kept distinct (a clarification, not a theorem)

Their zeros are not to be collapsed into one another.

- **State existence:** the approved L1, whether A is operative; when it is absent there is no number.
- **The standing configuration G_k:** where the state stands relative to the cone at moment k (for instance, its departure, or the point of part 2).
- **The change between records ΔG_k = G_{k+1} − G_k:** what the approved State Law defines L3 from. A standing configuration that does not change has ΔG = 0 however large it is.
- **The net flux across the boundary:** dQ/dt = Φ_in − Φ_out. Zero net flux can coexist with a large standing state; with zero total exchange the ratio (Φ_in − Φ_out)/(Φ_in + Φ_out) is 0/0, no number. The net flux equals the change in what the inside holds only when nothing is made or lost inside (continuity), so it is not a definition of L3.

The conflict between the approved L3 and Will's sentence of 13 November is recorded in TC-044, "What stays open"; nothing here changes it.

## 2. The is/isn't block, divided by its weight (exact)

1. The block of C-082 is B = ½[[(1 − h) + z, x], [x, (1 − h) − z]] (`ConeStateSpace.blockM`, `state_block`), with det B = ((1 − h)² − r²)/4, r² = x² + z² (check V2a, exact). Its eigenvalues are ((1 − h) ± r)/2 (check V2b); the smaller is the least value of the block's form over unit vectors (`blockM_smallest_eigen`, `blockQ_isLeast`). So B has no negative eigenvalue exactly when r ≤ 1 − h, that is, exactly inside or on the cone (`mem_cone_iff_block_nonneg`, `block_psd_iff`); outside, the smaller eigenvalue is −d/2 with d = r − (1 − h) the departure (`place_isLeast`).
2. Dividing by its trace 1 − h > 0 gives the conditional block ω = B/(1 − h) = ½(I + s·σ), the is/isn't state given that the answer is not "neither" (*Corrected 2026-11-14 (agent-written, alpha-trion, tracker #221; starscream's review, `records/runs/20261114-baseline-records/review.md`, finding 2):* this first wrote ρ = B/(1 − h), reusing the letter of C-082's table), with s = (x, z)/(1 − h) and ‖s‖ = r/(1 − h) ∈ [0, 1] inside the cone (check V2c, exact).
3. Along n: V := s·n = z/(1 − h) = ‖s‖ cos θ, θ the angle between s and n; the part across is x/(1 − h) = ‖s‖ sin θ = ±√(‖s‖² − V²) (check V2c).

## 3. What the one reading hides (exact; standard)

With h₂(p) = −p log₂ p − (1 − p) log₂(1 − p):

1. The yes/no reading along n has outcome weights (1 ± V)/2 (check V3a, exact), so its entropy h₂((1 + V)/2) is a function of V alone.
2. The conditional block's own (spectral) entropy S(ω) = h₂((1 + ‖s‖)/2) is a function of ‖s‖ alone (*Corrected 2026-11-14 (agent-written, alpha-trion, tracker #221; starscream's review, `records/runs/20261114-baseline-records/review.md`, finding 2):* this first said "the state's own (spectral) entropy"), and it is the least of the reading entropies over all axes: along a unit axis m the weights are (1 ± s·m)/2, h₂((1 + y)/2) falls as |y| grows, and |s·m| ≤ ‖s‖ with equality along s/‖s‖ (Cauchy–Schwarz; check V3b on a grid of 3600 axes, worst gap 1.5e−6).
3. So h₂((1 + V)/2) − h₂((1 + ‖s‖)/2) ≥ 0: that is what the single reading hides.
4. The two V = 0 cases: the centre line (‖s‖ = 0, ω = ½I): reading entropy 1 bit, the block's own entropy 1 bit. The boundary point standing across (‖s‖ = 1, ω = ½[[1, 1], [1, 1]], pure): reading entropy 1 bit, the block's own entropy 0 (checks V3c to V3e, which build both blocks from (z, x, h) and compute their eigenvalues; *Corrected 2026-11-14 (agent-written, alpha-trion, tracker #221; starscream's review, `records/runs/20261114-baseline-records/review.md`, finding 2):* this first wrote ρ for ω and "own entropy" for the block's).
5. **The table's own entropy is not treated.** A point (z, x, h) of the cone does not fix C-082's table: ρ02 and ρ12 are free within positive semidefiniteness, and the table's spectral entropy depends on h and on them as well. The centre-line table with h = ½, diag(¼, ¼, ½), has 1.5 bits, not 1; the table with the same point and ρ02 = ¼ has about 1.22 bits (checks V3f, V3g). Nothing in this record is a statement about the table's entropy. (Added by the correction of finding 2.)

## 4. Four places in the cone (a recorded reading)

From the closing message of the Claude Code session `783014d6` (the session the head names "Polarity catuskoti ontology theory audit"; its last assistant message, 2026-11-14T14:40Z, section "State as a continuum of excitement"; transcript not in the repository), in this encoding:

- **The top point** (depth 0, all weight on "neither"): nothing excited in A's question; a state of the system, not "no system".
- **The centre line** (r = 0): excited, and least definite (split evenly between is and isn't).
- **The boundary** (r = 1 − h): most definite.
- **Outside** (d > 0): no table reaches it; its block would have the negative eigenvalue −d/2.

That session's own flags, in substance: excitement has a ceiling here, because depth below A stops at the base where the weights add to one (a system with finitely many levels, not a field, whose excitation has no ceiling; whether excitement is bounded is then a question for nature); and the boundary is where the state is most definite, which sits against Will's sentence of 13 November that zero departure means no state ("L3 is the measure of the state's departure from the cone surface boundary. if that departure is zero there is no state"). It flagged that and did not resolve it; neither does this record. It also kept graded state apart from activation: activation is one value for the whole system per window, given from outside; depth below A is a value at each place.

## 5. The reading, recorded and not adopted

Will's typed words, marked by him as not a ruling (ledger `dec-20261114-b7231f99-msg-8523`, 2026-11-14T14:55Z; a slur omitted there and here): "in my head, V represents something like a "state of the system" reading, where L2 is something like magnitude and L3 like direction (in 3d that is in a way symmetry?)" and "this is me thinking out loud."

The reading, in the wording of the block Will pasted on 2026-11-14 (ledger row `dec-20261114-b7231f99-msg-9102`, item 2b; a paste, not his typed words, written in the advisor work the block itself names; not his): the magnitude ‖s‖ in the L2 role, the cosine cos θ in the L3 role, and V = s·n = ‖s‖ cos θ as L2 × L3. His own typed words are only those quoted above ("L2 is something like magnitude and L3 like direction"). *Corrected 2026-11-14 (agent-written, alpha-trion, tracker #221; starscream's review, `records/runs/20261114-baseline-records/review.md`, finding 3):* this first said "the magnitude ‖s‖ in the role he thought out loud for L2, and the cosine cos θ in the role of L3" without saying whose the identification is, so that read next to his quote it looked like his. Two tensions, stated exactly and resolved neither way:

1. **Activation is given from outside.** His standing rulings say activation is given from outside and no measurement method or formula for it is approved (W-055, W-082, W-083). ‖s‖ = r/(1 − h) is computed from the cone. So either this magnitude is not activation (it is how definite the state is), or that ruling would change, which is his.
2. **L3 is a change between two records.** The approved L3 is the signed, normalised change in the leftover room between two records; cos θ is read off one configuration (part 1). The two are different kinds of quantity. Likewise the approved V(W) = L2(W) · L3(W) is over a window between two records; the V := z/(1 − h) of part 2 is one configuration's quantity, and shares the symbol only under this reading. (The sentence on V added by the correction of finding 3.)

The three-answer reading of the cone (C-082) on which this rests is itself not adopted.

## Proof status and limits

- **Proved in Lean (C-082, not rebuilt here):** the block's least value and its link to departure, and realisability exactly inside the cone (`ConeStateSpace.blockM_smallest_eigen`, `blockQ_isLeast`, `place_isLeast`, `state_block`, `mem_cone_iff_block_nonneg`, `block_psd_iff`).
- **Exact, checked by script, not in Lean here:** det B, the eigenvalues, the division by the trace, the reading weights, the entropy inequality for the conditional block ω, and the two V = 0 cases; the table's own entropy is not treated beyond the two checks of part 3, item 5. Their full derivation and Lean belong to tracker #225, not to this record.
- **Real tables only.** With complex phases the shadow is four-dimensional (the Stokes cone of tracker #225); nothing here treats it.
- Parts 1, 4 and 5 are clarification and readings. Nothing is adopted; no meaning is given to A, L2, L3, V, height or the inside.

## Known law

The Bloch-ball (here real, Stokes) description of a two-level system, and the fact that the von Neumann entropy of a qubit is the least Shannon entropy over projective measurements, are standard quantum information; named from memory for orientation only.
