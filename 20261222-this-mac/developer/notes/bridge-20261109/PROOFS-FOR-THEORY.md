# Proofs for the theory track

Agent-written 2026-11-09 (CST), on Billy's order of about 14:36 (`ORDER.md` §5): what bears on the theory session is to be proved, and where a proof takes something away, an alternative that moves the model forward is to follow.

**What this file is.** Eight results, each a statement with its premises, a proof, and a check that runs on the theory track's own code (imported read-only; nothing there was changed, and the theory session has not been messaged). Two of them take something away from the law as it stands in `UNIFIED-MODEL-20261109.md`; each of those is followed by an alternative that passes the theory track's own check.

**Correction, about 15:05 CST, after Billy's "i thought i'd established that moments aren't necessarily defined by time" and "you should check the theory session again and make sure you aren't still missing something".** I was missing something. The theory track's premise P-Mom says the moment index is moments of persuasive uptake: with no uptake, no moment ticks and the state is frozen (`UNIFIED-MODEL` §2, §5.8, C1). In T2 and T7 I stepped moments on a ring where nothing was lit and nothing was waiting, and let noise fire there. That treats moments as time passing. Under P-Mom such a ring has no moments at all, so nothing can fire on it. T9 below proves that on the theory track's own clock, says which statements here it changes, and shows which it does not. T2 and T7 are restated; the declared run of T4 stands, by T9 part 3.

**Labels.** **[M]** proved here. **[N]** shown by running the theory track's code; not proved in general. **[R]** a reading.

**Checks.** `py/test_for_theory.py`, 21 tests, all passing; `py/test_canon_sync.py`, 6. One declared run: `PLAN-2-gate-check.md` (frozen before it ran), `py/run_gate_check.py`, `runs/gate-check.json`. No data; nothing fitted.

**Read against:** `UNIFIED-MODEL-20261109.md` §5.3, §5.4, §5.12, §6.6, §6.7, §7.3 and §10 as of 14:40, and `py/integrated_law.py`, `py/perceived_law.py`, `py/check_pi_persistence_2.py`. I have not read the rest of that file in full.

## 0. The answer in plain words

1. **A stray firing is not stopped by the law's gate.** A stray firing can only happen in a moment that something else's uptake has made tick (T9). When it does, under load 0.3, at a cell still at its baseline, it is passed on and runs. The reason the check gave for expecting otherwise, that the stray cell's gate "rests near π₀" with "g about 0.3", is not what the code does: the cell reads its own deposit at once, which opens its gate to 0.48, and the link carries 0.465. (T1, T2)
2. **While any wave runs, no cell rests below the passing threshold.** The order's read reaches every cell within 12 moments, so every firing anywhere opens every gate. The resting gate has a closed form: 0.75 (fast) and 0.91 (slow) against a threshold of 0.42. "A low resting gate behind the wave" is not available at the declared constants, at either rate. (T3)
3. **An alternative that does what was asked, on the theory track's own check.** Let new order content open a gate only together with persuasion: multiply, do not add. On the same seeds and the same measures, with fast closing, stray firings fall from 164 to 34 per run (the law: 127), and the trigger's own front lasts 253 moments of 290 on average (the law: 157; no gate: 123). With slow closing: 92 and 197. Both rates now pass both of the check's criteria. (T4)
4. **The perceived gate drops the sender's own gate, and with it the last brake.** Under §5.12, a stray firing in a ticking moment is passed on even with no load. Keeping the sender's channel in the link, beside the receiver's trust, stops that with no load; under load it needs the alternative of item 3 as well. It is §5.4's gate times the receiver's trust. Rechecked on the theory track's 15:10 code. (T7)
5. **The co-moving frame is time-homogeneous whether or not the front is steady.** §6.6 and §10 say otherwise. Proved, and checked on the law with noise. (T5)
6. **Two anchors are not enough if they are opposite.** §7.3's "at least two channels anchored" needs "not opposite each other". Checked on the law's own likelihood. (T8)
7. **Taking calendar windows for moments breaks the exact likelihood.** At the true parameters its score should average zero; on windows it is off by up to 27 standard errors. Rebuilding the moments from the windows is exact at zero noise for the movement species. Under noise it cuts the error and does not remove it. **This one is not mended**; what is still needed is said in T6.
8. **Moments tick only on uptake, and some checks have been stepping them in the dark.** On the theory track's own clock a ring with nothing lit ticks no moment and fires nothing, at any noise and load. Stepped without the clock, the same ring fires hundreds of times. So activity in runs with no trigger, and anything timed across dark moments, belongs to the stepping and not to the law. At the persistence check's own settings nothing fires after a run first goes dark, so that check's counts and survival are untouched. (T9)
9. **Withdrawn or not proved:** listed in §9. They are not to be relied on.

