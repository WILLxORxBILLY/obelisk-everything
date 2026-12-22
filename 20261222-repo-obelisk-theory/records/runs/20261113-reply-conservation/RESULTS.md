# Results: which reply conserves what the cone reflects, and the threshold under the chosen store

**tracker #211**, workstream R. Agent-written (Claude Code subagent alpha-trion for the head
session `b7231f99`, 2026-11-13). Module `theory/proofs/lean/Obelisk/ReplyConservation.lean`
(outside the core build, "ADDED candidate encoding, adopts nothing"), axiom report
`theory/proofs/lean/check/ReplyConservationAxioms.lean`. Nothing here is adopted; no carrier was
edited; nothing is read as activation; no meaning is given to anything Will holds (the 45° angle,
A, the density line, "approached but never reached", the room left around the cone).

## Findings first

**A picture first.** Cut the cone's surface into rings from A (the point at the top) to the rim, and
let one place send one unit; its two arms land on two rings, and each ring sends back its
share of what landed. Take six rings at an even split.

*Before (the reply read per unit of surface, C-059's `axisT`):* each ring's reply is counted per
unit of the ring's area. The ring next to A is tiny but is fed by the whole column of places that
cast across onto it, so the places together hear its reply **3 times over** (`n/2` with `n` rings);
the next rings are heard 1.06, 0.70, 0.57, 0.52 times, and the rim ring only **0.5 times**. Nothing
balances: near A the reply is multiplied, at the rim half of it disappears. Refining the lattice
makes the multiplier at A grow without limit, and that is exactly where C-059's leading pattern
gathers (its `top_concentrates`); it is why the cone round the axis had no threshold.

*After (the reply shared out, C-070's `sharedT`):* each ring divides its reply among the places that
fed it, in proportion to what each sent. Every ring is heard **exactly once over**, on every lattice
and at every split: nothing is created near A and nothing is lost at the rim. The surviving shape
changes, not just a number: the amplifier at A is gone, the round trip's largest value is the share
itself with the level pattern (C-070), and a threshold comes back.

*Heard in full* (every feeder hears the whole reply, places weighted by volume) hears every ring at
its feed, under `1/n` of what it sends: almost everything is lost, more as the lattice is refined.

**1. The shared-out reply is the only one that conserves (proved, any finite medium).** The
place-weighted total heard is `Σ_k (w k · feed k) · R k` (`total_heard`, no hypotheses). So the total
heard equals the total sent back for every reply produced by a one-place sending, with any share
profile, exactly when `w k = 1/feed k` at every fed cell (`conserves_sent_iff`, `shared_only`): the
shared-out weight and no other. With a lossless medium, what the places send splits exactly into what
they hear and what the cells keep, `Σ_k (1 − share k) · arrival k`, plus an imbalance
`Σ_k (1 − w k · feed k) · share k · arrival k` that is zero for every sending under the shared-out
reply (`balance`, `balance_shared`). This is the brief's bookkeeping reading of W-095; it is not
Will's formalization and integrates nothing.

**2. Round the axis, per unit of surface and heard in full fail on every lattice at every split
(proved).** The feed of ring `k` (with `q = k + 1/2`) is `(p q² + (1 − p)(n² − q² − 1/4)/2)/n³`
(`reach_axis`). Per unit of surface the hearing factor is that over `q/n²` (`surf_hearing`): at an
even split `(q² + n² − 1/4)/(4 n q)` (`surf_hearing_half`), exactly `n/2` at the ring nearest A and
`1/2` at the rim (`surf_hearing_A`, `surf_hearing_rim`), strictly falling in between
(`surf_hearing_anti`). At every split the rim is heard at most `1 − 1/(2n) < 1`
(`surf_hearing_rim_lt`), so the head's test fails (`axis_surface_fails`). Heard in full the factor
is the feed, below `1/n` (`full_hearing_lt`, `axis_full_fails`). Shared out passes on every lattice
at every split (`axis_shared_conserves`). The head's test itself (every one-place sending, every
share one) is equivalent on this lattice to "every ring heard at factor one" (`axis_conserves_iff`),
because the place on each ring's diagonal casts wholly onto that ring.

**3. Shared out, any store, the threshold is at least one on every lattice (proved).** With the
reply shared out, any resting share profile between zero and one (shares may depend on the state),
and an answer in C-044's class with slope `γ ≤ 1`, the only resting state is silence
(`shared_rest_silent`); for C-052's whole system with any patch at each cell and any positive way of
counting what arrives, every resting state is nowhere negative and is silence
(`countSys_fixed_nonneg`, `count_no_lit`), round the axis on every lattice at every split
(`axis_count_no_lit`). The threshold of at least one survives every refinement. (Per unit of surface
the reply lit the cone at any positive gain once the lattice was fine enough: C-059
`axis_switch_eventually`, C-061 `lit_dens_eventually`.)

**4. The family store counting per unit of surface (the counting is W-098; the store law and the answer are not his), under the shared-out reply: a bracket on every lattice (proved), and a
shape change (floats).** For C-049's family patch counting arrivals per unit of surface (`densSys`),
reply shared out, answer `γ b/(1 + b)`:
* if every ring's factor is at least `m > 0`, a resting state of the whole system (stores
  included) with every place sending at least `√(λ/(κ m))` exists for every `γ ≥ 1 + 2√(λ/(κ m))`
  (`dens_lit`, `dens_lit_atRest`); at an even split `m = 1/2` on every lattice
  (`surf_hearing_ge_half`), so **`γ ≥ 1 + 2√(2λ/κ)` lights the cone on every lattice**
  (`dens_lit_half`; 3.828 at `κ = λ = 1`); at any split `0 < p < 1`, `m = min(p, 1 − p)/2`
  (`dens_lit_any`);
