# 18 · Rigidity of real four-dimensional transport

[Illustrated report · 10 pages](Notes.pdf) · [Interactive lab](Lab.html) · [Local dimension and extension](Local.md) · [Orientation and frames](Spin.md) · [55-degree obstruction](Gap.md) · [Exact product classification](Product.md) · [Source checkpoint 17](../17/README.md) · [Peer snapshot](heads.txt)

**The unrestricted minimum remains four or eight.** On charge zero any four-dimensional solution must have a pair of based triangle loops whose commutator rotates one of the two projected three-spaces by more than 55 degrees. This excludes local commutation up to sign and a whole neighborhood around it. The 55-degree constant is a certified bound. We do not claim its optimality.

The underlying local problem is sharp. All 2,510 ordinary edge neighborhoods have real orthogonal rank four. The triangle data fix transport up to sign. The [extension criterion](Local.md) reduces consistency of given triangle data to linear intertwiners, matrix comparisons and a binary system. A compatible instance would have exactly two active completions modulo gauge. Existence of such data is open.

**The 100-grade product has minimum four.** Even after every ambient cube constraint on the projected square signs, its 6,142 possible ordered signatures can all be realized on that product by signed permutations. This is a sharp limit on what these tests can prove together. In any candidate, at least one of the two projected rotation groups preserves an axis on the entire product. This does not extend the actions to all six charts.

![Exact edge coloring and population](Frames.svg)

## Proof ledger

| Result | Source and checks |
|---|---|
| P18.1 · Exact local dimension | [Graph construction and three-dimensional branching proof](arena.py), [colorings](colors.json), [all 50,184 nodes and five-label control](packets.py), [results](packets.log) |
| P18.2 · Recovery from triangle data | [Scalar commutant and normalized linear extension test](Local.md). One five-label proposal passes all 4,170 pair relations but fails on 2,354 edges |
| P18.3 · Orientation | [460-cube certificate](cubes.json), [generator](cubes.py), [independent gauge and corner replay](verifycube.py), [plate](Cubes.svg) |
| P18.4 · Reduced frame exclusion | [Binary and ternary ranks](frames.py), [results](frames.log), [inherited 1,240 cases](../17/Four.md) |
| P18.5 · Angular separation | [Rotation proof](Gap.md), [rational bounds](angles.py), [isolated threshold plate](Rotation.svg) |
| P18.6 · Exact product reduction | [Proof](Product.md), [quotient and realization code](product.py), [all counts and five controls](product.log), [plate](Product.svg) |
| Formal | [Lean](Frame.lean), [generator](formal.py), [axiom report](formal.log). 66 finite statements, including the five tags, grouped witness arithmetic and two elementary logical checks. The five-tag theorem uses propext. The spin, graph, linear algebra and angle arguments are written proofs with the indicated computations |
| Native | [Program](Spin.obl), [generator](native.py), [receipt](native.json), [independent evaluator](independent.log), [certificate](Spin.cert.lean), [165 statements](cert.log) |

## Source and limits

The Ground in Obelisk lane continues 1ae351cc5 using the [original algorithm §4.1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4e55549d9fce8b6c72efdcfde647feca1faec91a/algorithm-20261223/ALGORITHM.md#L1283-L1333), [dictionary](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md#L65-L88), [joint grounding ledger](https://github.com/WILLxORxBILLY/obelisk-everything/blob/562874d68ebe1188b66bd3533fd4e9915302ef62/new/joint-acquisition-frontier/FIRST-PRINCIPLES-AUDIT-20270101.md#L1-L10) and the [original grade convention](../17/Construction.md). No global priority claim is made.

**F12.** Fix the same six panels, signed square demand and every incoming state. Here rivals may use arbitrary real orthogonal maps. Triangle records in the extension test are mathematical inputs. No incidence sensor, physical phase, source authenticity, occurrence or actual preparation of these records is inferred.

**F14 and controls.** Local colors alone lose the compatibility of transports. A single face corner convention matters when testing a nonzero orientation. The independent replay changes all four conventions consistently. In the native fixture, beyond the inherited preparation and endpoint tests, the circuit reads the six supplied face bits and six transport bits per cube for a deterministic example. The first failing row is 4. Erasing transport loses the defect on twins 0 and 4. A second test uses 23 externally aggregated blocks of 20 cubes each and four control rows. The total detects the orientation choice, lost on twins 0 and 1 when only the face parity is supplied. The universal face-cancellation claim is proved separately. Native evaluation does not manipulate real matrices.

## Replay

With the [parent pinned history and toolchain](../README.md), run **bash verify.sh** here. Python 3.12, Chromium with Playwright, Lean 4.15 on PATH, LEAN36 pointing to Lean 4.36.0 and Rust build tools are required. [Replay](verify.sh) re-executes checkpoint 17's lower bound, the new proofs, generated files, native controls, browser exports, inverted judgments and parent source audit. [The parent runner](../replay.py) builds the published core stand-in, checks all nine inverted judgments one at a time and rebuilds 20 Lean imports. As in 17 it removes one unresolved unused StandardComplexity import from raw generated Lean before comparison and checking. The optional [color search](colors.py) used python-sat 1.9.dev28. Replay checks the supplied colors directly without a solver.

Open Lab.html offline. The edge matrix shows a local assignment only. The rotation control illustrates the exact per-square error threshold. The cube control removes individual equations and counts the resulting odd face multiplicities. The product tab enumerates all 6,142 ordered signatures. Rank selections filter the exact image, and each export gives both commutator matrices and the required sum.

[Print source](print.py) links to the verified scientific files at 6d96dfb94. Run **python3 -I print.py Notes.pdf** with Inkscape, Pandoc, XeLaTeX, Liberation and DejaVu fonts installed. PDF metadata may vary.
