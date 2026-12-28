# Review B of the structure-methods findings (sweeps 5 to 8, queue items B2, B3, C1 to C5, E1, E2, E3, E6)

**Tracker #163.** Agent-written 2026-11-11 by `starscream` (independent reviewer; not the owner of any file reviewed). Part B of two; part A (sweeps 1 to 4, records C-040, C-042, C-043, C-045, C-046, C-047) is reviewed separately and not duplicated here. Nothing here is adopted or approved; only Will adopts.

## Version reviewed

The run folder is uncommitted by design. I reviewed the working files pinned by SHA-256 and confirmed every hash before reading (`shasum -a 256`, all seven match the brief to me):

```
2ebebbfceabafb90e6529538cf433955324e43ad0c2139865fd1bcfae0eec4b4  FINDINGS.md
c16fc6129ef8191284563f37f017ecd920f04b68eeb0bb0ba346a9f1e53fd5e5  QUEUE.md
066cda6f3be2afdbca93b8962c9a013804f088e97b4909d9b499f13e78674168  brief.md
f64e0213ad473bf44f42fce46abb58e6903f0db41963d92a9795a53f3c44d0ac  sweep-5-multiway-and-topology.md
07bd3ad7e878d077fa75c7a8fdb58df69c8300d0d0f43e60814545631707e7d1  sweep-6-loops-curvature-coupling.md
01be5d2be90d6945d82871166f03e30fd4bfec1006a8dc498678afdf0a079fb0  sweep-7-valleys-scales-critical-points.md
caa462d9a883b02792c4a942f54c706a05f9a9e977bedac9eea828cc3c83e089  sweep-8-self-excitation-and-cross-influence.md
```

Records and Lean read with `git show "claude/session-e13cf057-20261111:..."` at **`1036feeab76809ad66bce5dd8ccce3179771472c`** (the branch head when I read it). The sweeps read `13bbce4b`. Between the two, `SurfaceLoop.lean`, `CastGeometry.lean` and `DriftDiffusion.lean` are unchanged (`git diff --stat` empty for them). C-045 and C-046 changed in one sentence each, and C-049 and C-050 were added. C-050 was committed at 20:27:27, before FINDINGS.md was last written (file time 20:29). Also read: `records/runs/20261111-surface-questions/interactions.md` section 1 and `coupled_example.py`, plus `theory/CURRENT-POSITION.md` line 27 and `theory/proofs/lean/Obelisk/Geometry.lean` (`Place.Outside`) on that branch.

## Verdict

**Pass with changes (20 findings).** Nothing in it reads anything as activation, makes a claim about a market, or builds on a pairing or angle from A. The query counts check out (24 + 24 + 23 + 24 + 21 + 20 + 25 + 21 = 182). Most rows for sweeps 5 to 8 are faithful. But several of the headline mathematical sentences are stronger than the sweeps or the mathematics allow. One of them (finding 2) contradicts a proved record that In short 2 says is not contradicted. One (finding 1) treats a point the approved text settles as open. Finding 3 would make a stated prediction reject laws inside C-044's own class. All can be fixed by rewording; none needs new research.

## Findings, most serious first

### 1. "Whether A counts as a place … No record fixes either": the approved text fixes it

- **Sentence.** FINDINGS §2, C-041 bullet: "Whether a current can run round it depends on whether places link across directions and whether A counts as a place. No record fixes either." Sweep 5 §B3.3 uses the same condition ("If A itself counts as a place, the slice at h = 1 is a whole plane … b₁ = 0").
- **Evidence.** `theory/CURRENT-POSITION.md` line 27 says expressions may sit on the surface "except at the apex, which is A itself and reserved for A. [S49] A cell is never level with A … The cell domain is height < 1." [W-020]. The Lean of record agrees. `Geometry.lean` `Place.Outside` excludes `height = 1 ∧ axisDist = 0` ("never at the apex, which is reserved for A"), and `MoveKinds.IsCell` adds `height < 1`.
- **My working.** With heights in [0, 1] (`Place.height_mem`), the cell region is {0 ≤ h < 1, r ≥ 1 − h}. Every horizontal slice is the plane minus an open disc of radius 1 − h > 0, so the region retracts onto a circle and b₁ = 1. Even if places at height 1 were admitted, the apex is excluded, the slice at h = 1 is a punctured plane, and b₁ is still 1. The sweep's "b₁ = 0 if A is a place" is a case the approved text rules out.
- **Correction.** "The region of cells has one loop round the axis that cannot be shrunk (b₁ = 1). This is fixed by the approved text: the apex is A and is not a place, and cells lie below height 1 (CURRENT-POSITION §1, S49, W-020). Whether a current can run round that loop depends only on whether places are linked across directions, which no record has." Delete the A-as-place branch in §2 (and flag it to the sweep owner for sweep 5 §B3.3 and §3 "Consequence").

### 2. "Any switch in a finite record would be a rounded crossover" contradicts C-044 as proved

