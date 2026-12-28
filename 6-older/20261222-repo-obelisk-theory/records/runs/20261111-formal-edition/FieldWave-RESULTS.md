# FieldWave: a two-heading walk on fixed places whose turning a field may bias

Agent-written (Claude Code, alpha-trion, 2026-11-11), **tracker #160**. Nothing here is adopted and
nothing here is theory text. The module is an ADDED candidate encoding, outside the build root (not
imported by `Obelisk.lean`, no step added to `theory/proofs/reproduce.sh`, as the brief directs),
Mathlib only, uncommitted. No law of change is chosen; nothing is named activation, L3 or density.

- Module: `theory/proofs/lean/Obelisk/FieldWave.lean` (649 lines)
- Axiom report: `theory/proofs/lean/check/FieldWaveAxioms.lean` (147 declarations, every nameable
  one the module adds; list from `FieldWave-env_scan.lean`)
- Exact exploration that found the statements first: `FieldWave-explore.py` (pure Python, fractions,
  no numpy), output `FieldWave-explore.log`
- Joins: C-043 (`Obelisk/WaveOnLattice.lean`, a walk with one switching chance and no field) and
  C-046 (`Obelisk/DriftDiffusion.lean`, a field-biased first-order law that cannot carry a wave).
  Neither module is imported or edited.

## The picture first

Take five fixed places in a row. At each place some amount is heading right and some heading left.
Each step, at each place, a share of the right-heading amount turns to head left and a share of the
left-heading amount turns to head right; then everything moves one place. At the two ends nothing
leaves: what runs into an end turns round there (**reflecting ends, chosen here**).

Before (no turning at all): a lump heading right runs to the right end, turns round, runs back, turns
round at the left end, and after exactly 2 × (number of places) steps the whole pattern is back where
it started, unchanged. It never settles. That is a pure wave, and a field present in the space makes
no difference to it, because in this walk a field can act only on turning.

After (turning switched on, the same chance for both headings at each place, varying from place to
place as one likes): the lump smears, and the only pattern that stays put is the flat one, the same
amount everywhere. The turning chances change how fast it gets flat, not where it ends up.

After (turning biased by a field: at each place, left-heading amounts turn right more readily the
higher the field just to the right): the pattern that stays put is no longer flat. The right-heading
amounts settle exactly into the shape exp(β·field), and the left-heading amounts into the same shape
shifted by one place. The total at a place is the sum of the two, and that sum is exactly exp(β·field)
only where the field rises by the same step on neighbouring links (a straight-line field). And there
is a shape no bias can produce at all: a settled total can never stand higher at one place than the
sum of its two neighbours. So a field with a sharp spike cannot be copied into the settled total,
under any turning rule. The volume readout (the grand total) is the same in all three cases; the
surviving shape is what changes.

## The model, and its boundary behaviour

Places 0, 1, …, N. State `u : (ℕ → ℝ) × (ℕ → ℝ)`, right-heading `u.1 x`, left-heading `u.2 x`;
values at indices above N are carried by the type and play no part. Switching chances `aR x` (right
to left) and `aL x` (left to right), any real numbers unless a theorem says otherwise.

- `turnR u x = (1 − aR x) u.1 x + aL x u.2 x`, `turnL u x = aR x u.1 x + (1 − aL x) u.2 x`.
- `step`: new right-heading at y is `turnL u 0` if y = 0, else `turnR u (y − 1)`; new left-heading
  at y is `turnR u N` if y = N, else `turnL u (y + 1)`. That is: **reflecting ends**; what would move
  left off place 0 stays at 0 heading right, what would move right off place N stays at N heading left.
- `occ u x = u.1 x + u.2 x`, `total N u = Σ_{x ≤ N} occ u x`, `walk` iterates `step`.
- Switching happens at every step, including the first (as in `WaveOnLattice.lineStep`).

## Results

