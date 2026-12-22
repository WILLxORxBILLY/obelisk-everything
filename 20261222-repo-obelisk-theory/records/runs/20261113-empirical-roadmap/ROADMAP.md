# Empirical roadmap

Agent-written 2026-11-13 (UTC) by quintus-prime for the head session `b7231f99`, tracker #213. A draft, to be committed once Will approves the change record (ledger `dec-20261113-combined-change-record-pasted`, a paste). Nothing here is adopted, chosen, built or run. Not yet independently reviewed. Brief: `brief.md`.

## In plain words

The theory's proved results are statements about encodings. Data cannot contradict a theorem; what data can do is show that an encoding the trunk uses does not fit a particular system, once Will has said which system and how its parts map onto the theory's. The nearest such check is about the patch beneath each band. On the trunk that patch sends back a share that depends only on how full its store is. Picture a doorway with a queue: if the share turned away depends only on how full the room is, then at the moment a crowd arrives the share turned away is what it was a moment before, and it changes only as the room fills. If it depends on the crowd as well, it can jump the instant the crowd arrives. So the first test steps the arrivals up suddenly, several times, from rooms filled to different levels, and asks whether the share sent back jumps or only follows the store.

The roadmap has three stages:

- **Stage 0, the dress rehearsal.** The rule is frozen first and run on made-up worlds built from the trunk's encodings, where the right answer is known. It checks the rule, not the theory. **Held on Will's word.**
- **Stage 1, the one real test.** The same frozen rule, unchanged, run once on a new controlled experiment, on a system Will chooses and under a mapping he fixes. Nothing of it starts without his choices.
- **Stage 2 onward.** A list of next tests, each conditional on what stage 1 returns. None is a commitment.

## 1. What the theory now predicts that a real system could contradict

Nothing in the approved text can be contradicted by data as it stands. It chooses no store law, no reply and no answer law, and the trunk's results (C-080) are theorems about encodings, true whatever any system does. What data can contradict is the claim that a given encoding fits a given system, under a mapping from that system to place, arrival, store, reply (what is sent back) and kind. No record names such a mapping for any system. Under one, these are the statements a system could fail, nearest to a test first.

**(a) The trunk's patch hears only its store. This is the first target.** Beneath every band the trunk puts C-045's family store with the share sent back equal to the store (`trunk`, `trunk_eq_densSys`). That is an encoding, not Will's choice. Any share that depends on the store alone and is continuous in it is continuous at a step in the arrival rate set from outside, if the store's path is (C-077 item 1, `storeOnly_share_continuousAt`). A share that also depends on the rate jumps at the step exactly when its two values at the current store differ (`stepShare_continuousAt_iff`). One step does not separate them: a store-only share that closes over a thin last stretch (C-076 item 4) can cross that stretch within any given reading interval. Several steps can. Across starting stores far enough apart that their windows do not overlap, a store-only share that never falls, with values between none and all, can rise by at most one in total. That bound has been checked by hand; it is not yet a Lean theorem. Under the mapping, a system in which the immediate changes, summed over the steps, exceed one by a margin fixed in advance fits no store-only law of C-045's or C-076's kind. The trunk's patch is one of those laws. **So the first target is this question: at a step in arrivals, does the share sent back jump, or does it only follow the store?**

**(b) Rests of the store-only family.** For a share that never falls, one arrival rate has at most one rest (C-076 item 7, `same_rate_same_rest`), and the amount taken in at rest never falls as arrivals rise (C-076 item 2, `takenIn_mono`). Two different rests at one rate, both shown to be at rest, would fit no member. So would a rest curve that falls. These are not first. Rests cannot tell a fixed capacity from a store that closes late (`capacity_flat` against `rise_arbitrarily_small`), and "shown to be at rest" is what the rain-plot record could not do.

**(c) The whole trunk.** These are the trunk's own results:

- T2: nothing lights at gain one or below, whatever the patch (`trunk_no_lit_low`).
- T3: with the trunk's store and answer, every gain of at least 1 + 2√(2λ/κ) lights the cone (`trunk_lit`), and on n bands nothing lights below 1 + 2√(2λ/(κn)) (`trunk_silent_below`).
- T6: on two bands or more, no lit resting state is level along the surface (`trunk_level_rest_silent`, `trunk_lit_not_level`).
- T1: under the shared-out reply, the places hear back what the bands send back (`trunk_conserves`).

