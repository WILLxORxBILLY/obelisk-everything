# What was checked

[Library](Library.html) · [Reader](Read.html) · [Mathematical synthesis](Foundations.md) · [Search](Index.html) · [Source history](history/Lineage.md)

All times refer to Chicago on 12 December 2026 unless indicated. **The census closes at 21:48:29.000.** The new work in this edition is presented separately from what was already reported by that time. Work arriving after the cutoff belongs to a later census.

## 1 · Where the evidence came from

[The independent scan](history/log.txt) matched 610 of 610 identifiers in the local Codex thread registry to 617 rollout files, including 328 compressed files and 30 in the archive directory. These categories overlap. The scan counted 487,060 input rows including headers. One [legacy duplicate export](records/legacy.log) contains 21 already indexed messages and two environment rows. A filename identifier is not necessarily a new conversation. The collection has no access to sessions that left no local record or to other devices.

| Directory or match | Segments | IDs | Indexed user and assistant records |
|---|---:|---:|---:|
| v2 | 85 | 85 | 2,219 |
| v3 | 94 | 92 | 2,202 |
| v5 | 129 | 129 | 1,939 |
| v6 | 279 | 274 | 5,275 |
| References from other workspaces | 16 | 16 | 98 |
| Searchable collection | 603 | 596 | 11,733 |

The [index](history/public.tsv) lists locators and hashes. For the 16 reference segments it retains only Obelisk keyword matches, which can include incidental mentions. Ten unrelated segments and four from the compiling family are excluded. No separate v1 or v4 workspace band appeared. A version can be discussed from another workspace. These counts track local records and include inherited and repeated text. They do not measure independent results. We used the first three editions, their source indexes, the 21:00 addendum, the historical message scan and the new segment replays together. This is an indexed census with focused reading of the relevant exchanges. The compilation does not claim individual human-style review of 487,060 events.

The v6 [five-window replay](records/session-check.log) verifies 374 slices, 226,504 post-header event rows, 1,463 starts, 1,060 distinct bare turn IDs and 5,275 visible messages with 3,096 distinct hashes. Two v6 IDs have no public message row. All 5,275 positions, times and roles matched the separate historical scan. Including 279 headers explains the 226,783 rows in that scan.

From just after 21:00 until the cutoff the [latest ledger](sessions/synopsis.md) covers **51 threads** with 25,063 events, 6,608 tool events, 113 starts, 458 visible messages and 132 final records. Seventeen ordinary interactive threads and one separately identified user fork supplied 27 final records. Thirty-three delegated threads supplied 105. The 132 finals include 119 distinct hashes, 115 absent from earlier windows. Each has an [exact locator](sessions/finals.tsv). The wave thread was still active. The new four-point deduction is an independent result of this edition.

[Formula extraction](formulas/Coverage.md) checked 11,635 project message hashes, roles, lengths and times. It retained [20,907 occurrences](formulas/formulas.tsv), including 5,293 simple atoms, 7,150 distinct normalized strings overall and 739 occurrences from the new interval. Delimiters and filtering are fallible. The coverage note counts rejections. Code, unmarked prose, private material and tool-only mathematics do not receive comprehensive formula extraction. Refer to [the first sourcebook](../Obeliskal-Theory/Sourcebook.html), earlier ledgers and the Lean sources for additional material.

## 2 · Files and changing sources

Seven [worktrees](records/worktrees.txt) and eight [remote branch tips](records/heads.tsv) were inventoried. The latter matched volume III. The [scanner](scan.py) checks modified files in project, visualization, research and specified personal project locations. It skips generated build trees, symlinks, caches, earlier books and this compiler. Timestamps alone cannot capture every transient intermediate state.

The [file index](records/files.tsv) has 1,229 locations and 904 distinct hashes. Twenty-three distinct ZIPs supplied 907 non-directory [members](records/members.tsv), decompressed and CRC checked. Of 219 distinct changed Lean contents, 78 were absent from the earlier three manifests and archived Lean list. Every one of the 78 is present in the [build plan](plan.json). The [cross-check](records/coverage.log) independently recomputed the three prior manifests of 1,216, 775 and 595 entries. This validates stored artifacts, without rerunning every former computation.