| Brief item | Standing | Lean theorems |
|---|---|---|
| (1) total conserved | proved, any real chances | `total_step`, `total_walk`; `walk_nonneg` (chances in [0,1]) |
| (2) exact settled condition; closed form | proved; closed form needs no certain left-to-right switch | `settled_iff`, `settled_closed_form`, `settled_unique` |
| (3) equal chances per place | proved: settled total is **even**, not weighted; hypothesis needed and shown needed | `even_settled`, `even_settled_occ`, `even_needs_no_certain_switch` |
| (4) bias by a field | proved; the natural "reproduces exp(βΦ)" is **false in general**, corrected statements proved | `settled_log_gradient`, `settled_occ_ratio`, `constant_bias_geometric`, `field_turning_settled`, `field_turning_total_iff`, `linear_field_exp`, `settled_occ_le_neighbours`, `settled_exp_profile_bound`, `no_settled_one_ten_one` |
| (5) no switching; second-order law | proved; the law closes in the total **only** under a condition, shown necessary by example | `noSwitch_step`, `noSwitch_walk`, `noSwitch_half_period`, `noSwitch_period`, `second_order`, `second_order_closed`, `noSwitch_second_order`, `no_closed_law` |

### (1) Conservation

- `total_step`, `total_walk`: the total over places 0..N is the same after every step, for **every
  real** `aR`, `aL` (switching never changes a place's amount, `turn_sum`, and the reflecting ends
  lose nothing). No range hypothesis.
- `walk_nonneg`: if every chance lies in [0, 1] and the start is non-negative, every later state is.

### (2) The settled patterns

`Settled N aR aL u`: one step leaves both amounts unchanged at every place x ≤ N.

- `settled_iff` (no hypothesis on the chances): settled **iff**
  (a) on every link, `u.1 (x+1) = u.2 x` (what arrives heading right equals what leaves heading left;
  no net flow on any link), and
  (b) at every place, `(1 − aR x) u.1 x = (1 − aL x) u.2 x` (the amounts that keep their heading
  balance). Under (b) switching exactly exchanges the two headings at each place.
- `settled_closed_form` (hypothesis: `aL x ≠ 1` at every place): with `odds x = (1 − aR x)/(1 − aL x)`,
  settled **iff** `u.1 x = u.1 0 · Π_{k<x} odds k` and `u.2 x = u.1 0 · Π_{k≤x} odds k`.
- `settled_unique` (hypotheses: `aR x < 1`, `aL x < 1` at every place): two settled patterns with the
  same total agree everywhere. Existence for any total follows from the closed form (any `u.1 0`).

### (3) Same chance for both headings: even, not weighted

- `even_settled` (hypotheses: `aR = aL = a` on places, `a x ≠ 1`; `a` may vary by place): settled iff
  every place holds the same amount in each heading. `even_settled_occ`: each place's settled total is
  total/(N+1). **Answer to the brief's question: even, as in C-046 item 5; it is not weighted by the
  switching chances.** A field that changes only how often things turn, not which way, leaves no
  settled gradient.
- `even_needs_no_certain_switch`: the hypothesis `a x ≠ 1` cannot be dropped. Two places, a = 1 at
  place 0 and 0 at place 1: one unit heading right at place 0 and nothing else is settled and uneven.

### (4) Turning biased by a field

- `settled_log_gradient` (chances below 1, settled, `u.1 0 > 0`): across every place x < N,
  `log u.1 (x+1) − log u.1 x = log (1 − aR x) − log (1 − aL x)`, and at every place
  `log u.2 x − log u.1 x` is the same quantity. **The turning bias at a place is exactly the settled
  log-gradient of the heading amounts there.** This is the analogue of C-046 item 4, for heading
  amounts rather than place totals.
- `settled_occ_ratio` (no certain left-to-right switch): for x < N,
  `occ (x+1) · (1 + odds x) = odds x · (1 + odds (x+1)) · occ x`. The total's gradient depends on the
  bias at the place and at the next one.
