# Release verification · Correspondences 07

SHA-256 `ac533183b285bc09398e9947314554b16b1e2c3ad36416d4c5c4dc258abf0c74` covers the zip. It contains 26 files including a 25-entry checksum manifest. The release folder is outside the zip.

On a fresh extraction `python -I replay.py` with REPO, OBELISK and LEAN as documented in Replay.md exited zero. Python 3.12.14, Linux x86-64. All 197 Git input records matched. The binary moment and terminal-state checks matched tests.txt. The pinned stand-in build executed two positive moment examples and eight event histories. Lean 4.24.0, 797c613e, Std with trust zero and fatal warnings, returned the seven declarations in kernel.txt. The only reported axioms were propext, Classical.choice and Quot.sound. No sorry. Formal scope is specified in Replay.md.

A second fresh extraction passed the default offline command with all optional paths unset. The separate `python -B browser_test.py` exited zero with Chromium 156.0.8078.79, matching all three SVG plates, both viewport widths and 114 interactive settings. The outer checksum also matched.

These are software and proof checks. No independent sensor, live machine or external endpoint identity was verified.
