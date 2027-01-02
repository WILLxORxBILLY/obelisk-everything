# Replay and verification scope

From the extracted directory with the top-level manifest run

~~~sh
sha256sum --quiet -c SHA256SUMS
cd new/blueprint-installed37
python3 -Bu replay.py --browser
~~~

Use the last two lines from the branch checkout. Tested with Python 3.12.14, Linux x86-64, Rust and Cargo 1.90, Swift 6.0.3, Lean 4.36 with Std, Bash, GNU tools, Playwright and Chromium. Toolchains, browser and package caches are external. The locked Cargo dependencies must be cached or downloadable. Set `CHROMIUM` if necessary. Assertions must stay enabled. The runner uses temporary paths. Without `--browser` the arithmetic and byte checks still run. For matching prebuilt binaries use `--exe /path/to/obelisk-lang --finite /path/to/finite`. This skips the archived baseline and both builds.

The [full replay log](logs/cold.log) includes a fresh interpreter build, 77 historical programs with 289 judgments checked against the earlier archive transcript and the pinned Swift Core bridge. The [input register](inputs/ledger.tsv) records peer commits, source paths and hashes. [Pins](pins.sha256) and the older register cover the imports and D1–D7/F1–F22. No compiler was modified. In the bundle only the historical dependencies needed for this investigation and related studies are included. Some links inside copied peer papers refer to their original surrounding repositories.

| Check | Scope |
|---|---|
| [Synthesis](synthesize.py) | 15 programs, 89 inverted judgments, 56 Core calls. Includes original bank closure, tree synthesis, Core repair, native three-bit counters for all 877 placements on both banks and all occupied slots restored. |
| [Width](width.py) | Four programs, 18 inversions, four Core calls. The two independent reruns of the bank closure have the same source bytes as the earlier alphabet fixtures. Two 156-row native panels and 39,326 cyclic grid positions in the all-size construction. |
| [Graph](graph/check.py) | Four programs, 22 inversions and four type-rejection controls. The two-bank split traces and path certificates are in [cuts.json](graph/cuts.json). |
| [Relay](relay/check.py) | Two programs, 20 inversions and four Core calls on 203 placements per bank. [Rust enumeration](relay/relay.rs) includes all 1,048,576 directed graphs with four mobiles and one hub. |
| [Signed replay](rust/law.rs) | Direct form and signed inverse convention, 806,400 charged triples, 17,680,320 seven-offer sweeps, and exhaustive positive prefix checks. [Exact log](logs/rust.log). |
| [Formal scope](lean/RANK.md) | [Rank](lean/Rank.lean), [Gate](lean/Gate.lean), [Live](graph/Live.lean), [Detector](relay/Detector.lean). 34 axiom inspections with standard Lean dependencies. |
| [Interactive](atlas/check.py) and [plates](atlas/figures.py) | Numerical trace replay, 12,278 seven-offer traces at two banks and seven rotations, undo, controls at widths 320, 390, 768 and 1280, and deterministic SVG generation. |

Total for the new work is 25 native program runs with 149 judgments inverted individually, plus the four type errors, and 64 Core calls. See [evidence](evidence), [generated records](generated), [the actual programs](native) and [logs](logs). The inversion harness requires the flipped judgment to fail. The main generator compares all the values under the mutation. The compact archive keeps source and value digests, mutation digests, and the Core requests and replies. Native tests exercise the unsigned profile and Graph data paths. The independent Rust implementation extends the main grade computation with a canonical positive actor sign at issuance. The structural proofs in §4 and the combinatorial classifications are written proofs. Lean checks their identified components and the general rank theorem, without formalizing the compiler or proving that an offer occurs.

For the 877-row experiment Swift's finite endpoint has a 512-case limit. Native execution still evaluates all rows. Before Core repair the runner removes duplicate fresh words, checks their target consistency on all original rows by expanding the decoder, and separately deduplicates the full pairs of hit record and target for the negative control. No ambiguity is resolved by deleting a conflicting answer.

Run `python3 -B dist.py /tmp/Obelisk-Installed-37.zip` from this study to regenerate the source archive. Distribution metadata, external reader and print wrapper are kept outside it to avoid self-reference.

