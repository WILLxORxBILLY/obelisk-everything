# Results: software housekeeping, the law's status string and the near-surface series (tracker #34)

```text
owner: ratchet          tracker: #34          reviewer: (the lead assigns; not the owner)
checkout: worktree obelisk-head-handover-a8d468; work began at a3c8a32, and the branch moved under it to 07963b8
          (tests-after.txt) as other sessions committed. package/ and the two loader files are identical across a3c8a32,
          07963b8 and 74df656 (the parent of the commit, 2212968), so no measurement is affected (review F5).
          Errata from review.md are in errata-applied.md.
interpreter for values and timings: /usr/bin/python3 3.9.6 (the protocols' pinned interpreter), standard library
tests: ~/.venvs/obelisk python 3.14.8, PYTHONPATH=package/src (obelisk resolves to this worktree, logged)
measured 2026-10-26T23:50Z to 2026-10-27T00:13Z, on a machine shared with arkenOS (load average 2.9 to 4.3)
```

## What changed

**1. The law's status (W-030).** `flow.LAW_STATUS` now reads:

> a declared synthetic law for test worlds only (Will, W-030, 2026-10-24); not a claim about real systems; the
> speed law and whether activation enters are unmade choices; activation off by default

`flow.ACTIVATION_STATUS["ignored"]` reads "activation carried, not used by the law (the default: off unless Will
says otherwise, per W-030's scope as recorded, not Will's words; whether and how activation enters motion is an
unmade choice)". `["speed_factor"]` reads "activation as a speed factor: a declared choice Will has not made
(W-030's scope as recorded, not Will's words: activation off unless Will says otherwise)". The `flow.py` module
docstring's STATUS paragraph quotes Will's answer, "okay agreed", and the question it answered. It then gives
W-030's scope, marked as the recorder's text, not Will's words; that scope includes that the law says nothing
about H1. The "not Will's words" marking was added by review F3 (errata-applied.md). `LAW_STATUS` is unchanged
by the errata. The
stale references to "PLAN §2 item 3" and "PLAN §4" in `flow.py` were replaced by W-030.

The same wording is now used everywhere the status is printed or documented:
- `worlds/flow_world.py`: its docstring. The string reaches world outputs through `law_status`, `activation_in_law` and the window description.
- `package/viewer/src/flow.js`: `LAW_STATUS` is the Python string verbatim, plus its header comment.
- `package/viewer/src/flow-view.js`: the status sentence and the read-out lines.
- `package/viewer/README.md`, `package/viewer/index.html`.
- The test docstrings.

Records were left alone.

New tests:
- `test_flow.py::LabelTests::test_status_strings_state_w030` pins both strings exactly.
- `test_cited_approval_is_w030` checks that `theory/APPROVALS.jsonl` has W-030, dated 2026-10-24, verbatim "okay agreed" (skipped outside the repository).
- `test_viewer_echoes_the_same_law_status` checks that the viewer's copy equals the Python string.
- `viewer/tests/flow.test.mjs` now matches the new wording and rejects "not ruled by Will".

