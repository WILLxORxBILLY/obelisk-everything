# 17 · The hidden cost of a return

[21-page report](Notes.pdf) · [Print source](print.py) · [General theorem](Growth.md) · [Dimension ten](Ten.md) · [Interactive 3D atlas](atlas.html) · [Reading guide and shared grants](Reading.md) · [Proof map](map.svg) · [Source heads](upstream.txt) · [Checkpoint 16](https://github.com/WILLxORxBILLY/obelisk-everything/blob/cda60b132202680df2edde664393a4697a9e9c36/new/paper-frontier/16/README.md#L1-L7)

**The last independent sign costs $\Theta(d^2)$ in the worst case, and $B(10)=75$.** The price is per relation in a spanning family, with independent actors, total normalized calls, arbitrary guard and full live-grade return. The sharp leading constant remains open.

![Exact call history of path filling](traffic.svg)

| Result | Mechanism | Evidence |
|---|---|---|
| Growth in arbitrary dimension | Six-root core or token graph, then a path that must fill | [Proof](Growth.md) · [Small base](base.py) · [Growing examples](tail.json) · [Generator](tail.py) · [Scaling](scaling.svg) |
| Exact maximum in dimension ten | Universal seed span, residual audit, two odd-girth tests | [Proof](Ten.md) · [Census](span.cpp) · [Exceptions](residual.cpp) · [Parity search](frame.cpp) · [Recovery](recover.cpp) · [Plot](frontier.svg) |
| Two extremizers | Nine independent actors, radical rank one | [Words](winners.txt) · [Reconstruction](data.py) · [Data](data.json) · [A](sectionA.svg) · [B](sectionB.svg) |
| Observable sign on an allowed panel | Nine guards, 120 negatives across 255 live rows in each case | [Probe histories](probes.svg) · [Lean](Law.lean) · [Native](Witness.obl) · [Certificate](Witness.cert.lean) · [Native results](native.json) |
| Spatial sections | A maximal run of ones per solid | [STEP A](A.step) · [STEP B](B.step) · [CAD source](cad.py) · [Renderer](scene.js) · [Layout](index.in) · [Bundle](bundle.py) · [Browser checks](browser.py) |

Download the HTML and open locally for the complete interactive view. Choose graph A or B, isolate a matrix row, orbit the extrusion and scrub the prefixes. Switch to an off-orbit guard to see the hidden residual. The third panel replays constructed words for dimensions 8 to 72. Export PNG views or exact CSV records. The geometry is a drawing of the computation. No authenticated execution or physical reference follows.

## Reproduction

Use the full checkout with pinned objects. Follow [shared toolchain instructions](../README.md#reproduction-and-proof-scope) for the inherited Rust build, comparison stand-in, 20 Lean imports and restricted certification. Use Python with NetworkX 3.7, CadQuery 2.7, Playwright and a local Chromium executable. Install npm dependencies outside the checkout. For the census use GNU C++17, OpenMP and the pinned nauty source. Allow a 64-bit process about 16 GiB of RAM for the parity search and run it serially across cases. Use assertions throughout.

~~~bash
work=$(mktemp -d)
cp package*.json "$work/"
npm ci --prefix "$work"
export NODE_PATH="$work/node_modules"
export LEAN36=$(command -v lean)   # 4.36.0
(
  cd "$work"
  curl -fsSLO https://pallini.di.uniroma1.it/nauty2_8_9.tar.gz
  echo "c97ab42bf48796a86a598bce3e9269047ca2b32c14fc23e07208a244fe52c4ee  nauty2_8_9.tar.gz" | sha256sum -c -
  tar xf nauty2_8_9.tar.gz
  cd nauty2_8_9
  ./configure
  make geng
)
export GENG="$work/nauty2_8_9/geng"
./verify.sh
~~~

[Controls](verify.sh) with `--controls` run everything except [the full census and parity searches](exact.sh), which can also run independently. The latter rebuilds the graphs, reruns the residual certificates and reconstructs the actual letters. AVX-512 VBMI is used where supported. A scalar variant implements the same permutation. Timings will vary. The ambient proof uses the six-vertex lemma, and the computation through ten inherits the previously settled low-dimensional strata. See [the scope statement](Reading.md#evidence-and-boundaries) for the division between written, computational and formally checked results.

The next problems are the sharp asymptotic coefficient, exact intermediate costs for several independent residual directions, and the change in the price of a grant when only whole executable loops may cross the interface. No priority claim.

**Checked release.** Both replay stages passed separately. The searches reproduce both 38-layer logs and the two words. The control run checked 20 Lean imports, 43 restricted certificate statements, five judgments and all their separate inversions, 152 prefix sections and 17 interactive transport words. The [standalone log](law.log) and [certificate log](cert.log) record dependencies. For print use Inkscape, Pandoc and XeLaTeX with Liberation and DejaVu fonts, then run `python3 print.py Notes.pdf`. The links inside the PDF point to the proof commit. The [plate source](figures.py) generates the [six-root charts](core.svg), [cut](cut.svg), [repair](repair.svg), [seven squares](flat.svg), [chord action](chord.svg), probe, traffic and dependency diagrams.