* if every ring's factor is at most `M`, silence is the only resting state while
  `γ < 1 + 2√(λ/(κ M))` (`dens_no_lit`); at an even split `M = n/2` (`surf_hearing_le_half`), so on
  `n` rings **silence only while `γ < 1 + 2√(2λ/(κ n))`** (`dens_no_lit_half`);
* on the one-ring lattice the two ends meet: the least gain is exactly `1 + 2√(2λ/κ)` at every split
  (`dens_one_sharp` with `dens_lit_half`), so the upper bound cannot be lowered for every lattice at
  once.

Floats (`least_gain.py`, `least_gain.log`; for `n = 24` `least_gain_n24.py`, `least_gain_n24.log`;
`κ = λ = 1`, even split; not proofs) for the least gain with a lit resting state:

| rings `n` | 1 | 2 | 3 | 4 | 6 | 8 | 12 | 16 | 24 |
|---|---|---|---|---|---|---|---|---|---|
| least gain, store per unit of surface | 3.8284 | 3.4458 | 3.3664 | 3.3409 | 3.3249 | 3.3195 | 3.1333 | 2.9889 | 2.8119 |
| proved lower end `1 + 2√(2/n)` | 3.8284 | 3.0000 | 2.6330 | 2.4142 | 2.1547 | 2.0000 | 1.8165 | 1.7071 | 1.5774 |
| store per unit of feed | 3.0000 | 3.0000 | 3.0000 | 3.0000 | 3.0000 | 3.0000 | 3.0000 | 3.0000 | (3, proved) |

