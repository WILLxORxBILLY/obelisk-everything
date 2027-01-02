# Blueprint 32 · Distribution

The wrapped research snapshot is [cc371709e65d3e844cfb8558cceb4e5b14eed7f3](https://github.com/WILLxORxBILLY/obelisk-everything/tree/cc371709e65d3e844cfb8558cceb4e5b14eed7f3/new/blueprint-reciprocal32). The subsequent commit adds distribution files only.

* [Single-file reader](Report.html) includes both offline interactive programs, mathematical proofs, visual plates, source map and handoff. Download and open locally.
* [Print plates](Plates.pdf) reproduce the three SVGs. The [browser receipt](browser.log) checks both embedded programs at four widths, links, offline loading and typeset math.
* [Replay ZIP](Obelisk-Reciprocal-32.zip) contains 1,156 entries. It expands to 55,782,093 bytes including its internal checksum manifest. The isolated research source and an independent Git checkout each produced exactly the same ZIP bytes. The [inventory verifier](inventory.py) compares every original file to source and checks the generated top-level README against its digest. Run this from a checkout with the historical objects.
* [Cold run](../logs/cold.log) includes the archived native receipts and both tool builds. [Extracted run](bundle.log) uses the verified interpreter and Swift bridge executables to test the unzipped suite and browser. [Reproduction instructions](../REPLAY.md) specify the tools and tape encodings.
* [Handoff](../HANDOFF.md) identifies the recipient lanes and the remaining question for each. This path and [checksums](SHA256SUMS) are ready for a restricted custody collector.

From this directory, run `sha256sum --quiet -c SHA256SUMS`. For an independent inventory run `python3 -B inventory.py`. The HTML reader rebuilds with `python3 -B reader.py` and checks with `python3 -B check.py`. Browser-generated PDF metadata may vary on regeneration.
