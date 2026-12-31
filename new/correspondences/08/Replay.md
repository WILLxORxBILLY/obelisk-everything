# Reproduce Correspondences 08

Extract the zip into a fresh directory. From Obelisk-08, run

```sh
python3 -I replay.py
```

Python 3.10+ and its standard library suffice. Leave optimization off for internal assertions. The default verifies checksums, SVG structure, the Lean log structure, pin count, exact arithmetic tests and all regenerated program sources. It does not invoke external tools without the environment variables below. The source generator emits two complete programs to the release and verifies the digest of all nine.

## Optional independent checks

Set any combination of these environment variables to absolute paths and rerun the same command.

| Variable | What runs |
|---|---|
| REPO | Git checkout containing the objects in inputs.tsv. Verify every pinned path, blob and SHA-256. A shallow checkout may lack the peer commits. |
| PRIMARY | Local directory containing the ten PDFs with the filenames in papers.tsv. Compare digests. URLs are listed for independent access. Rebuilt PDF bytes can vary. |
| LEAN | Lean 4.24.0 executable. Check Dense.lean against Std with trust zero and warnings fatal. |
| OBELISK | Executable of the pinned obelisk-lang Rust build. Run all nine contact histories, validate interpreter source receipts, observations, inverse diagnostics and frame decisions. |

The build helper comes from 07. Use Rust and Cargo 1.90.0, locked crates or a cache, and a clone containing d92abba4. Run `bash native-build.sh /absolute/new/build/directory /absolute/obelisk/clone`. Set OBELISK to the printed B path. The script checks the language and stand-in core tree IDs and builds outside the repository.

Individual commands from this directory are

```sh
python3 -IB checks.py
python3 -IB native.py
"$LEAN" --trust=0 -DwarningAsError=true Dense.lean
python3 -IB native.py "$OBELISK"
"$OBELISK" run six.obl
"$OBELISK" run ghost.obl
python3 -B browser_test.py
```

The last command requires Python Playwright and Chromium on PATH. Use an isolated environment. It checks three exported SVGs at the default settings, two viewport widths and 31 parameter combinations. Browser serialization can vary across Chromium versions. Open atlas.html locally. There are no network dependencies. Generation flags such as --write are unnecessary.

## Reading the controls

Each .obl program emits one Boolean array. Bit zero is the contact receipt. The next mr bits are little-endian columns in event-role order, followed by m squared row-major measured Gram bits including the diagonals. The last 2m(r+2m) bits compare restored originals and copies against all axis, actor and target probes. Here r is eight. The 14-term program exhibits an exact exchange. The eight-term ghost program breaks containment. A raw matrix-product verifier rejects the latter even when a table receiver accepts. Host instrumentation exposes values on refused paths for grading. It is not an authorized release interface.

Dense.lean proves the numerical implications of the code bounds, surplus and core counts, the triple change of coordinates and pairing, the triangular cancellation, one correction identity, projector uniqueness under its stated decomposition hypotheses and a hidden-bit identity. The complete localization, capture, complexity, component and threshold proofs are written mathematics. Neither the Lean file nor the native run certifies a physical bank.
