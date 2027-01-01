# Report 20 · Verification index

[Numbered proof](REPORT.md) · [Ledger and priority](LEDGER.md) · [Offline atlas](atlas.html) · [Study](../../README.md) · [Report 19](../joint/README.md)

Start with [Cross.obl](Cross.obl). Its first part is the resident program with a two-case declaration. At the end look for `The selected square`, then `Signed installation`. Positive unsigned parents, a role-checked signed installation, two actual ordered words per cell, a two-state native action, returned roots and the refusal outputs are in that file. These are model computations. Source attachment, physical occurrence and live coherent control have separate requirements.

## What was checked

* [Relative word enumeration](contact.py) · [log](contact.log) · [probe data](grid.json). For fixed 7,39 and **every** ordered positive second pair, multiply all 16 numerator terms before comparing with the closed expression. Also test all endpoint signs on all 16 independent examples and signed conjugations of all unsigned probes with the default lifts. [Cases and paid counts](native.json) report native checks separately.
* [Exact program generator](emit.py) · [interpreter driver](native.py) · [receipt](native.log). 591 program runs with 15,219 judgments and as many rejected polarity twins. The driver tests both ranks, every independent mask and sign choice, aliased grades, adjacent steps, banks, five Origin 62 presentations per bank, sign and quarter-phase root faults, grade substitution, inconsistent parent, non-involution and silent production. [Panel.obl](Panel.obl) is the joint classifier. [Phase.inc](Phase.inc) is concatenated after the unchanged [Seam](../joint/Seam.obl). It is deliberately a suffix so that the old code stays at its original checkpoint.
* [Two-bank fixtures](fixtures/README.md) · [data](fixtures/data.json) · [program](fixtures/Bridge.obl) · [receipt](fixtures/replay.log). Both historical and new selections, retained sums, transformed pairs, source/skip twins and PairFold. This test has its own 118 assertions and reversals. Counts across scripts overlap.
* [Algebra proof](math/README.md) · [Contact20](math/Contact20.lean) · [relative word](math/Echo.lean) · [combined build](rebuild.log). Two modules, 42 dependency reports. [Native boundary](semantic/README.md) includes the 32-word audit, [five further Lean checks](semantic/WordBoundary.lean), [phase probes](semantic/Readout.obl), [alias failure](semantic/Alias.obl), and [receipt](semantic/check.log). These are supporting proofs. The written interpretation of visits, Python model, compiler, hardware and interpreter equivalence are outside the Lean kernel.
* [Branch snapshots](pins.tsv) · [30 source hashes](objects.json) · [two exact JS replays](source.log). [Ledger](LEDGER.md) distinguishes historical claims and fresh proofs.

## Full replay

From this folder use the [Report 19 environment](../joint/README.md#full-replay). Set three absolute paths. `REPO` is a local Git clone containing the pinned commits and the originals used by the fixture and semantic checks. `M` is built mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. `BIN` is the unchanged [native executable](../../native/README.md) with the digest in [native.log](native.log). Use Lean 4.36.0 on PATH, Node.js, Python 3.12, Playwright and Chromium at `/usr/bin/chromium`. The exact logs include compiler and browser versions. Rendering also depends on fonts. The branch ZIP contains the study, not the foreign Git objects or toolchains.

```bash
bash replay.sh
"$BIN" run Cross.obl
"$BIN" run Panel.obl
```

[replay.sh](replay.sh) runs fresh checks in temporary directories with no generation flags. The two reviewed pinned JS sources run in temporary folders. The native reversal pass inserts the opposite mode at every judgment and requires identical values, evidence and rejected twins. The word-interface controls also reverse judgments singly. [Render checks](render.py) exercise masks, counterexamples and narrow layouts. The default replay compares all six PNGs byte for byte. Open `atlas.html` directly with no server. [Exact data](atlas.json) · [assembly](atlas.py) · [template](template.html) · [browser tests](render.log).

[Parent roles](figures/parents.png) · [Cross matrices](figures/matrix.png) · [Probe table](figures/probes.png) · [Return law](figures/returns.png) · [Chronology](figures/clock.png) · [Cost and premises](figures/cost.png)
