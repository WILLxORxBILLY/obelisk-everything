# Frozen protocol: do the drawings in play differ observably under rival made-up dynamics? (tracker #98)

```text
tracker:  #98 (this protocol; owner quintus-prime, reviewer starscream)
          #99 (build and run; owner ratchet, reviewer starscream; blocked until the head puts this in force)
base:     head branch claude/obelisk-head-2-a53011 at 45aea6b (= main 13afad7 plus the OODA memo); v1 committed at 8457d7a
status:   PROTOCOL v3, frozen before any run. Nothing has been run except the timing and numerics checks of §13
          on existing package code and the start-key count of §2.9; no estimand of §7 was computed on any
          start of §4. NOT IN FORCE until the head says so (starscream's recheck of v2: pass with changes, R1-R4 and m1-m3 applied here).
run folder: records/runs/20261029-rival-dynamics/
version:  3 (2026-10-29), written in place after starscream's recheck of v2 (review.md, "Recheck of v2"), pass
          with changes; v2 was written after the HOLD on v1. Every finding and what was done is in §17 (v1 -> v2)
          and §17.1 (v2 -> v3). v1 is at 8457d7a, v2 at bad2c36. Any change after the head puts v3 in force is a
          new version with a dated reason (§16).
```

**PROTOCOL v3 STATUS: IN FORCE for the build (tracker #98; the head, 2026-10-29, after starscream's recheck of v2 named R1-R4 as the conditions and v3 applied them; no third recheck by the head's judgement, proportionate review). The run itself is in force only after starscream has checked and pinned ratchet's driver and modules against this text (§12). Where §12 says "after the head says v2 is in force", read v3. Nothing in the frozen content above or below this line was changed by the head.**

## 0. Authority

**The direction.** Will, 2026-10-29, W-049, verbatim **"Ok. Go."**, to the head's OODA memo (`records/runs/20261028-ooda/MEMO.md`) and its pick. The recorded binding, quoted in the part this protocol serves: "(2) the design's first synthetic loop runs, under rival made-up dynamics and known-false controls, asking what each drawing in play predicts that is observable at achievable precision; … (4) real text returns only in a domain with a computable, deterministic mapping, after (2) has said what precision is required. … No drawing is selected, no claim adopted, nothing spent … Approved, not ratified."

**Our made-up motion.** Will, 2026-10-24, W-030, verbatim **"okay agreed"**, to "Do we adopt 'each cell moves to shrink its drawn region fastest' as our own declared rule for test worlds?". The recorded scope, quoted: "Adopts the law ONLY as a declared synthetic law for driving test worlds and experiments: it is labelled ours and is not a claim about real systems; it says nothing about H1 (the surface as an asymptotic limit stays as written; the law's finite-time landing is a property of the law); the speed law (gradient, or gradient scaled by departure) and whether activation enters at all stay explicit declared choices, activation off unless Will says otherwise (standing fact: activation's relation to shape unspecified). The drawing rule stays unselected (D6, #8); the tent is the default selection for testing only (Will: 'tent as well', then 'Idk')."

**The drawing stays open.** Will, 2026-10-26, W-031, verbatim **"Keep the tent as the working default; let a test on real motion decide the drawing."** Will, 2026-10-27, W-040, verbatim **"The four"** (the tent; the own-distance drawing, the package's sector; the slid cone, the package's sweep; the blade, the fin). Containment of every cell: Will, 2026-10-22, W-029, verbatim **"Idk yet"**; it stays open.

**This protocol's own scope.** The head's brief (`brief.md`, this folder); the head's notes of 2026-10-29 (the adviser compass-47, `records/runs/20261029-predictions/ADVICE.md`; the sources scout skyfire, `records/runs/20261029-predictions/SOURCES.md` §1.5–§1.7), acknowledged in §15; starscream's review of v1 (`review.md`) and the head's list of what v2 must close, answered in §17. The compute budget, at most two hours on this machine for the whole run (pilot and validation included, §10), is the brief's; its owner is the head.

Nothing here selects a drawing, adopts a claim, or says anything about real systems. Every dynamic below is made up and labelled; the bounded-confidence mapping into the cone is ours.

## 1. The question

**In Will's plain words** (the brief's, kept): *We have four ways of drawing the region around the cone and we have not chosen one. If we build small made-up worlds of several cells, let them move under several different made-up rules (ours and some rivals), and look at them only as precisely as a real instrument ever could, do the drawings ever disagree about anything we would see? If they never do, the choice is a convention and the tent will do. If they do, exactly what would a real test have to see, and how precisely?*

**Two different things a drawing can change, kept apart throughout.**

- **The motion family (M).** Under a rule that uses the drawing (ours, and its reverse), the drawing changes *where the cells go*. Positions are what an instrument sees. If the drawings make cells go to visibly different places, a real test that watched motion could tell them apart, *if* cells really moved by that rule.
- **The reading family (R).** Under every rule, the drawing changes *what is reported from the records*: whether the region shrank (the sign of L3), and which stretches shrank more. Readings are computed from the seen positions with a drawing. If the drawings report different things from the same records, the choice is not a mere convention for what gets reported, but no test of this kind can say which report is right.

**Formally.** For each dynamic D of §3.2 and each drawing X ∈ {tent, sector, sweep}, worlds of n cells start from §4.1, identical across X; move under D (with X where D uses the drawing); and are recorded at the six moments of §4.3. Every recorded place is blurred (§5.1) at σ ∈ {0, 0.01, 0.03, 0.1} of the cone's height. For each observable O of §6 and each pair of drawings, the estimand is the **excess disagreement** E (§7): how much more often O differs between two drawings than between two independent blurs of the same drawing and world; and, for the continuous motion observables, also the **many-look offset** μ (§7). Verdicts follow §8; the verdicts at σ = 0.1 (a tenth: the precision a language reader gave, `records/runs/20261022-ratification-reader/PROTOCOL.md` §13) and σ = 0.01 (a hundredth: `records/runs/20261027-ident-test-v5/RESULTS.md`) are reported separately, for each family.

**What the run never does.** It never compares dynamics with each other for a verdict: every estimand is between drawings within one dynamic. A difference between ours and bounded confidence is a property of two made-up rules and of a mapping we chose (§3.3), not a finding about drawings.

## 2. What follows from the equations, the construction or the keys (stated now; not findings)

