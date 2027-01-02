# Reproducible controls

Compare [the ZIP](release/Obelisk-Correspondences-27.zip) with [its digest](release/SHA256SUMS). Unzip to an empty directory and enter Obelisk-27. Run

~~~sh
python -IB replay.py
python -IB pack.py
~~~

The first command verifies the inner manifest, regenerates the HTML, checks the SVG structure and PDF signature, replays exact scripts and compares transcripts including the two generated .obl files. Only Python 3.12 with the standard library is needed. External checks are explicitly skipped unless configured. Keep assertions enabled. The second command builds a deterministic archive from the unchanged payload. Identical ZIP bytes require the same compression environment. Open atlas.html offline with JavaScript enabled.

## External replay

Set the following environment variables to absolute paths and rerun python -IB replay.py.

* REPO points to obelisk-everything with the pinned objects in inputs.tsv. V6 holds THEORY.md and OPEN.md from [5ef91bb9](https://github.com/WILLxORxBILLY/obelisk-v6/tree/5ef91bb9c3c6b99046c3fd0d788605ac82b76e89).
* LEAN is the Lean 4.24.0 executable. OBELISK is the d92abba4 Rust reader. To build from pinned trees with locked dependencies and the historical numerical stand-in, run bash native-build.sh /fresh/absolute/directory "$REPO" and use the printed path.
* PAPERS holds [0511178.pdf](https://arxiv.org/pdf/quant-ph/0511178v1) and [1710.02470.pdf](https://arxiv.org/pdf/1710.02470v4), as listed in prior.tsv.

~~~sh
"$LEAN" --trust=0 -DwarningAsError=true Deadline.lean
python -IB native.py --run
python -IB browser.py
~~~

The separate browser test requires Playwright and Chromium 156.0.8078.79. It compares five rendered SVGs, tests two viewport widths, all 56 selectable slot positions, 362 angle and middle-bit combinations, the reversed replay and old crossed counterexample, the 64 sign patterns, the cap and the drift control. To regenerate the plates run python -IB display.py and then python -IB browser.py --write on a scratch copy. PDF timestamps may vary.

## What the checks cover

| File | Scope |
|---|---|
| Deadline.lean | Eight printed declarations. Adjacent cancellation, sandwich identity, equal determinant bridge, shortened identity under left cancellation, matched report selection, 42 cap, decoder and all-minus escape. No sorry. Dependencies are standard Lean axioms or none. |
| factory.py | Expands every chronological word over four independent generic 2×2 matrices. Counters key both endpoints and all 16 commuting entry exponents in four-bit fields. At most 14 factors occur so fields cannot overflow. All ten spectator-resolved sums are zero. Three order mutations must fail. Exact contact distribution over all 216 report triples. |
| stress.py | Independent integer quaternion numerators and rational weights, 1,024 quadruples, 13,824 report/sign combinations on the previous counterexample, wrong-word controls, drift example and 64 negative-resource data-return tests. |
| physical.py, inject.py | Occupation projector algebra, flipped frames, four-mode signs, 16 join outcomes with odd spectator, all data basis columns for the positive resource and four/six-endpoint sign mutations. |
| triad.py | Full decision recursion on signs under read or retained comparison. |
| native.py | Both conditional frames, 27 judgments apiece. Wrong identity, sign and matching claims must exit 2 at zero-based indices 19, 14 and 22. |
| witness.py | Exact signed permutations on three levels. Resolves the full controller on every opening transcript. |

The analytic instrument proof, drift estimate and implementation assumptions are written mathematics. The Lean file does not formalize quantum mechanics. The optional previous lower-bound computation is [nine.py](../26/nine.py) at ff9e85d1. It is separate from this archive and unnecessary for verifying the new upper bound.
