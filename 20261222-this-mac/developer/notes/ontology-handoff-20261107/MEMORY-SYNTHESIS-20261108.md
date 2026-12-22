# Memory across moments: synthesis of the research pass (2026-11-08, agent-written)

Ruling served, Billy, 2026-11-08, verbatim: "it fucking obviously needs to carry memory across moments. that's how agientic cellspace works in all systems, from cellulalar biology to institutions to the ocean to atmospheric systems. do a deep research pass on all of this including the wave functions of expression space and use emergent mind api as needed, if you use subagents make them opus 5.5 med"

Earlier, Billy, 2026-11-01 (now on record in `SOURCE-prior-thread-20261031-to-1101.md`): "the space is quasi markovian I think".

Inputs: research reports I to N in `research-reports/` (five by Opus 5.5 subagents at medium effort, one by this session), and the record check in `memory-check/`. This note is written by the coordinating session, which has not edited anything under `../cone-model/` today: that folder, including FORMAL-MODEL.md (now at §11) and `py/`, is being edited by the session Billy started for the Obelisk reconciliation. Everything below that belongs in the model is offered as text for that session to insert.

## 1. The finding all six reports share

Every field asked formalizes memory the same way. Cells, institutions, oceans, atmospheres and open quantum systems do not keep a history list. They keep one slow or hidden variable that integrates the past and steers the fast step: a membrane voltage or chromatin state (I), a count, an age, a band edge or a stock (J), a mixed-layer heat content or a thermocline depth (K), the unobserved part of a projected state (L), a phase or an ancilla (M). With that variable added, the process is Markov again on the enlarged state.

That is the precise content of "quasi markovian": not Markov on what is seen, Markov on what is seen plus one thing that is not. The literature's own names for it are state extension (L §3), hidden store (K finding 1), Markov embedding (J finding 1), and in climate science a hidden-regime model (K §6).

| Domain | Memory variable | Simplest equation | Parameters | Source |
|---|---|---|---|---|
| Ocean (Hasselmann 1976) | none hidden; relaxation toward a resting mass | q_{t+1} = π + e^{−λΔ_t}(q_t − π) | 1 | K form 1 |
| Cells (Mitterwallner 2020), institutions (momentum) | the last change Δ_t = q_t − q_{t−1} | q_{t+1} = q_t + βΔ_t | 1 | I form 2, J form 5, L form (a) |
| Institutions (Blanchard-Summers; Friedkin-Johnsen) | a resting point m_t | m_{t+1} = (1−r)m_t + r q_t; q_{t+1} = q_t + k(m_t − q_t) | 2 | J form 2 |
| ENSO (Suarez-Schopf; Jin 1997) | q_{t−1}, or a stored h_t | q_{t+1} − π = a(q_t − π) − b(q_{t−1} − π) | 2 | K forms 2, 3 |
| Sociophysics (Stark 2008; Peralta 2020) | age a_t since the dominant cell changed | flip rate p_0/(1 + a_t/a_0) | 2 | J form 4 |
| Cells (S1P1, desensitization); institutions (Hirschman) | an exposure or loyalty trace per fact | exit hazard rising or falling with the trace | 2 to 3 | I form 7, J form 8 |
| Quantum walk (cells of §6C) | the phase the walk produced | keep arg ψ at each recorded slice | 0 | L Def 6D.7, M form 1 |
| Quantum walk with register (Rohde 2013; McGettrick 2010) | recycled coins, C⁸ ⊗ Cᵐ | history-dependent coin | 10 or more | L §7, M form 8 |

## 2. Why the model has to carry memory, as a theorem and as a measurement

**Theorem.** Octant masses are a projection of a finer state (where a density sits inside its octant). The exact equation for any projection has a memory term (Mori-Zwanzig; discrete form derived in L as Theorem 6D.2). The term vanishes only if the fine dynamics is lumpable (Kemeny and Snell, Theorem 6.3.2), which mass near an octant face generically breaks (L Corollary 6D.3). So the first-order operator of §6B was the memoryless approximation of a process that must have memory, and memory enters the model as a consequence of its own coarse-graining, not as a new stipulation.

