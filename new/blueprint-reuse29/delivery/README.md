# Blueprints 29 and 30 · Release

* [Offline proof reader](Alpha.html) includes the two proofs, a switchable gate, the two interactive labs and four mathematical plates. Save the file and open locally. It uses MathML and embedded scripts. [Build](reader.py) uses Pandoc. [Inspection](check.py) exercises the rendered page with Python Playwright and Chromium.
* [Two wiring plates](Plates.pdf) are a print export of [the wiring atlas](../visual/README.md).
* [Reproduction archive](Obelisk-Alpha-30.zip) contains the two studies and their individual interactive labs, generators, receipt data, pinned language sources and essential predecessor studies. Delivery directories including this combined reader are outside the ZIP. Start with [REPLAY](../REPLAY.md).
* [Digests](SHA256SUMS) cover the release. Both an independent detached checkout of `26889af6c7dc89ab576618b7d735edaff89570db` and the working tree produced the same 7,818,774-byte archive of 945 entries. The SHA-256 is `98f290d03535826395deeafc8320dd2ed45e6678c67e49be1c170d12a4a12e38`.
* [Full build](../cold.log) and [fresh extraction](extracted.log) are distinct runs. The latter uses the two already-built pinned binaries and browser checks. Raw historical certificate import limitations and the exact scope of the matched-size comparison panel are recorded in the [lineage ledger](../lineage/README.md).
