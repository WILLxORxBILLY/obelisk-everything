# Brief: which reply conserves what the cone reflects, and the threshold under the store chosen

**tracker #211**, workstream R. Owner: alpha-trion (subagent of the head session `b7231f99`).
Reviewer: to be named by the head (never the owner). Branch: `claude/head-b7231f99-20261113`
(working copy `/Users/will/Developer/obelisk/.claude/worktrees/head-b7231f99`). Date: 2026-11-13.

Agent-written summary of the head's brief, as received in the subagent prompt. It is not Will's
wording.

## Question

Prove in Lean which reply rule conserves what the cone reflects, and what the store the brief
describes as Will's choice does to the threshold under it. Will's approved text
(`theory/CURRENT-POSITION.md`, "The surface — open conjecture", W-095) quotes him: "whatever energy
the cone doesn't reflect, it absorbs." The head's floats and fractions
(`.../scratchpad/replymath/conserve2.py`, `threshold.py`) on the cone counted all the way round
(C-059's lattice) found that, with a reply split from cell `k` to place `x` with weight
`K x k · w k`, the volume-weighted total the places hear equals the total the patches send back for
every one-place sending under the shared-out reply (`w k = 1 / feed k`), and not under per unit of
surface (`w k = 1 / area k`) or heard in full (`w k = 1`).

## To prove, in order

1. The conservation identity on any finite medium, and its corollary: conservation for every reply
   exactly when `w k · feed k = 1` at the fed cells (the shared-out reply); preferably over the
   replies produced by one-place sendings.
2. Round the axis: per unit of surface and heard in full do not conserve; the exact
   per-unit-of-surface factor at an even split (about `n/2` near A, `1/2` at the rim), not constant
   for `n ≥ 2`.
3. Shared out, any store law whose share at rest lies in `[0, 1]`, any lattice and split: no resting
   state other than silence while the gain is at most one (C-044's class).
4. If within reason: for the family's hardening store counting arrivals per unit of surface (share
   `κI/(κI + λ)`, `I` the arrival at the cell over `area n k`; answer `γ h/(h + 1)`), under the
   shared-out reply, an explicit gain above which a lit resting state exists on every lattice. The
   head's floats at `κ = λ = 1`: least gains 3.45, 3.34, 3.32, 2.99, 2.81 at `n = 2, 4, 8, 16, 24`;
   per unit of feed exactly `1 + 2√(λ/κ) = 3`.

## Boundaries

Files: `theory/proofs/lean/Obelisk/ReplyConservation.lean` (outside the core build, header "ADDED
candidate encoding, adopts nothing", house style of `ReplyCount.lean`), its axiom report
`theory/proofs/lean/check/ReplyConservationAxioms.lean` (environment scan, every declaration), and
this run folder. No other file is edited (another alpha-trion edits `theory/` text; the head
registers modules, so `theory/proofs/reproduce.sh` is left for the head). No commits; nothing
downloaded; never `lake build`, `lake update`, `lake exe cache get`; compile with `lake env lean`.
No `sorry`; only `propext`, `Classical.choice`, `Quot.sound`; no `native_decide`; every instance
named. Nothing is adopted; nothing is read as activation; no meaning is given to anything Will holds
(the 45-degree angle, A, the density line, "approached but never reached", the room left around the
cone).

## Deliverable

`RESULTS.md` (findings first: each theorem's name, plain statement and hypotheses; what is not
proved; the axiom report; anything false as the head stated it), `build.log`, `axioms.log`, and the
numeric scripts used.
