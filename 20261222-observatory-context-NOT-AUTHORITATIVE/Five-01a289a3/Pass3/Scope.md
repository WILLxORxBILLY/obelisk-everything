# What was read and what was checked

This is the third local edition. It combines six new session audits, three cross-session integrations, the concluding reduction and five mathematical studies with the earlier extended chapters and proof supplements. The earlier chapters preserve the development, including claims that were later narrowed. Use the new audits and the last answers to place those claims. The [prior synthesis](../Foundations/Foundations.md) and [earlier evidence notes](../Foundations/Scope.md) remain intact.

## Turn coverage

The five sidebar sessions and the linked COPY session are fixed at user requests present by 18 December 2026, 16:09:04 UTC. Runs in progress on those requests were followed to their closing records, through 16:22:53 UTC for O061. This includes C035 and B016 as well as the completed resumptions of C034 and O060. Later new requests fall outside this snapshot. A request, an execution run and a final answer are different units.

| Thread and original | First through last | Requests | Runs | Public messages |
|---|---|---:|---:|---:|
| [Prove sharp joint-record memory law](codex://threads/01a26737-41e2-70f3-9efd-ef08cc89ff66) | [J001–J066](data/J.txt) | 66 | 65 | 472 |
| [Synthesize Obeliskal theory of otherness](codex://threads/01a26cea-c1bf-74f0-aa1f-66031af16abf) | [O001–O061](data/O.txt) | 61 | 54 | 469 |
| [CLOCK](codex://threads/01a2823d-b1f8-7041-8944-644de39c94b9) | [C001–C035](data/C.txt) | 35 | 35 | 356 |
| [ONE BIT](codex://threads/01a28846-afcc-7da1-82d0-9c2972e2e87f) | [B001–B016](data/B.txt) | 16 | 18 | 149 |
| [Compare Obelisk Proofs to Prior Art](codex://threads/01a27121-e1d3-7c90-bca8-7a13e392a77b) | [P001–P038](data/P.txt) | 38 | 37 | 256 |
| [COPY](codex://threads/01a26807-ce67-7143-9df8-4f5d800c5507) | [X001–X039](data/X.txt) | 39 | 39 | 406 |
| Total | [Turn ledger](Turns.tsv) | 255 | 248 | 2,108 |

The [manifest](data/manifest.json) identifies eight log segments by path, prefix length and SHA-256. [Verification](verify.py) re-read 105,084 source records and reconstructed the public sequence of 255 requests, 1,612 progress messages and 241 answer bodies. It compared the messages in order, including role, turn, text, timestamp and source ordinal. Attachments without text are marked. Raw logs also contain internal records and tool traffic, which are outside the public conversation reproduced here. Historical instructions were evidence of what was asked in the corresponding thread.

A dedicated Sol 6.2 Medium reader worked on each session. Three more Sol 6.2 Medium agents then integrated time, access and physical realization across all six. The parent pass incorporated the closing continuations and developed the new constructions. Full-text capture and comparison cover every public message in scope. The sequence check measures transcription coverage. The mathematical readings and source checks have varying depth, with no claim of independent proof verification of every statement.

## What Obelisk computed

The [turn calculation](atlas.py) uses eleven editorial themes and preserves the separate X038 correction flag. A step moves to the next request in the same thread and holds at the end. Profiles are split by the profiles reachable one step later, repeatedly until stable. The successive numbers of classes were
$$
 88,\ 160,\ 200,\ 224,\ 243,\ 249,\ 252,\ 254,\ 255.
$$
The native finite and apply operations compiled the stable partition and applied the transition to every row. Six batches checked a repair on every row's initial fibre. Minimal distinguishing depths come from the independent refinement loop. Each row carries its own witness when needed, receipt and step. This exercise measures how much those annotations conceal about subsequent conversation. It does not turn thematic similarity into a mathematical equivalence. The counts are retrospective and sensitive to the last recorded turns.

[Verification log](verify.log) contains eleven exact native replays with matching results. Seven concern the ledger. Four concern [origin repair](receipts/origins.json), [two-step window memory](receipts/windows.json), [merged graphs](receipts/erasures.json) and [periodic observations](receipts/periods.json). The native engine was used directly from the read-only checkout. No Lake builds were run.

## Mathematical evidence

* [Origins](Origins.md) and [the three-seed reduction](Foundations.md) use explicit matrices, finite-field enumeration, group counting and constructed witnesses. The checker works on 256 vectors, verifies the change of coordinates, and tests the original permutations for rigidity. The large count follows by a basis count.
* [Connected erasure](Local.md), [sharp resource bounds](Sharp.md) and [the inverse](Inverse.md) combine written proofs on arbitrary carriers with explicit finite graphs. The finite runs check the constructions, including previous-column reconstruction on 3,605 sites. They cannot by themselves prove the infinite assertions.
* [Repeated answers](Fresh.md) includes a rational simulation and a proof for all finite horizons. The ONE BIT reader reran the B015 ratio and five-level flat-display certificate checks. One-round optimality and the horizon extension have different hypotheses. The new results have not been formalized in Lean.
* [File metadata](data/files.json) records 578 distinct sources, consisting of 322 Markdown, 242 Lean, six TeX and eight PDF files. All stored hashes were checked. This library reuses 535 earlier stored files and adds 43. [Declarations](Declarations.tsv) locates 6,200 textual declarations including 3,603 theorem declarations. [Sections](Sections.tsv) locates 3,642 headings. Declarations can repeat, and the index cannot establish compilation, independence or priority. The earlier missing B005 original and its recovery copies retain the qualification in the prior evidence notes.
* The [reader check](check-reader.cjs) validates chapter links, turn counts and indexed line references. The [formula check](mathcheck.cjs) typesets chapter math with the local KaTeX library. These are Node checks. They do not test a graphical browser or recompile the historical research projects.

Keep the book in this directory with the adjacent Foundations folder for its local scripts, fonts and linked sources. It contains private transcript text and local paths.
