# C-046 Expression on fixed places: what a field does to it

```text
id: C-046
status: proved
approval: W-106
aliases: []
claim-map: []
lean: [Obelisk/PlaceLattice.lean, Obelisk/DriftDiffusion.lean, Obelisk/DriftDiffusionConvergence.lean, Obelisk/LatticeDynamics.lean]
assumptions: [a finite set of fixed places with symmetric links; expression is a non-negative amount at each place; change is by flows along links at rates that may depend on a field read at the two ends]
```

Agent-written 2026-11-11 (Claude Code session `e13cf057`, tracker #160; modules of tracker #144 and #146). `proved` means the statements below are Lean theorems under the stated assumptions. No law of change is chosen here, and none is to be put to Will as a choice; this record says what each family of laws would do.

## His words it formalizes

- Ruled: a cell is "a fixed place" (W-090); each cell is one fixed spot, the same as a pixel or voxel (W-093).
- Stated: "the space is lattice coordinates that is characterized by waves of charge or expression. its not a bunch of ... dot entities dancing around" (ledger `dec-20261111-cylinder-talk-typed-messages-backfill`; one word of that sentence is left out at the dots).
- Stated: "what the coordinates fundamentally represent is gradients of energy." (ledger `dec-20261110-coordinates-represent-gradients-of-energy`)
- Asked: "Wouldn’t the field basically just determine the diffusion gradient?" (ledger `dec-20261110-field-determines-diffusion-gradient-question`)

## Statement

1. **Fixed places cannot be the old moving cells relabelled.** A finite set of places is carried into itself by a step that multiplies every place's departure by a fixed fraction strictly between 0 and 1 only if every place already lies on the surface. So results proved for cells that slide inward do not transfer by renaming; each must be restated as a change in what the places hold. (`no_finite_lattice_closed`)
2. **A grid that obeys the cast.** For every N there is a connected grid of fixed places in one half-plane, every one of which casts both arms onto the cone. (`sliceGrid_obeysLaw`, `sliceGrid_connected`)
3. **Flows conserve.** Any law that moves expression along links keeps the total, and keeps every amount non-negative when the step is small enough. (`total_flowRun`, `flowRun_nonneg`)
4. **The answer to his question, for the collecting law.** If expression passes along links with a bias set by a field Φ, the pattern it settles to satisfies log u_j − log u_i = β(Φ_j − Φ_i) on every link: the field's gradient is the settled gradient of expression, up to the one constant β. (`drift_settled_log_gradient`, `collect_log_gradient`)
5. **A field that only eases passage leaves no gradient.** If the field changes how easily expression passes but not which way, the settled pattern is even across all linked places, whatever the field. (`ease_settled_even`, `pass_settled_even`)
6. **The settled pattern is unique and always reached.** On a connected set of places, under any balanced law, there is exactly one settled pattern for a given total, and every run converges to it from every start. (`settled_unique`, `flowRun_tendsto`)

In plain words: yes, under one family of laws the field determines the gradient that expression settles to, and item 5 shows this is not automatic: a field can act on the space and leave no gradient at all. Which family holds is an empirical matter with different predictions.

## Why it matters for tests

Items 4 and 5 make opposite predictions from the same field: a settled gradient that tracks the field, or none. Item 6 has consequences that can fail in data, and they are two different tests (*corrected 2026-11-12 from one sentence that ran them together; proved in C-050*). A lasting net current round a loop of places at the settled state rejects balance: it is the exact mark of a law that is settled and not balanced. Cycles that persist reject more: inside the step condition every law of this first-order kind with a fixed field, balanced or not, settles, so a persistent cycle rejects the whole kind. A run may still overshoot and alternate while it dies away; only persistence is excluded. The settled pattern by itself shows neither: on three or more connected places, every settled pattern a balanced law gives, item 4's included, is also given by laws that are not balanced, so item 4's relation is consistent with balance and is not evidence of it. These outcomes are live, and they bear directly on his statement that the space is characterized by waves; see C-043.

## Proof status and limits

- Lean: four modules outside the core build (121, 50, 85 and 52 declarations), no gaps, only the three standard axioms; independent review in `records/runs/20261111-lattice-and-law/review.md` (that review pinned the files before some declarations were renamed; the modules were rebuilt clean since, not re-read line by line).
- Item 4 is close to true by construction: the bias is built from the field, so the result says how the built-in bias shows in the settled pattern. It is a consistency result, not a discovery about the world. What it rests on is a ratio between the two directions along each link (forward over backward rate equal to e^{β(Φⱼ − Φᵢ)}). The assumption line above, rates that may depend on a field read at the two ends, does not impose that ratio: such rates, even ones that depend on the field only through its difference, can give a law balanced against nothing (C-051 item 8, *added 2026-11-12*).
- These are first-order relaxing laws. Under the step condition they cannot carry a lasting wave (*corrected 2026-11-12*: at the boundary step a balanced one can alternate for ever and one that is not balanced can rotate round a loop for ever; C-050 item 6). They say nothing about energy. They are the diffusion end of the dynamics, not the whole of it.
- The assumption line says "symmetric links". Items 4 to 6 are for such laws. The corrected test sentences above also speak of laws that are not balanced, including one-way ones; those are under C-050's assumptions (non-negative rates, places connected in the direction of flow), not this record's (*added 2026-11-12, C-055*).
- What field the cone generates is not fixed here; his statement is that it "is very much determined by its innards" (ledger `dec-20261110-field-determined-by-innards`).
- *Added 2026-11-13 (agent-written; alpha-trion for the head session `b7231f99`, tracker #211, workstream P5):* two of the four modules, `DriftDiffusion` and `DriftDiffusionConvergence`, are in the build root since 2026-11-13, as ones the trunk (C-080) uses (tracker #211, workstream P4; `theory/proofs/lean/Obelisk.lean`); `PlaceLattice` and `LatticeDynamics` stay outside it. So "four modules outside the core build" above now holds for two; being in the root adopts nothing. Nothing proved here changes.

## Known law

"Balanced" is detailed balance, and items 4 and 5 are in Kolmogorov (1936, read in the original), stated there for probabilities on a finite set where this record has amounts. Item 6, that every run converges, is not in that paper alone. Items 1 to 3 are elementary. Sources, and how much of each was read: `records/runs/20261111-defense-prior-art/PRIOR-ART.md`.
