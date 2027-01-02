# Review: software housekeeping, the law's status string and the near-surface series (tracker #34)

```text
reviewer: starscream          owner: ratchet          lead: the Obelisk head session          tracker: #34
commit reviewed: 2212968a4b170a531b982fad751249c92b6a3176 (branch claude/obelisk-head-handover-a8d468; HEAD at review)
parent: 74df656 (package/ and the two loader files identical to a3c8a32, the "before" the owner names)
verdict: PASS WITH CHANGES (6 findings: 2 to correct in RESULTS.md before merge, 4 advisory)
```

The code change does what it says. The polar.py change is bit-identical by construction, and I reproduced the
owner's 2.6 million-value comparison against the parent commit with zero differences. The status strings state
W-030 no wider than its recorded scope. The tests and the viewer test pass. The timing claims reproduce. The
findings are about what RESULTS.md tells the lead about the protocol pins, one rejected-alternative rationale that
is argued wrongly, and some small points of attribution and test coverage.

## What I reran

1. **The polar.py diff (`git diff 2212968^ 2212968 -- package/src/obelisk/polar.py`).** Only two loops changed.
   - `tan_minus_angle` used to compute `(1.0 if k % 2 else -1.0) / (2 * k + 1)` for `k in range(_E_TERMS, 0, -1)` inside the loop. It now reads `_E_HORNER`, built at import by the same expression over the same range.
   - `tent_solid_angle` used to iterate `reversed(_OMEGA_SERIES)`. It now iterates `_OMEGA_HORNER = tuple(reversed(_OMEGA_SERIES))`.
   - The `acc = acc * u + c` step is unchanged, and CPython does not contract it into an FMA. So the same floats meet the same operations in the same order, and the change is bit-identical by construction on any interpreter.
   - Nothing else in polar.py changed. The new comment describes the change correctly.
2. **The value comparison.** I made `git archive` copies of 2212968^ and 2212968 (package/src, `_load.py`, `lik.py`) in my scratchpad, ran the owner's `bench.py values` on each under `/usr/bin/python3` 3.9.6, and then ran `bench.py compare`. Result: 2 633 302 values, **0 differing**, "bit-identical". That covers:
   - the dense R grid in (1.0, 1.2] (202 124 points);
   - the check points and `self_check`;
   - `gap_one_cell` for the three drawings at four heights;
   - the flow v4 C7 grid;
   - the ident v4 D and G strata, including `lik.predict_landing` and `predict_end`.

   My section values also equal the owner's `values-after.json`, which was still in the shared scratchpad.
3. **Tests.** `PYTHONPATH=package/src ~/.venvs/obelisk/bin/python -m pytest package/tests -q -p no:cacheprovider --ignore=package/tests/repository` gave **181 passed, 1 failed, 2 skipped**. The failure is the known editable-install one, `test_installed.py::test_console_example_writes_a_synthetic_reading`. `obelisk` resolved to this worktree.
4. **Viewer.** `node --test tests/flow.test.mjs` passed **5 of 5** under the system node (`/opt/homebrew/bin/node` v26.12.0). It needs no node_modules, so I installed nothing and did not use the loving-vaughan worktree. I did not run the other viewer tests.
5. **Timings.** I ran before, after, before, after on this machine, with load average about 3.2. The owner's figures hold:

   | measure | before | after | speedup | owner's speedup |
   |---|---|---|---|---|
   | `tan_minus_angle`, R < 1.1 (µs per call) | 2.49–2.51 | 0.90–0.93 | 2.7× | 2.69× |
   | `gap_one_cell` tent, R < 1.1 (µs per call) | 2.70 | 1.10–1.12 | 2.4× | 2.53× |
   | `gap_one_cell` sweep, R < 1.1 (µs per call) | 2.73–2.75 | 1.12–1.14 | 2.4× | 2.35× |
   | ident decision side, tent, 50 starts (CPU s) | 0.151 | 0.086 | 1.75× | 1.73× |
   | ident decision side, sweep (CPU s) | 0.171 | 0.099 | 1.72× | 1.71× |
   | ident generating side, tent/sweep (CPU s) | 0.50 / 0.61 | 0.42 / 0.50 | 1.19–1.21× | 1.21× / 1.24× |

   - Every R ≥ 1.1 figure is unchanged within noise.
   - The decision side must be timed with `lik._MEMO` cleared. A repeated pass hits the step memo and takes 0.007 s on either side. The owner's single pass is fresh, so its figures are valid.
   - Startup cost is about 40 divisions at import, which is negligible.
