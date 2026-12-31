# Replay · Bundle 10

[Results](README.md) · [Driver](verify.sh) · [Output](verification.log) · [Atlas](atlas/Closure.html) · [Browser regression](atlas/render.log) · [File hashes](atlas/images.sha256)

Follow [09](../hinge/Replay.md) and the [native recipe](../../REPLAY.md). The recorded run used Python 3.12.14, SymPy 1.14.0, NumPy 2.3.5, python-flint 0.9.0 and Lean 4.36.0 with matching Mathlib on LEAN_PATH. Set B to the absolute native evaluator path. The built evaluator uses the documented stand-in for the unavailable v8 dependency. Its role here is limited to replaying the sixteen comparisons and each reversal.

Run with assertions enabled in finster/closure.

~~~sh
set -eu
sh verify.sh > /tmp/finster10.log
cmp verification.log /tmp/finster10.log
cd atlas
python3 -B build.py > /tmp/finster10-build.log
cmp build.log /tmp/finster10-build.log
sha256sum -c images.sha256
python3 -B render.py
~~~

The script replays [53](../hinge/wide/README.md) including both Bernstein readers and the native fixture, then the following five reports. It compares logs, rejects unsuccessful runs or Lean warnings and checks 36 printed Lean dependencies. The Lean scope covers scalar steps. The measure arguments, geometric reductions and limit passage are mathematical proofs in the reports.

| Report | Primary control | Independent reader |
|---|---|---|
| [56](contact/README.md) | [Star, octet, completion, margins](contact/check.py) | [Matrix spectrum, two-space restriction](contact/replay.py) |
| [57](support/README.md) | [Bernstein](support/check.py), [marks](support/marks.csv), [coverage](support/coverage.csv) | [Interpolation and Sturm](support/replay.py) |
| [58](rival/README.md) | [Weighted comparison](rival/check.py) | [Geometry and spectral tests](rival/replay.py) |
| [59](force/README.md) | [Perturbation bounds, graph](force/check.py) | [Sturm and Schur recovery](force/replay.py) |
| [60](sharp/README.md) | [Exact series](sharp/check.py) | [Directed rational intervals](sharp/replay.py) |

The [builder](atlas/build.py) extends the preceding standalone HTML with the new ledgers and exact interval endpoints. [Playwright and Chromium](atlas/render.py) run offline. Tests cover 55 views, 52 narrow layouts and 3,939 sampled pairs of orientation and mark parameters. Static plates are rendered at 1.5 times pixel density with the navigation hidden. Browser and font changes can alter the pixels. The proof uses no browser arithmetic.
