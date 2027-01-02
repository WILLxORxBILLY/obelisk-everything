# Blueprint 36 · Verified distribution

[Full report](Report.html) with signed execution, controller rotation and placement recovery. Open the downloaded file in a current browser with JavaScript. No network calls are required. [Three printable plates](Plates.pdf). [Reproducible source distribution](Obelisk-Obligation-36.zip).

The source checkpoint is `bf5ba1684f127813b0ef8b4fa43b4556164be4c0` on `research/obelisk-shared-boundary-5d1b7f0-7e7d98cd`. Publication used the no-reply identity preflight and normal fast-forward pushes. The source directory was compared byte for byte with a separate checkout. The delivery items here are outside the source archive.

| Check | Value |
|---|---|
| ZIP length | 2,124,836 bytes |
| SHA-256 | `c383e07fe0554489f3a907ba4047f93bfd3ba8111d280a0c14a364641c5cfdbd` |
| Contents | 382 members including the manifest, 381 payload hashes, 380 source matches and one distribution README |
| Verification | [Inventory](inventory.log), [cold build](../logs/cold.log), [extracted replay using prebuilt engines](bundle.log), [interactive reader](browser.log) |

The [source replay](../REPLAY.md) includes the commands and evidence map. Both checkouts and a fresh extraction regenerated the same ZIP bytes. The historical interpreter inputs and Swift sources in the extracted tree also passed their own manifests. The 24 new native fixtures include the six in the actor supplement.

To check this delivery, run the following here, with the repository checkout for the inventory comparison.

~~~sh
sha256sum --quiet -c SHA256SUMS
python3 -B inventory.py
python3 -B check.py
~~~

To rebuild the reader run `python3 -B reader.py` with Pandoc installed. To print the plates run `python3 -B plates.py` using Playwright and Chromium. PDF metadata may vary across print runs.

