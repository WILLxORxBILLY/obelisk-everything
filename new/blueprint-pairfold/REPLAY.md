# Replaying Blueprint 15

Enter `new/blueprint-pairfold` in the isolated branch or the extracted replay bundle. Check the full manifest from the ZIP root with `sha256sum -c --quiet SHA256SUMS` first. This is a source release. It uses Python 3.12 with assertions enabled, Bash, Rust/Cargo 1.90, rustfmt, xz and Lean 4.36.0. The pinned Cargo dependencies must be available. The optional browser check uses Python Playwright with Chromium. Building the reading edition uses Pandoc.

## Reproduce the actual interpreter results

```sh
set -eu
d=$(mktemp -d)
export CARGO_TARGET_DIR="$d/target"
python3 -B ../blueprint-dec21/replay.py "$d/engine" > "$d/archive.tsv"
diff -u ../blueprint-dec21/evidence/archive.tsv "$d/archive.tsv"
python3 -Bu verify.py --engine "$d/engine" --browser
```

The historical setup verifies its 77 archived programs. The verifier builds the release engine, checks the dictionary, regenerates the schedules and all current programs, and compares the historical execution results against the committed evidence. The large programs are memory intensive. Use the sequential default or `--jobs 2` with sufficient memory. For a single native example after setup use

```sh
exe="$d/engine/target/release/obelisk-lang"
xz -dc native/Guarded.obl.xz > "$d/Guarded.obl"
"$exe" run "$d/Guarded.obl" > "$d/Guarded.json"
"$exe" run native/P.obl > "$d/P.json"
python3 -B guard.py "$exe"
```

Each positive check requires the exact input digest, exit 0, the expected number of judgments, satisfaction of all judgments and equality of every scored read vector. Each individual polarity flip must exit 2, reject exactly that index and preserve the read vectors. Each large circuit uses one aggregate Force judgment on the low-coordinate residual against constant zero, plus recorded comparisons of all eight coordinates checked by the replay driver. Force is used only at the audit boundary. A wrong expected read cannot steer any earlier calculation. The two collision programs use eight separate judgments apiece. The five assertions in the historical Delay file are also inverted individually.

## Independent checks

```sh
python3 -Bu verify.py --receipts-only --browser
bash lean/verify.sh
bash math/replay.sh
python3 -B visual/check.py --browser --snapshots "$d/screens"
```

Receipt mode reconstructs the sources including expected readings and checks their bytes, replays both full lattice tests in Rust, compiles the Lean checks and verifies the visuals. It skips the historical interpreter. The [atlas notes](visual/README.md) describe the interactive scope. The executable atlas runs Base wiring on editable inputs. The browser models faults separately. Use `phase.py` and `guard.py` for the stronger native installations. The math appendix and Lean guide identify the scope of the proofs.

## Exact dependency and evidence index

* [Pinned inputs](evidence/dependencies.tsv) gives local path, SHA-256, Git blob, commit and upstream path for all direct historical dependencies. The five files in `peers` are byte copies at `8c95d95bc14fc9c6fee22a826e8e57540a87ff93`. `PairFold.lean` and `Walk.lean` compile unchanged, `Delay.obl` runs unchanged, and `Pairs.lean` and `Walk.md` are source references.
* The earlier [native renderer](../blueprint-sparse/native.py) and [register library](../blueprint-sparse/machine.py) come from `1274c60b47f27716492fbb9215e398ef33a8589f`. `Capture.lean` imports Field through Bank, Counting and Geometry at that same pin. The compiler source set and baseline are pinned transitively by [the engine manifest](../blueprint-dec21/archive/engine.sha256), [programs](../blueprint-dec21/archive/programs.sha256), [sources](../blueprint-dec21/archive/sources.sha256) and [archive members](../blueprint-dec21/archive/members.sha256). [Dictionary](../blueprint-exterior/evidence/dictionary.json) is compared byte for byte. There are no synthetic adaptations of archived pass certificates in the new evidence.
* [pair.py](pair.py) defines the move, taps, observation matrix, reversible arithmetic and decoder. [emit.py](emit.py) builds the common loader and emits [native sources](native). [phase.py](phase.py) adds the tagged actor, counter and conditional sampling. [guard.py](guard.py) replaces local capture with independent fixed monitoring. [collision.py](collision.py) checks the historical trial and two raw terminal collisions. Removing the trailing audit produces a body of straight-line native expressions. The host supplies no runtime instruction choices.
* [Primary](evidence/native.log), [tagged](evidence/phase.log) and [guarded](evidence/guard.log) logs give name, ten numerator values, next site, command count, turns, directed pairs, peak slots, raw bytes, scored bits, individual flips, SHA-256 of source, body and expected read vectors. [Collision log](evidence/collision.log) records the historical control separately and the common first table, bytes, commands, turns, slots, scored bits, flips and SHA-256 for P and N.
* [Primary cuts](evidence/ledger.json) and [guard cuts](evidence/guard.json) index the two body tapes, including cumulative instruction positions, state regions, interior event indices and matrix. [Resource code](resources.py) checks the emitted operation counts. `evidence/load.bin`, `tape.bin` and `guard.bin` are concatenations of little-endian target and source unsigned 16-bit indices then one opcode byte, zero for other and one for turn. Prepend the loader and append its reverse for complete execution. The post-load tapes already include undo.
* [check.rs](check.rs) independently implements both words on bit-sliced profiles, a distinct enumeration of both classes and a flux stencil. It checks cuts through execution, physical destinations, operand restrictions during decode, read-only axes, cleared data and exact undo. [Rust replay](evidence/lattice.log) records the two exhaustive checks. [Mathematical Rust](math/decoder.rs) independently computes the statistics and complements in [its transcript](math/checks.log).
* [Lean guide](lean/README.md), [walk dependencies](lean/axioms.txt), [native gate lemmas](Capture.lean) and [gate dependencies](evidence/capture.log) separate kernel-checked components from the emitter and hardware assumptions. Neither the emitter nor the historical interpreter receives a formal compiler-correctness proof.
## Executed coverage

The interpreter suite comprises 18 acquisition programs, two one-step terminal controls and one historical program. All 21 passed and all 39 single-judgment inversions failed at the required index. The new circuits expose 1,033,008 audited coordinate bits on positive runs, checked again on the corresponding inverted runs. Native tests are fixtures with declared comparison tables. The two exhaustive Rust schedules each cover 25,545 tables with both private responses. These are distinct evidence levels. The guarded player adds three browser replays of the actual register commands to the 52 primary replays.
