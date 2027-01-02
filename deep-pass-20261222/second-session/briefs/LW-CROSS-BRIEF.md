# Brief: cross-check of step 3.19 and of the changes of the later-work round

Agent-written, 2027-01-02, second deep-pass session. Read all of it first.

Read `scratch/lw/LW-WRITE-BRIEF.md` first, in full (the setting, the three kinds of fault, the rules for the text), then `scratch/lw/LW-VERIFY-BRIEF.md` (what each package's checker did).

Twenty-one packages were written side by side: seven by theme (`LWA` to `LWG`) and fourteen by family of studies (`F01` to `F14`). No writer saw another's text. Each package had its own checker. A script then built the new step 3.19 from the corrected digests and put the replacements into the other parts. You are the one check across packages. Nobody has done it.

## Inputs

- `scratch/bw/t/v5/B8.md`: step 3.19 as it stands. Part A has the theme digests, part B the family digests. **Read all of it.**
- `scratch/bw/t/v6/applied.json`: the replacements applied to the other parts ("applied"), the ones not applied and why ("not_applied"), and changes to digests that found no place ("digest_changes_not_applied"). The parts as they stand are in `scratch/bw/t/v5/`.
- The packages: `scratch/lw/out/<KEY>.changes.json` and `<KEY>.verify.json`.
- Records print with `python3 -I scratch/tools/e_show.py ID`; `python3 -I scratch/lw/tools/lw_show.py LW-…` gives the file on disk.

## What to look for

1. **The same result told twice**, in a theme digest and in a family digest, or in two of either. If the two tellings agree: keep the fuller one where its topic is, and cut the other to one short sentence that points to it (for example "…, as in part A under the relative sign"), keeping its ids. If they differ (another number, another condition, another status, another date): open the file and decide; correct the wrong one.
2. **Two digests that contradict each other**, or a digest that contradicts a replacement in another part, or a replacement that contradicts the paragraph it now stands in.
3. **One word used for two things**, or two words for one thing, across digests (for example names of a premise, of a study, of a model). Make the use the same, and explain the word at its first use in step 3.19.
4. **A claim of "first", "only", "no source", "nobody"** that another package refutes.
5. **Joins made by the order of the text**: two sentences from different models that now read as one argument. Add the words that keep them apart.
6. **Replacements not applied** because their old text was no longer there once (two packages changed the same sentence; or an anchor was changed by a correction). For each: decide whether it should still go in, and give the old text as it stands now in the part file and the new text in full. If two additions at one anchor say the same, keep one.
7. **Digest changes that found no place** (a checker's correction whose old text was not found once in the digest): give the old text as it stands in `B8.md` and the corrected text.
8. Plain English, no sorting by who wrote, no recorded answer of a person treated as a rule, each status the source's own.

Do not rewrite for taste. Change a text only for a fault of the kinds above. When you correct a statement, open its file at the line first.

## Output

`scratch/lw/out/CROSS.overrides.json`: a JSON list of objects, each one of:
- `{"package": "<KEY>", "kind": "digest", "index": <a running number from 0 within this package>, "old": "<text copied exactly from B8.md, inside that package's digest; it must occur exactly once in B8.md>", "new": "<the text in full; an empty string removes it>", "why": "<the fault, with the other place and, for a correction, the file and line>"}`
- `{"package": "<KEY>", "kind": "replacement", "index": <the index of the replacement in that package's changes file>, "skip": true, "why": "…"}` to take an applied replacement out;
- `{"package": "<KEY>", "kind": "replacement", "index": <index>, "old": "<old text as it stands now in the part file, exactly once there>", "new": "<new text in full>", "why": "…"}` to correct an applied replacement or to place one that was not applied. For a replacement that was applied, "old" is the old text of the original replacement and "new" the corrected new text.

`scratch/lw/out/CROSS.report.md`: at most 700 words: what you found, the worst first, with counts by kind, and what you did not check.

Check with a script of your own (python3 -I, under `scratch/lw/scripts/`) that the file parses, that every "old" of kind digest occurs exactly once in `B8.md`, and that every new quote in double quote marks stands word for word in the stored quote of an id cited right after it. Run nothing from the repository. Write only your two files and your scripts. No network, no other agents.

When both files are written, answer with at most 180 words: how many changes by kind, the worst fault, and what you did not check.
