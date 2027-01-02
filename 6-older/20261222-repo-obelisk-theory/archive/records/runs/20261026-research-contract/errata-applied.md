# tracker #37: review errata applied (owner)

```text
owner: ratchet    reviewer: starscream (review.md, commit b41fc4f: pass with changes, 5 findings)    lead: Obelisk head session
date: 2026-10-26 (UTC 2026-10-27T00:4x)    base: HEAD 6c4b9b9 (contains ee243e4 and b41fc4f); errata uncommitted
instructions: the head's follow-up items (1)-(5), quoted in brief.md
```

| finding | head's instruction | what I changed | where |
|---|---|---|---|
| 1 (medium): node CLI test cannot pass here | say so; the head files the layout as its own issue | RESULTS follow-up item 3 now says the CLI test cannot pass in this repository whatever its pins. It gives the reason: the seven `external` paths in `program_scope.json` are outside the repo, and `git ls-files` exits 128 for each (re-checked). It also says the 201 pin is the old layout's count: 96 at import, 239 at ee243e4, 243 at 6c4b9b9 (my count) and growing. The fault predates #37, and 101/163 do not make that test pass. The "uncovered" list says the same. No pin re-set. | RESULTS.md |
| 2 (low-medium): two silencing routes | harden cheaply; add both adversarial cases as negative controls that must fail; record outputs | `checkCoverage` now checks two things. First, `headings` keys are frozen headings, targets exist, and no two frozen sections resolve to the same heading. Second, each replacement is a non-empty string that occurs exactly once, for a frozen phrase. The diff is in `hardening-check_research.patch` (`node --check` OK; reverse-applies). The simulator gained `refresh-v1` (the ee243e4 checker), hardened `refresh` and `--delete-from-companion`. `make_adversarial_contracts.py` writes `adversarial-empty-replacement.json` and `adversarial-heading-alias.json`. In `simulation-output.txt` both cases PASS under the ee243e4 checker, which is the hole, and FAIL under the hardened one. `realjs_stub_check.mjs` shows the same two errors from the real JS `checkCoverage` (`realjs-stub-output.txt`). Not added: the reviewer's further "frozen phrase absent" / "old heading absent" guards, which the head did not ask for. | .github/scripts/check_research.mjs, run folder |
| 3 (low): phrase 1 overstated | reword the block's note and RESULTS | The contract note now says both phrases pin the current text, not a ruling. "A theory-level agent remains attractor-based" is wording 21b654b kept from before the ruling; TC-020 left what an agent is open (D4, Will: "Unsure"; TC-020 line 47), and pinning adopts nothing. RESULTS follow-up item 1 says the same, and adds that settling D4 may need this phrase refreshed. The block's `scope` now names the hardening patch. | research_contract.current-edition.json (`note`, `scope` only), RESULTS.md |
| 4 (low): the refresh pins the §8 `place(e)` defect | note that the new §8 hash freezes it and that the fix (tracker #40) needs another refresh | New RESULTS section "A known defect this refresh freezes". | RESULTS.md |
| 5 (low): record slips | fix the simulator header and the negative-control count | Simulator header: the stale "NOT applied" and "No replacement phrase is set" are gone, and the three semantics are described. Negative-control row: **4** bibliography errors, named. The RESULTS header and runs now cite the actual HEADs (ee243e4 commit, 6c4b9b9 final run). The math-message wording ("Original theory mathematics changed" now compares against the successor) is left as is (wording only; not asked). | simulate_research_check.py, run_simulations.sh, RESULTS.md |

## Reruns (finished tree, HEAD 6c4b9b9)

- **The simulation** reran ten runs (`simulation-output.txt`). The finished tree gives **0 errors**. Negative controls 1-3 fail as required. The previous output is kept as `simulation-output-v2-before-review-errata.txt`.
- **Real JS with stubs** (`realjs-stub-output.txt`): on the finished tree the only error is "Theory math: stub", which is expected. The two adversarial cases add exactly the two guard errors.
- **`selftest_render_math.py`**: unchanged, 11/11.
- **pytest** (`tests-output.txt`, fourth run): 181 passed, 1 failed (the baseline editable-install example), 2 skipped, with `--ignore=package/tests/repository`.
- **Not run:** `check_research.mjs` end to end and the node tests (node_modules absent; nothing installed).

## Recheck errata (starscream recheck in review.md, commit 7530403: pass with changes, 2), applied by the owner

Base: HEAD 7530403, which contains e83add1. These errata are uncommitted. The head's instruction is quoted in brief.md.

| finding | what I changed | where |
|---|---|---|
| A (low-medium): a section can still be unpinned by aliasing it onto an existing, unfrozen heading; RESULTS gave the wrong reason for leaving the guard out | **Guard A** in `checkCoverage`: for each mapped heading whose target differs from it, the old heading must no longer occur in THEORY.md (`Contract refresh: renamed heading still present: …`). `node --check` passes. `hardening-check_research.patch` is regenerated as the final diff from ee243e4 (`git diff ee243e4`; 28 added lines; reverse-applies). **Case (c)**, §9 mapped onto "Research connections" with that section's digest and one §9 prose sentence rewritten, is added to `make_adversarial_contracts.py` (`adversarial-unpinned-alias.json`), the simulator (`--semantics refresh-v2` for the e83add1 checker, `--theory-old/--theory-new`), `run_simulations.sh` and `realjs_stub_check.mjs`. It PASSES under the e83add1 checker, which is the hole, and FAILS under the finished checker as negative control 4. RESULTS' sentence that the omitted guards catch "no silencing" is corrected; the phrase-side guard stays omitted. | .github/scripts/check_research.mjs, run folder |
| B (low): state what the hardening rejects; two stale "uncommitted" lines | RESULTS now names what fails closed: a genuine merge ("used twice"), a pinned phrase quoted a second time ("found 2"), and a frozen section removed outright (target missing). Each will need a checker or schema change alongside its refresh. It also says a split passes with the new half unchecked, which predates #37. The header and the hardening paragraph now say the review errata and the first hardening are committed in e83add1, and only guard A and these record fixes are uncommitted. | RESULTS.md |

**Reruns, once, at HEAD 7530403:**
- **Simulation:** `simulation-output.txt`, twelve runs. The finished tree passes with 0 errors. Negative controls 1-4 fail, and adversarial (a), (b) and (c) pass under the checker that predates their guard. The previous output is kept as `simulation-output-v3-before-recheck-errata.txt`.
- **Real JS with stubs:** `realjs-stub-output.txt`. On the finished tree the only error is the stub math error. Cases (a), (b) and (c) add exactly the guard errors the simulation reports. The previous output is kept as `realjs-stub-output-v1-before-recheck-errata.txt`.
- **Not rerun:** pytest (no package change since the fourth run). Guard A was not rechecked by starscream (the head: no further recheck tonight). `check_research.mjs` end to end and the node tests were not run (node_modules absent).
