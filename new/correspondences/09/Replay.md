# Reproduce Correspondences 09

Extract the ZIP and enter Obelisk-09, or work in the checkpoint directory. Run

```sh
sha256sum -c SHA256SUMS
python3 -I replay.py
```

Python 3.10 or later with the standard library suffices. Keep assertions enabled. No download is needed. The replay compares the output of six independent invocations with stored logs. It checks both schedules, recovers the seventh-root witness embedded in the atlas, checks the page and branch indices and parses all three plates.

| File | Test |
|---|---|
| check.py | Three pentagonator basis equations on every five-tuple, axis gauges, graph orbits, failed pentagons and the generated .obl source digest |
| routes.py | All 32,768 three-slot inputs across eight gauged models, fixed distance targets 1–11 and the fifteen nonempty graph subsets |
| centre.py | Enumerate 112 homomorphisms and 640 commuting extensions for each model |
| carrier.py | Signed shortest-word search, Walsh support and exact success identity |
| compile_sign.py | Reconstruct schedule.txt, reduce all 50,625 pentagons and test the compiled binary receiver |
| lattice.py | Reconstruct circle.txt, produce the mod-seven adversary and certify a 3,165-row unit minor by exact elimination |

## Optional independent checks

Set any combination of these variables to absolute paths and rerun the Python command.

* LEAN points to Lean 4.24.0. The replay runs `lean --trust=0 -DwarningAsError=true Wall.lean`. Its five local theorems cover the sign rectangle, necessity from the compatibility equation for arbitrary monoids, cycle gauge cancellation, graph formula and recovery. The higher categorical arguments and integer certificate are outside this formalization.
* OBELISK points to the stand-in obelisk-lang binary. With Rust and Cargo 1.90.0, locked dependencies and the d92abba4 Git objects, run `bash native-build.sh /absolute/fresh/directory /absolute/clone` and use its printed binary path. The script checks both pinned trees. The CLI processes ten generated sign programs including Cone.obl and runs Carrier.obl for the 128 endpoint readings. The programs contain supplied comparisons. A successful run makes no physical source claim.
* PRIMARY points to a local PDF directory. Use the URLs and byte digests in catalog.tsv. Use the decimal input ID plus .pdf through 66, skipping 12 and 17. For 67–70 use 2004.04689.pdf, 0503266.pdf, 2507.05185.pdf and 1006.3501.pdf. Repository URLs can change. pages.tsv is a navigation index for extracted text, with extractor-dependent hashes. Only PDF byte fingerprints are independently matched here.
* REPO points to a repository containing the 210 path and blob pins. For a split object store set BLOBS to the bare Git directory holding the non-core blobs. A shallow clone may lack peer objects. The last four fields in core.tsv, peers.tsv, updates.tsv and archive-inputs.tsv are commit, path, blob and SHA-256 in order. Earlier fields are record ID and where applicable branch. Counts are pins, which can share bytes. branches.tsv is the initial remote scan, checkpoint-heads.tsv the refreshed scan before this publication. repositories.tsv records related default heads.

For the optional interactive check use Python Playwright with Chromium on PATH and run `python3 -B browser_test.py`. It compares SVG exports byte for byte and exercises controls and layout. The HTML uses no network resources. Follow paper links for original sources. PDFs, external repositories, toolchains and private archives are outside the portable replay.
