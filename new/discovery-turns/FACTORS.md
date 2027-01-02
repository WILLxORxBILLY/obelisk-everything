# Two independent choices at one common center

[Seed-free construction and pricing](factors.py) · [Center profiles](data/profiles.json) · [Six minimizers with native routes](data/minima.json) · [Cross-check](cross.py)

**Classification.** Every optimal fixed panel, uniquely, consists of

* a singular point c serving as center, itself left unread,
* both lifts of 15 points in the perpendicular quotient at c, chosen to give a basis on every maximal singular plane,
* the other eight points of a nine-point ovoid containing c.

The last two choices are independent for fixed c. This makes the entire additive cost optimization separable, including for other location prices on this bank.

## Why the construction works

An ovoid here is a set of nine singular points with pairwise positive comparison. A support can contain at most one. Counting 30 supports per point gives all 270 supports exactly once. The eight noncentral points are exterior to the perpendicular of c.

On a support through c, the three selected quotient points give six lifts. They span the support since a lift pair supplies c by other, and the images form a basis. On a support avoiding c, the perpendicular section projects isomorphically to a maximal singular plane in the quotient. Exactly one of each of its three selected lift pairs belongs to the section. They span the section. The unique ovoid hit is exterior and supplies the fourth independent point. Hence both types of support force the required signs. In particular every combination works.

## Why nothing else works

The [census](CENSUS.md) and the [second extension check](SECOND.md) give a doubled pencil and eight exterior hits for every successful panel. These properties survive the isometries used during normalization. Here is a direct way to recover the form of the panel from those properties.

Across 30 supports through c there are 180 hits. Each of the 30 non-exterior readings occurs six times, except that c would occur 30 times. Thus c is absent. On a support G through c, consider its eight hyperplanes avoiding c. Each extends to a tight support avoiding c, so it contains at most three hits or the exterior direction would be lost. Each of G's six selected points occurs in four such hyperplanes. The average is three, hence every hyperplane has exactly three.

Identify a hyperplane avoiding c with a section of the quotient of G by c. Its eight possible sections differ by all binary linear functionals on three variables. For each nonzero quotient point the difference in the two lift indicators contributes its own distinct, nonconstant sign character to the hit count as the section varies. Orthogonality forces all these differences to vanish. Thus hits come in pairs, and the three quotient points must be a basis. Each tight support now has exactly one exterior hit. No two exterior hits can compare zero, because then their span extends to a common singular support. Adding c gives the ovoid. The center is unique since its pencil is exactly the set with six hits and their common nonzero intersection consists of c alone.

## How to optimize without a seed panel

Rebuild the comparison, charge, local readers and eight native turns from the ten case masks. Compute shortest paths from all local readers by breadth-first search. For each grade v, its distance label d satisfies d(local)=0 and d(turn(a,v)) ≤ d(v)+1 for all eight actors. This certifies a lower bound along every route by induction. Stored paths certify attainability. The reference sign is transported with the signed word rule. A repeated or padded route cannot reduce the sum.

Generate all nine-cliques by intersection of positive comparison neighborhoods. This gives 960 ovoids and 64 choices through each center. On one perpendicular quotient enumerate planes from commuting triples, and choose one spanning triple per plane by joining the local possibilities. This gives 672 choices. Transport them by native turn permutations to each of 135 centers. The code receives neither a witness nor the desired cost. Distinct choices cannot collide by the uniqueness above. Thus there are 135 × 672 × 64 = 5,806,080 panels.

Only **99,360 component prices** are required, against 5,806,080 panel prices. This compares counts of evaluations. Each component is shorter than a full panel. [Measured construction](ledger/factors.json) also computes both full histograms by convolution. [Cross-check](cross.py) compares every bin with direct orbit traversal.

At each center add the cheapest pair choice to the cheapest exterior choice. The independent global minima of 46 and 5 would give 51, but occur at different centers. The actual minimum is **47 + 8 = 55**, only at grades 6 and 33. Each allows three cheapest pair choices and one cheapest exterior choice. All six lists use only depth ≤ 3. There are 42,480 assignments of shortest reader-and-actor paths across them, with the order of locations fixed and without counting extra sign conventions. Four more panels cost 56 according to the [histogram](data/hist.json). This statement concerns separate shortest pullbacks. Sharing an evolving atlas across readings would change the objective.
