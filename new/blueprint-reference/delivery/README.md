# Blueprint 13 · Verified publication

[Reading edition](Report-13.html) · [Interactive atlas](../visual/index.html) · [ZIP](Obelisk-Reference-13.zip) · [Digest](SHA256SUMS) · [Run instructions](../REPLAY.md)

Source checkpoint `a27a1b2a03f60c20ffbf95edc311540a1fda36bc` on `research/obelisk-shared-boundary-5d1b7f0-7e7d98cd` follows `ae659876a92f942581d010b879958375b08ca7ce`. Four source commits were fetched separately and compared. This delivery directory is a subsequent publication so its ZIP does not contain itself.

The archive is **31,729,765 bytes**. Its SHA-256 is `da1576e39f08ef77cc5a53349a34cc4e785304f83b2169c94f8acd7a1ff362ee`. It carries 1,289 entries, including 107 study paths, the rendered report, prior sources from the verified Blueprint 12 archive, historical inputs, receipts and manifests. It excludes toolchains and caches.

Run `python3 -B delivery/check.py` from the parent study directory to verify the ZIP against this working tree without writing anything. The verifier checks the outer digest, inner manifest, all study files, peer source hashes, historical pins, six decompressed sources, common instruction body and reading edition. `python3 -B delivery/reader.py` rebuilds the reading edition with Pandoc.

The [full log](../evidence/recomputed.log) includes the archived interpreter. [The clean ZIP extraction log](extracted.log) independently regenerates programs and expected answers, repeats the Rust and Lean checks, checks the peer mathematics and exercises the atlas offline. It uses receipt mode. The full interpreter replay is separately reproducible from [the supplied instructions](../REPLAY.md).

