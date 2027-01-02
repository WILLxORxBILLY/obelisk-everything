# Work in progress, saved 2027-01-02

Agent-written, Finster session. **Nothing here is a finished result.** The finished part is on branch `claude/finster-ten-words` (draft PR #2), in the folder above this one.

## interval/ : the ten words at price 0.11
- **Not proved yet.** Proved so far: 0.115 to 0.15 (`FOURTEEN.md`).
- `python3 allpoints.py kernel_11_100.json` runs the proof and saves each part. Steps 1 and 2 (exact positivity, near the words) pass. The run over 320,400 pairs of boxes was under way when this was saved.
- To go on from the saved parts, rename `partial_run.state.json` to `kernel_11_100.state.json`. It counts only with exactly this `bulk.c`.
- New in `bulk.c` since `fourteen/`:
  1. the limit e2(xy) <= |wedge2 x||wedge2 y| (`Wedge.lean`) as a third multiplier;
  2. the trace range |tr XX'| <= 1;
  3. a bound on <E,E'> that is linear in the trace (`overlap.py` checks it step by step; the proof is by hand);
  4. at the ends of the trace, only S >= 4r is asked for. The older rule also asked it where no pair exists. One pair went from 10,450,400 boxes to 1,322;
  5. on S = 4r, an expansion to third order with a bound of the rest.
- Tests: `ptest.py`, `ttest.py`, `vtest.py`, `ntest.py`, `trap.py` (boxes around real pairs where the inequality is false must be refused: 0 of about 19,000 accepted). They call the checker as `./bulk_r`; build it from `bulk.c` with the flags in `allpoints.py`.
- `kernel_9_80.json`: a kernel for 0.1125. Not run.

## search/ : how the kernels are found
`full9m.py` with the settings in `s110d.sh`. Needs `trule7.c` built as a shared library. Kernels as pickles.

## walls/ : numerical tests of how far the method can go
With degree 3: about 0.083 to exactly 1/6. Numerical evidence, no proof.

## why-four/ : after FIFTEEN
- `kept.py`: in all 32 least worlds that can keep a record, whoever keeps one made thing sees two complete cells, so four ways (1,152 cases).
- `Unit.lean` has one theorem more than in `fifteen/`: `beside_kept`. It was not found here first. The algorithm session's ledger has it on its chart (M17, M18), step 62 has the core of it, and Ellis has it as `Keep.keep_one`.
- **Ellis's run 97 goes further** (`closure/keep/` on the walkthrough branch): every record, in a world of any size, has three cells of its own. So the least world is not needed. Where `FIFTEEN.md` puts in more, run 97 is the newer form. Still readings there: the judge keeps one thing, looks at the record's own part, and ways are directions.
