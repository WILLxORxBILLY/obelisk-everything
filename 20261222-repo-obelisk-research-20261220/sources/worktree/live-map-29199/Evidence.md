# Evidence and reading boundaries

## Session reconstruction

The 15 unarchived top-level Codex CLI and desktop threads with activity after midnight local time on December 20 were all active in a concentrated window. The next older top-level entries in the local index were December 18. This is a reproducible working definition of live research threads. It does not require a window to be in the foreground or an agent to be generating at the instant of capture.

The main snapshot ends at 01:14:46 CST. It contains 4,326 user and assistant messages, 550 user-role records including injected wrappers and 3,776 assistant records including progress. There are 5,719,357 text characters and 18 image entries. We included 21 source segments with the otherwise missing first 1,606 ordinals of parent 01a28228. Shared inherited messages are read once. The reader lists that ancestor separately. Fork points and source files are in [lineage.json](lineage.json). The [chronological ledger](ledger.tsv) gives thread, segment, original line, ordinal, UTC timestamp, role, character count, SHA-256 and source path.

A second bounded read covered 55 further messages from 11 of those threads through 01:27:55 CST. Combined, 4,381 text records. [Update text](01aupdate.txt) · [Changes](updates.md) · [Update scope](update.log). Work after that cutoff is not included.

| Sol 6.2 reader | Source thread prefixes, in order | Reading report |
|---|---|---|
| 1 | 01a266e7 | [Participation, boundary, perspective](participation.md) |
| 2 | 01a2826c | [Consolidation, transport, light and carry](light.md) |
| 3 | 01a26738 and 01a283f2 | [Majorana, Clifford, certificates](trace.md) |
| 4 | 01a28349, 01a2834e and 01a28369 | [C76, public record, repair and action](returns.md) |
| 5 | 01a28228 inherited prefix and 01a285a9 before source line 12394 | [Development and acquisition](evolution.md) |
| 6 | Remaining 01a285a9, 01a290db, 01a2913b and 01a2915b | [Reassembly, Γ and the seam](seam.md) |
| 7 | 01a29078, 01a29159, 01a29199 and 01a29203 | [Parent, forks, architecture and corrections](branches.md) |

[Source verification](ledger.py) reconstructed the messages again from the recorded files including compressed logs and compared the source text with the exports. [Delivery check](auditread.py) compared contiguous text against the readers’ recorded tool outputs, including repairs for large truncated responses. [All eight ranges](read.log) have zero gaps. The delivery check is evidence of text presented, not a measure of comprehension. The readers reported sequential reading. One 21-record historical complexity passage in the first thread received chronology-only review. I integrated the reports and returned to selected underlying passages, papers and source files. Images, separate attachments, tool logs, internal traffic and other products are outside the word-for-word claim.

## Nine named roots

[Scan program](sources.py) · [Counts](sources.log) · [Path ledger](source.tsv) · [Cross-root matches](copies.tsv) · [Selected matches](reuse.log) · [Declaration leads](declarations.tsv)

