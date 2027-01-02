# Packet: members or rules. The three drawings are the three answers, and the answer only matters near the apex

```text
owner: researcher (Fable research session, worktree cranky-ritchie-6f2cda)   reviewer: starscream
tracker: #18     branch: claude/research-packet-905ad9     base: main 1a773e1
question (Will, 2026-10-22, on the floor patch the sweep drawing leaves under a floating cell):
  "This is almost a philosophical question about whether members of a system are the rules of
  the system or not. This is a quasi quantum mechanics question too."  And 2026-10-23: "I never
  said the cells are placed there after, we're just forced to measure them post hoc because we
  don't have a dynamics algorithm or anything."  Then: "Do a fucking breakthrough".
status: evidence for Will. Four short theorems, each proved here in a few lines, with numbers
  by two methods (check.py, check-output.txt). Nothing adopted, selected or recommended.
```

## 1. The answer in two paragraphs

Will's question has an exact geometric form, and the three drawings examined here (the fin, still in the record's field, is not evaluated) are its three answers. Take one cell and ask two plain things about the region it adds: *does the region reach farther from the apex than the cell itself?* and *does it touch the floor with a patch?* A member's region stays within the member's own distance from the apex and does not reach the floor; a rule's region hangs down to the floor as the apex's own cone does. Proved: the tent drawing (shadow) always reaches the floor's rim and never leaves a patch, so it treats a cell as a member whose line of sight to the rule still runs all the way to the rule's base; the sweep drawing (Minkowski) reaches beyond the cell for every cell above the floor (h_p > 0; for a cell on the floor the sweep's farthest point is the cell itself) and always leaves a patch, so it treats every cell at every height as a small apex; the sector drawing never reaches beyond the cell's own distance, and touches the floor only when the cell is farther from the apex than the rim of the cone is (√2), so it treats a cell as a member outright. Each drawing is the extreme answer to one demand: the tent is the *smallest* region with no concavity (every two of its points see each other along a straight line inside it); the sweep is the smallest such region that also carries the cone beneath the cell; the sector is the *largest* region that stays within the cell's fan of directions (so it never carves more of the inside than the cell, T1) and never reaches beyond the cell's own distance from the apex. And all three agree on one thing, proved here as a statement: a point covered by a cell's region never carves more of the accounted interior than the cell itself, so the outside never contradicts the inside under any of them.

The second half is where the choice bites. The two demands, "no concavity" and "never beyond the cell's distance", are compatible exactly for cells at least √2 from the apex, which is the distance of the cone's rim: there the tent lies inside the sector (already proved in Lean), both reach the floor, and the drawings differ only in weight. Nearer than √2 the demands conflict and the drawings diverge violently: for the cell of tracker #10 at distance 0.28, just outside the cone near the apex, the tent gives it 24 times the sector's region, and the ratio grows like one over the square of its depth below the apex's level (9 at depth 0.2, 150 at 0.05, 940 at 0.02). So the whole disagreement between "member" and "rule" lives in the cells closest to the apex, and it is about one picture: a cell just below the apex's level, just outside the cone. Under the tent it casts a thin region all the way to the rim, like a small rule; under the sector it holds a region no bigger than its own small distance, like a member; under the sweep it hangs a full cone to the floor, like an apex. Will has already said what a cell *at* the apex's level is: "In theory, sliding straight out would constitute another A altogether". The three drawings examined here (the fin, still in the record's field, is not evaluated) are three answers to what a cell *just below* that level is, and nothing else in the record decides it.

## 2. The four theorems

Notation as in the evidence file §4. A is the apex, C the vector cone at A (directions within 45° of straight down), K the solid cone cut to the slab, Σ the slab 0 ≤ h ≤ 1, s_p = ‖p − A‖, Cdir({p}) = cone(K ∪ {p}) the fan of p. Rules: tent W_sh(p) = conv(K ∪ {p}); sweep W_M(p) = ([A, p] + C) ∩ Σ; sector Sec(p) = Cdir({p}) ∩ Ball(A, s_p) ∩ Σ.

### T1. The outside never contradicts the inside. [proved]

**Statement.** For each of the three rules, q ∈ W(p) implies carved(q) ⊆ carved(p), where carved(x) = {y ∈ K : ⟨⟨y, x⟩⟩ < 0} is what one cell at x removes from the accounted interior.

