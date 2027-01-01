# Verification

[Run record](evidence/replay.txt) · [Native sources](native/) · [Receipts](data/receipts.json) · [Mathematical proof](Proof.md)

Open [index.html](index.html) directly, or the [figure book](plates/Reuse.pdf). Neither needs a server. Use a separate environment for replay with assertions enabled, Python 3.12.14, CadQuery 2.7.0, Pandoc 3.1.11.1, XeTeX 0.999996 (TeX Live 2025 with titlesec and fancyhdr), Playwright 1.62.0, PyMuPDF 1.26.6, Chromium, Lean 4.36.0 with Std, Rust and Cargo 1.90.0, and standard GNU tools. Set `CHROMIUM` to override the browser executable. The archive includes the interpreter and its core stand-in. Packages, toolchains, fonts and dependency caches are external.

## Repository

From `new/forced-joins` in a checkout with the original source objects, choose a fresh absolute output directory.

~~~sh
sha256sum --quiet -c SHA256SUMS
bash native-build.sh /tmp/obelisk-joins-build
export B=/tmp/obelisk-joins-build/w/fundamental/rust/target/release/obelisk-lang
bash replay.sh > /tmp/obelisk-joins.log
diff -u evidence/replay.txt /tmp/obelisk-joins.log
~~~

The build verifies the interpreter and stand-in tree IDs at `d92abba426b55635cc47e15e88d22c280556e9bf`. Use `python3 bundle.py /tmp/Obelisk-joins.zip` from the committed checkout for a new archive at an unused path. The four earlier releases are included for context, with their own replay guides.

## Archive

From the extracted `Obelisk-joins` directory run

~~~sh
sha256sum --quiet -c BUNDLE.sha256
(cd compiler/w/fundamental/rust && cargo build --release --offline --locked)
export B="$PWD/compiler/w/fundamental/rust/target/release/obelisk-lang"
cd new/forced-joins
sha256sum --quiet -c SHA256SUMS
bash replay.sh > /tmp/obelisk-joins-archive.log
diff -u evidence/replay.txt /tmp/obelisk-joins-archive.log
~~~

If the locked Cargo dependencies have not already been downloaded, omit `--offline` for the first build. No private repository access is required for the extracted replay.

## Scope

The single command runs all checks in a temporary copy. It compares the included [input traces](inputs.json) byte for byte to the [parent fixtures](../cold-start/data/traces.json). A full checkout or the supplied archive includes both paths. The model tables and named expressions are visible to the verifier. Information bounds concern only observations exposed by the declared algorithm.

* [Join.lean](Join.lean) checks the edge alternative, both incident-edge fork tests, collapse propagation across a fork, the Boolean polarization calculation, zero absorption and the single terminal comparison equivalence. Its six printed declarations use no new axioms or holes. The structure assumptions are displayed in the source. The combination of these local facts on general graphs, the width argument, the synthesis algorithm and the count for arbitrary rank have written proofs.
* [join.py](join.py) generates each program using only the specified proposal. It checks ancestry, the alternating tests, the extra quadratic evaluation rank, and all nonempty proposals through six roles. Through five roles it additionally evaluates every proposal against every offered table, including zero, a total of 1,051,642 ordered cases. The size-eight claim uses the general proof and exact instance ranks.
* [recipes.py](recipes.py) evaluates all positive identities against independent lifts and all assignments to the rank-two plane through four roles. It compares the turn-effect classification with all ordered graph pairs through five roles, including 1,048,576 pairs at five. The single-edge controls in [data/recipes.json](data/recipes.json) use independent realizations even when the table is singular. A mistake involving only a new cross-component edge need not fail a within-component identity.
* [fibre.py](fibre.py) enumerates completions on canonical subspaces of each available restriction rank with and without dependent operands, and separately counts all held subsets in the four installed examples. N is 2, 4 or 6 for direct enumeration, with at most 4, 3 or 2 free roles respectively. Subsets of the eight-role examples use the rank formula.
* [native.py](native.py) regenerates all 38 fixtures and invokes `"$B" run file.obl`. It checks the exact source digest, numerical outputs and judgments, then reverses each of 50 judgments in isolation, demanding exit 2 and just that failure. Normal exits are 0. There are twelve reference circuits, twelve saved first perturbations, four crossed E/U cases, six recipe cases and four controls. The generator also executes the other perturbations, totaling 197 across all twelve programs. [Hashes](data/faults.json) identify their deterministic sources. An all-zero selected bank is enlarged by one unavailable positive pair. Recipe equality is audited against all ambient unit probes. Those additional readings are outside the one-bit verifier.
* The installed E and U cases use the exact parent rank-six and rank-eight forms. E has coordinate unit grades, U replaces the first four by 14,13,11,7. The rank-eight case uses the earlier cold order 0,3,1,2,4,5,6,7. [audit.py](audit.py) separately reads the generated Yes programs, re-derives the test rows from their syntax with sets, and inverts each square system. The [omission witnesses](data/inverse.json) are integer masks in lexicographic unordered-pair order, first pair low bit.
* [cad.py](cad.py) makes a 116 × 116 × 2 mm plate with posts at x = 4 times column, y = 4 times row, zero based. Reimport verifies the geometry, the matrix rank, and every row parity on both rebuilt and committed STEP files. [render.py](render.py) exercises the six diagrams at desktop and phone widths, tests the interrupted control in both positions, and validates SVG downloads. [typeset.py](typeset.py) checks the proof separately. Use `python3 typeset.py` to regenerate that PDF. Replay compares all HTML, native and JSON bytes, both PDFs by rendered pixels and text, and both STEP models by decoded content. Container timestamps are immaterial.

The recorded interpreter is a rebuild from the pinned repository interpreter and core stand-in. No physical device, model of a real handoff, full archived core equivalence, or scheduler is tested.
