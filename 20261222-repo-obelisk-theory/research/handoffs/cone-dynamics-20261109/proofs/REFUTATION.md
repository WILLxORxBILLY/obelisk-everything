# What would prove the law wrong

Agent-written 2026-11-09, 17:20 to 17:40 CST, on Billy's words "then why dont you fucking work on shit instead of just list off things that it is not" (about 17:20). Nothing here was fitted. No data were touched. Every record is simulated by the law itself. No file outside `notes/refutation-20261109/` was changed. The law's code in `notes/model-update-20261109/py/` was imported read-only.

**The question it answers.** Before a doctoral panel, the first question about a law with about 18 free constants is: what result would prove it wrong? This file sorts what the law does into three groups:
- **Forbidden:** what it cannot do for any value of its constants. These are proved.
- **Predicted:** what it does across nearly all of its constant space. These are checked by sweep.
- **Not predicted:** what depends on the constants, and so is no prediction at all.

The law is the one in `UNIFIED-MODEL-20261109.md` §5, with its canonical options: close-then-open, multiplicative excitation, product gate, and the gated clock with k₀ = 0.

**Correction, 2026-11-09 about 17:50 CST.** The first version of this file wrote "place" and "the same places". That read the law's cells as regions. Nothing in the law or in Billy's words makes them regions: the ring is the compass of the system's exchange loop (UNIFIED §3.4, §5.1), and what a cell is in data is open (§8.1). His words (about 17:45): "who ever even said that all of these cases are mediated by region? ... idk why we would expect this to be some sort of variable that travels". Every "place" now reads "cell", "ring" or "system". No number changed.

**Read with `ASSUMPTIONS.md`** (written about 18:00 CST). E2 to E7 rest on agent choices that Billy has not ruled on:
- locality on the compass;
- identical cells;
- a fixed population;
- fatigue wearing off only in moments;
- the counter as a second species.

E5's "closes for good" is a property of those choices as much as of his words.

**Billy's rulings of 2026-11-09 18:08 CST** (verbatim in `notes/reconciliation-20261107/DECISIONS.md`; this update agent-written, about 19:06 CST). He ruled on four of those choices:
1. **Two timescales.** Fatigue and the resting gates relax per calendar window. The wave state, refractory counts and the order still step only on moments, with k₀ = 0.
2. **Two symmetric poles.** Either side can be triggered, and each answers the other's newly read content.
3. **Constants per sector or per cell.**
4. **Optional longer-range links.**

The law's code now has these as defaults (`notes/model-update-20261109/UNIFIED-MODEL-20261109.md` §5, §6.8). Everything below §0′ was written for the law as it stood before 18:08, and it still holds for that law: `py/sweep.py`, `recovery.py` and `longrun.py` now pin it (`law="record"`), and arms A to C of the recovery run reproduced `runs/recovery-1.jsonl` row for row (1,200 of 1,200). Where the rulings change a result, the section says so under **Since 18:08**.

## 0′. The answer since the rulings of 18:08

1. **The ring now recovers in calendar time, with no moment of uptake.**
   - Across a quiet gap no moment ticks, and activity, refractory counts and the order stay exactly as they were. Fatigue and gates relax once per calendar window. This is proved (`UNIFIED` §6.8, TT1).
   - Arm E of the recovery run ran Ruling 1 from the start, with the poles as before. After 400 quiet windows the repeat trigger drew a median 1.035 of the first episode, with 100 of 125 runs at 90% or more. After 40 quiet windows the median was 0.071.
2. **So E1 and E5 no longer refute anything.** E1 holds for the wave state, but not for fatigue and gates. A movement re-surging at a comparable size after a quiet period is now allowed.
   - What a repeat-trigger record can test instead: response size must depend on the length of the quiet gap, on the calendar scale τ_F^cal (declared 100 windows, not fitted). It is the opposite of E1's data test. A monotone rise is not proved.
3. **E4 is now symmetric.** Whichever pole is triggered, the other cannot move before the triggered pole's first firing reaches it (β = ∞, G < θ; `UNIFIED` §6.8, SP2). A counter-mobilisation first is therefore allowed when the counter side is triggered.
4. **New, from the symmetric poles at the declared constants** (`notes/model-update-20261109/diag-symmetric-poles.log`). With κ_MK = κ_K = 0.5, the 18:08 default, the two poles relight each other.
   - One trigger gave about 1,700 movement firings in 300 moments, against 290 under the law before. That is near the refractory ceiling of 6 per moment.
   - Under every 18:08 default (arm F), only 54 of the 240 first episodes ended within 150 windows.
   - At κ_MK = 0.1 the episode keeps about its old size.
