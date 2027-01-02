# Results: the product reply: silence at every gain, and the least start that lights (tracker #187)

Agent-written 2026-11-12 by alpha-trion (Claude Code subagent for the session `e13cf057`). Brief: `records/runs/20261112-product-reply/brief.md`. Reviewer: starscream (not yet run). Nothing here is adopted. **The reply studied here is in no record. It is an encoding whose consequences are stated; it is not the cone's law, and it is not compared with the summed reply.** Nothing is read as, or measures, activation; no meaning is proposed for any held item.

Deliverables: `theory/proofs/lean/Obelisk/ProductReply.lean` (new, outside the core build, header "ADDED candidate encoding, adopts nothing"), `theory/proofs/lean/check/ProductReplyAxioms.lean` (new), and in this folder `build.log` and `axioms.log`. No existing file was edited; nothing was committed.

## The picture first

Take the lattice of places with eight cells along the surface. Before: a faint even sending, every place at level 0.01. Each place's down patch totals at most 8 × 0.01 and its across patch at most 8 × 0.01, and the place hears c times the product, at most c × 64 × 0.0001. With G = c × 64 = 10 that is 0.064 × 0.01: the pattern comes back sixteen times fainter, then about four thousand times fainter, and is gone. That happens at every gain: however large G is, a start below 1/G everywhere dies, and dies faster each round (the faintness is squared each time). After: start instead with the corner block, the places whose down cell is in the top four and whose across cell is in the bottom four (sixteen places), at level x, and nothing elsewhere. Each of those places hears c × (4x) × (4x) = (G/4) x², and with the answer b/(b + 1) that is at least x as soon as x = 8/G and G ≥ 16. So the block is returned at least as strong as it went out, every start that covers it stays lit, and the cone has a lit resting state above it. The shape that survives is not level: the first reply to an even pattern at the place (i, j) is proportional to (i + 1)(n − j), largest at the far corner (n² there) and smallest at the two ends of the surface (n there). So under this reply there is no even resting state to reduce to; silence is a resting state at every gain, a lit one exists once G is large, and the least even start that lights lies between 1/G and 8/G.

## Setting and the class of answers (exactly what Lean uses)

- Places: `ConeSwitch.Place n`, pairs (i, j) of cells with j ≤ i (i the down cell, j the across cell), every place one unit. The hand-off brief's (ac, dn) is (j + 1, i + 1), N = n. Readings: `LandingKernel.dnL i` (sum over places with down cell i) and `LandingKernel.acL j` (sum over places with across cell j).
- The map, `reply a c`: Φ(e)(i, j) = g(c · Dn(e)(i) · Ac(e)(j)). In Lean the readings are taken of the positive part of the pattern (`pos e`), so that the map preserves order on every pattern, as the box theorems of `WholeSystem` require; on non-negative patterns this is exactly the brief's map (`reply_of_nonneg`). All of the brief's statements concern non-negative patterns.
- c: `cOf gain share = gain × share² / 4`; every theorem takes c directly, with the hypothesis c ≥ 0 where needed. G = c n².
- **The class of answers** (`Ans`): a function g with a ceiling `top`, such that g is non-decreasing on all reals, g(0) = 0, g(x) ≤ x for every x ≥ 0, and g(x) ≤ top for every x. (Then g ≥ 0 on x ≥ 0 and top ≥ 0: `Ans.nonneg`, `Ans.top_nonneg`.)
- Instances proved: `answerOne` (g = `CoupledMemory.answer 1`, that is b/(b + 1) for b ≥ 0 and 0 below; ceiling 1), strictly increasing on x ≥ 0 (`answerOne_strictMonoOn`) and continuous (`answerOne_continuous`); `clip M` (g(x) = min(x, M), M ≥ 0, ceiling M). **tanh is in the class mathematically but is not proved an instance here** (the pinned Mathlib has `Real.tanh_lt_one` but I did not find its monotonicity or `tanh x ≤ x`); the brief asked for at least one, and `answerOne` is it.

## Statement by statement

### 1. Order, and the least and greatest resting states: **true**

