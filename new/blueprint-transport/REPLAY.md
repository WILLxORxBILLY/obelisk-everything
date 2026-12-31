# 19.2 · Replay and evidence index

From the unzipped directory check `sha256sum --check --quiet SHA256SUMS`. Then work in `new/blueprint-transport`, or in that directory of the published checkout. Use Python 3.12 with assertions, Bash, Node 24, Rust and Cargo 1.90 with access to locked dependencies, and Lean 4.36.0 with its bundled solver. The browser audit also requires Playwright for Python and Chromium. Rendering the reading edition separately uses Pandoc. The archive contains source and prior dependencies, excluding installed toolchains, third-party caches and browser.

~~~sh
node packet/marked-geometry-check.mjs | diff -u packet/marked-geometry-checks.json -
python3 -Bu replay.py --browser
~~~

A fresh replay verifies the 35 inputs, recreates the original engine in a temporary directory, checks 77 historical programs and 289 judgments against the archived receipt and builds that unmodified source in release mode. To substitute an existing original executable, run `python3 -Bu replay.py --exe "$exe" --browser`. Omit `--browser` to retain numerical, generated HTML and vector checks without browser inspection. The replay tests the preserved body takes the actual input matrix. Neither an indexed result table nor a Python echo supplies the controller's scalar. The Rust harness, atlas and external audit compute separate references. The optional `python3 bench.py "$exe" 25` produces a new local timing sample. Timing is never used as a pass/fail assertion.

## Independent paths

| Obligation | Replay | Exact output |
|---|---|---|
| Pinned foundations and packet | [Node source](packet/marked-geometry-check.mjs) | [Source receipts](evidence/dependencies.tsv), [Node output](evidence/marked.json) |
| Actor, inverse and product verification | [Rust](audit.rs), [all states](exhaust.py) | [Rust](evidence/rust.log), [exhaustive batches](evidence/exhaust.jsonl) |
| Tight bounds and synthesis | [Enumeration](length/optimal.py), [effective preparation](length/positive.rs) | [Finite certificates](length/checks.log), [positive witnesses](length/positive.log) |
| Symbolic lemmas and bit-vector identities | [Lean scope](lean/README.md), [script](lean/verify.sh) | [Axiom disclosures](lean/axioms.txt) |
| Fixed jobs, acquisition and noise | [Emitter](machine.py), [caller](pipeline.py), [previous decoder](../blueprint-quadratic/controller.py) | [All 46 sessions](evidence/pipeline.jsonl), [summary](evidence/pipeline.log) |
| Negative controls and restoration | [Extra options](extras.py), [checks](negative.py) | [169 jobs](evidence/controls.jsonl), [summary](evidence/negative.log) |
| Learned continuation | [Compiler](replica.py) | [14 jobs](evidence/replicas.jsonl) |
| Native costs and extrapolation | [Programs](costs.py), [aggregate](ledger.py) | [Layouts](evidence/costs.json), [matched totals](evidence/totals.json) |
| Geometry and interactive dependency diagram | [Atlas](visual/index.html), [controls](visual/README.md), [validation](visual/check.py) | [Print PDF](visual/plates.pdf), [inspection](evidence/visual.log) |

The 189 native files contain 169 controls, 14 learned programs and the first 32-input test batch for each of six words. [Exhaustion](exhaust.py) regenerates every batch, verifying the full intermediate and inverse path and storing midpoints, source and path hashes. The 183 scored programs are checked and inverted separately. The actual adaptive calls have no post-hoc expected answer in the source. Each record in `pipeline.jsonl` contains source SHA-256, the three inputs, native and delivered answer, then the live auxiliary masks in forward order. The caller checks every reverse result against the actual input. `--record` in the individual generation scripts is only for deliberate rebuilding of evidence.

~~~sh
"$exe" run native/paperUsetup.obl
"$exe" run native/best7Udata.obl
"$exe" run native/fiveUreuse.obl
"$exe" run native/fivecliquedata.obl
"$exe" run native/eightUreuse.obl
"$exe" run native/eightPaiddata.obl
"$exe" run native/fivespectatorwrongC.obl
"$exe" run native/fivedataclone.obl
"$exe" run native/fivedatamove.obl
"$exe" run native/ReplicacodedU8.obl
~~~

The last control group deliberately includes a wrong accepted bit, a rejected copy and an undetected monitor move. A successful assertion about an adverse outcome confirms that failure mode. The learned example has no mounted contacts. The Lean checks establish the listed symbolic facts, lower-bound witnesses and finite identities. The general simultaneous optimum, synthesis search completeness, source reasoning and costs also rely on the written proofs and separate execution checks. Lean's native SAT certificate path is disclosed, with a second set of kernel axis checks.
