# Verification and scope

From this directory in a Git checkout with Rust and Cargo 1.90.0, Lean 4.36.0, Python 3.12.14 and SymPy 1.14.0, supply a new absolute directory as BUILD. The native build uses the locked crate versions. Replay from the original verified tree objects as follows.

```bash
bash build-native.sh "$BUILD"
export B="$BUILD/w/fundamental/rust/target/debug/obelisk-lang"
bash verify.sh
```

Both scripts exited 0. [Build](evidence/build.log) · [Replay](evidence/replay.log) · [Computation contract](contract.json) · [Mathbox run](evidence/manifest.json) · [Output](evidence/data.json). The manifest records the working parent commit and hash of the then-uncommitted input. Its runner and validator accepted the run. Replaying with a fresh output gave the same JSON bytes. No software or experimental randomness was used in the assertions.

* **Lean.** The seven declarations in [Five.lean](Five.lean) cover parity, nonnegative integer mixtures and exclusion at negative one quarter, word concatenation, descent given a rewind and echo, and frame comparison and exchange. All passed with warnings as errors. The log prints the dependencies, at most propext, Classical.choice and Quot.sound. No new axioms, proof placeholders or native_decide. This is a self-contained Std model of those steps.
* **Native.** [Five.obl](Five.obl) uses real dictionary other, compare, turn and force. The [checker](native.py) regenerates it, tests 40 basis-probe equalities and one failed coverage, and reverses each verdict separately. Each reversal gave exit 2 at exactly its own index. As in the pinned [Integration replay](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8f412952/new/integration/Replay.md), the fundamental-9d56c052 interpreter uses the repository's replacement core. The missing original v8 library is not restored. No generated Lean certificate or compiler correctness claim.
* **Exact arithmetic.** [compute.py](compute.py) checks the binary frame independently, permutation closure against all 120 permutations filtered by parity, all 32 sign tables and 63 nonempty menus, each four-position deletion, the full eleven-state pair distributions, symbolic conjugations and 500 joint probability cells at five specified parameters. In addition to the saved trace-product computation I compared the output of the longer projective product directly. A first draft assigned the six balanced rows only their conditional contribution, failing normalization. Adding the uniform component to those rows yields 9/64 each. The comparison was rerun with this correction. An initial native build path error and a deprecated Lean lemma name were corrected before replay.
* **Written proof and self-review.** The general group argument, inequalities, orbit price, physical interpretations and dimension bounds are written mathematics, with no claim of independent review. Key checks were left versus right products, coverage of singular preparations, fair joint cells rather than just correlations, and interaction with a changing reader. Nonconstant fair qutrit tests have a rank-one outcome. Echo pins its entire line, even off the support of the input. Even permutations on five points include every ordered triple image, which is stronger than pair transitivity. A fresh sample at each read, an invasive instrument or a time-dependent decoder changes the proof obligations.
* **Precedent.** The primary texts linked in Report 01 §4 were inspected through alphaXiv on 2026-12-30, including equation 10 of the first and the Clifford construction around equation 27 of the second. The translation uses ±1 products of sequential answers. These sources support the overlap statements. The device cost results do not rely on a novelty search.

The three hidden-register models are supplied operational hypotheses. There are no new claims about actual physical measurements or universal execution laws.

## Recurrent launches and graphics

```bash
python3 delays.py
python3 triangles.py
python3 shared.py
python3 exchange.py
python3 atlas.py
python3 render.py
```

All six commands exited 0. The first enumerates binary words of lengths 2 through 12, including all rotations of the single mark, and computes the writing register on all 3,600 prefix and segment pairs of the five-address group for five parameters. [Exact data](evidence/delays.json). The strong-connectivity argument and the cutoff in [02](REPORT-02.md) are written proofs. The finite controls do not implement a general linear solver. The writing lower bound in [01](REPORT-01.md) is also a written proof.

