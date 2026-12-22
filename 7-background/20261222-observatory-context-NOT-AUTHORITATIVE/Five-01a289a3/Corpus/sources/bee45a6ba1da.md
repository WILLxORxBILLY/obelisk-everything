# Reading record and computational scope

[Grand synthesis](Synthesis.md) · [Proof](Bridge.md) · [Interactive index](Atlas.html) · [Ledger](turns.tsv) · [Source prefixes](sources.json)

## Full-turn reading

The unit is a logged task start. Each dedicated reader read the user and assistant messages from the beginning, including follow-ups within turns, commentary, final answers, aborts and resumptions. The six threads contain 348 task boundaries, 391 user-role entries, 1,896 commentary entries and 338 final answers. The textual entries total 2,213,289 characters. User-role counts include environment and annotation wrappers. This session is one further record. Eight starts were explicitly aborted. T24 ends with partial commentary, and T25 is an empty abort. No answer was inferred from that gap. K64 and S01 are open at the snapshot.

| Thread | Tasks | User and assistant messages | Full study | Ordered rows |
|---|---:|---:|---|---|
| [Reversibility](codex://threads/01a281f5-850f-7e73-9c8f-3465066d166f) | 47 | 304 | [R](R.md) | [R.tsv](R.tsv) |
| [Distinction](codex://threads/01a26d94-688b-7700-8e5d-44e09b985e2b) | 50 | 321 | [D](D.md) | [D.tsv](D.tsv) |
| [Copy](codex://threads/01a26807-ce67-7143-9df8-4f5d800c5507) | 38 | 400 | [C](C.md) | [C.tsv](C.tsv) |
| [Comparison](codex://threads/01a2677b-b45f-7851-b9ee-fe721d2c3d28) | 64 | 528 | [K](K.md) | [K.tsv](K.tsv) |
| [Participation](codex://threads/01a26729-6475-7ff0-818c-8d816bf2cc13) | 58 | 453 | [P](P.md) | [P.tsv](P.tsv) |
| [Fewest types](codex://threads/01a267b6-5db1-7e20-b07c-ece0ee34678b) | 91 | 619 | [T](T.md) | [T.tsv](T.tsv) |
| [This request](codex://threads/01a28995-563e-72b1-8cc3-a2b02d242f50) | 1 | 11 | [Synthesis](Synthesis.md) | [S.tsv](S.tsv) |

Nine distinct Sol 6.2 medium agents participated. Three available worker slots meant two batches for the six readers. Each of three subsequent agents read all ledgers and six reports and produced a [foundations synthesis](Weave-foundations.md), [proof review](Weave-proof.md) or [quantum synthesis](Weave-quantum.md). The lead integrated those studies, checked source passages and code, ran the new computations, and corrected the proof review's two-step horizon and silent-pair arguments. The initial 347 historical rows plus S01 became 349 records when K64 arrived. The same K reader and all three synthesis reviewers read the addition. Snapshot cutoffs on December 18, 2026 were 14:51:40 UTC for K and 14:51:36 UTC for S. This response and later messages cannot be part of their own inputs.

Participation includes six starts in the first log and 52 in the continuation with the same thread ID. The readers also inspected the eight local pasted-text attachments in R01, R05, R08–10, T03, T50 and P03, and R07's inline image. The scope is the conversation. Tool traffic, private reasoning, referenced archives, linked papers, and delegated child threads are not additional conversation turns. Historical Lean checks, priority assessments and computational claims retain their reported scope. No historical fixture replay or Lake build was performed.

[Source indexes](source/) retain task IDs, message roles, line ranges and digests. The original logs remain in place. Temporary transcript copies were removed, including sensitive source material. [Provenance verification](provenance.py) rereads the pinned byte prefixes, checks SHA-256 and reconstitutes every turn digest without retaining raw message text. The original wording check additionally used the user messages at lines 428 and 440 of the [earlier exchange](codex://threads/01a267c5-5c63-7a83-9d43-d949105ef3ca) and 9, 260, 290, 304, 311 of its continuation.

## Exactly what the native runs establish

The readers supplied a main topic, one decisive premise, a verdict and a substantive change per task. These are human-readable interpretations. The labels describe the central move at that point, so a turn marked “refuted” may contain a substantial positive theorem. Label overlap alone never establishes logical identity or priority.

1. [The turn compiler](ledger.py) sorted starts by UTC and issued one native finite problem per row. For that topic's prefix, can the premise label recover the verdict? If two equal labels give different verdicts, the native program returns a collision. A target index inside each fibre supplies candidate binary repairs. Its width is the ceiling of the base-two logarithm of the largest number of distinct verdicts in a fibre. The native minimum is checked against this bound. These are retrospective coding costs. No prediction experiment is claimed.
2. A second pass supplied the actual next task in each thread as a named action, with a terminal self-loop. Topic, premise and verdict together give 145 current classes. After one, two and three successor refinements the counts are 324, 348 and 349. This describes these seven finite sequences. It would be a mistake to call those 349 independent theorems. [The native decoder](receipts/deltas.json) returned all 349 substantive changes by ID. K03 and P04 collide before refinement. Every transition was checked with native apply and an independent Python partition refinement. [Complete mapping](ledger.json)
3. [Six mathematical panels](panels.json) use small stated witnesses instead of editorial labels. The [finite receipt](receipts/six-threads.json) verifies the restricted decoding costs. [C25](receipts/C25.json) gives four balanced signs per individual matching, two for every pair and zero for all three on four rows. [T91](receipts/T91.json) counts 2, 1, 1, 0 live-status assignments under symmetry alone, with nonemptiness, with exclusivity and with both. These checks do not reprove how the historical models were generated.
4. The [mixed-policy proof](Bridge.md) has separate computational controls. [Fixed policies](fixed.py) and [the 32 native counts](receipts/four-command.json) give 24 internal sites with 64 admissible detector assignments and eight other sites with two, including the constants. The five-command tree, SAT, force graph and phase-fold calculations and their work-limit fallback are described in the proof. The [menu census](bridge.py) and [tree classification](trees.py) are independent finite Python calculations. The universal arguments are written proofs.

The saved set contains 28 native requests with 458 program steps. Each result was evaluated again with its expected hash. All but the force switch use the frozen core. The force graph and fold use the separate extended core. The wrappers check the binary hashes. The frozen executable SHA-256 starts with fbaa92b214b64287 and the extended one with 257b04c06e7812ac. No core file changed.

## Reproduction

From this folder, the following commands regenerate the calculations on this machine. The source check needs the original logs. The other computations use the retained indexes, reader tables, and local native packages. The browser test uses the installed Playwright and Chrome.

```sh
python3 provenance.py
python3 ledger.py
python3 panels.py
python3 bridge.py
python3 fixed.py
python3 force.py
python3 trees.py
python3 render.py
node test.cjs
```

The individual JSON files in [receipts](receipts/) contain the launcher, request including expected SHA-256 and result. The archive contains the studies and calculated evidence, without raw chat logs, executables or the external historical proof trees.
