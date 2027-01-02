# Review: v5 re-pin of the flow and identifiability protocols, and gate rule G5 (tracker #39)

```text
reviewer: starscream          owner: quintus-prime          lead: the Obelisk head session          tracker: #39
reviewed: 9186a5a405975ec8c5f82f2a58488120e11741d0 (branch claude/obelisk-head-handover-a8d468, "Protocols (#39): ...")
inputs: c0f5c20 (#34 package), records/runs/20261026-software-housekeeping/, records/runs/20261025-flow-test-rerun/,
        records/runs/20261025-ident-test-v4/, both protocols at 9186a5a^ (= main 779d15c for these files)
verdict: PASS WITH CHANGES (6 findings: 4 to fix before Will is asked, 2 nits)
```

## Summary

The re-pin is correct. I confirmed every pinned blob id, that only the three named files moved, and that the
amendments only add text. Neither amendment changes any criterion, start, grid, stop rule, decision rule or budget.
G5 is narrow in the way that matters most. Its table names exact ids, so a later commit that moves flow.py to any
other blob fails both the driver's own pin check and the gate. But the text that is meant to stop G5 being reused
for a weaker case is written as a negative, and it contradicts itself (F1). The rule's lapse condition also has no
scheduled check, and §17.2 names V1(a) as a backstop when V1(a) cannot detect a difference between v4 and v5 (F2).
There is a free and complete check for the part of the decision side that #34 did not measure. I ran it, and it
passes: the sector cache rebuilt on the v5 blobs is byte-identical to the v4 run's cache (blob 5ec09901ab51).

## What I reran

1. **`verify_repin.py`** (`/usr/bin/python3`), run at the tip. It exits 0, and its output is byte-identical to the
   committed `verify-output.txt`.
2. **Blob ids.** All twelve pins agree at c0f5c20, HEAD and the worktree. On main (779d15c), flow.py is
   694ee7f4f492, worlds/flow_world.py is cb0d33e1a421 and polar.py is **2cfb7bebe382**. That polar.py id is
   neither the v4 nor the v5 pin, which confirms the owner's claim. Both v4 runs' `run.log` lines record the full
   v4 package set.
