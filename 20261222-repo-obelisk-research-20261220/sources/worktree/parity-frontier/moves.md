# Which unread cells can hide a difference?

In the comparison model, each endpoint of an \(m\times n\) table receives one of \(q\) labels, with no restriction on repetitions. Cell \(ij\) reports whether its two labels differ. We know every row and column parity and can read a fixed set of individual cells. We want to recover **every table**. Two assignments producing the same table count as one answer.

With **three labels** on a \(6\times6\) grid, leave just the cells of a simple eight-cycle unread. The table is always determined. On a \(4\times6\) grid the same eight unread cells can hide a difference. Even when every cell of the two additional rows is known, the requirement that those rows be realizable in both candidate tables has consequences for the original four.

## Exact obstruction theorem

Regard cells as edges between row and column vertices. Assume \(q\ge3\), and put \(d=2q-2\). A simple cycle of length \(2\ell\) can be the **entire difference** between two tables with identical parities precisely in the cases below.

| Half-length | Condition |
| --- | --- |
| \(2\le\ell\le d-1\) | Any grid containing the cycle |
| \(\ell=d\) | \(\min(m,n)=d\) |
| \(\ell=d+1\) | \(m=n=d+1\) and \(q\) odd |

Call these the allowed cycles. **Every nonempty difference between tables with identical parities contains an allowed cycle.** Consequently the inclusion-minimal sets of cells that can hide a difference are exactly the listed cycles. A fixed set of readings determines every table if and only if the unread graph contains none of them.

In particular, when \(\min(m,n)\le 2q-2\), recovery requires the unread cells to form a forest. Exactly \((m-1)(n-1)\) extra readings are necessary and sufficient, by leaving a spanning tree unread. When \(m,n\ge 2q\), recovery requires only that the unread graph have no cycle shorter than \(4q-4\). The middle case \(\min(m,n)=2q-1\) is covered by the table. For instance a \(5\times5\) grid with three labels permits ten-cycle differences but excludes eight-cycle differences.

This theorem concerns all parity records together. The witnesses on different cycles may use different records. It gives no rule for toggling an arbitrary allowed cycle in a given table.

## Why long cycles are excluded

Compare two proposed labelings. At each row or column write the pair of labels it receives in the two proposals. Treat a pair \((a,b)\) as an edge between two separate copies of the alphabet. Write \(v(a,b)=e_a+f_b\) for its incidence vector over \(\mathbb F_2\). For a row with vector \(r_i\) and a column with vector \(c_j\), the difference of the two cell answers is

\[
D_{ij}=r_i\cdot c_j.
\]

It is one precisely when the two edges share exactly one endpoint. Equal edges give zero. This also works backwards. Any list of row edges and column edges defines two actual assignments by reading first and second coordinates separately.

The vectors have even weight. The orthogonal complement of the even-weight space is the span of the all-ones vector, which itself has even weight. Thus the dot product descends to a nondegenerate pairing on

\[
W=\{v\in\mathbb F_2^{2q}:\textstyle\sum_i v_i=0\}/\langle\mathbf1\rangle,
\qquad \dim W=d.
\]

Every edge vector remains nonzero there. In particular \(\operatorname{rank}D\le d\).

Suppose the two records agree and \(D\ne0\). Every vertex has even degree in the support of \(D\), so there is a cycle. A shortest cycle of length \(2\ell\) has no chord. Its submatrix, after reordering, is \(I+P\) for a cyclic shift \(P\). Only constant vectors lie in its kernel. Its rank is \(\ell-1\), giving \(\ell\le d+1\).

**At the two largest lengths the cycle must be the whole support.** In fact, for \(\ell\ge4\), any other edges force rank at least \(\ell+1\). An outside vertex has at most one neighbor on the cycle, since two would give a cycle of length at most \(\ell+2<2\ell\).

