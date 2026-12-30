# Verification from the study directory

Use Rust and Cargo 1.90.0, Lean 4.36.0, Python 3.12 and the locked Rust crates. The dependency [blueprint](../blueprint-dec21/) is the unchanged previous edition. Only tooling and experiments in this directory are new. The native compiler source, its core stand-in, inputs, build commands and Lean module pins are in [the prior replay](../blueprint-dec21/README.md) and [module list](../shared-boundary/modules.txt).

For an existing replay with `target/debug/obelisk-lang` and `olean/ForceDictionary.olean`, pass its directory as the argument to verify.py. For a fresh replay use these commands in a checkout containing the pinned sources or the verification bundle.

```sh
set -eu
d=$(mktemp -d)
export CARGO_TARGET_DIR="$d/target"
python3 -B ../blueprint-dec21/replay.py "$d/native" > "$d/archive.tsv"
diff -u ../blueprint-dec21/evidence/archive.tsv "$d/archive.tsv"
python3 -B ../blueprint-dec21/verify_native.py "$d/native"
python3 -B verify.py "$d/native"
```

For just this edition's Rust checks use `cargo test --locked --release -- --nocapture --test-threads=1`. For the two standalone mathematical developments use `lean -DwarningAsError=true lean/Population.lean` and `lean -DwarningAsError=true lean/Alignment.lean`. Checkpoint.lean imports the earlier Joint module, which verify.py builds in a fresh directory. The verifier also regenerates the 16-word Rust data and native circuits, verifies every output of the population circuit, checks all native judgments, and regenerates both raw Lean certificates. An adjustment removes just the unused StandardComplexity import. The verifier compares raw and adjusted versions separately, checks the adjusted certificates with strict Lean flags and compares the printed axiom reports. Printed declarations use subsets of propext, Quot.sound and Classical.choice. No added axioms, sorry or native_decide are used in these developments.

The verification run used `CARGO_NET_OFFLINE=true python3 -B verify.py /workspace/scratch/dec21/replayed` with the prior isolated build and cached crates. [Run log](evidence/verification.log) · [native integer oracle](evidence/native.txt) · [raw compiler diagnostic](evidence/cert/raw-error.txt). Rust, native column checks and Lean semantic proofs are different evidence. The native certificates verify concrete judgments on the emitted columns. They do not prove that the parser, compiler, integer implementation or diagrams are free of bugs.