- `constant_bias_geometric`: if `odds = q ≥ 0` at every place, `occ (x+1) = q · occ x` exactly.
- `FieldTurning N aR aL β Φ` (ADDED candidate encoding): `odds x = exp(β (Φ(x+1) − Φ x))` at every
  place x ≤ N. It needs a field value `Φ(N+1)` one place beyond the last, which is a boundary choice.
  - `field_turning_settled`: then `u.1 x = u.1 0 · exp(β(Φ x − Φ 0))` and
    `u.2 x = u.1 0 · exp(β(Φ(x+1) − Φ 0))`: **the heading amounts reproduce the exp(βΦ) profile
    exactly**; the total is `exp(βΦ x) + exp(βΦ(x+1))` up to a constant.
  - `field_turning_total_iff` (also `u.1 0 > 0`, x < N): `log occ(x+1) − log occ x = β(Φ(x+1) − Φ x)`
    **iff** `β(Φ(x+2) − Φ(x+1)) = β(Φ(x+1) − Φ x)`. The total tracks the field exactly across a link
    only where the field's step is the same on that link and the next.
  - `linear_field_exp`: for a field of constant step on places 0..N+1, `occ x = occ 0 · exp(β(Φ x − Φ 0))`
    exactly: the C-046 profile, reproduced.
- **Corrected statement.** "Some bias of turning makes the settled total exp(βΦ) for every field" is
  false. `settled_occ_le_neighbours` (any real chances; settled with non-negative amounts): at every
  inner place, `occ (x+1) ≤ occ x + occ (x+2)` (because `occ (x+1) = u.2 x + u.1 (x+2)`).
  `settled_exp_profile_bound`: so if the settled total is `c · exp(βΦ)` with c > 0, then
  `exp(βΦ(x+1)) ≤ exp(βΦ x) + exp(βΦ(x+2))`; a field with a spike violating this cannot be copied.
  `no_settled_one_ten_one`: concretely, totals (1, 10, 1) on three places (Φ = (0, 1, 0), β = log 10)
  are the settled total of no non-negative settled pattern under any switching chances.

Comparison with C-046, in plain words: in the relaxing law of C-046 a field that biases which way
expression passes sets the settled gradient of the place totals exactly. Here a field that biases which
way the medium turns sets the settled gradient of the heading amounts exactly, and of the place totals
only approximately (exactly for a straight-line field, and never for a sharp spike). A field that only
changes how often things turn leaves the settled pattern flat in both models.

### (5) No switching, and the second-order law

- `noSwitch_step`: with `aR = aL = 0` one step is pure transport with reflection. **True by
  construction**: a field enters this model only through the switching chances, so "even with a field
  present" holds because the field has nothing else to act on.
- `noSwitch_walk` (t ≤ N+1, x ≤ N): exact positions, `u.1 x` after t steps is `u₀.1 (x − t)` if t ≤ x,
  else `u₀.2 (t − 1 − x)` (reflected at 0); `u.2 x` is `u₀.2 (x + t)` if x + t ≤ N, else
  `u₀.1 (2N + 1 − x − t)` (reflected at N).
- `noSwitch_half_period`: after N+1 steps the pattern is mirrored with headings exchanged.
  `noSwitch_period`: after 2(N+1) steps every state returns exactly. A pure wave; nothing settles
  except the flat pattern (`even_settled` at a = 0).
- `second_order` (inner places, 2 ≤ x, x + 2 ≤ N; any real chances), with `keep y = 1 − aR y − aL y`:
  `p_{t+2}(x) = (1 − aR(x−1)) p_{t+1}(x−1) + (1 − aL(x+1)) p_{t+1}(x+1) − keep(x−1)·l_t(x) − keep(x+1)·r_t(x)`,
  where `r_t(x)`, `l_t(x)` are the amounts heading right and left at x just after switching at step t.
- `second_order_closed`: if `keep(x−1) = keep(x+1) = k` (for instance when `aR + aL` is the same at
  every place: turning biased by a field but with a fixed overall switching rate), the law closes in
  the total: `p_{t+2}(x) = (1 − aR(x−1)) p_{t+1}(x−1) + (1 − aL(x+1)) p_{t+1}(x+1) − k p_t(x)`. With
  `aR = aL = a` constant this is C-043's telegraph law; with a field the two transmission coefficients
  differ, a telegraph law with drift. `noSwitch_second_order`: with no switching it is the lattice wave
  rule `p_{t+2}(x) = p_{t+1}(x−1) + p_{t+1}(x+1) − p_t(x)`.
