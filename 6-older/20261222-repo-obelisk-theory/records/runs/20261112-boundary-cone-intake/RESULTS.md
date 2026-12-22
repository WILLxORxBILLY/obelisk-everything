# Results: the Boundary-Cone Dynamics package pinned, and one test of its main claim (tracker #194)

Agent-written 2026-11-12 by the Claude Code session `58aa4fb9` (a worker session; not lead), which also ran the test. Not independently reviewed. Nothing here is adopted, and nothing in the package is made a claim of Obelisk by this record.

## Findings first

1. **The claim survives the test.** In the package's own model, an opposing cast alone, with no budget and no directed term, produces a lasting cycle. It was not an accident of one setting or of the step size.
2. **It holds only in a band, and only when the opposer is rewarded less than the builder.** In the one-patch model the cycle occupies 30 of 247 settings scanned without a budget: the opposer's own return between 0.9 and 1.8 (the builder's is 2.0) and the erosion gain between 8 and 16. Below the band both casts stay on and nothing moves (deadlock). Above it both casts mostly die (collapse); at the lowest opposer returns (0.8, 0.9) it is deadlock instead, or opposition switched off at the strongest erosion. When the opposer's own return is 1.9 or more there is no cycle at any erosion gain scanned: deadlock, then collapse.
3. **The package's one cone run is real and robust, and its band is narrower.** The run reproduces to the printed digits (period 0.55). It is unchanged over three times the horizon, and at half and a quarter of the step the period moves from 0.55 to 0.54 to 0.53. On the cone the band is erosion gain 12 to 16 at most (12 only, once the opposer's return reaches 1.5); at 8 and 10 both casts stay on and steady, and above the band the whole cone collapses.
4. **The cycle belongs to the model the package later moved away from.** The model tested here is the package's Part 3 model, in which opposers gain where structure is strong. Will's statement of 2026-11-12 is the other way: opposition works on the shaky ground first. The package's Part 4 model was rebuilt on that statement, and its own delivered table shows no measured period for any run without the directed term put in by hand (its rings read "hot seam, steady"; its cone reads "hot seam, cycling" with no period). Whether opposition cycles under Will's own statement was not tested here and is not shown by the package.

## What was done

**Pin.** The eleven files of `~/Downloads/boundary-cone-dynamics-20261112` were copied byte for byte to `research/handoffs/boundary-cone-dynamics-20261112/`, each compared with its source, with `CHECKSUMS.sha256` (verified) and `PROVENANCE.md`. The five scripts were searched for file, network and process calls (none) and `obelisk_testbed_v2.py` was read in full before it was imported.

**One-patch scan** (`patch_scan.py`, output `patch_scan.out`). The model is three numbers: how active the builders are, how active the opposers are, and how much structure the patch holds. It was written out from the package's equations and agrees with the package's `patch_rhs` to 1.6e-14 at 2,000 random points. Scanned: the opposer's own return from 0.8 to 2.6 in steps of 0.1, against erosion gain 1, 2, 3, 4, 6, 8, 10, 12, 14, 16, 20, 24, 30; with no budget and with budget 0.3; from the package's start and from a built patch with faint opposition; by an adaptive stiff solver (LSODA, relative tolerance 1e-9) to time 200. A setting counts as a lasting cycle only if the swing over the last quarter of the run is within 3 per cent of the swing over the quarter before it.

| Budget | Lasting cycle | Where | Period | Otherwise |
|---|---|---|---|---|
| none | 30 of 247 settings, the same from both starts | opposer's return 0.9 to 1.8; erosion 8 to 16 | 0.56 to 1.66 | deadlock below the band, collapse above it |
| 0.3 | 18 of 247, the same from both starts | opposer's return 1.4 to 1.9; erosion 6 to 12 | 0.66 to 1.57 | opposition switched off when its return is 1.1 or less; deadlock; collapse |

No setting was left undecided at time 200. On twelve of the no-budget cycle settings the package's own method (forward Euler) at its step and at a quarter of it gives the same period as the adaptive solver to three digits and the same swing to within 0.003.