The head's floats (3.45, 3.34, 3.32, 2.99, 2.81 at 2, 4, 8, 16, 24) are confirmed with an iteration
cap 25 to 50 times longer. The shape changes between 8 and 12 rings (`lit_shape.py`, `lit_shape.log`): up
to 8 rings the lit state at the least gain is spread over the whole cone (every place sends between
0.93 and 1.93 at `n = 8`, `γ = 3.33`); at 12, 16 and 24 rings it is gathered at the ring nearest A, whose
store counts `n/2` times what arrives and so fills (at `n = 16`, `γ = 3.0` the places casting onto
that ring send about 0.6 to 0.97 and every other ring's share is about 0.02), and the spread state
is found again at `γ = 3.4` (at `n = 16` every place then sends at least 1.2). Just above the
proved bound (`γ = 3.8285`) every place sends at least 1.98 at `n = 16` and `n = 24` and 1.42 at
`n = 1`, above the proved floor `√2`. So the amplification at A that the shared-out reply removes
from the reply comes back, more weakly, through counting arrivals per unit of surface. Where the
least gain goes as the lattice is refined is not proved; a heuristic for the gathered state (each
place of the column casting across sends `1 − p = 1/2` onto the filled ring) points to
`1/(1 − p) = 2`, consistent with the falling floats but not checked beyond 24 rings.

**5. The store counting per unit of feed: the least gain is exact for every shape (proved).** On
any lossless medium, C-070's per-unit-of-feed store with the shared-out reply has silence as its only
resting state of any shape while `γ < 1 + 2√(λ/κ)` (`feed_no_lit`); C-070 had this for level resting
states only, with a lit level state at and above that gain.

## What Will approved, what follows, what the carriers say, what Lean checks

* **Will approved.** W-095: his sentence "whatever energy the cone doesn't reflect, it absorbs" as
  an open conjecture of the surface (formal integration and test open). W-097: the surface adds up
  what arrives by the two arms. W-098 (as recorded in this working copy's `theory/APPROVALS.jsonl`,
  uncommitted at the time of this run, by the other agent working on `theory/`): the surface counted
  all the way round, stores that respond to arrivals per unit of surface, an even split, arrivals
  that add; its binding note says it is **not** his word for any reply rule. So the reply rule this
  run decides by mathematics is still open as a ruling; the store **law** (C-045's family, share
  equal to the store, hardening) and the answer law are unapproved hypotheses, not his choice; only
  the counting (per unit of surface) and the split are his.
* **Research consequence (this run).** Every theorem above, with proof status only. The step from
  W-095 to "the total heard must equal the total sent back" is the brief's reading.
* **Carriers.** None edited. Candidate for the head, not adopted: a candidate record stating that
  among reply weights only the shared-out one conserves (statement 1), with the consequences 2 to 5.
  Possible staleness to check: records stated round the axis under the per-unit-of-surface reply
  (C-059's "no threshold round the axis", C-061's density-count results) describe a reply that
  creates at A and loses at the rim; W-098's note says those records are "on the theory's chosen
  branch, each under its own encodings and its own reply", which stays true, but their results do
  not carry over to the shared-out reply (statement 3 contradicts "no threshold" there).
* **Lean verifies.** The 127 declarations of `Obelisk.ReplyConservation` (73 named theorems and
  definitions plus proof auxiliaries), with the axiom report below. Lean does not verify the floats,
  the shape observation, the heuristic limit, or the reading of W-095.

## The theorems (name, plain statement, hypotheses)

**1. Any finite medium** (`X` places, `S` cells, all finite; `feed k = reach K a k = Σ_x a x K x k`).
* `total_heard (K a w R)`: `Σ_x a x · heard K w R x = Σ_k hearing K a w k · R k`, where
  `heard K w R x = Σ_k K x k · w k · R k` and `hearing K a w k = w k · feed k`. No hypotheses.
* `conserves_iff`: (total heard = `Σ_k R k` for **every** `R`) iff `hearing k = 1` at **every** cell.
* `conserves_fed_iff`: (for every `R` that is zero at the unfed cells) iff `hearing k = 1` at every
  fed cell.
* `arrive_zero_of_feed`, `conserves_of_fed`: with `K ≥ 0`, `a > 0`, if every fed cell is heard at
  one then every reply `R k = ρ k · arrive K a e k` produced by any sending `e` and any shares `ρ` is
  conserved.
* `conserves_sent_iff` (`K ≥ 0`, `a > 0`): conservation for the replies of every one-place sending
  (`onePlace y`) with every share profile iff every fed cell is heard at one. `shared_only`: such a
  weight equals `sharedW = 1/feed` at every fed cell. `shared_hearing`, `shared_conserves`: the
  shared-out weight conserves every sending's reply.
* `replyT`, `sharedT_eq_replyT` (rfl), `replyT_apply`, `replyT_total`: the round trip with reply
  weight `w` returns to `x` exactly what `x` hears of the reply the sending produces; C-070's
  `sharedT` is the case `w = 1/feed`.
* `sent_eq_arrive` (lossless), `balance` (lossless), `balance_shared` (`K ≥ 0`, lossless, `a > 0`):
  the bookkeeping sent = heard + kept + imbalance, the imbalance zero shared out.

**2. Round the axis** (C-059's lattice: `n` rings, places `Place n` weighted by `volP`, sharp casting
`coneK p`, `wA n k = 1/area n k`; `hq k = k + 1/2`).
* `wcast`, `reach_axis`: `feed k = reachE n p k / n³`, `reachE = p q² + (1 − p)(n² − q² − 1/4)/2`.
  `reachE_pos`, `axis_fed` (`0 ≤ p ≤ 1`): every ring is fed.
* `surf_hearing`: per unit of surface, `hearing k = reachE/(n q)`. `surf_hearing_half`: at
  `p = 1/2`, `(q² + n² − 1/4)/(4 n q)`. `surf_hearing_A` (`n ≥ 1`): `(1 − p) n + (2p − 1)/(2n)` at
  the ring nearest A. `surf_hearing_rim` (`n ≥ 1`): `p + (1 − 2p)/(2n)` at the rim.
  `surf_hearing_rim_lt` (`n ≥ 1`, `p ≤ 1`): the rim's factor is at most `1 − 1/(2n)` and below one.
* `surf_hearing_anti` (`k < l`, `p = 1/2`): strictly falling from A to the rim.
  `surf_hearing_ge_half`, `surf_hearing_le_half` (`p = 1/2`): every factor between `1/2` and `n/2`.
  `surf_hearing_ge` (`0 ≤ p ≤ 1`): every factor at least `min(p, 1 − p)/2`.
* `surf_not_const` (`n ≥ 3`, any `p`): the factor is not the same at every ring.
  `surf_const_two`: with two rings and `p = 3/4` both factors are `5/8`.
* `full_hearing`: heard in full, `hearing k = ((3p − 1) q² + (1 − p)(n² − 1/4))/(2n³)`.
  `full_hearing_lt` (`0 ≤ p ≤ 1`): below `1/n`. `full_level_iff` (`n ≥ 2`): level exactly when
  `p = 1/3`.
* `diag`, `coneK_diag`, `one_place_heard`: a one-place sending (share one) sends `volP y` and is
  heard at `volP y · Σ_k coneK p y k · hearing k`. `axis_conserves_iff` (any `p`, any `w`): the
  head's test passes iff every ring is heard at one. `axis_shared_conserves` (`0 ≤ p ≤ 1`): shared
  out passes. `axis_surface_fails` (`n ≥ 1`, `p ≤ 1`), `axis_full_fails` (`0 ≤ p ≤ 1`, a ring
  exists): both fail. `axisT_eq_replyT` (rfl): C-059's `axisT` is the round trip with `w = wA`.

**3. Shared out, any store.**
* `shared_rest_silent` (`Response g γ`, `γ ≤ 1`, `K ≥ 0` lossless, `a > 0`, `0 ≤ ρ ≤ 1`, `e ≥ 0`
  fixed by `loopMap (sharedT K a ρ) 0 g`): `e = 0`.
* `countSys M a ω P g` (definition): C-052's system with `K x k = a x M x k / ω k` (the store counts
  arrival per unit of `ω k`) and `R k x = M x k ω k / feed k` (the reply, in the units of what
  arrived, shared out). `countSys_arrivals`: the counted arrival is `arrive/ω`.
  `countSys_sendMap` (`M ≥ 0`, `a > 0`, `ω > 0`, `e ≥ 0`): the system's map is the shared-out loop
  with shares `(P k).restShare (counted arrival)`. `countSys_fixed_nonneg` (also `Response g γ`):
  every resting state is nowhere negative.
