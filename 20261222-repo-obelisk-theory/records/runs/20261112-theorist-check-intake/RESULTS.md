# Results: the research session's theorist check taken into the proof tree (tracker #171)

Agent-written 2026-11-12 by the Claude Code session `e13cf057`. Nothing here is adopted. The proofs are the nested research session's (tracker #163, branch `claude/activation-l2-answer-0de6a4`, uncommitted in its working copy when copied). That session's branch was not merged; five files were copied, with their provenance stated here.

## What was done

1. Pinned copies of the hand-over in `input/`: its `RESULTS.md`, the five reports `T1` to `T5`, the two reviews, the brief, the five Lean files and the exact-arithmetic scripts, with `SHA256SUMS` covering every pinned file (*corrected 2026-11-12 after review: it first covered eight of them*). A boolean-only scan found no key-like string in them.
2. Each Lean file was copied to `theory/proofs/lean/Obelisk/` under a new module name. Two edits only: a provenance note at the top of the header comment, and removal of the file's `#print axioms` lines (the repository keeps axiom reports in `check/`, and its checker requires every line of a report to name a declaration of the module itself; the removed lines also named record theorems). No definition, statement or proof was changed; the namespaces `Obelisk.TheoristCheck.T1` to `T5` are kept.
3. Each module was built with `lake build Obelisk.<Module>` in `theory/proofs/lean` (log: `logs/build.log`; all five "Build completed successfully"). Nothing was downloaded; `lake exe cache get` was not run; `OBELISK_FETCH_CACHE` was not set.
4. An axiom report `check/<Module>Axioms.lean` was generated for each from an environment scan of the built module, listing every declaration the module adds except private auxiliaries generated for pattern matches or notation and code-generation auxiliaries (`_unsafe_rec`). Each report was run with `lake env lean` (logs in `logs/`): exit 0; every declaration names only `propext`, `Classical.choice`, `Quot.sound`, or none; no `sorryAx`. No `sorry`, `admit` or `native_decide` in any of the five.
5. The modules were registered in `check_proofs.py`, `claim-map.json` and `reproduce.sh`.

| Source file (research session) | Module here | Declarations added | In the axiom report | Private auxiliaries left out | Code-generation auxiliaries left out | SHA-256 of the source file |
|---|---|---|---|---|---|---|
| `T1_LoopSwitch.lean` | `Obelisk/CheckLoopSwitch.lean` | 93 | 93 | 0 | 0 | `7315269426665907579fa7fe3e29442941f14f4dc4951827029eca57f46a8370` |
| `T2_RoundTrip.lean` | `Obelisk/CheckRoundTrip.lean` | 98 | 96 | 2 | 0 | `898956f0b199d150cb3188fcee6553e379e7c630617f5380b5248a9bc3c56e78` |
| `T3_StoreMemoryMedium.lean` | `Obelisk/CheckStoreMemoryMedium.lean` | 85 | 80 | 3 | 2 | `360206607a9b95380d317ef37b78123e35ee23ce1a5be4e53be8de2a34c160c9` |
| `T4_BalancedLoops.lean` | `Obelisk/CheckBalancedLoops.lean` | 127 | 127 | 0 | 0 | `34bf24c778c0c353690a39d08cda09412115f367d0ce083b7e46e1502d8828d2` |
| `T5_WavesInsideCone.lean` | `Obelisk/CheckWavesInsideCone.lean` | 74 | 74 | 0 | 0 | `684250f4e0762bf6574f8278123446b542a044235eb72950e43da6ae4bcfc148` |

## What it adds to the records

One record, `theory/conjectures/C-055`, states what is new beyond C-040 to C-054, by the record each item sharpens. The hand-over's eight points about the records themselves were applied where right, each marked with its date: the credit to C-041 for a statement about patches (C-044 item 8, C-052), the caution on reading a self-sustained state (C-044, C-051), C-044's limit on comparing only the largest value, C-050's limits on the loop-product converse and on periods, C-046's assumption line, C-043's open line, and pointers in C-049 and C-051.

## What was not done

- The hand-over's exact-arithmetic scripts were not re-run here.
- Its two reviews were of the research session's files; the record's wording and the corrections to the records are this session's and are not yet independently reviewed.
- The hand-over notes that `RecordSharpenings.lean` was 54 seconds newer than its built file when it compiled against it. Building under lake here rebuilds whatever is stale, so that point is closed for the five modules as built here.
- Nothing from that session's other folders was taken in.

STATUS: done, not run: independent review of the record and the record corrections