## T1. The order's read is a broadcast, and a cell hears itself first [M]

*Setting.* The law of `UNIFIED-MODEL` §5.2 and §5.3. Write n_all(i, s) for what cell i newly reads at moment s, and E_i(s) for the gate's excitation: lit neighbours + κ_π·n_all(i, s) + outside event.

*Statement.*
1. Every deposit is newly read by every cell exactly once: cell i reads cell j's deposit of moment u at moment u + d(i, j), with d the ring distance, at most 12.
2. So a cell newly reads its own firing in the moment it fires: n_all(i, s) ≥ 1 whenever cell i is lit at s.
3. So over any stretch of the record, the average of n_all at every cell equals the firing rate of the whole ring, apart from the last 12 moments.

*Proof.* The read is Q_read(i, s) = Q_A + Σ_j C_j(s − d(i, j)), with C_j cell j's cumulative deposits. Its increment at s is Σ_j (deposit of j at moment s − d(i, j)). Each deposit (j, u) appears in exactly one increment for each i, the one at s = u + d(i, j). For j = i, d = 0. Summing increments over time gives (3). ∎

*Check.* `test_T1_…` (two tests): on a noisy record every cell's read equals the sum the statement gives, exactly; a forced stray firing at a rested cell has gate π₀ + (1 − e^(−ακ_π))(1 − π₀) = 0.4814 at the moment it is lit, not 0.30.

## T2. When a stray firing is passed on [M]

*Setting, as corrected.* Cell j fires at moment s for no reason (noise), with no lit neighbour. It and its downstream neighbour are still at the baseline: no fatigue, gates at π₀. **This needs moment s to exist**, which under P-Mom needs uptake somewhere on the ring (T9): a wave elsewhere whose news has not yet reached these two cells, or an outside event waiting. On a ring with nothing lit and nothing waiting there is no moment s and no stray firing. (As first written this setting was "a ring at rest", which the law does not allow.)

*Statement.* At zero noise its downstream neighbour fires at s + 1 exactly when

[1 − e^(−α)(1 − π₀)] · [1 − e^(−ακ_π)(1 − π₀)] · w_f ≥ θ − G.

With the declared values (π₀ = 0.3, α = 3, κ_π = 0.1, w_f = 1.5, θ = 0.9) the left side is 0.965 × 0.481 × 1.5 = 0.697. So a stray firing between two cells at baseline is passed on for every load above **G = 0.203**. The closing rates γ and λ do not enter.

*Proof.* At moment s the receiver has one lit neighbour, so E = 1 and its gate is π₀ + (1 − e^(−α))(1 − π₀). The stray cell has no lit neighbour, but by T1 it newly reads its own deposit, so E = κ_π and its gate is π₀ + (1 − e^(−ακ_π))(1 − π₀). Rested cells have π_r = π₀, so γ and λ drop out. The receiver has not yet read the stray deposit (it is one cell away, so it arrives next moment) and has no fatigue, so its margin is the product of the two gates times w_f, plus G − θ. ∎

*In general.* A stray firing is passed on when the sender's gate is at least (θ − G + F)/(π_receiver·w_f), and the receiver's gate is at least 1 − e^(−α) = 0.95 because it has a lit neighbour. So the threshold for the sender's gate lies between 0.400 and 0.421 at load 0.3, and between 0.600 and 0.631 with no load.

