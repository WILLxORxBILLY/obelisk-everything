# Blueprint 12 release

[Verified replay ZIP](Obelisk-Contact-12.zip) · [Reading edition](Report-12.html) · [Interactive atlas](../visual/index.html) · [Replay instructions](../REPLAY.md) · [Native execution log](../evidence/recomputed.log)

The source checkpoint is `6ccd813eb10274f8cf053090cd6703ded797b65e` on `research/obelisk-shared-boundary-5d1b7f0-7e7d98cd`. This adjacent release adds the distribution and its verifier. The ZIP contains all 114 files of this study at that checkpoint, unmodified historical inputs from the prior verified Report 11 bundle, a reading edition, an index, release ancestry and integrity manifests. The study includes all six vector plates and 24 complete .obl turn programs compressed individually. Toolchains, Cargo dependency caches and browser binaries are external.

The ZIP is **26,086,759 bytes**. Its SHA-256 is `195435fba45c820e9bc1df338d5fa7977d5e5869385615a2666df1e9d5261e56`.

Run `python3 -B check.py` from this directory to verify the ZIP, file inventory and decompressed stream counts against the checkout. From the extracted root, run `sha256sum -c SHA256SUMS` and read `START.md`. The [extraction log](extracted.log) records a separate clean-target rebuild of programs, checks, Lean, figures and browser controls. The final reading edition has a narrow-screen style adjustment. Release checks compare the replayed sources byte for byte and hash the final HTML separately.

The original native verification ran with `python3 -Bu verify.py --engine "$engine" --jobs 3 --browser` against the unchanged staged compiler. The [source verification](../evidence/recomputed.log) and independent [receipt-mode replay](extracted.log) are intentionally distinguished. [reader.py](reader.py) builds the offline reading edition using Pandoc.
