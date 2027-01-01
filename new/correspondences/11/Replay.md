# Reproduce the result

Unzip Obelisk-Correspondences-11.zip and enter Obelisk-11. With standard Python 3.10+ and assertions enabled run

```sh
sha256sum -c SHA256SUMS
python3 -IB replay.py
```

This portable core needs no repository or network. It compares deterministic logs, regenerates all six .obl sources, checks raw fixture data and the plate files, and runs the following proofs by finite computation.

| Program | Test |
|---|---|
| six.py | Smaller witnesses, 729 six-place tuples, 1,024 products per tuple, inverse restoration, comparison bounds |
| sections.py | Independent Sylow subgroup census and section exclusion |
| fibres.py | Both full alphabets, all four-axis products, stabilizers, minimal covers |
| square.py | Selected closure, every paired completion, all 512 starts |
| decide.py and census.py | All-rank algorithm, full rank-eight connected closed-set census and higher-rank constructions |
| axes.py | Missing-axis obstruction, roster probes and Echo.obl |
| native.py | Witness.obl and Route6/8.obl including substitution controls |
| lift.py | Square.obl, the two real orders as projected calculations, two laps and erasure |
| transport.py | Transport.obl, entry fixtures, native restoration and erased twins |

Open atlas.html directly in a browser. To exercise the controls and compare SVG exports, run `python3 -IB browser.py` with Python Playwright and the Chromium executable on PATH.

## Full verification

The portable core omits interpreter, kernel and upstream provenance tests unless the following paths are supplied. The build script requires an Obelisk clone with the base objects, Rust, Cargo and the normal locked dependency cache or registry access. It builds the archived language with its documented stand-in core in a **new** directory. Keep REPO pointed at an independent clone with all pinned branch commits and objects. No credentials are packaged.

```sh
export REPO=/absolute/path/to/obelisk-everything
bash native-build.sh /absolute/fresh/build "$REPO"
export OBELISK=/absolute/fresh/build/w/fundamental/rust/target/debug/obelisk-lang
export LEAN=/absolute/path/to/lean-4.24.0-linux/bin/lean
export NODE="$(command -v node)"
python3 -IB replay.py
```

For a split object cache set BLOBS to a bare Git directory containing the peer blobs. Otherwise REPO supplies all blobs. inputs.tsv supplies revision, path and expected Git object. A single-branch shallow clone may lack peer histories. Full verification runs 39 interpreter invocations, checking source digests, returned values, all seven native judgments and their seven deliberately reversed versions. Native execution here means interpreter execution on fixtures. It reports leaf occurrences for audit, without a conversion to physical clock or memory. Carrier.lean is checked with zero trust and warnings fatal. Its nine declarations concern the toggle, quaternion blindness, central outputs, signed row relations, stabilizers, adjoint collapse, contradiction update, five-axis parity and square. The full group-section lower bound and general classification are written proofs with separate finite checks. The four upstream JavaScript replays are compared to pinned JSON after parsing.

For an independent rerun of the earlier log, use the same environment and execute replay.py in new/correspondences/10 at a110dfc4. That earlier log is supporting evidence. The earlier hexagon helper inherited.py and native build recipe are reused verbatim. Do not pass --record to replay.py during verification. The release can be repacked from a clean directory with `python3 -IB package.py /tmp/checkpoint.zip`. The release subdirectory is excluded. Historical sibling and archive links in the Markdown refer to the repository.
