# One frame on overlapping spaces

The [rigidity theorem](https://github.com/WILLxORxBILLY/obelisk-everything/blob/729095596ed18bb4ae225567925f6ae917db65e1/new/joint-acquisition-frontier/Reuse-rigidity.md#L7-L24) identifies a reusable calibrated product with its unique unordered orthonormal basis of atoms. Here is a completion criterion when the local products themselves are fixed on overlapping spaces. Requiring their outputs to agree as vectors is important. Agreement only on scalars with all three legs inside one chart is weaker.

Work over the binary field with a nondegenerate symmetric form g congruent to identity on V of dimension n. Each nonempty chart is a specified orthonormal list of local atoms. Its product on their span is coordinatewise AND. The sum in **each** chart is the same ambient characteristic vector u. We require an ambient orthonormal frame whose product restricts to each chart product. Hence the charts are unital subalgebras. We permit extension of the ambient space by a nondegenerate alternating summand, keeping every old vector. This adds an even number of dimensions and preserves u. One chart is required. No positive-bank restriction is imposed in this section.

Pool the atom columns, including repeats, into F. Put $G=F^t g F$, $r=\operatorname{rank}F$, $L=(\ker F)^\perp$ in the space of column labels. Form D from all binary vectors in L choosing **exactly one** atom per chart. Define
$$
 m_*=\min_{P\subseteq D:\ \sum_{d\in P}dd^t=G}
        \big\{|P|+2(r-\operatorname{rank}P)\big\}.
$$
Declare infinity for no parity solution or if D does not span L.

**Frame completion theorem.** A common product exists in the given V exactly when $m_*\le n$. If finite, the least extension costs $\max(0,m_*-n)$ dimensions. This is a finite constructive optimization. Solve the entrywise binary linear system for parity supports, enumerate its affine solutions and price each by ordinary binary rank. A spanning test together with consistency suffices for eventual feasibility.

**Lower bound.** In a global atom coordinate, distinct atoms in one chart have disjoint support because their product vanishes. Their sum u covers that coordinate. Thus its evaluation is in D. These coordinate rows span L since the change of basis is invertible. Their outer products sum to G. Retaining only odd multiplicities gives P. Every missing span dimension requires at least one new row type occurring a positive even number of times.

**Construction.** Add two copies of each of a basis extension drawn from D. This attains the stated price with exact kernel and Gram matrix. The number of rows has parity n by taking the norm of the sum in any chart. Pad to any larger dimension of the same parity using pairs. The map sending the atom columns to the new columns is a well-defined isometry on their span, with u sent to the all-ones vector.

Split off the first chart in source and target. Its complements are nondegenerate alternating spaces of the same dimension because u belongs to that chart. The isometry between the remaining projected spans extends even for degenerate spans. Split each span into hyperbolic pairs by symplectic elimination, then pair each remaining radical basis vector with a fresh dual vector orthogonal to the other radical vectors in the remaining nonsingular complement. Such a vector exists by independence and nondegeneracy. Remove each resulting plane and complete the unused complements by symplectic pairs. Mapping matched bases extends the isometry. Pull the coordinate frame back. Disjoint support within each chart proves vector agreement, including on all sums.

## Two charts and the price of overlap

Let H be the rectangular cross Gram matrix. Its ones form a bipartite graph with c connected components. Let $d=\dim(U_1\cap U_2)$. For any vector in the intersection write its unique expansion on either side. Label each vertex by the functional taking that vertex's coefficient on intersection vectors. An edge is allowed exactly when its endpoint functionals coincide. This follows by writing all linear relations between the two bases. Hence allowed edges form disjoint complete bipartite graphs on equal labels with possible isolated vertices.

If any one of H is forbidden or the allowed graph has a component count different from d, completion is impossible. Otherwise
$$
                    m_*=|\operatorname{supp}H|+2(c-d).
$$
Indeed H fixes every tuple parity. All its row and column sums are one modulo two by the common unit, so the same-side Gram matrices follow. Binary incidence columns have rank equal to the number of vertices minus the component count by a spanning forest. This proves both tests and the price. Doubling the new edges of a forest that connects each label class gives the construction.

For instance in rank five take $(7,8,16)$ and $(28,26,25)$ in low-bit-first mask notation. They span five dimensions together and share just the unit line. H is all ones. Nine global atoms are necessary and sufficient. The two local three-atom products require **four new dimensions** even though the original span already holds their input vectors.

## A minimal three-chart obstruction

Take the following three lists on the same rank-five space.
$$
 (7,8,16),\qquad (2,4,25),\qquad (21,22,28).
$$
Each is orthonormal with sum 31. Their combined span has rank five. In lexicographic order of the six ambient frames their simultaneous compatibility words, as masks, are $3,4,6,2,5,1$. Thus every pair extends, and even singles occur as exact success sets. Yet **no extension works in any dimension**. The allowed coordinate functionals on the old space, identified via dot product, are precisely $1,2,8,13,19,21$. None hits both 4 and 5. Their coordinatewise Gram sum therefore cannot preserve $4\cdot5=1$. This holds for any multiplicities. [Lean](Law.lean) proves the arbitrary-list contradiction. [Enumeration](charts.py) computes these sets and both prices.

This rank is minimal for failure of pairwise sufficiency in the original dimension under the chart hypotheses. Through rank three there is just one frame, and at rank four just two by the [quotient count](https://github.com/WILLxORxBILLY/obelisk-everything/blob/729095596ed18bb4ae225567925f6ae917db65e1/new/joint-acquisition-frontier/Reuse-rigidity.md#L26-L36). A pairwise intersecting family of nonempty subsets of a two-element set has a common point. Each individual chart extends by the complement construction. This proof does not assert minimality for other interfaces.

**Native access.** For three chart atoms a,b,c summing to u, testing $a*b=0$ suffices. Indeed $a*c=a*(u+a+b)=a*b$ and likewise for b. [Charts.obl](chart/Charts.obl) pads by a sixth ordinary axis, computes that product with corrected turns, and tests two separating reader bits. For test directions r,s with $B(r,s)=1$, their differences are $X=xr,Y=ys$. Comparing $X+T_XY$ with $r+s$ gives $x+y+xy$, the Boolean OR. The [generator](charts.py) chooses directions against all six possible outputs. The chart verdicts therefore come from the turn calculation. This is ambient arithmetic. The six mathematical frames need not be realizable in a fixed positive bank.