A system could contradict these only through a mapping of many places and bands onto the cone, with a gain, an uptake and a loss. No such mapping is on file. The shared-out reply is the head session's reading of W-095, not Will's choice. So a failure of T1 would bear on that reading, not on his conjecture.

**(d) Not predictions.** These cannot be contradicted:

- T7 (`arrow_fails_on_trunk`) says hidden information *can* rise on the trunk's lattice, so no result goes against it.
- Some things are not proved, so they are not tested: where the least gain that lights lies inside T3's range, its limit as bands are refined, stability, and the lit state gathering near A.
- Which reply holds is not chosen.

**An asymmetry.** C-077's encodings that hear the arrival contain the store-only ones as special cases. So no outcome counts against C-077 as encodings. A jump counts against the store-only encodings in that system. No jump of a given size counts against the capacity member, and against any rate effect at or above a size fixed in advance. No outcome changes a theorem.

**Kinds.** At a fixed mix of kinds, the share of all arrivals sent back obeys a store-only law (`kindRate_eq_storeRate`), so a count pooled over kinds cannot see them. Such a count can even show the opposite sign of what each kind does (`pooled_reverses`). So the first test reads two declared kinds separately, at one patch, one store and one moment.

## 2. Stage 0: the dress rehearsal (held on Will's word)

**Status.** Held. Will answered "Not yet" to "After that lands, start the dress rehearsal of the step test?" (ledger `dec-20261113-dress-rehearsal-not-yet`; typed or clicked not shown). Nothing below has been built or run.

**The world, declared.** One band of the trunk, with the loop opened: arrivals are set from outside, so the places do not answer what the band sends back. On the closed trunk the step is not set from outside, and the test does not apply as stated. Opening the loop is a simulation mapping, not a theory default.

- *Store.* C-045's law, ds/dt = k·Σᵢ(1 − rᵢ)·Iᵢ − λs, counting arrivals per unit of surface.
- *Arrivals.* Two declared kinds at a fixed proportion.
- *Readings.* Taken at a declared interval, with declared noise and lag.
- *Share.* Any of the members in the score table below; each is an encoding.

The world counts arrivals. That declares what it measures; it does not answer Will's question whether the books are kept in arrivals or in energy.

**The rule, frozen before any row runs.** This is READINESS (c) with one rename.

- *Steps.* The arrival rate is stepped up N times. Each step starts from a store separated from every other starting store by more than the store can move in two reading intervals. The separation is shown from arrivals plus an agreed leak bound, never from the share law.
- *Readings.* At each step, J is the share sent back just after the step minus the share just before. In each interval, G is the difference between the two kinds' shares. Confidence is set for all N steps together.
- *For a share that hears the rate:* Σ LCB(J) > 1 + m.
- *Against rate effects of size δ or more:* every UCB(|J|) < δ, with at least N_min steps kept.
- *For kinds:* LCB(|G|) > η. *Against kinds of that size:* UCB(|G|) < η. READINESS writes this threshold γ; it is renamed η here because γ is the trunk's gain.
- *Undecided:* everything else. In particular: jumps summing to 1 + m or less; a failed repeat of the first start; a pre-step share below its floor; a lag not resolved within the reading interval; a step whose separation fails; any reading pooled over a changing mix or over several patches.
- *Shares that can fall as well as rise* are covered only if their total movement V is agreed beforehand, with V in place of 1. Otherwise they are out of scope, and the report says so.

**Expected results, written before anything runs.** Every expected verdict below follows from the encodings by construction. For example, the capacity member's jump is (1 − r⁻)(1 − I/I′), about 0.47 at r⁻ = 0.3 with the rate tripled (C-077 item 2). So the rehearsal can show nothing about the theory or about any system. What it measures is the rule's behaviour: at the declared noise, lag, reading interval and N, how often the rule returns the right verdict, the wrong one, or none. Passing it is a simulation success, not an empirical validation.

