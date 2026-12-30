# Replay · Bundle 08

[Summary](README.md) · [Driver](verify.sh) · [Run log](verification.log) · [Offline atlas](atlas/Across.html) · [Browser tests](atlas/render.log) · [Plate hashes](atlas/images.sha256)

Use the environment in the [preceding replay](../triple/Replay.md). This run used Python 3.12.14, python-flint 0.9.0, SymPy 1.14.0, NumPy 2.3.5 and Lean 4.36.0. Set LEAN_PATH to the compiled matching Mathlib and B to the absolute evaluator path, following the [repository recipe](../../REPLAY.md). The native binary uses the documented stand-in for the absent v8 dependency. The native judgments concern comparisons only.

Run from finster/cross with assertions enabled.

~~~sh
set -eu
sh verify.sh > /tmp/finster08.log
cmp verification.log /tmp/finster08.log
cd atlas
python3 -B build.py > /tmp/finster08-build.log
cmp build.log /tmp/finster08-build.log
sha256sum -c images.sha256
python3 -B render.py
~~~

The driver requires every proof script to exit successfully and match its log. It checks every Lean log and rejects warnings, placeholders and added axiom declarations. The six Lean sources give 37 scalar controls. The measure, transport and rigidity proofs are in the numbered texts. The 16 native judgments are each reversed in turn. No numerical optimizer is used during replay.

| Report | Proof artifacts | Cross-check |
|---|---|---|
| [44](stability/README.md) | [Incidence and scalar bounds](stability/check.py) | [All forty omitted pairs](stability/replay.py) |
| [45](split/README.md) | [Three symmetric powers](split/check.py), [250 leaves](split/cells.csv) | [Independent polynomial check](split/replay.py) |
| [46](attack/README.md) | [Signed comparison](attack/check.py), [rank transfer](attack/split.py) | [Exact interpolation and LDL](attack/replay.py) |
| [47](wide/README.md) | [Cap comparison](wide/check.py), [split reserve](wide/transfer.py), [native labels](wide/native8.py) | [Physical-coordinate interpolation](wide/replay.py) |
| [48](isolation/README.md) | [Scalar controls](isolation/Isolate.lean) | [Lean output](isolation/lean.log), limiting proof in the text |
| [49](selector/README.md) | [Transvections](selector/check.py), [endpoints](selector/ranges.csv) | [Character walk and infinite dual tails](selector/replay.py) |

For browser tests use Playwright with Chromium available on PATH. The [builder](atlas/build.py) extends the previous self-contained atlas and reads the exact ledgers. The [regression](atlas/render.py) opens the generated file offline, exercises the controls and produces nine new PNGs. Font or browser changes may alter screenshot bytes. All comparisons that determine theorem status are external to the renderer.
