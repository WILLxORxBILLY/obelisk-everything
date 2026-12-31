# Lean evidence for Blueprint 12

Run `bash lean/verify.sh` from the report folder with Lean 4.36.0 on PATH, or set `LEAN` to that executable. Each source imports only Init. The script treats warnings as errors, runs the kernel checks and compares the printed axiom dependencies with [axioms.txt](axioms.txt). The only listed axioms are standard Lean dependencies. No repository checkout, cache or network is needed after obtaining Lean.

## What the proofs cover

- [Reader.lean](Reader.lean) defines the frame equations and lifted tags. It checks the seven-tag sum, pure-axis preparation, joint comparison and role sensing, masked activation for a supplied hitting partner, the changed tag's observable response and its restoration. A simultaneous turn on payload and reader preserves the comparison and undoes both. `Lift.outside` excludes every expression built from tags, zero, sums and turns as a source for the external reader. It does not preclude a different installation. The `Star` lemmas cover the residual reference shift.
- [Rails.lean](Rails.lean) checks all seven binary-rail words, prefix widths and reverse words, then proves the peak-two obstruction to a success flag on the actual four fresh input pairs. `Contact.obstruction` concerns an inlined fixed-name line expression with possibly suppressed successes. `Contact.engage` and `restore` concern a wired scan of response bits given address equality. The latter changes data at one endpoint. It does not dynamically bind a line name.
- [Cell.lean](Cell.lean) checks the mixed-turn readout cell, borrowing, restoration and cancellation of the two alternating orientations.
- [Typed.lean](Typed.lean) checks the five terms of the typed recurrence from the geometric multiplicities 20 and 12, threshold counts, mixed-radix inversion, disjoint blocks, separation by recursive observation, reversible uncomputation, and interleaving. The adaptive inequality assumes the heavy-path count before the first role question. The protocol argument also uses 20 zero answers out of 36 over each surviving law.
- [Width.lean](Width.lean) proves affine extension for peak-two stages on successful support, including correlated inputs. A pair-dependent common partner suffices at each fork. Starting at 35 distinguishable fresh codes, the difference-space bound doubles for each of five levels. `contextLower` counts distinct translates at affine context readout. It gives 211 bits with 499,968 context images and 213 with all 21 axes in the difference image by `fullImage`. The additional image points need only belong to the ambient linear extension. They need not be legal contexts.
- [Bridge.lean](Bridge.lean) proves the leaf-hit criterion for translating typed trees to literal lines under the displayed alternating-form rules. It checks the legal typed example `((1,2),(1,15))` and excludes all 64 initial coordinates by two of its leaf obligations.

The geometric multiplicities, common-partner instances, coordinate witnesses, and native program generation are separate obligations handled by the report and executable checks. These components do not formalize the compiler, prove the parser or certify the emitted byte stream.

## Lineage

[sources.tsv](sources.tsv) records upstream input files by commit, path and SHA-256. Rails and Width adapt Report 11 with new contact, partner and context proofs. Typed uses the arithmetic lemmas from Report 11 and interleaving from Origin. Reader adapts Origin's lift and shift proofs to local explicit frame hypotheses. Cell uses Observer's cell with an Init import. These hashes identify the inputs before local edits.

[Echo.lean](Echo.lean) adds ten checks for the six-turn response. Its bypass test keeps the original signal for comparison. It is an audit, not a required input or an installed fault detector.