The builder embeds all four datasets in [index.html](index.html). The browser test uses Python Playwright with Chromium, blocks outgoing requests and tests the full HTML from disk. It checks slider values, graph flips, resets, the exact JSON download, 24 scales against integer binomial coefficients, the clock at every period and seven widths. See [browser log](evidence/browser.log), [desktop](evidence/view-1440.png), [mobile](evidence/view-375.png). Browser assertions and render inspection check the presentation only.

## Minimum designs and shared preparations

[03 exact data](evidence/triangles.json) · [Enumeration](evidence/triangles.log) · [04 exact transcripts](evidence/shared.json) · [Enumeration](evidence/shared.log). The scripts use integers and exact rationals. The fourth data set stores the two cell counts divided by the common denominator 60,000. The zero-based designs in the files are numbered from one in the display. All 1,024 orientations and all 210 four-coordinate menus were tested. Enumeration of the 1,000 ordered menus in 04 concerns one triple on each of three tables. The lower bound against adaptive tests and the unrestricted latent-law converse are written proofs. No script enumerates arbitrary adaptive protocols or real distributions.

The browser also decoded all twelve designs and tested nine budgets under each of three reuse rules. Inspected desktop and mobile details are saved for [triangles](evidence/triangles-1360.png), [triangles on mobile](evidence/triangles-375.png), [reuse](evidence/shared-1360.png) and [reuse on mobile](evidence/shared-375.png). The single-call advantage requires many trials to estimate. No experimental data are claimed.

[Source comparison](SOURCES.tsv) gives checkpoint and observed Git object IDs. The private upstream paths need repository access. Source reading was selective across the history. Only the isolated checks described here were replayed.


## Exchangeable preparations

[Report 05](REPORT-05.md) adds [Reuse.lean](Reuse.lean) to the same replay. All three declarations pass with no axioms. An initial list negation needed parentheses before the successful build. [exchange.py](exchange.py) exhausts the 32 rows, the twelve sets of 100 pairs and the binary parity laws of lengths 10 through 14. It also checks the two binomial variances through length 30. [Output](evidence/exchange.log). The full exchangeability proof is written mathematics. No formal link is asserted between the Lean and interpreter semantics.

To check distributed file integrity before regenerating any renders, run `sha256sum --check SHA256SUMS` in this directory. A different browser or typeface can change the image bytes.

## The boundary studies, 06 through 10

With the same B and Lean as above, use Python with Playwright installed and Chromium at `/usr/bin/chromium`. Run `bash boundary/verify.sh` from this directory. [Replay script](boundary/verify.sh) · [Combined output](boundary/evidence/replay.log). The separate sequence exited 0. The native runner still has the replacement-core limitation described above.

| Report | Machine-checked scope | Separate mathematical argument |
|---|---|---|
| [06](REPORT-06.md) | [13 Lean dependency checks](boundary/evidence/seam.log) for one-contact decoding, marks and joins under certificates. [Table audit](boundary/evidence/audit.log) through six generators and stars through eight. | Transitivity, the arbitrary-rank criterion, finite certificate existence and the infinite obstruction. |
| [07](REPORT-07.md) | [8 Lean checks](boundary/evidence/direction-lean.log) of integer polynomial identities. [Exact decoding](boundary/evidence/directions.log) on 3,360 input triples. | Rational normalization, classification under inversion and the minimum numbers of lines. Reflected coordinates are supplied to the native composition tests. |
| [08](REPORT-08.md) | [8 Lean checks](boundary/evidence/positive-lean.log) on positive trees and walks, including the total nonzero reduction. [Direct closure versus graph reconstruction](boundary/evidence/positive.log). | The minimum of six inputs, exact leaf sets, closed walk masks and the two-join embedding. |
| [09](REPORT-09.md) | [7 Lean checks](boundary/evidence/summary-lean.log) including the classification of stable summaries and the hit condition. [Partition and filter enumeration](boundary/evidence/summary.log). | Identification of the components with positive generation, predictive state count and the construction of arbitrary singleton maps. |
| [10](REPORT-10.md) | [8 Lean checks](boundary/evidence/triangle-lean.log) including local deduction and global dichotomy. [Independent classification](boundary/evidence/triangle.log) through six generators. | Interpretation of the exceptional tables and the relation to the earlier framework result. |

