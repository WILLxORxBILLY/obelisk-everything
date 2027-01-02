# Brief: bring the main page of the thread up to the later work

Agent-written, 2027-01-02, second deep-pass session. Read all of it first.

Read `scratch/lw/LW-WRITE-BRIEF.md` first, in full: the setting, the three kinds of fault, the rules for the text, and the form of the output. All of it holds for you, with the changes below. Your package key is `MAIN`.

## What exists

Twenty-one packages joined the later work (24 December to 2 January) to the thread: seven by theme (`LWA` progress, `LWB` source identity and the record, `LWC` the relative sign, `LWD` the measure, `LWE` the join, `LWF` recorded answers and premises, `LWG` other results and corrections) and fourteen by family of studies (`F01` to `F14`). A checker went through each. The results:

- `scratch/bw/t/v5/B8.md`: the new step 3.19, built from the corrected digests. **Read it in full.**
- `scratch/bw/t/v6/gathered.json`: for each package, its bearing on the main statement, its contradictions and its gaps, each as the checker left it. **Read it in full.**
- `scratch/bw/t/v6/applied.json`: the replacements that went into the other parts.
- The parts as they stand now are in `scratch/bw/t/v5/` (not in `v6/base/`): `A1.md`, `C1.md`, `C3.md`, `C4.md` and the others. Your old texts must match these files.

## Your job

The main page must say what the record says **now**. Billy's standing request: "Comprehensive. ... Thread it all together. Test your own priors at this point and update them against incoming information. You ought to be able to connect all the dots by now". So do not defend version 5. Where the later work changes the answer, change the page. Where it confirms it, say with what. Where it only adds studies under further supplied contracts, say that in one sentence and leave the page alone.

Return replacements for these parts. You may change `A1.md`.

1. **The header of `A1.md`** (its first paragraph): one replacement that makes it say "Version 6" and, in two or three sentences, what version 6 folds in (the later work, how much was read, by whom checked) and what it changes on this page. Keep the sentences on version 5 and version 4, shortened if needed.
2. **The short form of section 1** (`A1.md`). (a) Corrections: every bullet that the later work makes wrong, too wide or out of date. The bullet "The open point: does the start force its own contract?" and the bullet "The newest notes" are the first to test. (b) At most three new bullets, each at most 170 words, placed where they belong by logic: what the later work did with the open point (the four parts and the join: what is refuted, in which models; what is named as the least supply; what stays open), and anything that changes the statement of what the algorithm is. Do not repeat step 3.19; point to it ("3.19").
3. **The rows of section 1** (the two tables of `A1.md`): corrections only, where a row's cell is now wrong or has a later result that changes its "least repair found". At most six.
4. **Section 2** (`A1.md`, "What changed in my own view"): one addition at its end, a sub-part "From version 5 to version 6", at most 320 words: the priors of version 5 that the later work confirmed, the ones it changed, and the ones it showed to be wrongly put. Plain and direct. Mark each judgment **my reading**.
5. **Section 4** (`C1.md`, "What the Obelisk algorithm is"): at most three additions or corrections, if the later work states the algorithm, a definition or a standard differently.
6. **Section 7** (`C3.md`, "Gaps in the logic"): the gaps from `gathered.json` that section 7 does not hold yet, merged where two packages name the same gap, at most ten, in the form that section 7 uses. And corrections of gaps that the later work closed or narrowed.
7. **Section 8** (`C4.md`, "What this pass did not read or check"): one addition with these facts (they are counts of this session's scripts; cite no id for them, and mark the paragraph "Counts of this session's scripts."): of the 4,494 records of the earlier readers of the later work, 3,841 were found exact here and used; 244 that need an omission mark, 355 whose source is on the live Drive only (session transcripts), 45 not found and 9 not parsed were not used. 29 readers of this session read the 4,034 file versions with new content after the earlier readers' last commits (508 Markdown files, 176 Lean files, 519 `.obl` programs) and made 1,869 records; their cards say which files they read only in part (most `.obl` programs were sampled, and Lean files were read for their statements only). Nobody ran a program or a proof checker. The branches were read at their heads of 2 January, 11:56 UTC; they moved on after that. The archives of the live Drive over 10 MB were not opened in this round. Then add, from `gathered.json`, what the packages say they did not do, in three or four sentences.
8. **The introduction of step 3.19**: the field "digest" of your changes file holds it. At most 200 words: what the later work is (dates; branches; that many sessions worked side by side and read each other, so agreement among them is not independent evidence, while each countermodel stands by itself; say this only with a record that states it); the one question in four parts and the join, with the record that poses it; how step 3.19 is ordered (part A by theme, part B by family of studies); that each status is the source's own.

Use the ids that the packages use (they print with `e_show.py`); open the file of each id that you cite. For quotes and ids the rules of the writers' brief hold. Do not write anything that `B8.md` and `gathered.json` do not carry, unless you make your own record for it.

## Output

As in the writers' brief: your evidence file `scratch/lw/out/DN-MAIN.evidence.jsonl` (may be empty) and your changes file `scratch/lw/out/MAIN.changes.json` with the same fields ("package", "read", "digest", "replacements", "bearing_on_main_statement" (here: in at most 200 words, what the main page now says that it did not say before), "contradictions" (empty list), "gaps" (empty list), "evidence_records", "not_done"). Every old text must occur exactly once in its part file under `scratch/bw/t/v5/`; an addition must start with its old text. Check with your own script, as the writers' brief says, against `bw/t/v5/`.

When both files are written and checked, answer with at most 200 words: what the main page now says on the open point, which priors changed, how many replacements, and what you did not do.
