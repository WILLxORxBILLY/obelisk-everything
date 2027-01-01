# Replay and inspection

Extract the release ZIP and enter `Obelisk-12`. From a checkout use `new/correspondences/12`. The portable core needs only Python 3.10+ and the files in that directory. Keep assertions enabled.

```sh
sha256sum -c SHA256SUMS
python3 -IB replay.py
```

The replay checks the manifest, regenerates every saved native source in memory, compares the corpus digests and checks the exact logs. It reuses the two supplied joint JSON inputs, exhaustively recomputes the plans, applies both meters, exercises the signed fault and grade controls, computes the decision bounds and closes the two four-example action graphs. It checks three SVG documents. The `--record` mode is for maintainers before packaging. Do not use it for verification.

For the original Rust interpreter use [native-build.sh](native-build.sh) against a checkout containing the pinned d92abba trees and Cargo dependencies. The build uses the archived core stand-in specified there. Set absolute paths as available. Each optional check reports a skip when its variable is absent.

```sh
export REPO=/absolute/path/to/obelisk-everything
bash native-build.sh /tmp/obelisk12-fresh "$REPO"
export OBELISK=/tmp/obelisk12-fresh/w/fundamental/rust/target/debug/obelisk-lang
export LEAN=/absolute/path/to/lean-4.24.0-linux/bin/lean
export NODE="$(command -v node)"
python3 -IB replay.py
```

REPO checks every path at its listed revision, requiring those branch objects locally. If blobs have been separately fetched into a bare object store, set BLOBS to its absolute path for the rows marked peer. The two exact upstream Node programs are included. Their stdout is checked against the pinned gate result and the SHA-256 of the history rerun. For the UI, open [atlas.html](atlas.html) locally. The separate optional test `python3 -IB browser.py` needs Playwright for Python and Chromium on PATH. It compares serialized SVGs, all ten times 44 histories, 32 shifted readings, substitution and fault controls, and narrow/wide page widths. Browser serialization can vary by version. Rebuild the ZIP from clean sources by running `python3 -IB package.py /tmp/Obelisk-Correspondences-12.zip`. Only flat source files and their generated manifest are included.

## What is actually executed

| Driver | Exact scope |
|---|---|
| [models.py](models.py), [plan.py](plan.py) | Actual bases, shortest bank paths and H requests, rank, graded crossings and shortest spare preparations |
| [meter.py](meter.py), [online.py](online.py) | Ordered monomials, signed pulses, all echoes, 280 × 16 and 280 × 44 signed service runs. The second driver starts at the installed section and reverses its own setup |
| [closure.py](closure.py), [audit.py](audit.py) | Character orbits, formal echo truth tables, 13-role action witness, shift menus, live-child quotient under both phase worlds, correction length, triple search, six-history obstruction |
| [decision.py](decision.py) | Exhaustive adaptive and fixed read minima on the two passive menus |
| [native.py](native.py) | 160 programs plus 160 reversals and two shift programs. Check every emitted comparison marked as a service turn, the full moving grade after each success, meter output, restored grades, signed product, correction alternatives, substitution and last-write fault |
| [live.py](live.py) | 880 programs for both starting signs and ten reversals. Check the live controller, two separate signed-sample cases, final order reset and equal representative control |
| [Joint.lean](Joint.lean) | Character covariance, relative cancellation, lift bit, crossing cube composition and short-bank echo, swap and parity identities, 16-case sign, binary permutation and live insertion arithmetic. See [axiom log](kernel.txt). No claim of full Lean formalization of the search or physical semantics |

The eight readable examples are E/U `Positive`, `Negative`, `Live` and `Shift`. The first three pairs use the supplied 96 installation. The shift cases are numerical profile tests on the eight basis ports. The generators compute the remaining programs in fresh temporary directories. They verify source SHA-256 in each interpreter response. Each reversal exchanges `prove covers` and `refute covers` and requires every judgment to fail. No command injects a branch sign into the predictive meter.

The archived interpreter evaluates immutable expressions. A nested profile list in a comparison projects to its first entry. In the fixed example additional coordinates are exposed using five copies of an adjacent letter as its inverse on grades (orders divide six). The value audit retains prior expressions, recomputes alternate continuations and reads frozen input ports. These expressions do not implement a destructive in-place register allocator. The signed service in `native.py` runs beside the profile path and uses the extra child. The signed meter echoes are verified by independent exact multiplication. In `live.py` the signed lane begins with supplied representatives and executes the requested successful products, while the prediction advances on actual evaluated profile comparisons including refusal. Timing, event authenticity and a physical signed port are outside these tests.

[Native log](native-run.txt) reports 696 leaf occurrences per fixed program. [Live log](live-run.txt) reports 646 for E and 634 for U. These prices include instrumentation. The nine-role theorem counts the mutable mathematical bank, with explicit extra access in each read menu. It makes no assertion of nine interpreter cells, nine physical devices, or a timing or bit-work bound for the full evaluator.
