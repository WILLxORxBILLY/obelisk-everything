# 16 · When a sign survives

[22-page report](Notes.pdf) · [Print source](print.py) · [Interactive atlas](atlas.html) · [21-second film](Nine.mp4) · [STEP solid model](K9.step) · [GLB model](K9.glb) · [Reading guide](Reading.md) · [Proof map](map.svg) · [Replay](verify.sh) · [Pins](upstream.txt) · [Previous checkpoint](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9699806743afab2e52129fb721326f679bd5908f/new/paper-frontier/15/README.md#L1-L7)

**The uniform-minus problem is closed at every star size and layer in the total-call model.** The last independent relation is a separate problem. The universal maxima are 12, 28 and 55 in binary dimensions 4, 6 and 8. The general upper bound is polynomial, with the sharp law beyond eight still open.

![Nine time trajectories and the complete crossing graph](rails.png)

## What to inspect

| Question | Proof | Evidence |
|---|---|---|
| When can all inputs turn negative? | [Uniform law](Star.md) · [Copy construction](patch.svg) | [Generator](stars.py) · [Exact examples through 102](stars.json) · [Scaling](uniform.svg) |
| Where does the last direction come from? | [Trace and census](Frontier.md) · [Plate](ranks.svg) | [Independent traversal](full.cpp) · [21 generators](full.txt) · [Signed panel](sign.svg) |
| How many comparisons need to be made? | [Optimal panels and closed setup](Panel.md) | [Enumeration](panels.py) · [288 panels and costs](panels.json) |
| How far does the theorem go? | [Universal bound](Frontier.md) · [Sharp values](maxima.svg) | [Small search](scan.py) · [Results](scan8.json) · [Full census](frontier.json) |

The [peer bound](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b0b2b623560c2a2326a65e9d330fbd200e5b3f8f/new/joint-acquisition-frontier/GUARDED-WORD-TIGHT-BOUND-20270101.md#L3-L29) treats worst terminal compilation and supplies the five-label benchmark. The exact tours, trace obstruction, setup law and finite universal maxima are derivations in this checkpoint. Prior ingredients include the joint subset reduction, binary elimination, stabilizer methods and the transvection results cited in [Frontier](Frontier.md). No publication-priority assertion.

**Three different verification layers.** The general proofs are written. [Lean](Law.lean) checks finite tour certificates, a moving-frame obstruction, the seven panel values and the residual on all 128 initial guard vectors. The [native file](Witness.obl) evaluates the original E benchmark and a shorter failing control, then uses a separate four-slot signed chart for the long word. [Emitter](emit.py) · [results](native.json) · [restricted certificate](Witness.cert.lean) · [axiom logs](law.log) and [certificate log](cert.log). The host supplies the measured or modeled masks and specializes hits. Neither signed execution nor the spatial drawing establishes physical source identity, scheduling, retention or a read permission.

## Source and replay

Use a checkout with all pinned Git objects. The portable archive omits the Git objects and toolchains. Follow the [shared prerequisites](../README.md#reproduction-and-proof-scope) for the inherited Rust build and Lean. Set LEAN36 to the absolute Lean 4.36.0 executable. The [pinned build](../replay.py) retains the comparison stand-in and removes only the unused unavailable StandardComplexity import. Run from this directory with assertions enabled. Install JS dependencies in a temporary directory outside the audit tree.

~~~bash
work=$(mktemp -d)
cp package.json package-lock.json "$work"
npm ci --prefix "$work"
export NODE_PATH="$work/node_modules"
bash verify.sh
python3 -I print.py "$work/Notes.pdf"
python3 -I film.py "$work/Nine.mp4"
~~~

Replayed with CPython 3.12.14, NetworkX 3.7, pynauty 2.8.8.1, CadQuery 2.7.0, Playwright 1.62.0, Chromium 156, Cargo 1.88.0 and C++17. CadQuery and Playwright must be importable under isolated Python. Use Pandoc, Inkscape, XeLaTeX, Liberation fonts and DejaVu Sans Mono for the PDF. FFmpeg with H.264 support generates the optional film. Metadata timestamps and GPU rasterization may vary.

[Graph coverage](graphs.py) → [polynomial span](span.py) → [dual choice](dual.py) → [matrix search](meet.cpp) → [certificate assembly](frontier.py) → [independent controls](checks.py). The matrix program reports first terminal-radius collisions. Their actual lengths are upper witnesses. Lower bounds use the half-depth argument, parity and a second traversal for the seven-actor maximum. No claim requires treating all first terminal-layer collisions as shortest.

[Geometry](cad.py) · [Three.js scene](scene.js) · [Layout](index.in) · [Bundle](bundle.py) · [Vector drawings](figures.py) · [Browser tests](plates.py) · [Film renderer](film.py). The atlas contains all data and graphics code locally. Download and open the HTML in a WebGL-capable browser. The distributed GLB uses the time-compressed view. The STEP file is the dimensional reference. The earlier [basis price plate](bill.svg) refers to fresh words on branching trees.

## Open tests

1. Find the sharp law for arbitrary dimensions above eight. In particular decide how the cost of a residual on several radical directions grows with the size of the graph.
2. Classify when the transported odd-cycle span and blind starts exhaust the trace-zero part without a per-graph certificate.
3. Price a protected implementation when repeated uses of the same unknown loop, reversible setup or a final signed read cannot be granted. The closed path is an algebraic conditional.

**Verification record.** The full command exited zero. It reproduced the dimension census and 1,451,520-map independent traversal, the 288 panels, 20 Lean imports, 79 restricted certificate statements, four standalone Lean results, all five native judgments and their separate inversions. No sorryAx or error was found. The reimported STEP compound has nine valid solids. Browser replay exercised 17 spatial presets, 56 prefixes and 288 panels, compared SVG and GLB downloads, and opened the previous atlas at narrow width. The movie has 504 frames at 24 fps. The finite census and geometric collision arguments are outside Lean.
