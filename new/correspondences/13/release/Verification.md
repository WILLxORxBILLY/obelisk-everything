# Correspondences 13 · Release verification

[Portable ZIP](Obelisk-Correspondences-13.zip) · [SHA-256](SHA256SUMS) · [Reproduction](../Replay.md)

The 60-member release was extracted into a fresh directory on Linux x86-64. All checks below exited zero.

* `sha256sum --quiet -c SHA256SUMS` and `python -IB replay.py` with Python 3.12.14, without optional tool variables. Every stored finite result and native source matched.
* `python -IB replay.py` with OBELISK, LEAN, REPO, BLOBS and NODE. All 77 source pins matched. Node v24.22.3 reproduced the three joint controls. The d92abba interpreter performed 1,536 invocations. All 1,888 reversed judgments in 768 inverted programs failed as required.
* Lean 4.24.0 `--trust=0 -DwarningAsError=true Return.lean` passed. Sixteen axiom reports, no admissions. The finite operational scripts and written proofs extend beyond the Lean statements.
* `python -IB atlas.py --browser` reproduced the three plates, checked two viewport widths, 704 fault-timing cases, 64 diagnoses and 120 carrier paths in Playwright with Chromium.
* `python -IB package.py` with an external destination reproduced the ZIP byte for byte.

The checks exercise mathematical representations, compiled expressions and supplied transfer rules. No physical event or protected sign sensor is certified.
