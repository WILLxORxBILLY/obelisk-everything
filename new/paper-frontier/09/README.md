# 09 · Three columns suffice

[15-page report](Notes.pdf) · [Print source](print.py) · [Offline atlas](atlas.html) · [Full replay](verify.sh) · [33 upstream heads](upstream.txt) · [Prior checkpoint](../08/README.md) · [Frontier index](../README.md)

**The aligned witness wins globally.** Under the ceiling $N\le R$, the sharp price of $(3,3,1)$ is between 4.42077862 and 4.42077863 in **every order from three on**. It is obtained in order three. One norm attains the corresponding polar minima simultaneously on a band of triples, even with arbitrary ordinary rows and overlapping marked supports. Every equality configuration splits off the optimal mixed blocks. [The normalized permanent decays exponentially](Equality.md) in the number of supports occurring exactly once.

## Proof and evidence map

| Read in order | Claim or test | Artifact |
|---|---|---|
| [Global](Global.md) | Formula, induction, finite transport table and effective rate for the coefficient series | [Prices](price.svg) · [Partners](table.svg) |
| [Context](Context.md) | Both adjacent optimizer ratios flatten under any exterior. The resulting chord condition suffices for the transport. Dropping it fails. | [Region](outside.svg) |
| [Pair](Pair.md) | Repeated supports with different weights and orientations. Strict curvature on the stated band. | [Polar derivation](../08/Fixture.md) |
| [Equality](Equality.md) | Classification for labelled costs, disjoint packing, crowded column penalty, zero matching loss | [Thresholds](Verify.lean) |
| [Repair distance](Repair.md) | Uniform exponential penalty for the number of deletions to disjoint aligned pairs, computed by hypergraph matching | [Rational constants](Verify.lean) |
| [Closure](Closure.md) | Joint entropy identity, exact signed realization criterion and sharp local spectral bound and finite-strength inequalities. Cubic verdicts plus marginals are insufficient. | [Signed example](gap.svg) · [Five-column control](graph.svg) |
| [Native program](Assembly.obl) | An unblended compression fails. A common blend works. Six continuation states are necessary and sufficient in the specified product experiment. | [Exact generator](assembly.py) · [Values](assembly.json) · [Receipt](native.json) |
| [Larger probes](attack.py) | 1,216 filtered placements in order five with the first row fixed, then samples through nine. 18,416 starts and 2,238 nondegenerate exterior trials. | [Floating results](attack.json) |

**Dependencies.** Base [d696d519](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d696d519f0fdefc67c7717a0d192fe99adf7bfd9/new/paper-frontier/08/README.md). Use [Nguyen v1](https://arxiv.org/pdf/2612.40351v1#page=2) equations (1.3)–(1.4), Proposition 1.1, §2 and [§11 question 5](https://arxiv.org/pdf/2612.40351v1#page=19), [PDF and TeX hashes](../06/sha256.txt) and [paper notes](../06/Nguyen.md). Our extra ceiling and exact price problem specialize the best-factor question. [07](../07/Triple.md) gives the unrestricted competing formula. [08](../08/Cuts.md) supplies the polar, grouping and one-vacancy lemmas. [Papers M1–M4](https://github.com/WILLxORxBILLY/obelisk-everything/blob/67f68000d6088970c96bf4922165ff18a8dcf913/new/correspondences/01/Matching.md#L1-L74) supply the determinant test, counting and quadratic separation. Entropy projection and the representation theory used here are classical. The transport, equality analysis and quantitative transfers are deductions for review. A targeted alphaXiv search found Nguyen among related work. No priority claim.

## Verification boundary

Run **bash verify.sh** in this directory in a clone with the pinned objects. Use CPython 3.12.14, NumPy 2.3.5, Playwright 1.62 with system Chromium, Cargo 1.88.0 and the [locked compiler recipe](../README.md#reproduction-and-proof-scope). Set LEAN36 to the absolute Lean 4.36.0 executable. The ZIP packages the research lane. Git history and the native toolchain are separate.

* [Integer replay](certify.py) reads [fixed directions](cuts.json) and enumerates all plane triples, even singular ones. The [log](integer.log) includes the worst three ratios. Search for useful cuts was heuristic. No floating search is needed to verify them.
* [Transport.lean](Transport.lean), rebuilt by [emit.py](emit.py) and [Proof.txt](Proof.txt), checks plane validity, covering incidences, box caps, all partner inequalities, two independent natural mixtures, arbitrary lists of minor weights and barrier arithmetic. [Axioms](transport.log). [Verify.lean](Verify.lean) checks rational attenuation algebra, spectral factorization, the swap contrast, scalar tests, flip, crowding, repair, opposite ordering and the reveal cancellation. [Axioms](verify.log). Also replays [08's barriers and contraction](../08/Mixed.lean). The geometric covering argument, real analysis, matching induction, entropy and representation arguments are written proofs. The global theorem has no end-to-end Lean certification here.
* [Native replay](native.py) runs 14 judgments and 14 single inversions. The [restricted certificate](Assembly.cert.lean) checks 15 statements with 20 pinned imports. [Axioms](cert.log). As before the Rust build uses the comparison stand-in and the certificate removes the missing unused StandardComplexity import. The experiment computes comparisons on supplied readings. The language does not derive the analytic labels.
* [Visual replay](plates.py) embeds the certified data into [the template](template.html), checks 9 price settings, 24 blends and slot settings, 5,776 partner tests, 306 exterior settings, 81 tilts and 108 [repair configurations](repair.svg), and tests SVG downloads and mobile width. Interactive readouts and seeded ascent are floating point. Platform rounding can affect the last digits. All proof thresholds use separate exact checks or written estimates.

## Remaining opportunities, ranked

1. Determine the full region of triples with a common two-column transport, including possible failure where the fully marked cubic or the Euclidean lower bound dominates. The new cutoff and rate are local in row shape and uniform in ambient dimension.
2. Quantify distance to the exact block decomposition for almost optimal mixed squares. The stronger uniform penalty counts deletions to disjoint aligned pairs, with no metric estimate yet for nearby repeated pairs and ordinary completions.
3. Sharpen the finite-tilt bounds under controlled row marginals. The spectral law is sharp at uniform. Even the complete square array alone cannot supply a positive lower bound.

**Replay record.** The full command **bash verify.sh** exited zero. All comparison files matched, the negative controls behaved as expected and the axiom lists contained neither sorryAx nor custom axioms. To rebuild the illustrated edition run **python3 -I print.py /tmp/Frontier09.pdf** with Pandoc, Inkscape, XeLaTeX and Liberation fonts. Its research links use commit d50bdf21ded502ed33f216afba8695e2a2a22127. The [audit](../audit.py) resolved 130 distinct heads, 211 pinned links and three archive anchors.
