# Brief: script check of one family of typed-message records (short version)

The longer check was cancelled on 2026-12-22 at 21:45 UTC: who wrote a text carries no weight in this project, so the speaker labels do not need a deep audit. Do only this:

1. Run `python3 -I /tmp/claude-0/s/359679107335/scratchpad/tools/bw_check.py /tmp/claude-0/s/359679107335/scratchpad/bw/raw/<family>.jsonl --show 20` and read the result.
2. Read the extractor's notes file `/tmp/claude-0/s/359679107335/scratchpad/bw/raw/<family>.md`.
3. Write `/tmp/claude-0/s/359679107335/scratchpad/bw/verify/<family>.json`:
   `{"family":"…","check_tool":"<the result line of the script>","sampled":0,"wrong":[],"missed":[],"verdict":"pass","notes":"script check only; <copy the 'did not read' points from the extractor's notes>"}`
4. Return the structured result with `sampled` 0, `wrong` 0, `verdict` "pass", and a `summary` of at most 60 words that gives the script result and the extractor's stated gaps.

Do not open source files. Do not write anything else. Do not run anything from the collection. No git, no network, no other agents. This should take a few minutes.
