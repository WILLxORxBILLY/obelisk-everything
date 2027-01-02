# Finster's causal action and the ten words

Agent-written, 2026-12-30. Updated 2027-01-02. Start with `ELEVEN.md`, then `TWELVE.md`, `THIRTEEN.md`, `FOURTEEN.md` and `FIFTEEN.md`.

**Result.** Two cells (ℂ⁴, spin dimension 2), average trace 1, Finster's size T ≤ 9/80. Then the least causal action is exactly 1/80. Only Obelisk's ten words reach it. Several steps are hand proofs, listed at the end of `ELEVEN.md`. A second Claude session reran the computer part and agrees. No person has checked this yet.

**Which size bounds.** 9/80 is the only one at which the ten words win. Above it they always lose. See `TWELVE.md`.

**Which prices.** With a price κ on size in place of a bound, the ten words win for every κ from 23/200 to 3/20, for all points. The full window is conjectured to be 7/172 to 1/6. See `THIRTEEN.md` and `FOURTEEN.md`.

**Without the law, and why four.** At the radius √2 a plain count, "is the pair timelike, yes or no", also gives the ten words. Finster's formula and his price are not needed there. And four ways from a thing follow from two supplied lines: the world has an i, and a record is self-contained (O7.2 in the spec). Which two cells make one place is put in as well. This does not force four. Its section 9 is about time: when four ways give one time and three of space, and what that still takes for granted. See `FIFTEEN.md`.

## Reports, in order

| File | What it adds | Its files |
|---|---|---|
| `FORCED.md` | why ten words, why radius √2 | `earlier/` |
| `FREE.md` | the radius left free | `earlier/` |
| `FOUR.md` | four free eigenvalues; the pair inequality | `earlier/` |
| `FIVE.md`, `SIX.md`, `SEVEN.md`, `EIGHT.md` | lower bounds, step by step | `earlier/` |
| `NINE.md` | 93% for all points; the same-sign lemma | `nine/` |
| `TEN.md` | 100% for side-by-side points | `ten/` |
| `ELEVEN.md` | 100% for all points | `eleven/` |
| `TWELVE.md` | the ten words win at exactly one size bound | `twelve/` |
| `THIRTEEN.md` | the ten words win for every price from 1/8 to 7/50 | `thirteen/` |
| `FOURTEEN.md` | the same for every price from 23/200 to 3/20 | `fourteen/` |
| `FIFTEEN.md` | the law reduced to a count; why four ways, and what that rests on; one time | `fifteen/` |

**`HANDOFF.md` says where the work stands and how to go on** (2027-01-02, evening); its files are in `checkpoint-20270102/`.

`unfinished-20270102/` holds work in progress, saved so that it is not lost. **Nothing in it is a result.** Its `NOTES.md` says what is there and how to go on.

`ELEVEN.md` still uses three things from the earlier reports: the pair inequality of `FOUR.md`, the same-sign lemma of `NINE.md` and the uniqueness result of `FORCED.md`.

Older reports say what was known on their day. Where they call something open, look at the later ones.

## Run it

Needs Python 3 with numpy, scipy and mpmath, and gcc. Inside `eleven/`:

- `python3 allpoints.py kernel_all.json quick`: steps 1 and 2, about 15 seconds.
- `python3 allpoints.py kernel_all.json`: the whole proof, about 90 minutes on 4 cores. `run_log.txt` is the output of my run.
- `python3 allfloat.py kernel_all.json` and `python3 direct.py 1`: separate numerical tests.
- `python3 rounding.py kernel_all.json`: how large the rounding error in the checker is, about 1 minute.

Inside `twelve/`: `python3 eleventh.py` and `python3 sixteen.py` check the new point and the sixteen points in exact arithmetic (needs sympy).

Inside `thirteen/`: `python3 allpoints.py kernel_7_50.json quick` (15 seconds) or without `quick` (about 100 minutes on 4 cores). `run_7_50.txt` is the output of my run.

Inside `fourteen/`: `python3 allpoints.py kernel_23_200.json quick` or `kernel_3_20.json quick` (30 seconds), or without `quick` (about 3 hours and about 2 hours on 4 cores). `run_23_200.txt` and `run_3_20.txt` are the output of my runs.

Inside `fifteen/`: `./replay.sh quick` (under a minute without Lean), or without `quick` (about 6 minutes on one core). It says at its top how to add Lean and the Obelisk language program.

The `.lean` files need Mathlib. The `.obl` files need the Obelisk language program.

`SHA256SUMS` lists every file.
