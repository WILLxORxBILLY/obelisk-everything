# Reconciliation with the theory track

Agent-written 2026-11-09 (CST). Billy, about 14:22: "ok the theory session is to be considered like canonical or authoritative or whatever. so you must reconcile with what happens on its end in real time" (`ORDER.md` §4).

**The rule this file works to.** Where this folder and the theory track differ, the theory track is the model, and this folder is changed. The theory track's files are never edited from here. Findings that bear on the theory track are listed in §4 for him; whether they go anywhere is his decision.

**Reconciled against:** the theory track as of 14:28:31 CST (`THEORY-SNAPSHOT.json`, 52 files). To see what has changed since:

```
cd /Users/wrm/Developer/billy/notes/bridge-20261109/py && python3 -E -s -B theory_sync.py status
```

## 1. What changed on the theory side while this folder was being written (13:36 to 14:28)

| When | What | Where |
|---|---|---|
| 13:46 | The second noise run reported. Load lengthens the episode, not the trigger's own front. The null for direction must be computed at each episode's own placement. | `NOISY-FIELD-SIMULATION-RESULT-2.md` |
| 13:56 | His order: persuadability gets its own law. Opens on excitation and new order, closes on fatigue, relaxes to a baseline. | `DECISIONS.md`; `LAW-AS-NETWORK.md` §8 |
| 14:13 | His correction: close and relax first, then open. That order is the law. | `LAW-AS-NETWORK.md` §8.6; `py/integrated_law.py` |
| 14:26 | His order, in progress there: a score estimator for quadrant records; perceived persuadability; one master specification, `UNIFIED-MODEL-20261109.md`. | `DECISIONS.md`; `py/perceived_law.py` (new at 14:28) |

His order to this session (13:34) and his order to the theory session (13:56) both asked for persuadability that travels with the wave. The two answers are different rules. By his ruling the theory track's is the law.

## 2. Each result of this folder, against the law as it stands

**Part 1, `CLOCK-ALIASING.md`.**

| Result | Standing | Why |
|---|---|---|
| A1, empty windows hold no moments | holds | the clock is unchanged |
| A2, a front is one cell per moment | holds | checked on the law at zero noise, both settings, with and without load (K1) |
| A3, the arc clock | holds | rests on A2 |
| A4, the lull changes sign | holds as a theorem | it is about any refractory cell on a clock that does not depend on it |
| A5, forbidden firings | holds | the law's refractoriness is unchanged; 0 of 154,045 under the true clock in the second run |
| A6, the cap on synergy | holds | the cell's decision is still logistic; persuadability scales the inputs |
| A7, what the clock gives back | holds | |
| The run of §3 | **was on the law without its own persuadability**; rerun | `runs/part1-canon.json`, tables at the top of the file |

**Part 2, `COMPASS-ENCODER.md`.**

| Result | Standing | Why |
|---|---|---|
| E1, rank of a coding; when N2 applies | holds | |
| E2, the general likelihood contains the law | **holds only with persuadability fixed at 1** | in the law each link's strength now moves from moment to moment, so no single coupling matrix is the law |
| E3 to E5, the spectral read, anchors, direction | hold | they are about the weights' matrix and about any matrix the ring's symmetry makes a circulant |
| E6, the error bound | holds | |
| E7, the order's delays as a ruler | holds | the delays are unchanged; the read is now scaled by the reader's persuadability |
| E8, E10, the predictor route | hold, and now come first | the law is still the same at every cell (K5); placed 144 of 144 on the law (K3) |
| E9, scoring through the likelihood | holds with the theory track's likelihood for persuadability (its E4) | checked to 8 places (K4) |
| The numbers of §4 | were on the law without its own persuadability; rerun | `runs/part2-canon.json`, table at the top of the file |

**Part 3, `TRAVELLING-MELD.md`.**

