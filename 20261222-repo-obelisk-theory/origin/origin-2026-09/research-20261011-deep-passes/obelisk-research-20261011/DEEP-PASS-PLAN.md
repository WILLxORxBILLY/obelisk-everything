# Deep research pass: plan (90 minutes)

**Goal:** one breakthrough for Obelisk: a new property, object or rule that fits the current paradigm and takes it fundamentally further. Everything it produces is PROPOSED until Will says yes.

## The bar every candidate must clear

A candidate is scored on five tests. All five are needed to win.

1. **Fits.** It uses the existing primitives, or one new primitive defined geometrically. It conflicts with no ruling, or names the one ruling it would change.
2. **Moves the theory.** It either yields a non-trivial theorem provable in Lean from the current rules plus the candidate, or it closes an open item: the dynamics, stigmergy, internal motion, the drawing rule, the interior, measurement, or the cross-axiom frame.
3. **General.** It can be stated for any system (S28 item 5), with no human-only terms and no "feedback".
4. **Testable.** It implies at least one hypothesis with a stated falsifier.
5. **New.** It is not a known law with a new label. Its nearest prior work is named, and so is where it differs (§7).

## Waves

| Wave | Minutes | Agents | Job | Output |
|---|---|---|---|---|
| 0 | 0–5 | me | Freeze one canon packet: theory rulings S1–S52 verbatim, RULES/SIGNATURE in brief, open items, language rules, the bar above | `deep-pass/CANON.md` |
| 1: Diverge | 5–20 | 10 in parallel | Each takes one lens and returns 3 candidates in a fixed schema: plain; formal; what it adds; what it requires; rulings touched; one theorem it enables; one falsifier | ~30 candidates |
| 2: Converge | 20–35 | 1 clusterer, then 3 independent judges | Merge duplicates and combine near-misses. Each judge scores every cluster on the five tests, blind to the others | Top 8 |
| 3: Deepen | 35–55 | 8, one per finalist | Exact definitions in the theory's terms; consequences; a Lean file attempting the key theorem; the nearest prior work; a hypothesis | 8 dossiers and 8 Lean files |
| 4: Attack | 55–70 | 8, one per finalist (none attacks its own) | Hunt for conflicts with rulings, hidden added laws, triviality or tautology, vacuous Lean hypotheses (check that a model exists), and prior art (web, public literature only) | Survives / repairable / dead |
| 5: Synthesize | 70–85 | 2, plus me | Repair survivors; test whether two of them compose into one stronger object; final Lean build of the winner | `BREAKTHROUGH.md`: 1 winner, 2 runners-up |
| — | 85–90 | me | Read, check and put one question to Will | — |

**About 32 agents in total. Rough cost: 4–6 million tokens.**

## Wave 1 lenses

1. **Convex geometry and duality.** The 45° self-duality; the interior as "tests".
2. **Measure and integral geometry.** Symmetric difference; Steiner-type formulas; where the gap sits.
3. **Dynamics and attractors.** Agents, cycles, basins, the gap as a Lyapunov-type quantity.
4. **Work, energy and information.** Density; the direction warning (PW26).
5. **Shared-state coordination.** Stigmergy.
6. **The interior and its residual.** Will's newest item.
7. **Order and causal structure.** The cone as an order; reach.
8. **Scales and symmetry.** The invariance group of the theory (rotation about the axis only), and what follows from it.
9. **Windows and gluing.** Raw change adds up across chained windows but L3 does not; readings across scales.
10. **Critic.** Structural holes and asymmetries. For example, the input/output direction plays no role in L3 at all.

## Guardrails

- **Writes.** Everything is written only in `~/exports/obelisk-research-20261011/deep-pass/` and in cloned Lean copies. Nothing goes to the formalization folder, the record, Hermes or a repository.
- **Lean.** At most 4 checks run at once (26 GB RAM). Each finalist gets its own file and runs `lake env lean`. No build directories are shared.
- **Web.** The 200-search budget per turn ran out last time, so searches are rationed:
  - Wave 1: none.
  - Wave 3: up to 5 per agent.
  - Wave 4: up to 10 per agent.
  - Queries are public literature only, with no project words.
- **Schemas.** Every wave returns structured fields, so the next wave builds on exactly what came before.
- **Labels.** Every output is labelled PROPOSED or HYPOTHESIS, and every assumption that no ruling supplies is labelled ADDED.
