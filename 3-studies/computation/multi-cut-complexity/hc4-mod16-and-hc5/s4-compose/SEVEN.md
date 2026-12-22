# Where seven is forced

The same seven-step permutation appears in a repair model and in a concrete difference of two seven-AND circuits. The link is an explicit linear map. The cost of a rotation and the number of available test questions require separate assumptions.

## Local session coverage

The 72-hour window at the request ran from 2026-12-14 23:52 to 2026-12-17 23:52 Chicago time, left endpoint included. [sessions.py](sessions.py) screened all 697 locally available rollout files by message timestamp, including threads opened earlier. There were 367 plain and 300 compressed active files, plus 30 compressed archive files. Reconciliation with the local thread-history database found the same 69 active conversation IDs, with no database-only IDs. [coverage.json](coverage.json) gives the counts per source.

The screen covered 221,954 event records and retained 5,802 distinct user and assistant texts after whitespace normalization. The broad seven filter matched 1,490 texts, with matches first credited to 54 thread IDs. That filter includes version strings, dates, item numbers, and user-provided context. It measures retrieval volume. It cannot estimate the prevalence or statistical significance of seven. I inspected mathematical passages and subsequent corrections in the relevant threads. This was a text screen, with no OCR of historical images, no private reasoning analysis, and no claim about unavailable remote sessions. Times below are UTC. The linked sessions are provenance for reported results. Only calculations explicitly described as replayed here were rechecked in this study.

## An exact transfer

![The seven-point orbit](seven.svg)

The [seven-tick repair thread](codex://threads/01a26755-3b88-7052-9831-51a316a56b57) on Dec 17 at 10:43 uses the update
`(a,b,c) ↦ (b,c,a XOR b)`. Starting at 001 gives

    1 → 2 → 5 → 3 → 7 → 6 → 4 → 1.

Map bits of weights 1, 2 and 4 linearly to masks 5, 24 and 195. The orbit becomes

    5 → 24 → 198 → 29 → 222 → 219 → 195 → 5.

Each mask has even weight. Their span is a binary three-space. Across its seven nonzero points a nonzero linear question fires four times, and two independent ones fire together twice. Three independent ones fire together once. In parity arithmetic this erases the first and second moments and preserves the determinant in the third. The order of traversal is dispensable.

This is exactly the full third-moment difference of circuits **111 and 119** of [library.json](library.json) in centered coordinates. It changes 14 distinct triples including {0,1,3}. [seven.py](seven.py) checks the orbit and the tensor equality. [Digits.lean](Digits.lean) checks the packed equality against both literal circuits. These seven points describe the change of cubic moments. They need not be the symmetric difference of the truth tables.

**Sharpness.** Project a putative change onto three coordinates with changed cubic. The 111 cell must have odd multiplicity. Zero pair moments force the three weight-two cells odd, and zero first moments force all three singleton cells odd. At least seven points are necessary. Requiring unchanged mass also forces the 000 cell odd. Adding the origin to this orbit attains eight. [Seven.lean](Seven.lean) checks the parity implications, the two count bounds and an attaining cloud. This explains a recurrence that survives a change of representation.

## Cross-checks and counterfactuals

| Session and UTC date | What gives seven | What changes it |
|---|---|---|
| [Population](codex://threads/01a26cea-c1bf-74f0-aa1f-66031af16abf), Dec 17 09:57 and 17:19 | Seven nonzero axes of a totally isotropic binary three-space | The lifted operator depends on the sign convention. Binary cancellation alone leaves that choice open. |
| [Comparison geometry](codex://threads/01a267da-5bd6-7c51-bf2e-f64102058b6e), Dec 17 07:11 and [rank-three profiles](codex://threads/01a2677b-b45f-7851-b9ee-fe721d2c3d28), 11:28 | Seven nonzero profiles, seven lines of triples {u,v,u+v} and 21 pointed lines | Four binary dimensions give 15 nonzero profiles. The seven concrete lines are in [seven.json](seven.json). |
| [Locate the Obelisk algorithm](codex://threads/01a26fb9-0fad-7540-814b-591a829b5ce7), Dec 18 02:03, 02:33 and 03:37 | On a fixed triple one witness pins a single activation bit, leaving seven free. The complete template gives dimension 7N. | With eight independent fair activation bits the survival probability per triple is **1/2**. The probability 7/8 assumes exactly one uniformly selected forbidden pattern. |
| [Boolean DAGs](codex://threads/01a2847e-4bd6-7a20-bce1-170c1d8df63d) and this study | Eight variables require seven ANDs for degree eight. Even vertex parity independently leaves seven bits. | The degree argument gives n−1. The parity repair also gives n−1 when every even vector occurs. These price different operations. |
| [Noisy observations](codex://threads/01a26848-2f9d-7b00-b62b-1bb136fe2c57), Dec 17 11:36 | Eight hidden states times eight histories with at most one error give 64, half of 128 possible seven-read histories | The reported parity advantage returns at eight reads. This is a depth-specific equality. |
| [Eight roles](codex://threads/01a26830-0c95-7083-b295-4e96d401fdb0), Dec 17 07:15 | Seven transpositions on a connected tree generate every permutation on eight roles | Each transposition reduces component count by at most one. The count generalizes to n−1 without binary coordinates. |
| [Recording geometry](codex://threads/01a26769-2d38-7460-b812-8301d3c1b20f), Dec 17 12:42 | The model gives a relative cost √(2π/φ−1). At φ = π/4 this is √7. | At π/6 it is √11. The dynamics must supply the angle and the metric. An eight-element set alone supplies neither. |
| [Completion queries](codex://threads/01a28369-7fa2-7673-a307-bbffa6f6d34b), Dec 17 10:03 | The named menu needs seven | The enlarged menu contains 420 six-query bases. |
| [Register writes](codex://threads/01a266ca-f048-7343-bc42-1cba1c37cadf), Dec 17 12:03 and 14:56 | A fixed seven-write sequence restores scratch | The same thread reports a different read point allowing two comparisons and one write. |
| [Seven letters](codex://threads/01a2673d-bbc7-7640-b742-a53d189e8783), Dec 17 02:50 | 36⁶ < 2³⁴−36 < 36⁷ | Alphabet size determines this rounding threshold. |
| [Seven modes](codex://threads/01a26b9b-c271-7340-81c4-9c7d6d50e380), Dec 17 07:17 | The six-mode argument relies on how charge conjugation acts on parity sectors | Odd mode count exchanges sectors. A failure of the proof technique leaves the inequality undecided by that argument. |

The transferable statement is a moment identity. On all nonzero vectors of a binary r-space, summing any positive-degree monomial of degree below r gives zero modulo two, by counting free coordinates. The first possible nonzero order is r. At order three there are seven nonzero vectors. The [circuit study](REPORT.md) tests the resulting cubic information against the actual SAT tensor.