The 44 printed Lean declarations have dependencies contained in propext, Classical.choice and Quot.sound. No added axioms, sorry, admit or native_decide. The models are self-contained using Std. The Lean statements are not a formal verification of the interpreter. Early drafts had a binder pattern and a deprecated lemma name in Positive, an unavailable tactic in Summary, and missing equality names on Boolean cases in Triangle. Weakening the initial three recovery directions to just two uncovered a missing probe in the local argument. The final proof uses the product itself as that probe.

[Native tests](boundary/evidence/native.log) comprise 85 judgments on five programs. [Checker](boundary/native.py) verifies source digests, all verdicts, and each single reversal exiting 2 with the correct unique rejected index. The initial three-spoke case needed a complete closed domain for compile and the correct native token for an infeasible force query. These were fixed before replay.

[Offline explorer](boundary/index.html) · [Desktop](boundary/evidence/boundary-1280.png) · [Mobile](boundary/evidence/boundary-390.png) · [One test](boundary/evidence/port-1280.png) · [Mobile test](boundary/evidence/port-390.png) · [Browser checks](boundary/evidence/browser.log). All four rendered views were visually inspected. The initial test harness reused a live script context during reload and caught an empty view. Reload now uses a fresh document. The final run blocked network requests, compared all twelve deletions and 341 words against independent enumeration, tested 120 settings for the rational example and checked six widths. The display limits one trial to twelve arguments. There is no such restriction in the proofs.

## Before a fusion law, 11 through 13

Set B as above. Use the same Lean, Python, Playwright and Chromium installation plus g++ with C++17. From here run `bash primitive/verify.sh`. [Script](primitive/verify.sh) · [Full replay](primitive/evidence/replay.log). The script exited 0. It builds the enumerator in a temporary directory. Tests use only local data.

* [Cuts.lean](primitive/Cuts.lean) and [Joint.lean](primitive/Joint.lean) are self-contained Std developments. [Ten](primitive/evidence/cuts.log) and [27](primitive/evidence/joint.log) printed declarations have dependencies contained in propext, Classical.choice and Quot.sound. No added axioms, admitted goals or native_decide. The formal results include the comparison on pairs, switching, the two possible laws, incompatibility at adjacent pairs, growth, recovery under a bound, the exact inclusion criterion, localization, a finite pool and an infinite countermodel. In that countermodel a nonempty bounded subset of the naturals represents a nonempty finite set. The single recovery failure also applies with the inputs interchanged.
* [Enumeration](primitive/audit.cpp) checks all 2,131,012 labeled witnessed tables of sizes two through seven. The hypothesis uses separated probe pairs. Each successful candidate is separately checked against disagreement and the two reverse determinations. The last columns of [tables.csv](primitive/evidence/tables.csv) count tables where distinct nonempty neighborhoods are incomparable and the subset of those with some local failure. Counts include tables with repeated rows. No finite enumeration proves the infinite claims.
* [Construction](primitive/complete.py) tests two finite completion methods on all 1,094 starting tables through size five. [Histogram](primitive/evidence/complete.log) · [Exact rows](primitive/evidence/completions.json). Row bit j gives the answer at probe j, numbering from zero. The minimum and uniqueness arguments, arbitrary extensions, countable construction, counts of subset meanings and the converse from global recovery to finite induced closure are written proofs. Finite examples test their calculations.
* [Local.obl](primitive/Local.obl) and [Closed.obl](primitive/Closed.obl) read actual comparison tables. [All 21 judgments and each isolated reversal](primitive/evidence/native.log) passed the [native checker](boundary/native.py) with source hashes and verdict indices verified. This uses the repository replacement core described above. The programs test supplied examples. Neither uses the product constructor to generate a candidate.
* [Explorer](primitive/index.html) · [Offline test](primitive/render.py) · [Browser output](primitive/evidence/browser.log). The test blocks network requests, verifies four anchor divisions at six widths from 320 to 1,260 pixels, independently checks all displayed bits, 300 determination tests and every marked probe pair on 60 candidate screens. All four desktop and mobile views were visually inspected. The infinite models display finite witness probes. Their global claims use the proofs.

