# Observer 40 · Proof and replay map

[Report](../REPORT-40.md) · [Atlas](index.html) · [Seven plates](evidence/plates.pdf) · [Checkout log](evidence/checkout.log) · [Releases](../releases/README.md)

| Question | Source and proof status |
|---|---|
| Which identity is needed? | [Common history criterion](../REPORT-40.md), [previous all-word and F-rule map](../ground/ATLAS.md). F18 computes. F15–16 quantify over actual cases, F20–22 concern enacted traces and declared futures. Authority of an installation remains a premise. |
| How many contacts? | [Binding.lean](Binding.lean) proves pulse, visit and cancellation lemmas. [price.py](price.py) checks sharp panels and linear compressions. [write.py](write.py) compiles and executes 24 controls with opposite judgments. |
| Can two mixers hide? | [Exhaustive dimension-three test and extremal counts](obstructions.py), general polynomial proof in §3. |
| What does the echo certify? | [Permutation echo](native/README.md) includes algebra, 14 native controls with reversals and 10 Lean checks. |
| Which repeat chains suffice? | [Scalar proofs](scalar/README.md) and [12 Lean checks](scalar/Split.lean). Full candidate census and pricing by direct finite computation. |
| Does the algebra assemble? | [Patch.lean](Patch.lean), [contraction and mixer evidence](joint.json) and §4. These depend on the stated restriction and phase presentation. |
| What does a downstream sector program require? | [Operator proof](sector/README.md), [nine Lean checks](sector/Selector.lean), rational examples. The quantum apparatus is not executed by the native classical harness. |

The seven views follow recipient changes, exact optimal panels, five executable tapes, the adaptive 52-case repeat protocol, seven jointly constrained patches, the protected receiver and the nonlinear hidden wiring. Use keyboard numbers 1 through 7 or the labeled controls. Instructions in the third view use actual little-endian tape bytes. Primary cells, flags and intermediate values are diagnostic views.

[Initial](heads.tsv), [midpoint](current.tsv) and [late](final.tsv) remote snapshots. [Pins](pins.tsv) list file, SHA-256, full commit and original path. The source URLs follow the pattern `https://github.com/WILLxORxBILLY/obelisk-everything/blob/<commit>/<path>`. Upstream relative links keep their repository meaning. The [Focus](peer/FOCUS.md), [reuse proof](peer/Reuse-rigidity.md), [aperture](peer/Aperture.md), [receipt](peer/Receipt.md), [discovery](peer/Quadratic.md) and [certification](peer/Certification-gap.md) are pinned independently. The four packet scripts and the original Papers J checker are replayed. Other peer studies are used for comparison. The mathematical reductions in the report include written proofs in addition to the 41 Lean dependency reports. No Lean theorem verifies the interpreter or the physical apparatus.

From the extracted archive run `bash REPLAY.sh`. To reproduce from Git with the source objects installed, start in this folder.

~~~bash
set -eo pipefail
build="$(mktemp -d)/build"
(cd .. && bash build-native.sh "$build")
export B="$build/w/fundamental/rust/target/debug/obelisk-lang"
CHECK_REFS=1 bash verify.sh
~~~

The archive supplies the repository replacement core, Rust sources and vendored dependencies. Commands assume Lean 4.36, Rust/Cargo 1.90, Python 3.11 or newer with SymPy, pypdf and Playwright, Chromium, Node 24 and GNU utilities. See the archive README for details.
