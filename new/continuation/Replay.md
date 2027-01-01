# Verification

[Run record](evidence/replay.txt) · [Native sources](native/) · [Receipts](data/native.json) · [Mathematical proof](Proof.md)

Open [index.html](index.html) directly, or the [figure book](plates/Field-notes.pdf). Neither needs a server. Use a separate environment for replay with assertions enabled, Python 3.12.14, NumPy 2.3.5, Playwright 1.62.0, PyMuPDF 1.26.6, Chromium, Lean 4.36.0 with Std, Rust and Cargo 1.90.0, and standard GNU tools. Set `CHROMIUM` to override the browser executable. The archive includes the interpreter and its core stand-in. Packages, toolchains, fonts and dependency caches are external.

## Repository

From `new/continuation` in a checkout with the original source objects, choose a fresh absolute output directory.

~~~sh
sha256sum --quiet -c SHA256SUMS
bash native-build.sh /tmp/obelisk-future-build
export B=/tmp/obelisk-future-build/w/fundamental/rust/target/release/obelisk-lang
bash replay.sh > /tmp/obelisk-future.log
diff -u evidence/replay.txt /tmp/obelisk-future.log
~~~

The build verifies the interpreter and stand-in tree IDs at `d92abba426b55635cc47e15e88d22c280556e9bf`. Use `python3 bundle.py /tmp/Obelisk-futures.zip` from the committed checkout for a new archive at an unused path. The previous two releases are included for context, with their own replay guides.

## Archive

From the extracted `Obelisk-futures` directory run

~~~sh
sha256sum --quiet -c BUNDLE.sha256
(cd compiler/w/fundamental/rust && cargo build --release --offline --locked)
export B="$PWD/compiler/w/fundamental/rust/target/release/obelisk-lang"
cd new/continuation
sha256sum --quiet -c SHA256SUMS
bash replay.sh > /tmp/obelisk-future-archive.log
diff -u evidence/replay.txt /tmp/obelisk-future-archive.log
~~~

If the locked Cargo dependencies have not already been downloaded, omit `--offline` for the first build. No private repository access is required for the extracted replay.

## Scope

* [Continuation.lean](Continuation.lean) is checked separately. Nine printed declarations cover projection, finite words, erasure, preservation of a separating cut, polarizations and the one-step refinement rule. They depend only on stated hypotheses, `propext` and `Quot.sound` where indicated. No custom axioms or holes. The general component, depth, cost and acquisition theorems have written proofs and independent finite tests. The native judgments are interpreter verdicts.
* [native.py](native.py) submits actual source to `obelisk-lang run`, checks the input digest, and reverses each judgment individually. Positive specimens must exit 0. Single reversals must exit 2, fail at the intended index alone and preserve computed values. The invalid one-port line is a separate negative control. Exhaustive graph/profile steps through four roles and the tail examples are independent of the compiled fixed-actor case banks.
* [relation.py](relation.py) supplies the one-bit learner. In native feedback each branch uses the result of a new evaluator call. [data/banks.json](data/banks.json) stores the separate mathematical traces for comparison. The harness verifies endpoint restoration, every profile row for updated recipients and the graph result at every step. Every prefix source can be recovered by taking the lines of the corresponding Active fixture through that reply, inclusive. The diagnostic program and its initial table are not observed by the learner.
* [routing.py](routing.py) compares the actual table of each parent step and the composed permutation group. [test.py](test.py) refines the truncated future partition independently of the component formula. [horizon.py](horizon.py) obtains the component using only the terminal tap oracle. The two checks use all alternating matrices through six slots. The case bank for a positive starting tap is half that size. The cold test checks the deletion rule for every surviving-target pattern for one fixed elimination order through five internal vertices. Relabeling supplies the other orders. Explicit greedy covers extend to seven.
* [render.py](render.py) embeds all five data inputs needed by the lab and tests all six panels in offline Chromium on desktop and mobile widths. It prints the six plates and validates selectable text and bounds. Replay checks all generated native fixtures, JSON tables and HTML bytes, plus PDF page text and rendered pixels. PDF timestamps can vary. The static figures are typeset versions of the interactive diagrams and have no metric interpretation.
