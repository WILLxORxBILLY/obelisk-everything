# Brief: research pass, Gate 0 (tracker #203)

Agent-written 2026-11-13 UTC by a worker session (worktree `claude/cone-state-space-af3d66`, branched from `main` at `0ae1dbcb`; not lead). **On whose word.** Will's "Go" to the plan put to him in that session. Everything here is an agent's proposal: nothing is adopted, no law is chosen, and nothing gives a meaning to an item he is holding (L3, V = L2·L3, the residual space, the density line, H1).

## The bet, in one paragraph

Two lines of work meet at one projection. The static line: read the cone as the space of states of a fact with outcomes is, isn't and neither; A is the test that sets is and isn't; the cone is what states can be; departure is how far an expression is from being realisable. The dynamic line (C-069 to C-075, tracker #195's hand-off, #196's margin): the landing forgets exactly the unit-square sector, out-and-back projects onto the product with the same readings, and the unseen sector runs under a partner law. The candidate link: out-and-back is an information projection, the fold of C-072 is the 45° mirror that swaps radius and depth (outside and inside of the cone), and what the adding surface cannot see has a canonical size that never increases when the fold's conditions hold.

## Gate 0 targets

| | Target | Checker | Owner |
|---|---|---|---|
| T1 | Under C-072 item 5's conditions, the shared information of the unfolded pair (what the adding surface cannot see) never increases; zero exactly on folded products; late decay at four times the one-walker gap | Lean (data processing for finite stochastic maps); falsifier on the records' exact encoding | alpha-trion (Lean); falsifier agent |
| T2 | With the fold's conditions broken, hidden information can be created; where | falsifier (exact rates, floats for logs) | falsifier agent |
| T3 | The fold is the radius-depth mirror; it carries the outside of the cone onto the inside, in `ConeSwitch`'s indexing | Lean | alpha-trion |
| T4 | Self-duality, equal cast arms, the mirror and the wall's product property: one condition or several | analysis and exact checks | this session |
| T5 | Out-and-back is the relative-entropy projection onto products with the same readings (Pythagorean identity); the lost count is the classical one | Lean | alpha-trion |
| T6 | Real three-outcome states project onto the solid cone; the round cone is its own dual only at 45°; departure is minus twice the smallest eigenvalue | Lean | alpha-trion |
| — | Prior art for every statement above, before anything is called new | Emergent Mind and literature | skyfire |

## Boundaries

- New Lean modules in `theory/proofs/lean/Obelisk/` of this worktree only, each headed "ADDED candidate encoding, adopts nothing", no `sorry`, no `native_decide`, ending with `#print axioms` for every main theorem (only `propext`, `Classical.choice`, `Quot.sound` allowed). Each new module imports only Mathlib and modules already built in the main checkout.
- Compiled standalone against the main checkout's existing build with the command below. Nothing is built or written in the main checkout; `lake build` is not run; `lake exe cache get` is never run; nothing is downloaded.
- No theory text, approvals, claims register, `main`, real data, or tracker writes by agents. No commits or pushes without Will's word.
- Literature: Emergent Mind searches in generic scientific terms only; no paper downloads without Will's word.

**Lean check command** (run from anywhere; writes nothing):

    B=/Users/will/Developer/obelisk/theory/proofs/lean/.lake; LP="$B/build/lib/lean"; for p in Cli LeanSearchClient Qq aesop batteries importGraph mathlib plausible proofwidgets; do LP="$LP:$B/packages/$p/.lake/build/lib/lean"; done; LEAN_PATH="$LP" /Users/will/.elan/toolchains/leanprover--lean4---v4.34.0/bin/lean <absolute path to the .lean file>

## Inputs

`theory/proofs/lean/Obelisk/{ConeSwitch,TheWall,OutAndBack,LandingKernel,RectangleSplit,CastGeometry,WedgeLorentz}.lean`; `theory/conjectures/C-069`, `C-071`, `C-072`, `C-074`, `C-075`; tracker #195's hand-off at `refs/heads/claude/thought-experiments-2-93752d` (`records/runs/20261112-noninvertible-explorations/HANDOFF.md`, `NOTES.md` entries 2, 5, 11, 17); `records/runs/20261112-margin-bridge/RESULTS.md`, `RESULTS-2.md`.

## Gate

If T1 fails on the records' exact encoding under the fold's conditions, stop and report rather than build on it. Otherwise Gate 1 goes deep on T1, T2 and T4.

## Deliverable

`RESULTS.md` here, findings first: what is proved in Lean, what was refuted, what is new and what is prior art, the predictions, and the meaning questions for Will in order. Reviewer: starscream.
