# Replay and coverage

[Recorded local run](evidence/replay.txt) · [Native receipts](evidence/native.json) · [Lean dependencies](evidence/lean.txt) · [Inputs](evidence/sources.tsv)

Run inside the extracted archive. It contains both pinned native source trees, the new work and the previous three comparison studies.

~~~bash
cd Obelisk-forced-test
sha256sum --quiet -c BUNDLE.sha256
(cd compiler/w/fundamental/rust && cargo build --release --locked)
export B="$PWD/compiler/w/fundamental/rust/target/release/obelisk-lang"
cd new/forced-test
sha256sum --quiet -c SHA256SUMS
bash replay.sh
~~~

From a full Git checkout use bash native-build.sh with a fresh absolute build directory. This checks the two pinned source tree IDs before building. Set B to the printed absolute executable path. After committing, python3 bundle.py with a fresh ZIP path packages the experiment. The source bundle requires the external Rust crates, Lean with Std, Python with Playwright, PyMuPDF, ReportLab and pypdf, Chromium, Pandoc and XeLaTeX with titlesec and fancyhdr. Comparable fonts and browser builds are required for matching visual renders. The offline HTML requires no server or remote library.

## Coverage

* The locked release build uses the historical language tree and stand-in core pinned in native-build.sh. No CI run or hardware claim. To repeat the branch build run bash native-build.sh with an unused absolute output directory. The verification run used rustc 1.90.0 and cargo 1.90.0.
* Enact.lean proves the transfer identity, six actions, preservation of the two positive hypotheses, the fourth iterate of the derived map, all natural-number repetitions and the positive change counterexample. Its printed dependencies are empty or propext. Only these algebraic statements are formalized. The longer bounds are written proofs.
* tracecheck.py constructs the 18-contact tour by exact search. Breadth-first search counts a unit per directed positive hit and includes both complete grade tuples and the set of exercised directions. The search has at most 64 times the square of the number of ordered independent triples in the rank-four bank as states. Each state has at most six successors. Peer 0 already has a different initial grade. The script also checks all satellite blocks through n=6 and three blocks at each larger tested size through n=10.
* native.py generates five .obl programs, runs each through the historical evaluator, compares its scalar results against independently computed trajectories and inverts each of 34 judgments individually. Each inversion must exit 2 with unchanged values and exactly the intended failure. Grade diagnostics use the full separating bank. They do not feed into the word. The extra E/U reads after the 59-hit collision use the schedule in evidence/repair.json and permit zero outcomes.
* repair.py enumerates the once-per-unordered-pair experiments at three and four inputs. It decodes all 64 tables from every ordered two-test prefix and its optimal extension at four inputs. Its decoder uses the observed bits and selected addresses. It also checks the fixed-row positive certificates at dimensions 4, 6, 8, 10 and 12 by exhausting their residual kernels.
* render.py checks 123 contact frames, the optional outside controls, exports and narrow layouts. The paper is rebuilt from Proof.md and the exported SVGs. typeset.py checks bounds, fonts, text and rendered page equality. Byte hashes of the committed PDF are recorded separately because typesetting metadata can vary.

The comparison bank is an analytical model. The .obl evaluator computes finite turns as terms with the updated operands substituted. Interpretation as a continuing resident action is the stated execution contract. All diagnostic queries, reversed verdicts and verification loops are tests of that model.
