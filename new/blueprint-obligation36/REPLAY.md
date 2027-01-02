# Replay and scope of verification

From the root of the extracted replay bundle run

~~~sh
sha256sum --quiet -c SHA256SUMS
cd new/blueprint-obligation36
python3 -Bu replay.py --browser
~~~

In a checkout of the research branch start with the second command. Use Python with assertions enabled. Tested on Linux x86-64 with Python 3.12.14, Swift 6.0.3, Rust and Cargo 1.90, Lean 4.36.0 with Std, Bash, GNU tools, Playwright and Chromium. Set `CHROMIUM` to an executable path if necessary. The locked crates must be cached or downloadable. All required repository inputs are included. Toolchains, browser and package caches are external. The scripts use temporary directories. Without `--browser` the numerical, compilation and file checks still run.

[Full rebuild](logs/cold.log) includes the archived 77 programs and 289 judgments against the historical transcript, a fresh build of the Rust interpreter, and the Swift Core bridge compiled with the archived Linux adaptation. To use prebuilt matching binaries pass `--exe /path/to/obelisk-lang --finite /path/to/finite`. This skips those builds and the historical transcript comparison.

## Audit map

| Layer | Evidence |
|---|---|
| Inputs | [Source and commit register](inputs/index.tsv), [byte pins](pins.sha256), the [foundations manifest](../blueprint-reuse29/pins/register.json) for D1–D7 and F1–F22, [historical archive](../blueprint-dec21/archive) |
| Algorithm | [compiler.py](compiler.py) obtains the plane from native comparisons and executes finite closure. [partition.py](partition.py), [star.py](star.py), [context.py](context.py), [unfold.py](unfold.py) and [service.py](service.py) use the recovered structure for their respective tasks. See also [cover/check.py](cover/check.py). |
| Swift | 34 calls. [Requests and replies](evidence) and [actor supplement](cover/evidence) include repair, composition, minimization and execution of decision programs. |
| Native | [18 programs](native) plus [six actor programs](cover/native). The runner tests the expected judgments and their 120 individual reversals. Raw outputs are archived. Native covers and force concern the supplied case supports. |
| Rust | [verify.rs](rust/verify.rs) tests signed shared and split execution, cyclic rotations and exact undo, searches shorter words, and checks partition recovery for 26,442 partitions through nine names per bank and larger structured examples. [colour.rs](rust/colour.rs) independently checks the grade circuit, all hot pairs and binary-colouring exclusions. |
| Lean | [Excursion](lean/EXCURSION.md) proves the placement condition. [Fair](lean/FAIR.md) proves the finite recurrence reduction. [Receipt](lean/Receipt.lean) checks the two-turn identity and predecessor recovery. [Colour](lean/Colour.lean) checks the norm, hot return and Ramsey components. [Service](lean/Service.lean) checks grade closure, duties, phase counts, four-command exposure windows and a period argument lemma on the actual word. [Runs](cover/Runs.lean) checks the supplemental recurrence lemmas. Six Std files, 41 axiom inspections. |
| Visuals | [Cycle checks](atlas/check.py) cover 2,596 signed traces and inverses. [Lab checks](lab/check.py) cover 6,720 openings in six regimes and the 203 six-name partitions on both banks. Three SVG plates and two interactive HTML files regenerate exactly. Browser controls run at widths 320, 390, 768 and 1280. |

See [logs](logs), [generated records](generated) and [the supplemental Lean log](cover/runs.log). The study compares regenerated data, native programs and raw responses to the checked files. The complete combinatorial minima and physical conclusions use written arguments. Lean verifies specified components. It assumes the stated mathematical models and does not authenticate equipment or verify the interpreter.

To reproduce the deterministic source distribution, run `python3 -B dist.py /tmp/Obelisk-Obligation-36.zip` here. The external reader, PDF wrapper and publication receipts are excluded to avoid self-reference.

