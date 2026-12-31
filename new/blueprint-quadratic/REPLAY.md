# Reproducing Blueprint 18

From the extracted bundle run `sha256sum --check --quiet SHA256SUMS` at its root. Then enter `new/blueprint-quadratic` in that bundle or the published checkout. Use Python 3.12 with assertions, Rust and Cargo 1.90, Lean 4.36.0, Node 24 and Bash. Have the locked Cargo dependencies available or cached. The browser pass requires Python Playwright and Chromium. The illustrated edition uses Pandoc. No change to any compiler source or global package is required.

~~~sh
node packet/quadratic-check.mjs | diff -u packet/quadratic-checks.json -
python3 -Bu replay.py --browser
~~~

A fresh build first replays 77 archived jobs and 289 judgments using the [pinned setup](../blueprint-dec21/replay.py) and checks its table. It then builds the same source in release mode. With an existing binary substitute `python3 -Bu replay.py --exe /absolute/path/to/obelisk-lang --browser`. Omitting `--browser` keeps the numerical, HTML and vector recomputation checks.

## Index of obligations

| Claim | Implementation | Evidence |
|---|---|---|
| Pinned input identity and Node results | [Replay](replay.py) | [Git blob and SHA-256 pins](evidence/dependencies.tsv), [Node JSON](evidence/quadratic.json) |
| Reduced columns and complete response panels | [algebra.py](algebra.py), [triangles.py](triangles.py) | [Actual traces](evidence/traces.json), [controls](evidence/finite.log) |
| Paired columns and leading constant | [paired.py](paired.py), [costs.py](costs.py) | [Live columns](evidence/paired.json), [expected costs](evidence/scale.csv) |
| Native signal and hidden input discipline | [rack.py](rack.py), [controller.py](controller.py), [service.py](service.py), [fastnative.py](fastnative.py) | [Requests](evidence/requests.jsonl), [runs](evidence/live.log), [paired replay](evidence/fast.log) |
| Admission, return, copied source, stop, learned replica | [controls.py](controls.py) | [Ledger](evidence/controls.jsonl), [adverse examples](evidence/controls.log) |
| Concentrated errors and prefix repair | [walk.py](walk.py), [finite.py](finite.py) | [Native walk](evidence/walk.json), [seeded attacks](evidence/finite.log) |
| Conditional response noise | [Coding and tests](noise/README.md) | [Native third frame](evidence/stochastic.json), [coding log](noise/checks.log) |
| Independent Rust, kernel proof components | [audit.rs](audit.rs), [Lean scope](lean/README.md) | [Rust](evidence/rust.log), [Lean dependencies](lean/axioms.txt) |
| Interactive and print checks | [Atlas source guide](visual/README.md) | [Offline tests](evidence/visual.log) |

The unscored first-call fixtures in [native](native/) are byte copies of issued programs. All later complete sources are deterministically reconstructed in registration order by the harness and checked against individual SHA-256 receipts. The ten baseline sessions appear in order E6, U6, E8, U8, the same four protected cases, U6 rollback, and stochastic third frame. Additional paired runs are separately indexed. No actual request uses an assertion containing its answer. The 53 named controls add post-run verdicts. Each also runs plain and with its assertion individually reversed. All of the latter must be rejected. For example, after installing the interpreter as `exe` run

~~~sh
"$exe" run native/U8Paired.obl
"$exe" run native/U8reuse.obl
"$exe" run native/U8predict.obl
"$exe" run native/D8drift.obl
~~~

The last program deliberately scores an admitted **wrong** reply in a changing installation. Read its [contract](ACCESS.md) before interpreting the judgment. Observing `all_satisfied` only tests the assertion actually made. The service tests use the external issuer, fixed-data installation contract and honest status channel. Only the released scalar bit is corrupted. The plots and standalone algebra checks are independent explanatory computations, never the source of a service response.
