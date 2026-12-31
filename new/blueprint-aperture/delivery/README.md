# Blueprint 16 · Published replay

[Illustrated report](Report-16.html) · [Interactive atlas](../visual/index.html) · [Four printable plates](Plates-16.pdf) · [Standalone source bundle](Obelisk-Aperture-16.zip) · [Digest](SHA256SUMS)

The ZIP contains the 164 study files at [the source checkpoint](https://github.com/WILLxORxBILLY/obelisk-everything/tree/ba702748a5f2bfaabe60e8fd16e6758dd539f331/new/blueprint-aperture) descended from `c614edacdb2229f35dc0d9cce7c4d2b0b23d9233`, plus pinned historical inputs, verification receipts and reading editions. There are 304 archive entries. The ZIP is 2,193,606 bytes.

```text
b00f3afd34c18ed6c76e6dc7ef414e6a921c5b1f9133754b904aa3bde3d33fa9
```

Run `python3 -B check.py` here to verify the published files against the archive and compare the [extracted replay](extracted.log) to the checkpoint. Run `python3 -B lead.py` with Playwright and Chromium to compare 20 ordered-lead views, including all 12 inversions on swapping. [reader.py](reader.py) uses Pandoc to produce the reading edition.

For a full independent rerun extract the ZIP, check `sha256sum --check --quiet SHA256SUMS` from its root and follow [REPLAY](../REPLAY.md). The cold run rebuilt the original interpreter, compared all 77 historical programs with the canonical archive, and reproduced the 106-instance study with 287 separate inversions, five additional refusals, Rust, Lean and offline browser checks. Toolchains and Cargo dependencies are external. The release does not contain compiler modifications, generated binaries or copies of earlier delivery ZIPs.
