# Brief: short check of one reader's work on the steering record

Read `/tmp/claude-0/s/359679107335/scratchpad/bw/READ-BRIEF.md` first (including the correction in it). A reader followed it for one chunk. You did not write that work. The same hard rules bind you. This is the short version of the check (changed 2026-12-22, 21:50 UTC): keep it to about ten minutes of work.

`S=/tmp/claude-0/s/359679107335/scratchpad`

1. Run `python3 -I S/tools/bw_check_claims.py S/bw/read/<chunk>.claims.jsonl --show 50`. Record the result.
2. Take every claim with weight `defining` (at most 25: if there are more, take the 25 with the latest dates). Read each one's whole record in the chunk file. Does the quote, in its place, say what the claim says? Watch for: a question read as a statement; an order to an AI read as a definition; pasted AI text taken as the user's words; a claim wider than its quote.
3. Search the chunk file by script for the words `algorithm`, `steps`, `loop`, `canon`, `axiom`, `strip`, `forced`, `supplied`, `in its entirety`, `what obelisk is`. Read each hit that has no claim. If it states what the algorithm is, corrects an account of it, or says how to use it, write it as a new claim.
4. Do not read the whole chunk. Do not audit the labels file.

Write:
- `S/bw/read/<chunk>.verify.json`: `{"chunk":"…","claims_checked":N,"wrong":[{"id":"…","problem":"…","fix":"drop | reword: … | set weight=… | set label=…"}],"labels_wrong":[],"notes":"…"}`
- `S/bw/read/<chunk>.added.claims.jsonl`: new claims, same format as the reader's, ids `<chunk>-v001`… (an empty file if there are none). Check them with `bw_check_claims.py` until all are exact.
- Do not edit the reader's files.