*Check.* `test_T2_…` (three tests), on the theory track's code with one firing forced:
- load 0.3, both rates: the stray firing runs on for 30 cells, one per moment; the link's margin is +0.097 (the test forces the firing on an otherwise dark ring and steps moments without the clock, to isolate the two cells; it checks the margin and the formula, not that such a firing can arise there);
- no load: it is not passed on;
- sweeping π₀ from 0.02 to 0.90 at both loads, the code passes the firing on exactly when the formula says.

*What this takes away.* `check_pi_persistence_2.py` declared its expectation of suppression with this reason: "a stray firing at a quiet cell is not itself excited, so its gate rests near pi0 and its first relay is weak (g about 0.3, g w_f + G - theta about -0.17 at zero fatigue)". On that file's own settings the gate is 0.481, g is 0.465, and the margin is +0.097. `UNIFIED-MODEL` §6.6 reads the result as "only cells the wave has never reached sit at π₀"; in a moment that ticks, those cells pass a stray firing too.

## T3. The resting gate while a wave runs [M for the formula, N for the ring]

*Statement.* A cell with no lit neighbour that newly reads x units each moment, with fatigue F, settles at

π* = (1 − q + q·λ·π₀) / (1 − q·(1 − λ)·c),  q = e^(−ακ_π·x), c = e^(−γF).

With nothing read (x = 0), π* = λπ₀/(1 − (1 − λ)c), which is π₀ when rested.

*Proof.* The update is π′ = 1 − q·(1 − π_r) with π_r = (1 − λ)·c·π + λπ₀. That is an affine map of π with slope q(1 − λ)c < 1, so it has one fixed point, the one displayed, and every start converges to it. ∎

*Numbers.* By T1, while one front runs with its counter, a cell reads about one unit per moment. Then π* = 0.745 (fast) and 0.912 (slow). The theory file measured 0.68 to 0.70 and 0.89 twelve cells behind the front (§6.6), with fatigue and uneven reads. The threshold of T2 is 0.42.

*Check.* `test_T3_…` (two tests): the closed form against 2,000 iterations of the update, to 9 places; and **[N]** on the law at zero noise under load 0.3, from moment 60 to 200, the least open cell anywhere on the ring is above 0.421 at both rates.

*What this takes away.* §6.6 concludes: "what suppresses cascades is a low *resting* gate behind the wave, which needs fast closing or relaxation." At the declared constants no cell rests below the threshold while a wave runs, at either rate. Fast closing did cut stray firings by a fifth in the check; that cut is real, but it is not because resting gates are below the threshold. I have not established what it is.

*What would be needed within the law as written.* For the resting gate to fall below 0.42 with λ = 0.2 and π₀ = 0.3, the formula needs e^(−ακ_π·x) > 0.96, that is κ_π below about 0.014 per unit read, seven times smaller than declared. And by T2 the stray cell's own read needs κ_π below about 0.06 at load 0.3 even on a rested ring.

## T4. An alternative: order content opens a gate only together with persuasion

*The change.* One line of the law. In place of E = lit neighbours + κ_π·n_all + outside event:

**E = (lit neighbours + outside event) × (1 + κ_π·n_all).**

Everything else is §5.3 as it stands: close on fatigue, relax, then open, with the same constants. (`py/for_theory.py`, `ProductOrderField`, a subclass kept in this folder.)

*Why this form.* His message of 13:56 says the gate opens "when cell i is excited by active neighbours and/or newly read inner-cone order content". The law took "or". His words of 23:49 the night before, quoted in that same message, are the "and" reading: outside dynamics "will not sort of update their orientation to new order (new facts) until they are excited or activated ... it is only through persuasion that they are activated to orient around an updated projection of order". Which reading is the law is his to rule.