| Row | World (each an encoding) | J must | G must |
|---|---|---|---|
| S1 | the trunk's own patch: share equal to the store; one kind | say "against δ" at the fine setting; never "for" | n/a |
| S2 | C-076's thin ramp, its climb at one starting store, crossed within one reading interval | never "for" (expected: undecided) | n/a |
| S3 | a store-only share with a jump of its own at one starting store | never "for" | n/a |
| S4 | a store-only share that rises and falls, total movement V | with V agreed: never "for"; with none: reported out of scope | n/a |
| A1 | the capacity member (C-077 item 2), r⁻ = 0.3, rate tripled at each step | say "for" at the fine setting; never "against" | n/a |
| M1 | two kinds with different store-only shares; the step changes the mix; read pooled | excluded, so undecided; never "for" | n/a |
| K1 | two kinds at a fixed mix, store-only shares that differ at the store's level | never "for" | say "for kinds"; never "against" |
| K2 | two kinds at a fixed mix, one store-only share | as S1 | say "against η"; never "for" |
| L1 | A1 with a lag longer than the reading interval | undecided | n/a |
| R1 | S1 with the patch changed between the first start and its repeat | undecided | n/a |

**Acceptance, within each row.** Each row is accepted on its own, so that no row can pass on another's strength. The values below are proposals, to be fixed in the stage 0 protocol, not here. Over R seeds per row:

- a wrong-direction verdict in at most a share α of them, at every setting;
- where the row says "say", the right verdict in at least a share π of them, at the fine setting.

Proposed values: R = 200, α = 5%, π = 80%. There are two settings: fine, where the rule should decide, and coarse, which finds where it stops deciding (only α applies there).

**Scoring check.** The scorer must reject four made-up rules, each run through every row:

- one that always says "for";
- one that is always undecided;
- one that is right on J and always says "against" on G;
- one that never sees a jump.

If any of the four passes, the scorer is wrong and stage 0 is not done. A rule that is perfect on the rate and blind to kinds must not pass a claim that covers both.

**Order and budget.**

1. A noise-free reference run of each world comes first. It must reproduce the records' closed forms: the capacity member's jump, and C-076's ramp rest k·I·(w + s₀)/(λ·w + k·I). If it fails or does not finish, nothing after it runs.
2. Then the rows, in the frozen order, with every seed. A row that does not finish within the budget counts as failed, never as skipped. No seed is rerun or replaced after results are seen.
3. Then the scoring check.

The head owns the budget. It is simulation compute only: nothing downloaded, nothing outside the project, no spending.

**Done when** all of these hold:

- The stage 0 protocol is frozen and committed, with the analysis code's hash, before any row runs.
- The summed-jump bound is proved in Lean. READINESS lists whether to require this among the things to agree with Will. This roadmap recommends yes, since a frozen rule should not rest on an unproved bound.
- Every row meets its acceptance, and the scoring check rejects all four made-up rules.
- The rule's limits are reported: the smallest δ it can count against and the smallest jump it can count for, at each setting. That tells Will what scale a real test would need.
- starscream has reviewed the protocol before the run and the results after it.

**Who.** quintus-prime freezes the protocol. ratchet builds the worlds and the analysis code in `package/`. alpha-trion proves the bound. starscream reviews. The head integrates.

## 3. Stage 1: the one real test

Nothing here starts without Will's choices. No record names a system or a mapping.

**The choices only Will can make.**

1. **The system.** It must have one patch whose arrivals can be stepped from outside. A loop, in which places answer what is sent back, does not qualify.
2. **The mapping.** What in that system is place, arrival, store, reply (what is sent back) and kind. It is written down and recorded before any data are seen.
3. **The independent handle on the store.** How the starting stores are measured or bounded without using the share law. Kept arrivals cannot do this if arrivals that are sent back still leave something behind (the held draft proposal A), so it is arrivals plus an agreed leak bound, or a direct reading.
4. **The data source.** It would have to be a new controlled experiment, since no record on file has separated starting stores. Anything from outside the project (sites, downloads, instruments, other accounts) is his to approve.
5. **Scale.** N, the reading interval and the number of repeats, informed by the limits stage 0 reports.
6. **Budget, and who runs it.**

