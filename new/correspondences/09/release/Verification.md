# Checkpoint verification

[Portable replay](Obelisk-Correspondences-09.zip) · [Digest](SHA256SUMS) · [Commands and environment](../Replay.md)

The 47-file ZIP passed its CRC test and internal manifest check. The following runs exited zero from fresh extractions with Python 3.12.14 on Linux.

* `python -I replay.py` with LEAN, OBELISK, REPO, BLOBS and PRIMARY set as in Replay.md. All six Python controls, Lean with trust zero, both native logs, the 68 available PDF digests and the 210 Git pins matched. The five named local Lean results printed no axioms. There are no admitted proofs in Wall.lean.
* `python -I replay.py` without optional inputs. All portable controls and manifest checks matched. This pass explicitly skips the four optional checks.
* `python -B browser_test.py` with Chromium 156.0.8078.79 and Playwright. Four tabs, 360 and 1100 pixel widths, three SVG exports, four interval cases, sixteen labelled and unlabelled centre cases, two phase-reference cases, fourteen seventh-root settings and catalogue filters passed.

The seventh-root input is a deliberately accepted false positive for the unrepaired schedule. The replacement check returned exponent four modulo seven, and the integer certificate verified the repaired schedule. Compiling five local results and executing a stand-in interpreter do not verify the external papers, the full mathematical development or a physical device.