*Statements.*
1. **[M] A quiet cell goes back to the baseline whatever it reads.** With no lit neighbour and no outside event, E = 0, so the gate follows π ← (1 − λ)·c·π + λπ₀ and tends to λπ₀/(1 − (1 − λ)c) ≤ π₀.
2. **[M] A stray firing between two cells at baseline is not passed on** when [1 − e^(−α)(1 − π₀)]·π₀·w_f < θ − G. With the declared values the left side is 0.434, so this holds for every load below 0.466.
3. **[M] No new machinery.** E still uses only the two neighbours, the cell's own reads and its own outside events. Each step keeps the gate in [0, 1]. With κ_π = 0 it is the law, firing for firing.
4. **[M] The likelihood is kept.** The gate is still a fixed function of the record, so the theory track's proof of π-E4 applies word for word: for fixed gate constants the log-likelihood is N2's, closed form and concave in θ.
5. **[N] The front is kept.** At zero noise the trigger's front lasts the whole 300 moments at both rates, with and without load, and its link stays at 0.97 to 0.98.

*Proofs.* (1) E = 0 leaves only the closing and relaxing steps, an affine contraction. (2) As T2, with the stray cell's E = 0 so its gate is π₀. (3) By inspection of E; with κ_π = 0 both forms reduce to lit neighbours + outside event. (4) As stated. ∎

*Checks.* `test_T4_…` (three tests): the stray firing is not passed on at either load or rate, and the front runs 290 cells; a change at one cell moves the gate no faster than one cell per moment; the gate stays in [0, 1] under noise; with κ_π = 0 the histories are identical under noise; far from the front the gate never exceeds π₀ + (1 − π₀)(1 − λ)⁸.

*The declared run: the theory track's own persistence check.* `PLAN-2-gate-check.md`. Everything is `check_pi_persistence_2.py`'s: β = 20, load 0.3, trigger at cell 0 at moment 10, 300 moments, seeds 3000 to 3199, its own `lineage` and `quiet` functions imported unchanged.

| | No gate (A) | The law, slow | The law, fast | Product, slow | Product, fast |
|---|---|---|---|---|---|
| Off-front movement firings per run | 163.6 | 158.8 | 127.3 | **91.9** | **33.6** |
| Difference from A (95% interval) | — | [−32, +22] | [−62, −11] | [−97, −45] | [−153, −109] |
| Difference from the law at the same rate | — | — | — | [−94, −41] | [−117, −72] |
| Runs with a lap's worth of stray firings | 63.5% | 57.5% | 49% | 34.5% | 12.5% |
| Survival of the trigger's front, mean | 123.2 | 136.9 | 156.9 | **196.6** | **253.5** |
| Difference from A (95% interval) | — | [−10, +38] | [+7, +59] | [+48, +98] | [+108, +151] |
| Difference from the law at the same rate | — | — | — | [+35, +85] | [+73, +120] |
| Median survival | 29.5 | 37 | 283.5 | 290 | 290 |
| Fronts alive at moment 300 | 35% | 42% | 50% | 64.5% | 83.5% |
| Time to quiet | 221 | 248 | 250 | 273 | 293 |

- **Controls.** Arm A and both law arms reproduce the theory track's means exactly (163.615 and 123.19; 159 and 137; 127 and 157).
- **As declared:** X1 (controls), X2 and X3 (product, fast: suppresses and keeps the front), X4 (product, slow: suppresses, by less than fast).
- **Not declared, and found:** product with slow closing also keeps the front, clearly (+48 to +98). Under the law, slow closing passed neither criterion.
- **Declared wrong:** X5. I said the smaller alternative (a cell's own deposit is not news to its own gate) would be clearly below A at neither rate. With fast closing it is ([−65, −11]), exactly as the law is. That alternative changes nothing measurable: 155.5 and 125.6 stray firings against the law's 158.8 and 127.3. It stops the first stray firing on a rested ring (T2) and nothing after, because of T3. It is not offered.

*Under moments of uptake.* The check steps 300 moments whether or not anything is lit. By T9 part 3, at these settings nothing fires after a run first goes dark, in the law or in the product form, so the firing counts and survival above are what they would be with each run ended at its first dark moment. "Time to quiet" is not: it counts dark moments, which the law does not have.

**Qualified at 16:05 by a wider run** (`WIDER-GATE-CHECK-RESULT.md`): across four noise levels and two loads the product form has fewer stray firings everywhere and a longer front under load, but **with no load it shortens the trigger's front** (β = 20: 153 and 148 moments against the additive form's 171 and 159).