| Result | Standing | Why |
|---|---|---|
| The three-phase gate itself | **not the law** | the law's persuadability is §8.6 of the theory file |
| G1 parts 2 and 3 (noise firing reaches no one; the bound per link) | hold, as P1 and P2 of the theory file at each moment | |
| G1 parts 1 and 4 (zero is for ever; opening only on uptake) | **false of the law** | in the law one lit neighbour opens any cell to at least 0.95 (K6) |
| G2, the closed gate is refractoriness | not the law | the law keeps its own refractoriness beside persuadability |
| G3, the travelling block and its eight conditions | a theorem about this folder's gate only | |
| G4, the co-moving frame | **holds for the law** | it needs only sameness at every cell, checked on the law (K5) |
| The finding on junctions | stands, and applies to the law's premise too | |
| The tables of §3 and §4 | this folder's gate only | |

## 3. Checks that this folder now runs on the law itself

`py/test_canon_sync.py`, 6 tests, all passing at 14:32:

| | What | Result |
|---|---|---|
| K1 | A front on the law, zero noise, both settings, load 0 and 0.3 | one cell per moment for 12 cells |
| K2 | Forbidden firings and empty windows on the law, β = 20 and 6 | none; none |
| K3 | The predictor route on shuffled records of the law | 144 of 144 channels; direction 6 of 6 |
| K4 | A placed record under the theory track's likelihood with persuadability | equals the law's own to 8 places; the mirror only with the chiral weight negated |
| K5 | The law is the same at every cell | moving the trigger 5 or 17 cells moves activity, persuadability and fatigue with it, exactly |
| K6 | Where the two gates differ | in the law, a cell at zero is opened by a lit neighbour |

All of this folder's tests passed against the theory code as of that snapshot (44 then; 61 now, see §5).

## 4. What this folder has for the theory track

Billy, about 14:36: what bears on the theory session is to be proved, and what a proof takes away is to be followed by an alternative (`ORDER.md` §5). The list that stood here was findings without proofs. It is replaced by **`PROOFS-FOR-THEORY.md`**: seven results, each proved and checked on the theory track's own code, two alternatives that pass the theory track's own check, and a list of what was withdrawn because it could not be proved. Nothing has been sent to the theory session or changed there.

## 5. The theory track since the 14:28 snapshot

The watcher fired at about 14:46. Since 14:28 the theory session has written:
- `UNIFIED-MODEL-20261109.md` (14:40), the one statement of the model. **Read so far:** its outline, §5.3, §5.4, §5.12, §6.6, §7.3 and §10. **Not yet read:** the rest. `PROOFS-FOR-THEORY.md` is written against the sections read.
- `LAW-AS-NETWORK.md` §9 and `py/perceived_law.py`, `py/test_perception.py`: perceived persuadability. `PROOFS-FOR-THEORY.md` T7 is about its gate. The six perception tests were not rerun here.
- `py/quadrant_inference.py`, its test and check: the score estimator for quadrant records. Not read. `PROOFS-FOR-THEORY.md` T6 bears on what it is fed.
- Small changes to `MOTION-INTEGRATION.md` and `NOISY-FIELD-SIMULATION-RESULT-2.md`. Not read.

This folder's 64 tests pass against the theory code as of 15:07.

**15:00, his order to the theory session** (read): fix the particle filter's float cancellation and its score smoothing; remove perception's blind spot with cone-corroborated evidence; make close-then-open the code's default; declare the clock constants. When the default changes, this folder's explicit `order=` is unaffected.

**15:10 to 15:18, the theory session's work on that order** (the watcher fired at 15:22):
- `py/integrated_law.py`, `py/kinetic_ising.py`: close-then-open is now the default order. No effect here: this folder names the order.
- `py/clock_gate.py`: default clock constants declared (κ = 0.25, S_max = 6). No effect here: this folder passes both.
- `py/perceived_law.py`, `py/test_perception.py`, `LAW-AS-NETWORK.md` §9, `UNIFIED-MODEL` §5.12 and §6.7: perception now also reads the cone's record; starting trust is 0.9. **One test of this folder failed on it**, because it asserted a starting trust of 1. The result it checks (T7) holds on the new code; the test and the numbers in `PROOFS-FOR-THEORY.md` T7 are updated, and one more test was added.
- The quadrant score check was rerun there with no particle losses; one of its three criteria still fails. Not this folder's to judge; its results were not read beyond the log.
- Nothing there yet steps checks through the clock (T9).