6. **Adversarial check (would a last-bit change be caught?).** I mutated `polar._E_HORNER` in place and counted values differing from the unmutated module on the dense grid. I also counted against the unit test's independent #28 formula on its 4 300 points.

   | mutation | dense grid (202 124) | unit test (4 300) |
   |---|---|---|
   | one-ulp nudge, k = 1 / 2 / 3 | 95 894 / 5 010 / 718 | 4 061 / 200 / 36 |
   | one-ulp nudge, k = 5 | **6** | **0 (missed)** |
   | one-ulp nudge, k ≥ 8 | 0 | 0 |
   | swap adjacent pair, k = 1 to 22 | 10 012 to 102 018 | 386 to 4 299 |
   | swap k = 25,26 | 106 | 1 |
   | swap k ≥ 30; drop the top 1 or 5 terms | 0 | 0 |
   | same coefficients, even/odd split evaluation | 24 343 | 1 028 |

   So yes: any reorder or change that moves the last bit on even about 1 in 30 000 inputs below 1.1 is caught by the owner's comparison. The comparison is exact `float.hex` equality, with no tolerance. The mutants it misses change no value on the grid at all, because their terms fall below a double's resolution for u ≤ 0.21. Missing them therefore loses no bit-identity on these inputs. A finite grid cannot prove identity on every double, though, and that proof rests on the construction argument in item 1, which I confirmed from the diff.

## Findings, ranked

