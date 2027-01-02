# 221 · All 2,464 extreme word-tested packets on D have a full sixteen-translate obstruction

[Flat reduction 216](../flat/README.md) · [Adjustment 215](../../demi31/fiber/README.md) · [Actual encoder](../../matrix30/graph/Encoder.obl) · [Exact vertices](vertices.txt) · [Profile table](profiles.tsv) · [Envelope](envelope.csv) · [Interactive plates](../atlas/Population.html)

## 1. An exact finite face of the unrestricted test

Use a common Clifford star, the ten signed axes W with vector lengths $\sqrt2$, and D indexed by the even XOR group G of five-bit strings with vectors of entries $\pm1/\sqrt2$. Orient signs consistently. In the notation of [216](../flat/README.md) the price between a word and a D site is
$$
 .21+[(1\pm1)^2-1.5]_+=.21+2.5\,[\text{sign agrees}].
$$
This uses the two equal two-dimensional product blocks in modulus, including their real-root branch. Thus on D the ten flat constraints say exactly that each coordinate's one probability belongs to $[73/250,177/250]$. In the unrestricted simplex any decomposition of a law supported on D must itself stay on D almost surely by positivity. This makes these true vertices of the fixed-W problem, with its **same flat W adjustment**. Their D adjustments need not agree. The two reductions in 215 and 216 preserve the answer to the existence question, not these particular coordinates.

There are exactly **480, 800, 720, 464** vertices of sizes **3, 4, 5, 6** respectively and no other sizes. For each vertex q, the sixteen translates $q_g(i)=q(i\oplus g)$ are linearly independent. Every shorter sublist has strictly positive minimum excess. All sixteen attain zero uniquely with uniform probabilities. This sharp obstruction is within each prescribed orbit. It neither forbids shorter representations using different orbits nor states that sixteen arbitrary packets suffice for the unrestricted sign.

To reproduce the classification use [check.py](check.py) and [orbit.py](orbit.py), the latter copied from [209](../../demi31/radial/orbit.py). On a support of size k, the all-ones row and the tight bit rows must have rank k, by taking a two-sided perturbation otherwise. Conversely rank k and feasibility suffice, since tight constraints persist on both sides of any convex decomposition. There are at most five tight rows. Translate a site to zero and take all sets containing zero modulo bit permutations and rerooting at any chosen site. This gives 1, 2, 3, 8, 11, 18 representatives for sizes one to six. Each possible choice of $k-1$ rows and either endpoint is solved over rationals, discarding singular systems, zero or negative masses and infeasible points. The 2,237 small systems use at most six unknowns each. Undo all permutations and translations and deduplicate. The resulting probabilities are recorded in units of $1/3000$. The output has eleven sorted weight profiles and twelve joint profiles when absolute characters are included. The least absolute nonconstant character mean is $372/3000$ over this entire enumeration. All assertions are exact, including the full list of means in [profiles.tsv](profiles.tsv) up to signs and sorting.

## 2. The full interaction test and its best proper-face gap

For columns $P_{ig}=q(i\oplus g)$ the actual iid excess on translate probabilities b is
$$
 b^THb=10\|Pb-\mathbf1/16\|^2,\qquad
 H=10P^TP-\tfrac58 J .
$$
This follows from the D table in 216. The characters $\chi_m(i)=(-1)^{\operatorname{popcount}(m\mathbin{\&}i)}$ for masks 0 through 15 give an orthogonal basis, since the lower four bits parametrize G. Their P eigenvalues are $f_m=\sum_i q(i)\chi_m(i)$. As $f_0=1$ and all the others are nonzero, H has exactly one zero mode and eigenvalues $10 f_m^2$ on the centered space. The full uniform translate mixture reconstructs D.

Write $H^+$ for the inverse on that space, extended by zero. All its diagonal entries are
$$
 d=\frac1{160}\sum_{m=1}^{15} f_m^{-2}.
$$
If $b_j=0$, apply Cauchy on the centered space to $b-\mathbf1/16$ and $H^+e_j$ in the H inner product. This gives $b^THb\ge1/(256d)$. The weights
$$
 b_i=\frac{1-H^+_{ij}/d}{16}
$$
attain the bound. They sum to one and are strictly positive for $i\ne j$ because $e_i-e_j$ has positive $H^+$ square. Thus over all the listed orbits and all their proper faces the **sharp minimum excess** is
$$
 \frac{3392074374}{1633665371875}.
$$
It occurs for the 80 vertices with weights $(219,219,219,219,657,1467)/3000$. Even subtracting a constant smaller than this from every entry of H would pass every proper face and fail on the full list. That last perturbation is an abstract test of restricted checks. It is not the supplied price.

## 3. All support sizes of the three-site example

Take $(0,3,29)$ with numerator weights $(104,73,73)$ over 250. Each sign occurs with sufficient probability, and the singleton rows for 3 and 29 give independent tight bounds. Its P eigenvalues are $1,104/250,-42/250$ with multiplicities 4, 8, 4. The Gram matrix $P^TP$ splits into four cosets of $\{0,3,29,30\}$. The diagonal and the entries at differences 3 or 29, and 30, respectively, are
$$
 a=(104^2+2\cdot73^2)/250^2,\quad h=2\cdot104\cdot73/250^2,\quad c=2\cdot73^2/250^2 .
$$
Each row of H has twelve strictly negative off-diagonal entries, yet the whole matrix is PSD. For a principal Gram block B call $\mathbf1^TB^{-1}\mathbf1$ its capacity. The maximizing capacities for zero through four allowed positions in one coset are
$$
 0,\quad 1/a,\quad 2/(a+c),\quad 2x+y,\quad 4 ,
\qquad
 x=\frac{a-h}{a(a+c)-2h^2},\quad y=\frac{a+c-2h}{a(a+c)-2h^2}.
$$
Indeed $0<c<h<a$, the best pair uses difference 30, and every triple has the same weighted graph. The triple solution has two entries x, one y, both positive. The full block has row sum one. On any sublist the minimizing probabilities are proportional to the concatenated inverse times ones, by completing a positive definite square. Therefore add capacities across the cosets, maximize the sum for the selected count, and add $.315$ to ten divided by that sum. [check.py](check.py) uses a four-stage recursion. The independent [atlas calculation](../atlas/build.py) inverts all local faces and tests all 65,535 nonempty sublists. The resulting [sixteen minima](envelope.csv) match exactly. The fifteen-packet gap here is $372645/113851196$.

## 4. What is acquired and reused

With uniform independent translate indices and independent site draws conditional on those indices the price is $.94$. Retaining one translate index across slots and drawing the sites independently given it gives $.315+10\|q\|^2$, strictly higher, equal to $93771/25000$ in the example. The marginal law is D in both experiments. For the three-site packet the uniform translate costs four bits of index entropy per fresh choice. Conditional site entropy is $-\sum_i q_i\log_2 q_i$. Two fresh translates use eight bits of index entropy, one shared translate uses four. Entropy does not specify a preparation, the number of turns, or an execution clock.

[Orbit.obl](Orbit.obl) reuses the 112 original production statements, derives live indicators by other and change, and tests all sixteen translated memberships. [native.py](native.py) checks the original dictionary, the complete output rows, both cover directions, force and non-force, and individual judgment reversals. These sixteen bits separate the sixteen live labels with three memberships each. They leave two distinct histories per label. No fifth bit, physical iid source, or matrix measurement is recovered by the membership computation. Weights, Clifford embedding and the action are supplied. [Orbit.lean](Orbit.lean) checks the scalar threshold, facet step and centered cost implication. Walsh diagonalization, positivity and the finite enumeration have the written and rational checks above.