One of his questions is not answered by the test: whether shares are read in arrivals or in carried amounts. The protocol declares which it reads, and that declaration is not an answer.

**Frozen before any data are seen.** All of the following is committed to the repository, so that the record, not anyone's word, shows the order:

- Will's choices and the mapping, with their ledger rows.
- The analysis code, by hash: the code that passed stage 0, unchanged.
- The steps (N, the rates, the starting stores and their separation criterion, the order), and the reading interval.
- The lag calibration, on a reference that sends everything back, and the calibration of the store handle.
- The kinds and their fixed proportion.
- The estimators, the joint confidence, and the thresholds m, δ, η and N_min. Each value is set from stage 0's limits and agreed with Will as part of the freeze.
- The pre-step floor, the undecided list and the exclusions.
- The baselines, and the domain's own expectation.
- Execution order, budget, owner and stop rule.
- What is reported: every verdict, undecided included, printed by the frozen code, with every figure tied to its named set.

**Baselines.**

- *Persistence:* no change at the step (J = 0).
- *A first-order model with no direct term,* fitted with the plain law (the trunk's patch) and C-076's ramp family among its members. Fits are reported and decide nothing, since no fit can exclude a thin ramp.
- *The domain's own expectation,* written down before data: what the chosen system's field already expects at a step. If it already expects a capacity, as the rain record's own plan did for soil, the outcome speaks to the mapping more than to anything else, and the report says so in advance.

**Order, budget and stops.**

- The order is: lag calibration; store-handle calibration; the first start; the N steps in frozen order; the repeat of the first start; the analysis, run once.
- A failed lag calibration stops everything, and the result is undecided.
- Each step's separation is judged from the store handle before that step's J is computed. A step that fails is dropped by the frozen rule. Dropping steps can lower the sum but cannot raise it. It could, however, hide a large jump, so "against" needs N_min steps kept.
- If the budget runs out before the repeat of the first start, the result is undecided. A partial set is never scored with a smaller N, and nothing after a stop is run "to see".

**What makes it undecided.** Any of these:

- jumps summing to 1 + m or less, without every step below δ;
- a failed repeat of the first start;
- a pre-step share below its floor;
- a lag not resolved within the reading interval;
- fewer than N_min steps kept;
- the mix changing at a step;
- a budget stop;
- any change to the frozen protocol after the data are opened. That makes the result exploratory, and a new freeze needs new data.

**What each outcome would mean, and not mean.**

- *For a share that hears the rate.* Under that mapping, no store-only law of C-045's or C-076's kind fits that system, the trunk's patch included. It does not show a capacity, adopt C-077 or touch any theorem. The trunk as encoded would not apply to that system without a patch that hears the rate, and that is theory work.
- *Against rate effects of δ or more.* This counts against the capacity member, and against any rate effect of that size, in that system. It does not count against C-077 as encodings, and it is not evidence for the trunk.
- *For kinds.* The share depends on the kind at one store in that system, so every later count there must be made kind by kind.
- *Undecided.* Reported as undecided. The same data are never re-analysed with changed rules.

**What went wrong last time, and the rule that answers it.**

| The rain-plot test | This test |
|---|---|
| Four rules were fitted to the table's layout after it was opened; the order rested on the session's word (intake review M1) | Everything is frozen and committed before data; any change after opening makes the result exploratory |
| Figures were carried from a different set than the one named, and as upper medians (M2) | Every figure is printed by the frozen code with its set named; nothing is carried by hand |
| Most of the usable set failed the plan's own guard against a first run still creeping upward (M3) | A failed guard makes a step undecided; it is never included |
| The measure mixed a change between two runs with the effect of harder arrivals | J is read within one run at the step, and the repeat of the first start checks that the patch did not change |
| The mapping was a worker session's, in no record | The mapping is Will's, recorded first |
| The outcome was what the plan named as ordinary soil physics' expectation (M6) | The domain's expectation is written down before data |
| The hand-over lived outside the repository (M4) | Protocol, code, data and results are kept in the repository |

**Why the rain-plot record cannot serve.**

- Its starting stores were neither measured nor separated.
- Its readings are coarse: nearly half of consecutive readings are equal.
- Its outflow lag is uncharacterised.
- It has already been analysed, with rules fitted to its layout, so no rule can now be fixed in advance of it.
- Its mapping is in no record.
- It has one kind of arrival, so G cannot be read.
- Its two runs are separated by a pause, and whether the plots changed between them the record cannot say.

At most it can inform planning on noise and lag, labelled exploratory, with no verdict read from it.

## 4. Stage 2 onward: conditional next tests, not commitments

- **If stage 1 says the share hears the rate:**
  - The capacity member's jump is fixed by the pre-step readings, at (1 − r⁻)(1 − I/I′). A sharper test of that one member, at new steps, frozen beforehand.
  - Separately, a theory question rather than a test: no result is proved for a trunk whose patch hears the rate (C-077: nothing carries over to places that answer what is sent back without restating). That would be alpha-trion's, on Will's word.
- **If it says no rate effect of δ or more:** the store-only family survives at that size in that system. Candidate tests then:
  - the repeat test of C-076 item 7: the same rate applied twice, both certified at rest by the store handle;
  - the falling-rest-curve test of item 2.
- **If it says the share hears the kind:** every later count is made kind by kind (C-077 item 5). A candidate test is whether the number of rests changes with the mix at one total rate (C-077 item 6, which is proved only at three mixes).
- **If it is undecided:** no reanalysis of the same data. Either a finer redesign from stage 0's limits (more steps, a shorter reading interval) on new data, or stop.
- **Only after a system with many places and bands has been named and mapped** (none is on file): the trunk-level tests of section 1(c).
  - T2: no lit resting state at gain one or below.
  - T6: a lit resting state that is level along two bands or more is not a rest of the trunk.
  - T1, which bears on the head's reading of W-095.
  - T3, which needs a gain, an uptake and a loss mapped as well.
- **The surface-ledger design (C-040)** was piloted once and could not be decided at a responsible size (3 of 833), and it needs the kind held fixed. It waits on Will.

## 5. What nothing on this roadmap does

- **It adopts nothing.** No result of any stage puts anything into the approved text, a record or the claims list, and a pass is not a ruling. Claim adoption stays with Will.
- **It reads nothing as activation.** L2 stays given from outside (W-055). No measurement method, actor unit, aggregation or formula is approved (W-082, W-083). A share sent back, an arrival, a store or a kind is not activation and is not read as a sign of it.
- **It chooses no law.** The test asks which side of a proved dichotomy one system falls on, under one mapping. It picks no store law, answer law, reply or law of motion, and no law is put to Will as a pick (`direction-law-of-dynamics-not-a-pick-20261111`).
- **It gives no meaning to anything Will holds:** the 45° angle, A, the density line, "approached but never reached", the room left around the cone, the reply, or whether the books are kept in arrivals or in energy.
- **It makes no experiment a premise of the theory** (`direction-compiling-scope`). The theorems stand whatever any stage returns.
- **It moves nothing to `main`, sends nothing outside the project and spends nothing.** Stage 0 is held; stage 1 waits on Will's choices.
- **It changes no readiness gate.** The gates in `research/operating-state.json` concern the research system (authority, integrity, history, compiler, recovery, operating burden), and none of them gates an empirical test. Two bear on how one would be kept. Repository integrity, verified on 2026-11-13, is what makes a commit-before-data freeze checkable. Recovery and portability is unverified, so stage 1's files belong in the repository, not only in a folder outside it.

## Read for this draft

- `records/runs/20261113-head-readiness/READINESS.md` (c).
- `theory/conjectures/C-077`, `C-079`, `C-080`, and `C-076` for the store-only family.
- `records/runs/20261112-measurement-handover-intake/RESULTS.md` and `review.md`.
- The `STATUS.md` notices of 2026-11-13.
- `research/operating-state.json`.
- Ledger rows `dec-20261113-combined-change-record-pasted` and `dec-20261113-dress-rehearsal-not-yet`.

The cited Lean names were found in `ArrivalShare.lean`, `StoreRestRise.lean` and `Trunk.lean` at `967fb327`. Nothing was run.