5. **E2 and E3 stand** at the default links. With a link of range d, E2's speed becomes d cells per moment.

## 0. The answer in plain words (written 17:20 to 17:40, for the law before 18:08)

1. **The law has no recovery in calendar time.** When the ring goes quiet, its state freezes exactly: fatigue, gates and memory, for as long as it stays quiet. A second trigger a week later or ten years later meets the same state. This is a theorem (E1), and it follows directly from Billy's clock: "when only unpersuadable noise occurs, Δs_t → 0 and the wave state freezes in moment-space without decaying across quiet calendar time" (12:52).
2. **So one big surge closes the ring to the movement for good.**
   - Repeat the original trigger, same cell and same strength, after an episode that ended. In the 481 runs whose first episode ran past 120 movement firings (about five laps), the repeat drew a median of 0.4% of the first response, and 439 of the 481 drew under 10%.
   - That holds after 400 quiet windows, the same as after one.
   - It still holds with a small outside event in every one of those 400 windows: median 0.6%.
   - Only version 8's old clock, where moments tick with calendar time (k₀ > 0), brings the ring back: median 31% after 400 windows.
3. **The other way an episode ends is that it never ends.** Of 150 waves still running at 150 windows, 100 were still running at 1,500, at a low steady rate (median 1.8 movement firings per window).
   - So after a triggered surge the law has two outcomes: a ring that goes dark and stays closed, or a slow circulation that never stops.
   - It has no outcome in which a movement surges, goes quiet, recovers and surges again at a comparable size.
4. **This is the law's sharpest refutable prediction.** Its gated clock produces it, and so do Billy's words of 12:52. Suppose a real record shows the same movement re-surging at comparable size in the same system after a quiet period, with no outside activity in between to tick the clock. Then the law, as specified, is refuted.
   - The choice it forces: do fatigue and gates relax in calendar time, or only in moments of uptake? That is a new question, close to D-26 ("one clock or two"), which asks about the speed limit, not about recovery.
   - Recovery needs either a second clock that runs in calendar time, or k₀ > 0. Which one is Billy's ruling. This file does not choose.
5. **Four things are forbidden outright** (E1 to E4): spread faster than the light cone allows; more firings in a window than refractoriness allows; any change across a quiet gap; and, with no noise and load below threshold, a counter-reaction anywhere before the movement's first firing.
6. **Direction is a strong tendency, not a prediction.** It was not proved.
   - The quadrants light in strictly reversed loop order in 0 of 1,507 noise-free runs and 8 of 744 noisy ones.
   - But they light in strict loop order in only 768 of 1,507 noise-free runs.
   - The summed phase of the quadrant record turns in loop order in 1,270 of 1,507.
7. **Whether a trigger ignites (2,251 of 3,000) and whether an episode ends are set by the constants.** They are not predictions.

## 1. The sweep

`py/sweep.py`, 3,000 runs (seeds 1000000 to 1002999), output `runs/sweep-1.jsonl`.
- Each run draws every constant independently from a range wider than the declared values (the table below).
- It delivers one outside event, the trigger, at a random cell in window 0 through the gated clock (`clock_gate.GatedClock`). The event waits for the first tick, as the clock specifies.
- It runs windows until the ring is dark with nothing waiting, or for 150 windows.
- If the ring went dark, it runs a quiet gap of 1, 5 or 40 windows, then the same trigger again (episode 2).
- Each episode is scored on what data could see: movement and counter counts per quadrant (cells 6q to 6q + 5) per calendar window, plus the true ticks where a check needs them.

| Constant | Declared (UNIFIED §5.9) | Swept |
|---|---|---|
| χ | 0.5 | 0.05 to 0.95 |
| G (load) | 0 or 0.3 | 0 (half the runs) or 0 to 0.5 |
| θ | 0.9 | 0.6 to 1.4 |
| R | 3 | 2, 3, 4, 5 |
| τ_F | 100 | 20 to 400 (log-uniform) |
| φ | 0.15 | 0.02 to 0.4 |
| κ_E | 0.05 | 0 to 0.3 |
| κ_K | 0.5 | 0.1 to 1.5 |
| β | 20, 10, 6, 4, ∞ | ∞ (two thirds), else 6, 10, 20 or 40 |
| π₀, α, κ_π | 0.3, 3, 0.1 | 0.05 to 0.9; 0.5 to 6; 0 to 0.5 |
| γ, λ | (0.05, 0.05) or (0.2, 0.2) | each 0.01 to 0.5 |
| κ, S_max | 0.25, 6 | 0.1 to 0.6; 3 to 8 |
| trigger | 2.0 | 1 to 4, at a random cell |

