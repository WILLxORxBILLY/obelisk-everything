# Replay and verification scope

After extraction, enter the directory containing the root SHA256SUMS.

~~~sh
sha256sum --quiet -c SHA256SUMS
cd new/blueprint-contact35
python3 -Bu replay.py --browser
~~~

Use Python with assertions. The tested environment was Linux x86-64, Python 3.12.14, Swift 6.0.3, Rust and Cargo 1.90, Lean 4.36.0 with Std, Bash, GNU tools, and Playwright with Chromium. Set CHROMIUM to its executable if necessary. Cargo needs its locked crates already cached or permission to download them. Toolchains, caches and the browser are external. All repository sources needed to run this study are bundled. Without `--browser` the data and file checks run without the interactive browser checks. Other included studies are historical dependencies. Their unrelated delivery archives are excluded.

[Cold log](logs/cold.log) records a rebuild of the pinned Rust interpreter and Swift bridge including comparison with the canonical historical transcript of 77 programs and 289 judgments. The Linux bridge substitutes Glibc for Darwin imports in a temporary file. No solver is added to the interpreter. For a faster rerun use `--exe /path/to/obelisk-lang --finite /path/to/finite` with the same prebuilt binaries. This skips the two builds and archived transcript replay.

| Evidence | Check |
|---|---|
| [Registers](pins.sha256) | Source copies and tools, D1–D7 and F1–F22 checked with their pinned hashes |
| [Native](native) and [alias](alias) | 20 regenerated programs plus three Graph programs. All 132 judgments flipped individually. Three invalid interface casts rejected |
| [Core](evidence) | 30 calls including repair, closure, composition and execution of decisions. Inputs and responses stored |
| [Rust](rust) | Independent direct forms, shortest paths, sign handling and inverse tapes, full launch tests |
| [Lean](lean) | Four Std files with 55 axiom inspections. Only standard Lean dependencies. See [proof scope](lean/README.md), [local word](lean/Race.lean) and [plane calculation](lean/Blind.lean) |
| [Flow](temporal.py) | Residual certificates, dual costs and brute force on 720 orders times four distances |
| [Compiler](compiler.py) | Sharp six-input Boolean circuit lower bound checked over every truth-table completion and every affine hyperplane of the surviving candidate |
| [First](atlas/check.py), [second](raceview/check.py) and [third](challenge/check.py) panels | Regenerate and compare the interactive sources and four static SVGs. Test the controls and narrow to desktop layouts |

The written results include the spectral identity, dimension bounds, bit complexity, minimum-cost flow proof and physical assumptions. The Lean files check indicated lemmas, not the interpreter or all the written proofs. All programs are deterministic. In the host generation step, test schedules and aliases determine the actual current operands of each call. The evaluated verdict expressions receive the allowed observations only. No native word certifies the physical wiring.

The runner compares generated programs, decision data and raw results to the release. It uses temporary directories. To rebuild the deterministic source archive run `python3 -B dist.py /tmp/Obelisk-Contact-35.zip` in this folder. The publication wrapper and its provenance checks are outside the ZIP to avoid self-reference.
