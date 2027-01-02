# Evidence and scope

[Read the synthesis](Synthesis.md) · [Search the conversation](index.html) · [The Deletion Theorem](Deletion.md) · [New Lean source](Probe.lean) · [Axiom reports](Probe.log) · [Checksums](SHA256SUMS)

## The source edition

The snapshot ends at the user request for synthesis. The archived thread is 01a2673d-bbc7-7640-b742-a53d189e8783. The first 35,423 JSONL lines through that request contain 120,145,098 bytes with SHA-256 1ff18f524ec26a1c180f383360f6a147cadfd7068fd2b80b2cd6388bc3ecfa53. An append after the cutoff is irrelevant to the digest.

[The record](record.json) contains every conversational text message in that prefix, in order, with timestamps, source lines, turn identifiers and individual UTF-8 SHA-256 digests. T01–T78 count user messages, including follow-ups arriving during work. They need not correspond one-to-one to backend task IDs. T03, T04, T06, T08, T52, T77 and T78 have no separate final answer in this snapshot. No synthetic answers were inserted.

| Public text | Messages | Whitespace-delimited tokens |
|---|---:|---:|
| User requests and supplied reports | 78 | 4,757 |
| Assistant progress | 491 | 22,810 |
| Assistant final answers | 71 | 42,759 |
| Total | 640 | 70,326 |

The words include formulas, links and original markup. Ten automatically inserted environment or machine-instruction messages were excluded. System, developer, internal agent traffic, telemetry, tool records and private reasoning are outside the conversational edition. Attached files are distinct from the words typed in chat. The snapshot preserves references to them. The reader shows historical text exactly as recorded, including obsolete conclusions and original link syntax. It must be kept local because it contains personal paths and the full thread.

The full text was extracted, indexed and hashed programmatically. The synthesis draws on the turn-by-turn review, selected detailed readings, linked research artifacts and fresh calculations. This does not claim a second proof audit of every historical assertion. [The concordance](concordance.json) indexes every case-folded whitespace token to its messages. [The source map](sources.json) contains 378 distinct existing local paths cited in the thread in the selected document, code, diagram and data formats. Their bytes were hashed and document headings extracted where applicable. This is a file inventory, not 378 independently verified proofs. Zips, directories, URLs and tools are outside that count. No external material is loaded by the reader. Links to separate studies depend on their original files.

## Verification layers

The essay separates the original mathematical model from any suggested interpretation as a physical law. It treats earlier results as this session's research record. The correction to persistent equivalence at T15 governs the entire synthesis. The additional argument in the Two Closures Theorem builds on the existing sharp-memory proof. The new Deletion Theorem is a written corollary of the previous finite-gap result and inherits its unformalized dependencies.

* [Parent checks](parent.log) verify the 371 files in the parent manifest. Replaying [independent elimination](independent.py.log) and [commutator propagation](closurecheck.py.log) gives the original forms and an identical elimination ledger. [The three maximal assignments](minors.json) use the phase convention of the parent proof. Their labels are in variable order, retaining +I for deleted columns.
* [The 36 new Lean declarations](Probe.lean) include the exact future-profile recovery theorem, a collision and repair on two bits, concrete support tests, the 24 attainment rows, disjointness and counting. The imported recovery theorem is reported separately. All axiom reports stay within the three standard axioms. The existence of the operator decomposition, exhaustiveness of the tables and analytic dimension lower bounds use written mathematics. No claim of a kernel proof of the full classification is made.
* [Native receipts](native.log) include the 20 ranks and the one-bit selector test, checked core digest 6947d12a45a37e5ba799773f8107f31e9ede8d6ce758790cf4d792cf255f198e. A four-representative test of the size-only diagnostic and the two supplied repair probes has digest aa6cc2b0eb92e113b50a15147f5a70e51eab22061b41b41df310e31dcfaf69b4. Its extension to all deletion masks uses the proof in the essay companion. The engines do not solve operator equations.
* [Reader tests](display.log) check the complete embedded text, all 78 selections, eight new comparison columns, and the finite deletion families. The cube is a binary expression space. Its Euclidean placement is only for display. The 25-variable panel uses the exact sets in the proof. The earlier rotatable physical examples can be opened from Explore.

## Replay

Use **bash replay.sh** in this directory for parent checks, finite calculations and the single-file Lean run. Use **bash engines.sh** for the read-only Obelisk queries and native engines. The optional archival regeneration commands are **python3 read.py >coverage.log** and **python3 sources.py >sources.log**. Regeneration expects the local session file and the historical file paths. Use **python3 poster.py** to regenerate the incidence poster. Use **python3 assemble.py** and **node display.js >display.log** to compile and test the reader. Run **shasum -a 256 -c SHA256SUMS** to verify the supplied edition. Regenerated inventories may change if an external linked study changes later.
