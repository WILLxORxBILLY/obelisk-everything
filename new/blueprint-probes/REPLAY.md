# Verification

Use Rust and Cargo 1.90, Lean 4.36 and Python 3.12. From this directory,
with a December 21 replay containing `target/debug/obelisk-lang` and
`olean/ForceDictionary.olean`, run

```sh
python3 -B verify.py /path/to/dec21-replay
```

To create the replay first, from this same directory run

```sh
set -eu
d=$(mktemp -d)
export CARGO_TARGET_DIR="$d/target"
python3 -B ../blueprint-dec21/replay.py "$d/native" > "$d/archive.tsv"
diff -u ../blueprint-dec21/evidence/archive.tsv "$d/archive.tsv"
python3 -B ../blueprint-dec21/verify_native.py "$d/native"
python3 -B verify.py "$d/native"
```

The [pinned inputs](../blueprint-dec21/archive/) and
[replay notes](../blueprint-width/REPLAY.md) identify the evaluator and
the repository core stand-in. The replay needs locked crates, the toolchains
and the archived sources. Set `CARGO_NET_OFFLINE=true` with a populated crate
cache. The new verifier runs the entire width test suite, including the
historical control, then regenerates the earlier Rust tail readings. It
builds the unchanged December 21 Joint module in scratch and checks the
three new Lean developments and their axiom logs. The native tests check
generated program bytes, integer outputs, the complete handwritten probe
receipt and a negative control that flips one input bit. The final Lean
check for the 320-row program can take several minutes.

| Program | Native judgments | Additional checks |
|---|---:|---|
| [Two](native/Two.obl) | 4 | 48 transition rows and a mutation |
| [Chain](native/Chain.obl) | 2 | 192 computed pairs across four initial words |
| [Probes](native/Probes.obl) | 16 | Complete recorded evaluator payload |
| [Blocks](native/Blocks.obl) | 4 | 320 block totals from saved readings |

Each raw compiler invocation emits Lean and fails on its unused
`import StandardComplexity`. [Certificate files](evidence/cert/) include
the original stderr, raw bytes, adjusted bytes and Lean axiom reports. The
verifier requires the expected failure, byte-compares the emitted file,
removes only that one import for comparison, and runs strict Lean on the
checked copy. No new axioms, compiler edits, `sorry` or `native_decide`
are used. The mathematical proofs and concrete column certificates have
different scope. The latter do not prove the frontend or the evaluator.

[Combined log](evidence/verification.log) · [Rust suite](evidence/rust-full.txt)
· [Original two-site test output](evidence/two-rust.txt) ·
[Checkpoint test output](evidence/probes-rust.txt)
