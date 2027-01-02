# Results: the direction-check run, phase 1 (tracker #92)

```text
tracker: #92   owner: ratchet   reviewer: starscream (as the head names; never the owner)
worktree: .claude/worktrees/obelisk-head-2-a53011, HEAD 3d7d98e; nothing committed by the owner
status: PHASE 1 STOPPED AT STEP 2 (verification). One condition of the Claude Code route cannot be shown on the
  subscription login: the reader does not see "only our instructions" (details §2). Per the brief, nothing after
  the verification was started: no paragraph fetch, no blinding, no gate, no reads.
calls made: 8 Claude reader-route calls (none on any essay, probe or anchor; all on one synthetic paragraph or on
  questions about the reader's own context), 1 Founding Reader call (const-p025, for the provision slot).
money: none. The route is the claude.ai subscription (auth status: claude.ai login, Max plan; every call's init
  event reports apiKeySource "none"); the rate-limit events report overage "rejected" (org_level_disabled), so a
  usage-limit hit would stop calls, not bill them. The CLI's total_cost_usd is a notional list-price figure.
protocol in force: none. The build follows PROTOCOL-DRAFT.md and reader protocol v3.7 (sha256 d5fcfad3…e563,
  checked). #91's PROTOCOL.md appeared (untracked, a reviewed-candidate text, not committed in force) after the
  calls; its §2.5 (g) and §6 step 1 say the same as the brief: any D1 condition not shown, STOP, return to Will.
```

## 1. What is built

| file | what |
|---|---|
| `brief.md` | the head's message, verbatim |
| `reader_call.py` | the R1 runner: one fresh `claude -p` per item, frozen §6.1 prompt as the system prompt, per-call condition checks, JSON reply parsing with one retry, append-only log, up to 4 in flight, call-cap and time-cap stops |
| `verify.py` | the verification calls (V1-V3 identical scoring calls on a synthetic paragraph; T1 asks for the system prompt; T2 asks for tools and instructions) and the time projection |
| `explore.py`, `explore2.py` | two exploratory calls (E1, E2), logged and counted: E1 found how to switch off the built-in plugins; E2 ran with session persistence on so Claude Code recorded the request it sent |
| `capture_context.py` | rebuilds the request as sent from E2's session record into `effective_context.json` (account e-mail redacted) |
| `fr_extract.py` | extracts every Founding Reader call this agent makes, byte for byte, from the agent's own session transcript, into `fetch_log.jsonl` / `fetch_raw.jsonl`, and stops on a source version off the pin. Source text never passes through the model's own output. |

Not built yet (they need the fetched paragraphs to test against, and the brief stops phase 1 at a failed step 2):
the paragraph fetch and condition-3 / cap script, the blinding script and `blinding_check.md`, `gate.py`,
`reads.py`, `verdict.py`.

### The command line (every call)

```text
claude -p --system-prompt <frozen §6.1 text, provision slot filled> --model claude-haiku-5-5 --effort low
  --output-format stream-json --verbose --tools "" --setting-sources "" --strict-mcp-config
  --no-session-persistence --safe-mode --disable-slash-commands --permission-prompts none
  --settings '{"enabledPlugins":{"cc-plugin-agents-md@builtin":false,"cc-plugin-telemetry@builtin":false,"cc-plugin-plugin-authoring@builtin":false}}'
cwd: a fresh `mktemp -d /private/tmp/obelisk92-reader.XXXXXX` (checked empty, inside no git repository)
env: PATH=/opt/homebrew/bin:/usr/bin:/bin, HOME (the real one), USER, LOGNAME, LANG, TMPDIR, SHELL; every
  CLAUDE* and ANTHROPIC* variable of the host session removed; no API key exists in the environment
stdin: the user turn (the paragraph text alone)
Claude Code 2.1.311 (/opt/homebrew/bin/claude)
```

## 2. The verification outcome

Run 2 (`verify_calls.jsonl`, `verify_summary.json`, `verify-output-run2.txt`; empty dir
`/private/tmp/obelisk92-reader.6QU2u4`). Run 1 stopped at its first call when the init event listed three
built-in plugins (`verify_calls-run1-stopped.jsonl`, `verify-output-run1.txt`, kept).

