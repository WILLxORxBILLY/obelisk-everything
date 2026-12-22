# How much can one table force?

## The Coloring Ceiling Theorem

Among **all** binary tables on \(n\ge2\) marks, the largest possible minimum number of reusable records for the left-fold contract is
\[
 \boxed{n^{n+1}-(n)_r(n-q)n^{n-r}},\qquad
 n=\binom r2+q,\quad 0\le q<r .
\]
Here \((n)_r=n(n-1)\cdots(n-r+1)\). A different table may need just \(n\). For two, three and four marks the maxima are 6, 63 and 736.

### Every first mark loses an edge

Give the answer a bookkeeping slot \(\star\) alongside the \(n\) arguments of the transformation. A summary \((v,F)\) is a coloring of these \(n+1\) slots by \(n\) colors. The single-letter summary for \(a\) gives color \(a\) to \(\star\) and color \(x*a\) to slot \(x\). Some two slots have equal colors. Choose one such edge per letter. Appending any suffix applies the same transformation to every color, so this edge remains monochromatic.

Thus no proper coloring of the chosen graph occurs. If some chosen edges coincide, add edges to get exactly \(n\) distinct edges. This can only reduce the number of proper colorings. We need the least possible number of proper \(n\)-colorings of this graph.

### The graph bound

This is the classical minimum-coloring result of [Nathan Linial, *Legal coloring of graphs*](https://doi.org/10.1007/BF02579408). Here is a direct proof of the needed bound. For \(v\) vertices and \(e=\binom r2+q\) edges, the clique on \(r\) vertices with one further vertex joined to \(q\) clique vertices, and all remaining vertices isolated, has
\[
 L(v,e)=(n)_r(n-q)n^{v-r-1}
\]
proper colorings. For \(q=0\) use the equivalent \((n)_r n^{v-r}\) without requiring an extra vertex. Throughout the argument \(e\le n\), so \(r\le n\).

Induct on edges, with zero edges immediate. Delete a vertex of least positive degree \(\delta\). We have \(\delta\le r-1\) since otherwise at least \(r+1\) vertices of degree at least \(r\) would force the next triangular number of edges. Each coloring of the remaining graph extends at least \(n-\delta\) ways. To check \((n-\delta)L(v-1,e-\delta)\ge L(v,e)\), cancel the common positive factors. For \(\delta\le q\) the remaining difference is \(\delta(q-\delta)\). For \(\delta>q\) it is \((\delta-q)(r-1-\delta)\). Both are nonnegative. Taking \(v=n+1,e=n\) proves the claimed upper bound on records.

### A table attaining the bound

For \(n\ge3\), take the extremizing graph and name one clique vertex \(\star\). Its degree is at least two and at least one edge avoids it. Assign each edge a different letter \(a\) and construct the column \(R_a:x\mapsto x*a\) as follows.

* For an edge \(\star x\) take a permutation sending \(x\) to \(a\). For two such edges \(\star x,\star y\), use an \(n\)-cycle sending \(x\) to \(y\), and the transposition \((xy)\) sending \(y\) to \(x\), assigning letters \(y,x\) respectively. These generate all permutations because conjugation gives swaps of consecutive cycle positions. Assign remaining letters bijectively to remaining edges.
* For an edge \(xy\) avoiding \(\star\), take a map identifying exactly \(x,y\), with image all marks except its letter \(a\). Such a map exists by matching its \(n-1\) classes to those \(n-1\) colors.

Every column extended by its answer now has precisely its designated collision. All permutations together with any one of the second type generate all transformations. Indeed independent permutations of the inputs and outputs turn that map into any elementary collapse of one point onto another with all remaining points fixed. Collapse each target fiber to a representative, then permute representatives to their intended outputs.

Any improper coloring is monochromatic on at least one designated edge. Start with the letter for that edge. Its extended column has no other identification, so a single transformation of colors gives the requested coloring. Realize that transformation by a suffix. This proves attainment. For \(n=2\) use \(R_0\) the swap and \(R_1\) constant zero. They generate all transformations and give the two edges of a three-vertex path.

### Scope

The minimum-coloring theorem is prior work. The reduction from the reusable block count to collisions in the first column and the reverse construction are the parts to compare in a future novelty search. [Exact enumeration](verify.py) checks every two- and three-mark table and constructs the extremizers through five marks.