This folder's 65 tests pass against the theory code as of 15:28.

**About 15:05, his words to this session:** "i thought i'd established that moments aren't necessarily defined by time", then "you should check the theory session again and make sure you aren't still missing something". Checked: P-Mom and §5.8 of the specification. This folder had stepped moments on a dark ring in two results. `PROOFS-FOR-THEORY.md` T9 proves the point on the theory track's clock and restates them.

## Closed

This folder is closed as of 2026-11-09, about 17:31 CST. The theory track is the model; what it took from here is in `LAW-AS-NETWORK.md` and `UNIFIED-MODEL-20261109.md` there. This folder is the record of how those results were reached.

- **The law's defaults changed after most of this folder was written.** Since about 16:06 the theory code's excitation is the product form and its perceived gate keeps the sender's channel. Where this folder says "the law" in a result dated before 15:56, it means the law of that time, and the code now names it.
- **What `canon.PI_LAWS` means now:** the law as the theory code has it (product excitation). `canon.RECORD_PI_LAWS` is the earlier one. `py/test_canon_sync.py` (K1 to K7) passes on the current law.
- **Not run:** `PLAN-4-hold-variant.md`.
- **Still open here, and now the theory track's to carry or drop:** the no-load cost of the product form (`WIDER-GATE-CHECK-RESULT.md`); the weekly-windows likelihood, only partly mended (`PROOFS-FOR-THEORY.md` T6); synergy on single-moment windows, never shown (`CLOCK-ALIASING.md` §3); channels that are not cells (`COMPASS-ENCODER.md` §5); and the list of withdrawn claims (`PROOFS-FOR-THEORY.md` §9).
- **No watcher is running.** `py/theory_sync.py status` still reports what has changed on the theory side since the last snapshot, if anyone asks.

## 6. How "real time" is done

- `THEORY-SNAPSHOT.json` holds the checksum of every theory document and code file at the last reconciliation.
- `py/theory_sync.py status` lists what has changed since.
- A watcher (`py/theory_sync.py watch`) ran in the background of this session until about 16:25, when he ordered it stopped. When the theory files change and then stay still for four minutes, it ends, which wakes this session to read the changes, rerun the tests, and bring this file up to date. It reads only; it writes nothing on the theory side. It stops when this session is closed or when he says.
- This session does not message the theory session (the standing rule). The reconciliation is one-way.

## 7. Log

