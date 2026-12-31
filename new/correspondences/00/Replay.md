# Replay 00

Use a fresh extraction. The portable test needs Python 3.12 with its standard library. It makes no remote requests. Run from the directory containing this file.

```sh
python3 -I replay.py
```

The runner checks SHA-256 of the payload, parses both SVGs, runs the independent computations and compares the text output with the stored reference. The manifest checks accidental changes. It is not a signature. The original six-bin fixture is from Six. The smaller tape file selects four fields from Tape without changing their values.

For a separate source audit in a checkout with the objects in [sources.tsv](sources.tsv), run the following. A partial clone may need to fetch objects. This extra test does not require checking out another branch.

```sh
python3 -I check.py --sources
```

The source test reads Git blobs by full commit and path, recomputes both digests, checks F1–F22 against both register entries, verifies the token order against the Complete edition and compares fixture bytes or selected fields. The original archives and publications are outside the portable payload. No new Lean declaration, axiom audit of inherited developments or native build is claimed here. The written proofs use standard finite-dimensional mathematics. Integer and rational controls test instances and the polynomial losses, not transcendental values or the general proof.

Open [atlas.html](atlas.html) offline for the two interactive experiments. The optional command `python3 browser_test.py` regenerates [walk.svg](walk.svg) and [spin.svg](spin.svg) and tests the reader controls. It needs Python Playwright and Chromium at /usr/bin/chromium. Run in a disposable extraction because a different browser may serialize SVG differently. The recorded browser check used in-memory local HTML and no outside resources.

[Reference output](expected.txt) · [Audit log](audit.txt) · [Source locations](Sources.md)