- **Sentence.** FINDINGS §2, C-041 bullet, "Coarse-graining": "The cone is bounded with fixed spacing, so any switch in a finite record would be a rounded crossover." Also §2, C-044 bullet "The threshold is an idealised one": "… on a line or a tree with no loops there is no lasting switch."
- **Evidence.** C-044 items 4 and 5 (`no_switch`, `switch_on`, `switch_on_iff_symm`) are proved for any finite set of places `X`. The deterministic loop has an exact, sharp threshold at γλ = 1 at every finite size, including one place on a line. The memory example (`interactions.md` §1) has a sharp fold at finite size. Rounding at finite size in sweep 7's source (S1 §IX.2) is a statement about statistical mechanics with fluctuations (temperature). The "no switch on a line or tree" results (S3 Exercise 1, S1 §III.1) are also about the fluctuating Ising model.
- **Problem.** As worded, both sentences contradict a proved record. In short 2 says no record is contradicted. They also carry a result about another system, fluctuating Ising spins, over to Obelisk places for which no fluctuation law is on file (brief: a result elsewhere is not evidence about the theory).
- **Correction.** "The loop of C-044 switches sharply at γλ = 1 at every finite size; that is proved. Rounding appears only if something is added: a drive from inside (item 6), or fluctuations at places. In the fluctuating Ising model, finite size rounds the switch, more gain is needed than γλ = 1, and on a line or a loopless tree there is no lasting switch. Whether or how Obelisk places fluctuate is not on file, so this is a resemblance, not a consequence."

### 3. "Size just above the switch": the dichotomy is incomplete, and the prediction built on it would reject laws inside C-044's class

- **Sentence.** FINDINGS §2, C-044: "If the response bends there, the lit pattern grows in proportion to the distance past the switch. If it is straight to second order there, it grows as the square root. Both kinds are in the record's class." §6 row "C-044's switch": "Fails if neither growth law holds."
- **My working, one place, e = g(λe), ε = γλ − 1.**
  - g(y) = γy/(1 + y): 1 + λe = γλ, so e = ε/λ exactly. Linear. Checked numerically: ε = 0.01 gives e = 0.01.
  - g(y) = tanh(γy): e ≈ Ke − (Ke)³/3 with K = γλ, so e² ≈ 3(K − 1)/K³ and e ≈ √(3ε). Square root. ε = 0.01 gives 0.17166 against √0.03 = 0.17321, matching sweep 7's 0.172.
  - **Counterexample to the dichotomy.** g(y) = γy/(1 + √y + y) for y ≥ 0, extended by 0 below. It is in `Response`: monotone (its derivative is γ(1 + √y/2)/(1 + √y + y)² > 0), zero at zero, bounded by γ, g(y)/y = γ/(1 + √y + y) strictly decreasing, slope γ. It gives 1 + √(λe) + λe = K, so e ≈ ε²/λ. Numerically ε = 0.01 gives e = 9.8 × 10⁻⁵. More generally g(y) ≈ γy(1 − c·yᵖ) gives e ∝ ε^(1/p) for any p > 0.
- **Many places.** For T symmetric (or using the left Perron vector), irreducible, with a simple top value λ and Perron vector v > 0, write e = a·v + (smaller terms) and project onto v. This gives a·(1 − γλ)·|v|² + g₂λ²a²Σvᵢ³ + O(a³) = 0, so a ∝ ε when g₂ = g''(0)/2 < 0, and a² ∝ ε when g₂ = 0 and g'''(0) < 0. Hypotheses needed: T irreducible with a simple top value and a gap; g twice (respectively three times) differentiable at 0 from the right with the stated sign. `Response` assumes none of these smoothness conditions.
- **Correction.** "If the response is smooth at zero and bends there (g''(0) < 0), the lit pattern grows in proportion to the distance past the switch; if g''(0) = 0 and g'''(0) < 0, as the square root. Responses in the record's class that are not smooth at zero give other powers (example: γy/(1 + √y + y) gives the square of the distance). Many places: the same, along the leading pattern, when T is irreducible with a simple top value." In §6 replace "neither growth law holds" with "the growth power does not match the one implied by the response's shape at zero, if that shape is declared". Restore sweep 7's "at least two kinds".

### 4. C5 "SAME" upgrades the sweep's own "SPECIAL CASE", and "a response of the record's own class" reads as "any response"

- **Sentences.** §1 row C5: "SAME for C-044's switch as a mean-field critical point (derived)". §2: "With a response of the record's own class, the loop equation is the textbook mean-field equation of a magnet". In short 3: "The loop's switch is the textbook mean-field magnet, which supplies the size of the pattern just above the switch and a slowing-down".
- **Evidence.** Sweep 7 §1.3 is headed "SPECIAL CASE", and its §7 table says "SPECIAL CASE (mean field is one g in the record's class)".
- **My check of `Response`** (`SurfaceLoop.lean` line 178). tanh(γ·) on all of ℝ is monotone for γ ≥ 0, zero at zero, bounded above by 1, has tanh(γy)/y strictly decreasing on y > 0 (needs γ > 0; checked on a grid), and has slope γ (limit checked). So it is in the class, and with it e = tanh(γ(Te + f)) is the naive mean-field equation m = tanh(β(Jm + h)) under e↔m, T↔J, γ↔β, f↔h.
- **Why not SAME.** It is one member of the class. Other members have other onset powers (finding 3), so the class does not share the magnet's critical behaviour. The magnet's variable is signed: it has a stable negative branch below T_c and a first-order flip in a field, neither of which C-044 (non-negative states only) has. Mean field also takes J symmetric, and C-044's general statements do not. The mean-field magnet supplies only the tanh case's square root; the linear case comes from elementary bifurcation arithmetic, not from the magnet.
- **Correction.** §1 C5: "SPECIAL CASE: with the one response tanh(γ·), restricted to non-negative amounts, the loop equation is the mean-field equation of a magnet, and the switch is its critical point (derived)." §2 bullet: "With one response in the record's class, tanh(γ·), …". In short 3: "With one particular response, the loop's switch is the critical point of the textbook mean-field magnet. The size just above the switch and a slowing-down near it follow from the response's shape at zero, by elementary working (derived)."

