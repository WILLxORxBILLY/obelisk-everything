# The endpoints are expressions

[Proof](Proof.md) · [Typeset paper](plates/Proof.pdf) · [Lean](Expressions.lean) · [Three-name countermodel](native/Names.obl) · [Sources](evidence/sources.tsv)

For every linear question f, the identity **f(a) = B(f, rₐ)** expresses the argument a in the same language as the question. Its representative rₐ is unique as a grade. Multiple supplied names can still share one representative.

The stronger theorem dispenses with points. A two-ended expression e has exactly four restrictions. For any splitting question p the ends are change(e,p) and other(e,change(e,p)). In a Boolean ring with an involution, the smallest nonzero differences in the sense of inclusion are precisely pairs of exchanged atoms. No global unit is needed. The proof also gives the exact counterexample to automatic existence in an infinite algebra.

[Interactive proof](index.html) · [Exact replay](evidence/replay.txt) · [Handoff](HANDOFF.md)

![Four possible restrictions](plates/1.svg)

## Verification and replay

In the extracted archive, run these commands with the listed toolchain and external build dependencies. The bundle includes the pinned native interpreter, core stand-in and the previous endpoint theorem. The full build needs the Rust crates, Lean Std, Python with Playwright and PyMuPDF, Chromium, Pandoc, XeLaTeX and the TeX packages titlesec and fancyhdr. Compatible browser and fonts are needed for identical rendering.

~~~bash
cd Obelisk-ends-as-expressions
sha256sum --quiet -c BUNDLE.sha256
(cd compiler/w/fundamental/rust && cargo build --release --locked)
export B="$PWD/compiler/w/fundamental/rust/target/release/obelisk-lang"
cd new/ends-as-expressions
sha256sum --quiet -c SHA256SUMS
bash replay.sh
~~~

From a full Git checkout, bash native-build.sh with an unused absolute path verifies the native source pins and prints the binary path. Set B accordingly. Rebuild the archive with python3 bundle.py and a new ZIP path from a committed checkout.

[Lean](evidence/lean.txt) checks representative uniqueness given the F8 evaluation law and separation, the internal pair equivalence in a Boolean ring, extraction, uniqueness, and the action theorem in both directions. The representation identity, finite existence, gate costs and infinite countermodel are written proofs. No proof placeholders are used. The displayed Lean dependencies include only propositional extensionality.

[Native fixtures](native) are mathematical evaluations. The full table permits independent checking of the calculated columns on all declared grades. The driver reverses one judgment at a time, requiring failure code 2 and exactly one changed verdict, with unchanged readings. The working controls return 0. The three-name example uses a host-specified identity column as a target for refutation only. The Python audit independently enumerates 1,094 labeled F2 tables through five names and 351 involutions on one to seven atoms. It checks every nonzero axis in three banks. The replay rebuilds the fixtures, exact JSON, HTML and SVG and compares the text and rendered pixels of the proof.

![Last split of a moving grade family](plates/2.svg)
