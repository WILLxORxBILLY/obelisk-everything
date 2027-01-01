# 19 · The price of reversal

[11-page illustrated report](Notes.pdf) · [Proof](Theorem.md) · [3D atlas](atlas.html) · [STEP](Flow.step) · [Finite results and scope](Controls.md) · [Dependency map](map.svg) · [Source pins](upstream.txt) · [Previous checkpoint](../18/README.md)

**The last independent sign has leading price two.** In the independent normalized binary total-call model, for even dimension,

$$
2d^2-O(d^{9/5})\le B(d)\le2d^2+O(d).
$$

The lower proof covers arbitrary schedules of reversible linear head operations and path swaps subject to the full endpoint and cyclic dependency conditions. It eliminates the three-pass assumption. A moving family of linear tests tracks completed outputs while a quotient prevents counting the same exchange twice. The upper proof is inherited. The general arguments are written mathematics and carry no claim of literature priority.

![Prices on the path family](graph.svg)

## Evidence index

| Claim | Argument | Check |
|---|---|---|
| Indispensable trace | [Earlier lift](../18/Transport.md) | [Column constructor](../18/sweeps.py) |
| Reversible execution costs four thirds of causal reachability at leading order | [Moving flag](Theorem.md) · [Earlier ceiling](../18/Ceiling.md) | [Exact ledger](flux.py) · [Stress tests](attack.py) · [Log](attack.txt) |
| Finite cut bounds | [Scalar accounting](Law.lean) · [Axioms](law.log) | [Integer recurrence](scale.py) · [Prices](scale.json) |
| Four rotations distinguish eleven probes | [Search](rotate.py) · [All starts](rotations.json) | [Native input](Spin.obl) · [Results](native.json) · [Emitter](emit.py) |
| Three dimensions still missing on the full live set | [Evaluation space](Controls.md) | [Restricted certificate](Spin.cert.lean) · [Axioms](cert.log) for the panel only |

## Explore

Open the downloaded HTML locally. The initial instance is the dimension-sixteen controller at cyclic start 31. Rotate the wires, choose a trajectory, jump to the next payment or change of tests, select a resident and inspect the signed decoder. The chart shows all integer bounds for powers of two from 32 through 1,048,576. The CSV exports event times, actor, charge type, active batch, suffix pivots, resident entries, inversion changes and totals. Negative entry identifiers in the CSV denote original wires. The [CAD generator](cad.py) uses two drawing millimetres per call and nine between slots. The sweep has nine solids and no claim of physical realization.

[WebGL scene](scene.js) · [Interface](index.in) · [Build](bundle.py) · [Vector guides](plates.py) · [Browser tests](browser.py) · [Payments](history.svg) · [Resident](life.svg) · [Decoder](codes.svg)

## Full replay

Use the pinned checkout with the referenced objects, [inherited build dependencies](../README.md#reproduction-and-proof-scope), Lean 4.36.0, CadQuery 2.7, Playwright, Chromium and the locked JavaScript packages. The archive alone lacks the repository object history required by the audit and native build.

~~~bash
cd new/paper-frontier/19
work=$(mktemp -d)
cp package*.json "$work/"
npm ci --prefix "$work"
export NODE_PATH="$work/node_modules"
export LEAN36=$(command -v lean)
./verify.sh
~~~

[Replay](verify.sh) checks the source links, compiled certificates, exact calculations, negative controls, geometry and interactive outputs. [Native replay](native.py) invokes the pinned Rust build and inherited comparison stand-in. The Lean certificate omits the inherited unused unavailable StandardComplexity import. The conditional scalar proof does not formalize the geometric counting argument. Exact finite execution does not authenticate a source or grant observations.

Rebuild the [illustrated edition](print.py) with `python3 print.py Notes.pdf` using Inkscape, Pandoc, XeLaTeX, Liberation and DejaVu. The report links pin the proof commit. The recorded replay passed the mathematical tests, 165 view checks, four decoder deletions, both exports, the mobile width check, CAD reimport and native certificate comparison.

The sharp second term, exact dimension-twelve maximum and minimum cost of completing the rotation family remain open here.