1. **Under rivals the motion family is empty.** Bounded confidence and the drift do not use the drawing, so a world's trajectory is the same under all three drawings. M observables are estimated under ours and reversed only; rival worlds serve only the scorer nulls (§9.3).
2. **Our law plants the sign it is read by.** A world driven by X and read by X has L3 ≥ 0 in every window (gradient descent cannot raise the gap it descends: `worlds/flow_world.py`, "Planted truth"); the reversed law plants L3 ≤ 0. So the self-read sign agrees across drawings by construction at σ = 0. **Reworded:** it is fidelity check F1/F2 and a secondary report (S1); the reading-family estimand under ours is the **cross-read**, stratified by the driving drawing (§6.2).
3. **Shuffled time cannot break the agreement of self-read signs.** Each drawing's own gap falls monotonically in its own world, so after one permutation shared by the three drawings, the self-read sign of a shuffled window depends only on the permutation. The share of shuffled windows that keep the planted sign is **fixed by the shuffle keys before any simulation** (if every window moves): ratchet computes it in the selftest and the run reports the measured share beside it (C1). It is not a prediction.
4. **The State Law outcome does not depend on the drawing here.** With A fixed, L1 = 1 and one supplied L2 = 0.5 > 0 per window, `obelisk.window.assess` returns status **"reading"** (verdict "reading") in every window under every drawing, and V has the sign of the raw change start − end. **Dropped as an observable**; kept as check F6.
5. **Sign and order are normalization-free.** Both admissible maps are strictly increasing with zero at zero; with one scale per world and drawing, the sign and the within-world order of L3 are those of Δgap (§5.2). The order *across worlds* (R3) compares raw changes; that is a declared choice of ours, equal to L3's order only under one scale common to the worlds compared, not under the per-world scale of S4.
6. **Where the drawings part (lone cells).** For one cell, every drawing's gap rises with departure at fixed height, so a pure move in or out has the same sign under all three; a turn about the axis changes nothing; and for any two cells, turning one of them toward the other while it keeps its own height and distance from the axis never raises any drawing's gap (Lean `attraction`). They part on **height**. At fixed departure the tent's and the sweep's gaps rise as a cell rises toward A everywhere in the start region. The sector's falls **near the surface** (departure small against the height below A: tent ∝ d^{3/2} t^{−1/2}, sector ∝ d^{3/2} t^{3/2}, t = 1 − h), but **not far from it**: starscream's grid found the sector's height-derivative positive at 16 of 224 points of the start box (low, far cells such as h = 0.2, d ≥ 0.5), and positive at h = 0 everywhere and at h = 0.5 beyond d ≈ 1.2. So reading disagreement certainly exists for cells near the surface that move in height against their departure; its **rate** under each dynamic is what the run measures.
7. **For a two-valued observable the excess is a squared difference.** E = (p_X − p_Y)² ≥ 0 in expectation (for k values, ½Σ(p_X,k − p_Y,k)²), given independent draws a ≠ b. So E cannot be negative in expectation, a one-sided rule is correct, and a family of cells with many intervals entirely below 0 is a scorer fault (§8.1 rule 0).
8. **Containment.** Each built drawing's region holds every cell by construction. A property of the three drawings, not a ruling: W-029's "Idk yet" stands.
9. **Bounded-confidence worlds with no pair within ε never move, and this is known from the start keys.** Counted on the §4.1 stream by starscream (keys only, no dynamics; my own count of the keys needed for S interacting starts, §4.2, is consistent with it): at ε = 0.3, 46 of the first 60 F1 starts with n = 2 and 40 of 60 with n = 3 have no pair within ε; at ε = 0.7, 4 of 60 and 1 of 60. Such a world's records are identical, Δgap = 0 under every drawing, and every observable agrees by construction. **Reworded:** bounded-confidence strata use only **interacting starts**, declared from the keys (§4.2).
10. **Under ours, two cells that meet chatter.** Under the tent and the sweep the pull on a cell stays finite as its partner's bearing approaches its own (SOURCES §1.7 item 2), so once two cells meet in bearing each integration step carries one past the other and the pull reverses: the discrete law chatters at the scale of one step. Measured on starscream's meeting pairs (starscream; §13): bearing rises of 6e-3 to 1.8e-2 rad between records at max_step 0.02. Against a reference at max_step 0.0025 (tent pair P1, five windows), the largest **per-cell** place differences are 3.8e-3 (step 0.005), 4.1e-3 (0.01) and 1.2e-2 (0.02), and per-cell height differences 1.2e-3, 2.9e-3 and 2.0e-3: they do not shrink steadily with the step, because they record where in the chatter each cell happens to be. The **pair's centroid** differs by at most 2.4e-4 (0.005), 4.8e-4 (0.01) and 1.4e-3 (0.02): the chatter is mostly a swap between the two cells, which a pair-level place averages out. This is an artefact of a law with a corner at contact, not the attraction result failing (Lean `attraction` concerns the exact volume; in continuous time the turning pull is toward the partner or zero). Consequences: F3's bound distinguishes chatter from a genuine rise (§9.1); motion observables that depend on which of two met cells is where are replaced by pair-level ones; the law runs at max_step 0.005 [head's judgement, 2026-10-29], the step at which starscream's recheck found the pair's height, departure and bearing within their tolerances on all six pair-by-drawing combinations of P1 and P2 (largest 2.7e-4 for height, 4.7e-4 for departure), where at 0.01 height failed on two and departure on three; and every M observable must still pass V1 at that step to bear a verdict (§6.1, §9.2). **Which cell moves first in a symmetric pair** (equal height and distance, as P1) is decided by the chatter at any step; it carries no verdict there (§9.2).
11. **Under the reversed law cells climb to the ceiling.** All three gaps rise with height at fixed axis distance (for the tent, d/dt[t·E(r/t)] = −arccos(1/R) < 0), so gradient ascent drives cells up; starscream's lone-cell ascent reached h = 0.999 before t = 1.25 for every tent and sweep start tried and 2 of 3 sector starts. End heights under D2 then report the package's ceiling H_MAX, a simulation choice. **End-height observables are not used under D2** (§6.1).
12. **Shared blur draws make "agree" reachable.** The blur of draw a is the same vector for every drawing (§5.1). Wherever two drawings give the same outcome under each draw, a unit's E is exactly 0, so the estimator has low variance where the drawings agree draw by draw, and AGREE is a live verdict above zero blur. For the continuous motion observables a per-look AGREE can coexist with a systematic offset that many looks would see; §7 and §8 report both.

## 3. The declared system

### 3.1 Drawings

`"tent"`, `"sector"`, `"sweep"`; none privileged. **The fin is out of this run by the head's judgement** (unbuilt, queue item 30; §14).

### 3.2 Dynamics (all made up, labelled ours; none is a theory claim)

Cells carry activation 1.0, unused. Heights stay in [0, h_max = 0.999]. Every normal deviate in this protocol is `rng.gauss(0.0, 1.0)` of a `random.Random(key)` (scaled where stated); every uniform is `rng.uniform(a, b)`.

- **D1 ours** (W-030): `obelisk.flow` at blob e95d533, `FlowSetting(drawing=X, speed_law="gradient", activation="ignored", max_step=0.005)` (the package default), every other field the package default. The records are those `generate_flow_world(seed=k, start=C, n_records=6, interval=0.25, setting=…, l2=[0.5]*5)` makes, with C = `Configuration([c.to_cell() for c in rival_start(...)])`. Ratchet's `ours_world` repeats that function's loop exactly (cells = `[FlowCell.from_cell(c) for c in C.cells()]`; one `flow.run(cells, setting, max_time=0.25)` per interval; landed flags carried as it does) so that each interval's status is visible (F9); V0 checks equality with `generate_flow_world` bit for bit. max_step 0.005 is the head's decision [head's judgement] after the recheck of v2 (§2.10); it costs about twice what 0.01 did (meeting pairs: tent 127–130 s, sweep 209 s for five windows), taken from the ladder (§10.4); which motion observables it supports is still decided by V1 (§9.2), not assumed.
- **D2 reversed:** velocity_i = + ∇_i gap_X (speed 1), `flow.gradient` for the gradient (covered cells exactly zero), the downward component dropped at the floor and the upward one at h_max, as `flow.velocity` does with the sign flipped. Integrator: `flow.run`'s explicit midpoint with its step-size rule and `STEP_BOUND_ITERATIONS` loop, max_step 0.02 (cells move apart and do not chatter; validated by V1 on P4), no landing, at most 20,000 steps per record interval. A new module; `flow.py` is not edited.
- **D3 bounded confidence** (Hegselmann–Krause form; PROGRAM-DESIGN §5.12), mapping of §3.3: **D3a ε = 0.3**, **D3b ε = 0.7**. Dynamic names in keys: "hk0.3", "hk0.7".
- **D4 null drift:** once per record interval, for each cell in label order: h ← refl(h + s·g₁) into [0, h_max]; d ← |d + s·g₂|; θ ← θ + π·s·g₃; g from `random.Random("rival98-null|{start_family}|{n}|{k}")`, consumed interval, cell, (h, d, θ); **s = 0.05**. refl reflects repeatedly into the interval. The reflection at d = 0 is a wall at the cone's surface that pushes cells outward on average (§15.2). Key name "null".
- **D5 shuffled time (known-false control):** for every world of D1–D4, its records (the noise-free ones and, at each σ and draw, the *same* blurred ones; nothing is blurred anew) reordered by one permutation from `random.Random("rival98-shuffle|{dynamic}|{start_family}|{n}|{k}")` (`rng.shuffle` of [0..5], redrawn until neither the identity nor the reversal), dynamic one of "ours", "reversed", "hk0.3", "hk0.7", "null". The key has no drawing in it.

### 3.3 The bounded-confidence mapping (declared, ours; this is where the rival meets the cone)

The textbook form averages opinions in a convex space. The outside of the cone is not convex: the point midway between two cells on opposite sides at one height is inside the cone, which W-016 forbids ("no, nothing can be placed inside the cone."). Whatever rule keeps cells outside is part of the rival (compass-47). **The rule declared here: average in unrolled coordinates.**

- State o = (h, θ, d); place x = (1 − h + d) cos θ, y = (1 − h + d) sin θ. Every state with 0 ≤ h ≤ h_max, d ≥ 0 is outside the cone and below A, and averages of such states stay in that set; no clipping or projection is ever needed.
- Distance δ(i, j) = √((h_i − h_j)² + (d_i − d_j)² + (|wrap(θ_i − θ_j)|/π)²), a half-turn counting 1. N_i = {j : δ(i, j) ≤ ε}, including i.
- One synchronous substep: h̄_i, d̄_i the means over N_i; θ̄_i = atan2(mean sin θ_j, mean cos θ_j) over N_i, or θ_i if the mean resultant length is below 1e-12; h_i += κ(h̄_i − h_i), d_i += κ(d̄_i − d_i), θ_i += κ·wrap(θ̄_i − θ_i), wrap into (−π, π]. **κ = 0.25, four substeps per record interval**, five intervals.

Consequences, properties of the mapping and never findings about drawings:

1. Opposed cells cannot compromise through the cone: two cells half a turn apart are at δ ≥ 1 > ε for both thresholds, so they are never neighbours; compromise happens by swinging round the axis among cells less than a half-turn apart. (The circular-mean tie rule never applies with ε < 1; it is kept for completeness and not tested.)
2. Departure averages linearly; the mean departure of a cluster whose members all see one another is conserved. Ours always moves cells toward the surface; this rival does not.
3. Cells never reach the surface (start departures ≥ 0.05; averages stay ≥ 0.05).
4. **Two cells never push apart, under both rules, for an isolated pair.** A pair within ε moves toward its common mean; a pair beyond ε does not move. Our law's pair result says the same sign. So "never push apart" is a check on the instrument (F3, n = 2 only), **not a discriminating observable**; the brief's line calling it "a prediction of ours that the rivals need not make" is corrected (compass-47). In worlds of three or more cells, bounded-confidence pairs in different emerging clusters can move apart (SOURCES §1.7 item 1), so F3 does not apply there. The contrast in interaction range (ours depends on height and distance, ε is fixed) is not estimated.
5. A Cartesian average with a projection back to the surface is a different rival; it is not run.

### 3.4 Boundaries and numerics

As the package: h held in [0, 0.999]; ours lands a cell at departure 1e-9. Gap of a record: `regions.drawing_gap(places, X, **S)`, with S = {} at σ = 0 and for the sector at every σ, and **S = {"z_sub": 2, "z_order": 6}** for the tent and the sweep at σ > 0 (a declared numerical choice for cost, about 4× faster; validated by V2 against a tolerance justified in §9.2). The flow's own gradient always uses the package defaults.

### 3.5 Frozen software

Interpreter `/usr/bin/python3` 3.9.6, standard library only. Package blobs (checked by the driver before anything runs; a mismatch means nothing starts):

```text
regions.py 6fff659ebe70   flow.py e95d53385ea6   polar.py d218bc27c520   window.py 7b034de22895
normalize.py df955819509d   cells.py d38ca69ad3b9   geometry.py bfa15e79a747   drawing.py f1c4797cd6df
worlds/flow_world.py f2e499c779e5   worlds/reading.py 47b0e0d817c6   worlds/__init__.py e25dd52f7940
```

Ratchet's new files (§12) are pinned in `pins.txt` once starscream's driver review passes. **Whole-scope identity, not patch identity:** at the end of J0 and after the last job, the driver lists every `obelisk.*` module in `sys.modules` with its path and blob; every one must be pinned and resolve inside this worktree's `package/src`, or it is a FAIL. Loader: `records/runs/20261023-flow-tent-default/_load.py` (blob c7c55fb3b956).

## 4. The worlds

### 4.1 Starts

From `random.Random("rival98-start|{start_family}|{n}|{k}")`, consumed: θ₁ = uniform(0, 2π); then for each cell i = 1..n in order: an azimuth offset (F1: uniform(−75°, 75°); F2: uniform(−30°, 30°)), h = uniform(0.2, 0.85), d = uniform(0.05, 0.8). Labels c1..cn.

- **F1 one bunch:** cell 1 at θ₁ (its offset is drawn and discarded); cell i ≥ 2 at θ₁ + offset_i.
- **F2 two bunches:** odd-numbered cells (c1, c3, …) at θ₁ + offset; even-numbered at θ₁ + 180° + offset. Used for n ≥ 3 only.

### 4.2 Strata, start selection and counts (maxima; the ladder of §10.4 may only lower them)

**Start selection.** D1, D2 and D4 use starts k = 0, 1, 2, … in order. **D3a and D3b use the first S interacting starts in key order**, a start being interacting when some pair of its cells is within ε (§3.3 metric) at record 0; this is decided from the key alone before any simulation, and the list of selected k, with the number of keys passed over, is written to `pins.txt` before the run. On the stream as specified, S interacting starts need keys up to: ε = 0.3: n = 2: 298 for 60; n = 3: 71 (F1) and 100 (F2) for 30; n = 5: 16 and 17 for 12; n = 6: see `pins.txt`; ε = 0.7: 65, 30, 31, 12, 12. Selection is on whether the rule acts at all, never on the starting gap or departure (§15.2).

| family | dynamic | n | starts (F1 + F2) |
|---|---|---:|---:|
| M | D1 ours | 2 | 24 + 0 |
| M | D2 reversed | 2 | 10 + 0 |
| R | D3a, D3b, D4 (each) | 2 | 60 + 0 |
| R | D3a, D3b, D4 (each) | 3 | 30 + 30 |
| R | D3a, D3b, D4 (each) | 5 | 12 + 12 |
| R | D3a, D3b, D4 (each) | 6 | 5 + 5 |

The M worlds also feed the reading family as six strata: **ours-records/tent, ours-records/sector, ours-records/sweep** (the 24 worlds driven by that drawing, read by all three) and **reversed-records/tent, /sector, /sweep** (10 each). Every stratum has at least 10 starts (clusters), the minimum for a DIFFER or AGREE verdict (§8.1 rule 1). n = 3 motion and n = 8 readings are not in this run (§10.4; §17 rows 6 and 11).

### 4.3 Records and windows

Six records at moments 0..5 (ours and reversed: flow time 0, 0.25, …, 1.25; bounded confidence: after 0, 4, …, 20 substeps; null: after 0..5 steps). Five windows w = (record w, record w + 1). The scorer sees only records; the driving drawing enters only as the label that pairs worlds.

## 5. Blur and reading

### 5.1 The blur (shared draws, declared)

Each recorded place (x, y, h) of each cell gets noise σ·g on each coordinate, g from `random.Random("rival98-blur|{dynamic}|{start_family}|{n}|{k}|{sigma!r}|{draw}")`, consumed record 0..5, cells in label order, (x, y, h). **Shared draws:** the key holds the dynamic, never the drawing, so under a given draw index every drawing's world (M) or reading (R) receives the same noise vector. This is a declared variance-reduction choice (common random numbers): it is what an instrument with a fixed error pattern would add to whichever world is real. The excess E uses only cross-draw comparisons (§7), so shared draws never make two drawings' observations noise-free copies of each other; they do make AGREE reachable (§2.12). The many-look offset μ uses its own independent draws per drawing (§7), because under shared draws a cross-draw mean difference cancels the blur.

Draws per σ > 0: **readings: 2** (draws 0, 1); **M observables: 20** (draws 0..19; draws 0 and 1 are also read). σ = 0: one draw, no noise.

### 5.2 Reading a blurred record, and windows in which nothing moved (one rule)

Clip h to [0, 0.999]; a place inside the cone (r < 1 − h) is moved onto the surface along its radius (azimuth 0 if r = 0) and adds nothing; then gap_X as §3.4. **Δgap_w = gap(record w) − gap(record w + 1)** (start minus end, as `window._raw_change`; positive means the region shrank). Position observables use the raw blurred coordinates.

**Still windows.** A window is *still* when its two noise-free records are equal in every coordinate of every cell. Still windows are **excluded from R1, R2 and R4 at every σ** (at σ = 0 they agree by construction, at σ > 0 they are pure blur); a window pair (R2, R4) is used only if both its windows move. They are counted and reported per stratum; they do not count toward the unresolved rule. **Unresolved windows.** A moving window whose noise-free |Δgap| is below 1e-6 under any drawing is unresolved; it is excluded from R1, R2, R4 at σ = 0 only and counted, and a stratum with more than 10% unresolved moving windows is INCOMPLETE at σ = 0. The primary estimand of R1, R2 and R4 is therefore on moving windows; all-window figures are a secondary report.

## 6. Observables

"Chance" c is the disagreement rate of two outcomes drawn at random (used by the UNINFORMATIVE label, §8.1).

### 6.1 Motion family (strata: D1 ours n = 2; D2 reversed n = 2)

| id | in plain words | value per unit | unit | disagreement indicator I | c | strata |
|---|---|---|---|---|---|---|
| M1 | which cell moves first | argmax over cells of the displacement between records 0 and 1; at σ = 0 the value is "tie" when the two displacements differ by at most τ_M1 = 7e-4 | world | values differ | 0.5 | D1, D2 |
| M2 | which cell moves farthest | the same for records 0 and 5 | world | values differ | 0.5 | D1, D2 |
| M3 | how high the pair settles | mean of the two cells' h at record 5 | world | \|Δ\| > 2σ (σ = 0: > τ_M3) | — | D1 |
| M4 | how close to the surface the pair settles | mean of the two cells' departure r − (1 − h) at record 5 | world | \|Δ\| > 2√2σ (σ = 0: > τ_M4) | — | D1, D2 |
| M5 | where the pair settles around the axis | the azimuth of the pair's mean (x, y) at record 5, as an angle difference | world | wrapped \|Δ\| > 2σ / r̄, r̄ the pair's mean axis distance (σ = 0: > τ_M5) | — | D1, D2 |
| M7 | when cells reach the ceiling | for each cell, the first record index (1..5) with blurred h ≥ 0.999 − 2σ, or "never" | cell | values differ | 5/6 | D2 |

Pair-level M3–M5 replace v1's per-cell end height, end departure, end distance and height order, which chatter makes unresolvable for met pairs (§2.10). The thresholds are about two standard deviations of the difference two independent blurs give (a mean of two cells halves the variance: height σ/√2 per look, so σ for the difference of two looks and a threshold of 2σ; departure σ per look, so 2√2σ; the bearing of the mean place σ/(√2 r̄) per look, so 2σ/r̄). The σ = 0 thresholds τ_O are the accuracies V1 validates (§9.2). **Each M observable bears a verdict only if it passes V1** at the run's step on every V1 pair; one that fails is reported, labelled "not validated at this step", and takes no part in verdicts or headlines. The per-cell end heights, departures and pair distances are kept as secondary report S8.

### 6.2 Reading family (strata: D3a, D3b, D4 at n = 2, 3, 5, 6; ours-records/X and reversed-records/X at n = 2)

| id | in plain words | value per unit | unit | I | c |
|---|---|---|---|---|---|
| R1 | did the region shrink in this stretch | sign(Δgap_w) ∈ {+, 0, −} | moving window | values differ | 0.5 |
| R2 | which of two stretches shrank more | sign(Δgap_w − Δgap_v), w < v | pair of moving windows in a world | values differ | 0.5 |
| R3 | which of two separate worlds shrank more | sign(Δgap^A − Δgap^B), over window 0 (R3a) and over records 0→5 (R3b) | disjoint world pairs (2j, 2j + 1) in stratum order (§7) | values differ | 0.5 |
| R4 | does the reading of one stretch differ from the next | sign(Δgap_w) ≠ sign(Δgap_{w+1}) | consecutive pair of moving windows | values differ | 0.5 |

"Groups" in the brief are read as separate worlds; the theory defines no L3 for a sub-group of cells.

### 6.3 Secondary reports (no verdict, no headline role)

- **S1** self-read sign under D1 and D2 at σ > 0.
- **S2** R1, R2, R4 and S1 on the shuffled records (D5).
- **S3** same-draw disagreement B_same (X^a against Y^a) for R1, R2, R4, beside E.
- **S4** L3 values (signed_unit_fraction, scale = the reading drawing's noise-free record-0 gap of that world).
- **S5** under the drift, per drawing and σ: mean Δgap per window with its interval, and the share of windows with Δgap > 0 (§15.2).
- **S6** the scorer nulls N1, N2 (§9.3), cell by cell.
- **S7** the three-way pattern of R1 at σ = 0 per stratum: of moving windows where the three signs are not all equal, the shares "tent = sweep ≠ sector", "tent = sector ≠ sweep", "sector = sweep ≠ tent"; and per stratum the window index of each disagreeing window.
- **S8** per-cell end height, end departure and pair distance under D1 (and departure, distance under D2), with E and μ, labelled "chatter-limited (§2.10)".
- **S9** the noise-free end-height order h_sweep < h_tent < h_sector per cell under D1 (share of cells), the still-window and unresolved counts, and R1, R2, R4 on all windows.

## 7. Estimands and statistics

For a unit u, a pair (X, Y) and σ > 0, with draw pairs (a, b) = (2m, 2m + 1) (m = 0 for readings; m = 0..9 for M), O_X^a the observable from X's world (M) or reading (R) under draw a:

- B_XY(u) = mean over draw pairs of ½[I(O_X^a, O_Y^b) + I(O_X^b, O_Y^a)] (cross-draw only);
- F_XY(u) = mean over draw pairs of ½[I(O_X^a, O_X^b) + I(O_Y^a, O_Y^b)] (the chance floor);
- **E_XY(u) = B_XY(u) − F_XY(u)**; the stratum's B, F, E are means over units.
- **Many-look offset (M3–M5 only), with its own blur.** For this test each drawing's world gets its own **20 independent draws**, keyed `"rival98-blur|{dynamic}|{start_family}|{n}|{k}|{sigma!r}|{draw}|mlook|{X}"` (the label X makes the noise independent across drawings, as N2's keys do). μ_XY = mean over units and draws j of (O_X^{j,X} − O_Y^{j,Y}) (angles wrapped). Because the noise is independent, it does not cancel: μ's cluster-bootstrap interval carries both the spread between cases and the blur of the looks. (v2's cross-draw form cancelled the blur exactly for M3 under shared draws; recheck R1.) **Looks a pooled test would need:** N_looks = ⌈(1.96 + 1.28)² · V_μ / μ²⌉, with V_μ the variance of the per-(unit, look) differences O_X^{j,X} − O_Y^{j,Y} in the stratum (blur and case-to-case spread together): the number of independent looks at cases like these, one per drawing hypothesis, that a test pooling them would need at that σ to see an offset of size μ at 95% confidence with 90% power. Like N_guide it is a rough size, ignoring clustering.

At σ = 0: B = I(O_X, O_Y), F = 0, E = B; μ is the noise-free mean difference.

**Why this floor.** If X and Y agree on O under every blur, B and F have the same expectation exactly; any excess is the drawing's doing.

**Intervals.** Cluster bootstrap over starts (an M start carries its three drawing worlds; an R world is its own cluster; an R3 pair is its own cluster), **2,000 resamples** from `random.Random("rival98-boot|{obs}|{stratum}|{pair}|{sigma!r}")`, with obs the id ("M3", "R3b", …), stratum the string "{dynamic}/n{n}" or "ours-records/{X}/n2" (dynamic names of §3.2), pair "tent-sector", "tent-sweep" or "sector-sweep", sigma the Python float. The 2,000 resampled means are sorted; the interval is [v₄₉, v₁₉₅₀] (0-based). R3's disjoint pairs pair the stratum's worlds in their key order (worlds 0 and 1, 2 and 3, …); an odd world out is unused. For R3 the cluster count of §8.1 rule 1 is the number of pairs, so R3 in strata of fewer than 20 worlds (reversed-records/X, n = 6) is capped at SMALL; this is stated now, not found later.

**A rough size guide.** For every cell with E > 0: the per-unit variance V of E_u, and **N_guide = ⌈(1.96 + 1.28)² · V / E²⌉**, the number of independent units of this estimator for that excess to be detected at 95% confidence with 90% power. It ignores clustering and is a rough guide to the size of a later run of this kind, not the number of cases a real test needs. σ\*: per observable and pair, the largest σ of the grid at which the verdict is DIFFER.

## 8. Decision rule (frozen before any run)

### 8.1 One cell = (observable, stratum, pair of drawings, σ)

Thresholds **δ_A = 0.02, δ_D = 0.05** in E's units (for a two-valued observable E = (p_X − p_Y)², so δ_A allows a typical chance difference of up to about 0.14 and δ_D needs about 0.22; at σ = 0 they are plain shares of units). Rules in this order:

0. **Scorer fault (family-wide, before any cell verdict):** if more than **10%** of a family's cells at one σ > 0 have their interval's upper end below 0, the run is STOPPED as a scorer fault and no verdict is reported (E ≥ 0 in expectation, §2.7; the same-index fault of §9.3 produces exactly this).
1. **INCOMPLETE** if the stratum's coverage fails (fewer than 90% of its frozen starts complete, §10.3), if its verdict changes under the imputation of §10.3, or at σ = 0 more than 10% of its moving windows are unresolved. **If the stratum has fewer than 10 clusters,** rules 2 and 3 are not applied: the verdict is at most SMALL (rule 4) or INCONCLUSIVE.
2. **DIFFER** if E ≥ δ_D and the interval's lower end ≥ δ_A.
3. **AGREE** if the interval's upper end ≤ δ_A; but **UNINFORMATIVE** instead if the observable has a chance level c and F ≥ 0.8c.
4. **SMALL** if the interval's lower end > 0.
5. **INCONCLUSIVE** otherwise.

For M3–M5 the record also gives a **many-look verdict** per cell: OFFSET if μ's interval (from the independent-label draws of §7) excludes 0, NO OFFSET SHOWN otherwise, with the interval as the bound, N_looks, and the per-look indicator's power at that σ against an offset of the size the cell's μ interval allows (P(|Δ + N(0, s_O²)| > threshold) at Δ = the interval's far end). A per-look AGREE beside an OFFSET is the case where one look at a time cannot see what many looks can; the headline names it (§8.2), so a per-look agreement from shared draws cannot pass for agreement over many looks.

