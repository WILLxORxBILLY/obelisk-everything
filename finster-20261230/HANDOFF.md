# HANDOFF, Finster session

Agent-written, 2027-01-02, evening. Checkpoint on Billy's word. Nothing was run again for it and no process was running. Branch `claude/finster-ten-words`, draft PR #2, not merged.

## State in short

| Work | State |
|---|---|
| ELEVEN to FOURTEEN: ten words win for every price 0.115 to 0.15 | done, pushed earlier |
| FIFTEEN (count law, why four, time) | pushed. **One line in section 9 is wrong:** "only 'they agree' stays". Corrected text: `checkpoint-20270102/drafts/FIFTEEN.new.md` |
| Price 0.11 (SIXTEEN) | first run: **320,400 of 320,400 pairs closed, 0 open**, 102,282,173 boxes, but its log is a patchwork of five checker versions. Clean repeat with the final files: **not finished** |
| Time, three, near (SEVENTEEN) | draft, last hours not yet in it |

## Remaining jobs, with exact commands

**1. Finish the clean run at 0.11.** About 20 minutes on 4 cores. In `checkpoint-20270102/interval/`:

    OMP_NUM_THREADS=4 CORES=4 python3 allpoints.py kernel_11_100.json >> clean_run_so_far.log 2>&1

It goes on from `kernel_11_100.state.json`: first pass complete (64 of 64 parts, 319,565 proved, 835 left), second pass 621 of 835 proved, 0 open, 214 to do. It is done only when the last line begins with `PROVED: at kappa = 11/100`. The state is tied to `bulk.c` and the kernel by a hash: change either and it starts from zero. If the run is stopped, give the same command again. Nothing longer than 2 hours may run in one background task here.

**2. Rerun elsewhere** (the framework session waits for this), K = 0 ... 255, any number side by side:

    python3 allpoints.py kernel_11_100.json quick
    python3 part.py kernel_11_100.json K 256
    python3 part.py kernel_11_100.json join 256

Must agree: 320,400 proved, 0 open. Box counts may differ a little.

**3. Write SIXTEEN** from `drafts/SIXTEEN.draft.md`: fill `@@CELLS@@` and `@@HOURS@@`. Add the four changes of the search: limit of tries 800 to 20,000 in the second pass; cut the trace when a slice is thin; keep boxes balanced (BAL=3); local search for the third multiplier (REF=8). Add: 6,203 of 6,203 false boxes refused by the final checker (`hard/tr*`, `hard/tt*`).

**4. Make the logs for SEVENTEEN** in `seventeen/`, a few minutes: `for f in *.py; do python3 $f > ${f%.py}.log; done` (needs numpy, networkx; `readings.py` takes arguments: `0,0.5,1,1.5,2,2.5,3,4,6 4`, `readings_big.py`: `0.8,0.9,1.0,1.1,1.2,1.3,1.5,2 16`; `corner.py`, `kept.py`, `places.py`, `octa.py` are read by others). Lean: `lean <Name>.lean` with Mathlib on LEAN_PATH; all eight files compiled, logs are there.

**5. Bring SEVENTEEN up to date** from the last notes in `notes-sent.md`: two nets, two jobs; six neighbours and the flat net of triangles (`flat6.py`); no odd rings; places as words of steps; what was withdrawn.

**6. Ask Billy** before replacing FIFTEEN.md or changing the PR text.

## What was withdrawn (do not build on it)

"Only 'they agree' stays"; "one moment" for the net of run 109; "a place keeps a record only with three directions" (it is six neighbours); the round of the small cube names a writer; neutral pairs can not write; smallest mass and largest size as a prediction; "the argument has a gap" against Ellis run 101. **Three directions of space are not derived.**

## What is in `checkpoint-20270102/`

| Path | Holds |
|---|---|
| `interval/` | final checker, kernel, tests, `part.py`, saved state, both logs |
| `drafts/` | SIXTEEN, SEVENTEEN, corrected FIFTEEN |
| `seventeen/` | 8 Lean files with logs, 20 programs |
| `hard/` | all versions of the checker used today, debug programs, outputs of the soundness and rounding tests |
| `four4/` | all programs of today's work on time, place, near |
| `notes-sent.md` | the 98 notes sent to the framework session. Much of today's reasoning by hand is only there |
| `scratch-sources.tar.xz`, `.list` | 3,021 source, log and result files under 2 MB from the scratch folder (kernel searches, earlier steps, drafts). Raw, unsorted, with superseded versions |

## Source pins

- This branch before the checkpoint: `b698f8da0821ce64755af8cbe62a53223b62d20f`. Main: `243185caaf5a`.
- Framework walkthrough branch as last fetched here: `3bb078a8746c` (Ellis runs 95 to 98). Later runs and steps (Ellis 99 to 109, Pusey to 670, Lincoln to 60) were read only through notes, not fetched.
- Checker: `bulk.c` sha256 `0de44b69c47a2389...`, `allpoints.py` `7637406bfe82a490...`, `kernel_11_100.json` `23f0fcff580df44b...`, coefficient file `k.txt` `6c15df089277ca42...`. Full sums in `SHA256SUMS`.
- Python 3.13.18, numpy 2.5.3, scipy 1.18.1, networkx 3.7, gcc 13.3.0 (Ubuntu 24.04). Flags are in `allpoints.py`.
- Lean 4.15.0, Mathlib `9837ca9d65d9de6fad1ef4381750ca688774e608`. `obelisk-lang` binary sha256 `69bf1f7640dbb3f3...`.

## Not preserved

- 324 files over 2 MB, 7.6 GB: search arrays (`.pkl`, `.npz`) of the kernel searches. They can be made again with the programs in the archive. The final kernels are kept as `.json`.
- Compiled programs, the Lean and Mathlib installation, the `obelisk-lang` build, fresh clones, copies of other sessions' branches, and texts of papers by others.
