# Pack F-outside-024

## What this pack is

It is one slice (part 3 of 4) of `THEOREMS_LEDGER.md`, in the folder `obelisk-v6/audit-8d-2026-12-18`. The date comes from the folder name. The pack header says archive date n/a.

It is a long table. It has 1,397 full rows and the start of one more row at the end. Every full row is labelled the same way: status `LEAN_ONLY_OR_BACKGROUND_LANDED`, kind "theorem", and "present in recent Lean tree; not explicitly named in Codex session formulation". Each row gives a module path and a cut-off list of declaration names (001). The speaker is an AI.

The pack sits in the outside-problems folder, but **it contains no outside-problem write-ups**. For no item does it give a problem statement, a claimed result, a later correction, or a use of the algorithm. "Present in a tree" is not a check. The pack does not say any of these modules was built or verified here.

## The items asked for

The table below is by name only. I have not inferred what any problem is from a name.

| Folder or module | Problem | Claimed result | Status | Correction | Algorithm use |
|---|---|---|---|---|---|
| HC4Nine; SinkRankTwo (006, 007) | not stated | not stated | listed only | none | none |
| multi-cut-complexity, hc4/hc5 (018, 019) | folder name only | not stated | listed only | a `Counterexample.cubic_difference` and a `FrameObstruction` exist by name (020, 021) | none |
| fourth-moment-all-n (022, 023) | folder name only | mode-pair cases listed | listed only | none | none |
| public-record-magic-limit (016, 017) | not stated | names such as `Cube.Walk.rotationBound` | listed only | none | none |
| c76 gauging (012, 013) | not stated | names such as `no_dihedral`, `two_exact` | listed only | none | none |
| SignedLcsDimensionGap; ParityWynerTangent (010, 011) | not stated | not stated | listed only | none | none |
| RectangularHarper; Paley17Dichotomy (008, 009) | not stated | not stated | listed only | none | none |
| k11 reduction and decision (024, 025) | not stated | no outcome stated | listed only | none | none |
| lowrank-three-reduction (026) | not stated | not stated | listed only | none | none |
| Born, Cohen (014, 015) | not stated | names only | listed only | none | none |

A name such as `FromOtherness.born` (015) is not evidence that the Born rule was derived.

## What it says about the algorithm

Nothing. No step, loop, start condition or finish condition appears. The nearest items are names only: `ObeliskSearch.hit_join`, `isolate`, `memory_iff` (036, 037), a `ForceSwitch` module (004), a `Cone.lean` module (034), a memory-from-composition module (035), and various Otherness modules (003, 028 to 030, 040).

## What it adds, changes or corrects

It adds an inventory of which Lean files existed around 2026-12-18. It states no correction. Some names suggest negative results: `ExchangeAudit.impossible` (031), `occurrence_cannot_follow_from_static_postprocessing` (032), `GravityCountermodel.impossible` (033). The ledger does not say what they rule out.

## Cautions and contradictions

- I found no direct contradiction between rows.
- Row counts overstate distinct results. Many modules are copies under different paths, with the same declaration names (038, 039). Sixty groups of rows share the same opening run of names, covering 150 rows. This is a rough match on the first 60 characters, not a proof of duplication.
- Theorem counts are large. One module is listed with 1,254 (027). These are counts, not checked results.

## Missing pieces

- The statements themselves are in the Lean files, which are not in this pack.
- Parts 1, 2 and 4 of the ledger are not in this pack.
- For context only, I looked at the top of the source file, outside my pack. Its summary table counts 4,499 lean-only rows, 18 "refuted or closed route" rows, 32 "formulation vs Lean drift" rows and 5 "proved v7 canon" rows. Anyone looking for refutations or corrections should read that part.

## What I did not read

I read the whole pack, including the cut-off last row. Module paths and name lists are truncated in the source itself, so many module file names cannot be seen.