### 5. C2 row: the onset power does not tell coherence onset from C-044's switch

- **Sentence.** §1 row C2: "two signatures that tell the two apart on one record". Sweep 6 C3 says "The onset exponent (1/2 against 1) and hysteresis … separate a coherence onset from C-044's amount onset", and C2-P1 has a C-044 loop "rising … roughly in proportion", while "Kuramoto-type coherence onset rises as the square root".
- **Evidence.** Sweep 7 §1.4(a) and FINDINGS §2 ("reconciled") put the square-root onset inside C-044's class (tanh). So a square-root onset fits both models, and only a linear onset would favour the loop. FINDINGS contradicts itself between §1 C2 and §2.
- **Correction.** "One signature on one record tells them apart: a jump with hysteresis rules out the loop alone. The onset power separates them only if the response's shape at zero is declared (a straight-to-second-order response also gives a square root). A threshold that moves with the spread of natural rhythms is a second test, if rhythms exist."

### 6. The bound below the switch: "close to it when the drive is weak" drops sweep 8's caveat, and the closeness fails near the switch

- **Sentence.** §2: "The driven state below the switch is then at most the average of the matching linear self-exciting process, and close to it when the drive is weak."
- **Bound checked.** `le_slope` gives g(y) ≤ γy for y ≥ 0, and Te + f ≥ 0. So e = g(Te + f) ≤ γTe + γf and (I − γT)e ≤ γf. When γλ < 1 with either kind of λ in C-044, ρ(T) ≤ λ: by Collatz–Wielandt for the weighted bound, and for non-negative T because ρ(T) ≤ the top value of (T + Tᵀ)/2. Then (I − γT)⁻¹ = Σ(γT)ᵏ ≥ 0, so e ≤ (I − γT)⁻¹γf. The right-hand side is correct as written, and the inequality is strict when f ≠ 0 (`lt_slope`). It is the mean of a linear Hawkes process with G = γT and μ = γf.
- **Closeness, one place, g(y) = y/(1 + y), T = λ.**
  - γλ = 0.9: at f = 10⁻³ the state is 0.00915 against the bound 0.0100 (ratio 0.92); at f = 10⁻¹ the ratio is 0.24.
  - γλ = 0.999: at f = 10⁻⁴ the state is 0.00947 against the bound 0.100 (ratio 0.095); even at f = 10⁻⁶ the ratio is 0.62.
  - So "weak" has to mean weak compared with roughly the square of the distance from the switch. Near the switch the bound is useless. Sweep 8 says so ("the linear bound becomes loose as γλ → 1"); FINDINGS drops it.
- **Correction.** "… at most the average of the matching linear self-exciting process (derived; not in Lean). The two agree as the drive goes to zero at a fixed distance below the switch. The bound becomes loose as the switch is approached: in a one-place example 0.1 % below the switch, the true state is a tenth of the bound at a drive of 10⁻⁴."

### 7. Slowing down: "with any relaxation added" is stronger than sweep 7, and the side and the order are unstated

- **Sentence.** §2: "with any relaxation added, recovery from a small disturbance slows in proportion to the distance from the switch." In short 3: "a slowing-down as the switch is approached".
- **Evidence.** Sweep 7 §4.3 adds one law, de/dt = −e + g(Te + f), and says: "Any law whose linearisation at silence has the same leading value gives the same slowing." A relaxation such as de/dt = h(g(Te) − e) with h'(0) = 0 gives no such linear rate. The records have no law of change (sweep 7 §4.5).
- **My working.**
  - At silence with no drive, below the switch, the linearisation is −I + γT, and the leading recovery rate is exactly 1 − γλ (exact for the linearisation, not for finite disturbances).
  - Above the switch, at the lit state, the rate is also first order in ε but with a factor set by g. Numerically at ε = 0.001: 0.0020 for tanh, 0.0010 for y/(1 + y), 0.0005 for the non-smooth example of finding 3.
  - With a drive f > 0 the state is not silent, the local slope is below γ, and the slowing is capped.
- **Correction.** "If a law of change is added whose linearisation at silence is −e + γTe (the simplest relaxation is one such), then with no drive, approaching from below, the rate of recovery from a small disturbance falls in proportion to the distance from the switch, so the recovery time grows as one over it. Above the switch it also falls to first order, with a factor set by the response. A drive from inside caps it. The records themselves have no law of change." The §6 C-044 row then tests that added law, not C-044, and should say so.

