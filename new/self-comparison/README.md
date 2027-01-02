# Does using expressions in both slots force otherness?

**No.** In the linear grade bank, XOR in both slots and self-silence imply reciprocity. Adding separation fixes the abstract symplectic type. The comparison on named expressions remains open from rank four onward. Requiring all Boolean products to serve as reciprocal arguments would force every self-silent comparison to vanish.

[Proof](Proof.md) · [Typeset paper](plates/Proof.pdf) · [Lean](Comparison.lean) · [Smallest product control](native/Product.obl) · [Matching](native/Matching.obl) · [Path](native/Path.obl) · [Sources](evidence/sources.tsv)

This continues the argument representation theorem at 82b8ce47. Function evaluation remains fixed. Assigning a particular question to the argument role requires a choice, even when each possible choice is invertible. The two rank-four models agree on every grade reading of one turn. They disagree on the middle edge.

[Offline explorer](index.html) · [Exact run](evidence/replay.txt) · [Handoff](HANDOFF.md)

![Countermodels with fixed named grades](plates/1.svg)

## What was verified

* Lean Std verifies reciprocity under two-slot XOR and self-silence, impossibility of even one positive-pair product in the reciprocal grade slot, rank at most one under full product closure without self-silence, and the rank-four countermodels. See [declaration audit](evidence/lean.txt). Only propositional extensionality appears among reported axioms. Counting, adaptive optimality and the completion formula have written proofs and independent finite tests.
* [study.py](study.py) checks all alternating tables through rank six at positive even ranks. It tests every perfect law with the scalar decoder, every nonzero hidden parity direction for fixed menus in ranks four and six, and all coordinate prefix fibres. The rank-eight test uses the original eight-row fixture. [Examples](evidence/forms.json) include every rank-four path and the historical transcript.
* [native.py](native.py) builds three banks, runs four native models, checks every judgment by separate reversal and compares the two rank-four coordinate and turn banks. For each matrix the interpreter uses that matrix's inverse identification to prepare the same coordinate functions. Complete tables are available to the verifier. The learning code receives a callback giving one charged scalar answer at a time. This controls logical visibility only. Acquiring a physical stable interface remains an independent premise.
* Positive interpreter calls must return zero and each reversal must return two, change only that verdict and preserve all data. [Native ledger](evidence/native.json) contains source and value digests. [replay.sh](replay.sh) also checks rendered proof pages, interactive filters, small screens, SVG exports and exact regeneration of controls.

![The first nonlinear obstruction](plates/2.svg)

## Replay from the extracted archive

~~~bash
cd Obelisk-self-comparison
sha256sum --quiet -c BUNDLE.sha256
(cd compiler/w/fundamental/rust && cargo build --release --locked)
export B="$PWD/compiler/w/fundamental/rust/target/release/obelisk-lang"
cd new/self-comparison
sha256sum --quiet -c SHA256SUMS
bash replay.sh
~~~

The ZIP supplies both pinned source trees and the preceding expressions study. External dependencies include Rust and its crates, Python with Playwright and PyMuPDF, Chromium, Lean with Std, Pandoc and XeLaTeX with fancyhdr and titlesec. Compatible fonts and browser versions are needed for matching rendering. See the run ledger for versions. In a full Git checkout use bash native-build.sh with a fresh absolute build path to verify the pinned compiler inputs. After committing, python3 bundle.py with an unused ZIP path packages the release.

![Adaptive discrimination](plates/3.svg)
