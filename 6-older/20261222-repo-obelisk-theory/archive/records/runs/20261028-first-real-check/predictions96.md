# Predictions for the restarted second-reader gate (tracker #96; PROTOCOL.md, Amendment v4.0; the run is tracker #95)

Written by quintus-prime on 2026-10-28, desk only, against HEAD 4a5a781: after the capture call and the stopped first
gate call existed (both are named below as known facts, not predicted), before any call under Amendment v4.0. To be
committed by the head in the reviewed state, before the gate restarts (A4.6 (b)), and pinned by sha256 in the guard
(A4.5 item 5). If any call under v4.0 exists by the time of that commit, every item is marked "made after the outcome
existed" and not scored.

These are the owner's odds, not findings. Ranges, not points. **Coin flip** marks a range that reaches 50% or sits
within 40-60%, as in predictions91.md. Scoring: by #95's RESULTS.md and starscream's review, item by item, held or
missed, with no edit to this file after its commit. An item conditional on an event that does not happen is void.

## Known before this file, not predicted

- Calls spent: 2 of 1,078 (the capture call at 22:16:37Z; the stopped gate call on `gate:v1:x0630` at 22:18:37Z).
  Counted seconds: 6.973 (4.335 + 2.638).
- The stopped call failed `request_matches_preamble` on `system_message_0` only; its input was 1,493 tokens against
  about 1,516 for a matching request (DIAGNOSIS.md §3.4).
- The Sonnet client-data slot holds `tengu_lapis_anchor: "off"`; the server's general budget was 15,000,000 at 05:32Z
  and at 22:18Z (DIAGNOSIS.md §3.1, §3.3).

## (a) The first gate call under the setting

| # | prediction | odds or range | basis |
|---|---|---|---|
| a1 | the first gate call passes the request check against the kept template (S0 does not fire) | **75-90%; central 83%** | DIAGNOSIS.md's lines agree on one cause: the slot's "off" written inside the capture window, the code path that puts the `totalTokensReminder` setting ahead of client data, and the 23 missing tokens, the size of the token-budget line; the same `--settings` string already switches the plugins off on every logged call, so flag settings are read under `--setting-sources ''` |
| a2 | S0 fires because the key is not honoured on this path, so the line is still absent | 5-10% | inferred from the code, not seen |
| a3 | S0 fires because of a second difference the withheld diff hid (for example from `silent_turn_reminder`), beyond the line | 3-8% | the effect of that key is not known |
| a4 | S0 fires because of a server change since 22:18Z (the budget figure, the "Downloaded files" line, the model line's wording) | 2-5% | those flags were equal at 05:32Z and 22:18Z |
| a5 | S0 fires because the setting changes a recorded request-parameter value (`betas` and the like) | 1-3% | the setting is about one text line |
| a6 | if S0 fires, the masked diff is kept, not withheld | 85-95% given S0 | the environment block holds only placeholders after normalisation |
| a7 | given a1, every later call of the gate (39 more if G0 passes on version 1) also passes the request check | 93-99% | the mode is fixed per fresh process; the budget is the server's general setting |
| a8 | the budget figure reads 15000000 on every call of the replicate that writes the line | 95-99% | a one-turn session shows the full budget |

## (b) predictions94.md

If a1 holds, every remaining row of predictions94.md stands unchanged, is scored as written, and no row of it is
edited. Already scorable from the record, for #95's RESULTS (the owner's reading, the scorer decides):

- S0.1 (still 2.1.311 at the capture): held. S0.2 (the model accepted, every condition held): held. S0.3 (one
  body, masked, template written): held. S0.4 (the capture's diff shows only the allowed differences): held.
  S0.5 and S0.6 (a parameter difference only; a text difference at the capture's diff): did not occur. S0.8 and S0.9
  (a stop at (b) or (c)): did not occur.
- S0.7 (the capture's reply parses): the capture record holds no parse field; scorable only if the record shows it.
- The stopped first gate run is an **unpredicted event**: no row of predictions94.md gave a request-check stop at the
  gate (S0.6 was about the capture's diff, and did not occur there). It is named beside S1.x and S2.1, which are
  scored on the restarted gate and on the replicate's final outcome.
- S8.2 (median latency 8-22 s) and S8.6 (notional cost $8-25) are scored at the end of the run. Noted, not
  predicted: the two calls so far took 4.3 s and 2.6 s, and the capture's measured cost ratio was 16.5 with 105
  output tokens against R1's 785, so both rows may miss low. S8.7 (no key and no overage) has held on both calls.

If a1 fails, the replicate stops at S0 and predictions94.md's gate, reads and verdict rows are void unless Will
restarts it.

## (c) The usage window

| # | prediction | odds or range | basis |
|---|---|---|---|
| c1 | at the restart's first call the five-hour utilization reads under 0.50 | 80-95% | 0.08 at the capture and at the stopped call (resets 2026-10-29T02:10Z); the seven-day utilization was 0.17 (resets 2026-11-04T05:00Z) |
| c2 | the seven-day utilization reads under 0.40 at the replicate's last call | 75-92% | 0.17 at the capture; R1's whole run moved it by 0.01; the measured cost ratio of 16.5 suggests the replicate moves it by several hundredths, if the allowance is weighted as the cost figure is (not known) |

tracker #96
