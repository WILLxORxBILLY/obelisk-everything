# I-older-rest-053

## What this pack is

Numbers only. There is no prose and nothing typed by Billy. It holds 30 sweep output files from `records/runs/20261114-interior-field-split` (2026-11-14, before Nov 26, so take it with a huge grain of salt). 28 files are in `sw3/` and two are in an older output format. Each row is one gain value.

To read the columns I used `SPEC.md`, `cone4.c`, `sweep3.py`, `brief.md`, `README.md` and `RESULTS.md` from the same folder. Those are not in this pack. The claims quote only pack rows.

## What it says about the algorithm

This is not the algorithm. It is one test model of the cone. Places outside send toward a surface. The surface sends a share back and absorbs the rest. The absorbed part feeds a field inside the cone. The inside level set against the outside level decides the share. The folder's own papers call every rule an encoding made for the test, and say nothing is adopted.

- **Sharpening** (share sent back rises as the inside builds): one onset, the same up and down where both directions are here (009, 010). Onsets: 1.45 at short reach (011), 1.6 with the outside slow (012), about 1.8 at long reach (013), 2.3 with the weak feed (009), 2.55 on the old surface stores (016). At gain 4 the whole outside is lit (014). The share sent back hardly moves with gain (015).
- **Softening** (share sent back falls as the inside builds): with all absorbed energy fed in, the area near the apex A takes everything and goes dark. Only a rim stays lit (002, 003). The outcome depends on the start: 2.4 against 3.2 (017, 018), 1.7 against 2.75 (019, 020), 1.95 against 2.9 (021, 022).
- **Feed strength changes the picture.** With the 28% feed, softening has one onset near 1.3 and no dark apex at gain 4 (023, 024, 025).
- **The older store rule** holds a lit state down to 2.75 and then drops to nothing in one step (004, 005).
- **The mirror-image rule** is a perfect mirror at low gain. The inside starts to fill only near 1.6 (006 to 008).

## What it adds or corrects

- The raw rows agree with the onset table in `RESULTS.md` wherever I compared them: short reach 1.45 and 2.4/3.2, long reach 1.75 and 1.7/2.75, old stores about 2.5 and 1.22.
- One detail I did not find in `RESULTS.md`. With the inside 10 times slower, softening at gains 3.6 and 3.55 swings without going dark (028, 029). Its table of fast-outside cases samples gains 3 and 4, not these. Slowing the inside should be the same as speeding up the outside, going by `cone4.c`.
- Many rows marked "moving" have equal swing minimum and maximum (030, 031). Those are not cycles.
- The older-format files repeat the newer numbers (032, 033).

## Link to December ideas

The pack shows an early numerical form of the cone with an apex, an inside and an outside, a reflect-or-absorb split, and a dark region that depends on history. `brief.md` says the instruction that started the runs was drafted by a Gemini advisor and pasted by Billy. So the two-sign split is not his typed wording. `RESULTS.md` quotes an earlier sentence as his (W-095): whatever the cone does not reflect it absorbs. I did not check that against its source.

Nothing here touches charge, otherness, the record test, recovery, force logic or the language.

## Contradictions

None inside the pack. The sign of the split is left open: the two signs behave very differently and the folder chooses neither.

## What I did not read or could not settle

- I did not read the rows one by one. I read about the first 250 lines, both older-format files and the short slow-inside file. A script then parsed every row of all 30 files into status runs, with first and last values. Values inside long smooth runs were not inspected.
- `qslow_n24_law3_down` stops after 10 of 60 gain steps. Its upward partner is not in this pack.
- Some sweeps here have only one direction (`main_n24_law3` up only; `match_n24_law0` down only).
- Whether any of this model reflects Billy's theory is not something these numbers can show.
