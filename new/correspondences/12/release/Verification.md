# Clean extraction verification · Correspondences 12

[52-file ZIP](Obelisk-Correspondences-12.zip) · [Archive digest](SHA256SUMS) · [Commands and limits](../Replay.md)

On Linux x86-64, the clean extraction passed `sha256sum --quiet -c SHA256SUMS`, Python 3.12.14 `python -IB replay.py` without optional environment variables, and a second run with OBELISK, LEAN, REPO, BLOBS and NODE. Repackaging the extraction reproduced the ZIP byte for byte.

* Both upstream Node controls matched under v24.22.3. All 99 path/blob/content pins passed.
* The archived d92abba Rust language interpreter executed 1,212 invocations, including 170 reversed programs. All 510 reversed judgments failed as required. The two shift sweeps have direct value checks.
* Lean 4.24.0 with `--trust=0 -DwarningAsError=true Joint.lean` passed. Thirteen axiom reports, eleven empty and two containing only propext.
* Python Playwright and Chromium reproduced three SVGs from the extracted atlas, passed two viewport widths, 440 histories, 32 shifts and the two fault controls.

The portable proof checks and native value expressions are finite controls. These runs do not authenticate a physical source, its occurrence, or its signed section.
