# 20 · The price of closure

[16-page illustrated report](Notes.pdf) · [Interactive 3D atlas](atlas.html) · [111-call STEP](Word.step) · [Source pins](upstream.txt) · [Previous checkpoint](../19/README.md)

**The coefficient two survives.** The lower bound improves to $2d^2-O(d^{3/2})$ in the independent normalized total-call model. At dimension twelve, 111 calls implement the path trace. A separate sparse census gives a 169-call cap for connected eleven-actor graphs with up to fifteen edges fitting that dimension. Both the precise second-order term and the unrestricted maximum at twelve remain open.

![Seven leaves and matched transports](arch.svg)

## Research and evidence

| Question | Proof | Reproduction |
|---|---|---|
| Can a flag payment be counted twice? | [Hostile audit and new theorem](Windows.md) | [Pivot ledger](flux.py) · [Tests](attack.py) · [291 schedules](attack.txt) |
| How fast does the bound close? | [Short-window inequality](Windows.md#short-windows-force-travel) | [Integer computation](scale.py) · [Data](scale.json) · [Plate](graph.svg) |
| How much can paths share? | [Tree theorem](Twelve.md) | [Centroid solver](tree.cpp) · [Seven optima](trees.txt) · [Independent parse](certificate.py) · [Data](certificate.json) |
| Which finite cases are covered? | [Sparse census](Twelve.md#the-sparse-upper-certificate) | [Seeds](seeds.txt) · [Thresholds](hist20) · [Paired recovery](top.txt) · [Replay](census.sh) |
| What does a reading recover? | [Rotation closure](Rotations.md) | [Panel](rotations.json) · [Completion](completion.json) · [Rewrite](rewrite.txt) |

## Formal scope

[Flag.lean](Flag.lean) uses Boolean linear tests on arbitrary index types. It proves the inverse calculation, exchange of rank increments, separation of a quotient payment from the common row, telescoping quotient loss and rank stability for lists agreeing on a common hyperplane. Freshness is defined by a separating input. The identification of this height with row rank follows in finite dimension by extending a basis or linear elimination. [Crowd.lean](Crowd.lean) checks the integer variance inequality, aggregation and a recurrence step. [Law.lean](Law.lean) checks the 111-call unit columns, four offsets, eleven codes and returns by kernel evaluation. [Flag axioms](flag.log) · [Window axioms](crowd.log) · [Decoder axioms](law.log).

The continuous argument, residence-to-payment assignment, inversion-length estimate, asymptotic sum, orbit theorem, census and tree optimization remain outside Lean. No claim of publication priority or full formalization is made.

[Native source](Spin.obl) · [Emitter](emit.py) · [Verdicts](native.json) · [Restricted certificate](Spin.cert.lean) · [Axioms](cert.log). The native run checked 19 judgments and their separate inversions, 20 imports and 76 certificate statements. Host code selects cyclic starts and specializes hit paths. The pinned comparison stand-in and inherited removal of the unavailable unused StandardComplexity import are retained. This is an algebraic service with no source authentication or physical availability grant.

## Explore and replay

Open the local HTML. Choose a graph and a leaf, then toggle factors to break the exact tensor sum. The orbiting wire plot shows physical swap trajectories of the formal registers. The second instance matches the five-solid CAD file. The final instance shows overlapping short windows for 17 tokens at start 659. A blue bar measures available swaps and green shows the required minimum. The scale view compares integer lower bounds with the path witness. The four start controls remove readings to reveal collisions. Drawing dimensions carry no metric assumption about Obelisk.

[Three.js scene](scene.js) · [Page](index.in) · [Bundle](bundle.py) · [CAD](cad.py) · [Plates](plates.py) · [Browser tests](browser.py). The browser run covered 169 views, all seven tree deletions and restorations on their respective examples, four decoder deletions, both exports and mobile width. The STEP file reopened as five valid solids.

Start with a full checkout including the pinned history, [native dependencies](../README.md#reproduction-and-proof-scope), [nauty 2.8.9 geng](../17/README.md), a C++17 compiler, Python with NetworkX and CadQuery 2.7, Lean 4.36.0, Node, Playwright and Chromium. The standalone archive does not supply Git objects. From this directory run the following with GENG pointing to the compiled geng.

~~~bash
work=$(mktemp -d)
cp package*.json "$work/"
npm ci --prefix "$work"
export NODE_PATH="$work/node_modules"
export LEAN36=$(command -v lean)
./verify.sh
~~~

[Full replay](verify.sh) includes both the [native build](native.py) and [graph census](census.sh). They were also tested separately. Set CENSUS=0 for the other controls only. LONG=1 adds regeneration of the slower exploratory periodic search log. The standard run already checks every positive periodic word and both dimension-ten controls. The exploratory failures are never used as lower certificates.

## Open ledger

1. Determine the sign and size of the second-order term. The short-window variance estimate still permits a square-root loss.
2. Improve the dimension-twelve lower bound above 75 or certify a matching universal upper bound. The sparse result does not settle dense inputs, all actor counts or shortest unrestricted words.
3. Determine the minimum rotation-complete program with arbitrary signed-operation-preserving edits. Pair insertion is solved. The 157-call rewrite falsifies its unrestricted extension.

The [print source](print.py) builds the reading edition with `python3 print.py Notes.pdf` using Inkscape, Pandoc, XeLaTeX, Liberation and DejaVu fonts. The 65 links in the illustrated edition pin the source commits.
