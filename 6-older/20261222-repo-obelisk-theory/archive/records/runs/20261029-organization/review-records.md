# Review: Will's words record and the seven-sentences check

tracker #104. Reviewer: starscream. Reviewed at branch `claude/obelisk-head-handover-a8d468`, tip `3312d3c`. The records were committed in `6ef0e7c` (records/WILLS-WORDS.md and its generator) and `66a4d52` (records/runs/20261029-seven-sentences/CHECK.md and check_seven.py). Read-only: nothing in the repository was written except this file, and nothing was committed.

## Verdicts

- `records/WILLS-WORDS.md`: **PASS WITH FIXES** (2 low findings, 1 note). None of them blocks a merge.
- `records/runs/20261029-seven-sentences/CHECK.md`: **PASS WITH FIXES** (3 low findings). None of them changes a verdict or blocks a merge.

## What I reproduced

- **Regeneration.** I loaded `build.py` from a scratch script with `OUT` redirected to the scratch folder, so the committed file was not touched. Below the header lines, the output is byte-identical to the committed page: 302 messages, 288 included (7 of them with a cut block), 13 + 1 placeholders for pasted text, 1 omitted word, 3 keys removed and 49 button matches.
- **Fidelity.** I sampled 15 entries at random (seed 29) and checked them with my own parser against the raw `~/.claude/projects/*obelisk*/*.jsonl` user records, matching on the timestamp to the second and on the session id. All 15 match exactly. The times are the transcripts' own `Z` timestamps, so they are UTC.
- **Omitted word.** At 2026-10-22 09:44:48 the raw message is a 6-character first word followed by text that equals the entry after `[word omitted]` exactly. Only that one word was replaced. This agrees with W-022 in APPROVALS, which marks the elision as "[first word elided]".
- **Secrets.** The only lines containing `@` are 243, 330, 471 and 711, and all four are upload-file references. There are no `sk-`, `ghp_` or `cshk_` strings and no bare tokens. The three `[key or token omitted]` entries were `claude.ai/code/cshk_…` share keys in the raw text. I checked this by printing their prefixes only, never the keys. The page has no e-mail addresses and no string of 32 or more alphanumeric characters.
- **Seven-sentences script.** I ran `check_seven.py <export of 66a4d52> --simulate`. It reproduces CHECK.md's numbers: 56 → 53 differences, differences hash `e5f6979f…` → `6fa39e04…`, register after the simulation `b7732176…`, committed and rebuilt map hashes as stated, `check --citations` PASS on 291 rows, and line 31 moving to CL-217.
- **Candidate rows not applied.** `git diff main -- theory/CLAIMS.jsonl` changes 9 existing rows. The only field that differs is `tc_applied`, and all 9 are TC-030 notes. No row is added or removed, and `CL-211`…`CL-216` appear nowhere under `theory/` or `package/`. `theory/CURRENT-POSITION.md` does not differ from main.

## Record 1: records/WILLS-WORDS.md

The required items hold. (a) No address, key or token is on the page. (b) The 09:44:48 entry is correct. (c) All 15 sampled entries match. (d) The header says "This page is a record, not a set of rules. Nothing on it is adopted, approved or binding by being here", and it defers to APPROVALS. (e) "Matches a button" is defined as a text match that "does not prove the button was clicked", and no entry says otherwise. The only use of "button click" on the page is inside Will's own message of 00:15:55. (f) The 14 placeholders and 7 cut blocks are sensible: each kept fragment I read (07:35, 07:39, 18:20, 00:30, 04:13, 04:59, 03:32) is Will's own framing line, and each cut block is the pasted AI, Letta, Hermes, session or podcast text.

**F1 (low). The 2026-10-29 14:52:19 entry should carry a note that it may have been drafted elsewhere.** The message is hard-wrapped at about 66 to 76 characters per line (for example "Hermes can read /Users/Shared/obelisk-claude-review/repo through" / "origin/main b40d4d6 …"). Will's typed messages never wrap like that. It is a numbered request written on Hermes's behalf ("Please accommodate Hermes's read-only review…"). All of that points to text composed in another tool and pasted. It is still the message Will sent, so it should stay. Fix: add one neutral line under it, such as "*[Note: the line breaks and form suggest this text was composed in another tool and sent by Will; recorded as sent.]*". The evidence is weaker for 2026-10-28 12:17 and 2026-10-30 00:01 to 00:33: polished prose, but no hard wraps, and Will's casual messages also use curly quotes, so the quotes are not evidence. I would not tag those entries one by one. Instead, add one sentence to the header: "Entries record what Will sent; some were composed with the help of another tool, and the page does not say who composed them." That covers them without guessing.

