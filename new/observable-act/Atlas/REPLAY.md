# Replaying the atlas

Use the root of the unzipped Atlas folder. Open Atlas.html directly for the viewer. No server or external JavaScript is necessary. For a file integrity check use `sha256sum -c SHA256SUMS` before regenerating outputs. Rebuild in a copy. No binary toolchains are bundled.

## Without compilers

Python 3.10+ with the standard library can inspect the archived receipts and re-run both searches.

~~~sh
python3 src/verify.py
python3 src/adaptive.py
python3 src/audit.py
~~~

The second script rewrites the tree JSON. The third independently verifies the lower bounds, continuation languages, full state policies and native receipt bindings, and writes the clockless census. It reads the 44 cases in contract order. Inputs for filtered prefixes use stable prefix-length order in evidence/summary.json. The 251-case local tests use the key order of grades in the depth-first generator in src/experiment.py, equivalent here to lexicographic prefix order. The policy file orders keys alphabetically. The first state is the empty word.

## Compile and repeat

The Rust 1.90 build requires the Cargo dependencies specified in the lock file and their normal registry access or cache. The supplied source from the consolidated archive has the original relative layout for its stand-in dependency. src/engine.sha256 maps the same contents to their paths at Obelisk commit d92abba426b55635cc47e15e88d22c280556e9bf. The Swift 6.0.3 build checks its own upstream hashes before the small Linux portability edits in a temporary copy. See [Swift provenance](src/core/README.md). Build in a writable directory with enough temporary space.

~~~sh
export FINITE="$PWD/build/finite"
export OBL="$PWD/src/engine/w/fundamental/rust/target/debug/obelisk-lang"
bash src/core/build.sh "$FINITE"
cargo build --locked --manifest-path src/engine/w/fundamental/rust/Cargo.toml
python3 src/emit.py
python3 src/adaptive.py
python3 src/experiment.py
python3 src/verify.py
python3 src/audit.py
~~~

The full experiment runs 18 Swift queries with JSON inputs and results, 14 native programs and 14 reversed controls. Each native program runs twice, checking repeatability, source hash, exit code and every individual judgment. A program with all judgments correct exits 0. Reversed controls deliberately exit 2 with unsatisfied judgments. There are 94 checks in each direction. Use the [run log](evidence/run.txt) to locate their names. FinishGate uses the four distinct indicator tuples as the native truth-mask synthesis path accepts at most 64 cases. FalseFinish checks the original 251 rows. Policy minimax and stream enumeration are Python computations. Only their specified finite consequences were tested in the native language.

## Rebuild visuals

The CAD generator uses CadQuery 2.7.0. It writes a STEP assembly, display triangulation and validation summary. Its bounding-box prefilter skips pairs with no significant overlap on a coordinate axis. A kernel intersection test checks the remaining input solids. STEP reimport separately checks validity, bounds and solid count. STEP metadata can vary between runs.

~~~sh
python3 src/model.py
python3 src/build.py
~~~

The final script uses Pandoc and the existing eight reference images in plates. Three.js is vendored under its [MIT license](src/THREE-LICENSE). All charts are generated from embedded cases, equations or geometry. Camera angles, lengths, vertical offsets, the fan-out of the trees and colors are display decisions. In the prefix views horizontal position encodes depth, height encodes the numerical grade and the third coordinate spaces descendants for readability. Grade differences there have no metric interpretation. The images are reference projections for a machine without WebGL. The waveform view exposes the true chronology above the observations for comparison. Only its lower row is available to the clockless receiver.

The source files and recovered notes are for use in the user's workspace. No external publication is implied.

The optional QA scripts use Playwright with /usr/bin/chromium. From the root run `python3 src/test_atlas.py --plates`, then `python3 src/build.py` to embed refreshed stills and `python3 src/overview.py` to make the overview plate. To run only the viewer tests use `python3 src/test_atlas.py`. The checked CAD generation used CadQuery 2.7.0.