### 8. E1 "fails as stated" is right only for one of the two complexes, and E1 is missing from §5

- **Sentence.** §1 row E1: "fails: a star and a densely cross-linked fabric have the same counts". In short 6: "One fails as stated". §4 E1: "fails as stated".
- **My working.** A star on n nodes has b₀ = 1, b₁ = 0. The complete graph's clique complex is a simplex: b₀ = 1, b₁ = b₂ = 0, so the counts agree **in the clique complex**. On the bare graph, b₁ = E − V + b₀ exactly (the Euler characteristic): a 6-node star has 0 loops and K₆ has 10. On the bare graph the counts do separate star from fabric, in the direction the paste claims, but they carry nothing beyond the number of links. Sweep 5 §E1.4 states both; FINDINGS keeps only the first.
- **Completeness.** E1 is a NOT, but §5 gives it no "it would fit if" line, so In short 1 ("Nothing was dismissed … section 5 lists the five that fit poorly") omits it. Sweep 5 P-E1-1 supplies the condition.
- **Correction.** §1 and §4: "In the complex that fills in every triangle, a star and a densely cross-linked network have the same counts. On the bare network the loop count is links minus nodes plus pieces, so it measures only how many links there are. Neither is a measure of fragility; how a network falls apart when a node is removed is." Add to §5: "E1. *It would fit if* loop counts from a filled-in or weighted network predicted lasting better than link count and removal-based measures on the same records (sweep 5, P-E1-1)."

### 9. The lasting current: "cannot be seen in the amounts" needs "at the settled state"; "three sweeps … independently" is inconsistent and not shown; §3's first test is stale against C-050

- **Sentences.** In short 4: "A lasting current round a loop cannot be seen in the amounts at fixed places. Three sweeps found this independently. It needs flows recorded on links, rotation while the amounts settle, or the statistics of fluctuations." §3 bullet 1 ("C-046's test … cannot be checked from amounts … (sweeps 4, 5; the placement findings reached the same point)").
- **Evidence.**
  - *Settled state.* At the settled state the statement is exactly true: du/dt = −div J = 0, and C-050 item 1 (`driveLoop_settled`) proves that adding a circulation leaves the settled pattern unchanged. Away from it, rotation while settling is in the amounts (C-050 item 4, `rotation_not_balanced_step`), so the first sentence contradicts the third.
  - *Three sweeps.* §3 names two sweeps plus the earlier placement findings. Sweeps 4, 5 and 6 each state it (sweep 4 line 154; sweep 5 §B3.3 (ii); sweep 6 §2). But sweep 5 read `placement-methods/FINDINGS.md` and sweep 6 read the prior-art file. The placement findings item 4 had already established the point and had it reviewed, so the agreement is not independent and not new.
  - *C-050.* C-050 (on the branch at `739f6355`, before FINDINGS was last written) proves it in Lean. It also rewrites C-046's test sentence to say a lasting current at the settled state "is the exact mark … and needs what passes along links to be recorded". §3's "cannot be run as worded" is therefore stale for the current wording of C-046.
- **Correction.** In short 4: "At a settled state, a lasting current round a loop leaves every amount unchanged, so settled amounts cannot show it. It shows in flows recorded on links, in a disturbance that turns as it fades, or in fluctuations. This was already in the placement findings and is now proved as C-050 items 1 and 2 (agent-written, Lean, not adopted); sweeps 4, 5 and 6 restate it." In §3 bullet 1, note that C-046's test sentence was corrected by C-050 on 2026-11-12 and now says this, and update the "branch moved" line at the top (the head is now `1036feea`, with C-050).

### 10. The shared-drive control: right conclusion, wrong support, dropped caveat

- **Sentences.** §3 bullet 2: "Units that do not interact fall into step under a shared drive (sweep 6; source read in part)." §1 E3: "a shared drive makes non-interacting units lock".
- **Evidence.** Sweep 6 cites K4 §4.2. That result is for phase oscillators with a stable limit cycle under the same weak noise, "almost always", and "strong noise can desynchronise". The records have amounts and no phases (FINDINGS §5 item 2), so "fall into step" does not apply to them.
- **What does apply.** For amounts the need for the control is more elementary: two systems with no coupling that receive the same varying outside supply have correlated amounts, by superposition. Sweep 8 P4 (Koyama–Shinomoto: a common drive mimics excitation) supports this directly.
- **Correction.** §3: "Two parts that do not interact still move together if they share a varying outside supply (for amounts this is elementary; for phase oscillators under weak common noise they even fall into step, sweep 6). So co-movement between directions is evidence about the inside only after shared outside supply is controlled." §1 E3: add "(phase oscillators, weak common noise)".

### 11. In short 7, the answer to his own question: the mapping is the agent's, the records are agent-written, and an alternative is dropped

