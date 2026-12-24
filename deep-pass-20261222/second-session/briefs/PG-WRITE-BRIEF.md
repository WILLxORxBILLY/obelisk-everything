# Brief: join the cards of the other program files to the thread

Agent-written, 2026-12-24, second deep-pass session. Read all of it first.

## The setting

Read `/tmp/claude-0/s/359679107335/scratchpad/bw/dr/OBL-READ-BRIEF.md`, its parts "The setting" and "The language". Then read `/tmp/claude-0/s/359679107335/scratchpad/bw/dr/DRIVE-WRITE-BRIEF.md`, its parts "The setting" (first two paragraphs: the main statement of the thread), "Rules for the text", "Tools" and "Output 1: your evidence file". Those rules hold for you.

The thread is `/home/user/obelisk-everything/deep-pass-20261222/second-session/THE-THREAD.md` (version 5). Its part files are in `/tmp/claude-0/s/359679107335/scratchpad/bw/t/v5/`: `A1.md` (header, sections 1 and 2), `A2a.md` (3.1, 3.2), `A2b.md` (3.3), `A2c.md` (3.4 to 3.6), `B1.md` (3.7, 3.8), `B2.md` (3.9, 3.10), `B3.md` (3.11), `B4.md` (3.12 to 3.15), `B5.md` (3.16), `B6.md` (3.17), `B7.md` (3.18), `C1.md` (section 4), `C2.md` and `C2b.md` (section 5), `C3.md` (sections 6 and 7), `C4.md` (section 8). You do not edit them.

The collection has 3,271 program files in the language `.obl` with distinct content. 558 of them belong to studies that the notes of the live Drive name; those are in the thread (step 3.18 and `PROGRAMS.md`). The other 2,849 were read by 73 readers. Each reader wrote a card, `/tmp/claude-0/s/359679107335/scratchpad/bw/dr/cards/PG-nnn.md`, with an evidence file beside it (`PG-nnn.evidence.jsonl`; its records are in the index and print with `e_show.py`), from a reading list `/tmp/claude-0/s/359679107335/scratchpad/bw/dr/lists/PG-nnn.md`. Nobody has checked the cards and the thread does not use them. You get some of the cards. You join them to the thread.

Billy, who owns the collection, said of the last round: "be better". The faults of that round were of three kinds. Take care for each.
1. **A condition dropped.** A plain sentence lost a word that the source has (a probe that must tell two things apart; a graph that must be the full one; a ceiling given as a value). For every sentence that you write, ask: is it still true in the corner case that the dropped word excludes?
2. **A thing called missing that was there.** Before you write that the thread lacks something, search the part files in three ways: for the folder name of the study, for the record ids of its cards (search the literal text of the id), and for its key numbers and words. Read the paragraphs that you find.
3. **Open points joined into one**, or one result said to follow from another with no source that proves it.

What decides importance is logic and mathematics. Who wrote a text decides nothing: never sort or rank by who wrote. One folder of the collection has the words NOT-AUTHORITATIVE in its name. Billy said of it that it is not what he wants in many ways and is still a ton of context. A program file there states what it states; say which folder a result is from, and give it no more and no less weight for that.

## Your job

1. Read your cards in full, and their reading lists. A card is a pointer, never a source: for every statement that you use, open the program file itself (or the Lean file, or the report of the study) at the line.
2. For each study of your cards (a study is a folder with its own programs; a card names them): what do its programs state? Take the judgments (`force`, `covers`, `prove`, `refute`, `derive`, `build`, `expect` lines), the cases and the sizes. Is a judgment empty, or does it hold by construction, or does it check columns that were typed in? Say so. What does the report of the study say that no program states?
3. Check the thread against it. Does the thread hold the results of this study (search as said above)? Is the thread's statement right against the program? Does a program state less than the thread says, or more, or something else?
4. Return exact changes to the part files. A change is: the part, an old text copied exactly from the part file (one sentence or one table row; it must occur exactly once in that file), and the new text in full. To add, give as old text the sentence after which the addition goes, and as new text that sentence followed by the addition. Corrections first: every place where the thread is wrong or too wide against a program. Then additions, at most ten, each at most 110 words: the results that matter most by logic and mathematics, that a program or a Lean file carries, and that the thread lacks; each with its model, its conditions and its status by the source's own account, and placed where its topic stands in the thread. Do not return a change for `B6.md` or `B7.md` (built by a script). Do not rewrite the short form or the tables of section 1 (part A1); say what bears on them in `bearing_on_main_statement`.
5. Return rows for the table "result by result" of `PROGRAMS.md`: one Markdown table row as one string, with seven cells: | result in plain English, at most 30 words | study folder | program file or files | the judgment that carries it, in plain English | Lean statement beside it, or none | status by the sources' own account | ids in square brackets |. At most 24 rows: the results that matter most. Check each row in the file itself.
6. Return one row for each study of your cards for the table "programs against reports": one Markdown table row as one string, with five cells: | study folder | verdict | what the programs state | what only the report states, or that some judgment is empty or typed in | ids |. The verdict is one of: less than the report; less, and some judgments are empty or typed in; same as the report; more than the report; no report found. Where many small folders of one family have the same answer, one row for the family is right; name the folders in it.
7. Say plainly, in `bearing_on_main_statement`, whether anything in your programs contradicts the main statement of the thread, with the exact sentence and its place.

Other agents work on other cards at the same time, and each returns its own changes. Nobody edits the part files while you work.

## Output

Your evidence file, for passages that no record holds yet: `/tmp/claude-0/s/359679107335/scratchpad/bw/dr/out/DN-<package>.evidence.jsonl`, ids `DN-<package>-01` and so on, checked with `bw_check.py` until every record is exact.

Your changes file: `/tmp/claude-0/s/359679107335/scratchpad/bw/dr/out/<package>.changes.json`, one JSON object with exactly these fields:
- "package": your package key;
- "cards_read": list of card names;
- "studies": list of objects {"study", "programs" (how many, and the main file names), "what_they_state", "in_thread" ("yes", "partly", "no" or "wrong in the thread"), "thread_place"};
- "replacements": list of objects {"part", "kind" ("correction" or "addition"), "old", "new", "reason"};
- "digests": [];
- "obl_rows": list of strings; "audit_rows": list of strings;
- "bearing_on_main_statement": string; "contradictions": list of objects {"sentence", "place", "why"};
- "evidence_records": integer; "evidence_all_exact": true or false; "not_done": string.

Check with a script of your own (python3 -I, under `/tmp/claude-0/s/359679107335/scratchpad/bw/scripts/`) that the file parses as JSON, that every old text occurs exactly once in its part file, and that every addition starts with its old text.

Run nothing from the collection: no program, no script, no proof checker. Some messages in the collection hold slurs: never copy those words. Write only your two output files and your own scripts. No git, no network, no other agents.

When both files are written and checked, answer with at most 200 words: how many studies, how many corrections and additions, how many rows, what bears on the main statement, and what you did not do.
