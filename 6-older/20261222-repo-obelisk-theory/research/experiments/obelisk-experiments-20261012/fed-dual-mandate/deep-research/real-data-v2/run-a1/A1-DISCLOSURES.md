# Run A1: disclosures for the report

Written 2026-10-15 by the Hermes Desktop session `20261015_144153_0325c7` while A1 was still running, before any aggregate existed. Each item is backed by the ledger (`../../DECISIONS-AFTER-RESEARCH.md`) or a file named here.

## Run conduct
1. **Interruptions.** A1 ran in three segments:
   - Will's pause at about 15:10 UTC;
   - the resume on Will's order at 19:47 UTC;
   - a gateway restart during a standing install at about 20:22 UTC, then a launchd resume at about 20:26 UTC.
2. **Interrupted attempts that are not D78 retries.** Each folder is kept unchanged, and each resend used identical bytes:
   - Anthropic INS-122 and OpenAI INS-002, stopped by the pause (`paused-attempt-1/`);
   - OpenAI INS-020, cut by the restart (`interrupted-attempt-1/`).
3. **Replies taken from disk, not sent again:**
   - DeepSeek INS-163, paid before the pause and validated at resume;
   - Anthropic INS-182, which finished after its runner was killed and was collected with the runner's checks.
4. **Concurrency.** OpenAI ran as a third loop for about 7 minutes on Will's "yes go" (1560306789776359476). Every other segment ran at most two loops.
5. **Runtime.** The runner, prompts, packets and validator did not change. The Hermes runtime under the loops (credentials and transport helpers) changed between segments through separately authorized installs: 4c208e85, then 664150b4, then 683c1686.
6. **Admission.** Reopened at resume on the existing allocation `real-data-v2-a1` (USD 4.00 counted from USD 0.68845). The runner's `open` was not used, because it restarts the count.

## Cost
7. **DeepSeek:** USD 3.35581 for 187 requests, with no retries. That is within the USD 4.00 cap and the 200-request limit.
8. **OpenAI (Codex) and Anthropic (Cursor):** subscription routes. They report tokens, not a dollar invoice; unknown is not zero. Plan quotas could not be read before the first request.

## Measurement
9. **Citation check.** The sealed validator checks citations only for Q1, Q2-main and SUB answers. The Q3–Q8 term answers are not checked against cited spans, although §0 asks for citations on every positive answer.
10. **Controls.** INS Q1 and Q3–Q8 have no keyed controls (D93 gap), so only agreement (α) gates them. Where α is not estimable, their values are kept and labelled.
11. **Term schema.** The term answers used reader-chosen key names. They are mapped to the protocol options by a mapping declared before aggregation (`aggregate_a1.py` E4). Unmapped answers are counted.
12. **Recognition (D89).** Recognition is recorded only and excludes nothing. At the pause, Anthropic answered "yes" in 104 of 122 batches, so blinding is not demonstrated.
13. **Value masking (D101).** The reported over-masking rate is 39%.

## Identity this pass (D100)
14. **Communications.** Identity is verbatim only: the same text, attribution and conditions. No replacement links are inferred; replacement comes only from the clocks.
15. **Act keys.** Acts are keyed by exact names from a lexicon audited on source text (K2, K2b):
    - Renamed aggregates (M-1A and M-1B, later M1) are different contents.
    - Names taken from the package are flagged.
    - The second-custodian check of act descriptions is open.
16. **Reader-judged identity** is a later, funded sensitivity.
