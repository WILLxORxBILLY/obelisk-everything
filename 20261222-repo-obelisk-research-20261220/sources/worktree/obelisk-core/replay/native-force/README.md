# The original force switch with the native phase fold

[The original switch theorem](../../../inevitability/Inevitable.lean#L61) reduces signed 3-CNF to whether two exposed graph vertices are forced to have the same color. Every graph edge becomes a triple with a fresh private label. The three nonzero two-bit words are the colors. In a triple, the two coordinate sums are zero over the binary field exactly when the three colors are distinct.

At a cut, keep two partial parity sums across the incidence rows. The other side must contribute the same pair. At a join, XOR the sums, reject a nonzero closed row or a zero crossing row, and merge equal surviving pairs. Multiply counts for a pair of independent child completions and add the counts of different pairs. Retain actual assignments that span the affine hull in each entry. At the root, coordinate equality holds on that hull exactly when every admissible completion agrees. A retained assignment supplies a concrete witness when equality fails. [Original fold proof and algorithm](../../../obelisk-native/solver/README.md#L22) · [Native port](../../Sources/PhaseFold.swift)

The second native solver implements the [original graph propagation](../../../inevitability/switch.py#L51). A singleton color removes that color from all neighbors. A branch restricts the first unresolved vertex to one allowed color. The extra edge from the switch to the false reference asks for a separating completion. A witness is verified on every graph edge. [Native graph solver](../../Sources/ForceGraph.swift)

## Deterministic replay

From the workspace root:

```sh
./obelisk-core/obelisk run < obelisk-core/examples/force.json
```

| Signed formula | Phase completions | Switch forced false | Cut rank | Peak entries |
| --- | ---: | --- | ---: | ---: |
| Two clauses requiring $x$ | 4,224 | No | 6 | 525 |
| One clause requiring $x$ and one requiring $\neg x$ | 768 | Yes | 6 | 525 |

All phase completions are counted, including the false-switch fallback. In the first row both solvers give a separating witness that decodes to $x=\mathrm{true}$. In the second all 768 completions keep the switch false. The [golden result](force.result.json) records the receipt and both solvers' outputs. The standalone package uses the same request in its examples directory.

Both native paths matched direct Boolean evaluation on all 4,161 ordered formulas with up to two clauses over two variables, including repeated positions and signs. Each path found 4,157 satisfiable and 4 unsatisfiable formulas. Every separating coloring decoded to a satisfying assignment. The package suite separately compares the fold to exhaustive coloring on 970 covered incidence families of three to five labels.

## What the cost shows

The phase fold is exact, and the source proves a polynomial bound in input size for given trees of logarithmic cut rank. For the explicit fold format, the source also gives $K_{p,p}$ instances where every binary fold carries at least $3\cdot 2^{\lceil p/3\rceil}-3$ extendible signatures on some cut. The native port retains those signatures. Its default folds had peaks of 21, 123 and 231 entries for sides 2, 3 and 4. Side 5 reached the deterministic work limit. This limit is reported as an error.

Both procedures also have explicit obstructions on inputs to the force compiler itself.

- **Fold.** Take $m$ clauses $x_i\lor x_i\lor x_i$ on distinct variables. The compiler's tree contains a cut with the palette, switch and variable pairs on one side and all clause gadgets on the other. The false switch admits every assignment of the $m$ variables. For each $i$, the row for the edge from $x_i$ to the first clause triangle has just $x_i$ on the palette side. Its partial two-bit sum records the color of $x_i$. Thus all $2^m$ assignments give distinct extendible signatures on that cut. The default fold explicitly retains those signatures. The measured work reached the cap at four clauses.
- **Propagation.** Take $m$ clauses $x_i\lor\neg x_i\lor x_i$ followed by the two opposing clauses on a fresh, higher-numbered variable $y$. With the switch true, each assignment to the $x_i$ can be completed through its own clause gadget. The tail sees only the already fixed palette and switch from those gadgets. Its two signed variable ports for $y$ start with both Boolean colors. In each tail triangle at most one corner initially sees a singleton input, so singleton propagation leaves the tail unresolved until its variables are tried. The native order chooses the $m$ positive $x_i$ ports before $y$ and its private gadgets. Every prefix survives propagation and the true switch has no completion, so the search visits at least $2^m$ prefixes if its cap is lifted. The capped runs tried 829 branches at $m=0$ and 26,237 at $m=1$, and hit the work limit at $m=2$.

The propagation family also forces $2^m$ entries for the default fold, by inspecting the $x_i$ rows in the false-switch completions as above. Both packaged paths reached the work limit at $m=3$ on this same five-clause input. Thus choosing whichever of these two fixed procedures terminates first also has a superpolynomial worst case in the abstract recurrences with implementation limits removed.

These lower bounds concern the two implemented procedures. To prove $P=NP$, a uniform polynomial-time procedure must decide the force switch on all encoded formulas. To prove $P\ne NP$ via [asymptotic orthogonality](../../../minimum-recovery/asymptotic/README.md#L23), opposite-answer pairs must survive every finite panel of polynomially clocked tests.
