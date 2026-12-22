# Brief: check one reader's work on Billy's own messages

Read `/tmp/claude-0/s/359679107335/scratchpad/bw/READ-BRIEF.md` first. A reader followed it for one chunk. You did not write that work. Try to prove it wrong, and find what it missed. The same hard rules bind you.

`S=/tmp/claude-0/s/359679107335/scratchpad`

**One correction (added 2026-12-22, 21:40 UTC).** Billy has said that who wrote a text carries no weight. The speaker label is a plain fact. Check that it is right, but spend little time on it: sample 15 lines of the labels file, not 40. Spend your time on Check 2 (what the reader missed) and on whether each claim says what its quote says. For each account of the algorithm in the chunk, check that the reader said whether the record later keeps it, corrects it or drops it.


## Check 1: every claim

1. Run `python3 -I S/tools/bw_check_claims.py S/bw/read/<chunk>.claims.jsonl --show 50`.
2. For every claim with weight `defining`, and for a spread of at least 30 others: read the whole record in the chunk file. Does the quote, in its place, say what the claim says? Watch for: a question read as a statement; an order to an AI read as a definition; Billy quoting or pasting an AI; irony; a claim wider than the quote.
3. For each claim labeled `typed` or `mixed`: did Billy compose the quoted words? If the quote sits in a pasted part, the label is wrong.
4. For corrections and rejections: open the session file at the cited line and read the AI answer before it. Did the reader state correctly what was rejected?

## Check 2: what the reader missed

Read the whole chunk yourself, first line to last. List every passage where Billy says what Obelisk or the algorithm is, corrects an account of it, or states a standing demand, that has no claim. Write those as new claims.

## Check 3: the labels

Check at least 40 lines of the labels file against the chunk, and every `unsure` line. Fix by script if one kind of error repeats.

## What you write

- `S/bw/read/<chunk>.verify.json`: `{"chunk":"…","claims_checked":N,"wrong":[{"id":"…","problem":"…","fix":"drop | reword: … | set weight=… | set label=…"}],"labels_wrong":[{"record":"…","should_be":"…","why":"…"}],"notes":"…"}`
- `S/bw/read/<chunk>.added.claims.jsonl`: the claims the reader missed, same format, ids `<chunk>-v001`… Check them with `bw_check_claims.py` until all are exact.
- Do not edit the reader's files.
