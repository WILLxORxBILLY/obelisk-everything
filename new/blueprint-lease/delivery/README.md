# Blueprint 20 · Verified distribution

[Reading edition](Report-20.html) · [Interactive execution atlas](../visual/index.html) · [Six print plates](../visual/plates.pdf) · [Replay ZIP](Obelisk-Lease-20.zip) · [Checksum](SHA256SUMS)

Download the HTML files to read them offline. The reading edition includes the resource ledger, proofs and six vector plates. The atlas lets you change the physical capture, inspect the auxiliary return and test a change of source mid-episode.

The ZIP contains the 244 study files at `9a15a078bf35ac3e6473a85f9567bf7e7d946f79`, the pinned historical inputs including the original engine, and a manifest. The packaging commit adds only this directory. No installed toolchains are included. For a fresh build follow the [replay instructions](../REPLAY.md). The [rebuild log](../evidence/verified.log) records which outputs were regenerated.

To check the distribution from this directory in a checkout, run

~~~sh
sha256sum -c SHA256SUMS
python3 -B check.py
python3 -B inspect_report.py
~~~

The second command uses the Python standard library to compare the archive with the checkout and audit the evidence. See [expected checks](check.log). The optional third command checks the reader offline with Playwright and Chromium at four viewport widths. See [expected rendering](inspect.log). The separate [atlas tests](../evidence/visual.log) are included in the full replay.
