# Release check

Obelisk-Correspondences-02.zip contains the 34 files in the parent directory, excluding this release folder. The SHA256SUMS here covers the archive. The one inside it covers the 33 payload files. All 34 extracted files match their working copies byte for byte.

The original release run in a fresh extraction used Python 3.12.14 with the five external paths in Replay.md set. The command was `python -I replay.py`, exit 0. This included 41 Git records, 26 paper artifacts, five comparison PDFs, the Lean and native replays, the five exact scripts, embedded surface data and SVG checks. Lean 4.24.0 commit 797c613e, x86_64 Linux, kernel trust 0, warnings fatal. Eleven checked results, no sorry. Only Classical.choice, propext and Quot.sound occur in the axiom reports. Rust and Cargo 1.90.0, locked build, stand-in core, 18 native judgments with negative control. Separate `python -B browser_test.py` run with Chromium 156.0.8078.79 and Playwright exited 0.
