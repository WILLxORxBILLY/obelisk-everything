# Results: v5 re-pin of the flow and identifiability protocols to the #34 blobs (tracker #39)

```text
owner: quintus-prime          lead: the Obelisk head session          tracker: #39
reviewer: starscream (review.md, pass with changes, 6 findings); errata applied by the owner (errata-applied.md)
worktree: obelisk-head-handover-a8d468, HEAD 82eb724; package as committed at c0f5c20; nothing committed by the owner
status: PREPARED, NOT IN FORCE. Both amendments are put to Will before they are used.
```

## What was written

- **Flow protocol, §13 (v5)** in `records/runs/20261024-flow-protocol/PROTOCOL.md`. It covers the pin table (old → new, with what changed), the evidence that no outcome changes, the v4 rerun's standing under v5, the status-string difference as text only, and review.
- **Identifiability protocol, §17 (v5)** in `records/runs/20261024-ident-protocol/PROTOCOL.md`. It covers the same ground for this protocol's inputs, plus:
  - `lik.py`'s integrator copy;
  - the gate rule **G5**;
  - the existing v4 ident run;
  - review.
- **One "pending: version 5 …" line in each protocol's header block**, so that a reader of the header does not take v4's pins as the whole story. The v4 pin blocks (§2.6 and §2.5) are left as they are. Each v5 section says how its list reads once v5 is in force.
- Here: `verify_repin.py`, which reads git objects only and writes nothing, and its output `verify-output.txt`.

Both status lines quote the earlier re-pins' authority: "Yes, put the fix and the identifiability protocol on main, re-pin the protocol, and start the motion test" (Will, 2026-10-24, the flow protocol's v3) and, for the last re-pin, the flow protocol's v4, "Yes: fix the three numerics defects, re-date the protocol, and rerun only the affected jobs." (Will, 2026-10-25). (Corrected after review F3: the first version presented the 2026-10-24 words as the last re-pin's.) Both say that v4 governs until Will's word on v5 is recorded. The two versions move together; neither is in force without the other.

## Pins, verified (item 5)

`git hash-object` on each file's committed bytes at c0f5c20, cross-checked with `git rev-parse c0f5c20:<path>`. The same ids hold at HEAD and in the working tree. Full output: `verify-output.txt`.

| file | v4 pin | v5 pin = c0f5c20 = HEAD = worktree | main (779d15c) |
|---|---|---|---|
| package/src/obelisk/regions.py | 6fff659ebe70 | 6fff659ebe70 | 6fff659ebe70 |
| package/src/obelisk/flow.py | 694ee7f4f492 | **e95d53385ea6** | 694ee7f4f492 |
| package/src/obelisk/polar.py | 18dc8c661cb8 | **d218bc27c520** | 2cfb7bebe382 |
| package/src/obelisk/window.py | 7b034de22895 | 7b034de22895 | 7b034de22895 |
| package/src/obelisk/normalize.py | df955819509d | df955819509d | df955819509d |
| package/src/obelisk/cells.py | d38ca69ad3b9 | d38ca69ad3b9 | d38ca69ad3b9 |
| package/src/obelisk/geometry.py | bfa15e79a747 | bfa15e79a747 | bfa15e79a747 |
| package/src/obelisk/worlds/flow_world.py | cb0d33e1a421 | **f2e499c779e5** | cb0d33e1a421 |
| package/src/obelisk/worlds/reading.py | 47b0e0d817c6 | 47b0e0d817c6 | 47b0e0d817c6 |
| records/runs/20261024-ident-protocol/lik.py (ident only) | c94086e7cf8a | c94086e7cf8a | c94086e7cf8a |
| records/runs/20261024-ident-protocol/build_cache.py (ident only) | 9f6ead3aa121 | 9f6ead3aa121 | 9f6ead3aa121 |
| records/runs/20261023-flow-tent-default/_load.py (both) | c7c55fb3b956 | c7c55fb3b956 | c7c55fb3b956 |

Only the three files the brief names moved. Whole-scope checks:
- **Package.** Under `package/src`, the files changed since the flow rerun's base (ee902c3) and since the ident run's base (20830bb) are exactly these three. `lik.py` also differs from ee902c3, which is the ident protocol's own v4 change and not part of the flow test's scope.
- **Recorded blobs.** Both v4 runs' `run.log` CHECK lines record the v4 package blobs.
- **Executable code.** With docstrings removed, the parsed source shows:
  - worlds/flow_world.py and polar.py 18dc8c6 → 2cfb7be are identical;
  - flow.py differs only in the three status string constants;
  - polar.py 2cfb7be → d218bc2 differs only in the two tuples and the two loops that read them.
