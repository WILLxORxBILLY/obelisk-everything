# 23C · Reproduce the experiment

## Full cold run

Extract the distribution and run from its top directory.

~~~sh
sha256sum --quiet -c SHA256SUMS
cd new/blueprint-eight
python3 -Bu replay.py --browser
python3 -Bu supplement.py
~~~

Use Python with assertions enabled. The verified environment uses Python 3.12.14, Cargo/Rust 1.90.0, Node 24.22.3 and Lean 4.36.0. No Mathlib is needed. For `--browser` install Playwright for Python and Chromium. The checks use offline browser pages. Omitting that flag retains data and source checks. Use a populated Cargo cache or make the locked dependencies available. System tools and dependency caches are external. The legacy build and native sweep can take several minutes.

The first command after changing directories checks the 15 pinned sources, Node results, setup search, cost tables, [historical baseline](../blueprint-dec21/evidence/archive.tsv), compiled CLI, two Rust representations, eight Lean modules, the conditional response experiments and the atlas. The supplement checks every archived generated source against its individual invocation receipt and builds the ninth Lean module. To use an existing matching evaluator run `python3 -Bu replay.py --exe /absolute/path/to/obelisk-lang --browser`, which skips historical build and baseline only. Both drivers use temporary workspaces.

## One gate

With the archived evaluator on PATH, run the following from this directory.

~~~sh
obelisk-lang run native/EABCDDABC_terminal.obl
obelisk-lang run native/UABCDDCBA_temporal.obl
python3 -B eight.py E ABCDDABC implicit --fault 5 > /tmp/blueprint23.obl
obelisk-lang run /tmp/blueprint23.obl
~~~

The eight supplied letters are successful commands. The compiler inserts E after four. The bank label is E or U. The interface choice is `terminal`, `temporal` or `implicit`. Fault positions 0 to 7 count only successful multiplications. The fault injector adds one minus to that use's result. The predictor and readout receive no flag. Only the final test expectation depends on that choice. Each invocation is a closed native source with all steps already issued. The CLI emits JSON. Find `payload.result.values.packet`.

| Index | Meaning |
|---|---|
| 0 | Combined checks on installation, profiles, hit schedule and closure |
| 1 | Zero E guard. This alone gives no occurrence evidence |
| 2 | Clean order minus bit |
| 3 | Measured relative minus bit of formal signed words |
| 4 | Disagreement of 2 and 3 |
| 5 | Ordered first-child sign check |
| 6, 7 | Final grades and final root signs |

The first three examples give `[1,1,1,1,0,1,1,1]`, `[1,1,0,0,0,1,1,1]` and `[1,1,1,0,1,1,1,1]`. To see the collision compare the entire `values` object for the first source and [Omit](native/Omit.obl). The file hash changes. To see conditional continuation compare the `result` array in the `values` of [bound](native/EABCDDABC_bound.obl) and [pending](native/EABCDDABC_pending.obl). The paid delivery field is explicit.

## Inventory and negative controls

| Set | Executable bodies | Separate inverted judgments |
|---|---:|---:|
| [Full native](verify.py), 2 banks × 44 histories × 3 modes × 9 fault cases | 2,376 | 7,128 |
| [Single-opportunity receipt](commit.py), 2 banks × 44 × 2 deliveries | 176 | 352 |
| [Controls](controls.py), including repeat of the original | 21 | 61 |
| Total evaluated | **2,573** | **7,541** |

[All generated sources](native/bodies.tar.xz) contain both main and receipt sets. Additional controls and representative cases are in [native](native). Use `tar -xJf native/bodies.tar.xz -C /path/to/an/empty/directory` to unpack them. The [main](evidence/native.jsonl), [receipt](evidence/commit.jsonl) and [control](evidence/controls.jsonl) manifests give source bytes and SHA-256, canonical JSON value digest, failed indices and each inverted source digest. Every inversion must flip only its own success value while preserving all declared values. Exit 2 is required for any unsatisfied assertion. The two denied programs [Cast](native/Cast.obl) and [ReadGraph](native/ReadGraph.obl) fail before evaluation in both polarities. They are additional to the table.

[Native log](evidence/native.log) · [Response log](evidence/commit.log) · [Control log](evidence/controls.log) · [Structural search](evidence/structure.log) · [Costs](evidence/costs.log) · [Rust records](audit/routes.jsonl) · [61 Lean receipts](lean/axioms.txt) · [11 carrier receipts](railproof/axioms.txt) · [Browser checks](visual/audit.log)

The Rust service checks 1,584 occupied executions and 792 corresponding fixed-pivot trials. It tests both the direct and legal six-hit repair against the measured state. The packed trial compares its own signed projection after each change with a separate explicit bank. The formal components are mathematical proofs and finite computations. They do not verify the entire compiler or guarantee physical source custody.

The compiler consumes no Rust answer, pinned trajectory or browser table to drive its program. [verify.py](verify.py) compares the results afterwards. Read-only replay is the default. The individual `--write` and `--record` modes are for intentional regeneration. To rebuild the standalone capsule, run `python3 -B dist.py /path/outside/the/study.zip` in a clean study tree. The delivery directory is excluded from the archive to avoid recursive packaging.
