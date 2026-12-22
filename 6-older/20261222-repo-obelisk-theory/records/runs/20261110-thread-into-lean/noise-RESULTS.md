# Results: the same signal every time carries no information

Agent-written 2026-11-10 by the prover in session `62d1a55c`. No tracker issue (the brief says so:
Will's rules for this work do not use the tracker). Module
`theory/proofs/lean/Obelisk/SignalNoise.lean`, axiom report `theory/proofs/lean/check/SignalNoiseAxioms.lean`.
Outside the build root; nothing in the theory text, the carriers or any other Lean file was changed.
Every definition is an ADDED candidate encoding and adopts nothing.

## His words this works from

T10 (thread turn 10, `research/handoffs/gemini-thread-20261109/TRANSCRIPT.md` line 729): "no i think
this is right. specifically the same signal every time being something that carries no actual
information. i.e. noise"

T9 (turn 9, line 661), the sentence used: "i believe a cell can be highly excited and still not update
its priors."

These are thread statements, not approved claims.

## The picture

Two cells sit inside the cylinder, outside the cone. Cell j (the sender) holds some version of
factspace; cell i (the receiver) listens to j. Picture two worlds that differ only in what j holds:
in one, j has kept up with every new version; in the other, j is stuck on version 0.

Before: we had no way to say what "carrying a version" means for the signal from j to i.

After: if j sends i the same signal in both worlds, i ends up with the same held version at every
moment in both worlds, whatever rule i uses to update. Nothing i does can
depend on what j holds. For i to come out differently depending on j's version, the signal has to
come out differently depending on j's version at some earlier moment. That is the precise form of
"the same signal every time carries no information".

The excitation picture (T9): let j send the signal "1" at every moment, loud and steady. In the gated
slide law of `GatedSlide` (an agent-written candidate law, not Will's), i's excitation is 1 at every
moment, its gate (the quantity `GatedSlide` calls persuadability) climbs strictly toward 1, and its
place slides strictly toward the cone's surface at every step, getting arbitrarily close. Separately,
a receiver run on the same signal, under any update rule whatever, gives the same held version
whether j has kept up or is stuck.

Two limits on that picture. First, in this encoding the held version and the gate are not coupled:
the held version is a separate, arbitrary receiver law running on the same signal, it cannot read the
gate or the place, and it is not a field of the cell history. The exhibit is two facts about one
signal side by side, not a statement that this cell's held version is unchanged. Second, it shows
the held version is insensitive to what j holds, not that the cell does not update its priors: a
rule that changes the held version at every moment updates every step, identically in both worlds.
"Priors" (T9) is encoded only as a held version index. And the exhibit is a special case: the
amplitude is 1 at every moment whatever j holds (so "carries nothing about the version" is built in,
not found), there is no lit count, κπ = 0 (so excitation equals the amplitude), no fatigue (F = 0,
γ = 0), no relaxation (lam = 0), resting gate 0, α = 1 and uptake 1/2.

## Two readings of "the same signal every time"

"Every time" can mean every state of the sender or every moment. Which one he meant is his to say;
the module proves what follows under each and chooses neither.

| Reading | What follows (Lean) |
|---|---|
| **1. The same in every state of the sender** | No receiver distinguishes any two states (`const_channel_no_information`); the history is independent of the state under every probability measure (`const_history_indepFun`); Bayes leaves every belief at the prior (`posterior_eq_prior`). |
| **2. The same at every moment** | Every receiver's output depends only on the first signal (`receiver_factors_first`). No news about change passes: one sender that updates while its signal stays the same looks to every receiver like that sender frozen at its first state (`timeConstant_hides_change`, `recvRun_timeConstant_hides`). A once-only label can pass: a sender that sends its own label every time is told apart from one sending another (`timeConstant_can_distinguish`). |

The two are linked only within one sender's run: along one run, reading 2 gives reading 1 for the
states that sender passes through. Across different senders it does not, as the label witness shows.

How strong the distinguishability results are: "information" is defined here as being told apart by
some arbitrary function of the history, so the results of the module's section 1 are close to
definitional (equal histories give equal outputs). They unpack the agent's definition of information;
they are not a Shannon theorem. `not_distinguishes_of_eq` is the universal-receiver form (receivers
into any codomain); `exists_receiver_iff` pins the receiver's codomain to signal histories, with the
identity as witness.

## Results (Lean names)

| Statement in plain words | Lean name |
|---|---|
| Same history in two states: no receiver distinguishes them | `not_distinguishes_of_eq` |
| Same constant signal in both states: no receiver distinguishes them | `not_distinguishes_const` |
| A channel sending the same signal in every state carries no information | `const_channel_no_information` |
| Some receiver distinguishes two states exactly when their histories differ | `exists_receiver_iff` |
| Time-constant histories: every receiver depends only on the first signal | `receiver_factors_first`, `distinguishes_first_ne` |
| A time-constant signal can still carry one fixed value | `timeConstant_can_distinguish` |
| A time-constant signal hides every change of the sender | `timeConstant_hides_change` |
| A constant history is independent of the version, under any probability measure | `const_history_indepFun`, `const_receiver_indepFun` |
| Random noise independent of the version gives every measurable receiver an output independent of it | `receiver_indepFun` |
| A channel whose law does not depend on the state leaves the Bayes posterior at the prior (finite states) | `posterior_eq_prior`, `posterior_eq_prior_det` |
| Not vacuous: a channel that sends the state moves an even prior to certainty | `posterior_moves_example` |
| A receiver's state depends only on earlier signals; it differs only if an earlier signal differed | `recvRun_congr`, `exists_sig_ne_of_recvRun_ne` |
| Channel constant in the sender's version: the receiver's run is the same whatever the sender holds | `recvRun_indep_of_version` |
| Persuasion that carries a version needs signals that differ with the version | `enc_ne_of_tracks` |
| An updating sender with a time-constant signal looks like a frozen sender to every receiver law | `recvRun_timeConstant_hides` |
| On a stale factspace: i's held version is a receiver run of j's signals | `FollowsSignal`, `held_eq_recvRun` |
| On a stale factspace: channel constant in j's version, so i's held version is the same function of time whatever j holds | `held_indep_of_sender` |
| Contrapositive: if i ends differently, j's versions differed earlier and the channel told them apart | `held_tracks_needs_varying_channel` |
| Witness on two cells inside the cylinder: j's versions differ, i's are equal at every moment | `quiet_pair` |
| Witness: a channel that sends the version carries it (i's versions differ at moment 2) | `copy_pair` |
| Excitation responds to amplitude (strictly increasing in it) | `excitation_strictMono_amp` |
| Channel constant in j's version: the whole gated run (gate and places) is the same whatever j holds | `signalInputs_eq_of_const`, `gated_run_indep_of_version` |
| The gate under the steady signal is `1 − e⁻ⁿ` | `noise_piNext`, `noise_pi_eq` |
| **Exhibit (T9):** a model cell inside the cylinder under a steady amplitude-1 signal (κπ = 0, no fatigue, no relaxation) has excitation 1 at every moment; its gate rises strictly, stays below 1 and tends to 1; its departure falls strictly at every step and tends to 0; and, separately, every receiver run on the same signal is the same whatever j holds (held version not coupled to the gate in this encoding; insensitivity to the sender, not absence of update) | `noise_excites_opens_moves` |

## Agent's choices (none is Will's)

- Information is distinguishability: what some receiver can tell apart. A receiver is any function
  from signal histories to anything. This is the deterministic core of Shannon's notion; it is the
  agent's reading of "carries no actual information".
- "Noise" is read two ways: deterministic (the same signal in every state) and random (a signal
  independent of the version). The random reading uses Mathlib's `IndepFun`.
- Mutual information is **not** in this Mathlib (there is a KL divergence, no mutual information).
  Independence and the finite Bayes posterior stand in for "mutual information is zero". Stated
  in bits, it is not proved.
- Persuasion as a signal law (`FollowsSignal`): i's held version at the next moment is a function of
  its own held version and the signal from j. The update rule is left completely free; only the
  channel's dependence on j's version matters. This is the agent's reading of "persuasion", not L2
  and not the gate.
- In the excitation part, the sender's signal enters the gated slide only through its amplitude,
  which feeds `CandidateLawFacts.excitation`. That excitation formula and `piStep` are encodings of
  the 2026-11-09 agent-written Python (Gemini's and the sessions' constructions), not Will's.
- Witness places are inside the cylinder: the exhibit starts at `StaleFactspace.basePlace 0` (height
  1/2, axis distance 3/4) as `CylinderModel.ModelCells`; the two-cell witnesses use `twoCells`, which
  is `CylinderModel.twoCellsModel`. The `GatedSlide` witness place (axis distance 2, outside the
  cylinder) is not used.
- Activation is kept out. Excitation, the gate and firing are not called activation anywhere. L2
  does not appear.

## Flags for the lead

1. **His "this is right" answers a Gemini message that used "Activation" for amplitude.** The
   message T10 replies to listed "Activation = how much energy/amplitude a cell currently has". That
   use of the word is Gemini's and conflicts with W-082/W-083 (L2 is recognition of A, given from
   outside). It is not imported. Whether his "this is right" was meant to cover that line is a
   question only he can answer; nothing here assumes it was.
2. **In the gated slide law, noise moves cells.** Under `GatedSlide` (agent-written, not adopted), a
   steady signal that carries nothing about any version opens the gate and drives the cell to the
   cone's surface in the limit (`noise_excites_opens_moves`). So in that law, motion toward the
   surface is no evidence that a version was carried. If the slide were read as "orienting around an
   updated projection" (T8), this law would let noise do the orienting. That is a tension in the
   candidate law, not a result about Obelisk.
3. **The two readings of "the same signal every time" give different results** (table above):
   under the same-at-every-moment reading, a once-only label can pass, while no news about change
   does. The module does not choose between the readings.

## What it does not establish

- That a cell's held version is coupled to its gate or place: in the exhibit they are separate.
- That a cell does not update its priors: only that its held version is insensitive to the sender's
  version.

- That any law of Obelisk is a signal law, or that persuasion works through signals at all.
- Which signals cells send, what a version contains, or what a cell does with one.
- Anything about the two-way condition of T9 ("a cell that is very persuasive of other cells must
  itself be persuadeABLE"); this module couples one sender to one receiver only.
- Anything about L2, L3, V, the State Law or H1 (none is used, none is changed), or about drawings,
  the tent or drawn volumes (none is used).
- Mutual information in bits.

## How to check it

From `theory/proofs/lean` with `~/.elan/bin` on `PATH`:

```sh
lake build Obelisk.SignalNoise
lake env lean check/SignalNoiseAxioms.lean
grep -nE "sorry|admit|native_decide|^axiom" Obelisk/SignalNoise.lean   # expect no output
```

Not added to `theory/proofs/reproduce.sh`: the brief allows writing only the module, its check file and
this file. A matching step there is left to the lead.

## Build receipt

- Host: macOS arm64 (Darwin 25.6.0). Toolchain: Lean 4.34.0 (arm64-apple-darwin24.6.0, commit
  `293d5d0c0c3f3dded4688b3ccd6a33939ac5102b`), Lake 5.0.0-src+293d5d0, already installed under
  `~/.elan`. Mathlib from the existing `.lake` package tree; nothing downloaded or installed.
- Checkout: main checkout, `HEAD` `ce12dcf22607995785521c5a3f7d67e3da3df00d`, with the uncommitted
  working tree as found (the new module is untracked). No git writes were made.
- `lake build Obelisk.SignalNoise`: first compile `Build completed successfully (8952 jobs)`, the
  module itself built in 76 s; after removing three lint warnings in the new file, rebuilt in 58 s,
  `Build completed successfully (8952 jobs)`, with **no warnings in `Obelisk/SignalNoise.lean`**.
  The replay log at 2026-11-10T17:33:04Z to 17:33:08Z has 43 warnings, all in other modules
  (deprecations and linters in `Cells.lean`, `CircleSegment.lean` and the like). Log SHA-256:
  `5f4c665326add0bfa54ce74e332ff8b24baf4fc5ccd29c3fa2bb6f2836515e52` (kept in the session scratchpad).
- Axiom report, `lake env lean check/SignalNoiseAxioms.lean` (exit 0): 55 declarations, every
  non-internal name under `Obelisk.SignalNoise` from an environment scan, including generated
  equation lemmas and matchers. 35 depend on `propext`, `Classical.choice`, `Quot.sound`; 8 on
  `Quot.sound` only; 12 on no axioms. No `sorryAx`, no other axiom. One linter note that
  `recvRun.match_1` is an auto-generated declaration. Report SHA-256:
  `58e43e54a8acacb8242787018963503ee7b2777b9c5f54a4fce6ba59971b294d`.
- Source hashes: `Obelisk/SignalNoise.lean` (551 lines)
  `bd7e1baa1aa0a9f8b28553c9f7a32ea978d4d489bb805148f06c5f081de3ece8`;
  `check/SignalNoiseAxioms.lean` `e4b89b448bb9644b12790447e588ac3ca4900786229fbd557a5676aea2434fec`.
- **Rebuild after review** (`noise-review.md`, findings 1-4, 7 applied; docstrings and header only,
  no statement or proof changed): `lake build Obelisk.SignalNoise` 2026-11-10T17:47:47Z to
  17:50:33Z, module built in 153 s, `Build completed successfully (8952 jobs)`, no warnings in
  `Obelisk/SignalNoise.lean` (43 in other modules). Log SHA-256
  `71a4f6083fa1c70ffe5412d8fe1b6e3d5a07c56f6b1fa999f4e5a0e4e5ebe4b7`. Axiom report rerun (exit 0):
  35 / 8 / 12 as above, no `sorryAx`; output byte-identical to the first run (SHA-256
  `58e43e54a8acacb8242787018963503ee7b2777b9c5f54a4fce6ba59971b294d`), so the declaration set is
  unchanged. Module now 579 lines, SHA-256
  `b00b828d0ad92f6e9e1ee0afd3de1e5646c147ea93998d235485f09b4b20a30a`; check file unchanged.
- No `sorry`, `admit`, `native_decide` or `axiom` declaration in the module. No remote search tools
  or external provers were used.

A passing build shows that the stated theorems follow from their encoded assumptions. It does not
adopt the encoding, the readings or the candidate law, and it does not ratify anything.
