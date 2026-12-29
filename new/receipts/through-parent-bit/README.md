# Research archive through Parent Bit

[Top-level handoff](../../../OBELISK-RESEARCH.md) · [Latest study](../../parent-bit/README.md) · [Original packages](../packages/) · [Study inventory](studies.sha256) · [Package hashes](packages.sha256)

The 21 studies below follow the original five on the research branch at a633699f71fa0ee615bd8b0d62ae6daad56552aa. The 1,222 study files retain their original paths and bytes, including 325 Lean files, 88 native programs, 431 logs, 79 Python scripts and 18 HTML files. Raw and adjusted certificates are both preserved. Read the individual study reports for exact hypotheses and the scope of each verification. The isolated runner uses the collection's core stand-in. Files ending in .raw.lean retain the original emissions, including the unavailable StandardComplexity import.

## Downloads

* [Original Obelisk-Parent-Bit.zip](../packages/Obelisk-Parent-Bit.zip) contains 1,289 entries and is exactly 2,231,445 bytes. Its SHA-256 is `754fa03a88d0a5d9a16d57111ebfd7bb43b4317d84c0a645864263b60a84dffb`.
* [Shared Boundary Walkthrough](../packages/Obelisk-Boundary-Walkthrough.zip) and [Active Self](../packages/Obelisk-Active-Self.zip) supply the 57 companion files outside that cumulative archive. All 26 historical Obelisk ZIPs are available with their original bytes.
* [Working files](working-files.zip) contains 8,918 files from the research workspace, including scripts, interim proof versions, negative controls, logs, receipts and screenshots. The [inventory](working-files.tsv) preserves relative paths and SHA-256. This is a historical archive. Some failed experiments and intentionally reversed judgments are included. Use the study directories for replay.
* [Lean objects](lean-objects.zip) retains the 326 distinct compiled objects from 1,083 build paths. The [mapping](lean-objects.tsv) identifies the archive entry for each original path. These machine-dependent files are included for provenance. Rebuild from source for verification. Toolchains, installers, generic dependency caches, Rust target directories and the prior Git mirror are excluded.

## Study index

| Study | Files | Lean | .obl | Inventory |
|---|---:|---:|---:|---|
| [What does one shared end make necessary?](../../shared-boundary-walkthrough/README.md) | 27 | 6 | 2 | [Hashes](../../shared-boundary-walkthrough/MANIFEST.sha256) |
| [Does an active expression have to preserve a distinction?](../../active-self/README.md) | 30 | 8 | 2 | [Hashes](../../active-self/MANIFEST.sha256) |
| [Can an active expression stop and retain its F22 identity?](../../f22-stopping/README.md) | 47 | 13 | 5 | [Hashes](../../f22-stopping/MANIFEST.sha256) |
| [Does an active expression witness a performed interaction?](../../active-existence/README.md) | 82 | 21 | 5 | [Hashes](../../active-existence/MANIFEST.sha256) |
| [Does forming [a,b] perform the two comparisons?](../../formation/README.md) | 84 | 15 | 12 | [Hashes](../../formation/MANIFEST.sha256) |
| [Which distinctions can one run recover?](../../access/README.md) | 63 | 21 | 4 | [Hashes](../../access/MANIFEST.sha256) |
| [When does the geometry force the turn?](../../turn/README.md) | 63 | 22 | 4 | [Hashes](../../turn/MANIFEST.sha256) |
| [What does the order of a formation force?](../../orientation/README.md) | 64 | 21 | 4 | [Hashes](../../orientation/MANIFEST.sha256) |
| [When is an actor compulsory?](../../order/README.md) | 83 | 29 | 6 | [Hashes](../../order/MANIFEST.sha256) |
| [Can an expression keep its identity while a positive distinction stays unresolved?](../../identity/README.md) | 24 | 7 | 1 | [Hashes](../../identity/MANIFEST.sha256) |
| [Can a positive distinction stay fixed indefinitely?](../../fixation/README.md) | 50 | 13 | 3 | [Hashes](../../fixation/MANIFEST.sha256) |
| [Must a newly made distinction participate again?](../../participation/README.md) | 46 | 14 | 3 | [Hashes](../../participation/MANIFEST.sha256) |
| [What does a distinction force?](../../five/README.md) | 45 | 14 | 3 | [Hashes](../../five/MANIFEST.sha256) |
| [Which expressions can act?](../../accessibility/README.md) | 52 | 16 | 4 | [Hashes](../../accessibility/MANIFEST.sha256) |
| [The cost of identifying an Obelisk state](../../visibility/README.md) | 58 | 15 | 3 | [Hashes](../../visibility/MANIFEST.sha256) |
| [Does an active expression have to identify its own F22 state?](../../self-identification/README.md) | 44 | 12 | 4 | [Hashes](../../self-identification/MANIFEST.sha256) |
| [Must an active expression encounter something outside its present comparison space?](../../encounter/README.md) | 66 | 16 | 5 | [Hashes](../../encounter/MANIFEST.sha256) |
| [Can a distinction exist before it is positively witnessed?](../../witness/README.md) | 91 | 20 | 5 | [Hashes](../../witness/MANIFEST.sha256) |
| [Does forming [x,q] enact the two turns?](../../enactment/README.md) | 65 | 15 | 4 | [Hashes](../../enactment/MANIFEST.sha256) |
| [Does the derivation of [x,q] force the two turns?](../../derivation/README.md) | 72 | 13 | 4 | [Hashes](../../derivation/MANIFEST.sha256) |
| [Must the action itself remember the parent comparison?](../../parent-bit/README.md) | 66 | 14 | 5 | [Hashes](../../parent-bit/MANIFEST.sha256) |

## Check the publication

Run these commands from the repository root. No build or network access is needed for the inventory checks. The publication checksum list covers the original handoff directories, this index, all study paths and packages. The checksum list itself is covered by the Git tree.

```sh
sha256sum --quiet -c new/receipts/through-parent-bit/SHA256SUMS
python3 -B new/receipts/through-parent-bit/verify.py
python3 -B new/receipts/check.py
```

The older Two Ends receipt manifest uses paths relative to its original ZIP. The publication verifier checks it there. Do not run experimental scripts from the working archive as a test suite.
