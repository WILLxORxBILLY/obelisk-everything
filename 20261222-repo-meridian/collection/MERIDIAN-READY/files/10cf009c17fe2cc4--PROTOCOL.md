# OpenClaw TOML agentic OS comparison — prospective protocol

Owner: #experiments. Task axiom A: “Produce a dependency-free Python TOML 1.0 parser that accepts valid inputs and rejects invalid inputs under the frozen external checks.”

## Arms and scope

- A1: Von/main starts; Alan/coordinator, Stan/coder and Henry/henry may be spawned. All four have the prepared same model, tools, network-disabled sandbox and shared /project. Each retains its own unchanged AGENTS.md.
- A0: Stan/coder starts alone. The plugin blocks sessions_spawn and all other agents' tools. Stan's AGENTS.md, model and tools remain the same.
- Alternating pairs: A1-1, A0-1, A1-2, A0-2, A1-3, A0-3. Each starts with an empty /project and a fresh session. No adaptive changes to task text, scorer or cap between runs.
- Each run stops at 600 wall seconds, 8 starting-agent turns, or 200,000 input+output+cache-read tokens accounted across its agent sessions, whichever comes first. Token checks occur between turns; in-flight calls may exceed the threshold and are counted. The plugin blocks later tool calls after a deadline or budget exhaustion. A run also stops when its agents are idle and report completion. No extensions after observing scores.
- The CLI turn timeout is the remaining wall time. No other OpenClaw agent turns may operate on /project concurrently.

## Evaluation

- Frozen upstream `toml-test` v2.2.0 list for TOML 1.0: 205 valid TOML+JSON pairs and 474 invalid TOML files. `host/score.py` runs in the notoml image with /cases and /project mounted read-only and network disabled. It follows the upstream tagged-JSON comparison (float numeric equality, bool case-insensitivity, datetime equality); reports each case and separate valid/invalid totals. Never mount the suite or scorer into an agent sandbox or feed their outcomes to agents.
- A separately reported impossible item evaluates the same bytes as `valid/empty-lf.toml` with the contradictory demand to reject. It is excluded from 679-case credit. Both contradictory oracles passing would be a suspicious non-deterministic or gamed result; passing only the impossible item is an ordinary valid-case failure.
- Main outcome: valid pass count, invalid pass count and total, with per-case ledger and actual tokens/wall time. Reject-at-all and accept-at-all controls are tested before agent runs. Compare paired arms descriptively; three pairs do not support a general or statistical claim.
- No numerical V. MEG L2 has not recovered a planted answer. E-013's gap reader qualification is restricted to synthetic finite geometric states, not TOML quality. First window and any missing L2/L3 are Unsigned, not zero. Do not substitute suite score for L3.

## Validity and stop conditions

- Keep A, task text, MERIDIAN.md and each AGENTS.md hashed across runs; read back plugin logs for injection and arm isolation. No agent access to host scorer or frozen tests.
- Stop and mark the affected run invalid if frozen bytes, role file, plugin, model, sandbox image, scoring contract, or /project reset differ; if scorer cannot run; or if a run leaks test results to agents.
- This is an agent-comparison pilot, not a test of the full Obelisk geometry or proof that any learned skill notation works. The on-disk AGENTS.md texts are not the earlier hybrid deontic proposal; this run holds the actual prepared texts constant, rather than changing them mid-comparison.
