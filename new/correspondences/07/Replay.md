# Reproduce Correspondences 07

Extract the zip into a fresh directory. From Obelisk-07, run

```sh
python3 -I replay.py
```

The default needs only Python 3.10+ and its standard library. It checks the manifest, plate structure, kernel-log structure, pin inventory, integer tests and regenerated native sources. The stored sources include a complete exchange and an accepted rooted episode. The generator digest covers all ten programs. Do not use Python optimization flags, which would suppress internal assertions.

## External verification

Set any or all of the following environment variables to absolute paths and repeat the same command.

| Variable | What runs |
|---|---|
| REPO | A Git clone with the objects in inputs.tsv. Verify every pinned path, blob and SHA-256. A single shallow branch may lack peer records. |
| LEAN | Lean 4.24.0 executable. Recheck Boundary.lean with Std, trust zero and warnings fatal. |
| OBELISK | Executable of the pinned Rust obelisk-lang build. Regenerate and run both moment examples and all eight delivery histories. Check source digests, captures, decisions and reversals. |

The reviewed native-build.sh was inherited from 06. Use Rust and Cargo 1.90.0, locked crates or a cache, and a clone containing d92abba4. Run `bash native-build.sh /absolute/new/build/directory /absolute/obelisk/clone`. Set OBELISK to the printed B path. The script checks the original language and stand-in core tree IDs and builds outside the repository.

The commands can also be run separately.

```sh
python3 -IB census.py
python3 -IB native.py
"$LEAN" --trust=0 -DwarningAsError=true Boundary.lean
python3 -IB native.py "$OBELISK"
"$OBELISK" run Root.obl
"$OBELISK" run Exchange.obl
python3 -B browser_test.py
```

The last test requires Python Playwright and Chromium on PATH. Run in an isolated environment. It loads inline HTML without a server, checks default SVG exports and interacts with the controls. Serialization may vary across Chromium versions. Open atlas.html locally for interactive use. Omit generation flags such as --write when verifying.

Root.obl reads an instrumented Boolean vector with zero-based indices. Bits 0–2 are the modular receipt, layout and their conjunction. Offsets 3, 9, 15, 21, 27 each begin a six-bit little-endian word for the actual product, candidate product, second candidate product, altered target and restored target. Offsets 33–80 hold the captured columns. Bits 81–82 are the sticky receipt and its conjunction with the layout. Offsets 83–88 hold the gated second result. The remaining bits test restoration against all basis ports. Instrumentation exposes speculative values for checking. The intended user output is bit 82 together with the gated word.

Exchange.obl reads 46 required positive hits, 25 zero differences of nonconstant monomials through order three on the varying half, then five fourth-order differences. The second example is generated in memory. It has 88 positive hits, 63 identical coefficients and five nonzero quartic differences. The integer test independently verifies both families through higher orders. The proofs cover all ranks. The executable examples fit the current 64-port limit.

The Lean declarations check the common-fibre obstruction, duplicate cancellation, surplus arithmetic, triangular separation, suffix cancellation, the terminal lower-bound injection and no-wrap arithmetic. Full proofs are written in the accompanying notes. No native execution or formal statement attests an external device.
