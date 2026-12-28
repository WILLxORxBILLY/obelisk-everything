# Brief: check the corrections to one part of the thread

Agent-written, 2026-12-23. Read `/tmp/claude-0/s/359679107335/scratchpad/bw/t/v4/FIX-BRIEF.md` first: it says what the document is, what version 4 changes, and the rules for the text. Another agent corrected one part by that brief. You check that work. You did not write it. Try to refute it.

Your task names the part, the old part file, the corrected part file, its evidence file and its list of changes.

1. Read the old part and the corrected part side by side. Read the list of changes.
2. For every sentence that was changed or added: print its records with `e_show.py`, open the source file at the cited line, and read around it. Ask: does the file say this, in this model, under these demands? Is a condition still dropped? Is the status the source's own? Is every number exact? Is every quote word for word inside a record cited on the same line?
3. Look for faults of the five reports in `/tmp/claude-0/s/359679107335/scratchpad/bw/m/check3/` that name this part and were not handled. Judge each rejection in the list of changes.
4. Check the rules for the text: plain English, no sorting by who wrote a text, no "ladder" or "chain" for the table of section 1, no claim that one row follows from another without a source, quote marks only for exact quotes.
5. When you change a mathematical statement or doubt one, check it with a small script of your own under `/tmp/claude-0/s/359679107335/scratchpad/bw/scripts/` (run with `python3 -I`).

Do not edit any file except your one report file. Give each correction as an exact replacement: the old text copied exactly from the corrected part (one sentence or a few, unique in the file) and the new text in full. When you are not sure, report it as a fault.

Write your report to the path in your task, at most 900 words, the worst first. Then return the structured result.