* `count_no_lit` (`M ≥ 0` lossless, `a > 0`, `ω > 0`, any patches, `Response g γ`, `γ ≤ 1`): every
  resting state is silence. `axis_count_no_lit`: the same round the axis, every lattice, every split
  `0 ≤ p ≤ 1`, any positive `ω`.

**4. The family store counting per unit of surface** (`densSys n p hκ hl γ =
countSys (coneK p) volP (area n) (fun _ => famPatch hκ hl) (answer γ)`; `κ, λ > 0`).
* `famPatch_restShare`: the resting share at counted arrival `I ≥ 0` is `κ I/(κ I + λ)`.
  `dens_arrivals_level`: a level sending `u` is counted at ring `k` as `u · hearing k`.
* `dens_level_up` (`0 ≤ p ≤ 1`, `m > 0` below every factor, `q > 0`, `κ m q² = λ`,
  `γ ≥ 1 + 2q`): the level sending `q` is pushed up.
* `dens_lit` (`0 ≤ p ≤ 1`, `m > 0` below every factor, `γ ≥ 1 + 2√(λ/(κ m))`): a resting state
  with every place between `√(λ/(κ m))` and `γ`. `dens_lit_atRest` (same, any `τ ≠ 0`): it is a
  rest of the whole system (C-052's `AtRest`) with each store at its resting value.
* `dens_lit_half` (`γ ≥ 1 + 2√(2λ/κ)`, `p = 1/2`, every `n`), `dens_lit_any` (`0 < p < 1`,
  `γ ≥ 1 + 2√(2λ/(κ min(p, 1 − p)))`, every `n`).
* `dens_no_lit` (`0 ≤ p ≤ 1`, `M > 0` above every factor, `γ ≥ 0`, `γ < 1 + 2√(λ/(κ M))`): every
  resting state is silence. `dens_no_lit_half` (`n ≥ 1`, `p = 1/2`, `γ < 1 + 2√(2λ/(κ n))`).
* `surf_hearing_one`, `dens_one_sharp` (`n = 1`, `0 ≤ p ≤ 1`, `0 ≤ γ < 1 + 2√(2λ/κ)`): silence only.

C-061's density count multiplies the counted arrival by a scale `sc`; in `densSys` the scale is one.
Every statement of section 4 holds with `κ · sc` in place of `κ` (the scale only multiplies the
uptake) (by reading the definitions; not proved in Lean), and section 3 covers any scale directly through `ω = area/sc`.

**5. Per unit of feed.** `feed_no_lit` (`Nonempty X`, `M ≥ 0` lossless, `a > 0`, `κ, λ > 0`,
`0 ≤ γ < 1 + 2√(λ/κ)`): every resting state of C-070's `sharedSys M a (famPatch …) (answer γ)` is
silence.

## What is not proved

* The least gain of the store counting per unit of surface on each lattice: only the bracket
  `[1 + 2√(2λ/(κ n)), 1 + 2√(2λ/κ)]` at an even split (exact at `n = 1`); its value for `n ≥ 2`, its
  limit as the lattice is refined, the heuristic `1/(1 − p)`, and the change of shape between 8 and
  12 rings are floats only.
* Anything about runs: whether the lit states are reached, stable or attracting; how many there are.
* Stores that do not harden: `count_no_lit` takes each C-052 patch at its chosen resting store;
  `shared_rest_silent` covers any resting share profile in `[0, 1]`, so the threshold of at least
  one does not depend on that choice. Shares above one are outside both.
* That conservation of the total heard is the right formal reading of W-095, and anything about
  absorbed energy becoming work that changes the interior structure: not encoded.
* Other place weights or units. Per unit of surface and heard in full depend on the units of area
  and volume (the constants `√2` and `2π` are dropped, as in C-059); a change of units rescales their
  factors. From three rings on, per unit of surface is never level, so no units make it conserve;
  heard in full is level only at `p = 1/3`, at a value `(n² − 1/4)/(3n³)` that changes with `n`, so
  units can make it conserve on at most one lattice. The shared-out reply conserves in every unit.
* The step in `theory/proofs/reproduce.sh`: not added (the brief keeps that file to the head). The
  lines in the house pattern would be:
  `echo "project-build: compiling out-of-root module ReplyConservation (tracker #211)"`,
  `lake build Obelisk.ReplyConservation`, `echo "axiom-report: check/ReplyConservationAxioms.lean"`,
  `lake env lean check/ReplyConservationAxioms.lean`.
* `lake build` was not run (forbidden by the brief); see below for what was run instead.

## False or imprecise as the head stated it

1. (1)'s corollary "equals `Σ_k R k` for every `R` exactly when `w k · feed k = 1` for every cell with
   positive feed": for literally every `R` it needs every cell, since a reply at a cell nobody feeds
   is never heard (`conserves_iff`); the fed-cell form holds for replies zero at the unfed cells,
   hence for every reply a sending produces (`conserves_fed_iff`, `conserves_sent_iff`). Round the
   axis every ring is fed, so nothing changes there.
2. (2) "not constant for `n ≥ 2`": true at an even split (`n/2` against `1/2`). At other splits it is
   not constant from three rings on, but with two rings at `p = 3/4` both factors are `5/8`
   (`surf_const_two`). Per unit of surface fails to conserve at every split anyway (rim below one).
3. Heard in full "does not conserve": true in the lattice's units on every lattice, but at
   `p = 1/3` its factor is the same at every ring (`full_level_iff`).
4. "A per-unit-of-feed store gives exactly `1 + 2√(λ/κ) = 3` by `ReplyCount.fold_gain_iff`": C-070
   proves it for level resting states; that no lit state of another shape exists below it was not
   proved. It is now (`feed_no_lit`).
5. "The store Will chose (the family's hardening store counting arrivals per unit of surface …)":
   W-098 is his word for the counting (per unit of surface) and the even split; the family's store
   law and the answer law are not his choices.
6. The head's floats are right to the digits given (re-run with a cap of 100,000 to 200,000 steps
   instead of 4,000).