*What is not shown.* One noise level and one load, the check's own. The envelope and the likelihood checks (π-E2, π-E4's tests) were not rerun on the product form; (4) is by proof only. Whether the product form is the law is his.

## T7. The perceived gate drops the sender's own gate

*Setting.* `UNIFIED-MODEL` §5.12: the exchange from j into i passes g[i←j] = π_i·π̂[i←j], "in place of §5.4's π_i·π_j", with starting trust π̂₀.

*Rechecked 15:27 on the theory track's code of 15:10 to 15:18* (his 15:00 order: perception now also reads the cone's record; starting trust is 0.9, where it was 1). The gate is still π_i·π̂, so the result stands; the numbers below are for π̂₀ = 0.9.

*Statement [M], as corrected.* Under §5.12, with trust at its starting value, a stray firing between two cells at baseline, in a moment that ticks (T9), is passed on exactly when [1 − e^(−α)(1 − π₀)]·π̂₀·w_f ≥ θ − G. With the declared values the left side is 0.965 × 0.9 × 1.5 = 1.30, so it is passed on at every load, including none. The sender's own gate does not enter.

*Proof.* The receiver has a lit neighbour, so its gate is 1 − e^(−α)(1 − π₀) = 0.965; the trust is π̂₀; the link carries their product. ∎

*Check.* `test_T7_under_the_perceived_gate_…`, on `perceived_law.PerceivingField` itself: at both rates, with load 0.3 and with none, the stray firing runs on for 30 cells; the sender's own gate is 0.481 and unused.

*What this takes away.* Under §5.4 a stray firing needs load above 0.2 to spread (T2). Under §5.12 it needs none. §5.12 says the §6.6 results "have not been rerun with perception on"; this says what a rerun would meet.

*The alternative: keep the sender's channel.* g[i←j] = π_i·π_j·π̂[i←j]. (`py/for_theory.py`, `SenderKept`.)
1. **[M] It is §5.4's gate times the receiver's trust,** and exactly §5.4's gate when trust is 1. So the §6.6 results carry over with every exchange scaled by trust, which starts at 0.9 and stays above 0.99 between genuine neighbours (the theory file's PP8).
2. **[M] By itself it brings back T2 as well as §5.4.** Under load 0.3 a stray firing between two cells at baseline is passed on again: 0.965 × 0.481 × 0.9 × 1.5 = 0.627 > 0.6. With T4's product form as well, it is not passed on at either load, and the trigger's front still runs the whole 290 moments at zero noise.
3. **[M] A receiver that distrusts still takes nothing:** π̂ = 0 gives g = 0, as in §5.12.
4. **[R] It does not give the receiver sight of the sender's inside.** §5.4 already reads the product as "both sides' channels must open, and they open independently". The sender's channel being shut is a fact at the sender's end of the link. The receiver adds its own judgement on top; it does not read π_j.
- *Proofs.* By substitution. ∎
- *Check.* `test_T7_keeping_…`, `test_T7_sender_kept_and_product_form_together_…` and `test_T7_with_the_senders_channel_kept_…`: the stray firing is not passed on with no load; with trust held at 1 the history equals the product gate's, firing for firing, under noise at β = 10 and 4, both rates; under load 0.3 the sender's channel alone passes it and the two alternatives together do not, with the front kept; a receiver whose trust is set to 0 stops the trigger's front.
- *Not checked:* the theory track's own perception tests (PP1 to PP10) on this gate.

## T5. The frame that moves with the wave [M]

*Statement.*
1. The law with endogenous persuadability, fatigue, the order's record, both species and noise is the same rule at every cell. So if the trigger and the noise are both turned k cells, the whole history turns k cells.
2. So the state seen from the frame that turns one cell per moment, y(s) = S^(−s)·x(s), is a time-homogeneous Markov chain, with kernel Q(y, y′) = P(y, S·y′). This holds whether or not there is a steady front, and while the gate's profile drifts, provided the state x includes fatigue, the gates and the order's record.
3. The compass lean ℓ(s) = Σ_j a_j(s)·ω^(−j) and its co-moving form ℓ̃(s) = ω^(−s)·ℓ(s) have autocorrelations of the same size at every lag, and their phases differ by exactly 15° per moment of lag.

