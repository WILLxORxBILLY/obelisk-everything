# Scope: can the drawing be identified from motion? (tracker #22)

```text
owner: quintus-prime (worker session, worktree identifiability-scope-320b4c)   reviewer: starscream
branch: claude/identifiability-scope-320b4c   base: main e482549
status: a scope document. Nothing run beyond the seconds-long checks in check.py (output
  check-output.txt, 12.5 s). Nothing adopted. The drawing stays unselected (Will's decision,
  tracker #8); the motion is the declared synthetic law of W-030, ours, for test worlds only.
not this: the frozen protocol for testing the law itself (records/runs/20261024-flow-protocol/,
  another session). This scope asks only whether the law, taken as given, lets the drawing be read
  off the motion it produces.
```

## 1. The question

**In plain words.** If cells really moved by our declared rule, so that each cell always slides the way that shrinks its drawn region fastest, would the tent, the sector and the sweep make cells move differently enough that, by watching the cells move, someone who did not know which drawing was in force could tell?

**Formally.** Fix the declared law of W-030 (velocity = −speed × ∇gap_X; speed law `gradient`, the package default for testing; activation ignored; floor and cone as declared boundaries; `obelisk.flow` at main e482549). A world draws starting places from a declared distribution identical for every X, runs the law with X ∈ {tent, sector, sweep}, and emits records at moments 0, Δt, 2Δt, … (default Δt = 0.25). The observer sees one of the tiers

- **P** (places): every cell's (x, y, h) at each record, with declared observation noise σ;
- **G** (gaps): the three drawings' raw gaps at each record (`rules[*].start_gap`, `end_gap`), with declared noise, no places;
- **R** (readings): only the per-window State Law results and the route book, renormalized by a drawing-neutral scale (§3.4).

Estimand: the error rate of the best decision rule X̂ as a function of σ, the number of informative windows n, and the tier, and the smallest n at which the error is below 5% (three-way). Secondary: the same with the time scale free (only the direction and the end of each path are used, not how fast it went).

**Why the estimand has to be stated this way.** With no observation noise the question answers itself from the equations: the law is deterministic, the starting place is recorded, and the three drawings give the same cell three different next places (§2). One window of one lone cell, in which the cell neither lands nor reaches the floor, identifies the drawing exactly, up to the software's own error (about 1e-5 in place); windows that end on the surface or the floor can carry almost nothing (check §B: sector and sweep ends from (1.9, 0.1) are 9e-5 apart, tent and sweep from (0.15, 0.9) 3e-4).

**Noise model (declared).** Independent Gaussian noise, the same σ on each coordinate of each cell's place at each record. Consecutive windows share a record (the end of window k is the start of window k + 1), so a world's windows are not independent; the exact likelihood is over the whole sequence of noisy records with the true start unobserved. Design A (§3.1) uses a declared approximation to it. So "can X be recovered" is not an experiment; "at what noise and from how many windows" is.

## 2. The information argument, before any learning

All numbers are the software's (`obelisk.flow`, `obelisk.regions` at e482549): from `records/runs/20261023-flow-tent-default/RESULTS.md` §4 unless marked **[check]**, which means recomputed here by `check.py` in seconds (25 lone-cell starts: heights 0.1, 0.3, 0.5, 0.7, 0.9 × distances outside the surface 0.05, 0.2, 0.5, 1, 2).

### 2.1 Where the drawings differ, observable by observable

**(a) A lone cell's direction at the start** (time free; independent of the speed law, since both declared speed laws scale the same gradient). **[check §A]** Measured as degrees below "straight inward" in the side view (45° = straight at the surface; larger = more downward): the sweep is the most downward at all 25 starts; the tent sits between 45.5° and 56.7°; the sector ranges from 29° (high starts at small to middle distance, (0.30, 0.9) and (0.80, 0.7): it heads in, not down; at far high starts it heads down, 58.7° at (2.10, 0.9)) to 72° (low, far starts). Typical gaps are 5–25°. The smallest pairwise gaps over the 25 starts: tent–sector 1.92°, tent–sweep 0.95°, sector–sweep 0.35°; tent–sweep and sector–sweep at starts just outside the surface or near the floor, where every drawing heads almost straight at the surface; tent–sector at (2.10, 0.90), where the sector's direction crosses the tent's.

