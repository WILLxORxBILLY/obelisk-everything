# Replay · Blueprint 34

Extract the archive. At its root run

~~~sh
sha256sum --quiet -c SHA256SUMS
cd new/blueprint-feedback34
python3 -Bu replay.py --browser
~~~

The test machine used Linux x86-64, Python 3.12.14 with assertions, Swift 6.0.3, Rust and Cargo 1.90, g++ 14.2, Bash, GNU SHA-256 utilities and Lean 4.36.0 with Std. Provide the locked Cargo dependencies in cache or allow Cargo to acquire them. Playwright with Chromium is needed only for the browser checks, with `CHROMIUM` as an optional executable path. Allow several GiB of memory and a few minutes. Toolchains, browsers and package caches are external. No source checkout or GitHub access is required in the extracted directory.

[Cold replay](logs/cold.log) rebuilt the original archive interpreter and Swift bridge, regenerated and compared the archived payloads, ran the synthesis and verified the first atlas. The [second atlas](logs/group.log) was checked separately and added to the combined replay. Without `--browser` both visualizations still regenerate and compare. With `--exe /absolute/path/to/obelisk-lang --finite /absolute/path/to/finite` the runner skips rebuilding those tools and the historical transcript comparison. A separate run on the extracted distribution uses these prebuilt binaries. Intermediate output goes to a temporary tree. A source-only rebuild of the deterministic distribution uses `python3 -B dist.py /tmp/Obelisk-Feedback-34.zip`. Publication wrappers in delivery are excluded from the archive.

## Evidence map

| Layer | Reproduced check | Scope |
|---|---|---|
| Demand | [Original generator](../blueprint-demand33/compiler/demand.py) and [log](../blueprint-demand33/logs/demand.log) | 22 Core calls, 12 previous programs, 53 judgment reversals, all 8,192 reply rows and sender |
| Contact | [Core](generated/core.json), [native](generated/native-input.json), [log](logs/acquire.log) | Nine finite instances and a decision evaluation. Ten-case witness and both pivot banks |
| Allocation | [Core transcript](generated/allocation-core.json), [native](generated/allocation-native.json), [log](logs/allocation.log) | 168 closures, two regenerated graphs, unbalanced controls and actual circuit outputs |
| Rank and correction | [Native](generated/native-circuits.json), [log](logs/system.log) | Rank conversion checked on 620,928 inputs, 456 in interpreter. Receiver 928 native cases. Opposite verdicts with identical answers at two errors |
| Turns | [Native](generated/native-system.json), [costs](logs/driver.log) | Four full grade paths on input 513,977 with direction 7 and error at one-based position 11, forward and backwards |
| Independent replay | [Rust sweep](logs/rust.log), [Rust allocation](logs/allocate.log) | All 144,055,296 permitted joint reports, 29 output bits each. Separate 25,984 signed round trips per bank and 73,872 graph runs |
| Passive reader | [Affine](parity/replay.log), [native](parity/native.log), [plateau](logs/bound.log), [fixed](fixed/replay.log) | All 15,523,200 rank reports packed, independent pivot recursion through depth ten, 203,490 subset tests |
| Formal components | [Contact](lean/Contact.lean), [reader](parity/Split.lean), [fixed](fixed/Fixed.lean) | [Axiom output](logs/lean.log), [reader output](parity/lean.log) and fixed log. Only ordinary Lean foundational dependencies, no new axioms or proof holes |

There are 16 new native files in `native` with 39 individually inverted judgments, plus two in `fixed` with five and one in `parity` with three. All 47 mutations are required to fail. Lean checks the noisy signature implication, outside-class collapse, arithmetic inequalities, edge projection, saturation, split arithmetic, pivot shear, exact 24-read cut and fixed coding lemmas. The exchange proof, general read allocation, NP reduction, long-horizon construction and physical interpretation are written mathematics. Lean does not certify the complete interpreter or hardware.

## Interfaces and exact restoration

`generated/*.json` gate arrays use indices 0 and 1 for constants, then inputs low bit first, then previous gates. The 29 receiver outputs are 20 raw, three displacement, five syndrome and one verdict. The allocation programs use one-hot row, two nine-pin supports and zero or one erroneous report pin. They return received words, group and local index, two hit bits and error indicators. Old support memberships need not be reconstructible from the receiver's output. Retain the originals to uncompute.

Each `tapes/*.bin` has nine little-endian u32 entries for mutable count and eight stage lengths, followed by pairs of signed i16 actor and unsigned u16 target with the inverse orientation in the high bit. Fixed roots use −1 through −8 and pivot −9. Mutable slots are 0–19 raw, 20–22 independent alternative, 23–50 initialized reports, 51–78 test error, 79–107 caller XOR targets, 108–366 clean work. The two logical values use the two first positive roots. Replay backwards with orientation toggled. The `Join` and `Split` filenames denote shared and distinct addressed triples. File selection is installation, never decoder side information.

[First atlas](atlas/check.py) checks both signed routes and 428,736 decoder instances in local Chromium. [Second atlas](group/check.py) runs both compiled Boolean networks on all 73,872 cases. The tests exercise controls, refused assumptions, independent faults, widths from 320 to 1280 pixels and offline execution. The third plate and both atlases are also embedded in the published report.
