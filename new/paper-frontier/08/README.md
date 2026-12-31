# 08 · Mixed permanent prices under the global ceiling

[Illustrated report](Notes.pdf) · [Print source](print.py) · [Offline atlas](atlas.html) · [Full replay](verify.sh) · [32 upstream heads](upstream.txt) · [Previous result](../07/Triple.md) · [Paper index](../README.md)

Base [943a0296](https://github.com/WILLxORxBILLY/obelisk-everything/blob/943a02963d19045d702232a3f12d0c1f1533a149/new/paper-frontier/07/README.md). This checkpoint isolates the additional condition $N\le R$ from the original [Nguyen v1 §11 Q5, p.19](https://arxiv.org/pdf/2612.40351v1#page=19). The manuscript defines R in (1.4) on p.2. The [archived hashes](../06/sha256.txt) identify the exact v1 PDF and TeX archive. The recovered TeX lines 83–96 give the functional, 226–253 give its decomposition and reveal argument, and 934 states Q5. The [source analysis](../06/Nguyen.md) and [prior audit](../07/Audit.md) remain unchanged. A targeted alphaXiv search on permanent row factors and Nguyen found the source among related work. No priority claim.

| Result | Scope | Evidence |
|---|---|---|
| [Exact coefficient series](Series.md) | Every triple, every dimension. Minimum attained by an unconditional norm chosen for the orbit. No continuous optimization in the series. Finite witness extraction. | [Counter](coefficients.py) · [intervals](coefficients.json) · [plate](count.svg) |
| [Mixed-row eliminations](Cuts.md) | A one-vacancy block has exact polar cost regardless of the exterior size. Degree-one and degree-two columns and proper tight blocks can be removed. | [Rational transfer](Mixed.lean) · [plate](pair.svg) |
| [Exact fixture](Fixture.md) | For (3,3,1) the aligned pair gives 4.42077862 to 4.42077863. Sharp through size four. Global price at least that witness and below 4.472855. | [Hull certificate](hull.py) · [integers](hull.log) · [plate](slice.svg) |
| Mixed placements | The larger probes gave no improvement. This does not exclude a larger counterexample. | [Ascent](attack.py) · [16,364 starts](attack.json) |
| Native slot readings | Two comparisons together determine whether the pair defeats the Euclidean price. Each alone and the parity alone fail. | [Aligned.obl](Aligned.obl) · [receipt](native.json) · [certificate](Aligned.cert.lean) |

**Resolution boundary.** The series is an exact mathematical representation with a certified two-sided approximation at each fixed matrix size. It has no proved effective tail in the matrix size. No finite formula for arbitrary triples or proof that the aligned witness is globally sharp for (3,3,1) is claimed. The unrestricted maximum from 07 fails under the cap. Numerical ascent and finite polyhedra address different quantifiers.

## Replay and proof coverage

In this directory run **bash verify.sh** with the Git objects at the recorded pins. The ZIP contains the research lane. A full replay uses the clone to read the original language sources. Use Python 3.12.14, NumPy 2.3.5, Playwright 1.62 with system Chromium, Cargo 1.88.0 and the [parent locked compiler recipe](../README.md#reproduction-and-proof-scope). Set LEAN36 to the absolute Lean 4.36.0 executable. The analytic theorems are written proofs for review.

* [Mixed.lean](Mixed.lean) checks the two-mark expansion, swapped-row vector, arbitrary finite exterior summation, finite rational envelope comparison, degree-two squared transfer, slot table, and the integer barriers for both prices. [Axiom record](lean.log). [Vertices.lean](Vertices.lean) independently checks all 3,600 ordered vertex pairs and all 60 distinct-slot completion bounds, exported by [vertices.py](vertices.py) with [axioms](vertices.log). The entropy arguments, hull algorithm, real-valued extension and limiting proof are outside Lean.
* **python3 -I coefficients.py 3 2 4 3 3 1** computes the order-three, two-mark, four-copy bounds for (3,3,1). Without arguments it reproduces 75 comparisons with the labelled oracle and 19 interval records. The cost grows very rapidly with copy count. **python3 -I hull.py check** verifies the [3D](planes3.json) and [4D](planes4.json) directions independently of how they were found. The optional find command is a heuristic generator and rewrites the named plane file. [Floating probes](attack.py) use a fixed seed and one BLAS thread. Their rounded digits can vary between platforms.
* [native.py](native.py) uses the [shared build](../replay.py). All ten judgments and ten single inversions are checked. [Generated certificate axioms](cert.log). The Rust comparison stand-in is used. After dropping only the unavailable unused StandardComplexity import, Lean replays the certificate against the twenty pinned imports. This is a restricted certificate build. The native program computes the slot differences from Boolean coordinates. It takes the conflict labels as data.
* [Interactive source](template.html) and [export checks](plates.py) embed the validated halfspaces and coefficient receipt. The controls test 1,750 sorted triples, 54 section settings and 19 coefficient cases, with SVG export and mobile width checks. The interactive values are floating point. Exact claims use the separate certificates.

## Remaining questions, ranked

1. Determine a finite cutoff or a quantitative tail bound for the series. For the fixture the first remaining dimension is five. A single mark with arbitrarily many fully supported ordinary rows still survives the reduction.
2. Determine whether every triple is priced by a three-row or a four-row test. Search only supports surviving the two reductions, retaining the one-ordinary-row exception.
3. Classify simultaneous attainment under the ceiling. The countable compatibility tests apply to any prescribed list. The uncapped incompatibility example alone does not settle the capped case.

The complete 08 replay returned exit status zero, including the vertex export and Lean grid check. With Pandoc, XeLaTeX, Liberation fonts and Inkscape installed, regenerate the illustrated edition from this directory with **python3 -I print.py /tmp/Frontier08.pdf**. PDF links use research commit cf16d237fab630ff44011073c04a4ecd760169f7.
