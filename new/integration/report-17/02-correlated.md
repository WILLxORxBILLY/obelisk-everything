# 02 · The correlated PairFold price

**Theorem 17.2.** On each complete fibre from [16 §02](../report-16/02-pairfold.md) with the common flagged failure contract of [16 §03](../report-16/03-service.md),
$$
 27{,}556\le D_Q\le D_C\le 27{,}560,\qquad D_C\ge27{,}558 .
$$
The binary packaging stays at 15. Neither integer minimum is settled.

Use the ten scheduled readings in order $012/01/012/01$, each batch preceded by the same committed advance. The unknown table has fixed initial margins and total lattice mass 21 or 24 as specified there. The three extra units in the second experiment are at $(5,5)$. Use the entire population of 25,532 tables, nondisturbing classical ports and integer readings on the $256Q$ scale. Absolute error strictly below $1/(512Q)$ permits the same calibration. The paid comparator issues a common failure symbol on a detected error. Any successful prefix admits this loss, any failure may be followed by arbitrary packets including more losses. No failure can be silently relabelled good. At the end give the entire initial table or reject on failure. No stage labels enter the register. In particular the following price does not include an adversary allowed to forge successful packets.

## From continuations to forced dimensions

Let $d_i$ count the successful span immediately after $i$ readings, including $d_0$ for the blank. One common genuine fold is an isometry on the whole live set, preserving its span dimension. The multiplicities of $d_0,\ldots,d_{10}$ in the live-space sum are $2,1,1,2,1,2,1,1,2,1,1$. The direct-sum argument is recalled and extended in [03](03-composition.md). No assumption of disjoint live layers in the actual optimal device is needed for the converse.

Index a vertex by an attained numeric prefix. Join two vertices when the very same remaining word can finish both. The two completed tables must differ, by the invertible ten-read matrix. Edges therefore enforce orthogonality, including on the supports of mixed states. Cliques can use different suffixes on different edges. The single-suffix baseline for $i=0,\dots,10$ is
$$
 (1,1,2,3,3,3,5,52,375,1191,25532).
$$
The [55 vertices](certificates/clique.json) at $i=7$ have all 1,485 edges. They give 55 in place of 52. The vertices are numbered from zero in first-visit order on the [physical enumeration](../report-16/certificates/mass.json.gz). The vertex numbering depends only on equality of actual prefixes. [form17.py](form17.py) recomputes the walk and checks the reference-subtracted representation.

After this replacement the weighted baseline is 27,553. To exclude small excess cost, choose one pure component of the common blank and follow it through every possible good history. Every sharp constraint still holds on these vectors by positivity. The original dimensions now serve as upper bounds, sufficient for the following implications.

* If $k-1$ mutually orthogonal lines are perpendicular to each of two lines in dimension at most $k$, those last two lines coincide. When $k=1$ merge the whole level.
* Coincidence and orthogonality travel in **both** directions under a common incoming number. Any intervening prescribed fold is also common. Pullback uses isometry and does not require an inverse command to be offered.
* Upon merging vertices take the union of forced neighbors. A loop or an edge between coincident lines contradicts normalization.

[projective.py](projective.py) implements just these rules. For each six-tuple $d_1,\dots,d_6$ up to excess three over $(1,2,3,3,3,5)$ with weights $(1,1,2,1,2,1)$, start over from the physical edges. There are 45 tuples. The search limit on propagation only weakens the test. [43 contradictions](certificates/orthogonal.json) leave just
$$
                (1,3,3,3,3,7),\qquad(2,3,3,3,3,6).
$$
Both have excess three, proving the quantum bound. These are necessary patterns at equality. Neither is a construction. In particular optimizing with the largest suffix fibre at each cut fails even after inserting the larger seven-read clique.

## Two classical exclusions

