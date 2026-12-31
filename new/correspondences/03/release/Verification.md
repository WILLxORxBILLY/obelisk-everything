# Verification of Correspondences 03

The archive contains the 33 files in the parent folder excluding release/. All 33 match the working files byte for byte. The outer checksum names the zip. The internal checksum covers its 32 payload files.

On the first clean extraction, `python -I replay.py` with all five input paths from Replay.md set exited 0. It verified 62 Obelisk inputs, two original arXiv PDFs, two source archives, both TeX members and all 12 files at the specified CAN commit. Python 3.12.14, PyTorch 2.8.0+cpu, NumPy 2.3.5, one CPU thread for tensor operations, float64. Lean 4.24.0 commit 797c613e, trust 0, warnings fatal. All eleven declarations passed with no sorry, only propext, Classical.choice and Quot.sound in the dependency report. Rust and Cargo 1.90.0, locked stand-in build. The 23 native judgments passed, including eight refutations. An inverted demand failed as intended.

On a second clean extraction, `python -B browser_test.py` and `python -I replay.py` without the optional inputs both exited 0. Chromium 156.0.8078.79 checked four SVG exports, widths 360 and 1080, 14 exchange reconstructions, 20 future stops, six pivots and nine graph configurations.

The external input replay requires separate checkouts as described in Replay.md. The archive includes the local implementation, controlled experiment and exact checks. Its grouped module follows the paper equations. No upstream grouped or GPU binary was used.