Ignition: in 2,251 runs the movement reached all four quadrants (the "waves"). In 645 runs nothing fired after the trigger's own window.

## 2. Forbidden: proved for every value of the constants

Notation as in UNIFIED §5. A window t runs Δs_t = min(S_max, N_t) moments, with N_t ~ Poisson(κU_t) and k₀ = 0.

**E1. No change across a quiet gap.**

*Claim.* If at the start of window t the persuasive uptake U is 0 and no outside event is waiting, then the whole state is the same at the start of window t + W, for every W ≥ 0, as long as no event arrives. The state means activity, refractory counts, fatigue, π, perception and the order.

*Proof.*
- U_t = 0 and nothing waiting give rate κU_t = 0, so the clock ticks N_t = 0 moments. `GatedClock.poisson` returns 0 without drawing; the regular clock adds 0 to its accumulator.
- Every state variable changes only inside a moment (§5.1 to §5.7), so none changes.
- U_{t+1} is computed from the same state, so it is again 0, and the claim follows by induction. ∎

*Corollary.* The response to an event at window t + W has the same distribution for every W, given the history up to t.

*Checked:* in all 1,575 runs whose ring went dark, the state was bitwise unchanged across the gap and no moment ticked (`frozen_over_gap`).

*Data test.* Among repeat triggers in the same system, response size must not depend on the length of the quiet gap before them. A trend in which longer quiet gaps give larger responses refutes the law together with P-Mom and k₀ = 0.

**Since 18:08 (Ruling 1).** E1 holds for the clock of before (`calendar_relax=False`). Under the law since 18:08 it holds for the wave state only.
- No moment ticks. Activity, refractory counts, the order and its reads, and the moment index stay frozen.
- Fatigue falls by (1 − 1/τ_F^cal) per window, and each gate moves λ^cal of the way back to its baseline.
- Proof and checks: `UNIFIED` §6.8, TT1 to TT4. In the recovery run the wave state was frozen in every arm-D, -E and -F run (240, 125 and 54 runs).
- So the data test above is reversed: gap length should matter.

**E2. The light cone, in calendar windows.**

*Claim.* Take β = ∞ and G < θ, with outside events only where they are delivered. Then a cell at ring distance d from every delivered event and every earlier firing cannot fire before d moments have passed. So it cannot fire before window ⌈d/S_max⌉ after the delivery window.

*Proof.*
- A dark unit with no lit neighbour has margin G + π·κ_E·n_all − θ − F at most. For movement, G + π·κ_E·n_all − θ − F. For the counter, G + π·κ_K·n_M − θ − F.
- n_all and n_M at cell i at moment s count deposits made at distance d at moments s − d (§5.2), so they too arrive at one cell per moment.
- With G < θ and no deposit yet arrived, the margin is negative, and at β = ∞ the unit does not fire.
- So every firing is at distance at most 1 from a firing or deposit of the moment before: one cell per moment at most. A window holds at most S_max moments. ∎

*Checked:* 0 violations in 1,507 noise-free waves. In noisy waves the claim fails, as it must: 41 of 744 waves had a spontaneous firing outrun the cone. The rate of spontaneous firing per eligible unit per moment is at most σ(β(G − θ)).

*Data test.* After a declared trigger, the quadrant opposite it cannot light earlier than the cone allows. This needs S_max and what a cell is in data, which is a §8.1 ruling. It is a test of the measurement design as much as of the law.

**E3. Refractory caps.** A cell fires at most ⌈N_t/(R+1)⌉ times per species in a window. If it fires in window t, it cannot fire in window t + 1 when N_t + N_{t+1} ≤ R + 1 (CLOCK-ALIASING A5, `clock_gate.forbidden_firings`).
- With only S_max known, a quadrant of 6 cells shows at most 6⌈S_max/(R+1)⌉ firings per species per window. For the declared values that is 12.
- *Proof:* r ← R on firing, and only units with r = 0 can fire (§5.6, §5.7). ∎
- *Checked:* 0 forbidden firings and 0 cap violations in all 2,251 waves, both species, every constant setting.

**E4. The counter-reaction does not come first.** With β = ∞ and G < θ, no counter unit anywhere fires before the moment after the first movement firing that it can read.
- *Proof:* before any movement deposit reaches cell i, n_M(i, ·) = 0. Before any counter unit has fired, the counter's exchange is 0. So the counter's margin is G − θ − F_K < 0, and it does not fire. A movement deposit made at moment s is read at distance d at moment s + d at the earliest, and acts on the firing at s + d + 1. ∎
- In windows: the counter's first window is never before the movement's first window.
- *Checked:* noise-free 1,505 of 1,505 waves with any counter firing; noisy 742 of 744.
- *Not a prediction:* the order within one quadrant. There the counter lit first in about half the waves (per quadrant, counter never first: 776 of 1,505 noise-free), because a counter front, once lit, runs on its own exchange and can enter a quadrant before the movement does.
- *Data test:* at the scale of a whole system, a counter-mobilisation whose first surge comes before the movement's first refutes the law without noise. The noisy law allows it at the spontaneous rate.

