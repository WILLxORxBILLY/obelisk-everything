# Replay Reports 149–154

[Results](README.md) · [Runner](verify.sh) · [Reference transcript](verification.log) · [File hashes](data.sha256) · [Render test](atlas/render.log)

The complete ZIP builds on 23-Audit.zip and contains earlier proofs, the pinned Claude files and Rust source. The Git branch contains the new research increment. Use a writable directory on Linux x86-64 with AVX-512, GCC and G++ 14.2 and gradual underflow. Use Python 3.12.14, python-flint 0.9.0, zstandard, NumPy 2.3.5, SymPy 1.14, Rust and Cargo 1.90, Lean 4.36.0 and matching Mathlib with absolute dependency paths on LEAN_PATH. Keep assertions enabled. No fast-math or implicit FMA contraction. Install dependencies separately. The [native build notes](../../REPLAY.md) document the stand-in for unavailable v8. The finite dictionary, comparisons and reversed judgments run through the Rust evaluator. They do not establish physical execution.

From the extracted archive root run

~~~sh
set -eu
(cd Native/w/fundamental/rust && cargo build --locked)
export B="$PWD/Native/w/fundamental/rust/target/debug/obelisk-lang"
o="$PWD/Claude-f25b2af8/finster-20261230"
cd finster/frontier24
sh verify.sh "$o" > my-verification.log
cmp verification.log my-verification.log
~~~

The transcript combines the independently run component outputs in runner order. The deliberate corrupt-tree test can emit an abort diagnostic on stderr. The script requires this input to fail, checks the reason and then requires the real replay to succeed. It separately deletes a charge in a temporary copy and rejects the incomplete graph. The two root replays use independent traversal of the stored trees and the same directed inequality library as discovery. Kernel coefficients are checked with a second algebraic implementation. The weakest local leaves have separate rational checks. [149](interval/README.md) gives the analytic dependencies and precision assumptions. The runner checks this increment and replays the original Beal chain. Earlier cited Finster theorems are dependencies with [their own replay](../closure23/Replay.md).

For a Git-only run, supply the peer source directory from [f25b2af8](https://github.com/WILLxORxBILLY/obelisk-everything/tree/f25b2af838cbf6afed3f037d5a496e9ae735558f/finster-20261230) with the eleven and fourteen kernels and use the same native recipe. All emitted files listed in data.sha256 should match before and after. The archive's old code may require the pinned historical source copies for its separate replays.

## Optional rediscovery

From this directory, choose previously nonexistent paths and run

~~~sh
export OMP_NUM_THREADS=4
sh interval/discover.sh "$o" "$PWD/redo-mid" mid
cmp interval/assemble.log redo-mid/output/assemble.log
cmp interval/effort.csv redo-mid/output/effort.csv
sh lower/discover.sh "$o" "$PWD/redo-low"
~~~

The second script regenerates the two passes of 153. The universal direct proof remains incomplete at 23/200. Its partial assembler must report holes. [lower/verify.sh](lower/verify.sh) checks the charged inequality including all replacement entries, and relies on the complete midpoint comparison. Discovery counts are for published search policies and include failed prefixes of those policies. The logs exclude exploratory experiments, CPU load, energy and elapsed time. No optimizer or dynamics is inferred from search effort.

## Figures

[Frontier.html](atlas/Frontier.html) is self-contained and works offline. The data include exact selections from the ledgers and rounded plotting coordinates. Only the readers and proofs determine signs. The two geometry plots rotate. The equality model projects five dimensions to three for display. The spectral cloud shows box labels and the pair heatmaps aggregate consecutive indices. Rendering additionally uses Playwright with system Chromium.

~~~sh
(cd atlas && python3 -B build.py && python3 -B render.py > my-render.log && cmp render.log my-render.log)
~~~

Browser versions and fonts can change raster bytes. All eight plates were inspected. To reconstruct the complete archive from a Git checkout at the published release, use [bundle.py](bundle.py) with the preceding ZIP and a new output path as its two arguments.