### 8.2 Aggregation, kept within strata and pairs

For observable O at σ, over every stratum where O is defined and verdict-bearing, and all three pairs: O **DIFFERS** if any cell is DIFFER (each named with E, √E, μ where defined, N_guide); **AGREES** if every cell is AGREE; is **UNSEEN** if every cell is AGREE or UNINFORMATIVE and at least one is UNINFORMATIVE; is **UNSETTLED** otherwise.

**Headlines**, four, frozen now: motion at σ = 0.1 and 0.01; reading at σ = 0.1 and 0.01, over the family's verdict-bearing primary observables (M1–M5, M7; R1, R2, R3a, R3b, R4), applied in this order:

1. **"The drawings differ observably at this precision"** if any primary observable DIFFERS;
2. **"Not settled at this precision"** if, otherwise, any cell of a primary observable is SMALL, INCONCLUSIVE or INCOMPLETE, **not counting cells capped by rule 1 for having fewer than 10 clusters** (in this run: R3a, R3b in reversed-records/X and at n = 6, each 5 world pairs); capped cells take no part in headline rules 2–5 and are reported beside the headline, named, with their verdicts;
3. **"Convention for one look at a time"** (motion only) if, otherwise, some M3–M5 cell shows an OFFSET (each named, with μ);
4. **"Convention at this precision, because nothing is seen"** if, otherwise, any cell is UNINFORMATIVE;
5. **"Convention at this precision"** otherwise (every cell AGREE, and no OFFSET).