**Proof.** The evidence file's self-duality statement (§2, proved) gives carved(q) ⊆ carved(p) ⟺ cone(K ∪ {q}) ⊆ cone(K ∪ {p}) ⟺ q ∈ Cdir({p}). So it suffices that W(p) ⊆ Cdir({p}). Tent: Cdir({p}) is a convex set containing K and p, so it contains their convex hull (in Lean: `shadowOf_subset_Cdir`, CellRules.lean). Sweep: for a ∈ [A, p] and c ∈ C, a + c ∈ Cdir({p}) because a and c both lie in the convex cone Cdir({p}). Sector: by definition. ∎

**Check N4.** For random coverer p and covered q under each rule, q's direction lies in p's fan (polar.py's test) and no sampled cone point is opposed by q without being opposed by p: 364/364, 719/719, 551/551.

### T2. Each drawing is the extreme answer to one demand. [proved]

**Statement.**
(a) The tent is the smallest region containing K and p that is convex (no concavity).
(b) The sweep is the smallest region containing K and the cone hung from p, p + C, that is convex, cut to the slab.
(c) The sector is the largest region that satisfies T1's containment W(p) ⊆ Cdir({p}) and never reaches beyond the cell's own distance, W(p) ⊆ Ball(A, s_p), cut to the slab.

**Proof.** (a) is the definition of the convex hull. (b): conv(C ∪ (p + C)) = {λc₁ + (1−λ)(p + c₂)} = {(1−λ)p + c : c ∈ C} = [A, p] + C, using that C is a convex cone (λc₁ + (1−λ)c₂ ∈ C); and conv(K ∪ ((p + C) ∩ Σ)) = ([A, p] + C) ∩ Σ: a point (1−λ)p + c of depth ≤ 1 splits as λc₁ + (1−λ)(p + c₂) with c₁ ∈ K and depth(c₂) ≤ 1 − t, because λK + (1−λ)(1−t)K = (1 − (1−λ)t)K. (c): any W(p) ⊆ Cdir({p}) ∩ Ball(A, s_p) ∩ Σ = Sec(p), and Sec(p) itself satisfies both. ∎

So the tent answers "straight lines of sight only"; the sweep answers "straight lines of sight, and every cell carries the cone beneath it"; the sector answers "a cell's region is never farther from the apex than the cell". In Will's words the first two make a cell something whose region hangs toward the floor, the last makes it something bounded by its own distance.

### T3. The two demands conflict exactly for cells nearer the apex than the rim. [proved]

**Statement.** conv(K ∪ {p}) ⊆ Ball(A, s_p) if and only if s_p ≥ √2. For s_p ≥ √2, K ∪ Sec(p) = Sec(p) is convex and contains the tent. For s_p < √2, the tent reaches the rim at distance √2 > s_p, and K ∪ Sec(p) is not convex. The sweep reaches beyond s_p for every cell above the floor (h_p > 0): the floor point straight below p is at distance √(r² + 1) > √(r² + t²) = s_p; for a cell on the floor the sweep's farthest point is the cell itself.

**Proof.** The farthest points of K from A are the rim points, at distance √(1 + 1) = √2, so K ⊆ Ball(A, s) ⟺ s ≥ √2, and conv(K ∪ {p}) ⊆ Ball(A, s_p) ⟺ K ⊆ Ball(A, s_p) (the ball is convex and contains p). For s_p ≥ √2, K ⊆ Cdir({p}) ∩ Ball ∩ Σ = Sec(p), so K ∪ Sec(p) = Sec(p), an intersection of convex sets, which therefore contains conv(K ∪ {p}); this is the Lean theorem `shadowOf_subset_Sec` (CellRules.lean) in words. For s_p < √2, the segment from p to the rim point b at p's azimuth is a tent edge lying outside K, and its points near b are at distance near √2 > s_p, hence outside Sec(p) ∪ K, so that set is not convex. The sweep claim is arithmetic. ∎

**Check N1.** Sampled maximum distance from A of points in W(p): for the cell (0.25, 0, 0.875) at s = 0.280, tent 1.20 (exact 1.414, the rim), sweep 1.43 (at least 1.03), sector 0.22 (exact 0.280); for (3, 0, 0.5) at s = 3.04, tent 2.69 (exact 3.04, the cell itself), sweep 3.51 (at least 3.16), sector 3.04. Sampled maxima are lower bounds; the exact values are from the statement.

### T4. The floor patch. [proved]

**Statement.** The area of floor (height 0) outside K covered by one cell's region is: tent, zero for every cell above the floor (positive only for a cell on the floor itself); sweep, t·E(R)·(2 − t) > 0 for every cell (t its depth, E the evidence's direction functional); sector, zero for s_p ≤ √2 and positive for s_p > √2.