- **The sector cache.** Rebuilt on the v5 files (`build_cache.py 0.005 0.005 1.9 5`, `/usr/bin/python3`, package resolving to this worktree; 64.6 s wall), it hashes to 5ec09901ab5199ccddd8946c2c515a40c839dfb9, the cache blob both v4-era identifiability runs logged. starscream found this first (review.md item 10); `verify-output.txt` section 6 records my rebuild.
- **main.** polar.py on main is 2cfb7bebe382, which is neither a v4 nor a v5 pin. Neither protocol's pin check passes on main today. v5 matches main only once c0f5c20's package lands there.

## The gate decision (item 3): a rule, not a rerun

The ident protocol's §17.3 adopts **G5**. The gate's row check is unchanged. Its blob check accepts the recorded v4 blob for exactly three files:
- flow.py 694ee7f4f492 for e95d53385ea6;
- polar.py 18dc8c661cb8 for d218bc27c520;
- worlds/flow_world.py cb0d33e1a421 for f2e499c779e5.

Every other recorded id must equal the v5 pin. polar.py 2cfb7bebe382 is not accepted.

**Will's word.** G5 is part of v5 and is not in force until Will's own word covers it. It is bound to the v5 pins and does not carry into, or chain through, a later version.

**The standard it meets (frozen in §17.3, after review F1).** A version may let the gate accept a blob recorded on other files only where each change is either text that never reaches a number or verdict, checked on the parsed source, or bit-identical by construction on every input and independently reviewed. Measured equality corroborates but never suffices on its own, and any such acceptance needs Will's own word. flow.py and worlds/flow_world.py meet the first test. polar.py meets the first test for 851ee06 and the second for #34.

**Why a rule.**
1. The gate is passed on verdicts, and verdicts are functions of numbers. #34 shows the numbers are the same doubles: polar.py by construction on every input, and the other two files by having no executable change except text. The comparison on the final tree (2,633,302 values) corroborates this.
2. A rerun of 151 jobs on the same finite starts is weaker evidence of identity than that construction. #34 rejected the truncated series on the same principle.
3. Every flow start is already a repeat, so a rerun (about 37 min wall, about 3 core-hours) would add no information.

**What keeps it honest.**
- It is narrow: three named ids, on named evidence.
- It lapses at once, closing the gate and sending both protocols back to the lead, if any computation on the v5 blobs differs from the v4 record at any bit.
- One detector runs in every v5 run (review F2): after the grid build, the driver requires the cache's hash to be 5ec09901ab5199ccddd8946c2c515a40c839dfb9 and otherwise stops before any scoring. V1(a) is no longer cited as a backstop, because it compares the cache with the same package within one run.

The contrast with v4's carry check is stated in §17.3. That check recomputed jobs because its fix's comparison had run on pre-errata blobs. This comparison ran on the final tree. Implementing G5 and the cache check are driver changes for ratchet (`run_ident.py`: `PINS`, `check_gate`, the hash check after J0, and selftests), checked against the text before any v5 run.

## Not done or not run

- **Neither protocol was run**, and neither driver was changed or run on the v5 blobs. A v5 run needs ratchet's driver changes:
  - v5 pins in `run_protocol.py` and `run_ident.py`;
  - G5 in `check_gate`;
  - the cache-hash check after J0, with the selftests §17.3 lists.
- **The bit-identity value comparison was not rerun.** It was cited from #34, where it was run by the owner and independently reproduced by the reviewer. My own checks are the blob ids, the whole-scope diff, the docstring-stripped source comparison, the string locations, and the sector cache rebuild (`verify-output.txt`).
- **Review:** starscream, `review.md`, pass with changes (six findings), all applied (`errata-applied.md`). The errata were rechecked by starscream (review.md, Recheck: pass).
- **Outside my scope.** `records/runs/20261022-ratification-reader/PROTOCOL.md` shows as modified in the worktree. I did not touch it; another session's work is in the shared tree.

## For the lead: two plain-words questions for Will (draft, rewritten after review F4)

> "Today the software was tidied in two ways. The sentence the program prints about our motion rule now matches your answer of 24 October, "okay agreed", to "Do we adopt 'each cell moves to shrink its drawn region fastest' as our own declared rule for test worlds?". And one calculation was made faster by working out some fixed numbers once instead of every time; it does the same arithmetic on the same numbers in the same order, so every number it gives is the same. Our two test plans name the exact versions of the program files they may run on, so they still point at the old versions.
>
> 1. May I move both test plans onto the tidied files? No number, rule or limit in either plan changes.
> 2. The earlier test results were made on the old files. May they be counted as still holding on the new files, on the strength of the record that the numbers are the same to the last digit (checked on 2.6 million values, and true by how the change was made)? Or do you want the motion test rerun on the new files first, which takes about 37 minutes (about 3 hours of computing, spread over several processors), before anything new runs?"
