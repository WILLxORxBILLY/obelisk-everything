# Results: the cone with its stores (tracker #172)

Agent-written 2026-11-12 by alpha-trion (Claude Code subagent for the session `e13cf057`). Owner: alpha-trion. Reviewer: starscream (not yet reviewed). Brief: `records/runs/20261112-cone-with-stores/brief.md`. Nothing here is adopted; no claim or approval carrier was touched; no law is chosen. Nothing is read as, or measures, activation; no meaning is proposed for any held item or for the 45° angle. The flat slice, sharp casting, identical patches, identical places, no drive and (in the runs) one rate for every place are examples that isolate the geometry. No definition is motivated by Canonicle or any other application.

Files: `theory/proofs/lean/Obelisk/ConeWithStores.lean` (new, outside the core build, header "ADDED candidate encoding, adopts nothing"), `theory/proofs/lean/check/ConeWithStoresAxioms.lean` (new). No existing file was edited. Nothing is committed.

## The picture first

One flat slice, cut into `n` surface cells. Each place on the lattice casts a share `p` straight down to its down cell and `1 − p` across to its across cell; every cell's patch has a store that hardens as more arrives, and sends back the share its store sets; every place answers what comes back.

```
   before (C-057): every patch sends back the same share σ        after (this run): each patch's store sets its share
   ─────────────────────────────────────────────────────          ───────────────────────────────────────────────────
   even split, level sending u everywhere                         even split, level sending u everywhere
     arrivals along the surface:  ▁▁▁▁▁▁▁▁  flat                    arrivals: ▁▁▁▁▁▁▁▁ flat (u/2 per unit length)
     shares:                      σ σ σ σ  (imposed)                stores rest level, so shares are level
     return to every place:       same                              return to every place: same  → level in, level out

                                                                   uneven split (p ≠ 1/2), level sending u > 0
                                                                     arrivals: ▁▂▃▄▅▆▇█ tilted (toward the rim if p > 1/2)
                                                                     stores rest at different levels along the surface
                                                                     corner places (0,0) and (1,1) get different returns
                                                                     → a level sending is NOT returned level
```

