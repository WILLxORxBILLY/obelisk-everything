# Errata applied: review.md findings F1 to F6 (tracker #34)

```text
owner: ratchet          reviewer: starscream (review.md, pass with changes, at 2212968)          tracker: #34
applied on: the worktree at 65da3e2 (2026-10-27), uncommitted; the head commits
```

All six findings were applied by the owner.

| finding | what was changed | where |
|---|---|---|
| **F1** pins understated | "Consequences for the pins" rewritten. All three pinned files (flow.py, polar.py, worlds/flow_world.py) are now off the v4 pins of both protocols, and polar.py was already off since 851ee06 (on main). The rerun's `criteria.json` carries the old string 24 times (recounted: 24), and it is the file the identifiability gate reads. The protocol carry jobs C0/C11 carry no `law_status` and are unaffected. The re-pin needs an amendment to both protocols naming the three new blobs and citing this bit-identity record. Both protocols must move together, because ident §10 requires the flow test's recorded blobs to equal its own pins. Whether it needs Will's word is left to the head. | RESULTS.md |
| **F2** truncation rationale | Restated: a shorter series is not bit-identical by construction, only by measurement on finite grids. It was not adopted for that reason, not because it must break the last bit. Cites the reviewer's `review-scripts/trunc.py`, rerun here (`trunc-rerun-output.txt`): 0 of 102 018 values differ at an adaptive cut u^n < 8.5e-22 (18.9 terms dropped on average); 9 differ at u^n < 2^-60. "The remaining 3.5× is the 40-term sum itself" is withdrawn. | RESULTS.md |
| **F3** attribution | The `flow.py` docstring now quotes Will's answer ("okay agreed") and the question it answered, and marks the rest of the paragraph as "W-030's scope as the recorder wrote it, not Will's words". Both `ACTIVATION_STATUS` strings now say "W-030's scope as recorded, not Will's words". Their meaning is unchanged. The pinning test was updated, and `test_the_law_is_declared_not_claimed` now also requires "not Will's words" in the docstring. `LAW_STATUS` is unchanged: its attributed clause, the law as a declared rule for test worlds, is what Will said "okay agreed" to, and its other clauses are facts about the package (a comment above it now says so). So the viewer's copy is unchanged and the parity test passes. | flow.py, test_flow.py |
| **F4** weak unit test | Chosen: the docstring route, not densifying. `NearSurfaceSeriesSpeedupTests` now says it is a regression tripwire. Its 4 300 points missed the review's one-ulp u^4 mutant, which the bench caught on 6 of 202 124 points. The evidence is the construction argument and the bench comparison. `_omega_28` checks only the derived tuple. Densifying to the bench's 202 124 points would cost seconds per test run and still not prove identity on every double. | test_polar.py |
| **F5** provenance | The RESULTS.md header now says work began at a3c8a32, the branch moved to 07963b8 during the work, and package/ plus the loaders are identical across a3c8a32, 07963b8 and 74df656. The viewer parity test (`flow.test.mjs`) now falls back to `/usr/bin/python3` explicitly when `$PYTHON` is unset, instead of `python3` from PATH. `cells.test.mjs` and `reading.test.mjs` still fall back to `python` from PATH; they were outside this finding and are untouched. | RESULTS.md, flow.test.mjs |
| **F6** approval-test limit | The comment in `test_cited_approval_is_w030` says it pins the one W-030 row. Because the latest approval governs, a later approval about the law should prompt an update of the strings and of this test. | test_flow.py |

## Checks after the errata

- Tests (`tests-after-errata.txt`): **181 passed, 1 failed, 2 skipped**. The failure is the pre-existing editable-install `test_installed.py::test_console_example_writes_a_synthetic_reading`; `obelisk` resolves to this worktree.
- Viewer (`viewer-flow-test-after-errata.txt`, `PYTHON` unset): `node --test tests/flow.test.mjs` passes **5 of 5**. The viewer's other node tests were not run.
- Values (`compare-after-errata-output.txt`, 2026-10-27T00:23Z to 00:27Z): `bench.py values` on the post-errata tree compared with the "before" copy (a3c8a32). Result: 2 633 302 values, **0 differing**, "bit-identical".
- Blobs after the errata (`blobs-after-errata.txt`): only flow.py moved, 3492538fd7c6 → **e95d53385ea6**. polar.py d218bc27c520 and worlds/flow_world.py f2e499c779e5 are unchanged. Tests and viewer: test_flow.py cf7e57f5b8d5, test_polar.py 0e822aa25242, flow.test.mjs 82c1cff6f97f; flow.js e67eafbced34 is unchanged.
