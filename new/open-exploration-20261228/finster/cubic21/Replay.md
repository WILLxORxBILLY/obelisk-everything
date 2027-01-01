# Reproduce Reports 127–134

[Results](README.md) · [Runner](verify.sh) · [Exact output](verification.log) · [Atlas regression](atlas/render.log) · [Previous bundle](../closure20/Replay.md)

Use the writable audit archive with its directory structure intact. The Git snapshot and archive include source inputs for the present work. The full archive also carries the native build tree, the historical joint proofs and the pinned peer sources. Use the [existing native instructions](../../REPLAY.md) for a repository-only build. The unavailable original v8 dependency still uses the documented obelisk-core stand-in.

The recorded run uses Python 3.12.14 with assertions enabled, NumPy 2.3.5, SymPy 1.14, Lean 4.36 and matching Mathlib, Rust and Cargo 1.90, Playwright and Chromium on Linux. Set LEAN_PATH to the absolute Mathlib and dependency build paths, for instance by making the entries of lake env printenv LEAN_PATH absolute in the Mathlib checkout. Set B to the native executable as below. Keep the comparison tree alongside this bundle because the two seven-row readers also use pinned earlier code.

From the extracted root run

~~~sh
set -eu
(cd Native/w/fundamental/rust && cargo build --locked)
export B="$PWD/Native/w/fundamental/rust/target/debug/obelisk-lang"
export OPENBLAS_NUM_THREADS=1
cd finster/cubic21
sh verify.sh > replay-local.log
cmp verification.log replay-local.log
cd atlas
sha256sum -c images.sha256
python3 -B build.py
python3 -Bu render.py > render-local.log
cmp render.log render-local.log
sha256sum -c images.sha256
~~~

Each independent reader runs before its corresponding generator. The eight pairs compare against committed logs. The readers use different routes where material, including separate polynomial interpolation, a complete dyadic partition and homogeneous leaf coefficients for Report 129. Some generators write the same CSV files again. The 29 Lean lemmas check scalar steps in seven files. The runner rejects errors, warnings, unfinished proofs and explicit axiom declarations there. The Hilbert space, compactness, rounding, local geometry and stopping arguments are written proofs.

The native replay uses the existing Actual, Window and Selected controls, including 33 judgments, their individual reversals and the profile-to-port refusal. Those tests concern the declared discrete comparison layer. They supply neither a physical execution nor a formal verification of the variational inequality.

[Build script](atlas/build.py) uses the previous offline atlas and [eight new views](atlas/extra.js). [Rendering](atlas/render.py) uses offline Chromium, checks all 133 views and 130 mobile layouts, exercises sliders and earlier controls and saves eight static plates. The HTML requires no server. Figures display rounded values. Font and browser differences can change raster digests. The [image manifest](atlas/images.sha256) describes the recorded environment. For previous computational results follow their own pinned replay instructions.