- **Sentence.** In short 7: "by the records, places in different directions share no patch of the surface, so any joining of directions runs through the inside. A measured response across directions puts a lower limit on how many channels through the inside join them."
- **Problems.**
  - *The mapping.* His question was about "seemingly separate fields" (QUEUE C). Reading those fields as directions round the cone is an agent's mapping (sweep 6 E3: "if directions are read as communities"), and In short 7 does not say so.
  - *The records.* "By the records" does not say these are agent-written candidates, proved in Lean under stated assumptions and not adopted. The brief asked for that label.
  - *The dropped alternative.* Sweep 5 §E1.3 lists three joiners: "the inside (C-044), links between places (C-046), or the inside field through space (C-047)". Sweep 6 lists "a place-to-place link across directions, which no record has".
  - *The rank claim.* Sweep 5 says it is "Not proved; it needs the response to be linear near the state measured". That is dropped here and in §2.
  - *Magnetic principles.* The "magnetic field principles" half of his question (induction) is answered only in §4 ("loose … no graph version found") and is not pointed to.
- **Correction.** "Reading 'separate fields' as directions round the cone (our mapping, not yours): by the agent-written candidate records C-041 item 5 and C-044 item 8, proved in Lean under their assumptions and not adopted, places in different directions share no patch of the surface. So whatever joins directions is the inside, or a direct link between places in different directions, which no record has. If the response is linear near the state measured, the rank of the cross-direction response is a lower limit on how many independent channels join them (derived, not proved), once shared outside supply is controlled. On induction, no network version was found (section 4)."

### 12. Curvature: the caution about the word is dropped, the rescaling sentence loses its content, and Kolmogorov's conditions are omitted

- **Sentences.** In short 3: "'Curvature' round a closed loop, in the gauge sense, is exactly 'not balanced'." §2: "Its combined value round a closed loop does not change when the amounts at places are rescaled. Every loop gives one exactly when the law is balanced."
- **Evidence.**
  - *The word.* Sweep 6 §C1.6 opens with "'Curvature' means two different things": the cone's surface is curved in space, the gauge curvature is a property of a law on links, and "No mapping should pass from one to the other on the strength of the word." FINDINGS drops this.
  - *Rescaling.* In the linear law the rates do not depend on the amounts, so as written the invariance is empty. The content (G1 Eqs. 9 and 10) is that if each place's unit of amount is changed and the rates are re-expressed so the dynamics are the same, the loop product is unchanged.
  - *Kolmogorov's conditions.* `DriftDiffusion.Balanced` is detailed balance against a profile, ∀ i j, k i j·π i = k j i·π j. Kolmogorov's equivalence (loop products equal ⇔ balanced against a positive profile) needs a connected set and rates positive both ways on every link used (G1's stated limits). C-050 records that only one direction is in Lean (`balanced_loop_product`), plus the three-place converse.
- **Exact example checked.** h(x, y) = x²y − xy² is antisymmetric, and the loop sum round a triangle with field values a, b, c is −(a − b)(b − c)(c − a): −2 at (0, 1, 2), −48 at (1, 3, 7), 52.5 at (0.5, −2, 4). "The record's stated assumption … allows forms that do not cancel" is right. C-046's assumption line says rates "may depend on a field read at the two ends". `driftRate` (difference form, `c·exp(β(Φⱼ − Φᵢ)/2)`) and `easeRate`/`passRate` (symmetric) are the only forms encoded (`collectRate` = `driftRate` on a lattice). C-046 item 4 already limits itself to the collecting law, so this sharpens the assumption line, not item 4.
- **Correction.** Add to §2 and In short 3: "This 'curvature' is a property of the rates on links. It is unrelated to the curved surface of the cone." Replace the rescaling sentence with: "… does not change if each place's unit of amount is changed and the rates are re-expressed in the new units." Add "on a connected set of places where every link carries a rate both ways (Kolmogorov; one direction proved in Lean as C-050 item 3)".

### 13. "The round trip splits into one block per direction" is not a Lean theorem about the round trip, and the rank claim's hypotheses are dropped

- **Sentence.** §2, C-044: "A rank statement (sweep 5): the round trip splits into one block per direction. The rank of the cross-direction part … is a lower limit on the number of channels".
- **Evidence.** `CastGeometry.cell_strips_disjoint` proves that cells in different directions have disjoint strips. In `SurfaceLoop.lean`, `loopM K w ρ` takes an arbitrary non-negative `K`, and no theorem links `K x s` to `strip`. The block form follows only if `K x s = 0` whenever s is outside x's strip, which is an encoding link stated in prose (C-044 item 8, "because directions share no surface (C-041)"), not in Lean. `strict_fails_across` is a two-place instance with a diagonal K, not the general block statement.
- **The rank inference** is sound under a linear model. If every cross-direction influence passes through a k-dimensional state (k "channels"), the cross block factors as A·C·B with C of size k × k, so its rank is at most k. Rank is therefore a lower bound on k. But it is a numerical rank under noise, it needs linearity near the state measured (sweep 5: "Not proved"), and it counts every cross-direction pathway (shared supply, direct links, a field through space), not only the inside's.
- **Correction.** "… splits into one block per direction if each place's cast lands only on its own strip (the strips are proved disjoint across directions, C-041 item 5; the link to the round trip is an encoding assumption, not a Lean theorem). If the response is linear near the measured state, the rank of the cross-direction part is a lower limit on the number of independent pathways joining directions (derived, not proved)."

### 14. Conduct: sweep 6's market-vocabulary queries are not reported; robots and non-arXiv sources are misstated

- **Sentences.** §8: "Queries that used market vocabulary, against the brief: two in sweep 3 … and three in sweep 8". "One sweep did not read a robots file for the API's own host."
- **Evidence.**
  - Sweep 6 queries 1 ("gauge theory of arbitrage"), 7 ("gauge field theory of financial markets lattice") and 14 ("gauge geometry of financial markets Ilinski") contain market vocabulary. By the standard sweep 8 applied to itself ("financial markets"), these count, and §8 omits them. Query 1 is the paste's own item name, which mitigates it but should be said.
  - Sweep 8 is the only sweep that *reports* not reading a robots file for api.emergentmind.com. Sweeps 5, 6 and 7 list the robots files they read and do not include it either.
  - Sweep 6 opened two Wikipedia pages (G10, G11) as sources. "How far this can be trusted" says only that the index is arXiv.
- **Correction.** §8: "… two in sweep 3, three in sweep 6 ('arbitrage'; 'financial markets' twice; the first is the paste's own item name) and three in sweep 8." "Only sweep 8 reports not reading the robots file of the search API's host; sweeps 5 to 7 do not list it among the files they read." Top section: "Sweep 6 also cites two encyclopedia pages (Wikipedia) for basic gauge definitions."

### 15. "Not independently tested" is stated more firmly than "none found"

- **Sentences.** §1 C1: "whose dynamics were criticised and not independently tested". §5 item 5: "The dynamics laid on top have no independent test."
- **Evidence.** Sweep 6 §C1.1: "I opened no source that reports an independent test of Ilinski's dynamics". §4 has the right wording ("no independent test found").
- **Correction.** In both places: "no independent test was found in what was read".

### 16. Verdict words missing from two rows, and thin carriage of sweep 5 and E6

- **B2 and B3 have no verdict word.** §1 promises one for each item, but the B2 and B3 rows have none. Sweep 5 gives: Hodge split against C-046's loop test, SPECIAL CASE; C-043 item 1 against a two-way table, SAME in form; C-044 item 8 against the block structure, RELATED; C-040 and C-045, NOT. Add these.
- **B3's sharpenings are omitted from §2.** Sweep 5's sublevel-persistence result is a topological form of C-046's two opposite predictions (the settled amounts carry the field's topology under the collecting law and none under easing: P-B3-1), with a convergence test (P-B3-2). Neither appears in §2 or §6.
- **The warning about the lattice rule is omitted.** Sweep 6 warns that C-043's lattice rule "is a wave (characteristic) condition, not flatness … should not be conflated". This bears directly on any reader of §2's C-043 rows.
- **The E6 row is more favourable than the sweeps.** "consistent with the approved text that geometric meaning comes first" leaves out three findings that "measure only the geometry" is not enough:
  - sweep 5: a network built from records is an extraction, not coordinates;
  - sweep 6: curvature needs numbers on links, "which is dynamics, not topology";
  - sweep 7: "Frustration is not content-free. The sign of each edge is a judgement about content".
