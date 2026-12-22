# Pass 7 synthesis: reorienting the dynamics (agent-written 2026-11-09)

Billy, 2026-11-09: "open your mind. you're clearly operating with really important blind spots here. this calls for a genuine reorientation and research pass. deep. use emergent mind api. you're trying to model the dynamics of social physics."

Six strands (P1 self-excitation, P2 spatial contagion, P3 collective attention, P4 organisations and resources, P5 learning and testing, P6 canon and red team), about 34,000 words, 134 Emergent Mind calls plus other literature tools. An independent verifier checked the citations and recomputed the data claims (`V-verification.md`); corrections are folded in below. Nothing was fitted.

**Context (added after reading the repo, 2026-11-09).** The model folders are under an agent-declared freeze whose end is Billy's open decision (handoff OPEN-ITEMS BG-7); this pass was written into `notes/cone-model/` without regard to it. In parallel, the handoff session is rebuilding the model itself (`notes/model-update-20261109/`: minimal law, field law, wave pass with Billy's hypothesis H-M that things travel mimetically as waves and clusters, and a measurement map that leaves the test case, cell unit and clock to Billy). This synthesis is an input to that work, not a replacement for it.

## 1. What was wrong (the blind spots, ranked)

1. **The law was invented, not derived.** No canonical model of collective action is a hand-set directed ring of excitable cells. The persistence fit's negative gain is an artefact, not a finding. P6 said the trigger never lights the network; the verifier corrected this: from rest it barely moves (about 0.006 over 12 weeks), but with the frozen data-driven inputs it does fire at Floyd, peaking weeks after the protest peak. Ten origins from 1 June to 3 August 2020 carry 96% of the gain's weight; there the law's output rises while protest falls, so least squares turns the gain negative. The law's timing is wrong, and one wave decides the fit.
2. **The wrong state.** National weekly log counts are almost entirely breadth (log count vs log active localities correlate 0.98 or more). They throw away the city level where persistence actually lives, the size of events, and the day-scale timing where self-excitation shows (P1, P2).
3. **No observation model.** CCC's coverage grew about fourfold, 2017 to 2024 (10,873 to 40,367 events; BLM's share of all events still rose about 2.5-3.3 times, so not all of BLM's persistence is coverage); coding changed in 2021 and 2025; roughly half the week-to-week variance is measurement noise; Trends is a rounded, censored, self-normalised index. These were treated as the state itself (P1, P3, P5, P6).
4. **Three kinds of burst treated as one.** Outside shocks with an aftermath (Floyd), scheduled national days with no aftermath (March for Our Lives, Families Belong Together: 72-93% of cities on one day), and plateaus held up by ongoing news (Israel-Palestine after 7 October). A law tuned on one shape would fail on the others (P1, P2). (The four-movement test is not evidence here: Billy ruled 2026-11-09 00:35 CST, OPEN-ITEMS D-3, that its result "Does not stand".)
5. **A circular persistence measure and a wrong persistence mechanism.** The NGO measure correlates 0.94 with protest itself. A reservoir fed by protest that drives a threshold network locks on whenever its loop gain exceeds 1. The best causal estimate of real carry-over is 0.79 year on year (Madestam et al. 2013, standard error 0.28, so its interval includes 1: below 1 is likely, not established) (P4, verifier).
6. **Wrong scoring and wrong generalization.** Squared error on log counts is not a proper score for heavy-tailed, overdispersed counts; BLM constants were transplanted instead of pooling movements under shared laws; overlapping episodes were treated as independent; multi-issue protests were dropped although they are evidence that issues are coupled (P5, P6).

## 2. What the six strands agree the dynamics are

A **two-layer law on an event-level, spatial observable**, with an explicit observation model:

**Fast layer: self-exciting cascades on a network of places.** For place i (city or county) and week (or day) t, an endemic-epidemic negative-binomial count model (Held, Höhle & Hofmann 2005; the hhh4 family; a discrete Hawkes process):

Y_it ~ NegBin(mean μ_it, dispersion ψ),
μ_it = s_t · e_i · exp(α + β·D_t + γ·m_t) + λ_i · Y_i,t−1 + φ · Σ_j w_ji · Y_j,t−1 + calendar_it

- s_t: **coverage** (total CCC volume that week, with steps at the coding breaks), an offset, not a dynamic.
- D_t: the **common national drive**: dated triggers from the blind chronologies and national attention.
- λ_i: **local self-excitation**, raised by local organisational capacity, especially standing groups (weekly vigils and similar).
- φ · Σ w_ji: **import from other places**, through a distance, media-market or social-connectedness kernel.
- calendar: **scheduled days of action** (anniversaries, Pride, May Day, national days), known in advance.
- The countermovement is a second type with estimated cross-excitation in both directions.
- Multi-issue events are shared across issues, not dropped.