σ = 0 and σ = 0.03 are reported in full with the same labels and no headline.

**What this budget can conclude (corrected from v1).** Because blur draws are shared (§5.1), AGREE is reachable above zero blur for every observable on which the drawings agree draw by draw, and UNINFORMATIVE is reachable where the blur swamps an observable. So at σ = 0.1 every headline, including a plain "Convention", is a live outcome, for the reading family too, because cells capped for too few clusters do not enter the headline (rule 2). What the counts cannot do is show agreement on an observable where the drawings genuinely differ by a little: such cells come out SMALL or INCONCLUSIVE, and the report gives the interval's upper end as the bound and N_guide.

### 8.3 Adversarial score tables (the aggregator must give these answers; tests in §12 and selftest in J0)

| table | content | required answer |
|---|---|---|
| T1 | every cell AGREE except D4, n = 5, sector–sweep, R1, which is DIFFER | R1 DIFFERS; reading headline "differ", naming that cell |
| T2 | tent–sector E = 0 everywhere; tent–sweep and sector–sweep E = 0.3 [0.2, 0.4] | DIFFER for the two sweep pairs; never averaged into one |
| T3 | R1 AGREE in every cell; R2 DIFFER in one | headline "differ" (observables are not pooled) |
| T4 | every complete stratum AGREE; one stratum below coverage | "Not settled", never "Convention" |
| T5 | reading family: every cell F = 0.49, E = 0.00 [−0.01, 0.01] | "Convention … because nothing is seen" |
| T6 | AGREE at σ = 0.1, DIFFER at σ = 0.01 | 0.1 "Convention"; 0.01 "differ"; separately |
| T7 | one cell E = −0.04 [−0.07, −0.01], all others E ≥ 0 with intervals covering 0 | that cell AGREE, flagged "upper end below 0" and counted toward rule 0; no stop |
| T8 | every R cell AGREE; every M cell DIFFER | motion "differ"; reading "Convention"; neither borrows the other's |
| T9 | D3a, D3b, D4 AGREE; every ours-records cell DIFFER | reading "differ" |
| T10 | every R cell at σ = 0.1 E = −0.20 [−0.25, −0.15], F = 0.3 (what a scorer that pairs X^a with Y^a would produce) | **STOPPED (scorer fault)**, never "Convention" |
| T11 | M3 every cell AGREE, μ interval [0.02, 0.05] in one cell, everything else AGREE | motion "Convention for one look at a time", naming the M3 cell |
| T12 | a stratum of 8 clusters with E = 0.4 [0.3, 0.5] | SMALL, never DIFFER |

## 9. Checks, controls and stop rules

### 9.1 Fidelity (F; noise-free; inside every job; a FAIL stops the run)