| View | Desktop | Mobile |
|---|---|---|
| Starting table | [Four probes](primitive/evidence/inspector-1260-0.png) | [Four probes](primitive/evidence/inspector-390-0.png) |
| Finite completion | [Ten probes](primitive/evidence/inspector-1260-1.png) | [Ten probes](primitive/evidence/inspector-390-1.png) |
| Disjoint sets | [Fresh singleton](primitive/evidence/inspector-1260-2.png) | [Fresh singleton](primitive/evidence/inspector-390-2.png) |
| No fixed answer | [Two new probes](primitive/evidence/inspector-1260-3.png) | [Two new probes](primitive/evidence/inspector-390-3.png) |

## Reports 14–18 · joint replay

[Full output](realize/evidence/replay.log) · [Component replay](realize/evidence/peers.log) · [Source objects and SHA-256](realize/peers/pins.tsv) · [Browser checks](realize/evidence/browser.log) · [Seven plates](realize/evidence/plates.pdf)

From this directory in a repository with the listed peer objects, use a fresh absolute BUILD path for [build-native.sh](build-native.sh). On Linux these runs used Rust/Cargo 1.90.0, Lean 4.36.0, Python 3.12.14, Playwright 1.62.0, pypdf 6.21.4 and /usr/bin/chromium 156.0.8078.79. Set B to the interpreter from that build. Use a copy if keeping the output tree immutable, as the checks regenerate figures, data and logs.

```bash
sha256sum --check --quiet SHA256SUMS
bash build-native.sh "$BUILD"
export B="$BUILD/w/fundamental/rust/target/debug/obelisk-lang"
CHECK_REFS=1 bash realize/verify.sh
```

[package.sh](realize/package.sh) exports the committed tree, pinned primary sources, selected peer texts, locked Rust dependencies and the repository replacement core into a fresh absolute ZIP path. Packaging requires the Git objects and access to locked crates or a populated Cargo cache. To execute from that ZIP, extract it including its hidden `.cargo` directory and run `bash REPLAY.sh` in the extracted root. It checks the manifest, builds with `cargo build --frozen` and works on a temporary copy. The archive needs the listed system tools. No remote source acquisition is part of that replay. The historical v8 dependency is absent from the foundations tree. The repository stand-in remains explicit in both builds.

| Scope | Lean checks and written proofs | Native judgments |
|---|---|---:|
| [14](realize/closure/replay.log) | 16 printed dependencies, structural and switching criteria using the earlier Joint proof. Finite deficit, counting, logical lower bound and infinite models are written. | 56 |
| [15](realize/context/replay.log) | 12 new dependencies, plus Context imported verbatim. Counts, optimal number of probes and projection application are written. | 20 |
| [16](realize/dictionary/evidence/lean.log) | 7 new dependencies. The [bridge](realize/dictionary/verify.sh) uses Std, the saved Covers definition, unchanged ForceDictionary body and a prefix with lemma declarations spelled theorem. The costs and restoration bounds are written. | 22 and 8 upstream |
| [17–18](realize/evidence/spine.log) | 28 new dependencies. Selector, online obstruction, stability and division, comparison examples and two-sided graph separation over the imported Origin interface. Query complexity, arbitrary index compactness, arbitrary finite arities and the graph bound are written extensions. | 14 |
| [Peer extracts](realize/peers/verify.sh) | 15 unmodified Lean files, 120 printed dependencies. Includes the five requested commits, Integration 08 and Relational Origin 08. Replays component proofs. The full Hidden Return undecidability reduction and the upstream Mathlib projects are outside this replay. | 167 |

The 63 new printed declarations use at most propext, Classical.choice and Quot.sound. The counts exclude repeated peer dependencies. All 287 native judgments passed. [The runner](boundary/native.py) checks the actual source digest, reverses each verdict alone, requires exit 2 and checks the unique failing index. These are instance tests. No native proof of a universal quantifier is inferred.

