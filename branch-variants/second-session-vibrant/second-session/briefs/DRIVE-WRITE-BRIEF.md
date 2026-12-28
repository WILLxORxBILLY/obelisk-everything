# Brief: fold one package of the live Drive into the thread

Agent-written, 2026-12-23, second deep-pass session. Read all of it first.

## The setting

Read `/tmp/claude-0/s/359679107335/scratchpad/bw/dr/OBL-READ-BRIEF.md`, its parts "The setting" and "The language". Then this.

The thread is `/home/user/obelisk-everything/deep-pass-20261222/second-session/THE-THREAD.md` (version 4). Its main statement: the record has one foundational statement (a distinction cannot be erased exactly when erasing it merges two admissible cases that a required encounter can tell apart); under a declared contract each result is exact; the contracts differ from part to part; the open point is whether the start forces its own contract (which questions, how the next act is selected, what lasts, with what weights, in one realization). Each result must be stated with its model and its conditions. Never write that one row follows from another unless the source proves it. Do not use "ladder" or "chain" for the tables of section 1.

Your package is one or more notes of the live Drive folder with their archives. A note is a reading, by a recovery session, of a set of studies of the collection: it names exact source files, gives its own independent replays of finite checks, and says what joins to the work of the night of 20 to 21 December. The notes are the newest texts of the record. They are not in the repository; the thread describes and quotes them. Reading copies are under `/tmp/claude-0/s/359679107335/scratchpad/drive-new-20261223b/` and `drive-new-20261223/` (the `files/` folders hold the notes; the `x/` folders hold the unpacked archives). The replay scripts in the archives are the recovery session's own; read them as text if you need to, and **run nothing**.

Readers have just read the `.obl` programs and the Lean files that your notes name: their cards are `/tmp/claude-0/s/359679107335/scratchpad/bw/dr/cards/OB-<package>-*.md`, with evidence files beside them. The reports of the same studies were read earlier: the study cards are in `/tmp/claude-0/s/359679107335/scratchpad/bw/st/cards/*.md` (Grep them for the folder name of a study).

## Your job

1. Read your note or notes in full. Read the cards of your package. Read the thread once in full, with care for section 1, section 4, step 3.11 and section 7.
2. **Take the note apart.** For each numbered part of the note: what result it states, in which model, under which conditions; which study and which file it comes from; what the recovery session replayed by itself and what it only reports; what limit the note itself states.
3. **Check the thread against it.** For each result: does the thread hold it (Grep the part files for the folder name of the study, for key words and for the numbers)? Is the thread's statement right against the note and against the source file? Open the source file at the line that matters.
4. **Return exact changes** to the part files in `/tmp/claude-0/s/359679107335/scratchpad/bw/t/v5/` (`A1.md` header and sections 1 and 2; `A2a.md` 3.1, 3.2; `A2b.md` 3.3; `A2c.md` 3.4 to 3.6; `B1.md` 3.7, 3.8; `B2.md` 3.9, 3.10; `B3.md` 3.11; `B4.md` 3.12 to 3.15; `B5.md` 3.16; `C1.md` section 4; `C2.md`, `C2b.md` section 5; `C3.md` sections 6 and 7; `C4.md` section 8). You do not edit them. A change is: the part, an old text copied exactly from the part file (one sentence or one table row; it must occur exactly once in the file), and the new text in full. To add, give as old text the sentence after which the addition goes, and as new text that sentence followed by the addition. Corrections first: every place where the thread is wrong or too wide against the note or its sources. Then additions: the results that matter most by logic and mathematics and that the thread lacks, at most sixteen for a package, each one to three sentences, at most 80 words, with its model and conditions. When the recovery session replayed a count by itself, say so in a few words ("replayed by the recovery session, by its account").
5. **Write a digest of each note** for a new step of the thread, "3.17 The notes of the live Drive, one by one": at most 190 words for a note. Its date and time (the Drive time is in your task). What it selects: which studies, how many source files of which kinds. Its results in the order of the note, each in a few words. What it replayed by itself. The limits that it states. One sentence on what it changes for the open point of section 1, or that it changes nothing. Ids in square brackets.
6. **Write rows for a table "where each result is written in .obl"**: one row for each result of your package that has a program: the result in plain English (at most 30 words); the study folder; the program file or files; the judgment that carries it, in plain English; the Lean statement beside it, if any; the status by the sources' own account; ids. Use the readers' cards and check each row in the program file itself.
7. Say plainly, in `bearing_on_main_statement`, whether anything in your notes or programs contradicts the main statement of the thread, with the exact sentence and its place.

## Rules for the text

- Plain English. Short sentences, one idea each. Active voice. Explain a technical word in a few plain words the first time.
- Never sort, rank or group anything by who wrote it.
- A status ("proved", "kernel-checked", "written", "replayed", "reported") is the source's own. Nobody here rebuilt a proof or ran a program.
- **Citations.** Every statement about the record ends with one or more ids in square brackets. Every id must print with `python3 -I /tmp/claude-0/s/359679107335/scratchpad/tools/e_show.py ID`, or be in an evidence file of the readers of your package, or in your own evidence file.
- **Quotes.** Double quote marks are only for exact words of a record. A quote must be word for word inside the stored quote of an id that stands on the same line, right after the quote. For a term or for stress, use italics.
- Some messages in the collection hold slurs. Never copy those words.
- Write only your two output files. No git, no network, no other agents.

## Tools

- `e_show.py ID [ID ...]` prints a record; `e_show.py --grep WORDS` searches quotes and claims. `bw_find.py '<regex on a file label>' --max 5` gives the disk path of a source file. Both are in `/tmp/claude-0/s/359679107335/scratchpad/tools/` and run with `python3 -I`.

## Output 1: your evidence file

`/tmp/claude-0/s/359679107335/scratchpad/bw/dr/out/DN-<package>.evidence.jsonl`, ids `DN-<package>-01` and so on, one JSON object on each line:

`{"id":"DN-<package>-01","quote":"exact words, one continuous passage, at most 600 characters","file":"<label>","line":123,"date":"<date>","speaker":"file in the live Drive folder","claim":"what the passage shows"}`

For a note, the label is `drive-live-20261223/<file name of the note>`. For a source file, the label that the readers' evidence uses. Check with `python3 -I /tmp/claude-0/s/359679107335/scratchpad/tools/bw_check.py <file> --field quote --show 40` until every record is exact.

## Output 2: your changes file

`/tmp/claude-0/s/359679107335/scratchpad/bw/dr/out/<package>.changes.json`: one JSON object with the same content as your structured result. A second agent will check every change in it against the sources.

Then return the structured result.
