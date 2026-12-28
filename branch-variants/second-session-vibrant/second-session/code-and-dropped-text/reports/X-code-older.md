# Engines of the older versions (v3, v4, v5, theory and public packages)

All of this is treated as AI-written and predates about 12-10. Take it with a huge grain of salt. I read code and ran none of it.

## What this code is and its dates

| Version | Dates | Running Obelisk meant |
|---|---|---|
| Public package | snapshot 10-29 | Calculate one window from typed-in observations (the "State Law"). |
| Theory package | labels 11-14, snapshot 11-18 | The same core. Drawing, motion and toy worlds are marked history. |
| v3 | snapshot 12-05 | Build `ObeliskSystem`, a quantum-style state on the cone, and benchmark it against rivals. `obelisk_run` is a separate generic experiment harness, still headed "v2". |
| v5 | snapshot 12-05 | `tools/obelisk.py check`: rebuild Lean proofs, audit them, replay numerical experiments on the cone and rival hosts. |
| v4 | 12-09 | Documents, Lean proofs and a Python checker. It says the product code did not exist yet. |

## What it takes in and gives out

- **Packages.** `cli.py` reads a JSON file and calls `window.assess`. In: an axiom name, a time window, L1, L2, two endpoint gaps or volumes, and a chosen normalization. Out: contradictory, absent, inoperative, unsigned or reading. Only a reading carries L3 and V = L2 × L3.
- **v3 ObeliskSystem.** In: cells on the cone, an axiom label, optional apex setting. It evolves, observes and writes a state. `readout()` gives L1, L2, L3 and D = L2 × (1 − L3).
- **v3 obelisk_run.** In: a system, a policy, seeds, a budget. Out: transcripts, costs, losses, a hashed record.
- **v5 arena.** In: built-in hosts and two fixed preparations. Out: which hosts tell the preparations apart.

## General or fixed

- The package calculator works on any valid window. It measures nothing. The one shipped example is synthetic.
- The v3 system takes any cell list. The lab runs are one-off benchmarks.
- The v5 Lean test is general over any types, but only states existence. The v5 experiments use fixed preparations.
- The v2-era scripts kept in v3 use tiny built-in examples.

## The six steps and four questions in the code

| Item | Where | Note |
|---|---|---|
| 1. What is admissible | `window.parse_observation`; `geometry.is_cell_position`; v5 `Primitives.IsCell` | Input checks and geometry, not a question builder. |
| 2. What survives observation | v5 `Recovery` (`read`); v3 `check_predictive_state.closed` | No general observation object. |
| 3. Find a collision | No general finder. Instances: `check_organization_observation_bridge` (groups states by response), v5 `InteriorGradients` (one hand witness) | Toy or hand-made. |
| 4. Do they disagree on something required | v5 `recovery_iff_constant_on_fibres`; the same scripts | Proved or brute-forced. |
| 5. Least added distinction | v3 `check_predictive_state.main` (all 15 partitions of 4 states); `check_adaptive_acquisition.complexities` (fewest yes/no queries) | Built-in examples only. |
| 6. Repeat after composition | v4 `markov_blanket_screen_factorization`; v3 Lean `projectable_iff` | Theorems, not a loop. |
| Four questions | not in this code | A phrase search found none. |

No version here runs the six steps as one loop.

## Other machinery

- **Geometry and drawing** (packages): cone, departure, several drawing rules reported side by side.
- **Motion** (packages): a made-up law where cells shrink the drawn region, for test worlds. The theory copy adds rival laws and scoring.
- **MEG** (packages): a goal-directedness measure as one optional source of L2. Marked not settled.
- **v3:** a quantum folder (qubit bridge, Bell value, surface code), a learned placement of items on the cone, a constraint field, data-acquisition estimators, many threshold certificates, and hash-checked run records.
- **v4:** a four-valued cell (neither, is, is-not, both). A probe sends a ledger nothing, a constraint or a mismatch. This is the closest thing here to "find a disagreement", on wiring paths.
- **v5:** proofs about the cone, and transport experiments.

## Versions, and what carried forward

- The theory package adds era labels and two rival modules to the public layout.
- v5 `Recovery.lean` went into v6 `core/` with its proof unchanged.
- v6 has a 160-line rewrite of `ObeliskSystem` (v3: 2,033 lines).
- The package State Law appears in v6 only in an archive folder, as far as a name search shows.
- I found no `obelisk_run` in v6.

**The "first appearance" claim.** The write-up says v5 `Recovery.lean` is where the test first appears as a proved statement. The date evidence does not support that as worded.
- The theory repo has the same fibre test on 11-14: `FoldBridge.reading_factors_iff` (tables on a fold) and `FoldClosure.projectable_iff` (a law on a view). Both say they adopt nothing and sit outside the build.
- v3 `Folds.lean` restates both.
- A v2-era script brute-forces the linear case (no date on the file).
- What I can support: v5 is the first fully generic version (any reading, any target) that I found in my files. The v5 file has no date of its own. Only the snapshot date, 12-05, is known.

## Could it run

Judged by reading. Packages need Python 3.12+; the core has no dependencies; worlds need NumPy and SciPy; tests are present. v3 pure modules need only the standard library; the system needs NumPy and SciPy; learned maps need v2 data that is not there. Some v2-era check scripts cannot import in v3. v5 needs a Lean toolchain. v4's verifier needs Lean.

## What its own text says the algorithm is

I saw no text in these files that states "the Obelisk algorithm". The nearest:
- Package: "Obelisk calculates one window from explicitly supplied observations."
- v3: `is_valid_obelisk_run` checks "whether a benchmark actually invoked Obelisk's core construction."

## Conflicts

- With the account: these versions do not run a collide-and-repair loop. Their "algorithm" is a window calculator (packages), a state model (v3) or a proof and experiment check (v5).
- Packages report V = L2 × L3; v3 reports D = L2 × (1 − L3). They are different programs under one name.
- "First place it appears": see above.

## What I did not read

About 1,600 files are in scope; I read entry points only. Not read, or only glimpsed: most of v3 `coherent_bridge` (certificates, verify scripts, tests, apex engine), most lab runs and their data, `hilbert_viewer`, most check scripts, the viewer JavaScript, drawing and region internals, all tests, v5 `reviews/` and most arena folders and Lean proofs, and v4's research documents and most Lean.
