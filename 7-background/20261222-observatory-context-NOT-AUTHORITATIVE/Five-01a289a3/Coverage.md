# Source coverage and computation

The five screenshot titles match one sidebar group in the displayed order. The duplicate-titled Otherness fork belongs elsewhere. COPY is the exact thread supplied later. Neither the similarly titled joint-record duplicate nor an inferred predecessor of ONE BIT was substituted. P036's own five-session report is an event in the evidence and uses an earlier cutoff.

| Key | Source | User entries | Runs | Commentary | Answer bodies |
|---|---|---:|---:|---:|---:|
| J | [Prove sharp joint-record memory law](codex://threads/01a26737-41e2-70f3-9efd-ef08cc89ff66) | 64 | 62 | 327 | 61 |
| O | [Synthesize Obeliskal theory of otherness](codex://threads/01a26cea-c1bf-74f0-aa1f-66031af16abf) | 59 | 51 | 322 | 50 |
| C | [CLOCK](codex://threads/01a2823d-b1f8-7041-8944-644de39c94b9) | 33 | 32 | 255 | 31 |
| B | [ONE BIT](codex://threads/01a28846-afcc-7da1-82d0-9c2972e2e87f) | 13 | 14 | 92 | 12 |
| P | [Compare Obelisk Proofs to Prior Art](codex://threads/01a27121-e1d3-7c90-bca8-7a13e392a77b) | 36 | 34 | 171 | 35 |
| X | [COPY](codex://threads/01a26807-ce67-7143-9df8-4f5d800c5507) | 38 | 38 | 316 | 37 |
| Total at cutoff | Eight source segments | 243 | 231 | 1,483 | 226 |

**Boundary.** The common cutoff is 18 December 2026 at 14:53:43 UTC. COPY ended earlier. I also included the completions of all three turns then in flight, B013 at 15:00:45, C033 at 15:10:40 and O059 at 15:12:46 UTC. Those add 21 commentary and three answer bodies, bringing the visible total to 1,976 messages. Later newly initiated turns on the live threads are outside this fixed corpus. The reader marks these three continuations. Original timestamps, statuses and ordinal ranges in Ledger.tsv refer to the initial snapshot. Their conclusions include the addenda.

A row starts at every completed user message, including an in-flight follow-up, a tool tag, or a clarification reply. A run is a separate execution ID. Some runs have several user messages. Some messages span interrupted and resumed runs. At capture there were 223 completed, five interrupted and three open runs. The five interruptions were J014, X036, C025, C031 and B007. All three J files are preserved in file order, including J009–J013 before the return to an earlier ordinal and the aborted J014 before J015. Ordinals can repeat between these files. Use timestamps and run IDs as well.

[Manifest](manifest.json) lists file paths, checksums and the 95,312 underlying log records in the initial prefixes. [Verification](verification.json) includes the extended prefix hashes. [The check](verify.py) matched the stored completed user and agent message bodies against those prefixes, accounted for every run and checked each current native receipt. Raw tool outputs, internal context, referenced archives and every linked paper or proof were not independently reread as conversation turns. Nontext attachments are represented by markers, including B001's local image. The six dedicated readers covered the visible texts, including commentary, in batches. Three synthesis agents read across the studies, then revisited all six after COPY was added. All were Sol 6.2 Medium. The parent produced the combined argument and verification. The archive contains the visible text and local file paths. Treat it as private.

## How the algorithm was used

The [turn ledger](Ledger.tsv) has a question, premise, test, conclusion, theme labels and source pointers for each user entry. The judgments about prose are interpretive. The native binary receives finite tables. It has no prose-to-theorem operation.

[The compiler](compile.py) treats each entry as a state with an observable set of themes. Its command advances one entry within that transcript, staying put at the end. A native finite program computes the smallest reusable state partition and applies its compiled transition to all entries. Separate finite programs ask which future offsets distinguish each entry's eventual theme class from others with identical present themes. [Results](compile.log) give 145 current sets, then 230, 240 and 242 classes at depths one, two and three. No later refinement splits the last pair. The ledger indices are zero-based within each receipt. The offset selection is retrospective, made with the whole conversation available.

The remaining merger is X037 and X038. Because they are the last two rows and share the same tags, stopping forever at the last tag obscures a crucial retraction. I added the question of whether COPY had withdrawn the common-quadratic proposal as a new direction. The [revision check](receipts/revision.json) separates all 243 with this one extra bit. Reading a terminal marker could also split these positions, without preserving the substantive reason. This example diagnoses loss in the annotations. It is no evidence for 243 distinct mathematical theorems or a universal taxonomy.

The substantive tests are separate. Native comparison constructs the six-mask radical witness. Native finite checks the star repair, clique, six clock schedules, 30 lifts, phase quotients and COPY witness cube. Force graph and phase fold independently force the pinned triangle contradiction. Native SAT rules out binary hints for 48 triangles. [Verification log](verification.log) lists 16 requests replayed with expected hashes through the checksum-checking local launcher. The larger square enumeration and COPY calculations use separate algorithms and supplied data. No old fixtures or Lake builds ran. No formal certification of the new general results or external novelty review is claimed.
