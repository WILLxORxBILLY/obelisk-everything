# Packet: three proofs closing computed gaps (sector and sweep downward lean; the volume form of a "never" property equals its set form)

```text
owner: researcher (Fable research session, worktree cranky-ritchie-6f2cda)   reviewer: starscream
tracker: #31     branch: claude/research-packet-905ad9     base: main 20830bb
occasion: Will, 2026-10-26: "find a bunch of stuff to work on autonomously". These close items the
  2026-10-23 review of #17 and #20 left as computed or conjectured (#17 F4, F6; #20 F9) and the
  gap it named in #16 F1 and #17 F1 (volume "never" against set containment).
status: proofs in prose, each checked numerically (check.py, check-output.txt). Candidate Lean
  statements listed for alpha-trion; none written. Nothing adopted; the drawing rule stays open.
```

## 1. The answer in two paragraphs

Three things that stood in the record as "computed" or "conjectured" are now proved. First, under the sector drawing a lone cell nearer the apex than the rim always moves downward as well as inward when it shrinks its region fastest, exactly as under the tent: the exact derivative of the sector's solid angle Ω(R) is (√2/(R√(R²−1)))(1 − √2/√(1+R²)), the downward lean reduces to F(R) := R(1+R²)Ω′(R) > 3Ω(R) for every R > 1, and this holds because both F and Ω increase with R, F exceeds 3Ω by an explicit margin near R = 1 (at least √ε(1/√3 − 3ε/√2) with ε = R² − 1), exceeds the limit 3Ω(∞) = 1.95 from R = 3 on (F(3) = 2.76), and in between is certified on 200,000 bracketing intervals on [1.12, 3] with a smallest margin of 0.33 (the difference F − 3Ω is smallest, 0.34, at the left end; the ratio F/Ω never falls below 9.13, its minimum near R = 2.2, against the 3 required). Second, the sweep's lean is a one-line consequence of its closed form: at fixed distance out, the derivative of the one-cell gap in depth is −(1/3)[arccos(1/R)(3 − 3t + t²) + tE(R)(3 − 2t)], negative for every cell above the floor.

Third, and more useful, the gap between a "never" about volumes and a containment about sets closes for all three drawings. Review findings #16 F1 and #17 F1 said: a containment ("each cell's region holds the targets of the move") implies that the move never raises the gap, but the converse was not shown. It holds. If some target q of a move from p lies outside p's region and the cone, then placing a neighbour o just beyond p on p's own line of sight makes p contribute nothing while the move to q adds a piece of positive volume, so the gap rises. Hence for the tent, the sector and the sweep, "this kind of move never raises the gap, in any configuration" is exactly the same statement as "each cell's region contains the targets of that kind of move". So the straight-pull property of #10 and the straight-down property of #17 are, for these drawings, nothing more and nothing less than the containments the reviews named, and the pictures put to Will about volumes are pictures about shapes. Checked by example: with o = A + 1.02(p − A), the straight-down move raises the tent's gap by 0.045 and the sector's by 0.005 and the sweep's not at all; the straight pull of #10 raises the sector's by 0.0021 and the tent's and the sweep's not at all, each case matching whether the target lies inside the cell's own region.

## 2. The proofs

Notation as in the #18 packet: A the apex, K the solid cone, C the vector cone at A, Σ the slab; a cell p at distance r from the axis, height h, depth t = 1 − h, tilt R = r/t, distance s = √(r² + t²) from A. "Lowering" is h ↓ at fixed r, i.e. t ↑.

### T1. The sector's one-cell downward lean, for s ≤ √2. [proved]

**Closed form.** FINDINGS §11.2 with errata §12.1: gap = s³Ω(R)/3 with Ω(R) = √2·arccos(1/R) + 2·arcsin(√(1+R²)/(√2 R)) − π.

**Lemma 1 (Ω′).** Ω′(R) = (√2/(R√(R²−1)))·(1 − √2/√(1+R²)) > 0 for R > 1.
*Proof.* d/dR arccos(1/R) = 1/(R√(R²−1)). Write g = √(1+R²)/(√2R), so g² = ½ + 1/(2R²), g′ = −1/(2gR³), 1 − g² = (R²−1)/(2R²), and g√(1−g²) = √(R⁴−1)/(2R²); hence d/dR[2 arcsin g] = 2g′/√(1−g²) = −2/(R√(R²−1)√(R²+1)). Add. Positivity: √2 > 2/√(1+R²) ⟺ 1 + R² > 2 ⟺ R > 1. ∎ (check P1: relative difference from finite differences 1.3·10⁻⁷ at nine values of R.)

