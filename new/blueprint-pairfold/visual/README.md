# Blueprint 15 visual replay

Open [index.html](index.html) locally. It contains the complete loader and live register tape, the explorer, and four printable vector plates. It needs no server or network. Print uses the fixed four-plate edition.

1. In **Walk**, pick I and step between ticks 1 and 2. The difference from II vanishes on the diagonal of the double-prefix display, while the full tables can still differ. Select a measurement to outline its actual region. The second grid diagnoses the walk and is inaccessible to the receiver.
2. Try **Odd band · U45**. In **Decode**, uncheck tick 3, cut 3. This removes the only measurement sensitive to U45. The grey marks describe linear identifiability over the rationals. Positivity and the selected finite lattice could further constrain an individual input.
3. In **Contact**, choose *Equal values on II* and try the six contact modes. A duplicate XORs both copies of the value away and increments the hit count twice. A shadow reproduces all fields. These interactive scenarios model the distinct wiring tests in the native suite. The repeat count is only a two-bit counter.
4. In **Restore**, select *Replay and undo*. This executes the intact program with the selected raw input and private bit, independently of the display tick, discarded measurements and fault controls. Try the two settings on II. The following contact changes even though all ten readings stay the same. Compare the two K tables separately to see an actual one-step full-state collision.

## Verification

Run the commands here after regenerating the parent evidence. The standard-library check rebuilds the page in memory. The optional browser pass requires Python Playwright and Chromium.

```sh
python -B build.py
python -B check.py
python -B check.py --browser --snapshots /tmp/pairfold-pages
```

- `walk.js` derives the incidence matrix by walking the 21-cell basis transfers. Its inverse acts on ten signed differences. This is an independent arithmetic check of the tape outputs.
- `app.js` and `controls.js` drive the four panels. `atlas.in` and `style.css` supply the layout.
- `tape.js` implements the two register updates on byte profiles. It reads little-endian target, source and operation fields from [load.bin](../evidence/load.bin) and [tape.bin](../evidence/tape.bin) embedded by `build.py`. [ledger.json](../evidence/ledger.json) locates the checkpoints. The loader receives actual mass words. The comparison model and execution order are supplied. The browser never parses source or compiles a new program.
- `check.py` exercises both private responses for six presets and twenty signed unit transfers. It checks every sealed state, the contact pulses, retained readings, code fields, recovered entries, cleared input, continuing contact and final equality of the entire register array. It also checks the inverse matrix identity, fault outputs, panel controls, eight display widths, SVG text bounds and four printed pages.

[Pairings](walk.svg) · [Acquisition map](history.svg) · [Contact controls](contacts.svg) · [Full-state collision](restore.svg)

## Guarded contact player

The first card of Contact executes three additional register tapes. Guarded, Rewire and Decoy all start from II with the second private bit zero. Use the slider or step controls to inspect the individual pulse, source slot and resulting protected fields. Each change runs all ten windows, checks success or refusal and reverses every issued instruction. The scripts embed the forward halves and traverse them backwards for undo. The local fault model remains a separate control below this player.
