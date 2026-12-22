# Brief: fact-check one part of the account, sentence by sentence

Read `/tmp/claude-0/s/359679107335/scratchpad/bw/d/SECTION-BRIEF.md` first: it gives the purpose, the hard rules, the evidence files and the tools. A writer followed it. You did not write the text. Your job is to find every sentence that says more than its evidence.

For each sentence and each table row in your part:

1. Look up every cited id in `S/bw/d/evidence.json` (use a small script). Read its `quote`, `claim`, `file`, `line`, `date`, `speaker`.
2. For statements that matter (what the algorithm is, a date, "first", "latest", "never", "no", "only", "runs", "does not run"): open the source file at the cited line and read around it.
3. Verdict: `ok` · `overstated` (the evidence says less: give the exact wording that the evidence supports) · `wrong` · `no-evidence` (a fact with no citation, or the citation does not bear on it).
4. Check the rules: no ranking by who wrote a text; latest material first; early material marked as early; nothing decided that the record does not decide.
5. Check the style: a sentence of more than 25 words, jargon that is not explained, passive voice that hides who did what.

Also say what the part leaves out that the evidence files hold and that Billy would need for the full picture.

Write the JSON file named in your task:

`{"part":"…","checked":N,"problems":[{"sentence":"<start of the sentence>","verdict":"overstated|wrong|no-evidence|rule|style","why":"…","fix":"<the corrected sentence, with its citations>"}],"left_out":[{"what":"…","ids":["…"]}],"notes":"…"}`