One live source, **purity/Join.lean**, changed while inputs were being gathered. Its earlier body was recovered from [01a26d68](codex://threads/01a26d68-39e6-7261-bce5-6ed05c61e55f) L1063 with the closing namespace and axiom queries restored from the later file. [The recovered file](input/Sensor/Join.lean) exactly matches the recorded 3,368 bytes and SHA-256 **892529e0525e22e93a851f6d9087f2b4b2f08025203169f6c7bd3030211a3800**. The live source was left untouched.

## 3 · What Lean proves

The project uses Lean 4.36.0, v6 checkout **b52ee00427ee9f7ac1e694f1b616ac3aac4450c8** and Mathlib **fc4f59e577feb1a4956671bc04ac18aaaf8cd842**. The [v6 recovery theorem](native/Obelisk/Recovery.lean) was compiled from the actual source and [replayed separately](records/native.log). It depends only on Classical.choice. It is imported directly in the comparison quotient, contrast and motion proofs. Finite applications in [verify_records.py](verify_records.py) implement the same test and emit [explicit counterexamples](records/recovery.log). No general automatic test of physical truth follows from a decoder theorem.

| New source | Named theorems | What was formalized |
|---|---:|---|
| [Horizon](input/Motion/Horizon.lean) | 5 | Span, comparison fibres, arbitrary deterministic targets. The walk may be directed without symmetry. |
| [Comparison quotient](input/Quotient/ComparisonQuotient.lean), [divisibility](input/Quotient/ResidualDivisibility.lean), [registers](input/Quotient/RegisterCuts.lean) | 40 | Readability, persistent bits, equal offset populations, order blindness and three phase readouts |
| [Corners](input/Contrast/Corners.lean), [Gauge](input/Contrast/Gauge.lean) | 18 | Completeness modulo offsets, unique missing corner, sensitivity to one entry, normalized correction, composition and a four-state witness |
| [Gram](input/Gram/Gram.lean) | 9 | Four-point PSD, sharpened inequality, exact criterion, sharpness |
| [Match](input/Six/Match.lean), [Bound](input/Six/Bound.lean) | 4 | Sign enumeration and scalar spectral bound assuming the three characteristic identities |
| [Stars](input/Parity/Stars.lean), [Eight](input/Parity/Eight.lean) | 13 | Integer obstruction from three row sums, finite Clifford identities and required support for every budget |
| **11 modules** | **89** | Explicit theorem declarations in the new sources |

[The build](records/build.log) isolates 20 groups, because independent projects reuse module names. It checks 229 module occurrences with 184 distinct contents. Across distinct contents there are 3,263 theorem entries including generated auxiliaries. Of these, 1,292 belong to the 78 recovered files, 186 to the 11 new sources, and 1,785 to 95 dependencies. The [finder](Index.html) instead shows all 3,904 theorem entries including repeated module occurrences. None of these counts is a count of unique discoveries.

Compilation treats warnings as errors. [Kernel replay](ReplayRepairs.lean) imports external dependencies and replays study modules with the standard kernel. [Reconciliation](records/reconcile.log) counts 5,917 kernel records including 36 identical theorem entries and separately identifies 54 partial or unsafe generated definitions excluded from replay. No theorem was excluded. The [declaration ledger](declarations.tsv) includes all 5,971 rows. Stored and recomputed dependency sets agreed. A separate fixed-point traversal agreed for every constant. Only propext, Classical.choice and Quot.sound were permitted. External Mathlib, v6 dependency builds, the compiler and kernel remain trusted. The study groups are not a single jointly imported theory.

## 4 · Other evidence and limits

| Claim | Evidence |
|---|---|
| The finite comparison geometry and its affine action | [Written argument](Foundations.md) and [16,384 cases](records/gauge.log). Lean covers the correction, normalization and composition. The general rank argument is written. |
| Delayed quantum memory | [Written operator proof](domains/Horizon.md) and [earlier derivation](../Otherness-Foundations-2036/domains/WhatChargeRemembers.md). The deterministic full-reading theorem does not implement a quantum channel. |
| Classical visibility | [Fixed parity proof](endpoint/Endpoint.md), [exact intermediate polynomials](intermediate/Intermediate.md), [eight-index construction](intermediate/Eight.md), [direct determinants](domains/replay.txt) and [floating check](witness/polar.log). The probability, spectral and convex arguments are mathematical proofs outside Lean. |
| Split support and seven priorities | [Device, deletion and exhaustive enumeration](records/split.log) and [frontier replay](records/frontier.log). [Curve](input/Signals/Curve.lean) proves the reduced optimization, with [operator reduction](inputs/frontier/Proof.md) supplied separately. |
| Biological transfer | [The fork](sessions/synopsis.md#the-user-created-biology-fork) reports the empirical counts and 67 in-memory declarations. We did not recover those declarations or rerun the biological data. [Synthetic tables](sessions/Contrast.md) were independently checked. |
| Universality | The framework gives shared conditional deductions. Physical time evolution, biological causation, an account of experience and the emergence of every proposed law from bare otherness remain open. |

## 5 · Reproduction

Run from this folder with Python 3.9 or later and assertions enabled. The numerical cross-check and device use NumPy. The [full replay log](records/replay.log) separates finite checks from numerical agreement.

~~~sh
python3 -B verify_records.py
python3 -B gauge_check.py
bash replay.sh
bash native/replay.sh
JOBS=5 python3 -B check.py
python3 -B reconcile.py
python3 -B verify_inputs.py
~~~

Set V6 to the built pinned checkout if it lives elsewhere. The Lean replay uses a fresh temporary directory and fills the rest of the Obelisk module directory from the pinned build. Reconciliation and the coverage checks use the earlier sibling volumes. The session and formula replays also need the original local Codex files and zstd. The HTML tests use Node, Playwright and Chrome. Generated audit outputs should be rebuilt in a working copy if the package hashes must remain unchanged.

~~~sh
python3 -B sessions/replay.py
python3 -B history/legacy.py
python3 -B formulas/replay.py
python3 reader/build.py
python3 reader/build_finder.py
node reader/test.cjs
node reader/find-test.cjs
node reader/library-test.cjs
~~~

[Reader checks](records/reader.log) and [finder checks](records/finder.log) cover offline operation and responsive layouts down to 320 pixels. The eight plates have vector and 8,192 × 3,131 PNG versions. [The PDF](output/pdf/Foundations.pdf) contains the default camera views.
