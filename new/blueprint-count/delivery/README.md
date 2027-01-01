# Blueprint 27 · Verified distribution

[Self-contained reading edition](Report-27.html) · [Replay archive](Obelisk-Count-27.zip) · [Two print plates](Plates-27.pdf) · [Source instructions](../REPLAY.md) · [File digests](SHA256SUMS)

The ZIP contains all 53 study files at [9f8f9d262559dc35cb17c6b39a69f504c659ef45](https://github.com/WILLxORxBILLY/obelisk-everything/tree/9f8f9d262559dc35cb17c6b39a69f504c659ef45/new/blueprint-count) and the required historical inputs. There are 553 entries, 4,828,877 bytes and SHA-256 `c1910db72822cc170536ce788c081f45315f7c86cc69979e53535d3de721f854`. Working tree and independent Git checkout produced byte-identical archives. Toolchains and locked Cargo packages are external.

[Cold replay](cold.log) includes the engine and Swift Core builds, original archive, native derivation, historical controls, new grouped native circuits, Rust, Lean and visual tests. The [extracted replay](extracted.log) uses the same verified engine and Core executables and regenerates the research results from the ZIP. [Report inspection](inspect.log) exercises the embedded application offline. The HTML contains the two longer mathematical proofs as well as the report and usage instructions.

Run `python3 -B check.py` next to this file to check delivery hashes, member hashes, ZIP integrity, file names and equality to the published source. To regenerate the reading edition with Pandoc, run `python3 -B reader.py`, then `python3 -B inspect_report.py`. To print the two diagrams, run `python3 -B ../visual/print.py plates.pdf`. PDF metadata can vary.