| When | Against | What was done |
|---|---|---|
| 14:23 to 14:33 | theory track as of 14:28:31 | this file; `py/canon.py`, `py/test_canon_sync.py`; second runs of parts 1 and 2 on the law; status blocks at the top of the three part files |
| 14:36 to 14:57 | theory track as of 14:56 | his order to prove; `PROOFS-FOR-THEORY.md`, `py/for_theory.py`, `py/test_for_theory.py`, the declared gate check; sections 4 and 5 of this file rewritten |
| 15:01 to 15:08 | theory track as of 15:07 | his words on moments; T9 added to `PROOFS-FOR-THEORY.md`; T2 and T7 restated |
| 15:22 to 15:29 | theory track as of 15:28 | defaults and perception changed there; T7 rechecked and restated; one test fixed, one added |
| 15:37 to 15:39 | theory track as of 15:39 | the theory session rewrote its quadrant-estimator sections (`LAW-AS-NETWORK.md` §10, `UNIFIED-MODEL` §7.5) and started a third declared check, still running. No code this folder imports changed, and the passages `PROOFS-FOR-THEORY.md` quotes are unchanged. Nothing here changed |
| 15:47 to 15:49 | theory track as of 15:48 | the theory session wrote the result of its third quadrant-score check into `LAW-AS-NETWORK.md` and `UNIFIED-MODEL`. No code changed; the passages `PROOFS-FOR-THEORY.md` quotes are unchanged. Nothing here changed |
| 16:01 to 16:04 | theory track as of 16:03 | his 15:56 order to the theory session: read this folder, verify every claim, fold it in; product excitation becomes the default; the sender's gate is kept (`ORDER.md` section 7). No theory code or document had changed yet. This folder's files are held still while they are read. A wider test of the product form was declared and started (`PLAN-3-wider-gate-check.md`) |
| 16:05 to 16:12 | no theory change | the wider gate check finished: `WIDER-GATE-CHECK-RESULT.md` (the product form shortens the front with no load). His order at about 16:10: stand by unless the theory session gives instructions (`ORDER.md` section 8). `PLAN-4-hold-variant.md` declared, not run |
| 16:11 to 16:14 | theory track as of 16:13 | no instruction for this session. At 16:06 the theory session made the product excitation the default in `py/integrated_law.py` and `py/kinetic_ising.py`; the earlier rule now needs `excitation="additive"` named. **This folder's code does not name it**, so from 16:06 its arms and tests labelled "the law" or "additive" would run the product form if rerun, and the tests of T1 to T3 would fail. Every result file here was produced before 16:06 (the wider gate check ended 16:04:58), so the results stand. Not changed: this session is standing by (`ORDER.md` section 8) |
| 16:19 to 16:20 | theory track as of 16:20 | no instruction for this session. The theory session changed `py/perceived_law.py` and `py/test_endogenous_pi.py` and added `py/check_pi_persistence_3.py`; it is mid-way through folding this folder in. Nothing here changed; standing by. The watcher now waits for 15 quiet minutes before waking this session |
| about 16:25 | n/a | his order: "just kill your watcher". Stopped; no copy running |
| 17:20 to 17:31 | theory track as of 17:31, final | **Closed out**, on the theory session's instruction relayed by him (`ORDER.md` section 9). The theory session reports it has verified this folder's work and folded it into `notes/model-update-20261109/` and `UNIFIED-MODEL-20261109.md`. `py/for_theory.py` and `py/test_for_theory.py` now name the record law wherever they mean it (`excitation="additive"`, `link="receiver_only"`); `py/canon.py` gains `RECORD_PI_LAWS` and the two `run_*_canon.py` runners use it, since their outputs were run on that law. All 65 tests pass against the theory code's new defaults. `PLAN-4-hold-variant.md` was not run and is not to be. The watcher is stopped |
| 19:08 to 19:17 | theory track as of 19:13 (Billy's rulings of 18:08 CST, carried out by the theory session; agent-written) | His four rulings changed two defaults of the theory law: symmetric poles (`symmetric_poles=True`) and calendar relaxation in the clock (`calendar_relax=True`). Every result here is of the law before them. So this folder now names that law wherever it builds a field or a clock: `symmetric_poles=False` in `py/compass_encoder.simulate_cells`, `py/clock_alias.make_wave`, `py/for_theory.make`, `py/run_gate_check.py`, `py/run_wider_gate_check.py` and every field in `py/test_for_theory.py`; `calendar_relax=False` in `py/clock_alias.run_record` and the two clocks in `py/test_for_theory.py`. No assertion changed. Under the new defaults 8 tests failed and T6's rebuild ran without end on the symmetric law's busy records; with only the two defaults flipped back, all 65 passed before any pin was written. With the pins, all 65 pass against the theory code's new defaults (boyd-jeff venv, 57 s). `test_canon_sync`'s K1, K2 and K4 to K6 still run the theory law as it now stands; K3 runs the pinned `simulate_cells`. Done by the theory session on Billy's order, which names this folder's tests; the reconciliation is still one-way |
| 19:36 to 19:38 | theory track as of 19:34 (Billy's order of 19:27 CST, carried out by the theory session; agent-written) | His order made the theory track's likelihood and quadrant filter symmetric in the poles by default (`kinetic_ising.decisions`, `decisions_pi`, `quadrant_inference.particle_filter`, `symmetric_poles=True`). T6 scores records of the law before 18:08 with `decisions_pi`, so that call now passes `RECORD_LAW` (`py/test_for_theory.py`). No assertion changed. All 65 tests pass. `test_canon_sync` K4 scores records of the 18:08 law with the 18:08 likelihood, unpinned |
