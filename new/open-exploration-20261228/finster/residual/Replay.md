# Reproducing the audit

[Result](README.md) · [Proof of the checker](proof/README.md) · [Raw stream digests](proof/assemble.log) · [Replay](proof/check.log) · [Checks repeated this turn](verification.log)

The canonical replay uses the ledger in this repository. The source commit is read as an object without switching branches. From this directory, with the pin available, set

```sh
pin=af428fa80610b086ee44f6834c107fb2fcb6ddfc
a=$(mktemp -d)
git archive "$pin:finster-20261230" | tar -x -C "$a"
k="$a/eleven/kernel_all.json"
sha256sum "$k"
```

The kernel SHA-256 is 3ae8b9b4d034a4c3d174c65d71a193d951b7bd9bf43351764cf707252391144d. In the downloadable package one can instead set a to the extracted finster-20261230 directory. Use Python 3.12 with python-flint 0.9.0, zstandard 0.25, NumPy, Matplotlib and SymPy. The AVX-512 build and compiler assumptions are in [Report 03](proof/README.md).

## Mathematical checks

```sh
set -e
(cd ../kernel && python3 -B check.py "$k")
(cd ../cells && sh replay.sh "$k")
(cd ../band && python3 -B radii.py "$k")
(cd domain && python3 -B boxes.py)
(cd analytic && python3 -B example.py "$k")
(cd proof && sh replay.sh "$k")
(cd independent && python3 -B weakest.py ../proof/ledger > selected.txt && sh replay.sh "$k" selected.txt)
(cd atlas/slack && python3 -B build.py "$k")
(cd results && python3 -B neighbors.py && python3 -B six.py)
```

The local replay plus the main checker cover the entire comparison. The band check is redundant for that implication. The complete directed run takes substantial CPU time. Use a Lean 4.36.0 environment with the matching Mathlib import path to run the following. The surrounding directories document the older checks.

```sh
lean -j1 domain/Maps.lean
lean -j1 analytic/Chord.lean
lean -j1 proof/Chords.lean
```

For the native checks, set B as in [the research replay note](../../REPLAY.md) and export it. The native build uses the documented stand-in for the unavailable v8 dependency.

```sh
(cd ../frames && python3 -B native.py "$a" && python3 -B bridge.py)
```

## Figures and interaction

Open [Finster.html](results/Finster.html) locally in a browser. It contains all four views, their scripts and the pair data. For the coverage inspector the records are packed as a little-endian binary64 minimum, 32-bit accepted leaf count, depth byte and mode flag. The exact margins remain in [the compressed summary](proof/ledger/summary.csv.zst). To rebuild from the data, with Python Playwright and Chromium available for the UI tests, use

```sh
(cd domain && python3 -B build.py && python3 -B boxes.py && python3 -B browser_test.py)
(cd atlas && python3 -B build.py && python3 -B render.py)
(cd atlas/slack && python3 -B build.py "$k" && python3 -B render.py)
(cd results && python3 -B coverage.py && python3 -B bundle.py && python3 -B test.py)
```

[Domain](domain/README.md) · [Costs and budget curves](atlas/README.md) · [Actual contact paths](atlas/slack/README.md) · [Pair inspector](results/coverage.html) · [UI test output](results/test.log)