[Offline renderer](realize/render.py) blocks page networking, checks both matrices, all eight path columns, all 64 plane settings against independent flat certificates, 36 finite inspections, all 512 loading families and all 289 ordered pairs of plane words. It exercises seven views at six widths from 320 through 1,240 pixels. [Mobile](realize/evidence/view-390-6.png) · [Desktop](realize/evidence/view-1240-6.png) · [Atlas](ATLAS.md). Rasterization depends on local Chromium and fonts. The script verifies answers and layout at replay time.

## Reports 19–22 · History, exterior and composition

[Theorem and premise atlas](history/ATLAS.md) · [Source run](history/evidence/replay.log) · [Original file digests and commits](history/pins.tsv) · [Fresh release](releases/README.md)

In the checkout, use the B from the build above. Run the verifier from this directory. The optional Git comparison needs both requested peer commits locally.

```bash
CHECK_REFS=1 bash history/verify.sh
```

The source run verified 26 files byte for byte at a02af824 and ce65596c and [six more](history/update/pins.tsv) at bab659d9 and c37a97ff. The [verifier](history/verify.sh) recompiles the indicated peer Lean files, the earlier selector and the new proofs with warnings as errors. Its 116 printed dependency checks include 32 new ones across Blind, Exterior, Paths, Route, Split, Peel and Acquire. These use at most propext, Classical.choice and Quot.sound. No proof placeholders. The 168 native judgments include 38 new ones and 130 unmodified peer ones. Each was also reversed independently and rejected only at its own index with exit 2. The Rust checker uses the repository stand-in core in place of the unavailable v8 library. Native syntax and finite truth checks do not certify compiler correctness.

* [Static lifts](history/liftcounts/COUNTS.md) certify 1,458 low-weight relations using 19 representatives. [Panel audit](history/acquire/ACQUIRE.md) checks 3,375 collisions and 1,837 coset matrices. [Fibre audit](history/fibre/CODE.md) uses exact counts, checks interval endpoints and samples codes for inverse tests. [Binary splits](history/split.py) check all set partitions of cuts up to eight and 709,905 shape pairs over seven designs. [Routing](history/route.py) checks partial-involution tests and actual finite circuits.
* [Retest census](history/trees.py) reproduces the three large strict endpoint counts of Origin 14. It groups all the requested histories by terminal stack and visited tree and independently checks one maximum per orbit by counting walks. The asymptotic class and multiplicity results in [22](REPORT-22.md) are written proofs.
* [Browser suite](history/render.py) uses offline Chromium with Playwright and pypdf. It checks 26 recorder stages, 90 panel displays, 49 inverse settings and all 18 tiny realization contracts, including keyboard controls and six viewport widths. The six exported plates and [PDF](history/evidence/plates.pdf) are generated from the same HTML. The HTML has no external dependencies.
* The source package uses [package.sh](history/package.sh) and [offline.sh](history/offline.sh). It includes the prior research for reference, the required pinned files, locked crates and interpreter sources. Its default replay is Reports 19–22 with the named dependencies. Earlier releases retain their own checks. The general written results and external undecidability theorem are not wholly formalized by this suite.

## Reports 23–24 · Operational closure

Start at [the dependency atlas](operational/ATLAS.md). From this directory with the native binary supplied in `B` use `CHECK_REFS=1 bash operational/verify.sh` for the workspace run. The release [package script](operational/package.sh) adds the pinned interpreter sources and vendored Cargo inputs. Use `bash REPLAY.sh` in the extracted package. This checks file digests and builds from the frozen local inputs, then runs the suite in a temporary copy. No Git history is required there. The external prerequisites include Bash and GNU utilities, Lean 4.36.0, Rust and Cargo 1.90, linker, Python 3.12.14, Playwright 1.62.0, pypdf 6.21.4 and Chromium at /usr/bin/chromium. Exact rendering can depend on fonts and browser version. The archived PDF was exported by Chromium 156.0.8078.79.