- `reply_mono`: for c ≥ 0, Φ preserves order (on all patterns; on non-negative ones it is the brief's map, `reply_of_nonneg`).
- `reply_maps_box`: for c ≥ 0, 0 ≤ Φ(e) ≤ the ceiling at every place, for every e (`reply_nonneg`, `reply_le_ceil`); `reply_zero`: Φ(0) = 0.
- `least_greatest`: for c ≥ 0, `lfpBox (reply a c) 0 (ceil a)` and `gfpBox (reply a c) 0 (ceil a)` are fixed points, and every fixed point e with 0 ≤ e ≤ ceiling lies between them (through `WholeSystem.lfpBox_spec`, `gfpBox_spec`, `fixed_between`).
- `least_eq_zero`: for c ≥ 0, the least is silence.
- `ceil_tendsto_greatest` (extra): if g is continuous and c ≥ 0, repetition from the ceiling converges to the greatest resting state (`WholeSystem.iterate_top_tendsto`; `reply_continuous`).

### 2. Silence holds at every gain: **true**

Hypotheses throughout: c ≥ 0; the start e satisfies 0 ≤ e ≤ ε at every place.
- `reply_le_count`: Φ(e)(i, j) ≤ c (i + 1)(n − j) ε².
- `reply_le_G`: 0 ≤ Φ(e) ≤ (G ε) ε at every place, G = c n². So when ε > 0 and G ε < 1 the largest entry shrinks at that step.
- `iterate_le`: the k-th iterate lies between 0 and ε (G ε)^(2^k − 1) at every place, for every k (the bound ε ↦ G ε² repeated).
- `tendsto_silence`: if in addition ε ≥ 0 and G ε < 1, the iterates converge to silence (in the product topology, that is at every place), with the rate just stated. **Precisely: every start strictly below 1/G at every place ends silent, whatever c ≥ 0 is.**
- `silence_stable`: for every c ≥ 0 there is δ > 0 (δ = 1/(G + 1)) such that every start between 0 and δ at every place ends silent: no gain tips silence by an arbitrarily small start.

### 3. One number: **true**

- `reply_cOf`: if gain × share²/4 = gain′ × share′²/4 then the two maps are equal (the map depends on gain and share only through c).
- `quad c` is the map before saturation, Q_c(e)(i, j) = c · Dn(e)(i) · Ac(e)(j) on all patterns; `reply_eq_quad`: on non-negative patterns Φ = g ∘ Q_c.
- `quad_smul`: Q(λ e) = λ² Q(e) (any real λ). `quad_scale`: c · Q_c(e) = Q_1(c · e). `quad_iterate_scale`: c · Q_c^k(e) = Q_1^k(c · e) for every k (before saturation, the run at c is the run at 1 from the start scaled by c, scaled back).
- Precision (not a correction of the mathematics): "the same G gives the same start" holds at a fixed number of cells. G alone does not fix the start across different n: the pinned output (`wall_check_output.txt`, K4) gives 0.04180 at N = 24 and 0.04267 at N = 48 for the same G = 51.84.

### 4. The first reply to a level pattern: **true**

- `dnL_level`: the number of places with down cell i is i + 1 (the down reading of the level pattern s is s (i + 1)). `acL_level`: the number with across cell j is n − j.
- `quad_level`: Q_c applied to the level pattern s at the place (i, j) is c s² (i + 1)(n − j); in the hand-off brief's coordinates this is c s² · dn · (N − ac + 1), as it says.
- `quad_level_surface`: at the surface place of cell k (`LandingKernel.dg k`), c s² (k + 1)(n − k).
- `reply_level`: for s ≥ 0, Φ(level s)(i, j) = g(c s² (i + 1)(n − j)).
- The reading of (k + 1)(n − k) as "the lattice form of C-041's receiving rectangle" is the brief's; Lean proves the count only.

### 5. Level patterns do not stay level: **corrected** (true before saturation and for strictly increasing answers; false for some answers in the class)

- `quad_level_not_level`: for n ≥ 2, c ≠ 0, s ≠ 0, Q_c(level s) is not level (the apex place (0, 0), `apex`, gets c s² n; the far corner (n − 1, 0), `corner`, gets c s² n²).
- `reply_level_not_level`: the same for Φ when g is strictly increasing on x ≥ 0 (as `answerOne` is), with n ≥ 2, c > 0, s > 0.
- **Counterexample to the statement for the whole class**, `clip_level`: with g = min(·, M), M ≥ 0, c ≥ 0, s ≥ 0 and M ≤ c s² n, Φ(level s) is the level pattern M (every place receives at least c s² n, since (i + 1)(n − j) ≥ n on every place). With s = M and M ≤ c M² n the level pattern M is a resting state. So "level patterns do not stay level" needs the answer not to saturate flat; under `answerOne` (and tanh) it holds.
- "So there is no level reduction of the kind C-058 and C-066 use" is not a Lean statement; what is proved is that the level line is not carried to itself, under the hypotheses above.

### 6. A lit resting state, and the least level start that lights: **true** (for `answerOne`, explicit constants)

The block pattern `block m x`: level x on the places with down cell i ≥ n − m and across cell j < m, zero elsewhere (with 2m ≤ n every such pair is a place; m² places).
- `dnL_block`, `acL_block`, `reply_block_in`: for 2m ≤ n and x ≥ 0, on the block both readings are m x, and Φ(block) = g(c m² x²) there. For n = 2m this is g((G/4) x²), as the brief's check says.
- `block_le_reply` (any answer in the class): if c ≥ 0, 2m ≤ n, x ≥ 0 and x ≤ g(c m² x²), then block ≤ Φ(block).
- `stays_above`: under the same hypotheses, every start e ≥ block stays ≥ block at every iterate.
- `not_tendsto_zero`: if in addition 1 ≤ m and x > 0, every start e ≥ block does not converge to silence (its value at the far corner stays ≥ x).
- `greatest_ne_zero`: under the same hypotheses, block ≤ the greatest resting state, which is therefore not silence and differs from the least.
- `level_lights`: under the same hypotheses, every level start s ≥ x stays ≥ block and does not converge to silence.
- `answerOne_cond`: for `answerOne`, the condition x ≤ g(c m² x²) holds at x = 2/(c m²) once c m² ≥ 4.
- `answerOne_lights`: with 1 ≤ m, 2m ≤ n and c m² ≥ 4: the greatest resting state is not silence, and every level start s ≥ 2/(c m²) does not converge to silence. (For odd n take m = (n − 1)/2.)
- `answerOne_threshold` (the two-sided bound): with n = 2m, 1 ≤ m and G = c n² ≥ 16, every level start 0 ≤ s < 1/G converges to silence, and every level start s ≥ 8/G does not. **C = 8.**
- `level_silent_of_le`: for c ≥ 0 and 0 ≤ s ≤ s′, if the level start s′ converges to silence then so does s. So the level starts that light form an up-set, and "the least level start that lights" is its infimum, which lies in [1/G, 8/G] under the hypotheses of `answerOne_threshold`.
- **What "lights" means in these theorems:** the iterates do not converge to silence (`¬ Tendsto … (𝓝 0)`); the proof gives the stronger fact that they stay at or above the block pattern at every step.
- The brief's own check for tanh (x = 1/2, G about 8.8) is not formalized, since tanh is not proved an instance. The float check below is consistent with the bounds.

### 7. Per unit of surface: **true**

- `replyU a c`: both readings divided by n. `replyU_eq`: `replyU a c = reply a (c / n²)`; its G is (c/n²) n² = c.
- `replyU_silence`: for n ≥ 1, c ≥ 0, ε ≥ 0, c ε < 1 and 0 ≤ e ≤ ε, the iterates converge to silence.
- `replyU_threshold`: for n = 2m, 1 ≤ m and c ≥ 16, every level start 0 ≤ s < 1/c converges to silence and every level start s ≥ 8/c does not. The bounds do not depend on n (the threshold itself still may: see the numbers in statement 3).

### 8. Three resting states: **partly proved; existence of a middle one not done**

- Proved: every resting state in the box lies between silence and the greatest (`least_greatest`); the two differ when the hypotheses of statement 6 hold (`greatest_ne_zero`); **a non-silent resting state is not small** (`fixed_eq_zero`: with c ≥ 0, ε ≥ 0, G ε < 1, a resting state e with 0 ≤ e ≤ ε at every place is silence; so every non-silent resting state has some entry at least 1/G); repetition from the ceiling reaches the greatest (`ceil_tendsto_greatest`, continuous g).
- Not done: existence of a third (middle) resting state, and convergence of every run. The order structure gives no cheap route (it needs a connectedness or degree argument on the boundary of the set of starts that end silent); I did not attempt one.

### 9. Corrections to the brief

1. Statement 5 is false for the class as stated (counterexample `clip_level`, g = min(·, M) with M ≤ c s² n); it holds before saturation and for answers strictly increasing on x ≥ 0.
2. Statement 1: the map preserves order on non-negative patterns, as stated, but not on all patterns (two negative readings give a positive product). The Lean map reads the positive part, which equals the brief's map on non-negative patterns; this is an encoding choice made only so the `WholeSystem` box theorems apply, and it changes nothing the brief states.
3. Statement 3's "the same G gives the same start" holds at fixed n only (pinned K4 numbers, above).
4. Statement 6: the constant obtained for `answerOne` is C = 8 with G ≥ 16 (even n); for odd n the bound is stated with m = (n − 1)/2. tanh is not covered in Lean.

No other statement of the brief was found false.

## Float check of the encoding (not a theorem)

`answerOne`, even starts, 400 rounds, bisection on the start (script in the session scratchpad, not in the record). The least lighting start times G: n = 4: 2.150, 1.854, 1.801 at G = 16, 64, 256; n = 8: 2.494, 2.089, 2.020; n = 12: 2.630, 2.177, 2.102; n = 24: 2.779, 2.272, 2.189. All lie in [1, 8], as the theorems require. These are float checks of the encoding only; the number 2.2552 of the hand-off brief is numerical and is not stated here as a theorem.

## What this does not establish

It does not say the product reply is the cone's law, nor that it is better or worse than the summed reply. It does not identify the threshold constant (only that it lies in [1, 8] under the stated hypotheses), does not prove a middle resting state exists, does not prove every run converges, does not cover tanh in Lean, and does not connect (k + 1)(n − k) to C-041 beyond the count. Nothing here bears on activation or on any held item.

## How to check

```bash
cd theory/proofs/lean
lake build Obelisk.ProductReply
lake env lean check/ProductReplyAxioms.lean
```

Proposed step for `theory/proofs/reproduce.sh` (not added: the brief forbids editing existing files; the lead may add it):

```bash
echo "project-build: compiling out-of-root module ProductReply (tracker #187)"
lake build Obelisk.ProductReply
echo "axiom-report: check/ProductReplyAxioms.lean"
lake env lean check/ProductReplyAxioms.lean
```

## Build receipt

- Toolchain: Lean 4.34.0 (commit 293d5d0c), Lake 5.0.0-src+293d5d0, pinned Mathlib v4.34.0 (project lake-manifest). Machine: arm64-apple-darwin.
- Checkout: `/Users/will/Developer/obelisk`, branch `claude/session-e13cf057-20261111`, HEAD at build time `1ac23738fccc97460ec2844008e8ac97758aae6d` (the new files are uncommitted on top of it).
- Command: `lake build Obelisk.ProductReply` (2026-11-12 18:22 UTC): `Build completed successfully (8988 jobs)`, exit 0; only `Obelisk.ProductReply` was compiled (6.5 s), every other job replayed. No warning from `Obelisk/ProductReply.lean`; the log's warnings are replayed warnings of existing modules only. No cache download was run; `OBELISK_FETCH_CACHE` was not set.
- Axiom report: `lake env lean check/ProductReplyAxioms.lean`, exit 0: 154 declarations (every constant the module adds, from an environment scan of the built module, proof auxiliaries, structure auxiliaries and equation lemmas included; all are in the namespace `Obelisk.ProductReply`); 113 depend on `[propext, Classical.choice, Quot.sound]`, 26 on `[propext, Quot.sound]`, 15 on `[propext]`; none on `sorryAx` or any other axiom. The module contains no `sorry`, `admit`, `native_decide` or `axiom` declaration, declares no instance, and no comment or docstring line begins with the word `import`.
- Declaration count: 154 constants in the environment; 85 source declarations (1 structure, 11 definitions, 73 theorems; no instances).
- Log hashes (SHA-256): `build.log` 625ba0acf66d5e3f82856171907e0ec5903c6c3f298b9558e0b8cd8c4fba1a8f; `axioms.log` a27f6b29a10aff109237a6c0c02a9664d882c99a9fbb43d3bf0aacad14c1509c. Sources: `Obelisk/ProductReply.lean` 051c9a040864576008f2c8e66430a65afef2768c190c49bd911fc8b55a779bb6; `check/ProductReplyAxioms.lean` 01cf29ae5638b020d9537d94e0f946fd4eaa1b7d9de9fe3665dbd14a64d0806b.

STATUS: done, not run: independent review (starscream); middle resting state not done; tanh not proved an instance; reproduce.sh step proposed, not added