**F1 (low-medium; correct RESULTS.md before merge). "Consequences for the pins" understates how far HEAD now is from the v4 pins.**
- Both v4 protocols pin flow.py 694ee7f4f492, polar.py 18dc8c661cb8 and worlds/flow_world.py cb0d33e1a421 (flow PROTOCOL §2.6 / ident PROTOCOL §2.5). This commit moves **all three**: flow.py to 3492538fd7c6, polar.py to d218bc27c520 and flow_world.py to f2e499c779e5. The text singles out polar.py, which was indeed already off.
  - I confirmed that 851ee06 (docstring only, tracker #7) changed polar.py 18dc8c6 to 2cfb7be. Its commit date is 2026-10-26, after both reruns, whose run.logs record 18dc8c661cb8. It is already on `main`, so main is off the v4 pin too.
- A re-pin needs:
  - a pin amendment in **both** protocols, by their owner, naming the three new blobs and citing this record's bit-identity evidence;
  - for flow.py and flow_world.py, a statement that only docstrings and strings changed (true from the diff; `lik.py`'s integrator copy of flow.py 694ee7f4f492 is unaffected);
  - a decision on the ident protocol's gate. Under §10 the driver requires the flow test's recorded blobs to equal ident §2.5. Re-pinning ident alone would make its own gate fail against the existing flow-rerun record, unless the amendment accepts this bit-identity record or the flow test is rerun.

  The last re-pin was made on Will's word ("re-pin the protocol"). Whether this one needs his word is the lead's call.
- The "48 of 151 JSONs" count is right for `out/`. The rerun's `criteria.json`, the machine-readable file the ident gate reads, also carries the old string (24 occurrences).
- The note that "a carry check comparing whole result objects would report 'differs'" does not apply to the protocol's actual carry jobs. C0, C11-tent and C11-sector carry no `law_status`. It applies only to a full reproduction of the 48 `world-*`/`read-*` JSONs, where `law_status`, `activation_in_law` and the normalization `scope` string change and no number does.

The records do not misstate any number. The flow-rerun RESULTS.md (§ "LAW_STATUS") and ident v4 RESULTS.md (line 176) already call the old string stale and quote W-030. Those are dated statements and remain accurate as records.

**F2 (low; correct RESULTS.md before merge). The reason given for rejecting a shorter series is wrong as argued.**
- RESULTS says truncating changes "the innermost partial sums by a relative O(u), not O(u^k)", and that this can move the last bit. The innermost change is scaled by roughly u^(k−1) before it reaches the result. Measured on the dense grid below 1.1:
  - dropping the top five terms changes **0** of 102 018 values;
  - an adaptive cut at u^n < 1e-21 (about 19 terms dropped on average) changes 0;
  - a cut at u^n < 2^-60 changes 9.
- So truncation is not bit-identical *by construction*, but it is not inherently last-bit-breaking either. It would need an empirical identity argument, which is weaker than the construction argument the adopted change has.
- The decision not to adopt it stands. Restate the reason that way, and drop "the remaining 3.5× is the 40-term sum itself", since about half the terms are numerically inert for most inputs.

**F3 (low; advisory). The recorder's scope text sits under Will's attribution without being marked as the recorder's.**
- W-030's verbatim is "okay agreed". It answered "Do we adopt 'each cell moves to shrink its drawn region fastest' as our own declared rule for test worlds?". Everything else in the APPROVALS entry is the recorder's: "and experiments", the H1 sentence, the speed law and activation clauses, "activation off unless Will says otherwise".
- The strings and the docstring state **no more** than that scope, and nothing is put in quotation marks as Will's. LAW_STATUS's own clauses are true facts about the package and about undecided choices.
- But the `flow.py` docstring opens with "STATUS (Will, W-030, 2026-10-24, ..., verbatim "okay agreed")" and then gives the recorder's scope as what was adopted. `ACTIVATION_STATUS` says "(W-030: activation off unless Will says otherwise)".
- Suggested fix: one clause in the docstring, for example "W-030 as recorded (the scope is the recorder's; Will answered 'okay agreed' to the question …)", as flow PROTOCOL §0 already does. The pinned strings can stay.

**F4 (low; advisory). The new unit test is a weaker guard than the bench.**
- `test_series_values_are_bit_identical` compares against an independent in-test copy of the #28 formula, which is the right reference. Its 4 300 points missed the k = 5 one-ulp mutant that the bench caught (6 of 202 124).
- Either densify near u ≈ 0.1–0.21, or say in its docstring that it is a regression tripwire and that the evidence is the bench comparison.
- `_omega_28` reads `polar._OMEGA_SERIES`, so it cannot detect a change to the series itself, only to the derived tuple. That was already covered by `NearSurfaceSolidAngleTests` at 1e-12.

**F5 (nit; advisory). Provenance in RESULTS.md.**
- The header says HEAD a3c8a32, but `tests-after.txt` records 07963b8 plus uncommitted changes. The branch moved during the work. package/ is identical across a3c8a32, 07963b8 and 74df656, so nothing is affected. Say so in one line.
- The viewer parity test runs `$PYTHON` or `python3` from PATH, not a hard-coded `/usr/bin/python3`. It resolved to `/usr/bin/python3` here.

**F6 (nit; advisory).** `test_cited_approval_is_w030` pins one W-030 row. If a later approval under a new key ever narrows or widens the law's scope, the strings will still cite W-030 and the test will still pass, although the latest approval governs. That is acceptable for a pin. Note it in the test comment so the next approval prompts an update.

Not findings, checked:
- `test_cited_approval_is_w030` and `test_viewer_echoes_the_same_law_status` skip when their files are absent. The tests are not in the wheel (pyproject packages `src/obelisk` only; the sdist includes only `tests/test_installed.py`), and no package module reads `theory/`. An installed package is unaffected.
- No stale "not ruled by Will", "under test", "not accepted by Will" or "PLAN §" remains in package/src, the viewer sources, its HTML or its README.
- The docstrings stay consistent with W-031 (the tent is the working default, the drawing is unselected).
- Nothing claims adoption beyond W-030, and the timing claims are labelled per call and per workload.

## What I did not check

- The sector C7 end-to-end timing (about 140 s, quadrature-bound) and the owner's cProfile shares (56% then 34% decision side). I did not rerun `bench.py profile`.
- The ident run's whole-run CPU. The owner did not measure it either, and says so.
- Bit-identity on Python 3.14 beyond the unit test's 4 300 points, which pass there. The construction argument covers every interpreter without FMA contraction.
- The flow and ident drivers themselves, including their blob checks. I read `run_protocol.py`'s blob check only to confirm that a mismatch refuses to start.
- The other viewer node tests, and the viewer in a browser.
- The uncommitted changes in the worktree (outside this commit; ignored as instructed).

## Recheck, 2026-10-27 (tracker #34)

```text
recheck of: 4139367f1618a701ac292f27fcf39803eff40379 (branch tip; errata commit), diffed against 65da3e2
scope: only what changed (git diff 65da3e2 HEAD -- package records/runs/20261026-software-housekeeping)
verdict: PASS (all six findings resolved; no new problem)
```

What changed in package/:
- **flow.py:** the module docstring, one comment, and the two `ACTIVATION_STATUS` string values. No executable line changed.
- **Tests and viewer test:** test_flow.py (the pinned strings, a docstring assertion, the F6 comment), test_polar.py (a docstring), and flow.test.mjs (the Python fallback).
- **Blobs at HEAD:** flow.py e95d53385ea6, polar.py d218bc27c520, worlds/flow_world.py f2e499c779e5. The working tree matches all three. polar.py is untouched since 2212968, so the review's independent value comparison still applies to it. I did not rerun the 4-minute comparison. The owner's fresh one (`compare-after-errata-output.txt`, 2 633 302 values, 0 differing) is consistent with that.

Reran once:
- the test command: **181 passed, 1 failed, 2 skipped**, the known editable-install failure;
- `node --test tests/flow.test.mjs` with `PYTHON` unset: **5 of 5**.

| finding | status | note |
|---|---|---|
| F1 pins | **resolved** | The "Consequences for the pins" section names all three blobs off both v4 pins, with the post-errata flow.py blob. It records 851ee06's earlier drift of polar.py, the 24 occurrences in `criteria.json`, the carry jobs C0 and C11 as unaffected, and the ident §10 gate coupling. It says what a re-pin needs, and leaves to the head whether Will's word is needed. |
| F2 truncation rationale | **resolved** | Restated as "not bit-identical by construction, only by measurement". The three cut measurements are quoted correctly (2^-60, 2^-70 and 2^-80 thresholds), and "the remaining 3.5×" is withdrawn. The cited `review-scripts/trunc.py` is present in the run folder. |
| F3 attribution | **resolved** | The docstring now quotes Will's answer and the question it answered, and marks the rest as "W-030's scope as the recorder wrote it, not Will's words". The two `ACTIVATION_STATUS` strings say "W-030's scope as recorded, not Will's words". A test now requires the marking in the docstring. |
| F4 unit test | **resolved** | Took the docstring route: a tripwire, not the evidence, with the missed mutant and the `_omega_28` limit stated. That is acceptable. The evidence is the construction and the bench. |
| F5 provenance | **resolved** | The header gives a3c8a32 → 07963b8 and states that package/ is identical across a3c8a32, 07963b8 and 74df656. The interpreter sentence is corrected. flow.test.mjs now falls back to `/usr/bin/python3`, the protocols' interpreter. That costs some portability where that path is absent, but `$PYTHON` overrides it. The other node tests still use `python` from PATH; this is disclosed and outside the finding. |
| F6 approval-test limit | **resolved** | The comment states the limit and the update trigger. |

**Does keeping `LAW_STATUS` as is satisfy F3? Yes.**
- The only clause it attributes to Will is "a declared synthetic law for test worlds only (Will, W-030, 2026-10-24)". That is a paraphrase, not a quotation, of what Will said "okay agreed" to: "our own declared rule for test worlds". The lead had recommended it as "a test rule and nothing more", which is what "only" carries.
- Its other clauses are true facts about the package and about choices Will has not made, not claims about what he said. The comment above it says so.
- F3 was about recorder text sitting under Will's attribution in the docstring and the activation strings, and both are now marked.
- Keeping the string also keeps the viewer's verbatim copy and its parity test unchanged.
- The same "(Will, W-030)" paraphrase in test_flow.py's module docstring, the viewer README and the flow.js header is at the level of `LAW_STATUS` and is acceptable.

**Not rechecked:** timings (no change to polar.py), the independent value comparison (polar.py unchanged), and the other viewer node tests.