*Proof.* (1) Every term of the margin, the gate, fatigue and the read depends on other cells only through ring distance and through which neighbour is upstream, and both are unchanged by a turn. (2) x(s + 1) has law P(x(s), ·) = P(S^s·y(s), ·), which by (1) is S^s applied to P(y(s), ·); undoing s + 1 turns leaves Q. Nothing in this uses a steady front. (3) ℓ̃(s + τ)·conj(ℓ̃(s)) = ω^(−τ)·ℓ(s + τ)·conj(ℓ(s)). ∎

*Check.* `test_T5_…` (two tests), on the law:
- with the noise written as a table and the table turned with the trigger, the noisy histories of both species and the gates agree after the turn, exactly, at β = 10 and 4, both rates, for turns of 5 and 17 cells;
- on a record at β = 20, the lean's autocorrelation at lags 1, 5, 12 and 24 has the same size in both frames; in the lab frame its phase is 15° per moment, and in the moving frame it is zero to within 9°.

*What this corrects.* `UNIFIED-MODEL` §6.6: "*Not computed:* a full PCCA+ decomposition in the co-moving frame. Its premise, a time-homogeneous chain, holds only in a steady front's frame, and the profile drifts lap by lap as fatigue builds." The premise holds always. Drift is motion inside one fixed chain, not a change of chain.

*What it gives.*
- The obstacle to the decomposition is the size of the state (gates and fatigue are continuous, the record is long), which is a matter of method, not of principle.
- By (3), a slow real mode of the co-moving chain is a slow rotating mode in the lab, of the same size. The noise runs' memory number, the share of the lean kept through one turn, is the 24th power of that size in the first compass harmonic **[R]**. So the travelling meld's persistence is already being measured; the co-moving frame says what it is a measurement of.
- On a ring small enough to compute, this folder did it for a different gate (`TRAVELLING-MELD.md` G4): ten slow modes, real in the moving frame, at multiples of 72° in the lab frame, then a gap. That gate is not the law. The same computation on the law needs the state cut down first; that is not done.

## T8. Opposite anchors do not fix the direction [M]

*Statement.* The mirror image of a placement about the axis through 0° and 180° leaves channels at 0° and 180° where they are. By N5 the mirrored placement with the chiral weight negated has the same likelihood. So anchors at outer and inner fit two placements with opposite directions and equal likelihood. Two anchors fix the direction exactly when they are neither at the same place nor opposite.

*Proof.* A turn fixes no point. The flip about the axis at angle γ fixes exactly the points at γ and γ + 180°. ∎

*Check.* `test_canon_sync.py` K4 with K7, on the theory track's likelihood with endogenous persuadability: the mirrored placement scores the same as the truth to 8 places with the chiral weight negated; it keeps the channels at cells 0 and 12 and moves the one at cell 18 to cell 6.

*What this refines.* `UNIFIED-MODEL` §7.3 and N5: "learnable only with at least two channels anchored". Add: and not opposite. N5's own example (outer at 0°, input at 270°) is fine.

## T6. Calendar windows and the exact likelihood

*Setting.* The law under the uptake clock; a record of window counts, each window holding N_t moments.

*Statement 1 [N]. Taking each non-empty window for one moment breaks N2.* At the true parameters the score of the exact likelihood should average zero. Over 30 records at β = 20:

| Record | β·w_S | β·w_K | β·(G − θ) | β·κ_E | β·κ_K | β·φ |
|---|---|---|---|---|---|---|
| True moments | −1.3 | −0.8 | −1.4 | −0.7 | −0.7 | 1.2 |
| Windows taken for moments | 4.9 | 4.6 | −4.0 | 14.1 | −26.8 | 7.4 |
| Moments rebuilt from windows | −5.7 | 2.0 | −3.2 | −0.7 | −6.0 | 1.2 |

