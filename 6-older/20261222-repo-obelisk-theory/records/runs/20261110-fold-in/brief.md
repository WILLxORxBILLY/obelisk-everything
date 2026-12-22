# Brief: fold in the work of 2026-11-09 and determine what sticks

Agent-written by the Claude Code head session `346801cb`, 2026-11-10. No tracker issue: the tracker export stops at 2026-10-29, and work since is recorded in `research/history/`.

## Will's orders (his words, agent-recorded from the live session)

- "We need to fold in all the work from today and determine what sticks and what needs to still be fleshed out more. That's top priority. That's why we started doing lean proofs"
- "Yeah do literally everything you possibly can up to where you need me. I'm off to bed. Just please use really good judgment and keep working till u need me"

## Question

Of the claims made in the 2026-11-09 work (the cone-dynamics dossier in `research/handoffs/cone-dynamics-20261109/`, the Lean module `theory/proofs/lean/Obelisk/ConeDynamics.lean`, and the MacBook audit in `research/handoffs/obelisk-lead-handoff-20261109/`), which are proved in Lean on Obelisk's own objects, which are true only of the candidate law's own definitions, which fail, and what is missing.

## Scope and boundaries

- The test is Lean: no `sorry`, no `axiom`, standard axioms only.
- Each prover writes only its own new module and that module's axiom report. No existing module, the build root, `reproduce.sh` or git state is touched.
- Nothing is adopted. By W-073 a proved result is "proved under [its] stated assumptions, but not adopted into the theory".
- No theory text is changed. Nothing is committed or pushed.
- Which motion the theory should have is Will's decision and is not chosen here.

## Inputs

- Repository at `5b95917` with the uncommitted work listed in `research/proposals/standing-2026-11-10/COMMIT-GROUPS.md`.
- Lean 4.34.0, the existing `.lake` cache, no downloads.

## Owners and reviewer

| Deliverable | Owner (model) | Reviewer |
|---|---|---|
| `Obelisk/WedgeLorentz.lean` | alpha-trion (Opus 5.5) | starscream (Sonnet 5.5) |
| `Obelisk/LevelMotionFacts.lean` | alpha-trion (Opus 5.5) | starscream (Sonnet 5.5) |
| `Obelisk/CandidateLawFacts.lean` | alpha-trion (Opus 5.5) | starscream (Sonnet 5.5) |
| `Obelisk/MoveKinds.lean` | alpha-trion (Opus 5.5) | starscream (Sonnet 5.5) |
| `Obelisk/TentVolume.lean` | alpha-trion (Opus 5.5) | starscream (Sonnet 5.5) |
| Claims-register locator repair | ratchet (Opus 5.5) | the head, by rerunning the checks |
| The sorted ledger, `research/proposals/standing-2026-11-10/FOLD-IN.md` | the head | starscream's review of the statements it rests on |

## Deliverable

`RESULTS.md` in this folder; the sorted ledger named above; the first review at `research/proposals/standing-2026-11-10/readers/R5-review-new-lean.md` and the second in `review.md` here.
