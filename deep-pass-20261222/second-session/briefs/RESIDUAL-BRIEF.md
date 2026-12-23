# Brief: settle the doubts that are left in one part of the thread

Agent-written, 2026-12-23, second deep-pass session. Read `/tmp/claude-0/s/359679107335/scratchpad/bw/t/v4/FIX-BRIEF.md` first: it says what the document is and gives the rules for the text, the citations, the quotes and the tools. This brief changes three things in it.

1. **You do not write a corrected part.** You return exact replacements: an old text copied exactly from the part file (one sentence or one table row; it must occur exactly once in the file) and the new text in full. To add a sentence, give as old text the sentence after which it goes, and as new text that sentence followed by the addition. Other agents are adding to the same part at the same time, so use whole sentences as old text and keep each change local.
2. **There is no limit on length.** The earlier agents left known faults in place because of a limit. That limit is gone. Each change is still at most three sentences.
3. **The main statement of version 4 has moved once more.** Read section 1 of the current build, `/home/user/obelisk-everything/deep-pass-20261222/second-session/THE-THREAD.md`. In short: the record has one foundational statement; inside a declared contract (what is admissible, what is seen, what is required, what may follow) the work is exact and its loop closes; the contracts differ from part to part; the open point is whether the start forces its own contract. The tables of section 1 have rows 1 to 19 and eleven bridges. Do not write that "no text composes the rows" or that the rows are "separate questions": write that each result holds under its own contract.

## Your job

Your task names a part. The part file is `/tmp/claude-0/s/359679107335/scratchpad/bw/t/v4/<part>.md`. Its list of doubts is `<part>.doubts.md` in the same folder: what the correcting agent left as still wrong, which faults it rejected, and what the checking agent named as not handled. The lists of changes and the check report are beside them (`<part>.changes.md`, `<part>.verify.md`).

For every item of the three lists:
- Look at the current part file: is the doubt still there?
- Open the source file at the line that matters and read around it. Print records with `e_show.py`.
- Decide. If the text is wrong, loose, wider than the source, or lacks a condition or a source: return a replacement. If the text is right as it stands: say so in one line, with the file and line that shows it.

Also read the part once from top to bottom for wording that the new main statement makes wrong (point 3 above), and return replacements for it.

New evidence, when you need a passage that has no record: your evidence file is `/tmp/claude-0/s/359679107335/scratchpad/bw/t/v4/RS-<part>.evidence.jsonl`, ids `RS-<part>-01` and so on, in the form that FIX-BRIEF gives; check it with `bw_check.py`.

Write nothing but your evidence file. Return the structured result: the replacements, and for every item that you left as it is, one line with the reason.