* If an outside row and an outside column each touch the cycle, adjoining them raises rank by two. On the cycle rows the added column has odd weight, so the enlarged columns already span all \(\ell\) coordinates there. The old cycle columns sum to zero there and to one in the new row.
* If only outside columns touch, a touched cycle row has at least two extra neighbors by evenness. Their columns agree on the cycle and each has nonempty support outside. These outside supports are disjoint, since a common row would make a four-cycle. One column adds an odd vector on the cycle and their sum adds a nonzero vector off it. The old cycle columns vanish off it. Transpose for outside rows only.
* If there are no attachments, any remaining edges contain a disjoint cycle of length at least \(2\ell\). A shortest such cycle contributes a separate block of rank at least \(\ell-1\).

For \(\ell\ge d\) these increases are impossible.

**At \(\ell=d+1\)** both lists of cycle vectors span \(W\). An outside vector would have to be zero there. Thus the cycle uses both entire margins. The sum of its row vectors pairs to zero with every column, so this sum is zero in \(W\). Before the quotient it must be zero or all ones. The first alphabet receives an odd number \(d+1\) of endpoints, ruling out zero and forcing \(q\) odd.

**At \(\ell=d\)** suppose both margins have an outside vertex. Let \(R,C\) be the spans in \(W\) of the cycle rows and columns. Each has dimension at least \(d-1\) by rank. An outside column \(c\) is nonzero and orthogonal to \(R\), so \(R=c^\perp\) has dimension \(d-1\). Similarly \(\dim C=d-1\). The pairing between \(R\) and \(C\) has rank \(d-1\), hence no nonzero left kernel. Yet an outside row is orthogonal to \(c\), putting it in \(R\), and orthogonal to \(C\). This contradiction proves the second restriction.

## Constructing every permitted difference

We specify lists of edges on the two copies of the alphabet. Their row versus column dot products must give one cycle, with additional rows and columns zero. A single edge orthogonal to the opposite list can be repeated as often as needed on a margin, provided any two such extra edges on opposite margins also pair to zero. A relabeling of positions then realizes any desired copy of the cycle.

**Four cells.** Give the chosen two rows and two columns one common label, other rows a second label and other columns a third. Compare with a table in which all rows have the second label and all columns the third. Only the rectangle changes.

**Six cells.** Use row edges \(00,01,10\) and column edges \(00,02,20\), writing \(ab\) for \((a,b)\). The dot products have two ones per row and column, hence form a six-cycle. Use \(11\) for all extra rows and \(22\) for all extra columns.

**Even \(\ell=2k\ge4\).** Take a simple \(2k\)-cycle of alphabet edges \(e_0,\ldots,e_{2k-1}\) in order using \(k\) vertices on each side. Use its edges as the row list. Copy it as the column list, then replace the common endpoint of \(e_0,e_1\) in those two column edges by a fresh vertex on the same side. This uses an alphabet of size \(k+1\).

To verify the result, think of each column as a link joining the two rows where it has a one. Originally column \(i\) linked rows \(i-1,i+1\) with indices modulo \(2k\). Removing columns 0 and 1 leaves two paths, one through each parity of row indices. The replacement links join \(2k-1\) to 0 and 1 to 2, closing a single cycle. This includes \(k=2\), where the original links occur in parallel pairs.

Any extra columns may use an edge between two vertices unused by the row list. Transpose when only extra rows are needed. With extra positions on both margins the theorem allows this length only for \(q\ge k+2\). Then take one edge on wholly unused vertices for both.

**Odd \(\ell=2k+1\), even \(k\ge2\).** This construction uses \(k+1\) labels. Place \(x_1,\ldots,x_k\) alternately on the two sides of the alphabet, and \(y_i\) opposite \(x_i\), all distinct. Add a vertex \(z\) opposite \(x_1\) and a vertex \(w\) opposite \(x_k\). Take the \(k\) edges \(x_i y_i\) in both lists. Complete the lists by adding the edges of these paths.

\[
\begin{array}{ll}
\text{Rows} & z,x_1,x_2,\ldots,x_k,w \\
\text{Columns} & w,y_1,y_2,\ldots,y_k,z
\end{array}
\]

Each internal row path edge joins two consecutive common edges in the column list. The internal column path edges similarly join consecutive common edges in the row list. At \(z\) the two end edges connect common column 1 to common row \(k\) through those two edges. At \(w\) they connect common column \(k\) to common row 1. These are all the incidences sharing exactly one endpoint, giving one cycle. When extra positions are needed, \(q\ge k+2\) supplies an unused pair for both margins.