- **One E6 part is missing entirely.** QUEUE E6 lists "prototypes on social graphs". FINDINGS neither covers it nor says it was not pursued and why.
- **C4's central claim is missing from §4.** Sweep 8 checked the paste's main C4 claim, the susceptibility of following fields to a leading field ("right in form for a sub-critical linear model", with two cautions). §4 has only the aftershocks line.
- **Correction.** Add the verdict words; add one line each for P-B3-1 and the lattice-rule warning; revise the E6 row to "partly consistent with the approved text; but loop quantities need numbers on links, frustration needs signs, which are content, and any network built from records is an extraction (sweeps 5 to 7)"; add the social-graph prototypes as not pursued, with the reason; add the susceptibility row to §4.

### 17. E2: "rises almost automatically" is looser than the exact fact

- **Sentence.** §1 E2 and §4: "the raw count rises almost automatically as links are added".
- **My check of sweep 7's proof.** If D balances G + e, then D minus e balances G (if e is in D the remaining graphs coincide; otherwise G − D is a subgraph of a balanced graph). So L(G) ≤ L(G + e) ≤ L(G) + 1. The count never falls, but it need not rise: adding a link that closes no unbalanced cycle leaves it unchanged.
- **Correction.** "The raw count can never fall as links are added, and rises by at most one per link, so a rise is weak evidence of anything".

### 18. Rhythms and stores: two caveats dropped, one statement stale

