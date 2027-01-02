# When a hidden phase becomes visible

[Single-copy separability](DISTANCE.md) · [Exact pooled decision and asymptotics](POOL.md) · [Reachable values](visibility.json) · [Graph](graph.json)

The same sharp E/U orbit is invisible to invariant experiments on arbitrarily many **bare outputs**. On the encoded odd-register inputs, even a reference shared only across repetitions within each terminal changes what can be learned.

* A single encoded flat ray is at trace distance 7/12 from the fully separable set under invariant reads. The unrestricted value is 5/8. The projected stabilizer locus has exactly 1,080 complex lines.
* On any of those lines the unrestricted distance is half the Euclidean distance to an inscribed diamond. Its whole range disappears under any one-copy phase average.
* On the two sharp inputs, four aligned encoded preparations suffice for a nonzero acceptance gap. For three terminals the exact best gap is 3/256 under independent terminal phases and 27/512 under one common phase.
* For s phase groups and geometric mean group size G, write L=log₂(sG). A fixed nontrivial target gap between the sharp inputs needs (s/2)(L+log₂ L)+O(s) copies in the unrestricted pooled invariant-effect model. This is a copy bound, with no efficiency assertion for synthesizing a collective measurement.

## Native execution and replay

Run from this directory with the [historical interpreter and documented Space/receipt replacement](../../native/README.md), Python 3.12 and Lean 4.36.0.

```bash
set -eo pipefail
python3 -B check.py "$bin/obelisk-lang" | diff check.log -
lean -DwarningAsError=true Pool.lean | diff lean.log -
```

[SectorE.obl](SectorE.obl) and [SectorU.obl](SectorU.obl) produce the common h from 1 and 2 and derive its comparison from the two input rows. [check.py](check.py) reconstructs the signed products from that native table and the stated choice of ordered lift. The host intersects all stabilizers with the computed silent sector. [flat.py](flat.py) reconstructs a hyperbolic chart, enumerates every signed character and verifies the full and projected nearest mixtures on the six-coordinate flat witness.

For three terminals the eight independent orientation bits of four columns determine the third row by XOR. [Block.obl](Block.obl) obtains exact row balance by the second elementary symmetric bit with even parity, computed by other and change. The three-way condition is derived, the first positive answer is free and deleting any row or any one of the eight raw inputs breaks coverage. The 24 surviving labels from the interpreter are checked against the independent combinatorial count. The first surviving pattern in the sign-column enumeration gives the partial records for [Path1](Path1.obl), [Path2](Path2.obl), [Path3](Path3.obl) and [Path4](Path4.obl). A fibre label is the sorted index of the actual row sums. The last test has a collision for exact weight, while weight modulo four stays forced throughout. All 29 judgments run twice and their full inversions run twice. The constant one for parity complementation in Block is explicitly installed. These tests concern classical labels and the collision law. They do not synthesize source amplitudes or the coherent measurement.

[visibility.json](visibility.json) contains the exact unrestricted pooled gaps at Δ=π/4 for three terminals. Sum the entries of each radicals map as value times square root of key, then divide by denominator. Columns are sorted as multisets with multiplicities restored and paths are accumulated by actual row sums. The four-copy entries are also independently enumerated in original order. A separate column convolution checks the four-copy formula at n=3,5,7.

[Pool.lean](Pool.lean) proves the residual divisibility implication for arbitrary odd n, the third and fourth horizons, the native four-input balance formula, the exact 24 of 256 count and scalar projection identities. The symmetry reduction, separable distances, Fourier moment bound and asymptotic threshold are written arguments. Axiom reports are [here](lean.log).
