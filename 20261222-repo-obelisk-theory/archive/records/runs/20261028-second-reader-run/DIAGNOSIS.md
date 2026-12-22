# tracker #95: why the R2 gate's first call failed `request_matches_preamble` (desk diagnosis, no call)

tracker #95 | ratchet | 2026-10-28, written 22:3x UTC | no reader call, no `claude` invocation, no web request, no
commit; the only file written in the repository is this one (scratch scripts are under the session scratchpad,
named in section 8).

## 1. The answer in one paragraph

The Sonnet template was captured on the first `sdk-cli` session with `claude-sonnet-5-5` this machine had ever run.
That session started without the server's per-model "client data" for Sonnet. It fetched that data during the call
and stored it in `~/.claude.json` at **22:16:35.775Z**. The stored data for Sonnet holds
`"tengu_lapis_anchor": "off"`, which in Claude Code 2.1.311 switches off the `<total_tokens>N tokens left</total_tokens>`
reminder. The capture call had already built its request with the reminder on (the default), so the template has the
line. The gate call two minutes later read the stored data, and its environment block had **no token-budget line**.
Everything else matched. The token counts agree: the gate's x0630 request was 23 tokens shorter than a matching
request would have been, which is about the length of that line. Haiku's stored data has no such key, which is why
R1's 917 calls all matched. Under A3.1 (e) this is a **removed line**, not a changed value. The reader sees the
environment block, so per the stop table this goes to the head and then to Will.

## 2. Correction to the brief's timeline

The two calls were **two minutes apart, not two hours**. `capture-run-start.txt` 22:16:32Z, capture record
`utc` 22:16:37Z (latency 4.335 s); `gate-run-start.txt` 22:18:35Z, gate call `start_utc` 22:18:37.412Z,
`end_utc` 22:18:40.045Z. Commit times agree (6056d7b 17:16:52 CDT, bf0607f 17:21:21 CDT). The machine is on CDT
(`TZ` unset, `date` gives CDT = UTC-5), so local time was 17:16 and 17:18 on 2026-10-28. No date rollover was
possible, and the gate's `date_line` is 2026-10-28.

## 3. Evidence

### 3.1 The client-data slot for (sdk-cli, claude-sonnet-5-5) was created by the capture call

`~/.claude.json`, key `clientDataCacheSlots`. I read the keys, timestamps and non-personal flags only. The org id
and e-mail are not reproduced here.

| slot written (at, UTC) | entrypoint | model | `tengu_lapis_anchor` | other keys in `data` |
|---|---|---|---|---|
| 2026-10-28T12:52:12.440Z | sdk-cli | claude-haiku-5-5 | (absent) | cedar_lagoon, tengu_luminous_whistle, heather_vale {haiku: 128000}, per_turn_effort true, cedar_basin |
| **2026-10-28T22:16:35.775Z** | sdk-cli | **claude-sonnet-5-5** | **"off"** | cedar_lagoon, **silent_turn_reminder true**, tengu_luminous_whistle, heather_vale {sonnet: 128000}, per_turn_effort true, cedar_basin |
| (9 others) | cli / claude-desktop | opus-5-5, fable-5-1 | "off" on the two desktop Opus slots | not relevant to the reader |

- `~/.claude.json.backup` (mtime 05:34:33Z, GrowthBook cache at 05:32:53Z) has **no** Sonnet slot and no Haiku
  slot. The Sonnet slot first appears inside the capture call's window, 22:16:32Z to 22:16:37Z.
- `additionalModelOptionsAnsweredAt` = 22:16:35.775Z, the same millisecond. Both are written in one step by the
  bootstrap fetch (binary offset ~235.86 MB, below), which confirms that the capture call wrote the slot.
- Haiku follows the same pattern. Its slot (12:52:12.440Z) was written during R1's first Haiku call
  (`verify_calls-run1-stopped.jsonl`, V1 at 12:52:10.321Z), so R1's first call was also cold. Haiku's data has no
  `tengu_lapis_anchor`, so cold and warm Haiku sessions build the same block. Both V1 calls carry 1,510 input
  tokens (run1 V1 2+1508; V1 at 12:59 2+335+1173). #92's Haiku template was captured later (E3, 13:03:40Z), on a
  warm slot. The difference for Sonnet is that **the template capture was the first Sonnet session**, so it was the
  one cold call.