## Axiom report

`axioms.log`: all 127 declarations the module adds (environment scan, proof auxiliaries and
equation lemmas included), by two routes with identical output: the check file run against a
scratch olean of the module, and a scratch copy of the module with the `#print axioms` lines
appended. 83 depend on `[propext, Classical.choice, Quot.sound]`, 10 on `[propext, Quot.sound]`, 34
on `[propext]`; none names any other axiom; no `sorryAx`. The module contains no `sorry`, `admit`,
`native_decide`, `axiom` or `instance` (it names no instances; the one local `Nonempty` hypothesis
is a `have`).

## Build receipt

`build.log` (`build_and_check.sh`): Lean 4.34.0 (commit `293d5d0c0c3f3dded4688b3ccd6a33939ac5102b`),
Lake 5.0.0-src+293d5d0, toolchain `leanprover/lean4:v4.34.0`; working-copy HEAD `b7a8733e` on
`claude/head-b7231f99-20261113`, the module and check file uncommitted; module sha256 `66e1aa37b7df9f746639545326c9ed887735511c08626374bbc033b649723f6b`,
check file sha256 `3dd099a02d3cc0a4b042e4192d3babb32e51b174c3c9d7c40e7193b228557899`. Command `lake env lean Obelisk/ReplyConservation.lean` in
`theory/proofs/lean`: exit 0, 0 messages (no errors, warnings or infos), about 9 s; no Lake jobs (a
single-file compile against the working copy's existing oleans; none of the seven Lean files modified
in this working copy by others is in the module's import chain of 42 modules). The olean for the
check-file route was written to the scratchpad, never into `.lake`. Nothing was downloaded or
installed. Log hashes: `build.log` sha256 `8768b21e3ba532cad2939cf374bee9c2a886df1ca3770fc39922021af20463df`, `axioms.log` sha256 `5213e182dba65261dda76cdca19d84be8389e5f46d87b8e2a99b12275cf7ced1`.

## How to check

From `theory/proofs/lean` with `~/.elan/bin` on `PATH`:
`lake env lean Obelisk/ReplyConservation.lean` (no output expected); after the head registers the
module, `lake build Obelisk.ReplyConservation` and `lake env lean check/ReplyConservationAxioms.lean`
(127 lines, only `propext`, `Classical.choice`, `Quot.sound`). Without registering:
`sh records/runs/20261113-reply-conservation/build_and_check.sh` reproduces `build.log` and
`axioms.log` (set `SCR` to a scratch folder); `scan_decls.sh` regenerates the check file's list.
Fractions: `python3 closed_forms.py` checks every closed form of section 2 and the conservation
identity in exact arithmetic for `n ≤ 12` and six splits (`closed_forms.log`: all checks passed).
Floats: `python3 least_gain.py [n …]`, `python3 least_gain_n24.py`, `python3 lit_shape.py n:γ …`.

## Files

* `theory/proofs/lean/Obelisk/ReplyConservation.lean` (new)
* `theory/proofs/lean/check/ReplyConservationAxioms.lean` (new)
* `records/runs/20261113-reply-conservation/`: `brief.md`, `RESULTS.md`, `build.log`, `axioms.log`,
  `build_and_check.sh`, `scan_decls.sh`, `closed_forms.py`, `closed_forms.log`, `least_gain.py`,
  `least_gain.log`, `least_gain_n24.py`, `least_gain_n24.log`, `lit_shape.py`, `lit_shape.log`

*Note 2026-11-13 (agent-written; alpha-trion for the head session `b7231f99`, tracker #211, workstream P5):* after review R1 (`records/runs/20261113-trunk/review.md`), the heading of section 4 (finding 262) and two wording points (finding 268: "let one place send one unit"; the `κ · sc` reading marked as not proved in Lean) were changed in place. No proof or float changed.
