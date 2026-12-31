# Release verification · Correspondences 04

The zip contains all 34 files at the parent level. SHA256SUMS in this directory covers the zip. The internal checksum covers 33 payloads. The archive does not include this release subdirectory.

On a fresh extraction, `python -I replay.py` with all five optional inputs in Replay.md exited 0. The run checked 95 Git inputs, both PDFs, both TeX members and source archives, the CAN commit and 12 files, retrained both layers for 80 steps each, matched the final weights and CPU transcript, and passed exact guards, certificates and negative controls. Python 3.12.14, PyTorch 2.8.0+cpu, NumPy 2.3.5, x86-64 Linux, one CPU thread for torch, binary64. Both shared Node 24.22.3 checks matched the pinned JSON byte for byte.

Lean 4.24.0 commit 797c613e with trust 0 and fatal warnings exited 0. Six declarations, no sorry. Fidelity.corrected uses Lean.ofReduceBool and Lean.trustCompiler through bv_decide. See kernel.txt for all dependencies. Nine native judgments passed, including two refutations, and the flipped demand was rejected on the locked stand-in build from 03.

On another fresh extraction `python -I replay.py` without optional inputs and `python -B browser_test.py` both exited 0. Chromium 156.0.8078.79 checked 360 and 1080 pixel layouts, three default SVGs byte for byte, all 520 candidate/error cases, 384 calibrated sign decodes, hidden reflection, graph cuts and refusal.