**Since 18:08 (Ruling 2).** Either pole can be triggered.
- E4 holds with the species exchanged: the pole not triggered cannot fire before the moment after the triggered pole's first firing that it can read (`UNIFIED` §6.8, SP2, proved and checked both ways).
- With the movement triggered, as in the sweep, E4 is unchanged. With the counter triggered, the counter comes first by construction.
- So the data test needs a declared trigger with a declared side.

## 3. Predicted: holds across nearly all of the constant space (checked, not proved)

**E5. Exhaustion, and no recovery without moments.** Episodes that ended, with the same trigger repeated after the gap (`runs/sweep-1.jsonl`, 861 waves):

| First episode, movement firings | Runs | Repeat < 10% of first | Repeat reached all four quadrants | Median repeat/first |
|---|---|---|---|---|
| up to 30 (about one lap) | 115 | 44 | 64 | 1.000 |
| 31 to 60 | 89 | 60 | 24 | 0.023 |
| 61 to 120 | 176 | 136 | 31 | 0.014 |
| over 120 | 481 | 439 | 57 | 0.004 |

By gap length the medians were 0.014 (1 window), 0.013 (5) and 0.010 (40). By E1 the gap length cannot matter; the small differences come from the different constants drawn.

**What brings the ring back** (`py/recovery.py`, `runs/recovery-1.jsonl`). The first 240 ended episodes with more than 120 movement firings were replayed exactly. Then one of five things happened before the same trigger again:

| Arm | Clock | Moments ticked in the gap (median) | Median repeat/first | Repeat ≥ 50% | Repeat reached all four |
|---|---|---|---|---|---|
| A: 400 quiet windows | the law, k₀ = 0 | 0 | 0.004 | 3 | 29 |
| B: 40 quiet windows | version 8 P5, k₀ = 1 | 42 | 0.004 | 10 | 34 |
| B: 400 quiet windows | version 8 P5, k₀ = 1 | 411 | 0.313 | 110 | 140 |
| C: 40 windows, one event of 0.5 per window | the law | 13 | 0.004 | 8 | 38 |
| C: 400 windows, one event of 0.5 per window | the law | 126 | 0.006 | 34 | 62 |

Why, in one line, partly proved: fatigue falls only per moment, F(s + k) = F(s)(1 − 1/τ_F)^k with no firing. Recovering from F to f* therefore takes at least τ_F·ln(F/f*) moments, a few hundred for the declared τ_F = 100. Under k₀ = 0 those moments must be paid for by uptake, and a closed, fatigued ring generates little: arm C ticked a median 126 moments in 400 windows.

**Since 18:08 (Ruling 1): the two-timescale arms** (`py/recovery.py` arms D to F; `runs/recovery-2.jsonl`, 2,640 records; table `runs/recovery-2-table.txt` from `py/analyse_recovery.py`; run 18:53 to 18:57 CST).
- The same 240 runs and seeds were used. Arms A to C were rerun with the law of before pinned, and all 1,200 rows equal `recovery-1.jsonl`.
- **D:** the recorded first episode, then quiet windows and the repeat under the clock with k₀ = 0 and calendar relaxation (`calendar_relax=True`). The poles are as before.
- **E:** Ruling 1 from the start. The first episode is rerun under the same law as its repeat, so E compares like with like.
- **F:** every 18:08 default from the start, symmetric poles included.

| Arm | Quiet windows | Runs with a repeat | Moments ticked in the gap (median) | Median repeat/first [quartiles] | Repeat ≥ 90% | Repeat ≥ 50% | Repeat < 10% | Repeat reached all four | Fatigue left after the gap (median) |
|---|---|---|---|---|---|---|---|---|---|
| D | 40 | 240 | 0 | 0.011 [0.003, 0.225] | 31 | 41 | 158 | 94 | 0.669 |
| D | 400 | 240 | 0 | 1.271 [1.026, 1.972] | 207 | 220 | 6 | 235 | 0.018 |
| E | 40 | 125 | 0 | 0.071 [0.004, 0.563] | 19 | 33 | 67 | 66 | 0.669 |
| E | 400 | 125 | 0 | 1.035 [0.917, 1.275] | 100 | 112 | 10 | 115 | 0.018 |
| F | 40 | 54 | 0 | 0.087 [0.000, 0.677] | 10 | 17 | 28 | 30 | 0.669 |
| F | 400 | 54 | 0 | 0.793 [0.074, 1.036] | 20 | 32 | 14 | 44 | 0.018 |

