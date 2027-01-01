# Reproduce the contact audit and the joint certificate

[Results](README.md) · [Runner](verify.sh) · [Expected output](verification.log) · [Pinned SHA-256](origin.sha256) · [Generated data](data.sha256) · [Render checks](atlas/render.log) · [Image digests](atlas/images.sha256)

Use a writable directory. The archive preserves the earlier collaborative work, native source build, the original 119–120 inputs, the new 24 files from [Claude’s branch at f25b2af8](https://github.com/WILLxORxBILLY/obelisk-everything/tree/f25b2af838cbf6afed3f037d5a496e9ae735558f/finster-20261230) and the two algorithm/discovery references. A source checkout may instead supply those pinned files separately. Give the new source root the directory structure in origin.sha256, including all 21 files of fourteen. Set B as in [native setup](../../REPLAY.md) for a source-only run. The original v8 dependency is unavailable. The native evaluator uses the documented stand-in.

Run with Python 3.12, python-flint 0.9.0, SymPy 1.14, NumPy 2.3.5, zstandard, GCC and G++ 14.2 on x86-64 Linux, Rust and Cargo 1.90, Lean 4.36, matching Mathlib with absolute dependency directories on LEAN_PATH, Playwright and system Chromium. Use assertions and the supplied build flags. Floating diagnostics only reproduce the source behavior. Exact rational or directed verifiers establish the numerical claims.

From the extracted archive root run

~~~sh
set -eu
(cd Native/w/fundamental/rust && cargo build --locked)
export B="$PWD/Native/w/fundamental/rust/target/debug/obelisk-lang"
export OPENBLAS_NUM_THREADS=1
new="$PWD/Claude-f25b2af8/finster-20261230"
old="$PWD/Claude-b0e26f1e/finster-20261230"
cd finster/contact22
sh verify.sh "$new" "$old" > my-replay.log
cmp verification.log my-replay.log
cd atlas
sha256sum -c images.sha256
python3 -B build.py
python3 -B carrier.py > my-model.log
cmp carrier.log my-model.log
python3 -B render.py > my-render.log
cmp render.log my-render.log
sha256sum -c images.sha256
~~~

The runner compares the 24 source hashes, all generated table and tree hashes, kernel reconstructions, directed local coverage and weakest-leaf checks, numerical diagnostics, full rational certificates for the two bulk cells, interior witnesses, the regenerated 120 grafts and shifted local tests, both readers for each further result and the native judgment reversals. It checks 32 printed Lean theorem dependencies in five files. These are formal scalar lemmas. They do not formalize the entire matrix, measure or code-correctness argument. The signed stationarity tests, variational prices and discovery calls are separate units of accounting. The original floating search effort cannot be recovered from the logs.

The two complete base proofs of 119 are inherited. For a full historical replay in addition to the above, from finster/contact22 run

~~~sh
(cd ../closure20/audit && OMP_NUM_THREADS=2 sh full.sh "$old") > my-base.log
cmp ../closure20/audit/full.log my-base.log
~~~

That script expects the upper historical pass to leave 6,283 boxes and checks the separate proof of all of them. It concerns the earlier pair of prices. No generalization of those cells to FOURTEEN is made. The present release replays the grafts, both shifts and all new proofs. It does not rerun the entire inherited base calculation.

[HTML generation](atlas/build.py) reads exact fraction tables. [Geometry export](atlas/carrier.py) verifies unit vectors, orthonormal projection, triangle winding, unit normals and the GLB structure after serialization. [Offline rendering](atlas/render.py) checks the seven panels on desktop and mobile, rotations, the 122/123 switch, all row-pair choices and all slider endpoints. Screen positions, mesh tessellation and displayed decimal values are illustrative. The CSV fractions and rational readers control the decisions. A different renderer, font set or NumPy build can change the graphics digests.

[Archive writer](bundle.py) takes the previous 21-Audit.zip and an output filename in that order. Use the published checkout with the pinned peer commits available in Git. It compares each new tracked file with its committed blob, checks the 24 source hashes, carries the earlier audit inputs forward, adds the algorithm and discovery references and tests the resulting ZIP. The generated archive is for convenience. The branch contains the checks, pictures, logs and proof sources directly.
