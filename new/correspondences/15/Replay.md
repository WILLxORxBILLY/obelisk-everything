# Source ledger and portable checks

Enter the extracted Obelisk-15 directory. Require Python 3.10 or later with assertions enabled. Baseline replay is offline.

```sh
sha256sum --quiet -c SHA256SUMS
python3 -IB replay.py
```

This repeats the finite roster, rank, rival, physical receipt and signed reversal checks. It reconstructs all generated native sources and their aggregate digest, checks the eight example files, replays the recorded Swift frames against new request hashes, checks minima and future refinements independently, and regenerates both the HTML and three SVG plates. External checks are individually reported as skipped if absent. The figures use the same [window records](windows.json) as the proofs.

### Full run

Use absolute paths and fresh build destinations. The archived Swift Core, Blueprint adapter, and smoke tests are included verbatim. The build wrapper adjusts only the Darwin imports and read call on Linux in a temporary copy of Wire. This session used the official Swift 6.0.3 Debian 12 toolchain, archive SHA-256 `6f78203e4b0037c8ecfae89096433eb0ef198d20ae4b2ebfadf3c04209d2cde2`, as specified in [Blueprint 25](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5a8f616930531aa8a045c90148ec1ff682c5fbce/new/blueprint-derive/core/README.md). Python 3.12.14, GCC 14.2.0 and Lean 4.24.0 were used.

```sh
bash core-build.sh /tmp/finite15
export CORE=/tmp/finite15
export LEAN=/absolute/path/to/lean-4.24.0-linux/bin/lean
export CXX=/usr/bin/g++
bash native-build.sh /tmp/native15 /absolute/path/to/repo
export OBELISK=/tmp/native15/w/fundamental/rust/target/debug/obelisk-lang
export BROWSER=1
python3 -IB replay.py
```

`native-build.sh` extracts the pinned d92abba Rust interpreter and its archived stand-in core from a complete Git store. A fresh build needs Cargo dependencies. This experiment used the previously built pinned interpreter. Browser validation requires Python Playwright and /usr/bin/chromium. CXX repeats the bounded search in [search.cpp](search.cpp) with `600 <requests.txt`. The checked witness, independent of the search order, is [charts.txt](charts.txt). To verify the source index set REPO to the repository containing the indexed trees and blobs. For a split Git object store also set BLOBS to the peer bare Git directory. When packaging, run `python3 -IB package.py /tmp/copy.zip` in a clean source directory. The release directory itself is excluded, avoiding a circular checksum.

### Verification boundaries

* [Swift](checkcore.py) sends two identical batches per stage to the actual upstream Swift functions and compares output bytes on live runs. The archived frames in [swift.json](swift.json) store input digests and complete canonical outputs. Both slots of the three-class composition are applied. The count in [swift.txt](swift.txt) is for the research frames alone. The original [smoke test](smoke.py) is additional. Core collision ordering is the first conflicting second row and first member of its class. If the target is required at each step it must enter the supplied initial observation before refinement. The memory routine alone only closes what it was given.
* [Native](native.py) generates 96 directed tests with 4,880 alternatives, 48 chart plus inverse fixtures, 60 report fixtures and one E refusal control. Both positive and negative judgments are then inverted and individually required to fail. Returned values and SHA-256 of each actual program are checked. `native.txt` is the corpus digest, not a signature of physical activity. The gate fixtures compute `turn` on the current comparison model. Chart fixtures check the literal signed products, detector alternatives and the complete reversed signed product. A sign of a ratio alone would not establish the grade. [physical.py](physical.py) independently checks full grades and signed words, including all 256 root orientations and the optional late X discrepancy. A fault tested here occurs before the protected observation. The host supplies charts and hypothetical alternatives. The instrumented `case` columns are mathematical data, not autonomous acquisition.
* [Lean](Contact.lean) has no admissions or custom axioms. With `--trust=0 -DwarningAsError=true` it proves parity and twin existence for the derivative list, disjointness exclusion, nonlinear necessity for the two-bit truth table, the incidence transition invariant, the monotone-window count, calibrated sign equation and final sphere-packing arithmetic. [Axiom output](kernel.txt). [Three false mutations](negative.py) must fail. The algebraic reduction to those statements, graph searches, physical assumptions and rank theorem are written proofs with executable controls, not a full Lean formalization.
* [Plates](plates.py) and [browser](browser.py) use local data only. The lab checks both directions and both mask styles, every preparation frame and all one-error cases. `charts.txt` encodes actor then recipient per digit pair. `windows.json` records short and cold solutions as total support, two address masks and entry bit pair. Roster signs are not exposed in the plotted graph. No measurements of a physical device, stochastic occurrence, or independent universal originality assessment are claimed.

### Shared proof ledger extension

[inputs.tsv](inputs.tsv) gives key, local store, revision, path, Git object and SHA-256 for every pin. [heads.tsv](heads.tsv) and [final.tsv](final.tsv) capture the GitHub surveys. These cover the accessible Git branches, including Claude and Codex. No direct live Drive or device access is claimed.

| Entry | Sources | Result or constraint |
|---|---|---|
| C15.1 | s1–10, u5, u9, g47–49 | Actual Core collision, subset protection, compiled decisions and continuation closure. Blueprint 25 derives the controller. The new question is identification of an elementary operand pair. |
| C15.2 | g24, g4–6, g28–29, g31, 14/Passage | Extend Origin 75's relay to any nonisolated pair. The new held duplicate and algebraic teardown give an operational directed-use test. |
| C15.3 | g1–3, g38, g41–43, u3–4, u6–8, 14/Contract | The fork requires odd actual ancestry. A reversible excursion without readout gives no record. A grade computation cannot sense a minus. The conjugation-only obstruction is outside the ordered-product menu. |
| C15.4 | g4–5, g24, g35, g51, fault, 14/Recovery | Separate actual joint use, history and signed restoration. The new mixed report price uses classical binary cut spaces and sphere packing. The work does not claim those methods as new. |
| C15.5 | u1–2, u9–10 | Ordered-phase continuation and the 328 legal / 453 signed fragment transformations are different experiments from one actual event. No pressure law or experience measure enters this result. |

The operative dictionary in l3 has exactly these entries, in order.

```text
model port line case word bit read compare other change branch
turn braid produce witness compose compile enact covers force switch
perp cancel derive reuse reversible build encode decide perp_inf prove refute
```

l0–8 index the language implementation and l9–30 the F texts. F1–8 and `compare` give alternating profiles. F9–11 allow Boolean expressions, with `other` as XOR and `change` as a paid product. F12–14 require explicit admissibility, equality and actuation permissions. F15–17 are the fibre and Force check, including an infeasible probe menu versus a mixed fibre. F18–19 govern turns and rewrites, F20–22 concern issued concatenations and retained future distinctions. The profile computation in `produce` does not occupy a child. Literal `word` and `enact` carry signs, subject to the chosen product. The interpreter's verdicts do not issue the next interaction or reserve its physical location. [14/README](../14/README.md) and 14/core.py, joint.py, native.py and ForkIndex.lean in the pin ledger record the inherited bank, index, expression harness and adaptive obstruction. This is the Dec 21 force protocol applied to a different question, without adding a lexical primitive.
