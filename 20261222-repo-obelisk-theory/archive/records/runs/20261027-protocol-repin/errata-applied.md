# Errata applied: review.md findings F1 to F6 (tracker #39)

```text
owner: quintus-prime          reviewer: starscream (review.md, pass with changes, at 9186a5a; committed 7b25243)          tracker: #39
applied on: the worktree at 7b25243, uncommitted; the head commits
```

All six findings were applied by the owner. F3 traces to the lead's brief, which the owner followed. The head's follow-up of 2026-10-27 gave the correct quotation.

| finding | what was changed | where |
|---|---|---|
| **F1** G5's limit stated only as a negative, and contradictory | Ident §17.3 now freezes a positive standard. A version may let the gate accept a blob recorded on other files only where each change is one of two kinds:<br>(a) text that never reaches a number or verdict, checked on the parsed source;<br>(b) bit-identical by construction on every input, independently reviewed.<br>Measured equality corroborates but never suffices on its own. Any such acceptance needs Will's own word. The section says how G5 meets (a) and (b), and that a change meeting neither needs the flow test rerun. G5 is now "bound to the v5 pins": it does not carry into a later version unless restated, and it does not chain. The sentence "It is not a precedent for executable changes" is removed; its content about the carry check is kept as "The evidence is on the final files". The selftest list adds a recorded flow.py at any other id. Flow §13.3 points to the standard and to Will's word. | ident §17.3, §17.5; flow §13.3; RESULTS.md |
| **F2** V1(a) cited as a backstop it cannot be; lapse clause without a detector | Ident §17.2 cites the cache identity as evidence. Rebuilt on the v5 files, the sector cache hashes to 5ec09901ab5199ccddd8946c2c515a40c839dfb9, equal to the blob both v4-era runs logged (`20261025-ident-test/run.log` and `20261025-ident-test-v4/run.log`, line 3). The sentence naming V1(a)–(d) as a check now says they cannot see a difference between v4 and v5. Ident §17.3 freezes the detector: after J0's grid build, the v5 driver logs the cache's `git hash-object`. Any other value means G5 has lapsed, the run stops after J0, and the lead takes both protocols back to scoping. This is a driver change for ratchet, listed in the Mechanism paragraph with its selftest. | ident §17.2, §17.3; RESULTS.md |
| **F3** authority misattributed | Both status lines now quote the earlier re-pins' authority. The flow v3 authority is Will's "Yes, put the fix and the identifiability protocol on main, re-pin the protocol, and start the motion test" (2026-10-24). The last re-pin, flow v4, rests on his "Yes: fix the three numerics defects, re-date the protocol, and rerun only the affected jobs." (2026-10-25). The ident status line also says that its own re-pin, v3 (§15), was issued at the lead's request within that chain. | flow §13 status; ident §17 status; RESULTS.md |
| **F4** the question to Will bundled two decisions and paraphrased his ruling | Rewritten as two numbered questions in plain words:<br>1. Move both test plans onto the tidied files (nothing in the numbers or rules changes).<br>2. Count the earlier results as still holding on the strength of the record that the numbers are the same to the last digit, or rerun the motion test first (about 37 minutes, about 3 hours of computing).<br>His 2026-10-24 answer is quoted as "okay agreed", with the question it answered. | RESULTS.md |
| **F5** recheck commit | "recheck pass at c0f5c20" now reads "the recheck (pass) reviewed 4139367, and c0f5c20 records it; the package is identical in the two commits". Checked: `git diff --stat 4139367 c0f5c20 -- package` is empty. | flow §13 reason; ident §17 reason |
| **F6** "and nowhere else" | Flow §13.4 now says a v5 run would differ from the v4 record in the strings, in run times and in other text fields, such as the `scope` strings of the reversed and R4b readings, which `compact_reading` drops. It would differ "in no number or verdict". | flow §13.4 |

The two review sections (flow §13.5, ident §17.5) now cite review.md and this file instead of recommending a review.

## Checks after the errata

- **Cache rebuild, reproduced by the owner.** Command: `/usr/bin/python3 records/runs/20261024-ident-protocol/build_cache.py 0.005 0.005 1.9 5 <scratchpad>/cache-v5.bin`. The package resolved to this worktree, at the v5 blobs. Result: 75,438 nodes, 42,159 needing quadrature, 64.6 s wall. `git hash-object` gives **5ec09901ab5199ccddd8946c2c515a40c839dfb9**, equal to the reviewer's rebuild and to the 5ec09901ab51 logged by both v4-era runs. The cache file stays in the scratchpad and is not committed.
- **`verify_repin.py`** gained section 6 (the logged cache blobs, and an optional built cache to hash). It was rerun with the rebuilt cache, exit 0, "RESULT: OK". `verify-output.txt` is replaced. Sections 1 to 5 are unchanged: all twelve pins are at the v5 ids at c0f5c20, HEAD and the worktree, and main still has polar.py 2cfb7bebe382.
- **Edits.** No criterion, start, grid, stop rule, decision rule or budget was changed by the errata. The changes are confined to the v5 sections, plus RESULTS.md and this file.
- **Not done.**
  - No starscream recheck of the errata.
  - No driver change; the cache check and G5 remain ratchet's.
  - Neither protocol was run.
