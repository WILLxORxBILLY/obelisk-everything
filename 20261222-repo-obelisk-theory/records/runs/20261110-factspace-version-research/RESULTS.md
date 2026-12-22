# Results: what could the version of factspace a cell holds decide for it?

Agent-written 2026-11-10 by the Claude Code session `62d1a55c`. No tracker issue. Nothing here is adopted or selected. His answer to the question was: "i dont know this is a research question so lets research it" (ledger row `dec-20261110-factspace-version-research-it`).

Sources in this folder: `prior-art.md` (prior work, Opus 5.5 scout), `lenses.md` (five lenses, Opus 5.5 adviser), `lean-comparison.md` (Lean, Opus 5.5 prover; module `theory/proofs/lean/Obelisk/VersionCandidates.lean`, 108 declarations, all on the three standard axioms, rebuilt and rechecked by this session), `review.md` (independent review of the Lean strand: pass with changes, nothing blocking; its findings 5 and 6 are applied to the table below).

*Round 2 (pointer added 2026-11-11, agent-written by a subagent of the Claude Code session `62d1a55c`, tracker #132):* a second round encoded the readings this round left out. See `lean-round2.md` in this folder (module `theory/proofs/lean/Obelisk/VersionReadings2.lean`, outside the build root) and its independent review `review-round2.md` (pass with changes, none blocking; findings 1 to 8 applied on 2026-11-10 as wording only). This page describes round 1 and was not rewritten for round 2. Nothing in either round is adopted or selected.

## The candidates side by side

Picture: two cells at one place outside the cone; one holds the current version, one an old one.

| Candidate | What tells the stale cell from the current one (Lean) | Drawn volume (tent, sector, sweep) | Prior work (`prior-art.md`) | Lenses (`lenses.md`) |
|---|---|---|---|---|
| 1. The version decides where the cell is pulled, and the only targets are the cone's own (the surface point straight in) | Nothing: same next place, same whole future, for every version record (`coneRule_same_next`, `coneRule_same_future`, `followsTarget_versionBlind_iff`) | never rises (`coneRule_volume_le`) | — | the collapse is the lenses' first point |
| 1. Same, with a map from each version to a point on the surface for each cell | Where it ends up: the two part (`aim_split`); if the old version's target differs from the current one's (an assumption, not derived), the stale one can settle at the surface, fully compatible, at the wrong place (`stale_lands_elsewhere`); a never-persuaded cell converges to its old target (`never_persuaded_converges`) | can strictly rise, for each drawing: one hand-built two-cell example, one step at rate 1/2 (`aim_can_raise`); from the same place, rate and companion the current cell's step does not (`step_contrast`) | the most precedent: anchored opinions, old plans, last-broadcast values, the unpersuaded receiver's default action, stored target patterns | Bach, Gärdenfors, Levin (with gating) lean here |
| 2. The version decides how hard the cell is pulled | Only when it arrives: same line, same end point (`strength_same_track`, `strength_same_limit`), the staler one never closer in, when the pull falls with staleness and both start at the same departure (`strength_lag`); a never-persuaded cell starting off the surface, with every pull below 1 and factspace moving on without end, stops for good short of the surface (`strength_stalls_forever`) | never rises (`strength_volume_le`) | one source (staleness-scaled learning rates); elsewhere strength is a separate setting beside the target | no lens supports it; it puts the version on the axis he separated it from ("a cell can be highly excited and still not update its priors") |
| 3. The version decides nothing about motion | Nothing: identical futures (`nothing_same_future`); the version could matter only for persuasion, which is not modelled | never rises (`nothing_volume_le`) | precedent only where the holder does not move | Gärdenfors's meeting-of-minds work partly |

Not encoded: Levin's gated reading (the old target stays silent until the cell is disturbed), Deacon's (a version closes off routes rather than pointing at a place), Hoffman's (a version ranks which moves pay), and "who can persuade whom", which prior work supports well as an addition to (1).

## What the research turns up

1. Candidate 1 says something only if a version carries, for each cell, a point on the surface. The cone is the same in every version and departure never refers to a version, so without that map candidate 1 is candidate 3. This is proved, not argued.
2. With that map, a stale cell can be at zero departure, fully compatible by the approved text's measure, and still in the wrong place. Compatibility as approved would not see staleness.
3. With that map, the drawn volume can rise under all three drawings because of staleness alone, while the slide never raises it.
4. Attaching a target point to a cell meets the approved text: targets belong to agents ("an agent is whatever moves cells toward a target pattern"), not to cells. The Lean encoding puts the aim on the cell's label; that choice is the prover's and is his to rule on.
5. In prior work an update is almost never set off by persuasion from another agent, and almost always goes to the newest version. His "only through persuasion" and the encoding's open choice of version both depart from precedent.
6. Whether a persuaded cell may go back to an older version is allowed by the encoding (`older_version_allowed`) and is his to say.

## Limits

- Prior work: several primary papers were read only through tutorials or summaries; Carroll's model, possibly the closest economic match to "only through persuasion", could not be read. Listed in `prior-art.md`.
- Lenses: mostly second-hand (from `records/runs/20261027-meaning-lenses/ADVICE.md`) or from memory, labelled as such; only Durant et al. 2017 was opened.
- Conduct: the scout sent two requests to `queue.acm.org` that the site's robots file disallows (its parser ignored `*` wildcards). Both were refused, not retried, and nothing from them was used. Recorded in `prior-art.md`, "Conduct record (web)".
- No experiments on data were run.