**F2 (low). Nine "[Request interrupted by user]" entries are labelled "typed".** Examples are lines 169, 431, 439, 525 and 902. This is text the app inserted when Will pressed stop, not words he wrote. Fix: label these entries "interruption (app text, not typed)" or leave them out, and give them their own line in the Count.

**N1 (note, the head decides).** Three links that are not secrets remain: two `claude.ai/code/session_…` links (lines 247 and 301; the second is already in APPROVALS W-022) and one `chat.letta.com` link with agent and conversation ids (line 334). They need a login to open, so they are not keys, and the builder rightly did not remove them. Will's word of 2026-10-30 00:23 ("Personal notes must stay out of GitLab") and his 00:33 message suggest the head should confirm these identifiers are acceptable if the repository is ever pushed.

## Record 2: records/runs/20261029-seven-sentences/CHECK.md

I checked each classification against APPROVALS and TC-020 and agree with all seven.

- **Line 25, NOT YET VERIFIED (first sentence).** Correct. W-016 is quoted word for word and verifies the second sentence. "Both what persists and what is placed … one point per moment" appears only in TC-020's superseded-rulings table, where it is the lead's reading. No W row states it.
- **Line 31, VERIFIED.** Correct. CL-193 holds S54's sentence, with TC-023 recording the substitution of "cells" under W-018. The note on its dependence on line 25 is apt.
- **Line 140, VERIFIED.** Correct. W-038's verbatim answer is "No"; its question contains the first clause, and its binding contains the second.
- **Line 273, VERIFIED.** Correct under the register's convention that binding text counts. I spot-checked W-017, W-019, W-020 and W-022 to W-029; each settled item is a W row, and "unclear", "i'm not sure on 2" and "i don't know these things" appear in TC-020's table (lines 51, 54 and 56).
- **Line 275, VERIFIED.** Correct. The first sentence of W-050's binding is word for word.
- **Line 277, VERIFIED with one clause NOT YET VERIFIED.** Correct. W-040's binding explicitly labels the "proof witness" reading "the head's, not Will's words".
- **Line 279, VERIFIED.** Correct. W-052's binding parts (1) and (2) are word for word.

The difference between line 273 (the head's binding sentences recorded with W-055 count as verified) and line 277 (the head's reading carved out of W-040's binding does not) is principled. CHECK.md states the rule only in passing ("binding text counts"). Flag 1 and CL-213's note handle it honestly.

**F3 (low). The status line is stale.** Line 3 says "Nothing here is applied; nothing is committed." The file is committed in `66a4d52`. Fix: "Nothing here is applied. Committed in 66a4d52 as a record."

**F4 (low). The counts in "In short" disagree with themselves and with the commit message.** Line 9 lists five verified lines including 277, then adds "Line 31 is verified too", which makes six. Line 11 then marks a clause of 277 unverified. The commit message counts "five verified, one verified with one clause not yet verified, one not yet verified". Fix: use the commit's partition in line 9. The five verified are 31, 140, 273, 275 and 279; 277 is verified except one clause; 25 is not yet verified.

**F5 (low). Some sentences read as already decided.** Line 13 says "The one thing that changes is the index: six sentences gain an entry". Line 122 says "Once TC-030 has landed, insert these six lines". Line 124 says "For line 273 the approval key is **W-055**". The section heading and later sentences do say "for the head; not applied" and "That is the head's choice", so nothing is actually adopted. Fix: make these conditional, for example "would change … if the head applies them", "Proposed: insert …" and "Proposed approval key: W-055".

Nothing in CHECK.md claims Will's approval he did not give, a Lean verification, or ratification. Its section "What this does not establish" says this correctly.

## What I did not check

- I did not read all 302 entries. I read 15 against the transcripts, every placeholder context and every included entry over 500 characters or with paste markers.
- I did not look for messages from Will in sessions whose folder name does not contain "obelisk". The page states this as its scope.
- I did not check the history-file entries, WILL-TABLE row 19, or the stale line pointers (flag 3) beyond what the script prints.
- I did not recompute the pins on the post-TC-030 tree. CHECK.md correctly says they must be recomputed.
- I ran no Lean build. Only one declaration name is cited, and CHECK.md does not rely on it as adoption.

REVIEW: pass with changes (5 findings)