- The wave state was frozen across the gap in every D, E and F run.
- D's ratios above 1 come partly from calendar relaxation inside the repeat, which the recorded first episode did not have.
- In E, 115 of 240 first episodes were still running at 150 windows. In F, 186 were. Those runs have no repeat.
- The fatigue left is the declared factor (1 − 1/100)^W: 0.669 at 40 windows and 0.018 at 400.

**E6. The other end state: activity that never stops** (`py/longrun.py`, `runs/longrun-1.jsonl`). Of the first 150 waves still running at 150 windows:
- 50 ended between 167 and 1,500 windows;
- 100 were still running at 1,500, at a median 1.8 movement firings per window over the last 100;
- 68 of those 100 had no noise, and 44 had no load. The circulation sustains itself.

**E7. Direction** (waves; noise-free / noisy):
- strictly reversed loop order of first lighting, from the trigger's quadrant: 0 of 1,507 / 8 of 744;
- strict loop order: 768 of 1,507 / 333 of 744;
- weak loop order (ties allowed): 980 of 1,507 / 454 of 744;
- summed phase of the quadrant harmonic turning in loop order: 1,270 of 1,507 / 624 of 744.

That the reverse never occurs noise-free is the one direction result strong enough to state as a prediction. It is **not proved**.

## 4. Not predicted: set by the constants

- whether a trigger ignites a wave: 2,251 of 3,000;
- whether a wave ends within 150 windows: 861 of 2,251;
- the per-quadrant order of counter and movement (E4);
- the size of the first surge.

A test that rests on any of these tests the constants, not the law.

## 5. What this means for the open decisions

- **Ruled 18:08 (Ruling 1):** fatigue and gates relax in calendar time, and the wave state and the order only in moments. The rest of this item is the record as written before the ruling.
- **A new question, beside D-26 (one clock or two, about the speed limit):** do fatigue and gates relax in calendar time, or only in moments? With one clock, the gated moments of 12:52 with k₀ = 0, the law forbids calendar recovery (E1) and in practice closes the ring after one large episode (E5). Real records in which the same movement re-surges at comparable size in the same system would refute it.
- Three ways out exist, none ruled:
  - a second clock in which fatigue and gates relax with calendar time;
  - k₀ > 0, which is version 8's P5 and what arm B ran;
  - holding that exhaustion is real, so that a movement re-surges only through new cells. That needs a population that changes, which the fixed ring does not have.
- Each is a different law. Which one is his ruling.
- **§8.1 measurement rulings** (UNIFIED): E2 and E3 need what a cell is in data, and S_max in data terms. E1, E4 and E5 need only: what counts as the same system, a declared trigger, and the counter's series. So **E1 and E5 are the cheapest decisive tests the model has**. They need no parameter fitted, and they could be run on held-out episodes through the ml-pipeline gates once Billy says so.

## 6. Files

- `py/sweep.py`: the sweep.
- `py/analyse.py`: the tables in §§2 to 4.
- `py/recovery.py`: §3, E5's second table.
- `py/longrun.py`: §3, E6.
- `runs/sweep-1.jsonl` (3,000 runs), `runs/recovery-1.jsonl` (1,200), `runs/longrun-1.jsonl` (150).
- Since 18:08: `py/recovery.py` has arms D to F and writes `runs/recovery-2.jsonl` (2,640 records). `py/analyse_recovery.py` tabulates it into `runs/recovery-2-table.txt` and checks arms A to C against `recovery-1.jsonl`. `py/sweep.py` (`build`, `clock`, `law=`) and `py/longrun.py` pin the law of before by default.
- To reproduce the record: `cd notes/refutation-20261109/py && python3 -B sweep.py 3000 1000000 ../runs/sweep-1.jsonl && python3 -B analyse.py && python3 -B recovery.py ../runs/recovery-1-again.jsonl A,B,C && python3 -B longrun.py`. To reproduce the 18:08 arms: `python3 -B recovery.py ../runs/recovery-2.jsonl && python3 -B analyse_recovery.py`. Standard library only, Python 3.9.
- Note: run with no arguments, `recovery.py` writes `runs/recovery-2.jsonl`, and `longrun.py` still rewrites `runs/longrun-1.jsonl`.
- `CHECKSUMS.sha256`: every file here, written last.