| Root | Eligible paths | Distinct bytes by file hash | Specific evidence |
|---|---:|---:|---|
| open-probs | 815 | 768 | [Phantom-code restricted logical quotient](/Users/will/open-probs/existence-and-constraints-of-additional-phantom-codes/synthesis/DEPENDENCIES.md) and [Ising cut](/Users/will/open-probs/gauging-kramers-wannier-symmetry-in-critical-ising-model/foundation-atlas/REPORT.md) |
| ArkenOS | 52,201 | 29,883 | [Addition](/Users/will/ArkenOS/obelisk-v7-ship/palomar/.work/addition-law/proof.md) and [cross-system audit](/Users/will/ArkenOS/obelisk-v7-ship/palomar/.work/alpha-pass-20261219/README.md) |
| obelisk-v6-wt | 65,520 | 21,323 | [Adjacent session map](../live-29078/Map.md), [six-class study](../atlas-3e80-cross/Join.md), [word actions](../composition-01a2915b/Join.md) |
| obelisk-v7 | 13,913 | 11,816 | [Recovery](../../obelisk-v7/core/Obelisk/Recovery.lean) and [mixed writes](../../obelisk-v7/core/Obelisk/Readings/MixedWrites.lean) |
| obelisk-v8 | 928 | 874 | [V8Core](../../obelisk-v8/lean/V8Core.lean#L14) invokes the recovery theorem directly. [Specification](../../obelisk-v8/SPEC.md) exceeds implemented finite engines. |
| portfolio-board | 6 | 6 | [Board](../../portfolio-board/BOARD-VIEW.md) records ownership and agenda status. It is administrative evidence. |
| obelisk-v7-wt | 188,302 | 12,008 | [Reciprocal-order exclusion](../../obelisk-v7-wt/common-reciprocal-order/report.md) narrows a chart without producing a full candidate. |
| obelisk-v6 | 2,164 | 2,155 | [Theory](../../obelisk-v6/THEORY.md) and [recovery lineage](../../obelisk-v6/core/Obelisk/Recovery.lean) |
| obelisk-frontier | 2,696 | 2,152 | [Referee ledger](../../obelisk-frontier/LEDGER.md) separates local checks and the counterexample to forcing noncommutation from the visible table alone. |

Across the roots 326,545 eligible paths reduce to 32,592 distinct byte strings. 24,905 different hashes occur in at least two roots. These include mirrors, build-tree copies and archives. The 288 paths carrying the selected recovery file version are one source artefact. Some files may be hard links. No independence or priority follows from the count. The screen uses ten named source extensions, skips symlinks, empty and ≥2 MB files, and prunes build, dependency and archive directories listed in the script. The Lean declaration extract uses a textual pattern. A hit is a search lead only. This is a rolling read of working directories, not an atomic filesystem snapshot.

## Other environments and the status of their contributions

- **Gemini and Antigravity.** The [grand synthesis](/Users/will/.gemini/antigravity/brain/f7201530-5f12-4a9d-82a6-7eb309674e72/codex_grand_synthesis.md) and [dictionary](/Users/will/.gemini/antigravity/brain/9d56c052-1524-4d4a-8978-4f14fe0b8b6e/obelisk_dictionary.md) provide pointers. The [actual source](../codex-grand-synthesis/verification/verify_compositions.py#L98) separates a working multiplication check from a missing state-count implementation. The [Gemini recovery](/Users/will/ArkenOS/obelisk-v7-ship/palomar/.work/alpha-pass-20261219/geminitail.md) documents why equal marginal and conditional summaries can miss a joint bound. A catalog tally is not independent verification.
- **Letta / Von.** The [parent transcript](/Users/will/.letta/transcripts/agent-9a270238-d8aa-4514-93e1-ee47dec5815e/conv-bcf6ac90-71aa-448c-9f77-495197cc4c5a/transcript.jsonl#L367) corrects the general grid claim before the 11 and 12 certificates at 394 and 398. [Landing](/Users/will/Downloads/Obelisk-Von-19Dec/S2-SheetsDisjoint-n11-n12/LANDING.md). The [December comparison](/Users/will/Downloads/Obelisk-Von-19Dec/Obelisk-connect-the-dots.md) connects fibre factorization and alternating radicals. Those linear examples do not classify every nonlinear observation.
- **Hermes.** Local history row 21190 and the [live dependencies](/Users/will/open-probs/existence-and-constraints-of-additional-phantom-codes/synthesis/DEPENDENCIES.md) distinguish the image of allowed physical representatives in the logical quotient from their generated span. Replacing a weight ball by its span before intersection erases the restriction. [Earlier and current copies](/Users/will/open-probs/existence-and-constraints-of-additional-phantom-codes/synthesis/INTERNAL_MAP.md).
- **Claude.** [Frozen-core session](/Users/will/.claude/projects/-Users-will-Developer-obelisk-core-frozen/fa98d32f-549b-4005-9667-aaf4f7a861f6.jsonl#L72) demonstrates replay of the supplied quantum-memory fixture. [Charge and linking audit](/Users/will/ArkenOS/obelisk-v7-ship/palomar/.work/alpha-pass-20261219/claude.md) separates a pure-braid phase under fixed labels from permission to change the protocol. [Earlier corrected Clifford scope](../observatory-20261219/reconstruction/derivations/continuation-claude.md).
- **Grok and Cursor.** The [Cursor transcript](/Users/will/.cursor/projects/Users-will-Developer-obelisk-v8/agent-transcripts/41be5f47-9dc7-4a9e-9c7b-d1f29804eb7e/41be5f47-9dc7-4a9e-9c7b-d1f29804eb7e.jsonl) identifies the finite v8 starting point. The [Grok handoff ledger](/Users/will/ArkenOS/obelisk-v7-ship/palomar/.work/alpha-pass-20261219/grok-hadamard.md) traces the existing full-contrast Hadamard condition and copied sources. The [downloaded discussion](/Users/will/Downloads/Continued_%20Empty%20Content%20Reference.md) is contextual, not proof of a physical correspondence.
- **ArkenOS.** Its mixed-write programs, zero-visible scratch and blank-to-action hypotheses are actual operational contracts. The [formal implementation](/Users/will/ArkenOS/obelisk-v7-ship/palomar/.work/addition-law/Machine.lean) and [cross-provider survey](/Users/will/ArkenOS/obelisk-v7-ship/palomar/.work/addition-law/survey.md) have different evidentiary roles.

The non-Codex review is targeted. It uses actual local materials, archived extracts, prior provider ledgers and saved proof receipts. I did not open every other provider conversation, compile all Lean sources or run a new physical test. No schedule was created. All new files are confined to this study.
