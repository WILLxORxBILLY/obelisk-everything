# 22 · The price of a missing turn

**Review Symmetry and Entropy Papers**, [routing §1.10](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1aa2273bc7935746ea3e607b9fda0ea186966dda/new/joint-acquisition-frontier/FULL-RESEARCH-ROUTING-20270102-0204.md#L36), branch `research/frontier-symmetry-permanent-a7402301`, from [21](../21/README.md) at 1f2e2ac50. [Heads](upstream.txt).

[Reading edition](Notes.pdf) · [Interactive atlas](atlas.html) · [3D CAD](Stock.step) · [Cross-session handoff](Handoff.md) · [Replay](verify.sh)

![Positive product dependencies](stock.png)

* [Unrestricted dimension twelve](Splice.md). **149 ≤ Sparse A ≤ 169**, hence **B(12) ≥ 149**. The four-column optimum costs 43 additional silent calls to complete. [Full lifts](corr.cpp) · [Log](corr.txt) · [Six-letter exclusion](twins.cpp) · [Seven-letter countercontrol](local.cpp) · [Bounded schedule proof](perfect.cpp) · [Results](perfect.txt).
* [How much stability is needed?](Echo.md) Two stable uses give one certain bit under the off-sheet preparation promise. Arbitrarily refreshed calibration can erase it forever. [Native](echo/Echo.obl) · [Lean](Echo.lean) · [Drift plate](echo.svg).
* [Seven and only seven](Stock.md). Rigidity, exact signed synthesis, linear-work logarithmic-depth preparation on the hard family. Sparse A needs exactly five layers at seven turns.
* [Observability and paid frames](Access.md). The full coherent live sign space costs two. On the full extension deterministic unitary implementation below half diamond error 1/√2 retains the quadratic obstruction. Closing the six contextual visits costs 14, 10, 8 or 6 rotations with zero through three preparations.
* [Lean](Seven.lean) · [Axioms](seven.log) · [Native](Spin.obl) · [Judgments](native.json) · [Certificate](Spin.cert.lean) · [Axioms](cert.log).

## Attribution and limits

The seven-factor **existence** construction belongs to the inherited [growth proof](../17/Growth.md) and is also explicit in Gargiulo, Herringer and Zeier [arXiv:2606.09773v1, pp. 158–159, Table XVII and (308)–(309)](https://arxiv.org/abs/2606.09773v1). Their Definition 27, Lemmas 28–30 and (75)–(78) treat pathological transvections and the Clifford extension. See also [Pllaha, Volanto and Tirkkonen, Theorems 1–2](https://arxiv.org/abs/2102.11380v1) on symplectic factorization, [Sjöstrand, Theorems 1.1–1.3](https://arxiv.org/abs/2312.03933v1) on transvection orbits and [Dehaene and De Moor, Theorems 1–2](https://arxiv.org/abs/quant-ph/0304125) on binary Clifford phase calculus. The prior-art check used selected proof passages. No publication priority claim. Here the center itself is forbidden as a paid direction, we classify **all** shortest factorizations, charge fanout-enabled preparation separately, and price the signed experiment. The fixed-roster and stocked metrics cannot be substituted for one another.

## Replay boundary

Python 3.11, Lean 4.36.0 and the [inherited pinned compiler build](../replay.py). Run `lean -DwarningAsError=true Seven.lean`, `python3 -I native.py` with LEAN36 set, then the matching Python sources stock, short, signs, prepare and tour. Compare stdout against stock.json, short.txt, signs.json, scale.json and tour.json. The compiler replay checks all 36 single-verdict mutations and 76 certificate statements under the inherited unused-import restriction and build stand-in described in [21](../21/README.md#formal-and-executable-boundary). Lean covers the moment and rank-two exclusions, integer budget implication and cocycle calculations. The dimension reduction, quantum distances, large searches and induction on preparation are written or computational proofs outside Lean.

## Experiment files

[3D atlas](atlas.html) · [Dependency plate](map.svg) · [CAD](Stock.step) · [STEP audit](cad.txt) · [Dispatch](matrix.svg) · [Phase](strip.svg) · [Frames](grid.svg) · [Scaling](growth.svg). Download the HTML and open it locally. It includes Three.js with its license. WebGL is optional for the vector panels. Choose a dispatched mask to see each ancestor, change the preparation depth, omit a turn, and compare all 2,048 input guards. The STEP model uses the same coordinates and cubic control points as the scene. Intersecting solids represent incidence, with arbitrary display units. This diagram is not a manufactured device.

[Instance.lean](Instance.lean) checks the actual DAG, 11 basis columns and every deletion by kernel reduction. [Log](instance.log) · [Emitter](instance.py). [Splice.lean](Splice.lean) and [log](splice.log) cover the reversible midpoint lemma. [Control source](control.cpp) · [Output](control.txt).

The visual replay uses Node and npm, Chromium, Python Playwright and CadQuery 2.7. Run npm ci here, export NODE_PATH pointing at this node_modules, and set LEAN36 to the absolute Lean executable. Run [verify.sh](verify.sh) in the full git checkout. LARGE=0 omits the expensive enumerations. The standalone [print script](print.py) takes the output PDF path and uses Pandoc, Inkscape, XeLaTeX, Liberation and DejaVu fonts. Vector data and certificate text are deterministic. Browser-rendered images, STEP and PDF containers can vary by driver or timestamp.

## Readout, costs and handoff

[Echo](Echo.md) isolates one stable hidden sign from refreshed uncertainty. [Two-use native trial](echo/Echo.obl) has 11 inverted controls and [22 certificate statements](echo/cert.log). [Lean](Echo.lean) checks the off-sheet signed dynamics and mixture arithmetic. The exact channel bounds assume the specified quantum access model. There was no physical execution.

[Splicing plate](joins.svg) and [completed budgets](corr.txt) show the exact restricted price 169 even through a 129-call remainder. Radius 66 was built, then enumeration stopped after the completed 129 join. Use a 64-bit C++17 host with GNU 128-bit integers and about 14 GiB available for the serial large replay. No inference from an unfinished layer. The remaining unrestricted problem is 149 through 167 in steps of two and the separate problem of denser rosters. The near-linear deficit of Checkpoint 21 is unchanged.
