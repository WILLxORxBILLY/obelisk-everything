# Replay Blueprint 32

Extract the ZIP and enter `Obelisk-Reciprocal-32`. Linux reference environment uses Python 3.12, Node 24, Bash, G++ with C++17 support, Swift 6.0.3, Cargo and rustc 1.90, Lean 4.36.0 with Std, and the locked Cargo dependencies available. Keep assertions enabled. Add Python Playwright and Chromium for browser checks. Set `CHROMIUM` to the executable if needed. Toolchains and cached packages are external. Allow several minutes and several GiB of RAM. The tests do not require a Git checkout or an online API.

~~~sh
sha256sum --quiet -c SHA256SUMS
cd new/blueprint-reciprocal32
python3 -Bu replay.py --browser
~~~

Omitting `--browser` skips layout and browser control tests. With `--exe /absolute/path/to/obelisk-lang --finite /absolute/path/to/finite` the runner skips cold builds and the archived payload comparison. The default rebuilds the original Rust interpreter and pinned Swift bridge in a temporary directory and verifies the archived receipts. The [cold transcript](logs/cold.log) records the integrated run. Independent concurrent checks can finish in different orders.

The runner regenerates native source, exact evidence, Boolean networks and physical tapes in a fresh directory. All generated files are compared byte for byte. The independently generated `contours.csv` is compared directly to stdout. The 12 main native programs have 13 individually inverted judgments. The two local path fixtures add four more. Every such mutant must fail at the specified judgment. A successful native judgment alone never substitutes for checking the computed values. The Rust program recomputes all coordinates on 8,192 inputs for each bank, reverses both words and tests the eight-step closed interface. Lean files use the pinned version and print axiom audits or check local examples. The interval branch recomputes all taps and exact wrong-draw cases.

The three charts and interactive atlas are offline. Inspect [the operation explorer](atlas/index.html) and [control lab](atlas/mixer.html). The independent census and algebraic rank checks live in `atlas/rotations.cc` and `atlas/cyclic.py`. The optional standalone timing exercise requires a machine supporting the peer's AVX-512 vector instructions including VBMI and GFNI, GCC and binutils. It is excluded from the deterministic pass.

~~~sh
python3 -B compiler/race.py
~~~

The 13 original input bits are low request followed by key, least significant first. A full tape starts with a little-endian u32 role count then repeated i16 actor and u16 target. Negative actors index a fixed root by $-1-a$. Slots 0 and 1 are constant aliases. The four-command tape adds four u32 lengths after the role count in order return, increment, shear, meter. The last slot is the XOR meter. In the complete reply tape roles 2–14 are the live packet, 15–78 the caller output, 79–91 the partner temporary and subsequent roles initialized gate scratch. Initialize binary zero to root 0 and one to root 1. Every reverse reads the issued operations backwards. Invocation and slot availability remain external.

For reconstruction of the distribution from a clean checkout run `python3 -B dist.py /tmp/Obelisk-Reciprocal-32.zip`. This collects the source tree, pinned prior studies, archive and checksums, excluding delivery wrappers. The HTML reader uses Pandoc, and its delivery checks use Playwright. The generated print PDF contains the three SVG plates.
