# Reproduce the proofs and controls

Compare [the ZIP](release/Obelisk-Correspondences-26.zip) with [the digest](release/SHA256SUMS) and extract into an empty directory. Inside Obelisk-26 run

~~~sh
python -IB replay.py
python -IB pack.py
~~~

Python 3.12 with assertions and the standard library suffices. The largest stage is nine.py, about 92 seconds on the reference CPU. It runs from scratch without any cache files. The first command verifies the manifest, regenerates the offline HTML in memory, checks the figure formats, recomputes the exact transcripts and both native inputs, and explicitly reports skipped external checks. The second command rebuilds the archive with fixed timestamps. Identical compression environments are needed for identical ZIP bytes.

To enable every external verification, set absolute environment paths before running the first command.

* REPO points to obelisk-everything with the Git objects for inputs.tsv available. V6 holds THEORY.md and OPEN.md from [5ef91bb9](https://github.com/WILLxORxBILLY/obelisk-v6/tree/5ef91bb9c3c6b99046c3fd0d788605ac82b76e89).
* LEAN is Lean 4.24.0. OBELISK is the Rust reader from d92abba4. Run bash native-build.sh /fresh/absolute/directory "$REPO" to build it with locked dependencies and the pinned historical numerical stand-in.
* PAPERS holds [0511178.pdf](https://arxiv.org/pdf/quant-ph/0511178v1) and [1710.02470.pdf](https://arxiv.org/pdf/1710.02470v4). Versions and SHA-256 are in prior.tsv.

~~~sh
python -IB native.py --run
"$LEAN" --trust=0 -DwarningAsError=true Fixed.lean
python -IB browser.py
~~~

The separate browser test uses Playwright and Chromium 156.0.8078.79. It verifies both widths, every sign assignment, 181 angles, all 6,561 paths of the eight-slot policy, a changed rank and the four SVGs against the rendered page. Run python -IB display.py then python -IB browser.py --write on a scratch copy to regenerate illustrations. PDF metadata can vary. The included atlas.html works offline.

## Verification scope

| Program | Check |
|---|---|
| triad | Exact finite decision recursion and necessity of all three constraints |
| contract | 4,096 paired quaternion frames, both directions, explicit mixed example, fallback weights and contact bill |
| physical, inject | Exact occupation amplitudes, 16 join tags, spectator correction, signed four- and six-endpoint conversion and wrong-frame mutations |
| boundary | 2,080 dimension and rank horizons, directed walk test, prospective rates |
| deadline, ranks25 | Seven-call preliminary support calculation |
| mask, nine | Sparse rational elimination, policy reconstruction at eight, normalized integral relation test and root at nine |
| split | 33,825 short words and 64 longer schedules on a single explicit rational device, with a tied control |
| native | E and U each check 22 judgments. Wrong source and wrong sign claims must fail separately at zero-based indices 19 and 14 with status 2. |
| Fixed.lean | Binary cancellation, sign implication, all-minus failure, singleton logic and indistinguishable-world obstruction. The five printed dependency lists contain only standard Lean axioms or none. |

The algebraic lower bounds outside these Lean declarations are computer-assisted or written proofs as specified. No script connects to a physical comparator.