- **In short 5 (rhythm).** "cannot produce … a rhythm from the loop alone" holds in continuous time. Sweep 6 §2 notes that synchronous steps with an alternating round trip can flip with period 2 for ever. C-050 item 6 (on file) now has balanced alternation and driven rotation for ever at the boundary step. Add "in continuous time, or with steps inside the step condition".
- **§2, C-043: "The one place a rhythm exists on file".** The closed ring is a hypothetical arrangement, not on file (sweep 6 C2-P5: "If C-043's walk … holds on a closed loop"), and C-050 item 6 is now a second case. Reword: "One way a rhythm could arise from what is on file: …".
- **§2, C-045: "A leaking store is the simplest excitation kernel".** Sweep 8 says C-045 differs in two ways: the input carries (1 − ρ), and the store multiplies the share sent back instead of adding to a rate. It calls C-045 "a state-dependent, saturating cousin". Add that.
- **§2, the memory example.** Add that the lit state needs outside supply that follows the state (`interactions.md` §1, assumption (b)).
- **My re-derivation of the fold (item h).** Non-zero rests need 1 + ρe = γρ, so ρ = 1/(γ − e), together with ρ = κe/(κe + λ). Together these give e² − (γ − 1)e + λ/κ = 0. The double root is at (γ − 1)² = 4λ/κ, so γ = 1 + 2√(λ/κ) ≈ 2.732 and e = √(λ/κ) ≈ 0.866 for κ = 1, λ = 3/4. At (0, 0) the Jacobian of `coupled_example.py`'s pair is [[−fast, 0], [κ, −λ]], stable at every γ. FINDINGS's sentence is correct.

### 19. Plain words for the owner

In short uses "textbook mean-field magnet", "self-exciting process", "curvature … in the gauge sense", "steepest descent", "similarity matrix", and §2 uses "rank", "fold", "transport geometry", "inner product". The glossary covers only *balanced*, *driven*, *round trip* and *switch*. Add one-line glosses, for example:

- *mean-field*: each place feels only the average of what reaches it;
- *self-exciting process*: events that make later events more likely;
- *gauge curvature*: what is left over on going round a loop of links;
- *similarity matrix*: a table of how alike each pair of places is;
- *rank*: the number of independent patterns needed to build a table;
- *fold*: two resting states that appear together, out of nothing, as a setting changes.

Also say "the recovery time grows as one over the distance from the switch" in place of "slows in proportion to the distance" (finding 7).

### 20. Minor: the round trip as a similarity matrix (item e) is fair, with one wording point

`loopM K w ρ x y = Σₛ K x s · w s · ρ s · K y s` is a weighted Gram matrix. Each place is represented by its row of cast shares K x ·, with weights wρ ≥ 0. `loopM_quad` gives uᵀMu = Σₛ wₛρₛ(Σₓ K x s uₓ)². "One standard step" is fair: `loopM_quad_mono` gives the order uᵀM_ρu ≤ uᵀM_ρ′u for every real u, and `loopM_symm` gives symmetry, which is exactly the hypothesis of Weyl's monotonicity theorem (via Courant–Fischer) for every value in order. The step is standard mathematics, not in Lean. Computing on the patch side (D^½KᵀKD^½ has the same non-zero values) is correct. One wording point: "sending patterns that cancel at every patch never come back" is true (Mu = K·D·(Kᵀu) = 0), but with K ≥ 0 a non-negative sending can cancel only at places that light no patch, so this is about signed differences between sendings. Say "differences between two sendings that cancel at every patch".

## What I checked

- All seven pinned hashes, before reading.
- Every §1 row for B2, B3, C1 to C5, E1, E2, E3 and E6 against sweeps 5 to 8; every §2 bullet attributed to sweeps 5 to 8; the §3, §4 and §6 rows attributed to them; and §5 and §8 for these sweeps.
- QUEUE items B2, B3, C1 to C5, E1, E2, E3 and E6, named part by named part, against §1, §4 and §5.
- `SurfaceLoop.lean`: `Response`, `lt_slope`, `le_slope`, `loopM`, `loopM_symm`, `loopM_quad`, `loopM_quad_mono`, `top_mono`, `top_strict`, `strict_fails_across`. `CastGeometry.lean`: `strip`, `strips_meet_only_at_apex`, `cell_strips_disjoint`. `DriftDiffusion.lean`: `Balanced`, `driftRate`, `easeRate`. `LatticeDynamics.lean`: `collectRate`, `passRate`. Also `Geometry.lean` `Place`/`Place.Outside` and `MoveKinds.IsCell`. All read at `1036feea`.
- C-044, C-046 and C-050 records at `1036feea`, and the diff of C-045 and C-046 since `13bbce4b`.
- Exact or numerical checks, in a scratch script outside the repository with no data:
  - onset sizes for y/(1 + y), tanh and the non-smooth counterexample;
  - closeness of the linear bound at two distances from the switch;
  - recovery rates on both sides;
  - the triangle loop sum at three points;
  - Betti counts for a star and K₆ on the bare graph;
  - tanh's membership in `Response`;
  - the fold's location and the silent state's stability, by hand.
- The query counts (182), the allowance figure, the gate lapses, the refusals and PDFs, and the market-vocabulary queries for sweeps 5 to 8.

## What I did not check