**(b) Where a lone cell is one record later** (Δt = 0.25, clock known, gradient speed). **[check §B, §C]** In 19 of the 25 starts no drawing lands or reaches the floor within the window ("informative"); 6 starts land or hit the floor under some drawing, after which the end places coincide and carry little or nothing. Over the 19 informative windows, distance between the end places predicted under two drawings (units: the cone's height = 1):

| pair | smallest | median | largest |
|---|---:|---:|---:|
| tent–sector | 0.0028 | 0.064 | 0.226 |
| tent–sweep | 0.0018 | 0.091 | 0.388 |
| sector–sweep | 0.0031 | 0.082 | 0.268 |

Most of this is speed, not direction: the sector's pull near the apex is about 9–150× weaker than the tent's and the sweep's (at (0.15, 0.9): tent 0.375, sector 0.0069, sweep 1.035, so 54× and 150×; at (0.35, 0.7): 9× and 20×), so the drawings separate by how fast cells go as much as by which way. The landing time from (0.8, 0.8) is tent 1.326, sector 4.970, sweep 0.671 (RESULTS §4).

**(c) The same, clock free** (only the direction of the displacement within the window). **[check §C]** Median direction gaps 10.6° (tent–sector), 7.0° (tent–sweep), 12.5° (sector–sweep); smallest 1.31°, 0.51°, 1.02°.

**(d) Where a lone cell lands** (time free, speed-law free; one number per cell, available only once it lands). RESULTS §4 table: large near the apex and at mid-distance, e.g. start (1.0, 0.9): tent 0.403, sector 0.552, sweep 0.348; start (1.5, 0.9): 0.124 / 0.353 / 0.001. Tiny low and close: start (0.6, 0.5): 0.449 / 0.452 / 0.448; start (1.0, 0.1): 0.050 / 0.051 / 0.049. Every start at distance 2 or more, every start at 1.5 with height ≤ 0.3 under all three, and at 1.5 with height 0.5 under tent and sweep (the sector lands at 0.056), lands on the floor's rim: no information there. Five windows (t ≤ 1.25) are too short for this version: the sector cell from (0.8, 0.8) lands only at t = 4.97, and "not yet landed" is itself speed-law-dependent; the landing-height-only version runs each world to landing (or to a declared horizon, at least 10). The order sector above tent above sweep holds in every finite cell.

**(e) Two cells drifting around the axis** (RESULTS §4). From height 0.6, distance 2, 60° apart, the final separations are tent 53.60°, sector 55.34°, sweep 55.70°: the tent differs from the others by 1.7–2.1°, the sector from the sweep by 0.36°. At that start the sector's and the sweep's around-the-axis pulls are identical from 60° outward (RESULTS §4, observation (i)), so this observable separates sector from sweep only through their different inward motion, by 0.36°. It is also the most expensive (§5).

**(f) The direction-wise reach split.** Computed from places *and a hypothesised drawing*; it is a function of tier-P data and so carries no information about X beyond what the places carry (data processing). It may be a convenient feature; it cannot be a better separator than (b).

**Ranking for lone cells: (b) > (a)/(c) > (d) > (e); (f) adds nothing.**

### 2.2 Is the difference within the measurement's own noise?

The synthetic world has no measurement noise. The software's numerical error is about 1e-5 in place (landing heights converge to 5 digits between steps 0.005 and 0.001; N-cell tent gap error ≤ 2e-5; RESULTS §4, §6). The smallest informative separation found, 0.0018, is 180 times that. **So at the software's own precision the three drawings are distinguishable for lone cells at every informative start tested, from a single window. That is a property of the equations, not an experimental finding.**

Any real question needs a *declared* observation noise σ on places (or on gaps). For a two-way decision between two known end places with isotropic Gaussian noise σ on the end place only, one window errs with probability Φ(−Δ/2σ); n independent windows with separation Δ err with Φ(−√n Δ/2σ). Noise on the start place too roughly doubles the variance, so as a planning figure n ≥ 2 (3.29 σ / Δ)² for 5% error **per pair**. For a three-way 5% bound (at most the sum over the two wrong drawings), use 2 × 1.96 = 3.92 in place of 3.29, which makes n larger by a factor of 1.42. Per pair, with the median Δ of the closest pair (tent–sector, 0.064):

| declared σ (cone height = 1) | windows needed, median start | windows needed, worst informative start (Δ = 0.0018) |
|---:|---:|---:|
| 0.001 | 1 | 7 |
| 0.01 | 1 | about 670 |
| 0.05 | about 14 | about 16,700 |
| 0.1 | about 53 | about 67,000 |

n counts independent windows with the same Δ. Windows of one world share records and are not independent, and later windows have smaller Δ (cells slow near the surface, and land: the sweep from (0.8, 0.8) lands at t = 0.67, inside the five-window horizon); at the worst start the n windows must come from n separate worlds started there. These are planning numbers from a linear, isotropic approximation; design A (§3.1) replaces them with a plug-in likelihood (noisy start taken as exact; windows of a world treated as independent), itself an approximation. They say: away from the surface and the floor, identification is easy up to noise of a few per cent of the cone's height; close to the surface or the floor it is hard at any noise worth calling realistic. Which starts the data contain therefore matters more than how many worlds there are.

**Tier G.** For a lone cell, the three gaps at one record fix its place locally: the 3 × 2 matrix of their derivatives in (r, h) has rank 2 at all 25 starts **[check §D]**, smallest singular value 0.0051 at (0.35, 0.7), median 0.125. So tier G carries the same information as tier P, with noise on gaps amplified into place noise by 1/0.125 ≈ 8 at a typical start and up to about 200 near the surface. Whether the map is globally one-to-one was not checked.

**Tier R** throws away the gaps' levels and keeps changes and signs; no argument here says how much survives. That is what a learned classifier is for (§3.2); design A on tier P is a reference for it only when its features are computed from the same noisy places (§3.2 Baselines).

## 3. Candidate designs, cheapest first

### 3.1 Design A: likelihood test on lone cells, no training

- **Data.** Lone-cell worlds (`generate_flow_world(n_cells=1)`), paired: the same seed run under each of the three drawings, so starts are identical across classes. Starts from the world's default ranges (height 0.4–0.85, axis distance 0.6–1.6) and, as a second stratum, the 25-start grid of `check.py`. Five windows per world, Δt = 0.25.
- **Noise.** Gaussian on every recorded place, σ ∈ {0.001, 0.003, 0.01, 0.03, 0.05, 0.1}, added after simulation (the simulation is reused for every σ and every noise draw).
- **Test.** A plug-in likelihood: for each window, the likelihood of the observed end place under each X, running the law forward from the noisy start as if it were exact (three short runs of a lone cell). Decide by the largest summed log-likelihood over the windows a world provides, treating them as independent (they are not: §1 noise model). This is a declared approximation to the exact likelihood, and it is not optimal; its bias is part of what the run reports. Also report the clock-free version (direction of each displacement only) and the landing-height-only version (one number per landed cell, on worlds run to landing, §2.1(d)).
- **Speed-law arm.** Generate under one declared speed law (gradient) and test under the other (gradient × departure), and the clock-free version under both, so that how much of the separation rests on the speed law is measured, not only asked about (§6 question 3).
- **Output.** Confusion matrices per σ, per stratum (informative / landed or floor), per pair; n for 5% error. Predicted before running (§2.2 planning formula on the default starts, window 0; the review's 200-seed computation, review.md R4): three-way error below 1% at σ ≤ 0.003 from one window; about 2–3% at σ = 0.01 from one window, falling with more windows; dominated by the tent–sector pair. The default ranges include starts near the surface (departure clamped to at least 0.05 by the world's start rule; smallest in seeds 0–199 is 0.081). Stop rule: if the measured one-window error at σ = 0.01 or σ = 0.003 is outside a factor of 2 of the planning figure, the run stops for review (the software, the approximation or the argument is wrong).
- **Cost.** Generation is milliseconds per lone-cell world; reading through `read_flow_world` is 0.13–0.56 s per world (measured by the review, not by check.py) and is not needed for tier P. A forward window costs about 1 ms under tent and sweep, and under the sector within distance √2 of the top point; 0.3–1 s under the sector beyond it (quadrature fallback in `gap_one_cell`); about 30% of default-range starts are beyond. So design A's cost is set by the sector's far starts: 600 worlds × 5 windows × 3 hypotheses × 6 σ × 20 noise draws ≈ 1.1 × 10⁶ forward runs would be about 14 h of sector work. The protocol must fix the likelihood method (for example an (r, h) grid cache of the sector's flow map beyond √2, linearisation away from landing and floor contact, or fewer noise draws) with a measured per-run time before any wall-time figure is used; the run stays inside the cap of §5.
- **Order.** Design A runs only after the separate flow protocol's law-side criteria (its landing-map and step-adequacy checks) have passed, so that a failure here is not a re-test of the software's law.

### 3.2 Design B: a learned classifier on windowed readings

Purpose: tiers G and R, where no closed likelihood is at hand. On tier P a classifier is not needed; design A is a strong but not optimal reference (it ignores start noise and the shared records between windows).

- **Features.** Tier G: the three raw gaps at each record and their window changes. Tier R: per window and drawing, the gap change divided by a **drawing-neutral** scale (a declared constant, or the mean of the three start gaps), its sign, the interior share's change, and the route book's booleans (drew in, fell, nearer to A, …). Never the raw State Law objects (§3.4).
- **Data.** 2,000 seeds × 3 drawings × 1 cell × 5 windows = 6,000 lone-cell worlds, 30,000 windows. Noise on places as in design A, σ ∈ {0.01, 0.05}; then every feature is computed by re-reading the *noisy* configurations (`read_drawings_window` on the noisy records, drawing-neutral scale), never by adding noise to the noise-free reader output (§3.4 items 8, 9). Cost: reading is 0.13–0.56 s per world, so 6,000 worlds × 2 σ ≈ 30–110 min; with the 2-hour cap this means fewer seeds (1,000) or one σ unless the measured time allows.
- **Split.** By world seed, 1,600 / 400; each seed's three paired worlds go together, so a test start was never seen in training under any drawing. Hyperparameters on a seed-split slice of the training set only.
- **Model.** Multinomial logistic regression and a small hand-written gradient-boosted tree or k-nearest-neighbours, in numpy (no scikit-learn in the venv, no installs).
- **Baselines and controls.** Chance, 1/3. A **first-record-only** classifier (features of record 0 alone): with paired starts it must sit at chance; anything above chance is a non-motion route to the label (catches record-0 routes only). A **swapped-metadata control**: re-read each world with the metadata the generator would have produced under a different drawing (scale, planted sign); predictions must follow the drawing that produced the motion, not the metadata. Design A on tier P is a **reference** only when the classifier's features are computed from the same noisy places; then a classifier that beats design A by more than its sampling error is investigated for leakage, not presumed leaking, since design A is approximate. With noise placed directly on gaps there is no ceiling from design A, and none is claimed.
- **Cost.** See Data; minutes for training.

### 3.3 Design C (deferred): interacting cells

Two or three cells whose regions overlap, observable (e). Only this design tests whether interaction adds information; on the numbers in §2.1(e) it adds little, and sector and sweep are not separable by it at the start tested. Cost: a three-cell world took 93–201 s for five records (RESULTS §1 F3, §4 report K); 100 worlds per drawing ≈ 8–17 h. Over the cap in §5; scope again only if Will wants it.

### 3.4 Leakage routes (checked in the code at e482549)

1. **The world tells you.** `read_flow_world` adds `driving_drawing` and `planted_sign` (non-null only for the driving drawing) to every window. Strip both.
2. **The scale is the driving drawing's own gap.** `generate_flow_world` declares `scale` as the driving drawing's gap at the first record, and every State Law payload carries it (`normalization.scale`). So start_gap_X / scale = 1 exactly, in window 0, for the driving X only, and every normalized reading is divided by the driver's gap. A classifier given the State Law results reads the drawing off the normalization, not the motion. Fix: supply a drawing-neutral `scale` explicitly (the function accepts one) and never feed the State Law objects; the first-record-only baseline (§3.2) is the canary for this route.
3. **The planted sign.** Under the driving drawing the gap never rises (it cannot, by construction); RESULTS report K found the other two also falling in every window of its one world. Any feature that is "does this drawing's gap fall in every window" is weak in practice but is still built from the law's construction; report its accuracy alone as a diagnostic.
4. **Start distributions.** If worlds for different drawings were generated with different seeds, ranges or numbers of records, the start places or the record count separate the classes. Paired seeds and identical settings except `drawing` remove this; the first-record baseline checks it.
5. **Landing and floor status.** How many cells have landed by record k differs by drawing (the sector is slower). That is genuine motion information, but it depends on the declared speed law; report it separately so that the speed law's contribution is visible.
6. **Seed reuse across train and test.** Split by seed, paired worlds together.
7. **Status strings and labels.** The `status` strings differ between tent ("the default selection for testing") and the others, but by drawing name, not by which drawing drives: harmless, but drop all strings.
8. **Noise bypass.** `route_detail` (per-cell `d_departure`, `d_height`, `d_distance`, `d_tan_tilt`, `d_azimuth`) and `interior_share` are exact functions of the places handed to the reader. Tier R and tier G features are computed only by re-reading *noisy* configurations (noise on places, then `read_drawings_window` on the noisy records with a drawing-neutral scale), never from the noise-free `read_flow_world` output with noise added afterwards. Features come from a whitelist function of the noisy configurations; no field of `read_flow_world`'s output dict is passed through.
9. **The world object.** Use only `world.configurations` at the record moments (plus declared noise). Never `world.trajectory` (its step times and row count encode the driver's pull: 124 / 125 / 169 rows under tent / sector / sweep for seed 1), `world.landed` (sub-record landing times), `world.setting`, `world.scale` or `world.driving_gaps()`.

## 4. "L2 as speed", or activation in the speed: an assumption to put to Will, not part of the base design

**The assumption, in plain words.** A cell's activation (or the window's L2) would set how fast it moves: a more active cell slides faster along the same route, a less active one more slowly. It is not in the law Will agreed to; W-030 keeps activation out unless Will says otherwise, and the standing fact is that activation's relation to shape is unspecified.

**What would change if Will accepted it.**
- A lone cell's route would not change, only its timing. The clock-known separations of §2.1(b) would then be confounded with activation: the sector's slower pull would look like low activation. Unless activation is observed, identification would fall back on the clock-free observables (a), (c), (d), which are weaker.
- Two interacting cells with different activations would follow different routes from the equal-activation case, so design C's predictions would change.
- The old L2-recovery question (tracker #12) would become testable: does the speed of approach recover the declared activation? But it is entangled with this one: speed depends on the drawing as strongly as on activation (§2.1(b)), so activation can be recovered from speed only with the drawing known, and the drawing from speed only with activation known. One study would have to treat both as unknowns.
- L2 as currently built is a supplied number per window, independent of everything else (D5 open, tracker #9). Under the base design it carries no information about the drawing, so it is not a feature.

The base design (A, B) keeps activation ignored, as W-030 says.

## 5. Data, scale and budget

| design | worlds | cells per world | windows | wall time (one process, this laptop) |
|---|---|---|---|---|
| A | 600 (200 seeds × 3), plus the 25-start grid × 3 | 1 | 5 (landing-height version: to landing) | not yet costed: set by the sector's far starts and the likelihood method (§3.1); bounded by the protocol's measured figure |
| B | up to 6,000 (2,000 seeds × 3) | 1 | 5 | 30–110 min reading + minutes training; fewer seeds if over the cap |
| C | deferred | 2–3 | 5 | 8–17 h for 100 per drawing: over the cap |

**Hard cap: 2 hours of wall time for A and B together.** Order: A first; B only after A has run and passed its prediction; if A shows that tier P separates the drawings at every σ of interest, B on tier G is run only as a check of the leakage canaries and B's tier-R run is what remains informative. A timeout or a failed prediction in A stops B. No parallel jobs, no new packages, no GPU.

**What a success would be.** A success here is a simulation success: the declared law, run by our software, produces motions from which the drawing can (or cannot) be recovered at a stated noise. It is not evidence about any real system, and it does not choose a drawing: the identification is only as good as the law, which is ours and is not claimed to describe anything. To turn this into the "route to the drawing that is not taste", real data placed by a reader over time would be needed, and the law would have to be right for those data; neither exists. Nothing in this scope would be evidence about real systems.

## 6. Decision points for Will, in plain words

1. **Is this worth running at all?** The arithmetic already says that in our test worlds, with exact positions, one look at one cell moving tells the three drawings apart. The run would only say how much blur in the positions the answer survives, and how many cells you would need to watch. Do you want that measured (at most two hours of computer time), or is the arithmetic enough for now?
2. **How blurry may the positions be before you would no longer trust the answer?** A hundredth of the cone's height, a twentieth, a tenth? With a hundredth, a handful of looks at cells moving tells the drawings apart; with a tenth it takes dozens, and cells that start close to the cone's surface or the floor may never be told apart.
3. **May the test use how fast cells move, or only which way they go?** Much of the difference is speed: under the sector a cell near the top point creeps, under the sweep it rushes. Speed depends on the rule for how fast cells move, which you have left as our declared choice. If the answer should not depend on that choice, the test uses only the routes and where cells land, and it gets harder.
4. **Should a cell's activation set its speed?** If yes, a busy cell would slide faster along the same route. That would make the "how fast" evidence above unusable unless we can also see each cell's activation, and it would change how neighbouring cells pull on each other. Right now activation does not move cells, as you agreed.
5. **Do you want neighbouring cells tested too?** Two cells pulling on each other around the axis barely tell the drawings apart (under one or two degrees of difference), and the sector and the sweep pull exactly alike at the one start we tried. Testing it properly would take most of a day of computer time.

## 7. Out of scope

- Testing whether the law itself holds, or freezing its predictions (the other session's protocol).
- Choosing the drawing (Will's, tracker #8); the fin family (no software for it).
- Any real data, real systems or the ratification reader's placements.
- Activation or L2 in the motion (§4), except as a question to Will.
- Three or more interacting cells, and two-cell runs under the sweep beyond RESULTS (design C, deferred).
- Building anything: no package changes, no new worlds code. The only file that runs is `check.py`.
- The near-surface conditioning of tier G beyond the local rank check (whether the gaps-to-place map is one-to-one globally).

## Review and errata

Reviewed by starscream 2026-10-24 (`review.md`): **pass with changes**, six required (R1–R6), six advisory (A1–A6). All applied by the owner:

- R1: design A renamed a plug-in likelihood, not exact and not optimal; the noise model declared in §1; design A is a reference for the classifier only on the same noisy places, never a ceiling for noise on gaps (§2.2, §3.1, §3.2).
- R2: leakage items 8 (noise bypass through the route book and the interior share) and 9 (the world object: trajectory step times, landing times, setting, scale) added; features only from re-read noisy configurations through a whitelist; swapped-metadata control added (§3.2, §3.4).
- R3: design A's cost restated from the review's timings (sector quadrature beyond √2 of the top point dominates; the 1.1 × 10⁶-run plan would be about 14 h); the unsupported "[check]" tag removed; §5 and the question to Will no longer quote 15 or 30 minutes.
- R4: design A's frozen prediction recalibrated to the planning formula on the default starts (below 1% at σ ≤ 0.003; about 2–3% at σ = 0.01, one window); stop rule tied to a factor of 2 around it.
- R5: the planning table states that it counts independent windows; "(not reachable)" replaced by about 16,700 and 67,000.
- R6: §1 qualified to windows without landing or floor contact; §2.1(a) locations of the sector's 29° and the tent–sector minimum; §2.1(b) 9–150×; §2.1(d) floor-rim sentence; §3.1 start clamp (departure ≥ 0.05).
- A1 table labelled per pair, with the three-way factor; A2 speed-law swap arm in design A; A3 §2.1(e) wording; A4 landing-height version run to landing; A5 new question 2 to Will on acceptable blur; A6 design A waits for the flow protocol's law-side criteria.

## Reproduce

```bash
python3 -u records/runs/20261024-identifiability-scope/check.py   # about 12 s, standard library only
```