So at an even split the whole cone, restricted to level states, is one patch and one place: the memory family of C-049, with the gain halved (half of every level sending arrives at each cell's patch, per unit length) and the store rate multiplied by how large the arrivals are that a store sees. Its fold follows: below a threshold gain the cone rests only in silence (and then in silence alone, level or not); above it there are exactly two more level resting states, and the upper one is the whole cone's greatest resting state. Away from an even split, silence is the only level resting state: the surviving shape of a lit cone, if any, is not level.

## The tables (statement 1), and a correction to the derivation's tacit normalisation

`coneSys n p sc P g : WholeSystem.System (ConeSwitch.Place n) (Fin n)`:
* `K z k = sc · coneA z · coneK p z k` (how much of place `z`'s sending reaches cell `k`: area weight times sharp cast);
* `R k z = coneK p z k / (sc · n)` (what cell `k` sends back reaches place `z` at its two cast points with the same two shares);
* every patch `P`, every answer `g`, drive `0`.

At a uniform share (`shareP σ`, a patch whose share is the constant `σ`), `returnAt_uniform` and `sendMap_uniform` prove the whole system's return and map equal C-057's `placeT (coneK p) coneA (1/n) σ` and `loopMap (placeT …) 0 g` on non-negative sendings, **for every scale `sc > 0`**. The derivation in the brief speaks of "the cone with stores" as if this agreement fixed the system. It does not: the agreement fixes only the product of the two tables, while a store sees the arrivals `K·e`, whose size depends on `sc`. Once stores set the shares, `sc` matters, and it enters only through `κ' = sc · n · κ` (below). With `sc = 1/n` the arrivals are C-054's arrival line per unit length of surface (`arrivals_level` with `ConeSwitch.lattice_arrival`), and then `κ' = κ` and `n` drops out entirely. Which scale is meant is an encoding choice this run does not make; every theorem carries `sc` as a parameter, assumed only to be positive.

## Statement by statement

| # | Status | Theorems | Hypotheses |
|---|---|---|---|
| 1 | **True** (with the normalisation caveat above) | `returnAt_uniform`, `sendMap_uniform` | `0 < n`, `0 ≤ p ≤ 1`, `0 < sc`, `0 ≤ σ ≤ 1`, sending `e ≥ 0` |
| 2 | **True** | `half_level`; general split `returnAt_level`, `arrivals_level` | `0 < n` (any `sc`, any patch, any answer, any `u`) |
| 3 | **True, with explicit constants** | `level_fixed_iff`, `level_fixed_iff_rest`, `level_fixed_low`, `level_fixed_below`, `level_fixed_at`, `level_fixed_above`; exact case `example_level_one`, `example_level_three` | `0 < n`, `0 < sc`, `0 < κ`, `0 < λ`, `0 ≤ γ`; fold cases as stated |
| 4 | **True, stronger than the brief expected** | `greatest_level`, `cone_greatest_level`, `cone_least`, `cone_greatest_above`, `cone_greatest_below`, `cone_only_silence_below`, `cone_memory_above` | as for 3, `0 < γ` |
| 5 | **True for `n ≥ 2`; false for `n = 1`** | `uneven_not_level`, `uneven_level_fixed_iff`, `sentBack_strict` | `2 ≤ n`, `0 < p < 1`, `p ≠ 1/2`, `0 < sc`, hardening patch with positive resting share under positive arrivals, answer strictly increasing on `[0, ∞)`, `u > 0` |
| 6 | **True** (exact, step by step) | `step_lift`, `run_lift`, `level_eq_lift`, `level_run_level`, `topStore_eq`, `stepBound_fam`, `inBox_fam`, `cone_upper_quarter`, `cone_lower_quarter` | even split, every place the same rate `c0`; for the quarters: `2 ≤ γ`, above the fold, the cone's `StepBound`, `h ≠ 0`, `c0 ≠ 0` |
| 7 | One correction (5 at `n = 1`), one tacit assumption made explicit (the scale `sc`), one expectation overturned (4) | see below | |

### 2. Level in, level out at an even split

`half_level`: `(coneSys n (1/2) sc P g).sendMap (fun _ => u) = fun _ => g (P.sentBack (sc·n·u/2) / (sc·n))`. The one-number function is `φ(u) = g(sentBack(sc n u / 2)/(sc n))`; with `sc = 1/n`, `φ(u) = g(sentBack(u/2))`. The reason is the brief's: `sharpDensity (1/2) ρ = 1/2` for every `ρ` (`sharpDensity_half`), so every cell receives `sc n u / 2`, and a place's two cast shares add to one (`coneK_apply`). At a general split `returnAt_level` gives the return at place `z` as `(p·sentBack(I(down z)) + (1−p)·sentBack(I(across z)))/(sc n)` with `I(k) = sc n u · sharpDensity p (mid k)`.

### 3. The level resting states are the memory family's

With C-045's family patch `famPatch κ λ` (store rate `κ`, loss `λ`, share equal to the store) and C-049's answer `answer γ` (`γ b/(1+b)`):

`level_fixed_iff`: the level sending `u` rests in the cone exactly when `u/2` rests in C-056's one-place `famSystem` with constants **`κ' = sc·n·κ` (`kEff`), `λ`, `γ' = γ/2`**. `level_fixed_iff_rest` gives the same in the family's rest form: `∃ ρ, plainRate κ' (u/2) λ ρ = 0 ∧ answer (γ/2) (ρ·(u/2)) = u/2`. How the pieces enter: the factor `1/2` is the even split's arrival line (`u/2` arrives per cell); it halves the gain (the return to a place is `ρ·u/2`, and the answer `γ ρ (u/2)/(1 + ρ u/2) = u` is the family's equation in `v = u/2` with gain `γ/2`); the area weights enter only through that arrival line; `n` and the scale enter only through `κ' = sc n κ` (with `sc = 1/n`, not at all).

The fold (C-051 item 7, `RecordSharpenings.rest_low_gain`, `fold_below`, `fold_at`, `fold_above`, `WholeSystemRuns.fam_fixed_iff`):
* `level_fixed_low`: `0 ≤ γ ≤ 2` ⇒ only `u = 0`.
* `level_fixed_below`: `γ ≥ 2`, `(γ/2 − 1)² < 4λ/κ'` ⇒ only `u = 0`.
* `level_fixed_at`: `γ ≥ 2`, `(γ/2 − 1)² = 4λ/κ'` ⇒ exactly `u = 0` and `u = γ/2 − 1`.
* `level_fixed_above`: `γ ≥ 2`, `4λ/κ' < (γ/2 − 1)²` ⇒ exactly `u = 0`, `u = 2·eMid κ' λ (γ/2)`, `u = 2·eUp κ' λ (γ/2)`.

The explicit threshold gain (by `fold_threshold` applied at `γ' = γ/2`): **`γ* = 2 + 4√(λ/(sc n κ))`**; with `sc = 1/n`, `γ* = 2 + 4√(λ/κ)`. Compare C-057's `cone_switch_half` at a fixed share: switch-on when `γ σ > 2`; here the store sets the share and the threshold rises by `4√(λ/κ')`.

**Exact small case first** (checked by hand, then in Lean). `n = 2`, `sc = 1/2`, `κ = 1`, `λ = 3/4`, `γ = 6`: places `(0,0)`, `(1,0)`, `(1,1)` with areas `1/2, 1, 1/2`. Level `u = 1`: cell 0 receives `½·½·1 + ½·1·½ = ½`, cell 1 receives `½·1·½ + ½·½·1 = ½`; each store rests at `(½)/(½ + ¾) = 2/5`, sends back `1/5`; every place gets `1/5` back and answers `6·(1/5)/(6/5) = 1`. Level `u = 3`: arrivals `3/2`, store `2/3`, sent back `1`, answer `6·1/2 = 3`. The effective family is C-049's example (`κ' = 1`, `λ = 3/4`, `γ' = 3`, rests `0, 1/2, 3/2`), so the level rests are `0, 1, 3`. Lean: `example_level_one`, `example_level_three`.

### 4. Where they sit

The brief expected that the greatest resting state "need not be level unless every place is equivalent". That expectation is wrong, and the truth is simpler: **at an even split C-052's greatest resting state is level** (`cone_greatest_level`). The general fact (`greatest_level`, mathematics only): if an order-preserving map sends level patterns to level patterns and the top of the box is level, its greatest fixed point is level. Proof: let `m` be the largest coordinate of the greatest fixed point `e*`; then `e* ≤ m̄`, so `e* = Φ e* ≤ Φ m̄ = v̄` (level), so `m ≤ v`, so `m̄ ≤ Φ m̄`, and by Knaster–Tarski (`gfpBox_spec`) `m̄ ≤ e*`; hence `e* = m̄`. Places need not be equivalent; only the map's action on level patterns matters.

Consequences:
* `cone_least`: with no drive, the least resting state is silence (any split).
* `cone_greatest_above`: above the fold, `greatest = 2·eUp κ' λ (γ/2)` at every place: the upper level state.
* `cone_greatest_below`: at low gain or below the fold, `greatest = 0`; so `cone_only_silence_below`: there the only resting state of the whole cone at an even split, level or not, is silence.
* `cone_memory_above`: above the fold every resting state lies between silence and the upper level state, and the cone has memory (least ≠ greatest).

Not settled: whether, above the fold, the cone has resting states that are not level (for example between the middle level state and the upper one). Nothing here proves or excludes them.

### 5. Uneven split

`uneven_not_level`: for `2 ≤ n`, `0 < p < 1`, `p ≠ 1/2`, `sc > 0`, a patch that hardens with resting share `> 0` under positive arrivals, an answer strictly increasing on non-negative returns, and `u > 0`, there is no `v` with `sendMap (level u) = level v`. The witnesses are the two diagonal places `(0,0)` and `(1,1)`: each casts wholly onto one cell, so each gets back that cell's own sending; the arrivals there differ by exactly `sc·u·(2p − 1)` (from `sharpDensity p ρ = pρ + (1−p)(1−ρ)` at the midpoints `1/(2n)` and `3/(2n)`), and a hardening patch with positive share sends back strictly more for strictly more (`sentBack_strict`). `uneven_level_fixed_iff`: for the memory family, at an uneven split the level resting states are exactly silence.

**Correction (statement 7).** The claim fails for `n = 1`: there is one cell and one place, so every sending is level and is returned level at every split. The hypothesis `n ≥ 2` is needed and is in the theorem.

Exact condition used: the patch's resting share is positive at the smaller of the two arrivals (stated as positive for every positive arrival), and the answer is strictly increasing there. For the family patch this holds whenever `κ, λ > 0` (`famPatch_pos`), and for `answer γ` whenever `γ > 0` (`answer_strictMonoOn`).

### 6. Runs through C-056

`lift n w` is the level state of the cone built from a state `w = (e, ρ)` of the one-place family: every place sends `2e`, every store is `ρ`; every level state of the cone is one (`level_eq_lift`). With every place the same rate `c0` and an even split:
* `step_lift`: one C-056 step of the cone from `lift w` is `lift` of the family's step from `w`, the family having constants `(κ', λ, γ/2)`. This is an identity of steps; it needs no step bound.
* `run_lift`: the same for the whole run, at every step. `level_run_level`: a level start stays level.
* `topStore_eq`, `stepBound_fam`, `inBox_fam`: the cone's top store equals the family's; the cone's `StepBound` (with bound `L`) gives the family's `StepBound` (with `L` at cell 0); a level state in the cone's box is the lift of a state in the family's box.
* `cone_upper_quarter`: under the cone's step bound, `h ≠ 0`, `c0 ≠ 0`, above the fold, a level start in the box with `e0 > eMid` and `ρ0 > plainRest κ' eMid λ` (that is, sending `> 2·eMid`) converges to `lift (zUp)`: sending `2·eUp`, stores `plainRest κ' eUp λ`. `cone_lower_quarter`: strictly below the middle state in both coordinates, to silence. Both are C-056's `fam_upper_quarter`, `fam_lower_quarter` carried through the lift.

Not done: starts that are not level. The cone's run from a non-level start is squeezed between the runs from silence and from the top by C-056's `run_between`, but nothing here says where it goes.

## Assumptions, all in one place

Encoding choices (not claims): C-057's lattice and sharp casting; the tables `K`, `R` above with a free scale `sc > 0`; identical patches (C-045's family `famPatch`, share equal to the store, clamped to `[0, 1]` as in C-052); identical answers (C-049's `answer γ`); no drive; in the runs, C-056's forward-Euler step with every place the same rate. Every law used (store, answer, relaxation) is unapproved and appears as a hypothesis or a definition labelled ADDED.

## What this does not establish

* It does not say which scale `sc` is meant; the effective store rate is `sc n κ`.
* It does not settle non-level resting states above the fold at an even split, nor where non-level starts go.
* It says nothing at an uneven split beyond the absence of level resting states other than silence; it does not find the non-level ones (C-057's first pattern to light, rising toward the rim when `p > 1/2`, is the natural candidate, untested here with stores).
* It does not treat places with different rates, patches with different constants, the continuum, or the volume weighting round the axis.
* Nothing here is approved by Will, and no carrier (`CLAIMS.jsonl`, `APPROVALS.jsonl`, `CURRENT-POSITION.md`, `RULES.md`) is changed or proposed for change beyond this candidate.

## Build receipt

* Toolchain: Lean 4.34.0 (commit `293d5d0c0c3f3dded4688b3ccd6a33939ac5102b`), Lake 5.0.0-src+293d5d0, pinned Mathlib (`v4.34.0`, built locally; nothing downloaded; `lake exe cache get` not run; `OBELISK_FETCH_CACHE` not set).
* Repository: main checkout, branch `claude/session-e13cf057-20261111`, HEAD `2ba734543535cbb3c5cc3e3dbb6c7982a9e66c4a` at the time of the build; the two new files are untracked.
* Commands (from `theory/proofs/lean`): `lake build Obelisk.ConeWithStores`; `lake env lean check/ConeWithStoresAxioms.lean`. Only this target was built. One read-only environment scan (`lake env lean` on a scratch file outside the repository) listed the module's declarations for the axiom report.
* Build: exit 0, `Build completed successfully (8959 jobs)`. Warnings: 0 in `Obelisk/ConeWithStores.lean`; the log carries 54 replayed warnings from existing modules (for example `Obelisk/Interior.lean`), unchanged by this run. Log: `records/runs/20261112-cone-with-stores/build.log`, SHA-256 `4c92b7186bafaafa816e1503ba089be23c2832bfa1efb1aaaf20a05e97b664c3`.
* Axiom report: 88 declarations (every kernel declaration the module adds, from the scan; code-generation auxiliaries left out). 59 depend on `[propext, Classical.choice, Quot.sound]`, 3 on `[propext, Quot.sound]`, 26 on `[propext]`; none on anything else; no `sorryAx`. Log: `records/runs/20261112-cone-with-stores/axioms.log`, SHA-256 `4a96edc6bc38040d9fb35ff64fea08f34b79cc64fbdcce6684d2679e9dbbaa8c`.
* No `sorry`, `admit` or `axiom` in the module; no comment or docstring line begins with the word `import`.
* File hashes (SHA-256): `Obelisk/ConeWithStores.lean` `8ade5a84e1be29cd9fcafc4bf58a1aabba720d207af7258f416348b1f883e99b`; `check/ConeWithStoresAxioms.lean` `fef3ab18c2fb9141365ed1c76b6451696f08525e5632362fc8cac3cc9ec3361c`.

## How to check

From `theory/proofs/lean`: `lake build Obelisk.ConeWithStores` then `lake env lean check/ConeWithStoresAxioms.lean`, and confirm every line names only `propext`, `Classical.choice`, `Quot.sound`.

## Not done (and why)

* `theory/proofs/reproduce.sh` has no step for this module: the brief forbids editing existing files. Proposed lines for the lead, after the ConeSwitch step:
  `echo "project-build: compiling out-of-root module ConeWithStores (tracker #172)"`, `lake build Obelisk.ConeWithStores`, `echo "axiom-report: check/ConeWithStoresAxioms.lean"`, `lake env lean check/ConeWithStoresAxioms.lean`.
* No carrier record (a `theory/conjectures/C-0xx` entry) was written; that is the lead's to scope.
* Not reviewed (starscream).

STATUS: done, not run: starscream review; reproduce.sh step (existing file, not edited)
