# Blueprint 26 · Reading edition and distribution

[Offline report with embedded explorer](Report-26.html) · [Replay ZIP](Obelisk-Symbolic-26.zip) · [Instructions](../REPLAY.md) · [Digests](SHA256SUMS)

The archive contains the 121 study files at [1cf991f8bd293e94e1e57210e820dab6bc340dc7](https://github.com/WILLxORxBILLY/obelisk-everything/tree/1cf991f8bd293e94e1e57210e820dab6bc340dc7/new/blueprint-symbolic), the preceding two source suites and the historical materials needed by the runner. It has 500 entries, 3,515,865 bytes and SHA-256 `a3e031b7236ad9087fa7b0f72213d5d87daab0cbb658186ba7e499e67f5925a7`. Toolchains and build dependencies are external. The [builder](../dist.py) produced identical bytes in the working tree and a separate checkout of the pushed source. The HTML links to this specific source revision for optional further reading.

The [cold run](cold.log) rebuilt Swift Core and the pinned Rust interpreter, then ran the historical language archive and the new compiler and verification suite. The [extracted run](extracted.log) used the already verified engines and freshly regenerated the rest from the ZIP. [Reader checks](inspect.log) cover offline MathML, nine diagrams, mobile through desktop page widths and interaction with both banks, unlabelled return and sign-sensitive composition. The [separate atlas audit](../visual/audit.log) covers all eight views.

Run `python3 -B check.py` here to verify the delivery digests, all embedded hashes, the complete file inventory and correspondence to this adjacent source tree. To regenerate the HTML with Pandoc run `python3 -B reader.py` and inspect with `python3 -B inspect_report.py`. For a clean archive replay begin at its top-level README.
