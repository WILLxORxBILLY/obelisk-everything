# Report 29 · Proof and execution ledger

[Numbered report](REPORT.md) · [Interactive atlas](atlas/index.html) · [Handoff](HANDOFF.md) · [Object pins](pins.json) · [File manifest](SHA256SUMS)

## What was checked

| Written argument | Executed evidence | Lean scope |
|---|---|---|
| [Two-arm saturation](Saturation.md) | [Core](core.log) includes the inherited regression and 14 new graphs with 2,653 case outputs executed twice. [Six programs](program.json) with [484 paired verdicts](program.log). [Shortcuts](saturation.json). | [Saturation](Saturation.lean) checks the rectangle, determinant, terminal intersection, cover, dependency and construction identities. |
| [Exact charge for all overlaps and widths](Free.md) | [50 sizes](free.json), [14-clause CNF](../shared28/historical/cut221.cnf), [exception data](exception.json), [145 paired verdicts](exception.log) at the two widths. | [Free](Free.lean) checks shifted products, the private mask, smaller-class obstruction and exceptional decoding. |
| [Constrained inverse degree](Return.md) | [Kernel census](census.log), [rank witnesses](2.data), [payload](1.data), [independent test](check2.py), [inverse and 24 paired verdicts](inverse.log), [guard control](guard.log). | [Section](Section.lean) verifies fibre equations, independence, duplication and size bounds. The finite kernel scan is external. |
| [Reverse paths](Spectral.md), [linear layouts](DEFECT.md), [rank eleven](Eleven.md) | [Spectra](spectral.log), [kernel extension](refine.log), [proper affine supports and four native pairs](wave.log), [six-gate program](Tight.obl). | [Energy](Energy.lean) proves the integer gap, sum rigidity and nested product identity. |
| [Signed read and turn prices](geometry/README.md) | [Panel proof and 192 paired verdicts](geometry/verify.log), [original peer models after syntax conversion](geometry/peer.log), [routes](geometry/routes.json). | [Cover](geometry/Cover.lean) checks domination, clipping and the price implication. |
| [Direct recovery](geometry/Direct.md) | [Standalone reader](geometry/reader.py), [state sweep](geometry/direct.log), [all 382 local rows](geometry/direct.json), [six paired verdicts](geometry/Vote.obl). | [Direct](geometry/Direct.lean) checks the conflict threshold, score margin and Boolean flag recurrence. |

The 13 new native programs have **855** original verdicts plus **855** reversed verdicts. An additional 2,426 peer verdict pairs were tested after splitting models and regrouping ordered enactments. The [harness](../closure21/native.py) requires each reversed expectation to fail with unchanged values, goal and evidence. [Native vocabulary and installation](../../native/README.md) · [Prior finite, reuse and compilation checks](../bank24/core/README.md). The external enumerators, decoder synthesis, integer certificates and receiver code are separate from these programs.

The six Lean files print 29 dependency reports with standard Lean axioms or none. See [saturation](saturation.log), [free](free.log), [section](section.log), [energy](energy.log), [cover](geometry/lean.log) and [direct](geometry/direct-lean.log). No new axioms or admitted proofs. The structural inductions, all-size implications and bridges between the stated hypotheses and the finite runs are written mathematics. Classical proof infrastructure supplies no executable choice to the native program.

## Visual checks

[Clause truth tables](atlas/clauses.png) · [Handoff prices](atlas/price.png) · [Inverse deletions](atlas/inverse.png) · [Demand coverage](atlas/repair.png) · [Signed spectrum](atlas/spectrum.png) · [Receiver](atlas/receiver.png)

Open [index.html](atlas/index.html) locally. It embeds [these exact data](atlas/data.json). Each view opens its source values below the figure. Click a matrix cell or use the selectors. Compare both widths, remove any one inverse product, inspect a tight demand, then compare the winning character against another. [Browser replay](atlas/render.py) checks discrete cells, source arrays, scores, counterexamples, aspect, navigation and six viewport widths. [Log](atlas/render.log) includes screenshot digests. Row-major grids show indices only. No geometric distance between adjacent labels, empirical error rate, continuous-state reconstruction, processor timing or physical acquisition is inferred. The two-fives interval is a mathematical gap.

## Replay

Run `bash replay.sh` from this directory or `study/after/force29` after extracting the study. It verifies the manifest at both ends, replays this work and compares the unchanged Reports 24–28 chain against [prior.log](prior.log) after sorting. To split the two long checks, run `bash ../shared28/replay.sh` separately, compare its sorted output to the same log, and use `bash replay.sh --current` here. All scripts use explicit source objects. No online solver or authentication is needed once those objects are available.

* Set `REPO` to an absolute Git object source with the [35 paths at ten commits](pins.json), [prior sources](../shared28/README.md) and inherited objects. The isolated branch alone need not contain other lanes. Set `V6` to a directory with `OPEN.md` and `THEORY.md` from `5ef91bb9c3c6b99046c3fd0d788605ac82b76e89` for both v6 blob checks, included in the publication replay. [Historical provenance](../../PROVENANCE.md).
* Set `BIN` to the Rust CLI described in [Report 24](../bank24/README.md#run), SHA-256 `b22ccb27b1bec7737ba31a36884b184b3ae9c62c18ac21b091aa79e704750606` here. Optional `FAST` is a release build of the same evaluator for the large signed models, digest `45f6f01dcac34db0d9a26ef97249276a8e982f1f75c64c02de4c21cc1eec4c03` here. Set `SWIFTC` to Swift 6.0.3 Linux with GNU ld.bfd.
* Use Lean 4.36.0 at `611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9` on PATH and set `M` to built Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` for the inherited checks. New Lean files use Std. Use Bash, Git, GNU C++17, coreutils, Python 3.12, Python Playwright and Chromium 156.0.8078.79 at `/usr/bin/chromium`. Identical screenshot bytes require matching rendering and fonts. SciPy is optional for rediscovering the [plans](geometry/find.py), unnecessary for checking the integer proofs. External histories, compiler toolchains and fonts are separate inputs.
