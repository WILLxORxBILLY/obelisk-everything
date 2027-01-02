# Observer 49 · Evidence and resource ledger

[Report](../REPORT-49.md) · [Lab](index.html) · [Five plates](evidence/plates.pdf) · [Replay transcript](evidence/core.log) · [Releases](../releases/README.md)

## Inspect the boundary

Open the downloaded HTML locally. In Contact, compare Execute and Omit at 110 and 111. The two trials exhibit opposite causal polarity. In Gate choose a row to see the full reversible action. In Exit choose Forward, Reverse or Stop, or change either offer among all 57 options. In Detour slide from the identical beginnings through the different intermediate states to the identical ends. In Receivers compare 01 to 07 in U. The numbers labelling grades aid inspection. No coordinate names enter the exit calculation.

~~~mermaid
flowchart TD
  L["Bilinearity, alternation and an enacted F18 turn"] --> T["One Toffoli action on incidences"]
  T --> F["Three-turn controlled swap, exact inverse"]
  T --> C["Clean input 110 makes receipt a new guard"]
  C --> O["Opportunity to use the guard"]
  O --> S["Stopping is still admissible"]
  O --> A["If used, a causal history exists"]
  H["Actual final roster, E or U, at most two effective writes"] --> D["Degree test and one prepared comparison"]
  A --> D
  D --> I["Ordered participant grades and exact undo"]
  R["Permit one extra effective write"] --> N["Different cause, identical ordered exit"]
  W["Permit detached inputs"] --> N
~~~

The historical target is ordered effective grade use. F1–F3 permit distinctions and questions. The model supplies the alternating table and grade space. The calculations use attained identities and the linear chart under D1–D7 and F1–F11. F12–F17 require fixing the joint cases and observations before testing recovery. F18 is conditional. F19 adds no duty to act. F20–F22 compare complete permissible continuations. The collision survives those continuations when the entire interface is the exit. [Algorithm §4.1](../quantum/peer/ALGORITHM.md#41-the-protocol) · [Dictionary boundaries at 48](../attachment/ATLAS.md).

The data portion of the two- and three-turn programs uses only `turn` on occupied values. The detector also uses grade `other`. The scalar `compare`, `read`, `change` and `prove` judgments audit the result. Reversals replace an expected `prove` with `refute` and require exactly the designated failure. The supplied `word` gives a schedule. Neither `force` nor `enact` proves a material event outside the admitted worlds. [Rust grade semantics](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/engine.rs#L1341-L1355).

## Resource ledger

| Stage of Birth | Turns | Grade disagreements |
|---|---:|---:|
| Two actual contacts | 2 | 0 |
| Sum of degree-two grades | 144 | 383 |
| Six walks and roster sum | 48 | 97 |
| One common incidence pulse | 1 | 3 |
| Two class pulses and grade recovery | 14 | 45 |
| Inverse without labelled destinations | 400 | 784 |
| Total | 609 | 1,312 |

The last four rows are explicit choices of circuit. The decision alone can omit the unused last p walk. The emitted circuit keeps it to recover roles. The two extra tests in recovery operate independently of the common predicate and also imply it by disjunction. The inverse uses the recovered grades. These are upper bounds. The five-walk minimum concerns only the single final question in the declared mask family.

The emitted order peaks at 25 live grade values including original inputs, counting a result before reclaiming dead arguments. There are 113 distinct grade values in E and 98 in U. Birth adds 96 audit comparisons and 96 scalar products in each bank and 55 or 36 scalar disagreements. The plant alone can update one of eight slots in place. Its symbolic program counts a temporary return value before reclamation, peak nine. These accounting conventions are distinct from the actual Rust environment, which can keep all intermediates. No extra occupied comparison operand is needed for the direct chain. No free physical delivery, time or installation is priced into the theorem.

## Checks

* [Lean](Signal.lean) proves 18 declarations with [axiom transcript](evidence/lean.log) including the pair criterion. Only propext appears. It does not formalize the bank enumeration or compiler.
* [Exact reference implementation](proof.py) proves finite claims by enumeration, including every mask pair, stabilizer, attack path and degree classification. [Results](evidence/audit.log) · [Trial data](evidence/audit.json).
* [Compiler](emit.py) uses the [pinned adapter](../attachment/native.py) and [grade operations](../attachment/internal.py). It checks every intermediate against the Rust values and independently expected verdicts, including refusal and historical false positives. [Native sources](controls) · [Counts and digests](evidence/native.json) · [Summary](evidence/native.log).
* [Lab source](lab.js) · [Browser checks](render.py) · [Results](evidence/visual.log). The JavaScript tests recompute the 6,498 labelled offer pairs, both detours and all 16 prepared input rows. The layout suite covers five views at six viewport widths.

## Reproduction

The [release](../releases/README.md) contains pinned Rust and the repository stand-in core with vendored dependencies. Extract hidden files and run `bash REPLAY.sh` in the archive root. Supply Lean 4.36.0, Rust and Cargo 1.90, a linker, Python 3.12 with Playwright and pypdf, Chromium at /usr/bin/chromium, Bash and GNU utilities. For checkout replay, set B to the absolute path of the pinned release evaluator and run `bash verify.sh` in this directory. Add CHECK_REFS=1 to compare the peer copies to their Git objects. The archive verifies stored hashes without Git. [Source pins](pins.tsv) · [Branch snapshot](heads.tsv) · [Archive builder](package.sh). The print edition is assembled separately.