**Proof.** Tent: the section of conv(K ∪ {p}) at height z is the hull of the cone's disc with the disc of radius 1 − z − λ(1 − h_p) centred at λp_xy for λ ≤ z/h_p; at z = 0 only λ = 0 is allowed, leaving the cone's disc alone (for h_p = 0 every λ ≤ 1 is allowed and the patch is conv(disc, p_xy) minus the disc). Sweep: the evidence's Steiner computation gives the section excess t·E·(2τ − t) at depth τ ≥ t; at τ = 1 this is t·E·(2 − t) > 0. Sector: a floor point at horizontal distance ρ is at distance √(ρ² + 1) from A, inside the ball iff ρ ≤ √(s² − 1); it is outside K iff ρ > 1; both hold for some ρ iff s > √2. ∎

**Check N2.** Cell (0.25, 0, 0.875): tent 0 (MC 0), sweep 0.1605 closed form against 0.196 ± 0.025 MC, sector 0 (polygon and MC). Cell (3, 0, 0.5): tent 0, sweep 3.385 against 3.29 ± 0.10, sector 2.84 (clipped polygon: the fan's floor trace cut by the disc of radius √(s² − 1)) against 2.95 ± 0.10.

### Numbers for the near-apex picture (check N3)

Cell p = (0.25, 0, 0.875) of tracker #10, s = 0.280, tilt R = 2: tent 0.02854 (MC 0.0288 ± 0.0008), sector 0.00119 (MC 0.00114 ± 0.00015), sweep 0.07535; tent over sector 24. Along the same direction, as the depth t below the apex's level shrinks: ratio 9 at t = 0.2, 38 at 0.1, 150 at 0.05, 940 at 0.02. The closed-form ratio is t·E(R) / (s³ Ω(R)) with s = t√(1 + R²), so it grows like 1/t².

## 3. What this establishes and what it does not

- It establishes that "are members the rules" is not a metaphor here. It is the reach question (T2, T3) and the floor question (T4), and each drawing answers it one way, for every cell, by construction. The sweep's "patch on the floor under a floating cell" is not a defect of the sweep; it is the sweep's answer.
- It establishes where the answer matters: within √2 of the apex (T3). Beyond √2 all three reach the floor and the tent sits inside the sector; the drawings then differ in weight only (first power, third power, or neither, of the distance from A, as in tracker #17).
- It establishes that none of the three drawings lets the outside contradict the adopted inside (T1).
- It does not say which answer is right. The near-apex cell is the picture to judge, and the record holds only Will's sentence about a cell *at* the apex's level.
- Fins are not evaluated. The ball-capped fin satisfies the sector's demand (c) and is a sub-rule of the sector by T2(c).

## 4. The one picture

A cell sits just outside the cone, close under the apex's level, a quarter of the way out. Under the tent it casts a thin region down to the rim of the cone, like a small rule. Under the sector it holds a region no larger than its own short distance from the apex, like a member. Under the sweep it hangs a whole cone to the floor, like an apex. For the cell at distance 0.28 the three regions have volumes 0.029, 0.0012 and 0.075.

## 5. Sources

Repository only: evidence file §2 (self-duality, proved), §4.1–§4.4 (closed forms, heredity, Steiner section); FINDINGS §10–§11; `theory/proofs/lean/Obelisk/CellRules.lean` (`shadowOf_subset_Sec`, read via starscream's review of #10); tracker #10 RESULTS and review; #15 and #17 packets; Will's words as quoted. The Minkowski membership test is `in_minkowski_of` from the #17 run.

## Reproduce

```bash
python3 records/runs/20261023-members-or-rules/check.py
```

About 20 s, no third-party packages.

## Review

Reviewed by starscream 2026-10-23 (pass with changes); required errata applied by the lead on the owner's behalf; see records/runs/20261023-research-packet-review/.