3. **Whole scope.** `git diff --name-only` from ee902c3 to c0f5c20 under `package/src` lists exactly flow.py,
   polar.py and worlds/flow_world.py. The same holds from 20830bb, where the side pins are also unchanged.
   `package/src`, `20261024-ident-protocol/` and `_load.py` are all unchanged from c0f5c20 to HEAD, apart from
   PROTOCOL.md. The package is also unchanged from 4139367 (the recheck's commit) to c0f5c20, and polar.py is
   unchanged since 2212968.
4. **"Identical by construction" (item 2).** I read the raw `git diff` of each pair of blobs.
   - worlds/flow_world.py cb0d33e → f2e499c changes two docstring hunks only.
   - flow.py 694ee7f → e95d533 changes docstrings, comments, `LAW_STATUS` and the two `ACTIVATION_STATUS` values,
     and nothing else. The AST diff shows the same three constants.
   - polar.py 18dc8c6 → 2cfb7be changes a docstring only.
   - polar.py 2cfb7be → d218bc2 builds `_OMEGA_HORNER = tuple(reversed(_OMEGA_SERIES))` and
     `_E_HORNER = tuple((1.0 if k % 2 else -1.0) / (2 * k + 1) for k in range(_E_TERMS, 0, -1))` at import. The
     loops then read these tuples. The expression and the range are the same as before, so `acc * u + c` meets the
     same doubles in the same order.
   - Nothing in the package or the drivers mutates `_OMEGA_SERIES` or `_E_TERMS` at run time. Only tests and the
     #34 review's mutant scripts touch them. So "built once" does not hide any state that varies between calls.
   - Nothing reads `__doc__` on any computing path.

   The claim holds for all three files.
5. **Where the status strings go.** They reach `law_status`, `activation_in_law`, `FlowRun.law_status` and the
   normalization `scope`. `window.assess` only checks that `scope` is non-empty (window.py:357-367). The driver's
   `compact_reading` keeps `law_status` and `activation_in_law` as text and drops `scope`. No branch, number or
   criterion reads them.
6. **lik.py's integrator copy (item 7).** `lik.py` imports only `regions.gap_one_cell` from the package (lik.py:37).
   flow.py's executable change is limited to the three string constants, and the integrator does not read them.
   The argument holds.
7. **Append-only (item 4).** In `git diff --numstat 9186a5a^ 9186a5a`, every file shows 0 deletions. The protocol
   files at 9186a5a^ are identical to main's. Besides the appended §13 and §17, the only additions are one
   `pending:` line in each header block.
8. **The driver refuses today.** On this tree, `run_ident.check_pins()` from the v4 driver returns the three
   mismatches, as the status line says. `check_gate()` returns no problems (v4 pins against v4-recorded blobs).
9. **The adversarial case (item 1).** Suppose a future housekeeping commit moves flow.py to a new blob X with a
   claim of identity backed only by measurement. The v5 `PINS` refuse X at start, and G5's table does not contain
   X, so neither the start nor the gate passes under v5. To run, a new version would have to re-pin. The question
   is what that version's text must meet. See F1.
10. **The decision side that #34 did not measure (my own check).** I rebuilt the sector cache on the v5 blobs. I
    used `build_cache.build(0.005, 0.005, 1.9, 5)`, the driver's `GRID_ARGS`, with the worktree package and
    `/usr/bin/python3`. The output went to the scratchpad and nothing was written to the repo. It covers 75,438
    nodes, 42,159 of which need quadrature. Its `git hash-object` is **5ec09901ab5199ccddd8946c2c515a40c839dfb9**,
    the same as the cache blob both v4-era ident runs logged (`run.log` line 3: `5ec09901ab51`). The whole sector
    grid that the forward model reads is therefore byte-identical under v5.

## Findings, ranked

**F1 (required; medium). G5 states what it will not cover only as a negative, and that negative contradicts the
rule.** §17.3 says G5 "is not a precedent for executable changes". But G5 accepts polar.py
2cfb7be → d218bc2, which *is* an executable change. It is accepted because it is bit-identical by construction.
Under the item 9 case, nothing in the text says what evidence a later version needs before it may accept an older
recorded blob at the gate. The text says only "until a new version re-pins with its own evidence". That leaves room
for a v6 that copies G5's form for flow.py → X and cites the 2.6-million-value measurement style as its support.
The only thing that argues against it is a sentence in "Why not a rerun", and that sentence is a rationale, not a
rule. Replace the non-precedent sentence with a positive standard, frozen in §17.3, covering four points:
- A later version may accept older recorded gate blobs only for files whose change is either:
  - (a) docstrings, comments, or constants shown not to reach any number or verdict, verified at the parsed-source
    level; or
  - (b) bit-identity by construction on every input, independently reviewed.
- Measured equality on finite grids corroborates, but never suffices on its own. Any such acceptance needs its own
  word from Will.
- G5 is bound to the v5 pins. It does not carry into a later version unless that version restates it. It does not
  chain: no recorded v4 blob is accepted for a later pin through v5.
- The driver selftest should include a recorded set with flow.py at any other id and expect a gate failure. The
  owner already proposes this for polar.py 2cfb7bebe382.

**F2 (required; medium). The lapse condition has no detector, and §17.2 cites V1(a) as a backstop it cannot be.**
§17.2 says the sector decision side "rest[s] on the construction argument" and that "in any v5 run, V1(a) rechecks
200 grid nodes against the package bit for bit". In a v5 run, J0 rebuilds the cache from the v5 package, and V1(a)
compares that cache with the same v5 package. It is a check within one version and cannot see a difference between
v4 and v5. A real check costs nothing. The cache build is deterministic: two v4-era runs logged the same
5ec09901ab51. My rebuild on v5 gives that blob (rerun item 10).
- Correct the V1(a) sentence.
- Cite the cache identity as evidence. The owner should reproduce it, or cite this review.
- Freeze it into G5's mechanism. The v5 driver logs the J0 cache blob and requires it to equal 5ec09901ab51. If it
  differs, G5 has lapsed: the driver stops after J0 and the lead takes both protocols back to scoping.

The lapse clause then has at least one trigger that actually runs, on the part of the decision side that the #34
measurement did not reach.

**F3 (required; low to medium). The authority being quoted is misattributed.** Both status lines present Will's
2026-10-24 words ("Yes, put the fix and the identifiability protocol on main, re-pin the protocol, and start the
motion test") as the authority of the *last* re-pin. Flow §13 says "as the last re-pin was: v3 (§11) was made on
Will's word". The last re-pin of the flow protocol was v4 (§12), and its authority was Will, 2026-10-25: "Yes: fix
the three numerics defects, re-date the protocol, and rerun only the affected jobs." The identifiability protocol's
own re-pin is its §15. The lead's brief introduced the error, and the owner followed it. In a status line about
authority this should be exact. Say "as the earlier re-pins were", and quote both dated words. Alternatively, quote
the 2026-10-25 words as the last.

**F4 (required before Will is asked; low). The draft question to Will.**
- (a) It bundles two separate decisions into one yes/no: updating the test plans to the new file versions, and
  counting the earlier results as holding for them. The second is G5, the only new part. The alternative, a rerun
  of about 37 minutes wall time and about 3 core-hours, is not offered. Will therefore cannot choose "re-pin, but
  rerun". Put them as two numbered questions in plain words, and state the cost of the rerun.
- (b) "what you agreed on 24 October" refers to Will's ruling without his words. Under his rule, quote them: his
  "okay agreed" to "Do we adopt 'each cell moves to shrink its drawn region fastest' as our own declared rule for
  test worlds?"

The draft uses no labels he did not coin, and its other wording is fine.

**F5 (nit).** "recheck pass at c0f5c20": the recheck reviewed 4139367, and c0f5c20 records it. The package is
identical between the two (I checked), so nothing changes. Say so precisely.

**F6 (nit).** Flow §13.4, "would differ from the v4 record in these three strings and nowhere else": run times and
the `scope` strings in the reversed and R4b readings also differ (`scope` is dropped by `compact_reading`). Say "in
no number or verdict".

## Items 1-7 of the brief

1. G5 cannot let a different blob through under v5: the ids are exact, and the driver checks pins at start. It does
   not yet state the standard that a later version must meet (F1), and its lapse clause has no detector (F2).
2. Identical by construction: confirmed for all three files (rerun item 4).
3. Blob ids: confirmed at c0f5c20 and at the tip. Main's polar.py 2cfb7bebe382 matches neither v4 nor v5.
4. Append-only beyond the header line: confirmed, with no criterion, start, grid, stop rule, decision rule or budget
   changed.
5. Status lines: both say that v4 governs until Will's word and that neither version is in force without the other.
   The quoted authority is misattributed (F3).
6. Plain-words question: no labels are used. It needs Will's own words for the ruling, and the two decisions need to
   be separated (F4).
7. lik.py's integrator copy: holds.

## What I did not check

- I did not rerun the 2,633,302-value comparison. I cite it from #34, where its reviewer reproduced it. My own
  numerical check is the full sector cache rebuild (rerun item 10).
- I did not check `run_protocol.py`'s pin refusal for the flow protocol. I confirmed refusal only for the ident
  driver.
- No v5 driver exists yet, and G5's implementation in `check_gate` is unwritten (ratchet). Both need a check against
  the text before any v5 run.
- I did not run the package test suite. I did not check bit-identity on any interpreter other than
  `/usr/bin/python3` 3.9.6.
- The flow rerun's `run.log` records `/Library/Developer/CommandLineTools/usr/bin/python3`, while the ident
  protocol pins `/usr/bin/python3`. That was accepted at v4 and I did not reopen it.
- I did not read the tracker. Agents do not write to it, and the lead supplied the issue number.

REVIEW: pass with changes (6 findings)

## Recheck, 2026-10-27 (tracker #39)

```text
recheck of: 6c4b9b9ea682b70b5be586a8df9ed475d47a9977 (branch tip, "Protocols (#39): review errata F1-F6 applied (owner)")
diffed against: 7b25243 (this review's commit), for the flow and ident protocols and records/runs/20261027-protocol-repin/
verdict: PASS (all six findings resolved; no new problem; one optional note on the question for Will)
```

### What I reran

- **`verify_repin.py`**, run with my own cache from item 10 as `CACHE_FILE`. It exits 0. Its output matches the
  committed `verify-output.txt` except for the cache file's path. Section 6 shows both logged blobs as 5ec09901ab51,
  and the given cache as 5ec09901ab5199ccddd8946c2c515a40c839dfb9.
- **Adversarial input.** I appended one byte to a copy of the cache. The script reports
  `PROBLEMS: cache built on these files hashes to 4eb4c825…, not 5ec09901…`. The new section 6 does reject a wrong
  cache.
- **Where the edits are.**
  - In the flow protocol, the text before `## 13. Version 5` differs from 9186a5a^ only by the two-line `pending:`
    header and one blank separator line.
  - In the ident protocol, the text before `## 17. Version 5` is identical to 9186a5a^ once the `pending:` header
    is excluded.
  - Every errata hunk lies inside flow §13 or ident §17, or in this run folder.
  - The package, `lik.py`, `build_cache.py` and `_load.py` are unchanged from 7b25243 to the tip.
- **Quoted words.** Will's 2026-10-25 words in the status lines match flow §12 verbatim. His W-030 answer "okay
  agreed" and the question it answered match `theory/APPROVALS.jsonl` W-030 verbatim. Ident §15 does say "v3 is
  issued at the lead's request", so the new sentence in the ident status line is accurate.
- **Owner's command.** The owner's rebuild command, `build_cache.py 0.005 0.005 1.9 5 <out>`, matches
  `build_cache.py`'s command line (dq, dh, q_max, workers, out).

### F1 to F6

| finding | status | note |
|---|---|---|
| F1 G5's standard only negative, self-contradictory | **resolved** | §17.3 freezes a positive standard: (a) text that never reaches a number or verdict, checked on the parsed source with every use traced; or (b) bit-identity by construction, independently reviewed. Measurement never suffices alone. Will's own word is required. G5 is "bound to the v5 pins", does not carry over, and does not chain. A change meeting neither needs the flow test rerun. The contradictory sentence is gone. The selftest list now includes flow.py at any other id. Under the item 9 case, a later version cannot borrow G5 for a flow.py change backed only by measurement without breaking a frozen rule in plain view. |
| F2 no detector; V1(a) misused | **resolved** | §17.2 cites the cache identity and says V1(a)–(d) cannot see a difference between v4 and v5. §17.3 freezes the detector: hash the cache after J0, require 5ec09901ab5199cc…, and otherwise stop before any scoring. The driver already computes this hash with the same blob formula (`blob_id`, run_ident.py:112-114), so the change is small. It remains ratchet's to implement and is checked against the text. Ident §17.2 now states honestly that the sector generating side at D seeds 20–199 is "Not exercised by any check". |
| F3 authority misattributed | **resolved** | Both status lines quote v3's 2026-10-24 words and v4's 2026-10-25 words, and name v4 as the last re-pin. RESULTS.md records the correction. |
| F4 question to Will | **resolved** | See below. |
| F5 recheck commit | **resolved** | Both reason paragraphs now say what F5 asked. |
| F6 "nowhere else" | **resolved** | Flow §13.4 now says "in no number or verdict", and names run times and the dropped `scope` strings. |

### The two questions for Will, against his plain-words rule

They use no repo labels: no section numbers, no "G5", no "blob", no "v4" or "v5". They quote his ruling in his own
words with the question it answered. Where they refer to his earlier instruction, they use his own phrase "the
motion test". The two decisions are separated and numbered. The rerun alternative is offered with its cost.
"Drawn region" appears only inside the quoted question he answered, which is acceptable.

**Optional note, not required.** Question 2 says "the earlier test results", which covers both the motion test and
the identifiability run. The rerun alternative reruns only the motion test. If Will chooses "rerun", the
identifiability run's results would still be counted as holding on the new files by the same argument (ident
§17.4), and the question does not say so. Also, the protocol text is written for the "yes" answer ("v5 takes the
rule"). A "rerun" answer means ident §17.3 must be amended before v5 is used. The lead may want to add one clause to
the question, or note this when recording the answer. It is not a defect in the amendments.

### Not rechecked

- Sections 1 to 5 of `verify_repin.py`: they are unchanged in code and output, and I reran them anyway.
- The #34 value comparison.
- The flow driver.
- Driver changes, which are not yet written.

RESULTS.md and `errata-applied.md` still say "The errata were not rechecked by starscream". That is now out of date,
and the lead may annotate it when recording this recheck.

REVIEW (recheck): pass
