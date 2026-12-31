# Blueprint 18 · Verified release

[Illustrated reading edition](Report-18.html) · [Interactive atlas](../visual/index.html) · [Five print plates](../visual/plates.pdf) · [Complete replay ZIP](Obelisk-Quadratic-18.zip)

## Result in brief

For each recovered column, the projected vector and the remainder both constrain the next request. The resulting clean algorithm reaches the leading constant of the frame-count lower bound. At rank 64 the expected cost drops from 3,632.72 to 1,824.75 scalar calls, compared with 1,719.47 bits of frame entropy. Learning the arbitrary calibrated defect at that rank would require 39,711 independent bits.

| Response model | What the replay demonstrates | Proof |
|---|---|---|
| Exact | Four live paired runs with no supplied labels | [Projected columns and their cost](../REPORT-18.md) |
| Up to three flips per short panel | Triangular coded panels and a four-error ambiguity | [Distance proof](../REPORT-18.md) |
| Fresh conditional noise | A third installation recovered after eight errors | [Expected complexity and converse](../noise/README.md) |
| Adversarial concentration | Live rollback trace plus independent burst checks | [Probability and global budget](../WALK.md) |
| Source changed after setup | An accepted, wrong response | [Access restrictions and charges](../ACCESS.md) |

## Delivery verification

The replay is pinned to [source c6b597b5](https://github.com/WILLxORxBILLY/obelisk-everything/tree/c6b597b59fd63a5eb3221b438336579556f77a97/new/blueprint-quadratic). Its 273 entries include 135 new research files, earlier dependencies, historical compiler inputs, the mathematical report, interactive and print editions, input receipts and the manifest. The ZIP has 1,441,085 bytes and SHA-256 `60f4cb72cb5900342a5c3a188b197168cb69ddd81d175b06490060c0f9782aab`.

Check this delivery in the published checkout from this directory.

~~~sh
sha256sum -c SHA256SUMS
python3 -B check.py
python3 -B inspect_report.py
~~~

The checker rebuilds the source digest of all 1,761 issued comparisons from the registered frame, public arguments and fixed per-rank template. It checks the 53 post-run assertions and their reversals. The [extracted replay output](extracted.log) includes an additional comparison with the original historical archive. The report inspector uses Playwright and Chromium. Pandoc is required only to rebuild this reading edition via `reader.py`.

For a full rerun, extract the ZIP, verify its inner manifest and follow [REPLAY.md](../REPLAY.md). It needs separately installed toolchains, locked Cargo dependencies and an optional browser. The proof covers the declared installation and scalar-response channel. Physical continuity across invocations and actual external service remain explicit premises.
