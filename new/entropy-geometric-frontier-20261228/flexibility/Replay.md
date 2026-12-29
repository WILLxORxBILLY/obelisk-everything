# What was proved and how to replay it

[Reading copy](Flexibility.pdf) · [Mathematical argument](README.md) · [Source heads](heads.txt) · [Original reconstruction](../history/README.md) · [Area and entropy conventions](../Geometry.md)

This continues [the four-sign calculation](https://github.com/WILLxORxBILLY/obelisk-everything/tree/47d139cdb983fc7eaafa35e5db76272f6ee12f06/new/entropy-geometric-frontier-20261228/sign) from the same study. The fixed base is 5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d. The head snapshot records the source check for this increment. The earlier recovery ledger still governs which historical claims have archival, visual, or replay support.

## Obelisk formulation

The [algorithm at e8ab650d](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e8ab650d84a0c37ff9d373b9d6f3866673fd6a2e/algorithm-20261223/ALGORITHM.md#L1190-L1232) gives the work order. Its [turn forcing discussion](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e8ab650d84a0c37ff9d373b9d6f3866673fd6a2e/algorithm-20261223/ALGORITHM.md#L880) requires separation. In this proof the recovered form is nonsingular. We do not assume that every raw comparison matrix in the archive has this property.

* [F8](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F8/text.md) and [F18](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md) give bilinear comparison and the turn. [The earlier source review](../reduction/Sources.md) explains what is retained when probes are adjoined.
* [F12](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F12/text.md) fixes the cases, records, targets, permitted constructions and costs. [F15](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F15/text.md), [F16](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F16/text.md) and [F17](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F17/text.md) distinguish sufficiency, fibre force and derivability.
* [F21](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F21/text.md) and [F22](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F22/text.md) concern continuations and predictive equivalence. The two bank programs specify genuine actions on closed domains. The probe-turn experiment asks the same original word a new question. It does not replace the original expression by a sampled future word.

These are tests of attainable distinctions. Maximal statistical entropy, sign constraints, optional stationarity, and availability of specific comparison columns have the separate roles stated in the proof. No requirement to visit cases uniformly is included in the language semantics.

## Written proof and Lean coverage

The report contains the proof for arbitrary real weights. The finite examples are exact substitutions. The main symmetry, support gaps, two-snapshot theorem, Parseval argument, derivation of peak constraints, saturation and coding obstructions have written proofs. The development is partially formalized.

* [Modal](Modal.lean) proves estimates for an arbitrary finite probability row using actual logarithms, including the peak, entropy and sum-of-squares bounds. It imports the earlier [Sharp](../formal/Sharp.lean).
* [Radial](Radial.lean) proves the two deficit identities, both lower bounds, the convex bound and necessary magnitude and radius conditions at equality. Its `Inputs.peaks` and `Inputs.collisions` are hypotheses. Their derivation from probe matching is in the report. The local Fourier matching identity is also covered by [the preceding formalization](../sign/Local.lean).
* [Direction](Direction.lean) proves affine alternating rigidity for a separating binary pairing. [Selector](Selector.lean) proves connectivity on the nonzero part and the exact criterion for deterministic selection between two solutions. Neither imposes a finite dimension.
* [The strict build](replay.sh) with [log](lean.log) includes 39 axiom reports across all five compiled files, including Sharp. All dependencies reported are among propext, Classical.choice and Quot.sound. The larger inequality and the finite examples are not represented as a single end-to-end Lean proof.

## Finite verification

* [Generator](build.py) and [log](build.log) construct the actual old words and count their response weights exactly, using the [star code](../reduction/star.py) and the [six-bit packing convention](../sign/witness.py). Each listed law is checked against the character tests and all 105 unordered independent pairs.
* [Exact elimination](tests.py) and [log](tests.log) compute the rank of joint fibre equations and exhibit the twelve scalar tests and the thirteenth detecting parity.
* [Enumeration](audit.py) and [log](audit.log) compare the graph construction against independent joining of rows in one canonical profile, count the 24 profiles, verify the signed hyperplane controls and rational witnesses, and test every nonempty family of triple projections against the component formula. The rational samples check constructions. The algebra in the report covers the intervals between them.
* [Eight graphs](eight.py) and [log](eight.log) check the 105 different matchings of the complete eight-vertex graph, rank 21, the eight exceptional laws, all triples of graph vertices with equal coefficients, and the necessary affine conditions when at least five records have at most two replies. The continuum proof of the nineteen-response intervals is in the report.
* [Turn computation](turns.py) and [log](turns.log) check all 225 observer and actor choices, all 15 twin exchanges, and the generated group on the 14 cases. The native fixture directly turns three choices of basis and compares all six entries on every word. This is 336 readbacks including the initial basis.

## Six native experiments

The joint order on the word fixtures is increasing $(R,T)$ in the little-endian convention of the report. Indices in the logs start at zero. Case lists have one row per distinct response. External integer counts are deliberately separate from the support. Ordered answers for joint `force` are packed in first-appearance order.

| Program | Judgments | What it tests |
|---|---:|---|
| [Focus](Focus.obl) | 24 | Joint collisions, seven failed linear supplements, all eight question fibres and a one-product repair |
| [Bank](Bank.obl) | 8 | Four and five permitted leaf turns, 16 versus 32 predictive classes |
| [Menu](Menu.obl) | 9 | Four labels are necessary, two nonlinear bits succeed |
| [Pairings](Pairings.obl) | 124 | All 120 triple fibres, the extra parity and its two input readings |
| [Orbit](Orbit.obl) | 11 | Arm and parity under the projected support translation |
| [Turns](Turns.obl) | 25 | Reconstructed probe comparisons, three common basis turns and two snapshots |

[Runner](native.py) · [First three](native.log) · [Pairings generator](pairings.py) · [Pairings log](pairings.log) · [Orbit generator](orbit.py) · [Orbit log](orbit.log) · [Turns log](turnNative.log) · [Independent checker](independent.log)

All 201 judgments held as written. Each was then reversed alone and the native evaluator rejected exactly that one judgment. The algorithm branch's independent statement evaluator also reports 201 held, zero missed, zero skipped. It verifies nine positive derivations. The support and formula checks do not assert any entropy value by themselves.

The [archived native setup](../native/README.md#reproducing-the-checks) documents the v8 stand-in. Every unmodified `certify` attempt exited 2 at the unavailable StandardComplexity import. For each emitted Lean proof a temporary copy with only that one import removed passed. The runner checks hashes, source identity and the reported dependencies. No archived file was edited. Unmodified certification remains blocked.

## Replay

Prepare Mathlib and the archived evaluator by following [Verification](../Verification.md#reproduce) and the linked native instructions. Use absolute paths. The run used Lean 4.36.0, Mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842 and Python 3.12.14. Run `python3 -I native/replay.py "$WORKDIR/verified"` once from the parent study to prepare the evaluator. The external source repository must contain the pinned algorithm commit for the independent audit. Binary hashes can vary with the build.

From this directory use Bash.

~~~bash
set -eo pipefail
export MATHLIB WORKDIR
for name in build tests audit turns eight; do
    python3 -I "$name.py" | diff -u "$name.log" -
done
python3 -I orbit.py
python3 -I pairings.py
bash replay.sh | diff -u lean.log -
python3 -I native.py "$WORKDIR/verified" | diff -u native.log -
python3 -I native.py "$WORKDIR/verified" --pairings | diff -u pairings.log -
python3 -I native.py "$WORKDIR/verified" --orbit | diff -u orbit.log -
python3 -I native.py "$WORKDIR/verified" --turns | diff -u turnNative.log -
tool=$(mktemp)
git show e8ab650d84a0c37ff9d373b9d6f3866673fd6a2e:algorithm-20261223/checks/obl_eval2.py > "$tool"
echo "4b0ac2414d5e29bb77823b81e0a350afbd544ad51dc76d72bc12c1680d5c24a0  $tool" | sha256sum -c -
python3 -I "$tool" . | diff -u independent.log -
python3 -B render.py
~~~

The log comparisons were repeated successfully. The [PDF renderer](render.py) uses the study header, Pandoc, XeLaTeX, TikZ, Liberation Serif and Sans, and DejaVu Sans Mono. The plot is in squared radius. The four-sign curve uses the previous exact formula. Only the three indicated points are contacts with the convex lower bound.