The [source run](operational/evidence/replay.log) and [additional peer checks](operational/evidence/recheck.log) together check 69 pinned files, two raw packet inputs, 210 printed Lean dependency statements including 40 new ones, and 399 native judgments in 31 files with each verdict reversed alone. The source run used 63 pins before the scan report and final entropy refresh, the recheck covers all 69 including the latest rank-four native file. The release replay combines both. The source log includes selected peer proofs. The entropy Mathlib developments are retained as reference sources and are outside this Lean rebuild. See [pins](operational/pins.tsv) and [the script](operational/verify.sh) for the exact list. Old historical links in mirrored files refer to their original trees.

The native interpreter uses the repository's stand-in for missing v8. The suite checks actual emitted Bristol combinational blocks, truth columns and gate lists. The proof scope excludes compiler correctness, unmodeled implementation costs and compulsory execution. Exhaustive finite closures, interval endpoint tests, the algebraic all-joins proof and the physical assumptions are distinguished in [23](REPORT-23.md) and [24](REPORT-24.md). The [browser tests](operational/render.py) run offline. The source release excludes earlier release binaries.

## 25–26 · From closure to native execution

[Atlas and command examples](collapse/ATLAS.md) · [Combined check](collapse/verify.sh) · [Evidence](collapse/evidence/replay.log) · [Packaging](collapse/package.sh)

Run `CHECK_REFS=1 bash collapse/verify.sh` here with the absolute historical evaluator in `B`. For the exported package use `bash REPLAY.sh` at its root. Tested with Lean 4.36.0, Rust and Cargo 1.90.0, Python 3.12.14, Playwright 1.62.0, Chromium 156.0.8078.79 and pypdf 6.21.4 on Linux. Browser testing and PDF generation use the installed `/usr/bin/chromium`. The core remains the repository stand-in.

* 13 peer objects checked by SHA-256 and Git. The Lean run prints 111 declaration dependency reports, 41 local and 70 pinned peer reports. It checks the principal tests, the truth-column and padding results, selected physical lemmas, turn words, star entrance, sign rectangle and support composition. Group collection, universal generation, peak optimality and end-to-end compilation have written proofs with finite checks. No whole-compiler Lean verification is claimed.
* 140 native judgments across 16 files, each reversed alone and rejected at exactly its own index. The emitted circuits are independently evaluated on all relevant rows. The native evaluator also runs the 32- and 38-turn cycle variants, both packet schedules and their reverse on the selected edge. Full packet tests at all 512 starts use independent binary-coordinate simulation. The shorter program additionally runs in the offline browser.
* The exhaustive compiler tests include 40,320 permutations on three bits, 208 partial injections on two bits, all 256 primitive profile pairs and all 1,022 monomial input cases through eight controls for the original templates. The four-value induction is checked separately in both directions through degree eight. These checks do not infer infinite behavior from prefixes.

## Reports 27–29 · One junction through native execution

[Proof and program guide](junction/ATLAS.md) · [Run checks](junction/verify.sh) · [Initial full run](junction/evidence/replay.log) · [Exporter](junction/package.sh)

Run `CHECK_REFS=1 bash junction/verify.sh` here with the absolute historical evaluator in `B`, or `bash REPLAY.sh` at the root of the exported archive. The latter runs Cargo offline with vendored dependencies. Tested on Linux with Lean 4.36.0, Rust and Cargo 1.90.0, Python 3.12.14, NumPy 2.3.5, Playwright 1.62.0, Chromium 156.0.8078.79 at `/usr/bin/chromium`, pypdf 6.21.4 and GNU command line tools.

