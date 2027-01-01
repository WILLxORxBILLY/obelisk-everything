# 22C · Run and audit

[Download the standalone source distribution](delivery/Obelisk-Gate-22.zip) · [Main program inventory](native/routes.zip) · [Exact route results](evidence/jobs.jsonl)

## One request

From this directory, with the matching `obelisk-lang` on PATH, issue

~~~sh
python3 -B gate.py E 96 ABC --ten -o /path/to/job.obl
obelisk-lang run /path/to/job.obl
python3 -B run.py obelisk-lang tenE096ABC --require-source native/tenE096ABC.obl
python3 -B run.py obelisk-lang allE191CBA
~~~

Choose a writable destination for the first two commands. The third and fourth are complete examples and do not need those commands. `--ten` selects the separately pinned five-step layouts. Without it the compiler uses the arbitrary-seed schedules. The input label takes family (all or ten), roster, three decimal seed digits and suffix. [The small result](evidence/quick.json) shows the returned packet. `run.py` compiles, runs a single native CLI process and verifies the emitted Graphs. No intermediate state is read back to decide any operation. The optional byte check refuses a changed input file before issuing the canonical program.

## Cold replay

Extract the distribution. From its top directory run

~~~sh
sha256sum --quiet --check SHA256SUMS
cd new/blueprint-gate
python3 -Bu replay.py --browser
~~~

The same command works in a checkout with the historical blobs available. The package includes their original bytes and the pinned manifest. The unmodified archived language and its historical core dependency build in a fresh temporary directory. The 77 original fixtures and 289 earlier judgments must agree with the [baseline](../blueprint-dec21/evidence/archive.tsv). The driver compiles a release binary there using the original lockfile. Configure Cargo to use a populated cache or permit it to obtain the locked dependencies. Installed tooling, Cargo packages and fonts are external dependencies. No CI job is needed.

The verified environment used Python 3.12.14 with assertions, Rust/Cargo 1.90.0, Node 24.22.3, Lean 4.36.0, Bash, Playwright for Python and Chromium. The optional browser checks run offline. Omitting `--browser` skips viewport and interaction tests while retaining HTML and source checks. With `--exe /absolute/path/to/obelisk-lang`, the driver skips the build and historical baseline. Use only the matching evaluator. The full run can take several minutes with parallel Rust and Lean builds.

## Verification inventory

| Replay | Scope |
|---|---|
| [Six pinned files](pins.tsv) | Exact SHA-256 and Git object IDs. Node runs the joint script in the pin directory. Its output must equal the published JSON bytes |
| [Independent Rust](audit/README.md) | Full signed multiplication, occupied addresses, rank, discrepancies, late repair, alternative targets. Expected observations in [traces](audit/traces.jsonl) are checked after native execution |
| [Native CLI](verify.py) | 540 arbitrary plus 20 designated successes. Seven judgments on each, 3,920 separate opposite runs. Every emitted body is compared with the stored ZIP member |
| [Native tour](tour.py) | One 150-request traversal between setup and undo, four opposite runs |
| [Faults](controls.py) | Original plus nine changed jobs with individually verified success or failure sets. Three additional rejected type or evaluation examples have no evaluable judgment |
| [Shifted inputs](evidence/controls.jsonl) | 160 actual post-install program runs, 480 inversions. Together with the ten fault jobs this gives 550 inversions |
| [Formal checks](lean/README.md) | 85 Lean dependency receipts, including 56 batches and the general live projection proof. Only standard Lean dependencies appear in [the exact log](lean/axioms.txt) |
| [Sparse reader](sparse.py), [version theorem](versions.py), [costs](ledger.py) | Recomputed enumerations and expression counts |
| [Route atlas](visual/README.md), [signed graph](lift/index.html) | Offline tests, print and responsive layouts. Second viewer reads only native tour edges in [tour.json](evidence/tour.json) |

In total **731 evaluated jobs and 4,474 individual judgment inversions** are checked across the four new native groups, counting the repeat of the original in the fault suite. Each inversion changes exactly one prove/refute directive, requires the symmetric difference of the unsatisfied index set with that singleton, and checks equality of all declared values. Four deliberately faulty jobs are rejected by judgments. The three additional denial cases exit 2 before any verdict. The original archive and the optional wrapper replay are separate.

The output from a successful CLI run has status 0. An inverted run of a fully passing job has status 2 with precisely the edited judgment unsatisfied. [The logs](evidence/controls.log) distinguish a failed assertion from a successful native E refusal. Lean checks mathematical lemmas and closed cases. There is no claim of a verified interpreter, automatic proof export of dynamic word selection, physical installation, real-time control or source access.

To regenerate a distribution, run `python3 -B dist.py /path/to/output.zip` from a clean study tree with the output outside the tree. The delivery directory is omitted to prevent recursion. The ZIP contains the compiler, all runnable cases, modified controls, formal sources, logs, browser sources and pinned inputs. Files beneath `pins` and the historical manifest retain their original context. Relative links within upstream exhibits can refer to other material at their source commits.