- I did not rebuild any Lean or run any axiom report. This is not a Lean result, and I read the source only. Every "proved" above rests on the modules as committed at `1036feea`, not on a build of mine. C-049's Lean (the memory example) and C-050's Lean were not opened beyond the record text.
- Part A's items (sweeps 1 to 4; A1 to A5, B1, B4, E4, E5), including sweep 4's line 98 ("Under a balanced law, a lasting loop current …"), which reads as wrong (a balanced law has no loop current) and is for part A.
- No source paper was opened (no web access). Every statement about what a source says rests on the sweeps' own summaries of summaries.
- The multi-place onset projection (finding 3) is worked to leading order by hand, not proved, and not checked numerically for more than one place.
- Whether the approved text's "geometric meaning comes first" wording, cited in the E6 row, exists in that form.
- The tracker; I do not write to it.


## RECHECK, 2026-11-13 (starscream; tracker #211, workstream C2)

Agent-written 2026-11-13 by starscream, independent reviewer. I wrote none of the fixes. Read-only recheck against HEAD `b7a8733e` (branch `claude/head-b7231f99-20261113`). Files under `theory/`, and the formal statement and panel brief, were read with `git show b7a8733e:<path>`, because another agent (alpha-trion, workstream P2) is editing them now; the verdicts below hold for b7a8733e, not for that agent's later edits. No Lean was built or compiled: no Lean line was in question, and every fix rechecked here is prose or comment. Adopts nothing, approves nothing.

**What was reviewed.** `FINDINGS.md` at sha256 `2ebebbfc…`, uncommitted (tracker #163). The folder was first committed in `b7a8733e`, and `FINDINGS.md` there says "All 36 findings are applied here. The corrected text was not rechecked." This section rechecks part B's 20.

| Finding | State | Evidence at b7a8733e (`FINDINGS.md`) |
|---|---|---|
| 1. A as a place | closed | Line 110: one loop round the axis, "fixed by the approved text: the apex is A and is not a place". |
| 2. Rounded crossover against C-044 | closed | The loop "switches sharply"; rounding appears only if something is added; and "a resemblance, not a consequence". |
| 3. Onset dichotomy incomplete | closed | Line 73 gives the smooth-at-zero cases and the non-smooth counterexample (the square of the distance). The section 6 row (line 168) says "if that shape is declared". |
| 4. C5 "SAME" | closed | Row 58 is SPECIAL CASE "with the one response tanh(γ·)". In short 3 has "With one particular response". |
| 5. C2 onset power | closed | "a jump with hysteresis rules out the loop alone; the onset power separates them only if the response's shape at zero is declared". |
| 6. Bound below the switch | closed | Line 75 (derived, not in Lean; the bound becomes loose near the switch, a tenth of it at a drive of 10⁻⁴). |
| 7. Slowing down | closed | Line 74: "The records have no law of change. If one is added whose straight-line form at silence is …". |
| 8. E1 fails only in the clique complex | closed | "In the complex that fills in every triangle … links minus nodes plus pieces". E1 is added to section 5 with P-E1-1. |
| 9. Lasting current | closed | In short 4 is reworded to "at the settled state", "already in the placement findings and is now proved as C-050 items 1 and 2"; sweeps 4, 5 and 6 "restate it". |
| 10. Shared-drive control | closed | Line 117: "Two parts that do not interact still move together if they share a varying outside supply. For amounts this is elementary." Row 61: "(phase oscillators, weak common noise)". |
| 11. His own question | closed | In short 7 (line 37): "our mapping, not yours", the agent-written records, the direct-link alternative, the rank claim "derived, not proved", and a pointer to induction. |
| 12. Curvature | closed | Line 90: the units sentence, Kolmogorov's conditions, and C-050 item 3. The glossary has gauge curvature "unrelated to the curved surface of the cone". |
| 13. Block per direction | closed | Line 78: "the link to the round trip is an encoding assumption, not a Lean theorem", with the rank limit derived, not proved. |
| 14. Conduct | closed | Section 8 counts three market-vocabulary queries in sweep 6. Robots: "Only sweep 8 reports …". The encyclopedia pages are noted. |
| 15. "Not independently tested" | closed | "no independent test was found in what was read" (2 hits). |
| 16. Missing verdicts and parts | closed | Rows 51–52 now carry verdict words. P-B3-1, the lattice-rule warning, the E6 revision, the social-graph prototypes and the C4 susceptibility row are added. |
| 17. E2 "almost automatically" | closed | "can never fall … at most one per link". |
| 18. Rhythms and stores | **partly closed** (low) | Closed: rhythm in continuous time or inside the step condition (line 151); "One way a rhythm could arise" with C-050 item 6 (line 100); the store's two differences from an excitation kernel (line 85). **Not closed**: the memory example's supply. Line 84 says only "The example needs the place to be supplied from outside." The point asked for is that the supply follows the state: `../20261111-surface-questions/interactions.md` §1, assumption (b), "supplied from outside with exactly what the patch takes in, (1 − ρ)·e … So the supply follows the state". Fix, line 84: "The example needs the place to be supplied from outside with exactly what the patch takes in, so the supply follows the state (`interactions.md` §1, assumption (b))." |
| 19. Plain words | closed | The glossary at line 21 covers mean-field, self-exciting process, gauge curvature, similarity matrix, rank and fold. "the recovery time grows as one over …" is used. |
| 20. Similarity matrix | closed | Line 77, "the reviewer found it fair". |

RECHECK: 1 open
