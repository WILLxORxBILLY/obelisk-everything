# Reproduce Blueprint 27

Use Linux with Python 3.12, GNU sha256sum, Bash, Rust and Cargo 1.90, Lean 4.36.0, Swift 6.0.3 and Node 24. Browser checks use Python Playwright and Chromium on PATH. The ZIP supplies the studies, lock files and the historical source archive. It does not bundle toolchains, third-party Cargo registry packages or browser binaries. Cargo requires the locked dependencies in its cache or registry access. Keep Python assertions enabled.

~~~sh
# From the extracted Obelisk-Count-27 directory
sha256sum --quiet -c SHA256SUMS
cd new/blueprint-count
python3 -Bu replay.py --browser
~~~

Omit `--browser` to run the arithmetic checks in Node without the browser. The [runner](replay.py) recompiles [Core](../blueprint-symbolic/core/build.sh) and the [December interpreter](../blueprint-dec21/replay.py), checks the 77 original programs and 289 judgments, the Core regression, new generation, native inversions, Rust, Lean and independent arithmetic. Use `--exe /path/to/obelisk-lang --finite /path/to/finite` only to skip those two engine builds and the December program regression. The preflight can take tens of seconds and the clean build takes several minutes.

## Query the general counter

~~~sh
export CARGO_TARGET_DIR="$(mktemp -d)"
cargo build --locked --release --manifest-path rust/Cargo.toml
printf '2 -2 2 -2\n3 -3 2 -2\n-3 3 2 -2\n1 -1 2 -2 3 -3\n\n' | "$CARGO_TARGET_DIR/release/count27"
python3 -B proofs/preflight.py
python3 -B tests/observe.py
python3 -B lean/check.py
~~~

One line is one ordered list of quotas. A minus sign means that actor starts disabled. Zero is ignored and a blank line is the empty bank. Results use decimal strings for even, odd, total and signed difference. The other columns are distinct memo entries including the empty seed, dependency edges, nonzero lane weights, bit lengths summed over stored answers, bucket counts summed over keys and peak stack depth. Indices and aggregate length must fit checked platform integers. Preflight can identify memory-intensive requests in advance. It is a separate computation. A small printed input can still need an enormous run.

## Generate another native circuit

~~~sh
# Set FINITE and OBL to the historical binaries with force and compose support
export FINITE OBL
d=$(mktemp -d)
python3 -B native/packed.py --out "$d" --bank=1,-1,2,-2,3,-3
"$OBL" run "$d/native/GroupedE.obl"
cat "$d/evidence/grouped.json"
python3 -B visual/print.py "$d/plates.pdf"
~~~

Here the sign selects the A or B class wire. The first mask is one, so the signs agree with the Rust convention there. Other probes vary both starting bits. The generated code evaluates the branch and adds with `other` and `change`. The emitter is a finite host traversal subject to Python recursion, memory and historical interpreter limits. The main replay checks the default seven banks with both rosters and the smaller labelled circuit independently. Read [the native walkthrough](visual/README.md) for bit order, commissioning and actual probe scope. Native-generated hashes include every one-judgment reversal. [Distribution builder](dist.py) checks the archived inputs against the earlier manifests, excludes delivery folders and writes deterministic ZIP members.