### 3.2 How 2.1.311 builds the environment message, and what the "off" value does

Read-only: `strings` and byte-offset reads of `/opt/homebrew/lib/node_modules/@anthropic-ai/claude-code/bin/claude.exe`
(sha256 `85d8c087…3161`, 276,185,504 bytes, mtime 2026-10-27 11:33 CDT). The offsets are into that file. The names
are minified identifiers from that build.

- **Environment lines** (`Kto`, ~226.67 MB). The list is: "Primary working directory", then the two worktree
  lines if it is a worktree, then "Is a git repository", "Additional working directories" if any, "Platform",
  "Shell", "OS Version". After that come the scratchpad line only when a scratchpad exists and the kind is not
  `bg`, and the **"Downloaded files…" line unless the GrowthBook flag `tengu_foamy_sedgewick` is true**. Last are
  an agent-proxy note and a built-in-`gh` note when those are set. The block is `"# Environment"`, the "You have
  been invoked…" sentence, then the lines (`vgt`).
- **Model line** (`v_t`/`w_t`/`cni`/`uni`, ~226.68 MB and ~222.48 MB). The normal form is "You are powered by the
  model named {marketingName}. The exact model ID is {id}. Assistant knowledge cutoff is {cutoff}." When
  `leanRewrite(model)` is true (`P`, ~221.59 MB: model capability `temporal_hare`, client data, or GrowthBook
  `tengu_temporal_hare`), it is **reworded** to "You are currently powered by… Your innate base knowledge cutoff
  is…". The marketing name and cutoff come from the model-capability table.
- **Token-budget line** (`vnn`, ~228.82 MB; `dTr`, ~229.88 MB; `EJ`/`snn`/`rnn`/`RJ`, ~228.77 MB). `EJ(model, n)`
  works like this:
  - If the host passes a budget option `n`, the mode is `"padded-countdown"`.
  - Otherwise the mode is `snn().explicit`. That value comes from env `CLAUDE_CODE_TOTAL_TOKENS_REMINDER` or the
    `totalTokensReminder` setting. Failing those, it is **the client data's `tengu_lapis_anchor` for this
    entrypoint and model** (`yd()?.["tengu_lapis_anchor"]`).
  - With no explicit value, the mode follows the model capability `total_tokens_reminder`: GrowthBook
    `tengu_lapis_anchor` (default `"padded-countdown"`), else `"off"`.
  - **`if (r === "off") return null`**: no section, no attachment, no line. The value printed is
    `mln(mode, n)`: `Infinite` for "infinite", 5,000,000 for "fixed", the live remaining context window for
    "countdown", and for "padded-countdown" the budget `RJ()` minus the tokens used so far.
  - `RJ()` is env `CLAUDE_CODE_TOTAL_TOKENS_REMINDER_BUDGET`, else the `totalTokensReminderBudget` setting, else
    client data `tengu_lapis_anchor_budget`, else GrowthBook `tengu_lapis_anchor_budget`, defaulting to 15,000,000.
  - The mode is computed **once per session** and cached (`Jr().totalTokensReminderMode`).
- **Date line** (`V_t`, ~226.69 MB). "Today's date is {date}." On a date change in a long session it becomes "The
  date has changed. Today's date is now …" (not reachable in one `-p` turn).
- **How client data is read** (`yd`/`qvn`/`xh`, ~220.25 MB). `yd()` reads `~/.claude.json`
  `clientDataCacheSlots[key(entrypoint, model, org)]` and **does not check the slot's age**. With no slot for the
  key it returns null (no legacy `clientDataCache` exists in this config). The bootstrap fetch (~235.86 MB, log
  text "[Bootstrap] Cache updated, persisting to disk") writes the slot with `at: Date.now()`. If the data is
  unchanged it skips the write ("Cache unchanged, skipping write"). The gate call did not rewrite the Sonnet slot:
  its `at` is still 22:16:35.775Z, so the server returned the same data, "off" included.