**Measurement 1 (this session, `memory-check/`).** On the development rows of the record, a fact's consecutive change vectors align: median cosine 0.91 and mean 0.35 between Δq_t and Δq_{t+1} of the same fact (18 pairs), against mean 0.09 for change vectors of unrelated facts (229 pairs). A fact that was moving keeps moving the same way. The first-order operator cannot see this because it conditions on where the mass is, not on where it was going. Angular steps about the axiom show no such persistence (correlation −0.12, 20 pairs): the memory is in the mass flow, toward or away from the axiom and up or down the constitutive axis, not in the direction around it.

**Measurement 2 (report L, finding 3).** No stochastic map can increase the total-variation distance between two mass vectors (L Theorem 6D.6). Of 91 pairs of facts observed over the same interval, 43 moved apart. So no single memoryless map shared by all facts can describe the record. This does not by itself separate memory from facts having different dynamics; together with measurement 1 it points at memory.

**Correction of a count.** The record is 40 transitions from 7 facts, 33 of them with a predecessor (20 development, 6 validation, 7 holdout under the frozen chronological split). "56" was the pooled operator's parameter count and was used wrongly as the record size in my earlier notes and in the subagent briefs; the reports note it where it matters, and my notes are corrected.

## 3. What the record can carry, and what it cannot

The honest ceiling is about three parameters on top of a baseline (J finding 3; L §6). Every form worth fitting contains stay-put as its zero case, so a fit that does not beat stay-put falls back to it rather than overfitting. The ladder:

| Form | Parameters | Estimable on 33 lagged transitions |
|---|---|---|
| stay-put | 0 | baseline (the winner so far) |
| momentum, shared β | 1 | yes |
| relaxation toward π, rate λ, gap-aware | 1 | yes |
| decaying momentum (β, λ) | 2 | yes |
| delayed oscillator / resting-point trace | 2 | yes, marginally |
| per-axis momentum (β_x, β_y, β_z) | 3 | yes, barely |
| exponential kernel on the 6-parameter per-axis walk | 7 | count yes, power no |
| two-regime hidden Markov | 4 to 15 | no |
| fractional or power-law kernel | 2 | no, exponent not identifiable |
| second-order chain on 8 cells | 448 | no, and undefined on mass vectors |

Memory tests from statistics (Markov order tests, block entropies, transfer entropy, quantum non-Markovianity witnesses) need thousands of observed moves and cannot be run on this record (L §5, N finding 10). The record can test a one-to-three-parameter memory against stay-put, nothing finer.

## 4. The three places memory goes in the model

**4.1 Octant masses (§6B).** State at a moment = (current masses, previous masses). Step = momentum or relaxation, one parameter, then the per-axis walk if it earns its place. Fit under the existing ml-pipeline process on the development rows, score on validation against stay-put. The holdout was spent on 2026-11-07, so a second holdout score needs a test strategy Billy agrees to, as RESULTS-20261107.md records. Candidate E8 in `IDEA-hoffman-deacon-levin.md` (restoration toward the cone) and the egress hazards of I form 7 and J form 8 are the same test seen from inside and outside the cone.

**4.2 The eight-cell wave facet (§6C).** The cheapest memory costs zero parameters: at each recorded slice set |ψᵢ| to √qᵢ and keep the phase the walk produced, instead of resetting it to zero (L Definition 6D.7). With phases kept, the example of Theorem 6C.6 transfers all its mass in two half-steps (L Theorem 6D.8), so the re-measurement loss recorded on 2026-11-07 was a consequence of the stipulation, not of recording masses. This changes Stipulation 6C.2 and is Billy's decision. Beyond that, a memory register C⁸ ⊗ Cᵐ (recycled coins) is the literature's form and is not estimable on this record.

