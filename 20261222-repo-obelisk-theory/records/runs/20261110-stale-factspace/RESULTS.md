# Results: stale factspace, smallest honest encoding (work item 4)

Work item 4, session 62d1a55c, 2026-11-10, no tracker issue. Agent-written by the prover *Dated note, 2026-11-13 (agent-written; head session `b7231f99`, tracker #211, recheck of `review.md`):* tracker #115, filed retroactively 2026-11-11 (`brief.md` line 15); first committed in `6dc5ee22`.
subagent (Alpha Trion role) on the brief `records/runs/20261110-stale-factspace/brief.md`.
ADDED candidate encoding; adopts nothing. Reviewed independently (`review.md`, pass with
changes); findings 2 to 6 applied on 2026-11-10, finding 1 (tracker) left as it is on the lead's
word that Will's rules for this work do not use the tracker.

## What is his, and what is the agent's

His words, turn 8 (`research/handoffs/gemini-thread-20261109/TRANSCRIPT.md`, line 604), checked
against the transcript and quoted in the Lean header verbatim: "some agientic cells on the outside
cluster and move etc on the basis of stale factspace, and it is only through persuasion that they
are activated to orient around an updated projection of order or factspace". He called it a
hypothesis. It is not an approved claim and nothing here makes it one.

The brief also quotes turn 74 (2026-11-09) as "also why is nothing happening in factspace?". That
is the first sentence of his line only (TRANSCRIPT.md line 7324); the line goes on.

Everything else is the agent's: versions as a sequence indexed by whole numbers, a current index
that only moves forward, a held index per cell, the rule that no cell holds a version that does not
yet exist, persuasion as a bare yes/no given from outside, the one law, the word "staleness", and
every theorem.

## A picture first

Two cells sit on the floor of the picture, outside the cone, on opposite sides. Factspace moves on
one version per moment: version 0, then 1, then 2. The cell on the right is persuaded at every
moment and keeps up: at moment 5 it is oriented to version 5. The cell on the left is never
persuaded: at moment 5 it is still oriented to version 0, five versions behind. Neither cell has
moved; nothing in the encoding says that being behind changes where a cell is or where it goes.
That last point is the whole open question.

## The encoding (`theory/proofs/lean/Obelisk/StaleFactspace.lean`, namespace `Obelisk.Factspace`)

`StaleFactspace C V`, over any cell history `C : Cells Label ℕ` (Obelisk's own `Cells`, Cells.lean):

- `version : ℕ → V`: the versions of factspace. Contents unused; what a version contains or
  determines is not said. Versions are not cells and have no place; nothing is put inside the cone
  (W-016: "no, nothing can be placed inside the cone.").
- `cur : ℕ → ℕ`, monotone: the current version at each moment; factspace only moves forward.
- `held : Label → ℕ → ℕ`: the version each cell is oriented to.
- `held_le_cur` (added assumption, the agent's): no cell is oriented to a version that does not yet
  exist.
- `persuaded : Label → ℕ → Prop`: given from outside. It is the agent's reading of his word
  "persuasion", as a yes/no event at a moment. It is not L2 activation (W-082, W-083: how strongly
  actors recognize A as existential and consequential, received from outside) and not
  persuadability. Not tied to the gate of `CandidateLawFacts` (work item 3); joining them is
  possible and not done.
- `law`, the only law: `held l (n+1) ≠ held l n → persuaded l n`.

Not encoded, on purpose: that a persuaded cell adopts the current version; which version it adopts;
anything a version determines for a cell (target, direction, pull, height, place).

## What is proved (20 theorems, 7 definitions and 1 structure)

Numbered by the brief's items. The Lean file's sections run in a different order; its section
number is given in brackets.

1. **Quiet keeps the version.** [Lean §1] `held_succ_of_not_persuaded`; `held_eq_of_quiet` (no persuaded
   moment in `[a, b)` gives the same version over `[a, b]`); `held_eq_start_of_never_persuaded`;
   `exists_persuaded_of_held_ne` (a change of version between `a ≤ b` needs a persuaded moment in
   between).
2. **Persuasion is necessary, not sufficient.** [Lean §4] `persuasion_not_sufficient`: over any cell history
   and for any cell, a model where the cell is persuaded at moment 0 and keeps its version, though
   factspace has moved past it at moment 1. `older_version_allowed`: the law does not say which
   version is adopted; a persuaded cell that was current can turn to an older version.
3. **Two cells, two versions, one moment.** [Lean §5] `twoCells` is a genuine `Cells Bool ℕ`: two cells at
   half height, three quarters of a unit from the axis (off the surface, below A, inside the cylinder; moved there on 2026-11-10 after Will asked why a picture showed a point outside the cylinder: they were first at height 0, two units out, outside the cylinder), at opposite directions
   (`twoCells_place_ne`). In `twoCellsSF` at moment 1 the persuaded cell holds version 1 and the
   never-persuaded cell holds version 0 (`twoCells_different_versions`).
4. **Staleness** [Lean §2] `cur n − held l n` (`staleness`, `staleness_add_held`). The encoding's
   consequences: for a never-persuaded cell it equals `cur n − held l 0`
   (`staleness_eq_of_never_persuaded`), so it grows without bound if factspace keeps moving
   (`staleness_unbounded_of_never_persuaded`); over a quiet interval it never falls
   (`staleness_mono_of_quiet`); it falls from one moment to the next only at a persuaded moment
   (`persuaded_of_staleness_drop`). In the two-cell model it is `n` for one cell and `0` for the
   other (`twoCells_staleness`).
5. **The encoding constrains no places.** [Lean §3] `exists_over`: for any cell history whatsoever, any
   versions, any forward-moving current index and any persuasion predicate, a stale factspace with
   exactly those data exists (`frozenAt0`: every cell holds the moment-0 version forever).
   `transport` with `transport_held`, `transport_persuaded`, `transport_cur`, `transport_version`:
   a stale factspace over one history is, field for field, a stale factspace over any other
   history with the same labels. These hold by `rfl`: the cell history `C` is a phantom parameter
   that no field mentions. They are not theorems about motion; they say only that the record does
   not depend on the cells. **As encoded, stale factspace does not yet affect anything a cell
   does. That link is exactly the open question.**

**Agent observation, not his.** Staleness grows in quiet time and can fall only when a persuasion
arrives (item 4 above). That is one way "dormant" potential could be carried. The word is his,
but from a different question, not from turn 8: "how over longish spans potential activation and
excitement can lie dormant" (TRANSCRIPT.md line 7063). Attaching it to staleness is the agent's
guess. The picture: a cell left alone
accumulates distance from the current factspace, and the size of that distance becomes visible
only at the moment it is persuaded. Nothing proves this is what he means, and nothing yet makes
staleness change what a cell does.

## What this does not establish

- Nothing about place, motion, clustering, the drawn volume or any reading: the versions are
  independent of the cells' places by construction (item 5).
- Nothing about persuadability. "Persuaded" here is an event at a moment, not the capacity to be
  persuaded. "An unpersuadable cell never updates" (the next-session brief's wording) holds here
  only when read as "a cell never persuaded at any moment never updates". Tying `persuaded` to the
  persuadability of `CandidateLawFacts` would need an added link, not made.
- Nothing about presence: `Cells` gives every label a place at every moment and keeps presence
  separate; the held version is likewise defined whether or not the cell is present.
- No order on versions beyond their index; no claim that versions accumulate facts.

## Build and axiom receipt

- Host macOS arm64; `lean --version`: Lean 4.34.0, arm64-apple-darwin24.6.0, commit
  `293d5d0c0c3f3dded4688b3ccd6a33939ac5102b`; Lake 5.0.0-src+293d5d0; `lean-toolchain`
  `leanprover/lean4:v4.34.0`. Repository HEAD `ce12dcf22607995785521c5a3f7d67e3da3df00d`; the
  two Lean files are uncommitted. Nothing downloaded; no `lake exe cache get`, no `lake update`.
- `cd theory/proofs/lean && lake build Obelisk.StaleFactspace`: `Build completed successfully
  (8935 jobs)`. No warning in `Obelisk/StaleFactspace.lean`; the 47 replayed warnings are in
  dependencies (Cells.lean, CircleSegment.lean and others: deprecated Mathlib names, `simpa`).
- `lake env lean check/StaleFactspaceAxioms.lean`: 32 declarations reported (every declaration of
  the module, plus the structure's constructor and three of its fields). All 32 depend on exactly
  `propext`, `Classical.choice`, `Quot.sound`. None names `sorryAx`. The source contains no `sorry`,
  `admit`, `axiom` or `native_decide`.
- Rerun after the review changes (wording and section numbers only; no statement or proof
  changed): same outcomes, 8935 jobs, no module warning, 32 of 32 axiom lines exactly `propext`,
  `Classical.choice`, `Quot.sound`, no `sorryAx`.
- SHA-256 (after the review changes): build log
  `7fc7e7ced567a74dfdba8861eb4a88bff65081801d235226cf9f39bbf71e7df8`, axiom log
  `7e31f76f2172384474a531b513bbc4fc1d5942674918d118a436d5e560f73251` (unchanged from the first
  run; both kept in the session scratchpad, not in the repository, under the brief's write limits);
  `Obelisk/StaleFactspace.lean` `ecdefe79ca5c0b551d3a1e4f973e57356e62a5ae129a6275021ab1bc6795ffc5`
  (first run `8d85d53dc8953009de731925c4ece7c1f0747b3a77138a7deeeff7a85ec6d933`);
  `check/StaleFactspaceAxioms.lean`
  `0b486542c32e00f3eb58011f42fe5a99b85c1c1aacf66fdb58c0e0a005afb0cd`.
- Not done, under the brief's write limits: no step added to `theory/proofs/reproduce.sh`, and the
  module is not imported by the build root `Obelisk.lean`. Both would be edits to existing files.

## How to check

```bash
cd theory/proofs/lean
lake build Obelisk.StaleFactspace
lake env lean check/StaleFactspaceAxioms.lean
grep -nE 'sorry|admit|axiom |native_decide' Obelisk/StaleFactspace.lean   # expect nothing
```

A passing build shows the stated theorems follow from the encoded assumptions. It adopts no
definition and ratifies nothing.

## The open question, for him

What does the version a cell is oriented to determine for that cell? Put plainly: when a cell
outside is still oriented to an old version of factspace, what about that cell is different from
a cell oriented to the current one: where it heads, which way it faces, how strongly it is pulled
in, or something else?

A second part, from `older_version_allowed`: may a persuaded cell go back to an older version of
factspace, or only forward? The law as encoded allows going back, because it says nothing about
which version is adopted; he has not said.

**His answer (Will, 2026-11-10, relayed by the lead, verbatim):** "i dont know this is a research
question so lets research it". No candidate is selected. What a version determines for a cell, and
whether a cell may go back to an older version, both stay open as research questions; nothing in
this encoding answers either.
