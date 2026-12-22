# The order this folder answers

Agent-written record, 2026-11-09 (CST). Billy's words are quoted verbatim; everything else is the agent's.

## 1. His question, about 13:24 CST

> read only. i want you to look at the recent work in this repo and take a macro view. what's promising and worth this session doing a research breakthrough on?

The agent's answer (advisory, agent-written): the theory track (`notes/model-update-20261109/`) and the data track (`notes/social-physics-20261109/`) do not touch; pick: wave against chain reaction on county-by-week tables.

## 2. His order, 13:34 CST

The message had two parts. The first arrived as pasted text. The last line is typed by him. Both are recorded as his message.

Pasted:

> Your diagnosis that the two tracks don't touch is spot on, and your observation that LAW-AS-NETWORK.md has an exact concave log-likelihood (N2) when cells are observed vs. a hidden-state bottleneck (N4) when collapsed to 4 quadrants is the exact key.
>
> However, do not just run a naive geographic county test on calendar weeks—geography is not the compass, and the other session is already working in notes/social-physics-20261109/spatial/. More importantly, the reason those tables are 97-99.5% empty is that they are indexed by calendar weeks t instead of intrinsic moments of persuasive uptake s (LAW-AS-NETWORK.md §3, clock_gate.py). In calendar time, 450 quiet weeks have Δs_t ≈ 0 while a single surge week packs multiple moments of wave propagation into one calendar bucket.
>
> I want this session to do the breakthrough work that actually bridges the theory track and the data track (working in a new clean folder under notes/ so you don't touch files the other two live runs are writing, and touching zero gated/held-out data):
>
> 1. Wave vs. Chain-Reaction Under the Moment Clock (Fixing the 99% Calendar Sparsity Trap):
>    - Before any wave-vs-Hawkes test can be trusted on 99%-sparse weekly tables, prove and test on synthetic records what happens when a moment-space wave (with Δs_t driven by persuasive uptake U_t) is observed through coarse calendar-week buckets.
>    - Show mathematically and in simulation how calendar bucketing aliases multi-moment fronts into apparent simultaneous jumps, and prove how inverting/inferring the moment clock Δs_t restores the three wave signatures (post-surge refractory lull, threshold neighbor synergy, and finite-speed front arrival) that calendar-week aggregation smears out.
>
> 2. Solve Your "Runner-Up #2" (The 2-Anchor Compass Encoder that Unlocks Exact Likelihood N2):
>    - You noted that placing real observations onto the compass is the deepest blocker. Look at N4 and N5 of LAW-AS-NETWORK.md: collapsing to 4 hand-coded quadrants throws away 20 of the 24 cells and loses closed-form likelihood (N4), while an unanchored encoder has only a rotation + reflection symmetry ambiguity that is completely broken by anchoring just two channels (N5, e.g. outer trigger at 0° and input at 270°).
>    - Design and prove a continuous 2-anchor spectral/neural projection that maps multi-feature event records onto the 24 compass cells / Theorem M3 Fourier modes (without needing human 4-quadrant bucketing), so the Kinetic Ising network can be evaluated with N2's exact concave log-likelihood rather than N4's rank-4 bottleneck.
>
> 3. Travelling Mind-Meld Clusters (Co-Moving Persuadability π_i(s)):
>    - In LAW-AS-NETWORK.md §2 (line 192), the other session couldn't prove that melded clusters move coherently around the loop because it treated persuadability π_i as static on the fixed lattice.
>    - In bioelectricity (Levin), gap junctions are voltage-gated by the wave itself. Formulate and prove the minimal state update for activity-gated persuadability π_i(s) (opening at the coherent wave front and closing in the refractory wake) so that a PCCA+ mind-meld cluster genuinely travels around the compass with the wave.

Typed:

> remember to maximally lean on emergent mind api calls (i have A LOT of credits left)

## 3. What the agent takes from it (agent's reading, his to correct)

- Work only in this folder, `notes/bridge-20261109/`. Read the theory track's code; write nothing there (imports run with `-B`, so no bytecode is written beside it).
- No real record is opened: no CCC rows, no county tables, no chronologies, none of the five sealed movements. Every record here is simulated by the law itself.
- "Prove and test on synthetic records" is his order for part 1. The theory track's standing reading is that training, even on simulated records, is fitting and needs his gates (LAW-AS-NETWORK.md N6). This folder keeps to that reading: it proves, simulates, and evaluates likelihoods and estimators with closed forms, and trains nothing by optimisation.
- Literature goes through the Emergent Mind API first, as he said; every call is logged in `lit/em-calls.jsonl`.
- Nothing is committed, sent or folded into another folder. What gets folded where is his decision.

## 4. His question and ruling, about 14:19 to 14:22 CST

Question, verbatim:

> wait you aren't writing to files that other sessions are using are you?

Answer given (agent-written): no; every write is inside `notes/bridge-20261109/`. The check also showed that the theory session had changed `integrated_law.py` and `kinetic_ising.py` at 14:13 and was writing its own persuadability law.

Ruling, verbatim:

> ok the theory session is to be considered like canonical or authoritative or whatever. so you must reconcile with what happens on its end in real time

What the agent takes from it (agent's reading, his to correct):
- Where this folder and the theory track (`notes/model-update-20261109/`, with his words in `notes/reconciliation-20261107/DECISIONS.md`) differ, the theory track is the model. This folder is changed to fit it; the theory track's files are never edited from here.
- "In real time": this folder keeps a snapshot of the theory files it was last reconciled against (`THEORY-SNAPSHOT.json`), a check that reports what has changed since (`py/theory_sync.py`), and a watcher that wakes this session when they change.
- The standing rule not to message other sessions about this work is kept. Reconciling is one-way: this folder follows the theory track. Anything found here that bears on the theory track goes to him as a finding (`RECONCILIATION.md` §4).

## 5. His order, about 14:36 CST

Verbatim:

> okay your job to the extent anything you discover bears on the theory session is to FUCKING PROVE IT. like literally that is the standard. nothing you say or do or find matters unless you prove it. and in addition to that: we are all on the same team. we want obelisk to be a novel and robust model. so if you find and prove things that nullify anything theory session is doing, you should absolutely follow that up with alternatives and ways that move the model forward instead of just knocking it back. go.

What the agent takes from it (agent's reading, his to correct):
- A finding that bears on the theory track is stated as a theorem with its premises, proved, and checked on the theory track's own code. A claim about a paper is checked against the paper by this session, not taken from a strand's summary. What cannot be proved is not asserted; it is listed as unproved.
- Where a proved result takes something away from the theory track's law, it is followed by a proved alternative, checked on the theory track's own criteria and seeds.
- The result is `PROOFS-FOR-THEORY.md`. The theory track's files are still not edited from here, and the theory session is still not messaged; the file is for him to hand over.

## 6. His words, about 15:00 to 15:05 CST

After the agent's plain-English summary, verbatim:

> i thought i'd established that moments aren't necessarily defined by time

After the agent's reply, verbatim:

> ? you aren't making a ton of sense. you should check the theory session again and make sure you aren't still missing something

What the agent found on checking (agent-written): the theory track's premise P-Mom makes the moment index moments of persuasive uptake, and its clock ticks none on a ring with nothing lit. Two of this folder's results had stepped moments on such a ring. Corrected in `PROOFS-FOR-THEORY.md` (the notice at its top, and T9).

## 7. His order to the theory session about this folder, 15:56 CST

Recorded verbatim in `notes/reconciliation-20261107/DECISIONS.md` (the theory track's record), entry of 15:56. It is addressed to the theory session, not to this one. What it decides that concerns this folder, in the agent's summary (his words are there):
- The theory session is to read `PROOFS-FOR-THEORY.md`, `CLOCK-ALIASING.md`, `COMPASS-ENCODER.md` and `py/for_theory.py`, verify every claim against its code, and fold them into the theory track and the specification.
- The product ("and") excitation becomes the law's default, from his words of 2026-11-08 23:49. This answers the question this session had put to him.
- The sender's gate is kept in the perceived gate.
- T5, T8, the encoder, the clock results, T6, T9 and the gap-junction note go into the specification.

What this session does about it (agent-written): keeps these files still while they are being read; widens the test of the product form, which T4 ran at one noise level and one load (`PLAN-3-wider-gate-check.md`), because a default should not rest on one setting; and goes on reconciling as the theory track changes.

## 8. His order, about 16:10 CST

Verbatim:

> just chill. if the theory session is ordering you to do things then follow its instructions. otherwise stand by

What the agent takes from it (agent's reading, his to correct): no more work started on this session's own judgement. The wider gate check had already finished; its result is written up in `WIDER-GATE-CHECK-RESULT.md` and nothing further was run. `PLAN-4-hold-variant.md` was declared and its arm coded and checked at zero noise, but the run was not started and will not be without his word or the theory session's. This session acts on instructions from the theory session, and otherwise waits.

## 9. Close-out instruction, about 17:20 CST

The message arrived as pasted text with no words of his own around it. By his order of about 16:10 ("if the theory session is ordering you to do things then follow its instructions"), it is taken as the theory session's instruction, relayed by him. Verbatim:

> The theory session has finished verifying and folding your work into `notes/model-update-20261109/` and `UNIFIED-MODEL-20261109.md`.
>
> Do Not run `PLAN-4-hold-variant.md` (we verified in memory that the counter species K already excites the sender at the front, and the small survival difference at G=0 is simply because the old additive broadcast held resting gates open at 0.66-0.91 before the front arrived).
>
> To close out your folder cleanly:
> 1. Update `notes/bridge-20261109/py/for_theory.py` and `test_for_theory.py` to explicitly pass `excitation="additive"` and `link="receiver_only"` where those tests and arms refer to the pre-15:56 record law, so all 65 tests in `notes/bridge-20261109/py/` pass against the new theory defaults.
> 2. Stop the background watcher (`theory_sync.py watch`), update `RECONCILIATION.md` and `CHECKSUMS.sha256`, and close out.

What was done (agent-written, 17:31): both steps. `PLAN-4-hold-variant.md` was not run and is not to be. The reason given for the no-load survival difference is the theory session's; this session did not check it.