Each entry is the mean score in units of its standard error.

*Statement 2 [M]. At zero noise the movement record is rebuilt exactly from the windows,* when different fronts' lit arcs do not touch. The number of moments in a window is the longest arc of adjacent cells the movement species lit in it; within the arc the cells fired in loop order, one per moment. An arc shorter than the window starts at the window's first moment if it carries on from where the species was last lit.

*Proof.* A front lights one new cell per moment, each next to the last (`CLOCK-ALIASING` A2), so a front that lives through the window lights an arc of exactly N_t cells in order. A front that dies in the window lit its cells in the window's first moments. ∎

*Check.* `test_T6_…` (two tests): over 10 clock seeds at zero noise the rebuilt movement record equals the true one, moment for moment; the table above.

*What is and is not shown.*
- Shown: the exact likelihood, and any estimator built on it, cannot be fed window counts as if they were moments.
- Shown: rebuilding removes most of the error in four of six components.
- **Not shown: that rebuilding mends it.** Two components are still off by more than 5 standard errors. The counter species cannot be rebuilt by this rule: it is lit by what it reads of the order, can light several cells in one moment, and does not form one-cell-per-moment arcs. Noise also breaks arcs.
- **[R] The way forward** is for the hidden-state estimator now being built for quadrant records to carry the number of moments in each window as one more hidden quantity, with the arc as its lower bound. That is not built or tested here.

## T9. Moments tick only on uptake [M]

*Setting.* P-Mom and the clock of `UNIFIED-MODEL` §5.8 with k₀ = 0: a window ticks moments in proportion to the persuasive uptake U, the exchange current received over the whole ring plus outside events waiting.

*Statement.*
1. With every gate above zero, U = 0 exactly when no cell is lit and no outside event is waiting.
2. So on a dark ring with nothing waiting no moment ticks, and nothing fires: not by noise, not under load. A stray firing, the gate's relaxing, fatigue's decay and refractoriness all advance only in moments that some uptake on the ring has made tick.
3. So a run with no trigger has no moments. And a triggered run ends for good at its first dark moment, unless an outside event comes.

*Proof.* (1) U sums g·w·a over links; every g and w is positive, so the sum is zero exactly when every a is zero. (2) The clock ticks Poisson(κ·U) or the whole part of an accumulator fed κ·U; both are zero when U is. Noise acts inside a moment (C1 of the theory file). (3) From (2). ∎

*Check.* `test_T9_…` (three tests), on the theory track's code:
- under its clock, a dark ring ticks 0 moments and fires 0 times in 500 windows, at β = 20 with load 0.6, and at β = 10 and 4 with load 0.3;
- the same rings stepped 300 moments without the clock fire more than 300 times each (at β = 10, load 0.3: 272 movement and 466 counter firings in one run);
- uptake is positive exactly when some cell is lit, at every moment of a noisy run;
- at the persistence check's own settings (β = 20, load 0.3), over 30 seeds per arm, no firing occurs after a run first goes dark: the law fast and slow, the product form fast and slow. Of those 30 runs, 9, 13, 1 and 5 went dark, and the check stepped 1,396, 1,876, 146 and 681 dark moments after them.

*What this changes in this file.* T2 and T7 as first written put a stray firing on a ring at rest. That event is not in the law. They are restated above for a moment that ticks. My summary line "one stray firing on a fully rested ring starts a wave" was wrong as a statement about the model.

*What it bears on in the theory track.*
- **Runs with no trigger.** The noise runs' twins, and the "loaded fronts that started by chance" in them (`UNIFIED-MODEL` §9.4, §9.5; 2,008 and 2,930 firings at β = 20; twins firing "almost as much as the triggered runs" at β = 10), were stepped without the clock. They ran before the blank was filled at 12:52, so this is not a mistake of theirs; it is a result that P-Mom has since overtaken. Under P-Mom every twin is empty.
- **Time to quiet**, and any measure that counts moments after a run has gone dark.
- **The persistence checks** (14:00, 14:14) also step without the clock. At their settings it does not matter to the counts (part 3 of the check).

