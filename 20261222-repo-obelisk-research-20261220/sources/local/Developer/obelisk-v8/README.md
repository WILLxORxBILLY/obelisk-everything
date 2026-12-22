# Obelisk v8

[Five-layer specification](SPEC.md) · [Lean anchor](lean/V8Core.lean) · [Rust workspace](rust/Cargo.toml) · [Native agreement](logs/replay.log)

This repository implements four finite engines with five CLI commands. The language specification also defines higher-level proof obligations and analytic contracts. There is no general parser, quantum simulator or universal circuit lower-bound solver in this bootstrap.

| Engine | Command | Checked example |
|---|---|---|
| Recursive otherness and recovery | `otherness` | Two originals, four profiles, a collision requiring three supplemental labels |
| Operational quotient | `quotient` | 50,688 banks → 198 visible assignments → 33 classes, eight ports |
| C76 return | `c76_wiring` | 8,192 entries per wiring, overlap 1/64, coherent probability gap 1/33800 |
| Shared lift and recursive trace | `shared_lift`, `trace_r` | Pattern 60 fails only after combination of these two tests. S₄ radical dimensions 1, 23, 32 |

## Run

Use Bash from the repository root. Rust 1.90.0, Cargo, rustfmt, Lean 4.36.0 and Python 3.12 were used locally. The installed Rust tools are isolated under ignored `.local/toolchain`. On another Apple Silicon host without Rust, `bash toolchain.sh` obtains the versioned distribution archives and checks their published SHA-256 values. It installs under this directory. The Rust workspace can also use an existing compatible toolchain.

```bash
source env.sh
cargo test --locked --manifest-path rust/Cargo.toml -j1
cargo build --locked --manifest-path rust/Cargo.toml -j1
rust/target/debug/obelisk-cli otherness
printf '%s\n' '{"d":[2,1],"r":[0,0],"q":[0,1],"turns":[[1,2]]}' \
  | rust/target/debug/obelisk-cli otherness -
```

No argument after the engine selects its reference input. A trailing `-` reads one JSON object from stdin on commands with custom inputs. Output is one JSON object containing `payload` and `sha256`. Hash the UTF-8 compact sorted-key JSON serialization of the payload alone, without the final newline. It includes version, command, input and result. The native program uses its own serialization. Compare the actual equalities, recovery verdicts, Gram bits and trace entries across implementations. Each digest is verified in its own format.

| Custom input | Interpretation |
|---|---|
| `otherness` · `d,r,q,turns` | d lists at most 64 packed symmetric zero-diagonal rows. Column j is bit j. r and q are equal-length case readings and targets. turns is a list of [actor,target] in basis coordinates. Output includes basis rows, original probe indices, generator coordinates, [pairing,successor], collision or null, minimum extra labels and bits, per-case repair and [reading,extra,target] decoder triples. A constant extra coordinate can be dropped. |
| `quotient` · `table,labels` | A nonempty rectangular table indexed by state then port, with valid successor indices. labels has one integer per port. Result is the canonical greatest proper congruence or null when none exists, including incomparable maxima. The default additionally checks the bank's full-state certificate. |
| `c76_wiring` | Fixed WX then XY experiment. Produces all 32 signed branch matrices in NN,ND,DN,DD order and reduced rational pairs for six settings. Shared is a classical equal mixture. Coherent and Quadrature use relative phase 1 and i. |
| `shared_lift` · `raw,cases` | Each case lists 1–16 symmetric enlarged test matrices in common coordinates, with at most 64 packed rows each. raw is the top-block size. Each result mask selects tests by index. The default's masks 1,2,3 correspond to polynomial masks 8,1792,1800. A false obstruction flag leaves the lift unresolved. |
| `trace_r` · `h,g,depth` | h is a nonsingular packed symmetric matrix of dimension 1–64. g[i][j] packs the k entries of a symmetric cubic tensor. Depth is 1–32. The default derives H and T from the four-cube cover. |

## Reproduce the checks

```bash
shasum -a 256 -c SHA256SUMS
python3.12 -B scripts/sources.py
bash scripts/lean.sh
bash scripts/rust.sh
```

The first two checks verify the shipped snapshot and upstream fingerprints before logs are refreshed. Build timing in the Cargo log may change. [Lean](scripts/lean.sh) uses only `lean -j1 -DwarningAsError=true` with the existing sibling v7 compiled search path. [Rust](scripts/rust.sh) checks formatting, tests and compilation, then runs [replay.py](scripts/replay.py) against the pinned binary in the sibling v6 worktree. The replay requires the local study paths in the specification. It performs two identical CLI calls per command, independently hashes payloads and validates the legacy `expected` digests. The 51 trace batches cover all 528 upper-triangle pairs times 32 third arguments over three stages. Pattern 60's native check covers every XOR bit. Rust computes the ranks independently.

[Lean log](lean/V8Core.log) · [Rust log](logs/rust.log) · [Source fingerprints](logs/sources.sha256) · [Snapshot](SHA256SUMS)

The kernel proves the generic quotient criterion, port necessity, signed-order collision, sampled/coherent witness, spectator implication, backward recovery and shared-lift rank inequalities. The numerical bank census, higher cocycle test and tensor calculations run in Rust. The prior proofs for 99 states and analytic bounds are linked in the specification. They are outside the fresh kernel run.

The small [Pattern 60 fixture](fixtures/pattern60.json) is already included. [pattern.py](scripts/pattern.py) is an optional provenance adapter to the pinned upstream calculation. It reads the source with bytecode caching disabled and extracts the first and third matrices for both labelings. Its [generation log](logs/pattern.log) records all nine individual rank pairs. No legacy executable is needed for the Rust tests.