### 3.3 Server flags that could change the other lines did not change

GrowthBook cache in `~/.claude.json` (`cachedGrowthBookFeaturesAt`). The current cache was written **22:18:37.957Z**,
during the gate call. The 05:32:53Z backup shows the same values:

| flag | 05:32:53Z (backup) | 22:18:37.957Z (now) | line it governs |
|---|---|---|---|
| `tengu_foamy_sedgewick` | false | false | "Downloaded files…" is present when false |
| `tengu_lapis_anchor` | "padded-countdown" | "padded-countdown" | token-budget mode when client data is silent |
| `tengu_lapis_anchor_budget` | 15000000 | 15000000 | the budget figure |
| `tengu_temporal_hare` | false | false | model-line rewording |
| `tengu_velvet_tide` | false | false | lean prompt (feeds the rewording) |

The GrowthBook values as they stood at 22:16 were not preserved, because the 22:18:37 write replaced them. The
values on both sides of that window are equal. `~/.claude/backups/` holds only copies written after 22:24Z, so they
do not help.

### 3.4 Token arithmetic: the gate's request lost about 23 tokens

**Cost formula.** Every logged cost fits one formula: `total_cost_usd = p × (input + 1.25·cache_5m + 2·cache_1h +
0.1·cache_read + 5·output)`, with p = 1e-7 for Haiku and 2e-6 for Sonnet. It holds for all **912** R1 records with
usage (`20261028-direction-check-run/gate_log.jsonl` and `reads_log.jsonl`, 0 misfits) and for the R2 gate call
(0.007168 = 2e-6 × (2 + 2·1491 + 5·120)). I use it to recover the input size of the capture call, whose record has
no usage field: 0.007094/2e-6 = 3547, minus 5·105 = 3022 = input + 2·cache_1h. If input is 2 and nothing came from
the prompt cache, which is expected for the first Sonnet session, the capture's input was **1,512** tokens.