*The way forward.* Step every declared check through the clock, or end each run at its first dark moment. Then "what the trigger adds over its twin" is simply what the run did, which removes the first noise run's undefined cases (its A4 at β = 10, 6 and 4). Stray firings still exist, inside moments that a wave makes tick, and that is where T3 and T4 apply.

## 8. The junction premise: what I checked myself

The earlier claim rested on a literature strand's reading. I have now read these four abstracts myself, through PubMed:

- According to PubMed, Spray, Harris & Bennett 1981 report that steady-state junctional conductance "decreases as a steep function of transjunctional voltage of either polarity", and is insensitive to the potential between the inside and outside of the cells. [DOI](https://doi.org/10.1085/jgp.77.1.77)
- According to PubMed, Lin, Crye & Veenstra 2003 report a 50% to 60% decline in connexin43 junctional conductance during a simulated ventricular action potential, recovering as the voltage across the junction returns toward zero. [DOI](https://doi.org/10.1161/01.RES.0000093379.61888.35)
- According to PubMed, Henriquez et al. 2001 find in simulation that with tight coupling the junction's resistance changes little during propagation, and with poor coupling it rises, adding delay and helping block. [DOI](https://doi.org/10.1016/S0006-3495(01)75859-6)
- According to PubMed, Haas, Zavala & Landisman 2011 report long-term depression of electrical synapses after coordinated burst firing, asymmetric by direction of use. [DOI](https://doi.org/10.1126/science.1207502)

**What that supports.** Voltage gating closes a junction when its two cells differ; that is the condition at a wave front. Activity lowers coupling afterwards.

**What it does not support.** That junctions open at a front. I have read abstracts, not the papers. **I have not checked the Levin passage myself**; the strand's quotes from it stand unverified.

**What it means for the law [M].** A gate that is the same in both directions and depends only on whether two neighbours differ multiplies every passing by one factor. On the ring a front and a stray firing are both "one lit cell beside one dark cell", so such a gate cannot tell them apart: it is the same as changing w_f and w_b. What tells them apart in the law is the sender's own gate, set by what happened to that cell before (T2, T4). So the biology that matches the law's mechanism is use-dependent coupling (the fourth source), not voltage gating at the front (the first three). That is a statement about which citation supports which sentence; it asks for no change to the law.

## 9. Withdrawn, or not proved

These were in `RECONCILIATION.md` §4 or in earlier messages. They are not established and nothing should rest on them.

- **That a stray firing can arise on a ring at rest.** It cannot (T9). T2 and T7 are restated.
- **That C4 and C5 are Jensen's 1953 identity.** The identity is standard under the name uniformization; I have not seen the 1953 paper.
- **The Levin "mind meld" quotes.** Read by a strand through an extraction tool; not checked by me.
- **Why the lull's one exception did not recur on the law** (`CLOCK-ALIASING`, status block). Unexplained.
- **Why fast closing cut stray firings by a fifth under the law** (T3). Unexplained.
- **That rebuilding moments mends the likelihood under noise** (T6). Shown not to, fully.
- **"A cell at zero does not stay at zero" as a defect.** It is true of §5.3 (`test_canon_sync` K6), and the theory track already pins such cells by hand in §6.7. I have no proof that it harms anything, so it is a fact about the law and not a finding against it.
- **The whole of this folder's three-phase gate** (`TRAVELLING-MELD.md` G1 to G3) as anything but a different rule.

## 10. Files

| Path | What |
|---|---|
| `py/for_theory.py` | the law with forced firings; the two alternatives; the closed forms; the noise table; the rebuild |
| `py/test_for_theory.py` | 21 tests, named by result |
| `py/test_canon_sync.py` | K1 to K7, this folder's earlier results on the law |
| `PLAN-2-gate-check.md`, `.sha256`, `py/run_gate_check.py`, `runs/gate-check.json`, `runs/gate-check.log` | the declared run of T4 |

To rerun the tests:

```
cd /Users/wrm/Developer/billy/notes/bridge-20261109/py && python3 -E -s -B -m unittest test_for_theory
```