| id | what | pass |
|---|---|---|
| F1 | ours plants its sign | every D1 window in which some cell moved more than 1e-12: Δgap_X(world_X) ≥ −1e-8, except in a window where F3 counted contact chatter, where FAIL only if Δgap_X < −1.5·b (a chatter overshoot within the band b raises the gap by at most the sideways pull at contact times b; the largest pull at contact measured is 0.69 per radian inside the start box, under the sweep at h 0.85, d 0.8, and 1.43 outside it at r 2.0, h 0.5, recheck m1; ours only moves cells inward from the start box, so 1.5 bounds every measured case; such windows are counted and reported) |
| F2 | reversed plants its sign | every D2 window: Δgap_X(world_X) ≤ +1e-8 |
| F3 | two cells never push apart (ours, n = 2), never close (reversed, n = 2), an isolated bounded-confidence pair never separates (D3, n = 2) | with α_k the bearing separation at record k and the **chatter band b = 2·m / r_min** (m = the law's max_step, r_min the smaller axis distance of the two cells over records k, k + 1): under D1, **FAIL if α_{k+1} − α_k > 1e-6 and α_{k+1} > b** (the separation rose and ended outside the band chatter can reach); a rise that ends within b is counted as contact chatter and reported; under D2, FAIL if α_k − α_{k+1} > 1e-6 and α_k > b (a fall from outside the band), smaller cases counted; under D3 n = 2, FAIL if δ rises by more than 1e-12. F3's table also reports each run's `bound_exhausted` count (`flow.run` steps where 30 shortenings did not bring a move within its reach, when the band's premise can fail) |
| F4 | every recorded place is a cell position | every noise-free record: 0 ≤ h ≤ 0.999, departure ≥ −1e-9 |
| F5 | the rivals are as declared | selftest: a within-ε pair moves toward its mean by κ per substep; a beyond-ε pair holds; null steps follow the key stream and stay in the domain; the interacting-start list equals the one in `pins.txt` |
| F6 | the State Law outcome is drawing-free | every noise-free window of every world, `window.assess` with L1 = 1, L2 = 0.5, signed_unit_fraction: status "reading" under all three drawings; sign of V = sign of Δgap |
| F7 | R readings use one record | the three readings of a world hash the same record list |
| F8 | shared draws | blurred record 0 bit-identical across the three worlds of every M start, every σ and draw |
| F9 | every record is at its moment | D1 and D2: each interval's run reached its end time (never status "steps"); a world that hits the step limit is not a FAIL but makes its start INCOMPLETE |

**Why F3's band.** Each integration step moves each cell by at most m (`flow.run`'s step-size rule and its shortening loop), so a cell at axis distance r changes bearing by at most about m/r per step and a pair's separation by at most 2m/r_min. In continuous time the separation never rises under ours (the turning pull is toward the partner or zero). In discrete time a rise needs a step that carries one cell past the other, which can only happen when the separation is within one step's reach, and the reversed pull then brings it back; so chatter keeps the separation within b, and a rise that ends above b cannot be chatter; that end condition, not the size of one rise, is what F3 tests (recheck R3: a slow genuine push-apart of less than b per record from outside the band would pass a size test). A sign error in the law or the gradient would move a pair apart by a record interval's travel (about 0.1 rad on the timed pairs), and would carry the separation out of the band (0.01 rad at the run's m = 0.005 and r = 1). In the recheck's 16 runs no rise ended outside its band (largest 7.8e-3 rad against 0.021 at m = 0.01, 1.8e-2 against 0.045 at 0.02).

### 9.2 Validation (V; a FAIL stops the run, except V1's per-observable outcome, which only decides verdict-bearing status)