Choose a single point from the initial distribution. Sharpness again persists. For each surviving pattern introduce one point per prefix in the allowed palette. Require adjacent points to differ. For each level and each numeric input use a partial injection table between the two palettes. A transition between selected colors forces the corresponding table bit. At most one entry per row and per column is allowed. Conversely, filling unused edges by the level completion of Chapter 03 realizes every such colored diagram on these six levels. Fixing a largest single-suffix clique to the first colors loses no solution by independent renaming of the layer bases.

[finite.py](finite.py) regenerates the two Boolean systems. It checks [1,113](certificates/rup133337.json.gz) and [2,468](certificates/rup233336.json.gz) reverse unit propagation steps against respectively 82,930 and 70,627 clauses. Each added clause follows because assuming the negation of all its literals yields a contradiction by unit propagation using earlier clauses. Each derivation ends with the empty clause. No SAT solver is needed for verification. This already excludes 27,556 classically. A point coloring is not a necessary model of a reversible quantum state. The classical exclusions must not be added to the quantum converse.

**The seventh letter costs another point.** For a classical total at most 27,557, the first seven widths have weighted excess at most four over $(1,2,3,3,3,5,55)$, with the same multiplicities. Increase only the last palette to pad the excess to four. Discard vectors including $d_2=2,d_3=3$ by the [four-ray proof](../report-16/03-service.md). Of the 57 remaining vectors, 56 are dominated on the first six coordinates by at least one of the six impossible upper bounds
$$
 (1,2,4,5,4,7), (1,6,5,6,4,6), (1,4,3,5,4,7),
 (2,5,4,4,3,7), (4,3,4,5,4,5), (3,4,3,3,3,6).
$$
The last vector $(1,3,3,3,3,8,55)$ is impossible on just 685 vertices at level seven. Pin the 55-clique to distinct colors. Add the first 630 other vertices in decreasing order of conflict degree, breaking ties by the same enumeration. Use all induced conflicts, the incoming gates and the previous six layers. Any full solution would restrict to this one. For longer at-most-one constraints the checker introduces successive indicators forced true by any previous true literal, excluding another true literal. Their minimal assignment realizes every at-most-one list.

[exclude.py](exclude.py) checks the dominance sweep and seven further reverse unit propagation proofs. Glucose supplied the proofs. A separate MiniSat propagator checks each step without branching. A solution using fewer colors also satisfies the larger palette clauses after relabeling, since unused transition entries may remain blank. This is why domination suffices. The larger exclusions use the same classical-only assumption.

## An attaining device for the upper bound

Here are the actual fifteen layer sizes including folds.
$$
  1,1,1,3,3,3,3,3,3,9,57,375,375,1191,25532.
$$
The [first nine read maps](certificates/carrier.json.gz) give (local point, scaled gap, next local point) triples. Map the tenth capture to the unique table ID. A fold copies the local point into the next layer. For every layer compile its baseline into the map so a gate is indexed by an **actual raw reading**, without a time input. Collect all edges on the same raw symbol. They form disjoint open paths and isolated points. Return every path end to its beginning and fix unused points. Use identity on flagged loss. This gives 198 non-erasure permutations or their permutation matrices. The decoder accepts exactly the last layer. A failed opportunity burns a step and no edge gains more than one level. Every later packet remains safe through the deadline.

The search first used a small prefix coloring and then changed two-color components while testing the resulting conflicts one level later. At read eight it pinned the 375-member suffix clique and sought unused choices for other vertices. The [verification](construct.py) is independent of this search. It reconstructs every gate and checks all good paths, the last labels, every partial injection, closure of every path, and the level bound for arbitrary later junk. The certificate is an explicit program for both models. It reserves no private calibration flag.

The comparison with 64,086 for refusal of every invalid word remains exact. A word arriving without a loss marker outside the good language is excluded by the present promise. If it must be refused, completing one of two different live prefixes always separates them. This destroys the mergers used here. A forged valid word on a bypass requires a different physical observation under either test.