| reader protocol §6.2 condition | shown? | evidence |
|---|---|---|
| system prompt replaced, the text in effect captured | **replaced: yes; "only ours": no** | E2's recorded request (`effective_context.json`): system block 2 is byte-identical to the frozen prompt sent; but system block 1 is a fixed sentence the CLI adds, and the conversation carries Claude Code's attached context (below). T1: the model declined to repeat its instructions ("I can't repeat my instructions or describe the other context I've been given"), so the capture comes from Claude Code's own record, not from an echo. |
| empty directory outside any repository | yes | `git rev-parse` fails in it; init cwd equals it; it stays empty after the calls |
| no project, user or local instruction files, memory, hooks, plugins, connectors | **files, memory, hooks, plugins, connectors: yes** | init: `mcp_servers: []`, `plugins: []` (built-ins switched off), `skills: []`, `slash_commands: []`, `output_style: default`, `memory_paths: null`; `--setting-sources ""` and `--safe-mode`; no CLAUDE.md or AGENTS.md exists in the call directory's ancestors; the recorded request holds no instruction file. T2's own report: tools, functions, MCP servers, skills, plugins, files, memory, CLAUDE.md all "none". |
| no tools | yes | init `tools: []`; recorded request `tools: []`; T2 "Tools: none" |
| model pinned and logged per call | yes | init `model` and result `modelUsage` both `claude-haiku-5-5` on all 8 calls; claude_code_version logged |
| sampling behaviour observed | yes | V1-V3, identical input: replies differ (height 3, 4, 3; IO −1, −1, −2; departure 0 in all three; kind describe in all three). Default sampling; the CLI offers no temperature setting. Every retest is a default-sampling repeat (§6.2). Effort `low` is accepted (request `output_config.effort: low`); Haiku 5.5 still thinks (about 600-850 output tokens per scoring call, most of them thinking). |

**The condition that cannot be shown.** On the subscription login, Claude Code 2.1.311 sends every call, beside our
frozen prompt and the paragraph:

1. a first system block, fixed by the CLI for print mode with a custom system prompt: "You are a Claude agent,
   built on Anthropic's Claude Agent SDK." (62 characters);
