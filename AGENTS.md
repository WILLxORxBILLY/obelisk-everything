# obelisk-everything: start here

Agent-written, 2026-12-22. Quotes are Billy's exact words (William Miller; "Will" in some repos).

## What this is

A private collection of Obelisk material, copied into one place so it can be organized. As of 2026-12-22 nothing has been sorted, merged, deduplicated, renamed or unzipped. Billy estimates the captured record is about two-thirds complete, and he has more to add. The Mac mini, which holds more recent work, is offline for about 10 days from 2026-12-22.

`COLLECTION-LOG.md` says where each folder came from, what was checked, and what is known to exist but is not here.

## What Billy has said about this work

These are his comments. They are not rules unless he says so.

- "my rule for you is that no rules unless i say there is a rule explicitly"
- "whether or not something has source provenance to "Bill said this here" HAS ABSOLUTELY NO PREDETERMINED BEARING ON WHETHER IT IS AUTHORITATIVE."
- On organizing: "you should temporarily treat it basically as where the latest stuff time-wise is the "greatest" so to speak. that's just for this organization effort. beyond that, we'll have very different treatment on how we even think about a clock."
- "you reallllllly need to take everything prior to basically thanksgiving with a huge grain of salt" (Thanksgiving 2026 was Nov 26)
- On `20261222-observatory-context-NOT-AUTHORITATIVE`: "DO NOT TREAD THIS AS AUTHORITATIVE IN MANY WAYS IT IS NOT WHAT I WANT AND NOT THE RIGHT INTERPRETATIONS OF THE WHOLE THING. ... nevertheless it's a ton of context"
- "we're gonna be doing a looooottttt of organization of it all but we need to get it all in one place first"

## Working with him

Plain English, short, no jargon. He decides what goes where. Do not publish or send anything for him, and do not commit or push unless he says so.

## Layout

- `20261222-repo-*`: the current main-branch files of each GitHub repo, without history. History and other branches stay in the original repos under `WILLxORxBILLY`. `obelisk-v2` is not copied here (about 2 GB, last updated 2026-11-21).
- `20261222-drive-obelisk`: his Google Drive `obelisk` folder.
- `20261222-codex-recovery-master-drive-latest`: the newest Codex recovery zip (10,355 files). It holds everything in the two older versions except their index lists, which are in `older-index-lists`.
- `20261222-codex-recovery-additions`: files that are new or changed in two later versions of that zip. `new-in-1.69GB-version.zip` is from 07:38 CST, Dec 22, and `new-in-3.26GB-version.zip` is from 08:42 CST, Dec 22. Read all of them together; where they differ, the 3.26 GB set is the newest. Its own README (master v10) counts 177 of 891 gaps still open.
- `20261222-this-mac`: Obelisk files from his MacBook. In `developer/obelisk-research-preview`, the `.git` folder is renamed `dot-git`.
- `20261222-drive-exports-obelisk-parts`: the Obelisk parts of two Dec 20 exports.
- `framework-20261223`: agent-written walkthrough of the formal framework, with the chain of 50 steps checked in Lean and in `.obl` (Dec 23–25). Start at its `README.md`. To recheck it, run `tools/setup.sh`, then `tools/run_all.sh`.
- `*.sha256`: checksums of the copied files, taken before large files were split.

GitHub does not take files over 100 MB, so those are stored in pieces, in a folder named `<file>.parts`. `./rejoin.sh` rebuilds every one next to its folder and checks it. Rebuilt files are ignored by git.

The study folders contain claims, scores and "proved" labels written by many different AI sessions. They have not been rechecked here.