- **Corrected statement.** "With place-dependent switching the total obeys a second-order law of its
  own" is false. `no_closed_law`: five places, no switching except left-to-right at place 3 with chance
  1/2; two non-negative patterns have equal totals at every place at steps 0 and 1 but totals 4 and 9/2
  at place 2 at step 2. When `keep` differs two places apart, the heading imbalance enters the law.

## What is true by construction

- Conservation and the no-switching wave are properties of the chosen step (reflecting ends, a field
  acting only through turning). They would fail for absorbing ends or a field that also moved amounts.
- `field_turning_settled` is close to true by construction: the bias is built from the field, so the
  result says how the built-in bias shows in the settled heading amounts. As with C-046 item 4, it is a
  consistency result, not a discovery about the world. The two corrected statements (the neighbour
  bound and the failure of a closed law) are not built in.
- `FieldTurning` is one choice of how a field biases turning, among many; `Φ(N+1)` is a boundary choice.

## What is not established

- Convergence: no theorem says a run reaches the settled pattern. With no switching it never does
  (`noSwitch_period`), and with every chance equal to 1 the walk is also periodic, so convergence needs
  conditions not stated here.
- The second-order law at the four places nearest the ends (0, 1, N−1, N) is not derived.
- That every positive `odds` is realised by chances in [0, 1) (it is: aL = 0, aR = 1 − odds when odds ≤ 1,
  otherwise aR = 0, aL = 1 − 1/odds) is stated here, not a Lean theorem.
- No continuum limit; no energy; no two-dimensional or cone-shaped region; no link to the cast geometry
  of C-042. Whether expression in the theory travels this way, whether a field acts on turning, and with
  what bias, are open and Will's. Nothing here chooses.
- The exploration script is a check of the statements on random exact instances, not a proof.

## How to check

```bash
cd theory/proofs/lean
lake build Obelisk.FieldWave
lake env lean check/FieldWaveAxioms.lean
python3 -I ../../../records/runs/20261111-formal-edition/FieldWave-explore.py
```

## Build record

- Host macOS arm64. Lean 4.34.0 (commit `293d5d0c0c3f3dded4688b3ccd6a33939ac5102b`), Lake
  5.0.0-src+293d5d0; Mathlib as pinned in `lake-manifest.json` (already built locally; no
  `lake exe cache get`, nothing downloaded or installed).
- Checkout HEAD `c366e558f2441bc111c045f7c0fdc678f866000e` (branch `claude/session-e13cf057-20261111`),
  module uncommitted.
- `lake build Obelisk.FieldWave`: `Build completed successfully (8924 jobs)`, 2026-11-12T01:24:48Z to
  01:25:02Z. No warnings in `Obelisk/FieldWave.lean` (`lake env lean Obelisk/FieldWave.lean` prints
  nothing). Log `FieldWave-build.log`, SHA-256
  `56d4d24e20c4ed4572a1b44747ede0a53e4809e59a06880d12ed5875950e30ec`.
- Axiom report, 147 declarations: 57 depend on `propext, Classical.choice, Quot.sound`; 73 on
  `propext, Quot.sound`; 16 on `propext`; 1 (`walk.match_1`) on none. Every main theorem and definition
  is among the 57. No `sorryAx`. Log `FieldWave-axioms.log`, SHA-256
  `544b009c65c86820198478345371719497cefd0114f855dbe0109081c064ded4`.
- No `sorry`, `admit` or `axiom` declaration in the module.
- Exploration: `ALL CHECKS PASSED`; log `FieldWave-explore.log`, SHA-256
  `20f43d87ba8c4e35c1f9215c5515e2bb493fb845a2e69030ac1bf11e1cc0b00e`.