**4.3 The expression wave outside the cone (SPEC version 7, the other session's build).** Report M establishes three things about the wave as built:
- The outside region has no bound states: the spectrum of −Δ on ρ ≥ D is [1/4, ∞), so every free wave leaves the cone and its local density decays to zero. Any persistence near the surface needs a Robin boundary condition or a potential; that is persistence, not history.
- The numerical wall at ρ = D + 10 manufactures false memory: reflections return to the cone region within about 4 to 7 units of s for the packet's typical wavenumber, and the wall adds a constant zero mode the true outside lacks. The standard fixes are an absorbing layer, a complex absorbing potential or a transparent boundary, with the readout reporting escaped probability instead of norm 1.
- "Reflecting" at the cone surface is Neumann, one choice of a family; the −½Δ form without a curvature term is sound because the curvature is constant outside and only adds a global phase.
Memory forms for the wave, cheapest first: carry the wave across releases with phase-kept records (0 parameters), a weak-measurement filter at each slice (1), a Robin surface state (1), a collision-model ancilla (2). A readout map from the outside wave to recorded quantities does not exist yet and no ruling covers it, so none of these can be fitted until it does.

## 5. What this changes in the reading of the pipeline result

Three reports (I finding 4, J finding 2, K finding 2) say the same thing about stay-put winning on 2026-11-07: it is what a system with memory looks like on a short record. Deep basins (Waddington), full hysteresis (a unit root), aging with flip rate tending to zero, and relaxation at rate zero all predict stay-put. The result was read on the 7th as "the operator found nothing"; the better reading is "the record is dominated by persistence, and the first-order operator had no variable for it". The one-parameter forms above are the direct test of that reading.

## 6. Proposed text for FORMAL-MODEL.md

A §6D, "Memory across moments", is drafted in `research-reports/L-memory-mathematics.md` under "Candidate definitions and theorems for FORMAL-MODEL.md §6D": Definition 6D.1 (fine state, lumping), Theorem 6D.2 (discrete Nakajima-Zwanzig identity, agent-derived), Corollary 6D.3 (when memory vanishes), Remark 6D.4, Definition 6D.5 (the memory forms), Theorem 6D.6 (diverging facts exclude a shared memoryless map, with the record's 43 of 91), Definition 6D.7 (phase-carrying re-reading) and Theorem 6D.8. The empirical items for §7 are E8 (restoration, from the Hoffman, Deacon and Levin note) and E9 (change-vector persistence, from `memory-check/`). The session that owns FORMAL-MODEL.md should insert them; this session has not touched the file.

## 7. Order of work for the session that owns the model

1. Insert §6D and E8, E9 as above.
2. Fit momentum β and relaxation λ, one at a time, under the pipeline process on the development rows; score against stay-put on validation. Do not touch the holdout without Billy's test strategy.
3. Replace the expression wave's numerical wall with an absorbing layer and report escaped probability, before any memory is read into that wave.
4. Decide, with Billy, Stipulation 6C.2 versus Definition 6D.7 (phase reset versus phase kept).

## 8. Questions for Billy, one at a time

First: at each recorded slice, should the cells keep the phase the walk produced (memory at no cost, Definition 6D.7), or reset it to zero as Stipulation 6C.2 says now?

### Addendum, 2026-11-08, after reading the Three-axis session's transcript (read only; not messaged)

Billy, 2026-11-08, in that session, verbatim: "youre going to have to show me what you mean. it would be a mistake for me to try to answer these questions semantically. we should just go off iterations of the 3d model", and "the colors and waves need to map semantically to how the ontology of the space is defined", and "the ontology is determined downstream of the axiom."

That session removed phase from the drawing ("Phase is no longer drawn, because the ontology gives it no meaning") and left phase reset at each release (the Markov choice, its deviation 4). Both are consistent with keeping the phase: a phase can be carried without being drawn. The memory pass gives phase the meaning that session could not find: it is how the expression got where it is, which is the only thing downstream of the axiom that the record does not observe. So the question in §8 should not be put to Billy in words. The coordinating session's answer is: keep the phase, carry it, do not colour by it; and settle it on the model, with a switch "phase kept / phase reset" on the wave facet and on the expression wave, stepping through the recorded slices, so the difference (the transfer completing or stalling, the wave remembering or forgetting its approach) is seen rather than argued. That build belongs to the session that owns the page. That session has not read this memory pass; it read START-HERE before the pass existed.

### Addendum 2, 2026-11-08 21:56, after the Three-axis session's survey

That session's survey (`../cone-model/survey-20261108/SYNTHESIS.md`, reports S1 to S6) reached three of this pass's conclusions on its own: the wave as built is decorative (S5, S6); Stipulation 6C.2's phase reset removes the one quantum effect with evidence behind it, interference from an intermediate measurement (Wang et al. 2014 PNAS, Busemeyer, Kvam and Pleskac 2019; S5); and the honest default dynamics is stay-put (S6). It adds one thing that changes the wave side of this pass: under the light-cone reading (Premise L, unruled), the outside of the cone is de Sitter space, not the hyperbolic plane, and the hyperbolic planes are reality's levels inside the cone (S1, S2). Report M's analysis of a wave on the hyperbolic outside (no bound states, spectrum from 1/4, the wall's false memory) describes the version 7 build as it stands; if Premise L is ruled, the expression wave's domain changes and M §1 to §2 must be redone on de Sitter levels, while M's memory forms (phase kept, weak measurement, collision model) carry over unchanged because they do not depend on the slice geometry. The octant-mass side (§2 to §4.1 above) is untouched by the reading, since it lives on the recorded masses.

One citation in report M is corrected by the survey: Ganea, Bécigneul and Hofmann 2018 is arXiv 1804.01882, not 1805.09112.

### Addendum 3, 2026-11-08 22:53

Billy ruled the light-cone reading ("Yes, take it") and the Three-axis session replaced the model with `../cone-model/THE-SPACE.md` (version 7). Consequences for this pass:
- The free Schrödinger wave is retired from the space, and "dynamics" is an open item there with stay-put as the default. The octant-mass forms of §3 and §4.1 (momentum, relaxation, one to three parameters, nesting stay-put) are the candidates for that open item, unchanged. Report M's geometry sections (§1 to §2) now describe a retired build; its memory forms (phase kept, weak measurement, collision model) do not depend on the slice geometry and carry over.
- The eight-cell facet and Stipulation 6C.2 are in FORMAL-MODEL.md, now history. Whether a wave facet exists in version 7 is not decided; if dynamics are added with amplitudes, Definition 6D.7 (phase kept) is the zero-parameter form and the "settle it on the model" recommendation of addendum 1 stands.
- Memory per fact now has a cleaner home: THE-SPACE's coordinates (τ, η, θ) are functions of position, so the record check's finding (mass flow persists, direction θ does not) becomes a statement about persistence in τ and η, not θ. That is testable directly on the BLM means once they are placed in version 7's coordinates.

### Addendum 4, 2026-11-08 23:45

Version 8 of THE-SPACE.md redefined the axes (y = how much else rests on the fact; x, z = the compass of the system's exchange loop, Obelisk's global, output, local, input). Two consequences for this pass:
- The BLM record's coordinates were measured on the retired axes (firmness, counts-as, bearer). The record check in `memory-check/` and the octant masses of the pipeline are statements in those coordinates. The finding that persists is qualitative: a fact's movement between slices carries forward. Before any memory form is fitted under version 8, the series must be re-placed: y by presupposition within the BLM system, direction by which part of the exchange loop each fact is about.
- The exchange loop gives two of the memory forms a literal reading. Egress hazards (I form 7, J form 8) are movement toward the output pole; the resting point of a hysteresis trace (J form 2) is A as the balance the loop keeps (Powers's reference signal, PROOF-HORIZONTAL-PLANE.md P3). The restoration test E8 becomes: facts pushed off the loop's balance return toward it.

### Addendum 5, 2026-11-08 23:57

The Three-axis session has opened research pass 5 on the rules of motion, on Billy's order of 23:55 ("figure out what the rules of motion are and what the dynamics are ... stop coming back to me with incomplete models"). Its brief (`../cone-model/survey-20261108/pass5-dynamics/BRIEF.md`) proposes a non-equilibrium Markov process on the space with A's balance as stationary state, circulation around the loop compass as the cycle, complex eigenvalues as phase ("where in the cycle"), metastable states as agentic cells, and active-inference drift. That is this pass's ground plus one new element the loop compass supplies: a direction for circulation. What this pass has that pass 5 does not yet: the identifiability ladder (§3), the five-field finding that memory is one added slow variable (§1), the record check (mass movement persists; direction did not, on the retired axes), the lumpability theorem (L, 6D.2), and the zero-parameter phase-carrying form (6D.7) that gives phase a meaning as memory rather than as cycle position. The two meanings of phase are compatible: in a chain with a complex eigenvalue, the phase carried across slices is exactly the position in the cycle. Billy drives that session; this note is for whoever reads both.

### Addendum 6, 2026-11-08 19:15 CST

The Three-axis session's `../cone-model/PROOF-DYNAMICS.md` is the answer to this thread's memory ruling in the model's own terms. Its cells are excitable, with a recovery variable (premise P8): that recovery variable is the "one added slow variable" that reports I, J and K each found to be how cells, institutions and climate carry memory, and with it the process is Markov on the enlarged state, as report L's embedding theorem says. Activation is the clock (P5), so quiet stretches produce stay-put, which the law predicts; that matches the reading in §5 above. The cycle lives in the activation layer because probability on four cells cannot cycle coherently (its Theorem 2, Barato and Seifert), which is a sharper form of the observation in addendum 5 that phase as cycle position and phase as carried memory are one thing in a chain with a complex eigenvalue.

What changes for this pass's recommendations: the identifiability wall of §3 was a property of the 40-transition record. The new run in `../cone-model/dynamics-test/ml_pipeline/` has about 470 weekly observations on three to five channels, so the one-parameter forms of §3 (momentum, relaxation) can be scored there as baselines beside Hawkes, which is the self-exciting special case of momentum on a point process. The record check in `memory-check/` (mass movement persists across slices) is the 40-transition analogue of that run's lagged correlations (killings to protests at lag 7 weeks, protests to pro-police at lag 8). The wave-side forms of report M remain outside the law as built, which has no quantum layer; the law's "waves" are classical complex modes of the activation network.

### Addendum 7, 2026-11-08 20:15 CST

The event study in the model session (`../cone-model/event-study/ml_pipeline/`) found the law's largest miss at the George Floyd episode: a tenfold rise in protest activity that stayed raised, where the law predicts decay. Billy's conjecture: the world was already "in an activated and engaged and even maybe "anxious" state" under Covid. In this pass's terms that is the one added slow variable of §1, now named as the system's state before the trigger, and its most honest measurement is report P's: how far from equilibrium the collective already is in the weeks before a trigger, estimated within a stationary stretch. The persistence of the raised floor is the hysteresis of a bistable network kicked past its separatrix (report R claim b), and sensitization to later triggers is what would make it teleodynamic (report Q). Both are testable on the 30 other episodes, which a Covid-only variable is not.

### Addendum 8, 2026-11-08 21:02 CST

The model session's pass 6 and PROOF-DYNAMICS §13 add a slow tension variable: it builds with each trigger, is fed by the world's shock, decays over about a year, and drives every cell as a background. That is the one added slow variable of §1 with its sign corrected. The law's only slow state had been recovery, which is fatigue, so earlier triggers damped later ones; the record check in `memory-check/` had found the opposite, that movement persists from slice to slice, and tension is that persistence as priming. Exploratory result on the 31 used episodes: tension from recent triggers plus a jobless-claims shock correlates +0.56 with surge persistence (+0.51 without Floyd) and +0.66 with surge size; the "anxious" uncertainty index runs the wrong way. In the law, tension helped only once normalised, and persistence still beats every version; the fitted per-channel gains run backwards, which with 16 training episodes is the identifiability wall of §3 in a new place. Confirmation needs unseen episodes (`IDEA-test-cases.md`).
