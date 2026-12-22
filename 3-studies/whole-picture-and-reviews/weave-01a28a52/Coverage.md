# What was read and what was checked

The sidebar section named sealed fixes the order and identities of the 23 rows, including the unnumbered wave discussion S09. [Index](index.json) also retains two title candidates S24–25 for disambiguation. Neither is counted as a screenshot row. The broader pass includes both where records exist. Fork ancestry was traced by the exclusive source ordinal and continuations were sorted by path. The five inherited prefixes contain 40,21,23,43 and 2 turn slots. S17’s repeated parent prefix in its continuation is counted once.

[Reader](Reader.html) · [Ordered public messages and source ordinals](ordered.json) · [First snapshot](sources.json) · [Per-turn native results](flow.json)

The latest source message in the ordered edition is 18 December 2026 at 18:12:25 UTC. It includes the completed PORTS answer, whose initial ledger was cut while T63 was underway. Its [completed account](../invariant-crosscheck/two_histories/Synthesis.md) distinguishes detecting a change from naming its producer. Within the screenshot the 1,065 turn appearances resolve to 999 distinct turn identifiers. There are 1,008 user messages, 5,787 progress messages and 978 other assistant messages. These are messages, not mutually exclusive turn counts. The ordered edition retains the event sequence, including steers. Textual placeholders remain for non-text material. Tool traces were counted or hashed where available, not reproduced as dialogue.

One GPT-6.2 Sol medium reader per sidebar row ran in batches of three. The ledgers report their own reading limits. Several readers reviewed excerpts within turns, notably S02, S04, S06, S09, S12, S13, S15, S18, S20 and S21. Every public text message was processed programmatically. Complete independent word-for-word human-style review is unverified. Historical instructions were treated as source material. Some mathematical notation in the condensed ledgers is lossy. Use the primary text for formulas. Three more Sol medium readers composed the ledgers across logic, physics and cost before the final synthesis.

## Session ledger

The last column counts turns containing two messages with equal coded descriptions followed by different next descriptions. It measures loss under the specific compression below. It is not a measure of contradictions or scientific novelty.

| Session and ledger | Turn appearances | Public messages | Turns with collisions |
|---|---:|---:|---:|
| [S01 · PORTS](S01.md) | 63 | 575 | 22 |
| [S02 · PAULI](S02.md) | 77 | 649 | 31 |
| [S03 · REVERSIBILITY](S03.md) | 54 | 360 | 5 |
| [S04 · governor (2)](S04.md) | 49 | 637 | 30 |
| [S05 · HISTORY (2)](S05.md) | 29 | 269 | 7 |
| [S06 · Find irreducible proof axioms](S06.md) | 56 | 452 | 21 |
| [S07 · QUANTUM MECH](S07.md) | 15 | 208 | 6 |
| [S08 · Review Obelisk v6 repository](S08.md) | 39 | 322 | 14 |
| [S09 · Compare wave function formulations](S09.md) | 50 | 330 | 10 |
| [S10 · DISTINCTION](S10.md) | 56 | 348 | 14 |
| [S11 · Survey frontier geometry with Obelisk](S11.md) | 6 | 75 | 1 |
| [S12 · COPY](S12.md) | 39 | 406 | 21 |
| [S13 · PARTICIPATION](S13.md) | 60 | 457 | 19 |
| [S14 · Find the fewest types needed (2)](S14.md) | 30 | 206 | 7 |
| [S15 · Prove sharp joint-record memory law](S15.md) | 65 | 472 | 9 |
| [S16 · HISTORY](S16.md) | 22 | 208 | 5 |
| [S17 · Prove sharp joint-record memory law (2)](S17.md) | 47 | 313 | 7 |
| [S18 · Map consciousness ontology](S18.md) | 62 | 403 | 15 |
| [S19 · Compare wave function formulations (2)](S19.md) | 8 | 58 | 1 |
| [S20 · Identify foundational obelisk theorems](S20.md) | 96 | 613 | 21 |
| [S21 · Write A Theorem](S21.md) | 84 | 497 | 19 |
| [S22 · Compare Obelisk Proofs to Prior Art](S22.md) | 40 | 276 | 6 |
| [S23 · ONE BIT](S23.md) | 18 | 149 | 6 |

## How the algorithm was applied

[flow.py](flow.py) runs the pinned original native Obelisk finite operation once per turn appearance. Within each turn, each record encodes role, the 22 vocabulary flags in [wide.py](wide.py), a correction flag and a verification flag. The target is the next coded message or an end marker. The sole action advances one message and stays at the last. Native collision checks identify insufficient descriptions and memory refinement tests repeated advancement. The endpoint marker is a coding choice. The successor relation describes the recorded path, not the counterfactual research process. [Profiles](profiles.json) and [receipts](receipts/) preserve inputs and results. The original binary SHA-256 is fbaa92b214b64287f363968dadb92041097522b5ee4179f8909808ba01279252. The [wrapper](native.py) was reused from the adjacent grand-synthesis-1218-b study. It checks the binary before use and reruns each request with its expected receipt.

The initial broader pass scanned 984 local rollout files, including 329 compressed files, under sessions and archived_sessions. There were 971 distinct recorded session IDs, one file lacking metadata, and 25 files without extracted turns. The 947 IDs with turn data yielded 5,766 session/turn pairs, including 482 aborted and 36 partial. [File hashes](files.jsonl) · [Turn codes](wide.jsonl) · [Results](results.json). No decoding errors were recorded. This is a local snapshot. Later changes are possible. The [tail update](delta.log) separately coded 179 messages in 48 changed or new files, including work on this study, with role as record and vocabulary as target. These counts overlap the updated sidebar edition and must not be summed.

[compile.py](compile.py) groups requests by the vocabulary mask, tests the latest seven distinct prior reply/status signatures in that group alongside the incoming one, and stores both the earlier matching signature and a native collision result. The answer field falls back to progress when absent. For that coarse screen 5,041 cases have a collision and 1,872 repeat an earlier signature. They can overlap. Since a group holds one fixed request mask its action-stable record has one state. This is a deliberately lossy baseline. Sharing a vocabulary cannot certify a theorem. Children can share parent turn IDs, so the wider pass keeps the session ID too. No individual agent was assigned per background archive thread.

The separate work scan covered 325,739 file paths under Developer/obelisk*, Codex worktree Obelisk folders and the governor work area. It kept Markdown, Lean, TeX, reStructuredText, Python, MJS, Swift, Rust and TSV files up to two million bytes, skipping symlinks and selected dependency and build directories. Further dependency exclusions left 308,558 paths with 33,407 distinct content hashes. [Counts](stats.log) · [Vocabulary screen](screen.tsv) · [Rules](works.py) · [Additional roots](other.py). This covers working copies, research and archive duplicates, including unfinished material. It is neither a finished-result count nor a proof audit. The synthesis directly uses selected studies linked in the chapters. Historical proof suites were not rebuilt. The wider scan does not establish that every remote branch, attachment, private log, PDF, image, browser session or external artifact was reviewed.

## Reproduce the mathematical checks

Run python3 cost.py, python3 close.py, python3 sharing.py and python3 masks.py in this directory. The primary receipts use the frozen standalone launcher. Run python3 lab.py and python3 reader.py to regenerate the local editions, then node test.cjs for a minimal DOM simulation. python3 verify.py checks receipt consistency and replays the mathematical requests. No Lean build is needed. The archive extraction scripts depend on the local logs, and rerunning them on a moving archive changes the snapshot.
