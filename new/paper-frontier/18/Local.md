# A · The triangle data determine transport

## Problem and answer to date

Take [the six actual panels](../17/Construction.md), their transition grades and exactly their commissioned squares. At each directed edge ask for any real orthogonal map of dimension $d$, inverse on the reverse edge. Each square must return $-I$ on the whole space. This is a mathematical enlargement of the signed controller test. The metric on the controller is stipulated in the question. The **grade** geometry still uses the original comparison.

The [integer obstruction](../17/Dimension.md) forces $4\mid d$ and the [common table](../17/settings.json) gives $d=8$. Here we reduce the only remaining candidate, $d=4$, to a local extension problem and prove a uniform angular exclusion. We do not decide existence outside that exclusion.

All lower tests here use only charge zero. Its 135 nonzero grades give 2,520 edges and 11,950 squares. Remove the ten edges $J$ within $H=(55,86,239,105,231)$. Seven belong to no square. The other three lie on five squares each, all with the other three edges outside $J$. The remaining 2,510 edges are called ordinary here. They span all vertices and retain the original spanning tree. The [data construction](arena.py) and [checks](packets.py) use actual grades throughout.

## Theorem 1 · A sharp local dimension

Use the triangles and links of [17, Part B](../17/Dimension.md). A triangle is a triple of actors summing to zero. Where two actors hit, use the three-step loop beginning with the smaller hit, then the third actor, then the other hit. Two such loops are linked if all nine cross pairs are commissioned. Moving one past the other costs nine square interchanges, so their orthogonal maps anticommute.

At an edge $t\to u$ take all triangles linked to some triangle at each end and transported by either of two rules.

* If the actor $t+u$ belongs to the triangle, the same loop rotates to the other base point, possibly with reversed traversal.
* If the actor is compatible with all three triangle actors, slide the loop past it across three squares. The induced conjugation gives a minus sign.

Join two carried triangles when linked. Write $G_e$ for this graph. Every ordinary $G_e$ has **real orthogonal rank exactly four**, meaning the least dimension of nonzero real vectors with adjacent vectors perpendicular. Its minimum dimension for real orthogonal anticommuting operators is also exactly four. These are local claims before consistency across edges.

**Lower certificate.** In three dimensions two independent lines have at most one common perpendicular line. For a vertex pair $i,j$ with at least two common neighbors, either their lines agree, or the lines of all their common neighbors agree. Merge the appropriate vertices and inherit all their incidences. An adjacency inside a merged set contradicts nonzero length. Explore both alternatives, skipping an immediately impossible alternative. [The recursion](arena.py) checks every graph. It can only succeed by excluding every branch. Reaching a graph without a branching pair aborts the certificate. Across 2,510 graphs there are 50,184 calls including terminations and at most 52 per graph. This proves the line bound. Odd operator dimensions fail on any anticommuting pair by determinant. A two-dimensional unitary realization would give a three-dimensional line assignment. Indeed every nonisolated matrix is traceless by anticommutation, hence a phase times a traceless Hermitian involution by unitary diagonalization. Such involutions are unit vectors in the three-dimensional real space of traceless Hermitian matrices, and anticommuting means perpendicular for the trace inner product. Isolates are free.

**Upper certificate.** [Four colors](colors.json) suffice on every ordinary graph. Give each color a coordinate axis for lines. For matrices take the first four of the five tags $1,4,7,13,15$, writing the low two bits as $x$ and the high two as $y$. On a basis indexed by two bits use $P(x,y)e_p=(-1)^{y\cdot p}e_{p+x}$. The cross pairing is one for every distinct pair. Moreover a single five-color assignment works on **all 270 triangle names**, including all 4,170 linked pairs. Thus even the simultaneous local anticommutation demands alone are insufficient to exclude four. That larger assignment does not implement transport.

## Theorem 2 · An exact extension test with one residual bit

Suppose orthogonal matrices $U_{a,t}$ for the oriented linked triangles are supplied in dimension four, satisfying all local anticommutations. At an ordinary edge, its carried family has scalar real commutant. Otherwise a nonscalar commuting matrix has a nonscalar symmetric part or nonzero skew part, since transposes also commute. A nonscalar symmetric part gives a proper common invariant subspace, contradicting Theorem 1. A nonzero commuting skew part has square a negative scalar for the same reason. Rescale it to a complex structure. The carried matrices would be unitary in complex dimension two, also excluded above.

This gives a necessary and sufficient test for extension on charge zero.

1. At each ordinary edge solve the simultaneous **real linear** equations $T U_{a,t}=V_{a,u}T$. Here $V$ is the target triangle, its inverse if its orientation changed on rebasing, or its negative for external sliding. Reject a zero kernel. A nonzero solution has $T^\mathsf T T$ in the scalar commutant, hence normalizes to an orthogonal matrix. All solutions are multiples of it. There is exactly one transport up to sign.
2. For each of the three exceptional active edges, complete one incident square to $-I$ using the other three transports. This determines its projective action. Choose arbitrary lifts, with inverses on reversal.
3. Test all squares and all supplied triangle circuits. Reject unless each product is the required matrix up to a scalar sign. Write one binary unknown for each edge sign. Its sum around each circuit must equal the observed discrepancy bit. Eliminate over the binary field. This is necessary by construction and sufficient by direct multiplication.

For a consistent instance there are exactly **two** active completions modulo changes of signed coordinates preserving the supplied data. Indeed flat sign changes on active edges modulo vertex signs have dimension 62. Fixing the linked triangle periods removes rank 61. The residual character $D$ in [Part B](Spin.md) generates the difference. At each vertex a coordinate change preserving the records is scalar by an incident ordinary edge. Its action is precisely vertex signs. Unconstrained edges are omitted from this count. This conditional count makes no assertion that a consistent instance exists.

**Stripping control.** Assign the same five-color matrices above at every occurrence. All 4,170 pair tests pass. Yet 2,354 ordinary edges already fail the first linear test. At $6\to38$, triangles $(1,62,63)$ and $(21,32,53)$ both have tag 1. One slides and the other rebases without changing the involution. Transport would have to commute and anticommute with the same invertible matrix. [Replay](packets.py) tests the full count on the 16 Pauli basis matrices, which diagonalize conjugation by each tag.
