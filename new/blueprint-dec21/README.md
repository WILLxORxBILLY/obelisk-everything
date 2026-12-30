# December 21 · .obl Blueprint

The [shared-stop extension](GAPS.md) keeps exact counts and weights under repeated interactions and intermediate filters. It groups stops by what every declared later wiring can see. This gives a polynomial bound for fixed or logarithmic observation width. The [independent decoder](INDEPENDENT.md) retains its wider polynomial guarantee for possibility and parity.

## Two-process demo on a four-letter link

[Bridge instructions](BRIDGE.md) · [exchange adapter](src/exchange.rs) · [generated native consumer](native/Bridge.obl). The full replay now checks **63 native judgments in five programs**, including 19 on the return records produced by the Rust example.

## Running the extension

[Independent gap algorithm](INDEPENDENT.md) · [four-letter reconstruction](FOUR.md) · [weighted continuation contract](RECORDS.md) · [native circuits](native/README.md) · [Lean semantics](lean/Joint.lean)

After keeping a first-site 1 from weighted stops (2,0,3), reuse forces return to 00 on both surviving paths. A fresh draw gives two returns among six paths with mass 9 out of 15. A path of zero mass can still refute a Force assertion. The caller enacts a choice only by supplying its index.

From this directory with Rust 1.90 and Lean 4.36, run the following. Use a fresh destination for replay.py. The evaluator build and Lean dependency rebuild use scratch only.

```sh
export CARGO_TARGET_DIR="$(mktemp -d)"
cargo test --release --locked -- --nocapture --test-threads=1
lean -DwarningAsError=true lean/Joint.lean
lean -DwarningAsError=true lean/Gaps.lean
python3 -B replay.py /tmp/dec21-check > /tmp/check.tsv
diff -u evidence/archive.tsv /tmp/check.tsv
python3 -B verify_native.py /tmp/dec21-check
```

* [Rust replay](evidence/four.txt) recovered the 1,597 supports and checked **10,477,917** projected events against independent integer counts. This covers every ternary partial reading on one reconstructed closed walk per support. The walk matters for parity. [Offset](evidence/offset.txt) and [continuation tests](evidence/continuation.txt) are separate.
* [Lean](evidence/joint.txt) verifies the weighted continuation semantics. [Native replay](evidence/native.txt) checks all 63 new judgments. The archived evaluator emits an unavailable StandardComplexity import. Raw certify exits 2 in this build. [Both versions and logs](evidence/certificates/) are retained. As in the repository replay, verify_native.py removes only that unused import and checks the resulting concrete judgments in Lean. Certificates concern evaluated columns. They do not verify the compiler or Rust implementation.
* All new work is isolated here. The exact historical comparison list and original seven-witness input were unavailable. Details and replay boundaries follow.


## Source and replay checkpoint

All locators refer to [the unchanged source tree](https://github.com/WILLxORxBILLY/obelisk-everything/tree/40b85a58275272ba094c78797fd6b204e1c877b2). [Direct hashes](archive/sources.sha256) and [ZIP member hashes](archive/members.sha256) separate recorded claims from executable material.

* [T02, lines 5349–10144](../../recovery-20261228/reports/RECOVERED-THREADS.md.parts/0001.part#L5349) is a collection of recovered views with OCR gaps. Read with `13-sprint30i/T02-language-memory-reconstruction.md` (especially G00076, G00085, G00107, G00114, G01111) and `14-sprint30j/Blueprint-{S07-native-rate-reconstruction,S13-archive-boundary}.md`. [recover.py](recover.py) extracts these three members with CRC and SHA-256 checks using only parts aaa, aae and aaq of the pinned 3.26GB-version additions. It does not run archived code.
* [The 97-page Living Expression](../../recovery-20261228/reports/RECOVERED-THREADS.md.parts/0002.part#L13659) reports 15,522 words, 119 links and 408 native judgments. [The 114-page expansion](../../recovery-20261228/reports/RECOVERED-THREADS.md.parts/0002.part#L10890) reports 18,568 words, 137 links, Rust compilation and expressions reused as computational memory. See [chronology](../../recovery-20261228/reports/Codex-midnight-to-morning-breakthrough-chain.md#L13) and [PDF search limits](../../recovery-20261228/reports/Codex-complete-archived-dialogue-and-linked-artifact-bank-20261224.md#L7). This is the recorded lineage. Neither book was available here as a verified PDF. The earlier 114-page Unified edition is distinct.
* [Operational substitution](../../recovery-20261228/reports/RECOVERED-THREADS.md.parts/0002.part#L13457) requires agreement in every allowed surrounding context, closed under composition. This sets the test for a reusable record. Equal truth today can conceal different successors. [Nonempty Force](../../recovery-20261228/reports/RECOVERED-THREADS.md.parts/0002.part#L13921) distinguishes no compatible case from agreement.
* [Native-frame review](../../obl-20261223/drive/passages/SRC-7028a478beaee579-BLUEPRINT-NATIVE-ADJUDICATION.md#L33) and the [10:42 close](../../recovery-20261228/reports/Codex-midnight-to-morning-breakthrough-chain.md#L77) describe the independent decoder. A forced interval and optional prefix extensions give a translated XOR sum. Project stop intervals into gaps between observed sites. Target changes plus endpoints fix their required parities. Pair intersecting intervals for existence, evaluate det(I + VᵀV + diag(d)) mod 2 for odd multiplicity. Test both sides of a conditioned equality separately for Force. The clipped end of the boxed line is unknown.

### Exact historical evidence, as reported

| Measurement | December 21 report |
|---|---:|
| Four-letter support records | 1,597 |
| Direct event comparisons against integer multiplicities | 452,954 |
| Additional mask and target projections over three routes | 19,683 |
| Conditional Force comparisons across four judgments | 9,582 |
| Additional interval observations | 15,968 |
| Native pairing and determinant programs | reported evaluated |
| Separate native consumer | 7 judgments |
| Single-position deletions | 272 |
| Integrity manifest | 1,799 files |

The first implementation had a saturated interval-count offset error. The recorded correction retained a seven-witness regression. The available views do not supply its exact inputs, the event list or the linked December 21 decoder and native program bytes. The counts above remain historical evidence. Any reconstruction must label its own inputs and comparison counts. The three-sector receiver assumed independent fresh choices. Reuse, intermediate conditioning, correlated choices and exact weighting require separate treatment. Selection still requires an input or a derived law.

### Native baseline reproduced here

[All 77 archived December 20 final-edition programs](archive/programs.sha256) passed **289 judgments** in a scratch build of [the pinned evaluator](archive/engine.sha256), with the repository’s obelisk-core stand-in. [Receipts](evidence/archive.tsv) hash the canonical JSON payload including evidence. Acquire85 checks retained records against post-state distinctions, Resume85 uses the retained data with later requests, Return85 checks restoration, and Futures checks different ordered responses. These are concrete predecessors. This replay does not certify the full production compiler or the missing later release.

From this directory, use fresh destinations, Python 3.12 and Cargo 1.90 with the locked dependencies available.

```sh
python3 recover.py /tmp/dec21-recovered
python3 replay.py /tmp/dec21-native > /tmp/replay.tsv
diff -u evidence/archive.tsv /tmp/replay.tsv
```
