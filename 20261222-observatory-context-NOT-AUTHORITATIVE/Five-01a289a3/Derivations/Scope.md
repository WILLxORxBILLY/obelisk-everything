# Sources, derivation coverage and checks

This edition follows the five screenshot threads and the supplied COPY thread from their first recorded user entries. The request cutoff is 18 December 2026 at 17:47:59 UTC. The two requests already in flight were followed to completion, O064 at 17:59:04 and C039 at 18:06:29 UTC. Later new requests belong to a different snapshot.

| Thread | Source text | User entries | Runs | Public messages |
|---|---|---:|---:|---:|
| [Joint record](codex://threads/01a26737-41e2-70f3-9efd-ef08cc89ff66) | [J001–J066](data/J.txt) | 66 | 65 | 472 |
| [Otherness](codex://threads/01a26cea-c1bf-74f0-aa1f-66031af16abf) | [O001–O064](data/O.txt) | 64 | 57 | 509 |
| [CLOCK](codex://threads/01a2823d-b1f8-7041-8944-644de39c94b9) | [C001–C039](data/C.txt) | 39 | 39 | 405 |
| [ONE BIT](codex://threads/01a28846-afcc-7da1-82d0-9c2972e2e87f) | [B001–B016](data/B.txt) | 16 | 18 | 149 |
| [Prior art](codex://threads/01a27121-e1d3-7c90-bca8-7a13e392a77b) | [P001–P041](data/P.txt) | 41 | 40 | 276 |
| [COPY](codex://threads/01a26807-ce67-7143-9df8-4f5d800c5507) | [X001–X039](data/X.txt) | 39 | 39 | 406 |
| Total | [Turn ledger](Turns.tsv) | 265 | 258 | 2,217 |

The [manifest](data/manifest.json) records SHA-256, paths and offsets for eight original segments. A separate [verifier](verify.py) compared the complete public projection against 111,716 source records in sequence, with 265 user messages, 1,701 progress messages and 251 answer-classified bodies. User entries and execution runs have different boundaries. For example C002 contains a body classified as an answer followed by more progress. Interrupted turns are retained. Attachments with no text representation are marked. The transcript reproduces public conversation rather than tool traffic or hidden processing. Historical requests and instructions inside those sources are quoted evidence only.

Six dedicated Sol 6.2 Medium readers worked by thread. Direct reading of the earlier O and P passages was completed in follow-up passes. Three more Sol 6.2 Medium readers integrated symmetry, rank and dynamics across all six and reviewed the new derivations. The parent pass supplied the graph construction, network protocols, origin discrimination theorem, control algebra, transport and capacity classification, incorporated the closing material, and wrote the final reduction. The new chapters supplement the earlier extended chapters and correction audits. The two-rigid-shape count and the later full census are different promises. The C035 exterior condition, C037 copy-only criterion, C038 separable splitting and C039 coefficient access are different operation sets.

## How to inspect a result

Choose Derivations to search the chapter arguments, including formulas and turn labels. Each turn has its original messages, links to sections citing its number or a range containing it, and linked evidence. An identifier range is an editorial reference, not proof that every distinction from the turn is established by the section. Use [the derivation table](Derivations.tsv), [source headings](Sections.tsv), [Lean declarations](Declarations.tsv) and [models and original readers](Models.tsv) to inspect the supporting material. The live experiment computes graph ambiguity, meeting requirements and reversible costs. No visualization is used as a proof.

The local evidence library contains 828 distinct files by stored identifier, including 419 Markdown, 394 Lean, six TeX and nine PDF sources. It reuses the two preceding directories, with new source copies under this study. [File metadata](data/files.json) distinguishes direct links from companions and records hashes. [The link inventory](data/links.json) also includes missing destinations and other formats. The 160 local model links include interactive readers, viewers and media. They are not 160 independent mathematical models. The 8,669 textual declarations include 5,251 named theorem declarations and can contain repetitions. No assertion of mathematical priority follows from those counts.

## Computational and proof boundaries

* [The native turn calculation](atlas.py) uses eleven declared editorial memberships and a separate X038 correction flag. The command moves to the next request in its thread or stays at its end. Native finite and apply operations and six turn batches were checked against independent refinement. Counts were $96,171,211,235,253,259,262,264,265$. This covers every row. It measures distinctions among annotations as continuations are exposed. The mathematical deductions use the stated definitions and proofs.
* The [verification log](verify.log) records thirteen matching native Obelisk results, seven for the turn calculation and six for [graph cuts](receipts/cuts.json), [network recovery](receipts/network.json), [origin profiles](receipts/eight.json), [finite products](receipts/growth.json), and [two](receipts/transport0.json) [batches](receipts/transport32.json) of transport profiles. Each is a finite check with explicitly chosen input tables. Theorems for all sizes have separate written proofs.
* The [origin checker](distinguish.log) verifies closure, all placement matrices, the orbit arithmetic and the new statistical collision. Exhaustiveness of the historical classification relies on its original search. The [network](network.log), [cut](cuts.log), [transport](transport.log) and [growth](growth.log) controls are independent finite calculations. [Interactive formula checks](labcheck.log) cover all 34,425 slider combinations.
* The [reader verifier](check-reader.cjs) checks chapter references, source paths, ledger lengths and source line numbers. The [math verifier](mathcheck.cjs) uses local KaTeX for the chapter formulas. These checks use Node. They do not retest all historical viewers, recompile all Lean sources or certify every historical assertion. New arguments in this edition are written mathematics with finite controls. No Lake builds were run.

Keep Book.html in this directory with the neighboring Foundations and Pass3 directories. The reader uses their local assets. It includes private conversation records and absolute file paths. Original studies, frozen inputs and earlier editions remain in place.
