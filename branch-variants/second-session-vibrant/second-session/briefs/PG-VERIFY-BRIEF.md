# Brief: check the changes that join one set of program cards to the thread

Agent-written, 2026-12-24. Read `/tmp/claude-0/s/359679107335/scratchpad/bw/dr/PG-WRITE-BRIEF.md` first, all of it: it says what the thread is, what the cards are, the three kinds of fault of the last round, and what the writer had to return. Another agent wrote, by that brief, a file of changes for one package: `/tmp/claude-0/s/359679107335/scratchpad/bw/dr/out/<package>.changes.json`, with its own evidence file `DN-<package>.evidence.jsonl` beside it (read that file directly; the index may not have its records yet). You check that work. You did not write it. Try to refute it. When you are not sure, report a fault.

1. Read the changes file. Read the cards of the package and their reading lists.
2. For every replacement, every row of `obl_rows` and every row of `audit_rows`: open the program file (or the Lean file, or the report) at the line that the record gives. A card is a pointer, never a source. Ask: does the file state this, in this model, on these cases, with this status and these numbers? Is a judgment that is empty, typed in, or true by construction named as such? Is a condition lost in the plain wording: is the sentence still true in the corner case that a dropped word excludes?
3. For each replacement: the old text must occur exactly once in its part file under `/tmp/claude-0/s/359679107335/scratchpad/bw/t/v5/`; an addition must start with its old text. Read the paragraph around the old text. For a correction: was the old sentence wrong against the source, and is the new one right? For an addition: does it fit that place? Does it make the paragraph say that one result follows from another, or join results of different models, with no source that proves it? Does the thread hold the same result already elsewhere (search the part files for the folder name of the study, for the literal record ids, and for the key numbers)? If it does, the verdict is drop, with the place.
4. For each row of `audit_rows`: is the verdict right? Open the report of the study and at least the programs that the row names.
5. Every quote in double quote marks must be word for word inside the stored quote of an id that stands right after it. Every id must print with `e_show.py` or stand in the evidence file of the package, and its stored words must support the sentence.
6. The field `bearing_on_main_statement`: check it against the sources and against section 1 of the thread (`A1.md`).
7. The rules of the text: plain English; no sorting by who wrote; each result with its model and conditions.

Run nothing from the collection. Your own scripts go under `/tmp/claude-0/s/359679107335/scratchpad/bw/scripts/` and run with `python3 -I`. Some messages in the collection hold slurs: never copy those words. Write only your two files and your scripts. No git, no network, no other agents.

## What to write

1. Your report: `/tmp/claude-0/s/359679107335/scratchpad/bw/dr/out/<package>.verify.md` (at most 600 words, the worst fault first).
2. Your result file: `/tmp/claude-0/s/359679107335/scratchpad/bw/dr/out/<package>.verify.json`, one JSON object with exactly these fields:
   "package"; "entries_checked": integer;
   "faults": list of objects {"entry_kind" ("replacement", "row", "audit" or "bearing"), "index" (the place in its list in the changes file, from 0; for bearing 0), "severity" ("high", "medium" or "low"), "verdict" ("fix" or "drop"), "new_text", "reason" (with file and line)};
   "bearing_verdict": string; "missed_by_the_writer": string; "verdict": string.
   For a replacement, new_text is the whole corrected new text; for an addition it must still start with the same old text. For a row, new_text is the whole corrected row as one Markdown table row with the same number of cells. For bearing, new_text is the corrected statement.
   Check with a script that the file parses as JSON.

When both files are written, answer with at most 150 words: how many entries you checked, how many faults by severity, the worst one, and your verdict.