| call | model | system prompt / user text | env block | input tokens (input + cache create + cache read) |
|---|---|---|---|---|
| R1 V1 (#92 `verify_calls*.jsonl`) | Haiku | afd42c… / 1f9a7f… (the synthetic item) | with token line | 1,510 |
| R2 capture | Sonnet | afd42c… / 1f9a7f… (the same) | with token line (the template) | 1,512 (derived from cost, above) |
| R1 gate x0630 (14:40:08Z) | Haiku | 88c661… / e857c4… | with token line | 2 + 1512 + 0 = **1,514** |
| R2 gate x0630 (22:18:37Z) | Sonnet | 88c661… / e857c4… (the same, item sha b9af19… the same) | **?** | 2 + 1491 + 0 = **1,493** |

On the same item and template, Sonnet runs +2 tokens over Haiku (the model line). With an unchanged block, the R2
x0630 call would therefore be about 1,516. It was 1,493, so **text was removed, about 23 tokens**. That is the
size of `\n\n<total_tokens>15000000 tokens left</total_tokens>` (51 characters). There is no offline tokenizer
here to count it exactly. The other candidates do not fit the sign or the size:
- dropping the "Downloaded files" line would remove roughly 90 tokens;
- the model-line rewording adds roughly 25;
- a changed budget figure moves at most a few tokens.

### 3.5 The R2 code path is not the cause

- **cwd.** Gate (`gate.py:230`) and capture (`capture_sonnet_template.py:135`) both use
  `rc.check_empty_dir(rc.make_empty_dir())` (`reader_call.py:122-140`). That is `mktemp -d
  /private/tmp/obelisk95-reader.XXXXXX`, returned through `realpath`. The path has no symlink in it (`/private/tmp`
  directly), and the gate's `init.cwd` equals the logged `cwd` (`/private/tmp/obelisk95-reader.ctLpQc`). The same
  replacement worked at the capture (the template holds `<CWD>`).
- **Template choice.** `one_call(..., model=MODEL)` (`reader_call.py:265`, `MODEL = 'claude-sonnet-5-5'` at line 62)
  passes `model` to `request_check.check_dir` (line 275) and from there to `load_template(model)`, which uses
  `TEMPLATES['claude-sonnet-5-5']` (`request_check.py:39-40, 110-117`). Had the Haiku template been used, `model:`
  and `params:` reasons would also appear. The only reason given is `system_message_0`.
- **Frozen prompt and user text.** The anchor frame changes only these two, and both passed: no "system block 3"
  or "user text" reason. `normalise()` reads `system_message_0` from `messages[1].content[0]` only
  (`request_check.py:93-94`). The other keys, `messages_shape` ([user,2],[system,1]) and `user_0` among them,
  matched.
- **Date.** `date_of()` found "Today's date is 2026-10-28.", so the date regex matched.
- **Reproduction** (`repro_normalise.py`, scratch). I rebuilt a body from the Sonnet template with the gate's cwd and
  date and ran it through the frozen `request_check.normalise` and `check_body`. The frozen module was imported with
  `python3 -I -B`, so no `.pyc` was written in the run folder.
  - (A) The identical text passes, and its normalised sha256 is `5628520e18838a78…`, the template's own.
  - Variants each give exactly the gate's single reason, `system_message_0: differs from preamble.json`: (B)
    token-budget line removed; (C) budget figure changed; (D) "Downloaded files" line removed; (E) model line
    reworded; (F) cwd through `/tmp`. The check cannot tell them apart. The token count can (3.4), and so can the
    slot (3.1).

### 3.6 Other local state

- Five-hour utilisation was 0.08 and seven-day 0.17 at both calls. Overage was not in use at either.
- `~/.claude/settings.json` (mtime Oct 27 18:31) holds no reminder setting.
- The reader's environment has no `CLAUDE*` variables (`child_env` refuses them).
- `~/.claude.json` is rewritten continuously by every running Claude session (mtime is the present minute). It is
  shared, live state. The reader run does not control it.

## 4. Ranked causes

| rank | cause | likelihood | evidence | would the reader see it? | under A3.1 (e) |
|---|---|---|---|---|---|
| 1 | Client data for (sdk-cli, Sonnet) sets `tengu_lapis_anchor: "off"`. It was first stored during the capture call, after that call had fixed its mode, so the gate's block **lacks the token-budget line** | **very high; all independent lines agree** | slot `at` 22:16:35.775Z inside the capture window, value "off" (3.1); code path (3.2); −23 tokens (3.4); Haiku slot lacks the key (R1's 917 matched) | yes: the line is gone from the environment block the model reads | **a removed line**: not an allowed changed value; to the head, then Will (S5, "the reader sees the text") |
| 2 | A GrowthBook flip of `tengu_foamy_sedgewick` (the "Downloaded files" line removed) between 22:16 and 22:18 | very low | values equal at 05:32Z and 22:18Z; would cost ~90 tokens, not 23 | yes | removed line |
| 3 | The model line reworded (`leanRewrite`: `tengu_temporal_hare`, `temporal_hare` capability) | very low | flags false at both ends; the Sonnet slot has no such key; rewording adds tokens, but the count fell | yes | reworded line |
| 4 | A changed budget figure (the GrowthBook or client-data budget, or `tengu_rippling_tulip`) | very low | budget 15000000 at both ends; a figure change is a few tokens at most, not −23 | yes | **allowed** changed value (named in RESULTS) |
| 5 | Runner pipeline (cwd mask, template choice, date mask, anchor frame) | ruled out | 3.5; the reproduction (A) matches the template sha | — | — |
| 6 | Machine state (date rollover, git probe, shell/OS, proxy, `gh` note) | ruled out | same day in CDT; `check_empty_dir` proves no git repo; the same process environment 2 minutes apart; those notes are set only in remote or proxied sessions | — | — |