The package's own `patch()` function, run on a setting it was not delivered with (no budget, opposer's return 1.4, erosion 12, the cone run's setting), gives a cycle of period 0.61, and the resting state there has a pair of eigenvalues 3.45 ± 10.98i: the state is unstable by oscillation. Its delivered one-patch rows reproduce (deadlock at no budget with return 2; a dying oscillation at return 1.0 and erosion 6; a cycle of period 1.57 at budget 0.3).

**Cone rerun** (`cone_rerun.py`, output `cone_rerun.out`). The package's `sim` was called unchanged.

| Run | Outcome | Period | Swing |
|---|---|---|---|
| As delivered (return 1.4, erosion 12, built start, time 40, step 0.004) | in-phase cycle | 0.55 | 1.575 |
| Step 0.002 | in-phase cycle | 0.54 | 1.491 |
| Step 0.001 | in-phase cycle | 0.53 | 1.446 |
| Time 120 | in-phase cycle | 0.55 | 1.575 |
| Starts "poles4" and "base" | in-phase cycle | 0.55 | 1.575 |
| Start "pole" | a cycle on part of the cone, activation 0.10 | 0.62 | 1.156 |

Nearby settings, as delivered otherwise (C in-phase cycle, D both casts on and steady, X collapse):

| Opposer's return \ erosion | 8 | 10 | 12 | 14 | 16 | 20 |
|---|---|---|---|---|---|---|
| 1.2 | D | D | C | C | C | X |
| 1.3 | D | D | C | C | X | X |
| 1.4 | D | D | C | C | X | X |
| 1.5 | D | D | C | X | X | X |
| 1.6 | D | D | C | X | X | X |

The package's code labels the D cells "lock-in all-on"; their net alignment is 0.04 to 0.17, so both casts are on, which the package's text calls deadlock.

## Why it cycles, in plain terms

The opposers switch on and off sharply and quickly; structure changes slowly. With opposers on, structure is worn down. If it is worn below the level at which the opposers' own return still holds them on, they switch off; structure then rebuilds; when it is high enough they switch on again. That loop closes only if the opposers let go before the builders do, which is why it needs the opposer's own return to be lower than the builder's. If opposers hold on as long as builders, both go down together (collapse), or erosion is too weak to move either (deadlock). This is a fast switch tied to a slow store, the same kind of mechanism as the memory example in C-049 with the sign of the feedback reversed. That last sentence is this session's reading, not a proved statement.

## What this does not establish

- Nothing about any real system. The model's forms are the agent's: a sharp switch for each cast, a saturating reflectance, erosion in proportion to the opposing activity times the structure. No data was opened and nothing was fitted.
- Nothing about the package's Part 4 model (plastic and hardened structure, fatigue, migration), which was not run here.
- Nothing about rotation or the direction of the loop.
- The band's edges are located on a grid, not derived. No formula for where the cycle begins was looked for.
- On the cone the swing still changes with the step (1.575, 1.491, 1.446), as a first-order method's would; a step-free value was not computed.
- The scan covered two starts in the one-patch model and four on the cone; other starts were not tried.

## How to reproduce

From the repository root, with nothing downloaded:

    package/.venv/bin/python -I -B records/runs/20261112-boundary-cone-intake/patch_scan.py research/handoffs/boundary-cone-dynamics-20261112/obelisk_testbed_v2.py
    package/.venv/bin/python -I -B records/runs/20261112-boundary-cone-intake/cone_rerun.py research/handoffs/boundary-cone-dynamics-20261112/obelisk_testbed_v2.py

Python 3.12.16, NumPy 2.5.4, SciPy 1.18.1. *Added 2026-11-12: the first runs, made without `-B`, wrote a Python cache folder (`__pycache__/`) into the pinned folder `research/handoffs/boundary-cone-dynamics-20261112/`. It was never tracked (git ignores it) and the eleven pinned files and their hashes were not touched. The session `58aa4fb9`, which wrote it, removed it on 2026-11-12 after the reviewer pointed it out; the reproduce lines above now carry `-B`.* The first took about five minutes on one core here, the second about one. Both write only to standard output; the saved outputs are beside this file. Neither wrote anything to standard error.

STATUS: done, not run: independent review; any test of the Part 4 model; the claim-by-claim sorting of the package against C-040 to C-075