**Lemma 2 (the lean as an inequality).** At fixed r, ∂gap/∂t = s t Ω − s³RΩ′/(3t); the velocity's height component is −∂gap/∂h = ∂gap/∂t; it is downward iff 3Ω(R) < R(1+R²)Ω′(R) =: F(R).
*Proof.* ∂s/∂t = t/s and ∂R/∂t = −R/t; differentiate s³Ω/3 and use s²/t² = 1 + R². ∎ (This is the inequality starscream reduced it to in #17 F6, with the minimum 9.13 they found at R ≈ 2.2.)

**Lemma 3 (F).** F(R) = √2·u·(u − √2)/√(R²−1) with u = √(1+R²), and F is increasing in R.
*Proof.* Substitute Lemma 1. In the variable u ≥ √2, √(R²−1) = √(u²−2) = √(u−√2)√(u+√2), so F = √2·u·√(u−√2)/√(u+√2), and d(ln F)/du = 1/u + 1/(2(u−√2)) − 1/(2(u+√2)) = 1/u + √2/(u²−2) > 0; u increases with R. ∎

**Lemma 4 (Ω near 1).** With ε = R² − 1 > 0: Ω = √2·arctan(√ε) − 2·arcsin(√(ε/(2+2ε))) exactly, and Ω ≤ ε^{3/2}/√2.
*Proof.* arccos(1/R) = arctan(√(R²−1)) since cos θ = 1/R gives tan θ = √(R²−1); and 1 − g² = ε/(2+2ε) gives arcsin g = π/2 − arcsin(√(ε/(2+2ε))). For the bound, arctan x ≤ x and arcsin y ≥ y give Ω ≤ √(2ε)(1 − (1+ε)^{−1/2}) ≤ √(2ε)·ε/2. ∎ (check P1: the two forms agree to 12 digits.)

**Theorem (T1).** F(R) > 3Ω(R) for every R > 1; so for s ≤ √2 a lone cell under the sector lowers itself while shrinking its region fastest.
*Proof.* (i) 1 < R < 1.128, i.e. ε < 0.272: F = √2·u·ε/(√ε(u + √2)) ≥ √ε/√(2+ε) ≥ √ε/√3 (using u ≥ √2 and ε ≤ 1), and 3Ω ≤ 3ε^{3/2}/√2 by Lemma 4; the difference is at least √ε(1/√3 − 3ε/√2) > 0 iff ε < √2/(3√3) = 0.272. (ii) R ≥ 3: F(R) ≥ F(3) = 2.764 by Lemma 3, and 3Ω(R) < 3Ω(∞) = 3π(√2−1)/2 = 1.952 since Ω increases (Lemma 1) to that limit. (iii) 1.12 ≤ R ≤ 3, which overlaps (i): since F increases and Ω increases, on each interval [a, b] one has F(R) − 3Ω(R) ≥ F(a) − 3Ω(b); on 200,000 equal intervals the smallest such bracket is 0.3299 > 0 (check P2). The only computation in the proof is (iii), a finite list of evaluations of elementary functions with margins far above rounding. ∎

**Beyond s = √2** (the floor-cut sector) the lean stays computed: the #17 grid (570 moves) and starscream's 6,772 found no rise; no proof is offered here.

### T2. The sweep's one-cell downward lean. [proved; starscream's #20 F9 argument written out]

Closed form (evidence §4.4): gap = t·E(R)·(3 − 3t + t²)/3 with E(R) = √(R²−1) − arccos(1/R), E′(R) = √(R²−1)/R. At fixed r, dR/dt = −R/t, so d/dt[tE(R)] = E − RE′ = −arccos(1/R). Hence
  ∂gap/∂t = −(1/3)[arccos(1/R)(3 − 3t + t²) + tE(R)(3 − 2t)],
and every factor is positive for R > 1 and 0 < t ≤ 1 (3 − 3t + t² = (t − 3/2)² + 3/4; 3 − 2t ≥ 1). So the sweep lowers every lone cell above the floor. ∎ (check P3: agrees with finite differences to six decimals at three points.) The tent's lean is #17 F2 (derivative −arccos(1/R)/3).

### T3. The volume form of a "never" property equals its set form, for the three drawings. [proved]

**Setting.** A *move type* assigns to each admissible cell p a set M(p) of admissible targets (straight pull: the segments from p to points of K, outside K; straight down: the vertical segment below p, outside K). The *volume form* of the property is: in every configuration, moving one cell p to any q ∈ M(p), the others fixed, never raises the gap. The *set form* is: for every p, M(p) ⊆ W(p) ∪ K.

**Theorem.** For W the tent, the sector or the sweep: volume form ⟺ set form.

*Proof.* (⇐) is heredity: q ∈ W(p) gives W(q) ⊆ W(p) (tent: a convex set containing K and q contains conv(K ∪ {q}); sweep: #17 F1; sector: q's fan lies in p's and s_q ≤ s_p), and the union with the other cells' regions can only shrink. (⇒) Suppose q ∈ M(p) with q ∉ W(p) ∪ K. Three facts about the three drawings:
1. *A neighbour beyond covers p.* For λ > 1 let o_λ = A + λ(p − A). Then p ∈ W(o_λ): tent, because the segment [A, o_λ] lies in conv(K ∪ {o_λ}); sweep, because [A, o_λ] ⊆ [A, o_λ] + C; sector, because p has o_λ's direction and a smaller distance from A. By heredity W(p) ⊆ W(o_λ). For a cell on the floor (h = 0), o_λ lies below the slab; use instead o = (λ p_x, λ p_y, 0), which covers p because p lies on the segment from o to the rim point of K on p's ray, and which tends to p as λ ↓ 1.
2. *Continuity.* W(o_λ) → W(p) in Hausdorff distance as λ → 1: the tent is the convex hull of a fixed compact set and a moving point; the sweep is a fixed cone added to a segment whose far end moves; the sector's fan and ball both vary continuously with the cell. W(p) ∪ K is closed and does not contain q, so some ball B(q, ρ) misses it, and for λ close enough to 1 the ball B(q, ρ/2) misses W(o_λ) ∪ K.
3. *A cell's region has volume next to the cell.* W(q) ∩ B(q, ρ/2) has positive volume: the tent contains the union of the segments from q to K, a solid cone with apex q; the sweep contains the tent; the sector contains the points A + σu for u in the fan within a small angle of q's direction and σ slightly below s_q, a set of positive volume because C has non-empty interior.
Now compare {o_λ, p} with {o_λ, q}. By 1, gap({o_λ, p}) = gap({o_λ}). By 2 and 3, W(q) adds a piece of positive volume outside W(o_λ) ∪ K, so gap({o_λ, q}) > gap({o_λ}). The move p → q raised the gap in the configuration {o_λ, p}, contradicting the volume form. ∎

**Consequences.** (a) #17 F4 is an equivalence for the three drawings: "lowering never raises the gap" ⟺ the vertical segment below each cell lies in its region ∪ K; the sweep satisfies it, the tent and the sector do not. (b) #10's straight-pull property is an equivalence: "pulling toward the cone never raises the gap" ⟺ each region contains the segments from the cell to the cone; the tent and the sweep satisfy it, the sector does not for cells within √2 of the apex (starscream's #10 finding 1 gave ⇐). (c) The pplx-triage desk's minimal rule V (#16) is minimal among rules with the set forms; by this theorem that is the same as minimal among the three drawings' kind of rule with the volume forms, which answers #16 F1 for these drawings. (d) The theorem uses only facts 1–3; any hereditary union rule with a covering neighbour, continuity and volume next to the cell has the same equivalence. V = conv(K ∪ Sec(p)) of #16 has facts 1–3: fact 1 because p ∈ Sec(o_λ) ⊆ V(o_λ) and V is hereditary (#16 round 9, prose proof, not Lean); fact 2 because V is the hull of a compact set that varies continuously; fact 3 because V(q) contains the tent of q. Under heredity the set form M(p) ⊆ W(p) ∪ K is equivalent to #16's form W(q) ⊆ W(p) for every target q.

(check P4: with o = A + 1.02(p − A), straight down from (2, 0, 0.6): tent +0.0454, sector +0.0051, sweep 0, matching q ∉ W(p) for the first two and q ∈ W(p) for the sweep; the #10 pull from (0.25, 0, 0.875): tent 0, sector +0.0021, sweep 0, matching q ∈ W(p) for tent and sweep and q ∉ Sec(p).)

### T4. Under the slowing speed law the surface is approached like 1/t², never reached. [proved for the tent and the sweep on the floor; computed for the sector]

The package's alternative speed law, speed = departure (`gradient_x_departure`, the alternative #20 W2 names, under which the approach to the surface is asymptotic), gives d′ = −d·|pull along the normal|. Near the surface the pull is proportional to √d (#20 W2, proved for the tent: (2/3)√(d/t_h)), so d′ = −c·d^{3/2} and d(t) = 4/(c(t − t₀))² for large t: a power law in time, never zero under the law (the package would record a landing at its tolerance, 10⁻⁹, near t ≈ 1.3·10⁵). On the floor, where cells that started far out end up sliding inward (#20), the pull is the radial derivative at depth 1, √(R²−1)/(3R) with R = 1 + d, so c = √2/3 and d·t² → 18, for the tent and the sweep alike (their closed forms agree at depth 1). Check (check2.py, lone cell from (1.5, 0, 0.5), 400 time units): never lands under any drawing; d·t² rises monotonically toward 18 (tent 17.38 and sweep 17.64 at t ≈ 400); the sector, which stops its descent at height 0.056, has its own constant (5.38 at t = 396). So, of the two speed choices the package declares and Will has not chosen between, "speed equals the pull" lands in finite time, so in test worlds run with it the surface is reached, not approached as a limit, while "speed equals the pull times the departure" never lands and approaches as a power law in time, not exponentially. H1 itself is unchanged by either; which speed, if any, is Will's choice, and this packet only states what each would do.

## 3. What this changes in the record's wording (proposed "later results" notes, for the lead to lift at merge)

The merged packets are not edited here. Once starscream has confirmed the proofs, the lead may append the following to each, verbatim:

- **#17, `records/runs/20261022-shadow-vs-minkowski/PACKET.md`, at the end:** "Later result (2026-10-26, `records/runs/20261026-lean-proofs/PACKET.md` T3, tracker #31): the converse in F4 is proved for the tent, the sector and the sweep. For these drawings, 'lowering a cell straight down never raises the gap, in any configuration' is equivalent to 'the vertical segment below each cell lies in its own region or the cone'. The same holds for #10's straight pull: 'never raises' is equivalent to 'each region contains the segments from the cell to the cone'. The one-cell sector straight-down claim in F3 and §6 is proved for cells within √2 of the apex (T1 there); beyond that it stays computed."
- **#16, `records/runs/20261022-pplx-triage/PACKET.md`, at the end:** "Later result (2026-10-26, `records/runs/20261026-lean-proofs/PACKET.md` T3, tracker #31): for hereditary union rules with a covering neighbour on the cell's line of sight, continuity in the cell and positive volume next to the cell (the tent, the sector, the sweep, and V = conv(K ∪ Sec(p)) (heredity by #16's prose proof) all have these), a 'never raises the gap' property about volumes, holding in every configuration, is equivalent to its set form. So V's minimality (review F1) holds in the volume form as well as the set form, among rules of this kind."
- **#20, `records/runs/20261023-where-cells-go/PACKET.md`, at the end:** "Later results (2026-10-26, tracker #31 and #30): W5's downward lean is proved for the sector within √2 of the apex (`records/runs/20261026-lean-proofs/PACKET.md` T1) and for the sweep (T2); beyond √2 the sector's stays computed. W3's attraction is proved for any two cells under all three drawings: the drawn volume is non-decreasing in their angular separation (`records/runs/20261026-attraction-map/PACKET.md` T1), so two cells never push apart. With two cells, #30 also finds (computed, height 0.6, distance 2.0) that pairs starting 30° or less apart under the sector, 25° or less under the tent and the sweep, meet before landing, so this packet's picture sentence 'Two neighbours … land apart' holds for its 60° start only; with three or more cells nothing is proved (three-cell runs there). Under the slowing speed law the departure decays like 1/t² (lean-proofs T4)."

None of this is a ruling.

## 4. Candidate Lean statements (for alpha-trion; not written here)

1. `sector_omega_deriv`: the closed form of Ω′ (Lemma 1), from Mathlib's derivatives of `arccos` and `arcsin`.
2. `sector_lean_iff`: Lemma 2 as an equivalence between the sign of the depth derivative and F > 3Ω.
3. `sector_lean_of_near` and `sector_lean_of_far`: the two analytic ends of T1 (ε < 0.272; R ≥ 3). The middle interval is a finite computation and is better left as a numeric certificate (to be made interval-arithmetic if it is to count as verified) than as Lean.
4. `sweep_depth_deriv_neg`: T2.
5. `never_raise_iff_contains`: T3, stated for a union rule with hypotheses 1–3 as explicit assumptions, then instantiated for `shadowCl`, `sectorCl` and the sweep from WeekFacts.lean. Fact 1 for the tent and the sweep is a segment inclusion; for the sector it is A-dominance (`ADom`), already in CellRules.lean.

## 5. What this packet did not do

- No proof of the sector lean beyond s = √2 (floor-cut), nor of the sector's lean for interacting cells.
- No Lean; the statements above are suggestions.
- T1's middle range rests on a finite floating-point computation with margins of 0.34 against rounding errors of order 10⁻¹²; it is not an interval-arithmetic certificate.
- T3 assumes the move's target is admissible (outside K, in the slab) and that o_λ is admissible for λ slightly above 1; for cells on the floor a neighbour farther out along the floor serves (fact 1).

## Reproduce

```bash
python3 records/runs/20261026-lean-proofs/check.py
python3 -u records/runs/20261026-lean-proofs/check2.py
```

About five seconds; package closed forms only.

## Review

Starscream, 2026-10-26, as part of the set review of #30, #31 and #32 (`records/runs/20261026-research-packet-review/review.md`): pass with changes. Every required finding is applied above as worded; the list is in `records/runs/20261026-research-packet-review/errata-applied.md`. The review's own reruns and adversarial cases are recorded there. Nothing is adopted; the set goes to main only on Will's word.
