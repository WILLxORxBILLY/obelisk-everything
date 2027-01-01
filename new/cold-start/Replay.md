# Verification

[Run record](evidence/replay.txt) · [Native sources](native/) · [Receipts](data/native.json) · [Mathematical proof](Proof.md)

Open [index.html](index.html) directly, or the [figure book](plates/Cold-start.pdf). Neither needs a server. Use a separate environment for replay with assertions enabled, Python 3.12.14, CadQuery 2.7.0, GNU C++17, Playwright 1.62.0, PyMuPDF 1.26.6, Chromium, Lean 4.36.0 with Std, Rust and Cargo 1.90.0, and standard GNU tools. Set `CHROMIUM` to override the browser executable. The archive includes the interpreter and its core stand-in. Packages, toolchains, fonts and dependency caches are external.

## Repository

From `new/cold-start` in a checkout with the original source objects, choose a fresh absolute output directory.

~~~sh
sha256sum --quiet -c SHA256SUMS
bash native-build.sh /tmp/obelisk-cold-build
export B=/tmp/obelisk-cold-build/w/fundamental/rust/target/release/obelisk-lang
bash replay.sh > /tmp/obelisk-cold.log
diff -u evidence/replay.txt /tmp/obelisk-cold.log
~~~

The build verifies the interpreter and stand-in tree IDs at `d92abba426b55635cc47e15e88d22c280556e9bf`. Use `python3 bundle.py /tmp/Obelisk-cold.zip` from the committed checkout for a new archive at an unused path. The three earlier releases are included for context, with their own replay guides.

## Archive

From the extracted `Obelisk-cold` directory run

~~~sh
sha256sum --quiet -c BUNDLE.sha256
(cd compiler/w/fundamental/rust && cargo build --release --offline --locked)
export B="$PWD/compiler/w/fundamental/rust/target/release/obelisk-lang"
cd new/cold-start
sha256sum --quiet -c SHA256SUMS
bash replay.sh > /tmp/obelisk-cold-archive.log
diff -u evidence/replay.txt /tmp/obelisk-cold-archive.log
~~~

If the locked Cargo dependencies have not already been downloaded, omit `--offline` for the first build. No private repository access is required for the extracted replay.

## Scope of replay

From this directory `bash replay.sh` makes a temporary working directory. The committed log records tool versions, theorem dependencies and individual costs. The C++ verifier compiles with `g++ -std=c++17 -O3`. The original build used rustc and cargo 1.90.0. `B` must be an absolute executable path. Logs include environment versions, so different toolchains can change the log header. Native and mathematical verification have no browser dependency. To rerun only those parts, copy the source files and two input JSON files into a scratch directory with empty `native` and `data` directories and run `lean Cold.lean`, `python3 verify.py`, `python3 repair.py`, `python3 cold.py` and `python3 native.py` in that order.

* [Cold.lean](Cold.lean) checks eight declarations. The pulse is involutive and linear, silence under full sampling is equivalent to zero on all fired symbols, and a unit partner witnesses failure to fire. The cell swap identity, crossing inverse, complete first-row readings and backward operand recovery are also checked. No added axioms or holes. The spectral estimate, asymptotic deadline lower bound, recursive table inference and general cost bounds are written proofs.
* [verify.py](verify.py) and [verify.cpp](verify.cpp) take [tapes](tapes.json) and [positions](samples.json) as certificates. They check each integer pair of endpoint columns on every interior graph through six interiors, independently check both ranks, and re-evaluate deletion witnesses with full table turns. The tiny exact search for minimum full-sampling length, exact suffix-counting compiler and exhaustive end-to-end paths are independent tests.
* [repair.py](repair.py) checks the informed completion rule and exhaustively tests every shorter next-step word by state expansion on 16,932 cases plus the late witness.
* [parent.py](parent.py) is byte-identical to [the parent evaluator](../continuation/relation.py). [cold.py](cold.py) checks the composed adaptive procedure on all cold tables and braid decoding on **all** tables of sizes 3–6, including the bijection of transcripts. The size-two base is direct. The 134,217,728-case eight-role count concerns the cold search, not exhaustive adaptive reconstruction. Rank-six orders are unchanged. Rank-eight orders for both E and U are 0,3,1,2,4,5,6,7. This makes the same initial tap cold in both. These fixtures are binary comparisons, without assumed physical site geometry.
* [native.py](native.py) runs `"$B" run input.obl`, verifies input hashes, success, all updated profiles and decoded traces, and flips each judgment alone. Expected process exits are 0 for the 19 positive runs and 2 for each of 25 intentional negative replays. The exact source prefixes behind [the receipts](data/native.json) end after `v0`, `v1` and so on in each Seek file, and after the last `v` in each Scan file. Each is newline terminated. Eight fixtures times two menus plus three controls are included. The final audit runs the complete restored expression batch once per file and once per reversed judgment. For each Seek action the batch contains one turn. For each Scan action it contains one braid and one projection turn. The receipt column of prefix actions charges the accumulated requests for the separate interactive learner launches.
* [cad.py](cad.py) builds and reimports a compound STEP model in millimeters. Index pins from zero with x pitch 4 and y pitch 7. A post at (4i,7j) denotes bit j of change vector i+1. Heights are 3, 6 on the two chosen channels, and 9 on the last selected positive. A 244 × 44 × 2 base registers the grid. Replay checks the regenerated and committed models geometrically, including centers, solid validity, heights and volumes. [render.py](render.py) checks every displayed bank trajectory against native-backed traces, exercises offline Chromium controls at 1250 and 370 CSS pixels, and tests SVG export. HTML, data and native files are byte-compared. Each PDF page must match by extracted text and rendered pixels on the documented stack. PDF and STEP metadata may vary across builds.

## Optional candidate generation

The short tapes are witnesses, independent of their discovery procedure. Replay checks the search sources for syntax without repeating the expensive heuristic search. `search.cpp` greedily fills the rank deficits with seeded perturbations and then removes letters. Use k in 4, 5, 6 with 1000, 250, 10 attempts respectively on the recorded GNU toolchain. k=1,2,3 have explicit minimum-length witnesses, which need not be the first optimum returned by the separate exact search. `sparse.cpp` greedily covers the reachable cases and deletes redundant samples. Example for k=6, from this directory

~~~sh
g++ -std=c++17 -O3 search.cpp -o /tmp/cold-search
g++ -std=c++17 -O3 sparse.cpp -o /tmp/cold-sparse
/tmp/cold-search 6 10
/tmp/cold-sparse 6 "$(python3 -c 'import json;print(json.load(open("tapes.json"))["6"])')"
~~~

The small C++ programs accept only the stated sizes. The correctness claim is attached to the published finite witnesses, not to a search stopping rule or a random generator.

## Typeset companion

The [paper PDF](plates/Proof.pdf) typesets the mathematical text at research checkpoint `b2af2ad8`. This documentation follow-up corrects one figure link in the source and adds the typesetting recipe. With Pandoc 3.1.11.1, XeTeX 0.999996 (TeX Live 2025/dev/Debian), the standard LaTeX packages including titlesec and fancyhdr, and PyMuPDF 1.26.6, run `python3 typeset.py --check` alongside the main replay. It verifies text and pixels of all eight pages, page bounds and TeX diagnostics. Running without the flag regenerates the PDF. All source links in the PDF resolve relative to the research commit.