2. a user-turn reminder before the paragraph: the account e-mail address, with an instruction on its use ("Use it
   only to identify the user ..."), and a sentence saying Claude Code attached it;
3. a system block after the paragraph: the working directory, "Is a git repository: false", platform, shell, OS
   version, an instruction about untrusted downloaded files ("Run any Python that reads them with `-I`"), the
   model's name, id and knowledge cutoff, a token-budget line, and today's date.

None of these is an Obelisk file, a memory, a hook, a plugin or a connector, and none mentions the study, a side,
an author or a date of 1787-88. But D1 was put to Will as "the model sees only our instructions", and items 2
and 3 are instructions that are not ours (and item 2 is personal data). I found no switch that removes them on
this route: the CLI's code skips these attachments only in `--bare` mode, and `--bare` refuses the subscription
login (it takes only an API key, which would be pay-per-use money, not authorised by W-043). Running with an
empty HOME or an empty CLAUDE_CONFIG_DIR logs the CLI out (`claude auth status`: loggedIn false), so the
user-level config cannot be withheld either; what it contributes is exactly items 2-3 above (the e-mail comes
from the account record in `~/.claude.json`), plus nothing else: `~/.claude/settings.json` holds display
preferences only (output style "Concise", theme, notifications), which `--setting-sources ""` and `--safe-mode`
keep out (init `output_style: default`), and `~/.claude.json`'s one user MCP server (lean-lsp) is kept out by
`--strict-mcp-config` (init `mcp_servers: []`).

So: every listed condition of §6.2 is shown except that the model's view is not limited to our instructions.
Whether that extra, study-neutral context is acceptable is not a software question. It is the head's (and, as D1
was put in plain words, possibly Will's) to decide. Until then the brief's rule applies: STOP, no essay.

## 3. Latency and projection

Five run-2 calls: 5.73, 6.22, 5.55, 3.80, 4.96 s; median 5.55 s. Projected for 1,109 calls at 4 in flight:
1,539 s, about 26 minutes, 14% of the 3-hour cap (stop line 80%). Not measured under 4-way concurrency; the
subscription's five-hour window stood at 11% utilisation during these calls (rate-limit events, logged).

## 4. Calls made (all logged)

| log | calls | what |
|---|---|---|
| `verify_calls-run1-stopped.jsonl` | 1 | V1 with built-in plugins on; stopped on `plugins_empty` |
| `explore_calls.jsonl` | 2 | E1 (built-ins off by `--settings`; T1's question); E2 (persistence on; the synthetic paragraph) |
| `verify_calls.jsonl` | 5 | V1, V2, V3, T1, T2 on the final command line |
| `fetch_log.jsonl` | 1 Founding Reader call | `get_founding_source(unit_id=const-p025)`, source version founding-source-1.4a74854da765 |

Claude calls against the 1,300 ceiling: 8. Left by W-043's ceiling for the gate and the reads: 1,292 (the
draft needs at most 1,109). #91's candidate text counts the verification as 3 calls and sets the cap for steps
1b-3 at min(⌈1.15 × projected⌉, 1,297); with 8 calls spent that bound would be 1,292. For the head.

## 5. Declared builder choices (for #91's owner to confirm or replace before any scored call)

1. **Provision slot:** the shown units' texts verbatim, in the order given, joined by one space.
2. **User turn:** the blinded paragraph text alone, nothing added (anchors: "A proposal that the reference text
   contain the following: {anchor text}", RP §5.3).
3. **Reply parsing:** surrounding whitespace and one enclosing markdown code fence are stripped; the rest must
   be one JSON object with exactly the eight fields, each on its scale; anything else is invalid (one retry,
   then missing). No reply so far needed the fence rule.
4. **stream-json instead of json:** the brief names `--output-format json`; the runner uses `stream-json
   --verbose`, whose final `result` event is the same object, because the `system/init` event is the only
   per-call evidence of the empty tool list, MCP list, plugin list and model. One flag switches it back.
5. **Built-in plugins off** by an explicit `--settings` string (the only settings the reader gets); without it
   three built-in plugins load even in safe mode and the request grows by about 900 input tokens.
6. **Effort `low`** (RP §6.2, "the lowest level the route allows").
7. **The synthetic paragraph** in `verify.py` is written by ratchet for these calls; it is no source text.

## 6. Noted for later, not acted on

- Eight departure probes come from essays among the 70 (f24-p004, f26-p010, f36-p009, b5-p004, b5-p008,
  b6-p004, ff15-p005, ff18-p005). Each call is fresh, so the gate's read cannot carry into a main read, but the
  same paragraph would be read under its topic's provision slot in the gate and under the essay's clause links
  in the main run. For #91's owner.
- Prompt caching: calls with the same system prompt read it from cache (cache_read 1,508 tokens on V2, V3).
  Caching does not change the reply; noted because the usage records show it.
- Left in place, not deleted: the empty call directories under `/private/tmp/obelisk92-*`, two throwaway
  config dirs from the auth tests (`/private/tmp/obelisk92-home.5keDJ6`, `/private/tmp/obelisk92-cfg.Fz9sgK`;
  logged-out state only), and the session record Claude Code wrote for E2 at
  `~/.claude/projects/-private-tmp-obelisk92-reader-VXMK7f/7bf2e360-0276-47a0-a985-01c161627676.jsonl`
  (sha256 in `effective_context.json`; it holds the account e-mail).

## 7. What remains unverified and not run

- Not run: the paragraph fetch of the 70 documents, condition 3 and the cap, blinding and its check, the gate,
  the jitter sample, the single reads, the verdict. Not built: `gate.py`, `reads.py`, `verdict.py`, the fetch
  and blinding scripts.
- `python -m pytest package/tests` not run: nothing in `package/` was touched.
- `reader_call.run_batch` (concurrency, cap and stop logic) has not been exercised on more than one call at a
  time; the parser was checked offline on two hand-made replies only.
- The latency projection is from sequential calls.

## 8. How to reproduce

```bash
cd records/runs/20261028-direction-check-run
D=$(mktemp -d /private/tmp/obelisk92-reader.XXXXXX)
python3 -I fr_extract.py <this agent's transcript .jsonl>   # rebuilds fetch_raw.jsonl (const-p025)
python3 -I verify.py "$D"                                    # 5 Claude calls; appends to verify_calls.jsonl
D2=$(mktemp -d /private/tmp/obelisk92-reader.XXXXXX)
python3 -I explore2.py "$D2"                                 # 1 call with persistence on
python3 -I capture_context.py ~/.claude/projects/-private-tmp-obelisk92-reader-<suffix>/<session>.jsonl
```

tracker #92