**Slow layer: the field that sets how excitable the collective is.**
- m_t, a latent mobilisation potential ("tension"), moves slowly (months to years), is kicked by triggers and pushed by outside load, and can show a fold with hysteresis (Weidlich; random-field Ising; Berestycki, Nadal & Rodríguez). It raises the background and the branching.
- Organisations are a population: born in surges (not in proportion to the protest level), dying at rates that fall with age and rise with density and resource scarcity (Hannan & Freeman; Minkoff 1997; Oliver & Myers 2003), drawing on a resource pool shared and contested across movements.
- Attention is a coupled process with heavy-tailed memory; issues compete for news and search but cooperate in the street (P3).

**The order parameter of the collective** is the spectral radius ρ of the excitation matrix A = diag(λ) + φWᵀ (with cross-type terms): ρ < 1 means every pulse decays; persistence lengthens as ρ approaches 1. This is where the eigenvectors and eigenvalues Billy asked about live: the slow eigenmode is persistence, its eigenvector says whether persistence sits in organised places, in attention, or in the countermovement, and complex pairs would be cycles (P5's algebra predicts they will be heavily damped).

## 3. The open scientific question the data can now answer

Why does a movement persist after a trigger? Three readings, which national counts cannot separate and city-level data can:

| Reading | Mechanism | Signature in city data |
|---|---|---|
| Near-critical self-excitation (P1, P3, P6) | ρ close to 1 everywhere | slow decay within each city; power-law relaxation; precursors before endogenous peaks |
| Heterogeneous places (P2) | a few organised places with λ near 1, most near 0 | fast geometric decay in most cities, a persistent core of organised cities; power law only in the national sum |
| Organisational floor (P4) | standing groups emit at routine rates; organisations raise the response to the next trigger | a plateau carried by standing groups; bigger responses to the same trigger after organisation-building |

Descriptive BLM evidence already leans toward the second and third: after Floyd, places with an event in the prior two years kept going in 28.8% of cases against 2.2% for new places (n 482 and 2,353; verifier's recomputation), and 51 standing groups carried 35-41% of organisation-days, 2021-2024 (P4). That is a lean, not a result.

## 4. How the cone relates

All strands that addressed it agree: **derive the law first, then map it onto the cone as interpretation.** The mapping that survives:
- E (outside) = the common national drive and attention;
- S (input) = import from other places, protest seen elsewhere;
- I (inside) = local self-excitation and the organisational population;
- O (output) = events;
- C = the countermovement as a cross-exciting type;
- the loop = the sparsity pattern and signs of the fitted excitation matrix; loop gain = ρ;
- A's balance = the fixed point; "standing" = the places and groups with self-excitation near 1;
- the compass directions are the eigenvectors only if the fitted matrix is near circulant, which becomes a testable claim (PROOF-DYNAMICS Theorem 1's premise).
The directed order, the excitable cells and the finite speed on the compass are not identifiable from protest data and should not constrain the law.

## 5. What success should mean (and the honest expectation)

Forecasting skill for unrest is limited: EMBERS' skill came mostly from announced protests; most VIEWS models lost to "no change"; Martin et al. (2016) found best R² about 0.48 for cascade sizes. So:
- forecasts should be probabilistic (log score, ranked probability score, calibration), not point forecasts on squared error;
- baselines must be strong: stays-put, seasonal, damped persistence (on BLM alone it beats stays-put by about 13%), a negative-binomial autoregression, the frozen plain regression;
- much of the scientific payoff is in **susceptibility and shapes**: ρ and its drift, relaxation classes after triggers, the persistent core, hysteresis, cross-issue coupling, estimated with intervals and compared across movements.

## 6. What it means for the paused persistence test

The frozen test is invalid by construction: its readout gain is set by ten weeks of one wave where the law's timing is wrong, the NGO input is mostly lagged protest (r 0.94), and the running-maximum scale squashes attention after a record peak. Running it would spend the five sealed movements on a known artefact. Recommendation: do not run it; record it as withdrawn at Gate C with these reasons; keep the five movements sealed for the next pre-registration.

## 7. The proposed next step (needs Billy's gates; no fitting has been done)

A new pre-registered pipeline:
1. **Observable:** CCC events by place × week (and day for kernel checks), with coverage offset, coding breaks, size marks, calendar days, multi-issue sharing; Trends as a censored observation.
2. **Models, nested:** stays-put, seasonal, damped persistence, NB autoregression, plain regression; then hhh4 with endemic + local + import terms; + local organisational capacity (standing groups, not protest-named counts); + countermovement cross-excitation; + slow latent field.
3. **Development** on BLM and the four earlier movements with leave-one-movement-out; **confirmation** once on the five sealed movements.
4. **Pre-registered:** spatial unit, kernel families, priors, offsets, breaks, scoring rule and horizon, hierarchy, and the decision rule (beats every baseline on pooled held-out log score, and the key signs agree in at least 4 of 5 movements).
5. **First, an identifiability check on simulated data** with the same sizes, so we know what can be recovered before touching real data.
6. **The page:** the 3D model can show the fitted excitation matrix's eigenmodes and the map of persistent places once there is a fitted law.
