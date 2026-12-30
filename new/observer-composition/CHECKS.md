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