**What this means for any further call (prediction from the code and the stored state, not verified by a call).**
While the Sonnet slot holds "off", every R2 call will build its block without the token-budget line. Each will
therefore fail against the current template in the same way. The capture call was the only Sonnet call that could
have shown the line. The condition is checkable with no call: read the Sonnet slot's `tengu_lapis_anchor` in
`~/.claude.json`, read-only. The server can change client data at any time, and a change mid-run would stop the run
(which is what the check is for).

**About the head's own session (brief item 5).** The desktop Opus slots also hold "off", yet the head's context and
this subagent's show a decreasing `<total_tokens>` line. In the code, the only route that overrides client data
without env or settings (none found: no such variable, no `totalTokensReminder` in any process's `--settings`) is
`EJ(model, n)` with a host-supplied budget `n`, which forces "padded-countdown". I infer, without verifying, that
the desktop host passes such a budget and the bare `claude -p` reader does not.

**Can a fresh session start below 15,000,000?** In a one-turn `-p` session the first line shows the full budget,
because nothing has been used yet (the system-prompt section uses the budget itself; the attachment subtracts the
tokens used before it). The budget can still be other than 15,000,000 from the start:
- by env `CLAUDE_CODE_TOTAL_TOKENS_REMINDER_BUDGET` (refused by `child_env`);
- by a `totalTokensReminderBudget` setting;
- by client data `tengu_lapis_anchor_budget`, which is per model and per entrypoint;
- by GrowthBook `tengu_lapis_anchor_budget`;
- by the per-model `tengu_rippling_tulip`, which takes effect only when it is below the budget.
The other modes change the figure too: "countdown" prints the live remaining context window (Sonnet's is
1,000,000, `modelUsage.contextWindow`), and "fixed" prints 5,000,000. None of this depends on the cache. It is
server- and model-keyed configuration. In this case the slot removed the line rather than changing the figure.

## 5. Proposal (not applied): keep a masked diff in the call record

**The smallest change**, in `request_check.py` only. `check_body` gains a `diffs` output. For each key whose
normalised value differs from the template, it stores a unified diff (template to request) of that key's normalised
value:
- string keys are split on newlines; other keys are written as indented canonical JSON;
- the diff has context 1 and is capped at 120 lines and 4,000 characters.

Masking:
- Every line is masked again, although the values are normalised already: the cwd becomes `<CWD>` and any e-mail
  becomes `<account e-mail redacted>`. Date and billing ids are placeholders through `normalise()`.
- Before keeping a diff, the code asserts that it contains no e-mail match (`EMAIL`), no cwd and no `$HOME` path.
  On any hit the diff is replaced by `<withheld: …>`, so the record says it was withheld and why.

`check_dir` puts `diffs` into the detail it already returns. `one_call` already logs that detail as
`request_check` in the call record, so `reader_call.py` needs no change. One more line is worth adding:
`capture_sonnet_template.py` logs the capture call's `usage` (its absence forced the cost inference in 3.4).
Prototype: `proposal_diff.py` (scratch). On case B it yields:

```
"diffs": {"system_message_0": "--- template\n+++ request\n@@ -11,4 +11,2 @@\n \n-<total_tokens>15000000 tokens left</total_tokens>\n-\n Today's date is <date>."}
```

**Optional, also no call:** a pre-call check that records the Sonnet client-data slot's presence, its `at`, and the
`tengu_lapis_anchor` value. That value is a mode word, not personal data. The check would stop if the slot is
missing (a cold session) or if the value differs from what the template was captured under. This would have caught
the cold capture. Whether to add it is a protocol choice.

**Choices this diagnosis does not make (for the head and Will).** The facts each choice turns on:
- **(i) Recapture under the warm slot.** This costs one counted call. `stage_reasons('capture')` refuses while
  `preamble-claude-sonnet-5-5.json` exists, so the head would have to remove the template. The new template would
  lack the token-budget line: a removed line against R1's block, so it goes to Will.
- **(ii) Restore R1's line** by forcing the mode: a `totalTokensReminder: "padded-countdown"` entry in the
  command's `--settings` JSON, which `snn()` takes ahead of client data. That changes the reader's command line,
  so it is a script change.
- **(iii) Accept the absence** as a difference the reader sees: Will's decision.

## 6. What the guard requires to admit any script change

`inforce.py`, frozen as an R2 script:
- `scripts_reasons(word, …, inforce=inforce_commit(REPO))` requires every R2 script and `hashes.json` at `--word`
  to equal its blob at the **in-force commit**. The only exceptions are `request_check.py`'s two key-list lines
  (`VALUE_KEYS`, `PRESENCE_ONLY`, and only towards presence-only) and that file's `hashes.json` entry
  (`allowed_change`, lines 157-179).
- `inforce_commit()` (lines 119-125) is **the first commit in HEAD's history whose v3.0 section starts with
  `IN_FORCE_LINE`**. That is 8cef71a, and it stays 8cef71a in any later history: re-asserting the same line in a
  later commit does not move it.
- `inforce.py` is itself among the scripts compared, so its constants (`IN_FORCE_LINE`, `HEADING`,
  `REVIEWED_COMMIT`, `REVIEWED_SECTION_SHA`) cannot be edited in place without failing its own check.

So any change to `request_check.py` beyond the key lists, or to `reader_call.py`/`capture_sonnet_template.py`, needs
**a new amendment version** with:
- its own section heading and exact in-force line;
- a guard copy whose constants name that section, its reviewed commit and that commit's section sha256;
- the changed scripts committed and reviewed before that amendment's **new in-force commit**, which may change only
  the first block line against the reviewed state;
- re-pinned `hashes.json` and new `--word` runs.
In practice that is a new copy of the runner, the way #95 copied #92, or an amendment that redefines the guard. The
recapture of choice (i) needs no script change: the guard admits it with the template removed and the call counted
(A3.8).

## 7. What remains unverified

- No call was made, so the gate's actual environment text was never seen. Cause 1 is inferred from the stored
  slot, the binary's code and the token count. The direct proof would be the masked diff of section 5 on the next
  call.
- The capture call's 1,512 input tokens are derived from its cost, assuming 2 uncached input tokens and no cache
  read.
- "About 23 tokens" for the token-budget line is not tokenised. There is no offline tokenizer, and none was
  installed.
- The GrowthBook values as they stood at 22:16 are not preserved; only the values at 05:32Z and 22:18Z are.
- That the desktop host passes a budget option (section 4) is inferred from the code.
- `python -m pytest package/tests` and the run folder's own tests were not run. No code was changed, and pytest
  would write its cache into the worktree.

## 8. How to reproduce (read-only)

- Slots and flags: `python3 -I` reading `~/.claude.json` keys `clientDataCacheSlots` (print `at`, `entrypoint`,
  `model`, `data.tengu_lapis_anchor`; never print `oauthAccount` or `org`), `cachedGrowthBookFeaturesAt`,
  `cachedGrowthBookFeatures[<flag>]`, `additionalModelOptionsAnsweredAt`; and `~/.claude.json.backup` for the
  05:32Z state.
- Binary: `ctx.py <claude.exe> "<pattern>" <before> <after> <n>` prints context around byte matches. Patterns used:
  "You have been invoked in the following environment", "Today's date is", "tokens left</total_tokens>",
  "function vnn(" (via `EJ(`), "function yd(", "clientDataCacheSlots".
- Cost fit and token table: the R1 logs above and `gate_log.jsonl`/`capture_sonnet_calls.jsonl` here, with the
  formula in 3.4.
- Normalise reproduction and diff prototype: `python3 -I -B` on the scratch scripts below.

Scratch (session scratchpad,
`/private/tmp/claude-503/-Users-agent-Documents-obelisk-obelisk-repo--claude-worktrees-obelisk-head-2-a53011/b67dc251-92ac-49b1-9f8f-82141317363a/scratchpad/`):
`ctx.py`, `repro_normalise.py`, `proposal_diff.py`, `strings.txt` (the binary's strings, 65 MB).

tracker #95
