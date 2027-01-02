# Shipping workspace

The frozen source for this release is commit `a876894371a9f56a1a0670d20734fbb2b49933cf`
(tag `v7.0-wave8-freeze`) in `/Users/will/Developer/obelisk-v7`. Keep that tree and
`/Users/will/Developer/obelisk-week-rundown-2026-12-16` read-only.

- `palomar/` is an independent Git repository. Each of `parity-wyner/`,
  `hc4-nine/`, `rectangular-harper/` and `two-port-visibility/` is a separate Lake
  project. Run commands in the selected package. Use Lean 4.36.0 and its pinned
  Mathlib dependencies. Keep the local `.lake/` caches out of Git.
- `v7-worktree/` is the separate full-project checkout.
- `bundles/` holds release archives. `papers/` and `vacuity-suite/` are separate
  destinations for manuscripts and tests of theorem hypotheses.
- Leave `.arkenos/` and `.optimus/` to their managing applications.

For Palomar, put statement-only holes exclusively in the advertised theorems
of `Challenge.lean`. Use only public Mathlib imports there. Supply every proof
in the independent solution tree. Match the names and types in `comparator.json`
and record scope and provenance in `formalization.yaml`. Run the build,
Comparator and fresh kernel replay described in `palomar/README.md`.