- **V0 (the wrapper).** On V1 pair P3 under each drawing, `ours_world`'s six records equal `generate_flow_world`'s exactly.
- **V1 (the step, on the observables actually used).** Pairs: **P1** (r, h, az) = (1.0, 0.5, 0°) and (1.0, 0.5, 3°) (same height, meeting); **P2** (1.2, 0.3, 0°) and (1.1, 0.35, 5°) (different heights, meeting); **P3** from `random.Random("rival98-V1|0")` through the F1 stream (n = 2); and **P4** = P3 under D2. Each under the three drawings for all five windows at the run's step (**0.005** for P1–P3 under D1, **0.02** for P4 under D2) and at the reference **0.0025**; the run-step records of P3 also serve V0. For each M observable of §6.1, its noise-free value from the run-step records against the reference's: categorical observables (M1, M2, M7) must be equal, except that **M1 and M2 are not tested on P1** (a symmetric pair: who moves first or farthest is decided by the chatter at any step, so it carries no verdict there), and a reference whose two displacements differ by at most 2·τ_M1 passes with either value; continuous ones within **τ_O = 0.05 · s_O**, s_O the standard deviation of the difference of two looks at σ = 0.01 (§6.1): **τ_M3 = 5e-4, τ_M4 = 7.1e-4, τ_M5 = 5e-4 / r̄** (and τ_M1 = 7e-4 for the tie rule, a single cell's s). An observable passes if it does so on every pair and drawing where it is defined; failing observables are reported only (§6.1). F-checks also run on these worlds. **Why 0.05 · s_O:** the per-look indicator's chance B moves with a shift e of the true difference at a rate of at most about 0.4/s_O (the normal density at its peak over the difference's standard deviation; σ = 0.01 is the steepest σ with a headline), so e ≤ 0.05 · s_O keeps the integration's effect on B, hence on E, at most δ_A = 0.02. The per-cell differences of §2.10 fail these tolerances by far. At 0.005 the recheck found the pair-level M3, M4, M5 within them on all six combinations of P1 and P2 (largest 2.7e-4 and 4.7e-4) and M2 equal; M1 differed only on P1 under the sector, which is now not tested. P3 and P4 have not been run by anyone; V1 decides.
- **V2 (reading quadrature).** Configurations drawn from what is read: for each n ∈ {2, 3, 5, 6} and family, five starts from `random.Random("rival98-V2|{start_family}|{n}|{j}")` through the §4.1 stream, each also blurred once at σ = 0.1 and clipped (§5.2); five near-apex pairs (h = 0.999 and 0.98, azimuths 0° and 10°–50°, departures 0.05–0.5) and five ceiling configurations of three cells at h = 0.999. Tent and sweep gaps at {z_sub 2, z_order 6} against the defaults: **|difference| ≤ 1e-4**, and on 200 blurred windows (n = 3, σ = 0.01, V2 stream) the sign of Δgap under the two settings equal in at least 199. **Why 1e-4:** the smallest blur-induced change that matters is the window change at σ = 0.01, of order |∇gap|·σ√2 ≈ 1e-3 for the timed configurations; 1e-4 is a tenth of that; starscream's worst case (6.3e-5 near the apex) passes, v1's 1e-5 did not.

### 9.3 Known-false and scorer controls (bracketed ones stop the run)

- **C1 (shuffle, planted sign).** Under D5 applied to D1 (and D2 reversed in sign), the share of moving, resolved shuffled windows read with the planted sign is reported beside the share fixed by the keys (§2.3) [stop if it is outside [0.25, 0.75]: the reader would be ignoring order].
- **N1 (scorer null, shared keys).** For both families: D4 worlds read three times by one drawing (the sector) under the labels X, Y, Z with the **same** blur keys (R), and D4 positions taken as three identical "drawing worlds" (M observables), through the full estimator at every σ. A correct scorer gives E = 0 exactly in every cell [stop otherwise]. A scorer that pairs X^a with Y^a gives E = −F < 0 here, so N1 catches it.
- **N2 (scorer null, independent keys).** The same, with blur keys extended by "|{label}" so that each label gets its own noise. A correct scorer gives E ≈ 0: about 2.5% of cells with the upper end below 0, about 2.5% with the lower end above 0, no DIFFER [stop if either share exceeds 10% of a family's cells or any cell is DIFFER]. N2 tests bias and the bootstrap's coverage; RESULTS reports the measured shares as the family-wise false-alarm rate of the "differ" rule.
- **K3 (scorer power).** A synthetic world Y equal to world X with every record-5 height raised by 0.05: M3 at σ = 0.01 must be DIFFER and at σ = 0 E = 1 [stop otherwise].
- **K4 (aggregator).** T1–T12 give the required answers [stop otherwise].
- **S2, S5** are reported.

### 9.4 Attribution of a failure

F1–F4, F6–F9, V0, V2: the generators, the package or the driver is wrong; no verdict. F5, N1, N2, K3, K4, rule 0: the rivals' code or the scorer is wrong; no verdict. C1: the reader ignores record order. A stopped run is a result and is kept.

## 10. Budget, execution order and stop propagation

### 10.1 Measured costs (§13)

One `drawing_gap` at defaults: tent/sweep 0.09 s (interacting pair), 0.21–0.27 s (n = 3), 0.47 s (n = 4), 1.2 s (n = 6), 3.0 s (n = 8); sector 0.003–0.04 s; tent/sweep at {z_sub 2, z_order 6} about 4× faster. Ours, interacting pair, one window: tent 41 s at max_step 0.005, 11 s at 0.02. Ours, meeting pair, five windows: tent P1 97 s (0.0025), 127–130 s (0.005), 41 s (0.01), 37–38 s (0.02); sweep P2 209 s (0.005), 76 s (0.01), 67 s (0.02). Ours, sector, five windows at 0.005: n = 3 21 s, n = 5 109 s.

### 10.2 Estimate (single-core CPU minutes)

| block | content | CPU |
|---|---|---:|
| P pilot | one job per kind (§10.4) | ≈ 12 |
| J0 | checks, V0, V1 (4 pairs × 3 drawings at the run step and at 0.0025), V2, selftests | ≈ 55 |
| J1 | M ours n = 2 at max_step 0.005: 72 jobs (tent, sweep ≈ 170 s each, sector ≈ 10 s, readings ≈ 3 s) | ≈ 140 |
| J2 | R n = 2 and n = 3: 360 jobs | ≈ 32 |
| J3 | M reversed n = 2: 30 jobs (≈ 2× ours at 0.02, uncertain) | ≈ 42 |
| J4 | R n = 5: 72 jobs | ≈ 31 |
| J5 | R n = 6: 30 jobs (≈ 36 s) | ≈ 18 |
| J6 | nulls N1, N2 (sector readings and positions), run right after J2, and the independent-label draws for μ | ≈ 5 |
| J7 | scoring, bootstrap (6 workers), report | ≈ 25 |
| overhead | process start, imports, ≈ 10% | ≈ 35 |
| **total before cuts** | | **≈ 395 CPU-minutes (6.6 core-hours)** |
| **total after the expected cuts L1, L2 (§10.4)** | | **≈ 358 CPU-minutes (6.0 core-hours)** |

With **6 workers** (efficiency assumed 5.8, by the identifiability run's 4.85 for 5; the machine has 10 cores shared with arkenOS, load 2.5–5.4 while this was written): **about 62 minutes of wall** for everything after the expected cuts, pilot and validation included, if the work parallelizes fully; the ladder's formula (§10.4), which adds 10 minutes for serial parts, gives about 76 before any cut and about 70 after the expected cuts, so the whole run is expected to end at about 73 minutes from the start of the pilot. Under one and a half times the load it still ends inside the two-hour cap; under doubled load the cap would cut the last blocks of the fixed order (§10.3), which are reported INCOMPLETE. §10.4 brings the projection down before the run if it is over 70 minutes. The estimates rest on a few timed configurations and may be off by a factor of 2.

### 10.3 Execution order, budget ownership, caps and stop propagation (frozen; enforced by the driver)

- **Budget owner:** the head (brief: "at most two hours on this machine for the whole run"). The cap covers the pilot, J0 and everything after. Exceeding it needs the head's word and a new version.
- **Order:** P, then the ladder decision (§10.4), then J0 (barrier: all checks pass, V1's verdict-bearing list written to `pins.txt`), then one fixed queue J1, J2, J6, J3, J4, J5, then J7 (the nulls J6 need J2's drift worlds and are stop checks, so they run next). Workers: **6**. Within a block, jobs are queued by k, then (M) drawing in the order tent, sector, sweep, then (R) dynamic in the order D3a, D3b, D4. The most decisive evidence (ours pairs) runs first; the smallest-n readings next; the reversed law and the larger worlds last, so a cap can only cut those.
- **Caps (wall, from the start of P):** no job starts after **100 min**; at **110 min** running jobs are killed (INCOMPLETE); J7 runs from then at the latest and must end by **120 min**. If J7 cannot finish by 120 min, the stored outputs are scored afterwards by the same frozen report script with no new simulation, and RESULTS records the overrun to the minute.
- **Per-job limits are on CPU time, not wall** (so the shared machine's load cannot decide which job survives): M ours 1,200 CPU-s; M reversed 1,200; R n = 2, 3: 300; n = 5: 600; n = 6: 900; J0 validation jobs 1,200. A job over its limit is INCOMPLETE and never rerun with other settings.
- **The shared baseline and later dials.** A start's noise-free world(s) is the baseline for every σ and observable, and all of a world's σ values and draws are computed inside its job after the simulation. **A CPU-limit stop on any of an M start's three drawing jobs removes that start from every σ, every observable and both families**; an R world's stop removes it from every σ and observable. A stop never blocks another start, stratum or block. No σ, drawing or observable can survive on its own.
- **Dropped starts cannot pick the verdict.** The slow starts are likely the interacting, meeting ones, where the drawings most likely differ. So for every cell of a stratum with any dropped start, the verdict is computed twice more with the dropped units imputed as all disagreeing (I = 1 between drawings, 0 within) and as all agreeing (I = 0 throughout); if the three verdicts are not the same, the cell is INCOMPLETE ("depends on dropped starts"). A stratum with fewer than 90% of its frozen starts complete is INCOMPLETE outright.
- **Stop propagation:** a FAIL of any F, V0, V2, N1, N2, K3, K4, C1 or rule 0 ends the run: nothing more starts, running jobs are killed, the outcome is STOPPED, no verdict is reported, outputs are kept. A CPU-limit stop or a cap does not stop the run.
- **Outcome:** COMPLETE, STOPPED (which check, the numbers) or INCOMPLETE (the strata cut named). No pass or fail for the answer.

### 10.4 Pilot and the frozen scale-down ladder (timing only)

P times, on starts keyed `"rival98-pilot|…"` that are never used for any result: M ours n = 2 (two starts, three drawings, all windows); M reversed n = 2 (one start, three drawings); R one world per (dynamic, n). **Projected wall of everything after P = 1.1 × Σ(count × mean CPU) / 5.8 + 10 min** (Σ over J0–J7). If it exceeds **70 minutes** (so that, with the pilot, the run ends inside the two-hour cap under up to about one and a half times the load measured), counts are lowered by these steps in order until it does not: **L1** drop the R n = 6 strata; **L2** R n = 5 to 6 + 6; **L3** R n = 3 to 15 + 15; **L4** M ours n = 2 to 16 starts; **L5** R n = 2 to 30; **L6** drop the reversed law (the D2 motion stratum and the three reversed-records strata). If it still exceeds 70 minutes, the run does not start and the protocol returns to the head. Counts are never raised; no step takes a stratum below 10 clusters. RESULTS states the pilot numbers and the steps applied. **Expected:** with §10.2's figures, Σ(J0–J7) ≈ 348 CPU-minutes gives 1.1 × 348 / 5.8 + 10 ≈ 76.0 minutes, so L1 applies (≈ 72.6) and L2 (≈ 69.6), and no further step; the pilot's own numbers decide.

## 11. What each outcome would mean, in plain words for Will (written before the run)

For every headline, the record gives the sentence below, filled with plain names and numbers (never a label like "M3").

- **Motion, "differ" at a hundredth:** "If cells really moved by our made-up rule, the drawings would make them settle in visibly different places when positions are known to a hundredth of the cone's height. For example, [how high a pair of cells settles] differs between [the sweep] and [the sector]. A test of this kind would need about [N_guide] cases to see it, as a rough guide." It would **not** mean our rule describes anything real, or that a drawing is right.
- **Motion, "differ" at a tenth:** the same with "a tenth": an instrument at a language reader's precision could in principle tell the drawings apart by watching motion, still only under our rule.
- **Motion, "convention for one look at a time":** "One look at a time, at this precision, the drawings put cells in places too close to tell apart; but averaged over many looks, [how high pairs settle] is systematically different, by about [μ]. A test that pooled about [N_looks] looks at cases like these, at this precision, could still tell them apart (a rough size)."
- **Any "convention at this precision":** "Under every made-up rule tried, looking as precisely as [a tenth], the drawings agree on everything we measured, one look at a time and over many looks. For these rules and this precision, the tent will do as a convention. Whether a convention is acceptable is your call; this does not say the drawings are the same, only that this precision cannot tell them apart under these rules."
- **"Convention … because nothing is seen":** "At [a tenth], the blur hides the motion itself: two looks at the same world disagree almost as often as two random guesses. The choice is a convention at that precision because nothing that fine can be seen, not because the drawings agree."
- **Reading, "differ":** "Even when the cells move in exactly the same way, the drawings sometimes give opposite answers to 'did the region shrink?' from the same records. The clearest case is a cell near the surface rising toward the top point while staying the same distance from the surface: the sector says the region shrank, the tent and the sweep say it grew. So the choice changes the reported answer, in [rate] of stretches under [rule]. No test of this kind can say which answer is right." It would **not** select a drawing, and the rate holds only for the made-up rules and the mapping used.
- **Any "not settled":** "At this precision the run could not show that the drawings differ, nor that they agree: any difference is at most [bound], and a later run of this kind would need roughly [N_guide] cases." It does **not** mean the choice is a convention.
- **STOPPED:** "The run stopped on a check of its own machinery ([which]) before giving any answer. Nothing about the drawings follows."
- **INCOMPLETE:** "Part of the run was cut by its time limit: [which parts]. The answers for the rest stand; those parts give none."

**Never meant by any outcome:** that a drawing is selected or right; that our rule, bounded confidence or the drift describe anything real; anything about the fin (not built); that the region must hold every cell (all three built drawings do by construction); anything about real systems. Differences between rules are properties of made-up rules and a mapping we chose.

## 12. Handoff contract to ratchet (tracker #99)

Ratchet builds only after the head says v2 is in force. Every name below is binding; additions are allowed if they change no frozen quantity.

**`package/src/obelisk/worlds/rivals.py`** (pure Python; no pinned file changes):

- `rival_start(start_family: str, n: int, k: int) -> list[FlowCell]` (§4.1); `interacting(start, eps) -> bool`; `interacting_keys(start_family, n, eps, count) -> list[int]` (§4.2).
- `hk_world(start, eps, kappa=0.25, substeps=4, n_records=6) -> list[Configuration]` (§3.3).
- `null_world(start, start_family, n, k, s=0.05, n_records=6) -> list[Configuration]` (§3.2 D4).
- `reversed_world(start, drawing, max_step=0.02, interval=0.25, n_records=6) -> (list[Configuration], list[str])` (records and per-interval statuses).
- `ours_world(start, drawing, max_step=0.005) -> (list[Configuration], list[str], int)` (§3.2 D1; records, per-interval statuses, summed `bound_exhausted`).
- `shuffle_order(dynamic, start_family, n, k) -> list[int]`; `blur(records, sigma, key) -> list[list[tuple[float, float, float]]]`; `project_for_reading(x, y, h) -> Place`.
- Constants for every number of §3–§5, and a `STATUS` string quoting W-030's scope and labelling each rival and the mapping "made up, ours".

**`package/src/obelisk/worlds/rival_scoring.py`:**

- `record_gaps(records, sigma) -> dict[str, list[float]]`; `still_windows(records) -> list[bool]`.
- `observables_motion(worlds_by_drawing, blurred) -> dict`, `observables_reading(gaps_by_drawing, still, unresolved) -> dict` (§6).
- `excess(units, pair, sigma) -> (B, F, E, per_unit)`, `offset(units_by_label, pair) -> (mu, per_look, n_looks)` (on the independent-label draws of §7), `bootstrap_interval(values, clusters, key)`, `n_guide(...)`, `indicator_power(sigma, observable)`.
- `verdict(...) -> str`, `aggregate(cells) -> dict` with the headline strings of §8.2 verbatim, and `scorer_fault(cells) -> bool` (rule 0).

**Tests** `package/tests/test_rivals.py`, `package/tests/test_rival_scoring.py`: F3's band on a constructed chatter sequence and on a constructed genuine rise; F5 cases; §3.3 consequences 1–3; the reversed law raises a lone cell's gap and climbs; null reflection; every key stream; the interacting-start counts of §4.2; T1–T12; K3; N1 on a constructed same-index fault; E = (p_X − p_Y)² on a constructed binary case. `python -m pytest package/tests` is run and reported as found.

**Run folder** (`records/runs/20261029-rival-dynamics/`): `run_rivals.py` (subcommands `check`, `selftest`, `pilot`, `run`; order, caps, CPU limits, imputation, stop propagation and coverage of §10 in code), `rivals_report.py` (deterministic, from `out/` and `state.json.gz`), `pins.txt` (blobs; interacting-start lists; V1's verdict-bearing list; ladder steps), `pilot/` (CPU only), `run.log`, `out/<job>.json.gz` (noise-free records; per σ and draw the blurred values the observables need; gaps per drawing per record; check results; CPU and wall), `state.json.gz`, `report.json` and `report.md` (every cell: B, F, E, √E, interval, μ and its interval where defined, verdict, many-look verdict, N_guide; the four headlines; S1–S9 including S7's window indices and S9's per-cell order share; N1, N2 shares; checks; V1 table; coverage and imputation; ladder; times), `RESULTS.md` (after the run: headlines in plain words per §11, every number from the logs, predictions98.md scored row by row, what was not run).

**Driver review.** Starscream checks the driver and the two modules against this text and pins them before the head puts the run in force. Nothing else in `package/` may change except, if needed, an `__all__` line in `worlds/__init__.py` (re-pinned).

## 13. Checks made for this protocol (disclosure)

v1 (2026-10-29 01:00–01:25, scratchpad, this worktree's package, `/usr/bin/python3` 3.9.6): one `drawing_gap` per drawing on `_start(0, n, …)` configurations, n = 2..8; ours on `_start(0, 3)` and `_start(0, 5)` under the sector for five windows; one window of a fixed interacting pair (0° and 40°, heights 0.5 and 0.4) under the tent and the sector at max_step 0.005 and 0.02, whose end places were printed (the first cell at height 0.430 under the tent, 0.465 under the sector); one window of a fixed three-cell start under the tent at 0.02; tent and sweep gaps at both quadrature settings. v2 (2026-10-29 from 01:59): five windows of starscream's two meeting pairs (P1 under the tent, P2 under the sweep) at max_step 0.0025, 0.005, 0.01 and 0.02, printing CPU, per-record per-cell place differences between step sizes, per-cell height differences and the pair-centroid differences (numbers in §2.10 and §10.1; RESULTS of #99 will not rely on them); and a count of interacting bounded-confidence starts from the §4.1 key stream alone (§2.9, §4.2). None of these is a run start of §4, none is an estimand, and no threshold was set from a between-drawing number. v3 (2026-10-29): no new runs; the 0.005 figures are starscream's recheck.

## 14. The fin: what a later run would need

A definition chosen among the two blades on record (the depth-capped fin and the ball-capped fin, `records/runs/20261022-pplx-triage/PACKET.md` lines 76–79; the ball-capped one is a sub-rule of the sector), with its cap parameter declared; membership and N-cell volume code in `regions.py` with tests against an independent method; the covered-cell property shown or its failure handled; its gradient timed; its behaviour at contact checked against F3's band; a new version of this protocol with six pairs instead of three. Being bounded per cell, the fin would not reach the floor, so how high cells settle is where it would most likely part from the others.

## 15. The head's notes, acknowledged

1. **compass-47.** (a) "Two cells never push apart" does not discriminate ours from bounded confidence: both say it for an isolated pair. It is check F3 here (§3.3 item 4). (b) The rule that keeps bounded-confidence cells outside the cone is declared in §3.3 with its consequences; no difference between ours and the rival is estimated or reported as a finding about drawings (§1).
2. **skyfire.** (a) The null drift is not neutral for the gap: the reflection at the surface and the gap's curvature move the mean change away from zero while the share of shrinking windows stays near one half. Here the drift is a rival dynamic, **never a baseline**: the chance floor F is two blurs of one world (§7). Its own mean change and sign share are measured under each drawing and reported (S5); the only statistic it is a control for is the sign share. (b) Regression to the mean: no observable, window or world is selected by its starting gap or departure. The bounded-confidence start selection (§4.2) is on whether any pair is within ε at all, a condition for the rule to act; RESULTS reports the selected starts' departure distribution beside the unselected ones' so that any effect of the selection is visible.

## 16. Freezing rules

Frozen at this version: the dynamics and constants, the mapping, the starts, keys and start selection, the counts (as maxima, with the ladder), σ values, draws, the blur and reading rules, the step and quadrature settings and their validations, the observables and thresholds, the estimator, the bootstrap, δ_A, δ_D, the 0.8c rule, the many-look offset and its headline, the 10-cluster minimum, the 90% coverage and imputation rules, the scorer-fault rule, the headline wording, the checks, the order, the caps, the CPU limits and the stop propagation. The step of D1 (0.005) is the head's decision and part of this freeze. A change after the head puts this in force is a new version with a dated reason; outputs under the old version are kept and reported. No unit is dropped except as §5.2 (still and unresolved windows, counted) and §10.3 (INCOMPLETE, counted) say.

## 17. Changes from v1 (2026-10-29; starscream review.md, HOLD; the head's list)

| finding | what v1 had | what v2 does |
|---|---|---|
| 1 (major) F3 stops on meeting pairs | bound 1e-6 rad | §2.10 states the chatter; F3 uses the band b = 2·m/r_min with its justification (§9.1); rises within b are counted and reported; F1's tolerance in windows with counted chatter is 0.6·b, with its reason |
| 2 (major) V1 misses the step error | window 0, two random pairs, 1e-3, max_step 0.02 | ours runs at max_step 0.01 (§3.2, §2.10: on meeting pairs it costs about what 0.02 does and halves the pair-level error); V1 over all five windows on two meeting pairs (same and different heights), a random pair and the reversed law, against max_step 0.0025, per observable, tolerances 0.05 · s_O derived from δ_A at σ = 0.01 (§9.2); per-cell end observables replaced by pair-level ones (§6.1), kept as S8; a "tie" value for M1, M2 at σ = 0; an observable that fails V1 bears no verdict; σ = 0 thresholds set to the validated tolerances. The n = 3 motion stratum is dropped (cost, and the 10-cluster minimum), so no n = 3 start is needed in V1. (v3: the step became 0.005, §17.1) |
| 3 (major) still bounded-confidence worlds; §5.2 contradiction | ε 0.3 "several clusters"; two rules | §2.9 states the counts; D3 strata use interacting starts declared from the keys (§4.2); one rule for still windows (excluded at every σ, counted, outside the unresolved rule) and moving windows primary (§5.2) |
| 4 (major) "agree" reachable | "cannot be reached above zero" | §2.12, §5.1 declare shared draws and their effect; §8.2's paragraph rewritten; the many-look offset μ for M3–M5 with the per-look power reported (§7, §8.1); instead of the reviewer's suggested UNINFORMATIVE label, a per-look AGREE beside an OFFSET drives a headline of its own, "Convention for one look at a time", so that it can neither pass for plain agreement nor be hidden as "nothing is seen" (§8.2, T11); the headline rules are now ordered; §11 sentences for every convention outcome |
| 5 scorer controls | K2 degenerate, no R null, T7 lets a fault become "agree" | N1 (shared keys, catches the same-index fault) and N2 (independent keys, bias and coverage) for both families (§9.3); rule 0 scorer-fault stop (§8.1); T7 revised; T10 added |
| 6 many cells, small clusters | none | 10-cluster minimum for DIFFER or AGREE (§8.1 rule 1); every stratum ≥ 10 clusters (§4.2); N2's shares reported as the family-wise false-alarm rate; T12 |
| 7 §2.6 far limit wrong | "near-surface and far limit" | near the surface only, with the 16 of 224 points (§2.6); §11 wording; predictions PR1, PR2 marked as resting on the near-surface picture |
| 8 reversed reaches the ceiling | M3 under D2 | §2.11; end heights not used under D2; M7 (when cells reach the ceiling) added; V2 covers ceiling configurations |
| 9 V2 coverage and tolerance | n = 3, 5 at 1e-5 | configurations drawn from what is read, near-apex and ceiling cases, tolerance 1e-4 with its justification, a sign check on 200 blurred windows (§9.2) |
| 10 timeouts select evidence | wall timeouts; 10% silent drop | CPU-time limits; imputation both ways, verdict only if unchanged (§10.3) |
| 11 budget leaves out startup; ladder arithmetic | pilot outside the cap; "L1 and L2 to about 49" | pilot and validation inside the two hours (§10.3); estimate recomputed (§10.2), 6 workers; threshold 55 minutes; ladder rebuilt with five steps that never go below 10 clusters, and the expected steps (L1, L2) computed by the formula itself (§10.4) |
| 12 ours-records pooled over the driving drawing | one stratum | six strata ours-records/X, reversed-records/X (§4.2, §6.2) |
| 13 Δgap's sign | undefined | start − end, as `window._raw_change` (§5.2) |
| 14 F6's string | "defined" | status "reading" (§2.4, §9.1) |
| 15 `ours_world` described two ways | "loop" and "thin wrapper" | one description with the conversion named (§3.2, §12) |
| 16 stream details | unspecified | `gauss`, the shuffle key's dynamic names, the bootstrap key strings, the percentile indices, shuffled records are reorderings of the same blurred records (§3.2, §7) |
| 17 J2's job count | 540 | 360 (§10.2) |
| 18 F3 under D3; opposed-cells selftest | all n; tested | n = 2 only; the tie rule never applies with ε < 1 and is not tested (§3.3) |
| 19 Lean `attraction`'s hypotheses | "same height and distance" | any two cells; only the turned cell keeps its height and distance (§2.6) |
| 20 N_req wording | "cases a real test would need" | N_guide, "a rough size guide for a later run of this kind" (§7, §11) |
| 21 §11 | "[M3]" placeholder; no STOPPED/INCOMPLETE; no "your call" | plain names required; sentences for STOPPED, INCOMPLETE and every convention form; "whether a convention is acceptable is your call" (§11) |
| 22 R3's comparison | implied L3 order | declared choice of ours (§2.5); R3 on disjoint world pairs for a tractable bootstrap (§6.2, §7) |
| head: PC4 | a prediction | moved to §2.3 (fixed by the keys); dropped from the predictions |
| head: PR6 | unscoreable | given a number (predictions98.md) |
| head: n = 8 | in v1 | replaced by n = 6 (§4.2) for cost under the 10-cluster minimum; n = 8 readings are named for a later run |

### 17.1 Changes from v2 (2026-10-29; starscream's recheck of v2, pass with changes; the head's decision on R2)

| finding | what v2 had | what v3 does |
|---|---|---|
| R1 the many-look offset cancels the blur | μ from cross-draws of shared noise (exactly the noise-free difference for M3) | μ from 20 independent draws per drawing, keys ending "\|mlook\|{X}", so its interval carries the blur; N_looks, the number of looks a pooled test would need, in the record and in §11's sentence (§7, §8.1, §11) |
| R2 V1 strips M1–M4 at step 0.01 | max_step 0.01 | **[head's judgement]** D1 at max_step 0.005, where height, departure and bearing pass on all six pair-by-drawing combinations (§2.10, §3.2); M1, M2 not tested on the symmetric pair P1, where chatter decides them at any step, and a reference near-tie passes either value (§9.2); J1 about 140 CPU-minutes; ladder threshold 70 minutes with a sixth step (M ours to 16 starts before the reversed law is dropped); expected cuts L1, L2; revised total about 358 CPU-minutes (6.0 core-hours), about 73 minutes of wall from the pilot's start, inside the two-hour cap (§10.2, §10.4); CPU limit of an ours job 1,200 s; the nulls moved up to run right after J2 (§10.3) |
| R3 F3 tests a rise's size | FAIL if one rise > b | FAIL if the separation rises and ends above b (D2 mirrored); `bound_exhausted` reported in F3's table (§9.1) |
| R4 capped cells block a reading convention | headline rule 2 counted every cell | cells capped for fewer than 10 clusters (R3 in reversed-records/X and at n = 6) leave headline rules 2–5 and are reported beside the headline; the "every headline is live" sentence now true for both families (§8.2) |
| m1 F1's 0.6 per radian | "the largest pull at contact on record" | 1.5 per radian, covering the measured 0.69 (sweep, in the start box) and 1.43 (outside it), with the reason (§9.1) |
| m2 PC2 guaranteed by V1's worlds | — | scored on the run's own worlds only (predictions98.md) |
| m3 PM14 a likely miss at 0.01 | — | PM14 restated for step 0.005 (predictions98.md) |

No new numerics were run for v3; the figures for step 0.005 are starscream's (review.md, "Recheck of v2").

## 18. The head's rulings on the build findings (2026-10-29; v3 → v3.1; each [head's judgement])

Ratchet's build (RESULTS.md "Findings for the head", commit e4bb694) raised four decisions the frozen text leaves open or gets wrong, and one text slip. The head rules as follows. Every ruling is marked [head's judgement] under Will's standing word of 2026-10-27 ("feel free to use your judgement on things, just note when you do"); none adopts a claim. Ratchet patches the driver and modules to v3.1 before starscream's driver review (§12); starscream checks the code against this text as amended here.

1. **V1 passes per observable and per dynamic** (amends §9.2 "An observable passes if it does so on every pair and drawing where it is defined"). An M observable bears a verdict under D1 (ours) if it passes on P1–P3 under every drawing at step 0.005, and under D2 (reversed) if it passes on P4 under every drawing at step 0.02. The two lists are written to `pins.txt` separately (`V1-BEARING D1 …`, `V1-BEARING D2 …`). Reason: V1 validates an integrator at the step that dynamic runs at; a miss of the reversed law's integrator says nothing about ours, and the literal reading would throw away the evidence the run exists for (ours under three drawings) on account of the rival's step. A V1 job that is incomplete or hits the step limit still counts as missing for the dynamic it belongs to.

2. **J0's CPU limit for the P4 reference jobs is 2,400 CPU-s** (amends §10.3 "J0 validation jobs 1,200" for the three P4-at-0.0025 jobs only; every other J0 job keeps 1,200). The reference step stays 0.0025. If a P4 reference job is still killed, the D2 observables it would validate are "not validated at this step" under that drawing and the D2 motion stratum bears no verdict under it; the run is not stopped. Reason: the dry run's P4 under the tent took 772 CPU-s and under the sweep was killed at 1,200; doubling the limit is the cheapest change that gives the reversed law its validation, and the loss if it still fails falls on the rival stratum, not on ours.

3. **The ladder's J0 term is 120 CPU-minutes, and every pilot mean is floored at §10.2's frozen figure** (amends §10.4). J0 enters the formula at 120 CPU-min (the dry run's P4 costs plus §10.1's P1–P3 figures at 0.005 and 0.0025 under all three drawings give about 113 for V1 alone), not §10.2's 55; J6 and J7 stay at 5 and 25. For each cost kind the ladder uses the larger of the pilot's mean CPU and §10.2's per-job figure. Reason: the dry pilot's ours worlds landed at once (0.1 CPU-s each) while the real ours jobs cost 183–325 CPU-s, so an unfloored pilot can only under-project; a floor only ever cuts more, which is the conservative side of a frozen cap ("counts are never raised"). If the projection then exceeds 70 minutes after L6, §10.4's last sentence holds: the run does not start and the protocol returns to the head.

4. **The numerical build readings in RESULTS.md ("Build readings") are accepted as written** and are part of v3.1 for starscream to pin: M5's r̄ as the mean of the two cells' axis distances; M1 and M2 as Euclidean displacement in (x, y, h) with an exact tie to c1; V2's blur key, near-apex pairs, ceiling configurations and 200 sign windows as listed; R3's pairing order F1 keys then F2 keys; C1 applied to D1 and D2 separately at σ = 0 on moving and resolved windows. Starscream may reject any one of them with a reason; a rejection returns it to the head, not to ratchet.

5. **Erratum to §2.9** (text only, no change of rule): "40 of 60 with n = 3" pools the F1 and F2 streams (30 + 30); on F1 alone it is 34 of 60. The interacting-start restriction of §4.2 is computed from the keys and is unaffected.

Finding 4 of RESULTS (C1 is decided by the keys when every window moves; the real plan's shares are 0.517 and 0.44, inside the band) needs no ruling: C1 stays as the frozen reader check it is, and RESULTS after the run reports the measured shares beside the key shares.

The v3 in-force line at the top of this document stands, with "v3" read as "v3.1" for the build: IN FORCE for the build; the run in force only after starscream's driver review and the head's `IN-FORCE` line in `pins.txt`.

6. **The budget is raised to three hours of wall for the whole run; the ladder's threshold becomes 105 minutes; the caps scale** (v3.1 → v3.2; amends the budget sentence of §0/§10.3 "at most two hours", §10.3's caps and §10.4's threshold; the budget's owner is the head, and §10.3 says exceeding it "needs the head's word and a new version": this is both). Caps from the start of P: no job starts after **150 min**; at **165 min** running jobs are killed; J7 must end by **180 min**, with the same overrun rule as before. The ladder's steps, their order, the 10-cluster floor and "counts are never raised" are unchanged; only the threshold moves from 70 to 105 minutes, which keeps the frozen reasoning (the run ends inside the cap under about one and a half times the measured load: 105 + 12 for the pilot, times 1.5, is under 180). Reason: with ruling 3's accounting, §10.2's own figures project 88.3 minutes before any cut and every step applies, L6 included (ratchet, RESULTS "v3.1 patch"), so the frozen ladder would drop the reversed law, the rival the loop was designed around, and with the dry run's measured ours costs the run would not start at all. That outcome is an artefact of a cap the head set, not of the science; a longer sitting on a machine that is idle at night is cheaper than a second protocol cycle. The expected cuts on §10.2's figures are now none; on the dry run's measured ours costs about 96 minutes are projected, still under 105, so none; the real pilot decides, as before. Ratchet changes only the three cap constants and the threshold; nothing else in the driver moves.

   *Correction to ruling 6's expectation (the head, after ratchet's v3.2 patch):* with ours at the dry run's measured J1 costs the ladder's own formula gives 112.1 minutes before any cut, not "about 96"; L1–L3 then apply (108.7, 105.7, 103.5) and the run starts with ours at 24 starts, the reversed law kept, and the n = 6 strata dropped. On §10.2's figures (88.3) and on the dry pilot's floored means (94.7) no step applies. The threshold and caps stand; the real pilot decides.

7. **Rulings after the driver review (starscream at e2440b0, review.md "Driver review (#99, §12)"; v3.2 unchanged in its rules).** (a) **B1 upheld; the build reading rejected.** "Capped" for headline rules 2–5 is decided from the planned clusters after the ladder, never from the survivors; a cell that is INCOMPLETE for lost starts always counts toward "Not settled" (§8.2 sets aside only the cells capped by design; §8.3 T4). The software reading "rule 1's cluster count counts only clusters with at least one unit" is rejected in its headline use. (b) **M1 noted, no change:** J0's slowest job (a P4 reference at up to 2,400 CPU-s) is a barrier the ladder's parallel formula does not see, so the real run may end up to about 17 minutes later than projected; it still fits under the 150-minute start cap at measured load, and a cut would fall on J4 and J5. (c) **m6, erratum to §2.9:** "1 of 60" at ε = 0.7, n = 3 is also a pooled count; F1 alone gives 0. (d) m1–m5 go to ratchet as fixes (labels and messages to v3.2; a NEW pin must be 12 characters; F7 either made falsifiable or reported as "holds by construction"; `pilot` alone must not leave a state that blocks `run`; the draft plain-words sentences completed from the frozen wording). Starscream rechecks the diff and writes `pins.txt`; the head then adds `IN-FORCE`.
