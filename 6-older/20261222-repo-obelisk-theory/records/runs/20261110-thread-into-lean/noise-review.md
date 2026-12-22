# Review: SignalNoise.lean ("the same signal every time carries no information")

Reviewer: Starscream, session 62d1a55c context, 2026-11-10. No tracker issue (Will's rules for this work do not use it; not flagged).
Reviewed: working tree on `main` at `ce12dcf` plus untracked files as found (the module is untracked, so there is no commit to name). Not the owner.

## Verdict: pass with changes (no blocking findings)

The Lean says what its docstrings say on the formal level, the build and axiom report reproduce, and the statements are not weakened or vacuous in a way that matters. The changes asked for are wording: the cell exhibit is described as more connected than it is, and the two-readings paragraph leans toward choosing for Will.

## Reproduced

- `lake build Obelisk.SignalNoise`: `Build completed successfully (8952 jobs)`; warnings only in other modules (Cells.lean etc.).
- `lake env lean check/SignalNoiseAxioms.lean`: exit 0, 55 reports, no `sorryAx`. 35 depend on `propext, Classical.choice, Quot.sound`; 8 on `Quot.sound` only; 12 on none. Matches RESULTS (line 166-170). One linter note on `recvRun.match_1`, as reported.
- Coverage: I scanned the environment for non-internal names under `Obelisk.SignalNoise` (55) and diffed against the `#print axioms` lines of the check file (55): identical sets, nothing missing or extra.
- `grep` for `sorry|admit|native_decide|^axiom` in SignalNoise.lean: no hits. Module is new, so no existing theorem was weakened.
- Process note: my first axiom run wrote to a scratchpad filename that another concurrent review also used and the output was interleaved with InsideInfluence lines; I reran into a unique file. Nothing wrong in the work.

## Findings

1. Non-blocking. `SignalNoise.lean:484-502` (`noise_excites_opens_moves`), `noise-RESULTS.md:34-39`, `:87`. The last conjunct (every `recvRun` is independent of the sender's version) is about a free-standing receiver run over the amplitude signal. It is not connected to the model cell `C` or to its gate `π`: `upd : ℕ → ℕ → ℝ → ℕ` cannot read `π` or the place, and "the version the cell holds" is not a field of `C`. So the exhibit is a conjunction of two independent facts (the gated run opens and moves; some receiver run ignores the sender), not a statement that this cell's held version is unchanged. Docstring (line 487-490) and RESULTS ("its held version ... is the same whatever j holds", "The cell is excited, opening and moving, and has been told nothing") should say that the version-holding receiver is a separate, arbitrary law running on the same signal, and that gate and held version are not coupled in this encoding. This matters because the exhibit is the T9 showpiece.

2. Non-blocking. Same places, plus `SignalNoise.lean:19-21`. T9 is "a cell can be highly excited and still not update its priors". The Lean shows the received version does not depend on what the sender holds; it does not show the cell does not update (an `upd` that counts moments updates every step, identically in both worlds). RESULTS line 38-39 reads as "no update". State it as "insensitive to the sender's version", and that "priors" is encoded as a held version index only.

3. Non-blocking, wording that decides for Will. `noise-RESULTS.md:41-58` and flag 3 (`:126-128`); `SignalNoise.lean:40-49`. The two readings are both stated and both proved, which is fair. But the closing paragraph says "T10 as stated needs one qualification" and flag 3 says "a mathematical point, not a request for a ruling." Which reading "the same signal every time" means is Will's meaning to give; reading 2 is the plain-language one and it is the one for which `timeConstant_can_distinguish` shows "carries no information" is false in the distinguishability sense. Reword so both readings sit side by side with their results (reading 1: no receiver distinguishes states; reading 2: no news about change, but a once-only label can pass), and drop "needs a qualification" and "not a request for a ruling". Also `SignalNoise.lean:48-49` and RESULTS line 53-54 "reading 2 gives reading 1": formally `timeConstant_hides_change` (156-159) equates one sender's run with a sender frozen at `v 0`, under the hypothesis that its signal is time-constant. That is reading 1 along one run only; across different senders it fails (the very witness at 147-150). The sentence says "over the versions a sender passes through", so it is accurate, but "gives" is stronger than the proof; say "for one sender's run".

4. Non-blocking. `SignalNoise.lean:118-122` (`exists_receiver_iff`). Quantifier check: the `∃ R` ranges over receivers into `ℕ → σ` only (codomain pinned), and the proof's witness is `id`. The "every receiver" direction is `not_distinguishes_of_eq` (101-104), which is polymorphic in `β` and truly universal. Both RESULTS (line 64, 67) and the docstring are accurate; the iff is correct for any codomain by the `id` witness. Note for readers: because "information" is defined as being told apart by an arbitrary function of the history, results 1-4 are nearly definitional (history equal implies outputs equal). `not_distinguishes_const`/`const_channel_no_information` do take universal `w w'` and `R` and the constant-`s` hypotheses are in the right places; a bad input (state-dependent constants) is correctly excluded by hypothesis. Worth one sentence in RESULTS: these are unpacking of the agent's definition of information, not a Shannon result.

5. Non-blocking. Probabilistic part, `SignalNoise.lean:172-186, 196-216`. Hypotheses are adequate: `IsProbabilityMeasure` is present, `receiver_indepFun` requires `Measurable R` and an independence hypothesis on `X, ver` (so "noise independent of the version" is assumed, not derived; fine, stated), `const_*` needs no measurability of `ver`. `posterior_eq_prior` is finite-state (`Fintype W`), needs `∑ p = 1` and `q s ≠ 0`; it does not assume `p ≥ 0` or that `lik` is normalised, so it is a real-number identity and "the chance of `s`" (docstring 194-195) is only a reading. Harmless, but note that the Bayes section is not connected to `ch`/`Distinguishes`. No claim of mutual information in bits anywhere; RESULTS lines 96-98 and 138 and the module footer say so correctly.

6. Non-blocking. Cell results, `SignalNoise.lean:229-320`, `337-373`. `recvRun_indep_of_version`, `enc_ne_of_tracks`, `held_indep_of_sender`, `held_tracks_needs_varying_channel` are as stated; `enc` may depend on the moment but not the version, as the docstring says; `held`'s values are version indices (`ℕ`), not contents. Witnesses: `twoCells` is `CylinderModel.twoCellsModel.toCells` by `rfl` (CylinderModel.lean:499-503) and both cells are `basePlace` (inWall), so `quiet_pair` and `copy_pair` are inside the cylinder as claimed (via `twoCells`; `twoCellsSF`/`frozenSF`/`copySF` are stale factspaces over it, not wrapped as `ModelCells` themselves). In `quiet_pair` the receiver's law is the identity (never updates), so "i's versions are equal" is a weak witness of insensitivity; `copy_pair` is the contrast and is adequate.

7. Non-blocking. Gated exhibit internals (`SignalNoise.lean:428-547`). I checked the definitions: `excitation = (lit + I)(1 + κπ nAll)` with `lit = 0, κπ = 0` makes excitation equal the amplitude 1; `noiseBase` has `γ = 0, lam = 0, α = 1, π₀ = 0`, so the gate is `1 − e^{-n}`; departure falling and tending to 0 follows from `departure_tendsto_zero` with rates bounded below. Start is `basePlace 0` inside the wall. These choices (κπ = 0, no fatigue, no relaxation) make the exhibit a special case; RESULTS says "a model cell", which is honest, but say the parameters. The "signal" is a constant function by construction, so "told nothing" is a hypothesis, not a finding about amplitude as such.

8. Passes. Activation: `activation`/`Activation` appears in SignalNoise.lean only at lines 26-28 and 284 as a disclaimer, and in RESULTS only in flag 1 (line 115-119) and the disclaimer line 110-111. Excitation, gate and firing are never called activation; L2 is not used. W-082/W-083 respected.

9. Passes. Will's words: T9 sentence is at TRANSCRIPT.md:661, T10 at :729; both quotes in RESULTS (11-16) and the module header (16-21) match his turns verbatim, and nothing agent-written is attributed to him ("These are thread statements, not approved claims"). The Gemini "Activation = how much energy/amplitude" line is at :~700 in the message T10 replies to; RESULTS flag 1 and module header lines 25-29 state it as a flag and expressly decline to decide whether "this is right" covered it. Good. Minor: `brief.md:16-17` trims the start of T9 ("i believe") and T10 ("no i think this is right. specifically") without ellipses; the brief is agent-written but is presented as "verbatim". Add ellipses or give full sentences.

10. Passes with note. No application leakage. The excitation formula and `piStep` are Python-derived agent encodings, labelled as such (RESULTS 103-105). RESULTS flag 2 correctly marks "noise moves cells" as a tension in the candidate gated law, not a result about Obelisk. Header line 11-23 ("What is Will's") matches the file.

## Adversarial case tried

A channel that is constant per state but different across states (`ch b n = b`): `const_channel_no_information` correctly does not apply (its hypothesis `∀ w n, ch w n = s` fails) and `timeConstant_can_distinguish` shows a receiver telling them apart. A channel constant in the version but varying in time: `recvRun_indep_of_version` still applies, correctly. No bad input passes.

## Not checked

- The ledger row names `dec-20261108-09-gemini-thread-his-statements` and `dec-20261110-move-theory-per-gemini-thread` in `research/history/decisions.jsonl`.
- Whether `departure` in the model is the quantity Will would call distance from the cone's surface (I read the definitions' use, not their geometric meaning).
- The full source of `StaleFactspace`, `GatedSlide`, `CylinderModel` beyond the definitions SignalNoise uses; other review runs cover those modules.
- RESULTS' hashes and the 43-warning replay claim; `reproduce.sh` (not edited by this work, per RESULTS).
- That nothing else in the working tree was changed by this run (the tree is dirty with many other modified files).


## RECHECK, 2026-11-13 (starscream; tracker #211, workstream C2)

Agent-written 2026-11-13 by starscream, independent reviewer. I wrote none of the fixes. Read-only recheck against HEAD `b7a8733e` (branch `claude/head-b7231f99-20261113`). Files under `theory/`, and the formal statement and panel brief, were read with `git show b7a8733e:<path>`, because another agent (alpha-trion, workstream P2) is editing them now; the verdicts below hold for b7a8733e, not for that agent's later edits. No Lean was built or compiled: no Lean line was in question, and every fix rechecked here is prose or comment. Adopts nothing, approves nothing.

**What was reviewed.** The untracked `SignalNoise.lean` over `ce12dcf`. The fixes are in `noise-RESULTS.md` ("findings 1-4, 7 applied") and in the Lean docstrings and header, first committed in `6dc5ee22`.

| Finding | State | Evidence at b7a8733e |
|---|---|---|
| 1. Exhibit not tied to the cell | closed | Line 41: "the held version and the gate are not coupled". Line 99: "held version not coupled to the gate in this encoding". |
| 2. "does not update" | closed | Line 47: "'Priors' (T9) is encoded only as a held version index". Line 145 adds "only that its held version is insensitive to the sender's …". |
| 3. Wording that decides for Will | closed | "needs one qualification" and "not a request for a ruling" have 0 hits. Lines 62–63, and Lean lines 73–74: "within one sender's run … Across different senders it does not". |
| 4. Definitional results | closed | Lines 67–68: "They unpack the agent's definition of information; they are not a Shannon theorem". |
| 7. Exhibit parameters | closed | Lines 49 and 99 give "κπ = 0, no fatigue, no relaxation". |
| 9. Brief trims without ellipses | closed | `brief.md` line 16: T9 now begins "…". |
| 5, 6 | notes, no action asked | — |
| 8, 10 | passed | — |

RECHECK: 0 open
