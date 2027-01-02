# Verification

[Run record](evidence/replay.txt) · [Native sources](native/) · [Receipts](data/native.json) · [Mathematical proof](Proof.md)

Open [index.html](index.html) directly, or the [figure book](plates/Atlas.pdf). Neither needs a server. Use a separate environment for replay with assertions enabled, Python 3.12.14, CadQuery 2.7.0, Pandoc 3.1.11.1, XeTeX 0.999996 (TeX Live 2025 with titlesec and fancyhdr), Playwright 1.62.0, PyMuPDF 1.26.6, Chromium, Lean 4.36.0 with Std, Rust and Cargo 1.90.0, G++ 14.2.0 and standard GNU tools. Set `CHROMIUM` to override the browser executable. The archive includes the interpreter and its core stand-in. Packages, toolchains, fonts and dependency caches are external.

## Repository

From `new/full-reuse` in a checkout with the original source objects, choose a fresh absolute output directory.

~~~sh
sha256sum --quiet -c SHA256SUMS
bash native-build.sh /tmp/obelisk-reuse-pairs-build
export B=/tmp/obelisk-reuse-pairs-build/w/fundamental/rust/target/release/obelisk-lang
bash replay.sh > /tmp/obelisk-reuse-pairs.log
diff -u evidence/replay.txt /tmp/obelisk-reuse-pairs.log
~~~

The build verifies the interpreter and stand-in tree IDs at `d92abba426b55635cc47e15e88d22c280556e9bf`. Use `python3 bundle.py /tmp/Obelisk-reuse-pairs.zip` from the committed checkout for a new archive at an unused path. The six earlier releases are included for context, with their own replay guides.

## Archive

From the extracted `Obelisk-reuse-pairs` directory run

~~~sh
sha256sum --quiet -c BUNDLE.sha256
(cd compiler/w/fundamental/rust && cargo build --release --offline --locked)
export B="$PWD/compiler/w/fundamental/rust/target/release/obelisk-lang"
cd new/full-reuse
sha256sum --quiet -c SHA256SUMS
bash replay.sh > /tmp/obelisk-reuse-pairs-archive.log
diff -u evidence/replay.txt /tmp/obelisk-reuse-pairs-archive.log
~~~

If the locked Cargo dependencies have not already been downloaded, omit `--offline` for the first build. No private repository access is required for the extracted replay.

## Verification boundaries

The script regenerates the experiments in a fresh temporary directory with assertions enabled. It checks the [parent input](../turn-closure/inputs.json) byte for byte. Cases are ordered by the scripts. Every artifact path in the manifest is relative to this folder.

* Plane.lean uses Std. The binary turn, inversion, full support, uniqueness and positive swap print no axiom dependencies. The two twelve-round cycles and finite-window extension print propext and Quot.sound. There are no holes, project axioms or native_decide invocations. The general group argument and sharp resource bounds have written proofs, with finite parts checked by code.
* search.py enumerates the two recurrence families, checks ternary words against binary rank, closes the possible stream sets and emits the 144 representatives. shortest.cpp computes the exact cutoff certificates in data/lower.json. Each row of cert is representative number, size of the radius-nine ball, and shortest length if at most 18 or 19 for a cutoff. To run this portion separately after compiling GNU C++17 with -O3, give the executable data/bfs.in on standard input. It uses an 85,766,121 byte distance table plus queue. The state counts include repeats between searches.
* audit.py independently eliminates lengths through 17 for all 720 bases, without the time rotation reduction or the C++ search. For a fixed ordered goal take shortest single-resident distances in the graph where every admissible stream is available as actor. The sum lower bounds remaining turns since one role changes per turn. Prune if it exceeds the remaining depth and memoize the largest depth allowance explored from each state. Previously considered paths into a recursion ancestor can safely be omitted because erasing a cycle shortens a witness. This check shares the candidate and basis list. It also checks the cyclic bridge construction at orders 2 through 4, the two native traces and all 31,392 stored two-step paths by direct binary arithmetic.
* cycles.py derives the four E/U orbits and saves one positive route of length exactly two per ordered pair. The counts of all intermediate choices are separate. native.py regenerates 21 .obl programs using the actual interpreter. It requires exit 0 on positive verification and exit 2 with just the changed judgment failing for 70 individually inverted judgments. It checks the emitted values and native braid pairs against the computed targets. The E/U native files instantiate three representative routes each from the named archive bank. All nine plane routes execute. A read here is a test probe, outside the executing address word.
* render.py exercises the single-file lab as local markup in offline Chromium at desktop and mobile widths, all 264 instruction views, matrix controls and SVG export. The PDF checks compare page text and pixels rather than volatile metadata. cad.py regenerates the STEP and imports both versions, checking each post against a binary simulation. Spoke one starts at the key on +Y. Spokes run clockwise every 30 degrees from above. Radius is 25 + 5j mm for instruction j starting at zero. Heights 4, 8, 12 mm mark A, B, C.

Use the exact software versions for a literal run-log comparison. The archive includes the interpreter and pinned core stand-in sources. The operating system, fonts, compiler toolchains and cached third-party dependencies are separate. No device or external source was measured.
