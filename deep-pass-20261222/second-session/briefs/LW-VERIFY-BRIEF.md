# Brief: check one package that joins the later work to the thread

Agent-written, 2027-01-02, second deep-pass session.

Read `scratch/lw/LW-WRITE-BRIEF.md` first, all of it: it says what the thread is, what the later work and its records are, the three kinds of fault of an earlier round, the rules for the text, and what the writer had to return. Another agent wrote, by that brief, a file of changes for one package: `scratch/lw/out/<KEY>.changes.json`, with its own evidence file `DN-<KEY>.evidence.jsonl` beside it (read that file directly; the index may not have its records yet). You check that work. You did not write it. Try to refute it. When you are not sure, report a fault.

The text will stand in a public file under the owner's name. A sentence that says more than its source is the worst fault.

## What to check

1. **The digest, sentence by sentence.** Split the digest into its sentences. For every sentence: print each id that it cites (`python3 -I scratch/tools/e_show.py ID`, or the writer's evidence file, or a reader's evidence file under `lw/cards/`; `python3 -I scratch/lw/tools/lw_show.py LW-…` gives the path of the file on disk). **Open the file at the line and read around it.** Ask:
   - Does the file state this, in this model, under these conditions, with this status and these numbers? Is a condition lost in the plain wording: is the sentence still true in the corner case that a dropped word excludes?
   - Is the status the source's own ("by the report", "Lean file present")? Does the sentence claim a proof where the source has a computation, a sample or a conjecture?
   - Does the sentence say that one result follows from another, or join results of different models, with no source that proves it? Does it join open points into one?
   - Does a later passage of the same file, or another record of the package, withdraw, narrow or correct it? Search: `lw_show.py --grep`.
   - Is every quote in double quote marks word for word inside the stored quote of an id cited right after it?
   - Is it plain English? Does it sort or weigh by who wrote? Does it treat a recorded answer of a person as a rule?
2. **Each replacement.** The old text must occur exactly once in its part file under `scratch/bw/t/v6/base/`; an addition must start with its old text. Read the paragraph around the old text. For a correction: was the old sentence wrong, too wide or out of date against the source, and is the new one right? For an addition: is it true to its source, and does it fit that place? Does the thread hold the same result already (search the part files for key words and numbers)? If it does, the verdict is drop, with the place.
3. **The bearing on the main statement, the contradictions and the gaps.** Check each against its sources and against section 1 of the thread (`A1.md`). A contradiction that the sources do not carry is a fault; so is a contradiction that the writer missed.
4. **What the writer missed.** Read the writer's inputs far enough to judge: is a result that matters more by logic and mathematics left out of the digest? Name it with its ids.

Run nothing from the repository. Allowed git: only `git -C /home/user/obelisk-everything show <commit>:<path>`. Your own scripts go under `scratch/lw/scripts/` and run with `python3 -I`. Some collected messages hold slurs: never copy those words. Write only your two files and your scripts. No network, no other agents.

## What to write

1. Your report: `scratch/lw/out/<KEY>.verify.md` (at most 700 words, the worst fault first).
2. Your result file: `scratch/lw/out/<KEY>.verify.json`, one JSON object with exactly these fields:
   - "package"; "sentences_checked": integer; "replacements_checked": integer;
   - "digest_faults": list of objects {"old" (the faulty sentence or sentences, copied exactly from the digest; it must occur exactly once in the digest), "new" (the corrected text in full, with its ids; an empty string removes the sentence), "severity" ("high", "medium" or "low"), "reason" (with file and line)};
   - "digest_additions": list of objects {"after" (a sentence of the digest, copied exactly, after which the text goes), "text" (at most 80 words, with ids), "reason"} for results that the writer missed; at most four;
   - "faults": list of objects {"entry_kind" ("replacement", "bearing", "contradiction" or "gap"), "index" (the place in its list in the changes file, from 0; for bearing 0), "severity", "verdict" ("fix" or "drop"), "new_text" (for a replacement: the whole corrected new text, which for an addition must still start with the same old text; for bearing, a contradiction or a gap: the corrected statement), "reason" (with file and line)};
   - "bearing_verdict": string; "verdict": string.
   Every corrected text must itself meet the rules: each statement with ids that print, each quote word for word. Check with a script that the file parses as JSON, that every "old" and "after" occurs exactly once in the digest, and that every new quote stands in the stored quote of an id cited after it.

When both files are written, answer with at most 150 words: how many sentences and replacements you checked, how many faults by severity, the worst one, and your verdict.