**Odd \(\ell=2k+1\), odd \(k\ge3\).** Start from the preceding construction with \(k-1\) in place of \(k\). Write \(uv\) for its final column path edge, with \(u=y_{k-1}\) and \(v=z\). Each of its endpoints touches just one row edge. Introduce fresh vertices \(a,a'\) on the side of \(u\) and \(b,b'\) on the side of \(v\). Replace column \(uv\) by \(ub,ab',a'v\), and add rows \(ab,a'b'\). This replaces the old column between its neighboring rows by the path

\[
\text{old row},\ ub,\ ab,\ ab',\ a'b',\ a'v,\ \text{old row}.
\]

No other dot product changes. This uses \(k+2\) labels. Any extra column can repeat \(ab\), an isolated edge of the row list. Any extra row can repeat \(a'v\), an isolated edge of the column list. Those two edges are disjoint. This finishes the constructions and the theorem.

## Trusted parity and corrupted cell readings

For \(m,n\ge2,\ q\ge3\) and a fixed set \(S\) of inspected cells, the least Hamming distance between the readings of any two distinct tables with the same parity record is exactly

\[
\min_{\text{allowed cycles } Z}|S\cap Z|.
\]

Every pair contains such a cycle in its difference and every cycle has a witnessing pair. The same formula holds for any nonnegative cell costs, replacing cardinality by total cost.

This gives sharp guarantees.

* **Detect one erroneous reading.** Distance at least two holds precisely when the unread graph is a disjoint union of stars and isolated vertices. Indeed, a path of three unread edges leaves at most one inspected edge in its rectangle. In a bipartite graph with no such path, both endpoints of an edge cannot have degree greater than one, so each nontrivial component is a star. Conversely, in a union of stars no cycle can have fewer than two inspected edges. One star cannot span both margins, so the maximum number unread is \(m+n-2\), attained by two disjoint stars centered on a row and a column, each omitting the other center.
* **Correct one erroneous reading.** Distance at least three allows just one unread cell. Any two cells lie in some rectangle and every rectangle is allowed. With one omission every allowed cycle retains at least three readings. Two errors cannot always be corrected even with every cell read, since the minimum distance then equals four.

## An optimal three-label design at infinitely many sizes

For \(q=3\), let \(p\) be any prime power and \(N=(p+1)(p^2+1)\). On an \(N\times N\) grid the minimum number of extra readings is exactly

\[
N^2-N(p+1).
\]

At \(N=15\), **180 readings suffice**. We can leave 45 cells unread. A forest would leave at most 29.

The theorem reduces this to the largest bipartite graph with \(N\) vertices per side and no four- or six-cycle. The extremal graph result is classical. See [Neuwirth, Theorem 4.1 and the examples on page 4](https://neuwirth.perso.math.cnrs.fr/the-size-of-bipartite-graphs-with-girth-eight/bipartite-graphs-with-girth-8.pdf#page=4) for the girth-eight bound and generalized quadrangle equality case. Here are direct proofs for this use.

For the upper bound, suppose the average degree is greater than \(p+1\). Repeatedly remove vertices of degree below two. The average degree can only increase, leaving a nonempty graph with \(s\le2N\) vertices, \(E\) edges and average degree \(h=2E/s>p+1\). A pair of vertices on opposite sides has at most one path of length one or three in total, since two distinct such paths would give a four- or six-cycle. Counting by middle edge gives

\[
 E+\sum_{uv\in E(G)}(d_u-1)(d_v-1)\le s^2/4.
\]

The mean summand is at least its geometric mean, which is at least \((h-1)^2\). Indeed the logarithm of the geometric mean is \(\sum_v d_v\log(d_v-1)/E\), and \(x\log(x-1)\) is convex for \(x\ge2\). Therefore \(h(1+(h-1)^2)\le s/2\le N\), a contradiction.

For attainment use a nondegenerate alternating form on \(\mathbb F_p^4\), for example \(\langle x,y\rangle=x_1y_2-x_2y_1+x_3y_4-x_4y_3\). Rows are one-dimensional subspaces, columns are two-dimensional subspaces on which the form vanishes, and cells are unread exactly at inclusions. There are \((p^4-1)/(p-1)=N\) rows. Each column contains \(p+1\) rows, and each row \(L\) lies on \(p+1\) columns indexed by the one-dimensional subspaces of \(L^\perp/L\). Thus there are \(N\) columns. Two different rows span a unique plane, excluding a four-cycle. A six-cycle would give three pairwise orthogonal rows spanning at least three dimensions, since they lie on three different joining planes. Their span would lie in its own orthogonal complement, impossible in dimension four.

## One or two labels

One label determines the table without any readings. For two labels write \(S\) for the **inspected** graph, including isolated vertices. Two proposed binary assignments differ by a bit at each vertex. They agree on inspected cells exactly when these bits are constant on each connected component of \(S\). A common reversal changes no cell. For row bits \(u_i\) and column bits \(v_j\), the parity constraints are

\[
 n u_i=\sum_j v_j,\qquad m v_j=\sum_i u_i
 \quad\text{in }\mathbb F_2.
\]

* For both dimensions odd all bits coincide. No readings are needed.
* For \(m\) odd and \(n\) even, normalize the common column bit to zero. The remaining row bits have even sum and vanish on every inspected row. At most one row may be untouched, so \(m-1\) readings are optimal. Transpose for the opposite case.
* For both dimensions even, associate to each component the pair of parities of its row and column counts. If there are \(c\) components and these pairs span a space of rank \(r\), the dimension of undetected table differences is \(c-r-1\). The two equations impose rank \(r\) on the component bits and common reversal removes one further dimension. Recovery requires \(c=r+1\le3\), so at least \(m+n-3\) readings are needed. Leave one row and one column isolated and read a spanning tree on the rest. The isolated vertices give rank two and the three components attain the bound.

## Independent finite check

The census below starts from endpoint assignments, groups distinct tables by parity and takes every nonzero pairwise XOR within each group. It then discards supports containing a smaller one. The final columns count the surviving supports by number of cells. The six cases agree with the predicted counts, including the disappearance and return of the eight-cycle.

| \(m\times n\) | \(q\) | Tables | Differences | 4 | 6 | 8 | 10 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| \(3\times3\) | 3 | 110 | 15 | 9 | 6 | 0 | 0 |
| \(4\times4\) | 3 | 1,044 | 415 | 36 | 96 | 72 | 0 |
| \(4\times5\) | 3 | 3,166 | 3,375 | 60 | 240 | 360 | 0 |
| \(5\times5\) | 3 | 9,662 | 46,215 | 100 | 600 | 0 | 1,440 |
| \(5\times6\) | 3 | 29,134 | 449,715 | 150 | 1,200 | 0 | 0 |
| \(5\times5\) | 4 | 35,312 | 48,015 | 100 | 600 | 1,800 | 1,440 |

For each half-length \(\ell\) allowed by the theorem the count is
\(\binom m\ell\binom n\ell(\ell!)^2/(2\ell)\).
Order the selected rows and columns alternately, then divide by the choices of starting row and direction. In the code, fixing the first row label removes a common renaming. Complementing every cell to encode equality simply translates the parity keys and preserves differences.

~~~python
from collections import Counter, defaultdict
from itertools import combinations, product

def census(m, n, q):
    groups = defaultdict(set)
    for other in product(range(q), repeat=m-1):
        rows = (0,) + other
        for cols in product(range(q), repeat=n):
            mask = parity = 0
            for i, a in enumerate(rows):
                for j, b in enumerate(cols):
                    if a == b:
                        mask |= 1 << (i*n + j)
                        parity ^= (1 << i) ^ (1 << (m+j))
            groups[parity].add(mask)
    delta = {x ^ y for group in groups.values()
             for x, y in combinations(group, 2)}
    size = lambda x: bin(x).count("1")
    minimal = []
    for x in sorted(delta, key=size):
        if not any((x & y) == y for y in minimal):
            minimal.append(x)
    return sum(map(len, groups.values())), len(delta), Counter(map(size, minimal))
~~~