* 66 mirrored files checked by hash and against Git at their pins. 158 Lean declaration dependency reports across local and pinned sources. The independent Lean parser checks the three exact macro streams and rejects their individual midpoint mutations. See [proof scope](junction/proof/PROOF.md).
* 181 native judgments in thirteen files individually reversed, plus invalid endpoint coercion rejected. Historical evaluator on 516 literal Joint inputs and both complete streamed junction pops. The replacement core is the one preserved in this repository. The host carries rail images over 41 and 24 internal cuts.
* Bit-parallel F18 simulation tests the raw and canonical schedules separately. The 57-bit trajectory additionally has eight direct native fixture calls. The 69-bit binary join uses simulation and inverse checks. The 68-bit literal restriction has an arithmetic implementation and native controls only.
* Chromium replays both paths from the embedded schedules and exercises all eleven cuts. [Visual log](junction/evidence/visual.log). Screens and PDF may depend on browser and font versions.

The initial full log covers Reports 27–28. Report 29 adds five Lean dependency checks, nine individually reversed native judgments, a second streamed evaluator run on the opposite junction and three new schedules. The full archive log includes all three reports. The Lean audit of entire instruction lists applies to the original three streams. The newer schedules use Lean-checked assignment words, written induction and literal replay.

## Reports 30–32 · Acquisition through joint return

Run `CHECK_REFS=1 bash receipt/verify.sh` with the absolute evaluator path in `B`, or `bash REPLAY.sh` at the release root. This adds Node.js 24.22.3 and g++ 14.2.0 with C++20 to the tools listed for 27–29. [Proof coverage and source map](receipt/ATLAS.md) · [Log](receipt/evidence/replay.log).

* 27 pinned inputs. 78 Lean dependency reports. The lower bound and positive existence theorem are formalized for all ranks. The complete adaptive algorithm has a written general proof with Lean lemmas and exhaustive tests in dimensions four and six.
* 191 native judgments in 20 sources reversed individually. The historical evaluator also supplies actual feedback to the host policy, runs ten direct reuse tests and four complete junction graphs. The latter connect one measured standard branch directly to both continuations at each rank.
* Both scalar decision tables replayed over every promised law. Bit-parallel execution of 7,168 rank-four and 263,872 rank-six cases. The rank-six suite includes all coefficient probes and a smaller set of further commands per law. The fixed rank-four cost uses a finite C++ exhaustion with an independently checked witness.
* Browser audit of the archived replies for 13,916 laws and codes, 162 complete live calls, navigation, erasure, price rows and six viewport widths. The five plates are generated from the embedded data and schedules. Exact PDF bytes may vary by platform.

## Reports 33–35 · Live selection and the moving reader

Run `CHECK_REFS=1 bash internal/verify.sh` with the historical evaluator path in `B` or `bash REPLAY.sh` at the new release root. The offline version builds the release executable with the repository stand-in core. Tested on Linux with Rust and Cargo 1.90.0, Lean 4.36.0, Python 3.12.14, NumPy 2.3.5, Node 24.22.3, g++ 14 with C++20, Playwright 1.62.0, pypdf 6.21.4 and Chromium 156.0.8078.79 at `/usr/bin/chromium`. Source hashes are exact. Rendered bytes may depend on fonts and versions.

* [Proof atlas](internal/ATLAS.md). 27 pinned files, including Relational Origin Reports 31–37. On temporary copies only, remove the obsolete two arguments to `List.mem_cons_self` and replace one obsolete no-op simplification by the explicit definitional equality in `Counts.lean`. [Exact edits](internal/verify.sh). 105 Lean declaration dependency reports including peer proofs.
* 138 judgments accepted and each separately rejected in the reverse direction in eleven native sources. In addition, execute the complete signed installations, full staged graphs in both junction orders, two rank-four mixed runs and twelve service or installation tests. Negative controls are distinct from host checks of direct readbacks.
* Exact decision checks in both ranks, independent lower recursion at four, finite rank-six proof-extension witnesses, bit-parallel acquisition and symbolic service audit. The proof of all-rank generality is mathematical. The entire compiler and finite searches are not formalized in Lean.
* [Visual checks](internal/evidence/visual.log) include literal browser execution, six widths and six static plates. [Initial checks](internal/evidence/foundations.log) and [peer refresh](internal/evidence/refresh.log) are retained separately.
