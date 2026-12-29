# Proof and replay ledger for the four signs

[Reading copy](Signs.pdf) · [Full mathematical argument](README.md) · [Source snapshot](heads.txt) · [Prior reduction](../reduction/README.md)

## Scope and sources

This continues [21a08a821c8c86e6ca44d517bc5bed8b10248145](https://github.com/WILLxORxBILLY/obelisk-everything/tree/21a08a821c8c86e6ca44d517bc5bed8b10248145/new/entropy-geometric-frontier-20261228/reduction) on the existing research branch starting at 5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d. The previous estimate at the equilibrium, 4.3502 bits, was a valid lower bound. The present result finds the exact value and solves the equality problem. The [recovery index](../history/README.md) and [chart conventions](../Geometry.md) distinguish historical evidence from subsequent research.

* The [algorithm](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9ea0203c592980a6cfab96628d921b46f5e56571/algorithm-20261223/ALGORITHM.md#L1186-L1224) calls for specifying the actual questions and attainable cases. Here the questions are co-observations of one total effect on an extension retaining the old expressions. The [previous source review](../reduction/Sources.md) distinguishes this from conservative extension of the old profile quotient. The new proof only needs the explicit star and its six independent hidden effects. It uses no general orbit classification.
* [F8](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F8/text.md), [F15](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F15/text.md), [F16](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F16/text.md), [F17](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F17/text.md) and [F18](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md) supply comparisons, exact recovery, force, determination and turns. See the [language dictionary](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md). In the programs, perp checks absence of distinct twins. The analysis derives statistical balance from the explicitly counted or weighted answers.
* The [six-state gap experiment](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9f3354cfac913542a8dd9eb8fe0f952d71b1e78e/new/report-parity/six/README.md) concerns a different question about independent preparations. The [order result](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1a343661668ba120c32b0c4693c6fca71781c169/new/integration/Order.md) compares schedules on one roster. The branch snapshot is a source pin. No other branch is claimed to have been built in this replay.
* The intervention here fixes a law of responses in one fibre, maximizes every batch through three probes and holds the recorded prediction at its sharp conditional envelope. Arbitrary real weights are feasible variables. There is no additional rule of execution or claim that a device selects a minimizer. Base-two entropy, ordinary character inversion and convexity are analysis of the finite observations.

## Which arguments are checked

The report is a **computer-assisted mathematical proof**. The finite certificate uses standard-library integer calculations with no floating optimization. The proof of why its loops suffice is in the report. The entire result has not been formalized in Lean.

1. [Local](Local.lean) verifies the equivalence of the matching constraints and the four signed neighbor identities. It proves the projected pair of absolute-value inequalities follows exactly from the neighbor's directional bounds.
2. [Hinge](Hinge.lean) proves finite interpolation of concave functions by decreasing slopes, the hinge comparison of expectations, the binary posterior chain identity, and the entropy inequality on the whole nonnegative mixing cone for arbitrary finite endpoint measures. It uses Mathlib's actual logarithmic entropy. [Switch](Switch.lean) proves strict concavity, endpoint signs, existence, uniqueness and the interior switch pattern. These files use natural logarithms. Positive rescaling preserves inequalities. The [compiler log](lean.log) records 21 dependency reports under strict flags. There are no proof placeholders, added axioms or native decision oracles.
3. [Polytope](polytope.py) generates the vertices by integer cuts twice, reversing the order and omitting the optional constraint-count shortcut in the second pass. It compares all 47,360 distinct-level pairs by their joint signatures, covering both edges and nonedges. It establishes the hypotheses for the general entropy comparison by integer products and all hinge breakpoints. [Output](polytope.log).
4. [Gluing](glue.py) tests every surviving labelled local equality type, with exact endpoint matching and possible isolated root checks. It counts all compatible assignments, including the two ties. It also counts the laws under specified record alphabet budgets. [Output](glue.log). The arguments for vertex elimination, strict hinge comparison, gluing, minimum counts, equality conditions and the unequal-magnitude example include written steps.
5. [Bounds](bounds.py) uses exact rational series tails and integer square roots to enclose the switch, both radii, both equilibrium minima and the gap. [Output](bounds.log). The rounded figures do not enter the lower-bound calculation.

## Native checks and their qualification

[Flank](Flank.obl) · [Lower](Lower.obl) · [Centre](Centre.obl) · [Upper](Upper.obl) · [Generator](witness.py) · [Counts](witness.log) · [Runner](native.py) · [Log](native.log)

The generator reuses the [star preparation](../reduction/star.py) and checks every individual matrix bit and the joint comparison against the native evaluator. The four support tables contain 104 rows, giving 624 individual readbacks and 104 joint ones. Headers give external counts for the four rational examples. Rows with the same response are stored once, which is essential to the stated perp test. The affine segment proof applies to all real biases. The four support tables alone do not prove a continuum result.

Using the archived evaluator with its [documented v8 stand-in](../native/README.md#reproducing-the-checks), all 28 assertions passed. Each was reversed individually in a temporary file and precisely that assertion failed. Every unmodified certificate attempt exited 2 at the missing StandardComplexity module. For each generated proof a temporary copy removing just that unused import passed Lean with the expected dependencies. No archival source or generated proof line was rewritten. Raw certification remains blocked.

## Replay

Use the [setup guide](../Verification.md#reproduce) with absolute MATHLIB and WORKDIR paths and [Mathlib fc4f59e5](https://github.com/leanprover-community/mathlib4/tree/fc4f59e577feb1a4956671bc04ac18aaaf8cd842). The checks used Python 3.12.14 and Lean 4.36.0 at 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9. From the parent study run `python3 -I native/replay.py "$WORKDIR/verified"` once to prepare the evaluator. From the present directory use Bash. Binary hashes can differ across builds.

~~~bash
set -eo pipefail
export MATHLIB WORKDIR
for name in polytope glue bounds witness; do
    python3 -I "$name.py" | diff -u "$name.log" -
done
bash replay.sh | diff -u lean.log -
python3 -I native.py "$WORKDIR/verified" | diff -u native.log -
~~~

The six comparisons matched here. Run `python3 -B render.py` for the PDF with Pandoc, XeLaTeX, TikZ, Liberation Serif and Sans, and DejaVu Sans Mono installed. The annulus is drawn in radius. The first plot uses conditional bias on the horizontal axis. The final bar chart gives the chain rule at the equilibrium. The [earlier atlas](../atlas/Obelisk-atlas.pdf) covers the original geometric readings.