**2. The near-surface series.** The cost was `polar.tan_minus_angle`, the series behind the tent's and the
sweep's lone-cell closed forms (`regions.gap_one_cell`) below R = 1.1. On every call, inside its 40-term
Horner loop, it recomputed each coefficient `(1.0 if k % 2 else -1.0) / (2 * k + 1)`: a modulo, a branch and a
division per term. The coefficients are now built once at import (`polar._E_HORNER`). They are the same
floats, used in the same order by the same `acc = acc * u + c` operations, so the result is the same double by
construction. `tent_solid_angle` (the sector's series) was already using precomputed floats. Its per-call
`reversed()` is now a precomputed tuple (`polar._OMEGA_HORNER`), a 4% gain.

## How tight "unchanged" had to be

The brief allowed 1e-12 absolute unless the protocols pin tighter. They do. Both pin bit-for-bit reproduction:
- The flow protocol v4 carry check requires `result`/`ok`/`error` equal to v3's JSON (§12.1), and the C10 replay asserts a bit-for-bit match (§12.2).
- The identifiability protocol's V1(a) spot-checks 200 cache nodes against the package "bit for bit" (§5.2), and F2 requires bit-identical records (§6).

So the target was **bit-identical**, and that is what was measured.

## Value comparison (`bench.py values` on both checkouts, then `bench.py compare`; `compare-output.txt`)

"Before" is `git archive HEAD` (a3c8a32) of `package/src` and the two loader files. "After" is this working
tree. Each value is stored as `float.hex` and compared for exact equality. The ident items are compared through
a SHA-256 of all their numbers.

| section | what | values | differing | max abs difference |
|---|---|---|---|---|
| tan_minus_angle | dense R in (1.0, 1.2]: 200 000 even steps, 2 001 log-spaced 1 + 10^x for x in [-16, log10 0.2], the 64 doubles either side of 1.1 | 202 124 | 0 | 0 |
| tent_solid_angle | the same grid | 202 124 | 0 | 0 |
| gap_one_cell | the same grid × h in {0, 0.3, 0.5, 0.9} × tent, sweep, sector (sector at h = 0, where it is quadrature: every 200th point) | 2 224 375 | 0 | 0 |
| check points | R − 1 = 4.4e-16, 1e-14, 1e-12, 1e-10, 1e-8, 1e-6; 1.1·(1 − 1e-12); 1.1, 1.5, 2, 5, 40; `polar.self_check()` rows | 80 | 0 | 0 |
| flow v4 C7 grid | 54 starts × 3 drawings, `one_cell_landing` (status, place, time, path length, steps) | 1 134 | 0 | 0 |
| ident v4 D and G strata | D seeds 0–199 (tent, sweep) and 0–19 (sector), G 25 starts × 3 drawings. Each item: every record and trajectory number of `generate_flow_world(seed, 1, 6, 0.25)`, the landing record `run(max_time=50, max_steps=200000)`, and for D tent/sweep `lik.predict_landing` and `lik.predict_end(0.25)` with exact gradients | 3 465 | 0 | 0 |
| **all** | | **2 633 302** | **0** | **0** |

The value JSONs (64 MB each) stay in the scratchpad. Their SHA-256 values are in `values-json-sha256.txt` and
differ by one field, `cpu_s`. Each side took about 220 s of CPU (`values-*-stdout.txt`). The new unit test
`test_polar.py::NearSurfaceSeriesSpeedupTests` checks bit-identity against the #28 formulation on 4 300 points
below 1.1.

## Timings (`bench.py time`, run as before, after, before, after; `timing-*.json`, `timing-*-stdout.txt`)

Per call (µs, best of 5 passes over 20 000 points; the smaller of the two runs). The R < 1.1 band is 1 < R < 1.1;
the R ≥ 1.1 band is 1.1 ≤ R ≤ 3.0. `gap_one_cell` is measured at h = 0.5.

| function | R < 1.1 before | R < 1.1 after | speedup | R ≥ 1.1 before / after |
|---|---|---|---|---|
| `polar.tan_minus_angle` | 2.498 | 0.930 | 2.69× | 0.143 / 0.145 |
| `polar.tent_solid_angle` | 0.998 | 0.962 | 1.04× | 0.238 / 0.237 |
| `regions.gap_one_cell` tent | 2.708 | 1.071 | 2.53× | 0.309 / 0.304 |
| `regions.gap_one_cell` sweep | 2.671 | 1.136 | 2.35× | 0.373 / 0.376 |
| `regions.gap_one_cell` sector | 1.213 | 1.161 | 1.05× | (the band includes quadrature points, R > 2.65 at h = 0.5; not a closed-form figure) |

For tent and sweep, the near-surface penalty falls from about 8× (2.7 against 0.31–0.37 µs, the "7×" of ident
PROTOCOL §15) to about 3.5× (1.07–1.14 against 0.30–0.38 µs). The sector's closed form keeps its penalty,
about 1.2 against 0.24 µs.

End to end, CPU seconds on the frozen grids (both runs each side):

| workload | before | after | speedup |
|---|---|---|---|
| flow v4 C7, 54 `one_cell_landing`, tent | 0.52, 0.51 | 0.43, 0.42 | 1.22× |
| flow v4 C7, sweep | 0.62, 0.60 | 0.52, 0.51 | 1.19× |
| flow v4 C7, sector | 144.5, 139.3 | 138.2, 138.6 | 1.01× (quadrature-bound) |
| ident D generating side, seeds 0–49 (world + landing record), tent | 0.51, 0.50 | 0.42, 0.41 | 1.21× |
| ident D generating side, sweep | 0.62, 0.61 | 0.50, 0.49 | 1.24× |
| ident decision side, `lik.predict_landing`, D seeds 0–49, tent | 0.15, 0.15 | 0.09, 0.09 | 1.73× |
| ident decision side, sweep | 0.17, 0.17 | 0.10, 0.10 | 1.71× |

Profile (`profile-before.txt`, `profile-after.txt`; cProfile, D seeds 0–49, tent):
- Decision side: `tan_minus_angle` took 0.111 s of 0.199 s (56%, matching ident §15's "about 60%"). Now it takes 0.046 s of 0.134 s.
- Generating side: it was 17% of 0.914 s. It is now 9% of 0.817 s. The rest is `flow.gradient`, coverage and grouping bookkeeping, and `dataclasses.replace`.

## What was not done, and why

- **Shortening the series (fewer terms when u is small) was not adopted** (reason corrected, review F2). A shorter sum is not bit-identical *by construction*: it is a different computation, so identity could only be shown by measurement on finite grids, which is weaker than the construction argument the adopted change rests on. It is not inherently last-bit-breaking. The change to the innermost sum is scaled by about u^(k−1) before it reaches the result. The reviewer's `review-scripts/trunc.py`, rerun here (`trunc-rerun-output.txt`), measured on the 102 018 dense points below 1.1:
  - an adaptive cut where u^n < 8.5e-22, dropping 18.9 terms on average: **0** values differing;
  - a cut at u^n < 8.3e-25: 0 differing;
  - a cut at u^n < 2^-60 (8.7e-19): **9** differing.

  The review also reports that dropping the top five terms changes 0 values. So many of the 40 terms are numerically inert for most inputs, and the earlier line "the remaining 3.5× is the 40-term sum itself" is withdrawn. A shorter sum could be faster, but only with an empirical identity argument. That choice is the lead's.
- **Unrolling the loop into one generated expression was not adopted.** It is also bit-identical. On 3.9.6 it measured about 20% faster again (0.74 against 0.91 µs), but it needs code generated at import, which is harder to review. It is available if the lead wants it.
- The ident run's whole-run CPU was not re-measured. Only the per-workload figures above were measured.

## Consequences for the pins (for the lead) — corrected (review F1)

Blob ids (`blobs-before.txt`, `blobs-after.txt`; git hash-object):

| file | before | after |
|---|---|---|
| package/src/obelisk/flow.py | 694ee7f4f492 | 3492538fd7c6 at 2212968; **e95d53385ea6** after the review errata (docstring and the two activation strings, F3) |
| package/src/obelisk/polar.py | 2cfb7bebe382 | d218bc27c520 |
| package/src/obelisk/worlds/flow_world.py | cb0d33e1a421 | f2e499c779e5 |
| package/tests/test_flow.py | f46bead30a0b | 1d27e4673847 |
| package/tests/test_polar.py | e55c4a789cae | ee262cf5da64 |
| package/tests/test_flow_world.py | 29645c1761c5 | df313f5abfab |
| package/viewer/src/flow.js | 2be459757084 | e67eafbced34 |
| package/viewer/src/flow-view.js | 28f86719f6ec | d1b3e27c18f3 |
| package/viewer/tests/flow.test.mjs | 139780c391c9 | df6b343f3ed5 |
| package/viewer/README.md | 34be562f5931 | 9c9655e17c71 |
| package/viewer/index.html | 9ed42eef88b2 | 94510819297f |

- **All three pinned files are now off the v4 pins of both protocols.** The flow protocol v4 (§2.6, §12) and the identifiability protocol v4 (§2.5) pin flow.py 694ee7f4f492, polar.py 18dc8c661cb8 and worlds/flow_world.py cb0d33e1a421. Now:
  - flow.py is e95d53385ea6 after the review errata (3492538fd7c6 at 2212968): docstrings, comments and the status strings, no executable change;
  - polar.py is d218bc27c520 (the coefficient tuples; bit-identical, see above);
  - worlds/flow_world.py is f2e499c779e5 (docstring only).

  polar.py was already off its pin before this change. 851ee06 (tracker #7, docstring only, committed 2026-10-26 after both reruns, whose run.logs record 18dc8c661cb8) had moved it to 2cfb7bebe382, and that commit is on `main`. `lik.py`'s integrator copy of flow.py 694ee7f4f492 is unaffected: no executable line of flow.py changed.
- **Recorded outputs that carry the old string.**
  - 48 of the flow rerun's 151 JSONs in `out/` (the `world-*` and `read-*` jobs) carry `law_status` "...(not ruled by Will; ...)".
  - The rerun's `criteria.json` carries it 24 times. That file is the machine-readable one the identifiability gate (§10) reads.
  - On the new blobs those jobs give the same numbers. Only `law_status`, `activation_in_law` and the window description string change.
  - **The protocol's carry jobs are unaffected.** C0, C11-tent and C11-sector carry no `law_status`. The earlier remark about "a carry check comparing whole result objects" applies only to a full reproduction of the 48 `world-*`/`read-*` JSONs, not to the protocol's carry check.
- **What a re-pin needs.**
  1. An amendment to **both** protocols, by their owner, naming the three new blobs (flow.py e95d53385ea6, polar.py d218bc27c520, worlds/flow_world.py f2e499c779e5, as on the tree once the errata are committed; recheck them with git hash-object at amendment time). It should cite this record as the evidence that polar.py's values are bit-identical (the construction argument, `compare-output.txt` with 2 633 302 values on both protocols' grids, and the review's independent rerun). It should state that flow.py and flow_world.py changed only in docstrings, comments and strings.
  2. The two protocols must move together. The identifiability gate (§10) requires the flow test's recorded pinned blobs to equal its own §2.5. Re-pinning the identifiability protocol alone would make its gate fail against the existing flow-rerun record. So the amendment must either accept this bit-identity record in place of a flow rerun on the new blobs, or the flow test is rerun.
  3. Whether the re-pin needs Will's word is the head's call. The v3 re-pin was made on his "re-pin the protocol".

  Nothing here changes a protocol.

## Tests

`PYTHONPATH=package/src ~/.venvs/obelisk/bin/python -m pytest package/tests -q -p no:cacheprovider --ignore=package/tests/repository`

- Before (`tests-before.txt`): 176 passed, 1 failed, 2 skipped.
- After (`tests-after.txt`, final tree): 181 passed, 1 failed, 2 skipped.
- `tests-after-intermediate.txt`: 179 passed. It was run before the two polar tests were added, and is kept as a record.
- The one failure is the same each time: the pre-existing `test_installed.py::test_console_example_writes_a_synthetic_reading`, where the venv's editable install points at another worktree.
- Viewer: `node --test tests/flow.test.mjs` passes 5 of 5, before (on the HEAD copy) and after (`viewer-flow-test-*.txt`). Its parity test runs `$PYTHON`, else `python3` from PATH, which resolved to `/usr/bin/python3` here (corrected, review F5). Since the errata it falls back to `/usr/bin/python3` explicitly (errata-applied.md).
- The viewer's other node tests were not run.

## Not verified

- The flow and identifiability protocol runs themselves were not rerun. Bit-identity was shown on their grids, through the package calls and `lik.py` calls listed above, not through their drivers.
- The sector arm of the ident decision side, which uses the cache, was not exercised. Its closed-form series values are covered by the dense grid.
- Timings come from a shared machine with load 2.9–4.3. The before and after runs were interleaved to even that out.

## Reproduce

```bash
git archive a3c8a32 package/src records/runs/20261023-flow-tent-default/_load.py \
    records/runs/20261024-ident-protocol/lik.py | tar -x -C BEFORE
cd records/runs/20261026-software-housekeeping
/usr/bin/python3 bench.py values BEFORE before.json; /usr/bin/python3 bench.py values ../../.. after.json
/usr/bin/python3 bench.py compare before.json after.json      # expect "bit-identical"
/usr/bin/python3 bench.py time BEFORE t-before.json; /usr/bin/python3 bench.py time ../../.. t-after.json
/usr/bin/python3 bench.py profile BEFORE; /usr/bin/python3 bench.py profile ../../..
```

Run "after" against the tree with these changes. The bench loads the package without its `__init__`, as
`_load.py` does, and asserts that every module resolves inside the ROOT it was given.
