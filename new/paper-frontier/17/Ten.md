# Dimension ten costs 75 calls

## Exact statement

In the [independent total-call model](Growth.md), the maximum last independent sign price is
$$
 (B(2),B(4),B(6),B(8),B(10))=(0,12,28,55,75).
$$
The first four entries are inherited from [Checkpoint 16](../16/Frontier.md). The fifth is a computer-assisted theorem. Two inequivalent nine-actor graphs attain it. No uniqueness claim is needed. Either graph works with any nonzero initial guard in the comparison image. The [word file](winners.txt) gives graph6 and the successive digits, indexed from zero.

| Case | Comparison rows | Radical | Negative live rows |
|---|---|---:|---:|
| A | 144,288,320,384,1,258,4,9,46 | 498 | 120 of 255 |
| B | 144,160,320,384,1,2,260,11,76 | 500 | 120 of 255 |

The two [sign panels](data.json) are respectively $(1,18,23,81,92,215,240,476,498)$ and $(1,20,23,49,56,183,240,440,500)$. Their pointwise signs in bit convention are 000001101 and 101001000. In each case $\sum yy^t=\Gamma$ over the panel. Consequently XOR of those nine sign reads computes $T$ for any quadratic with zero constant. The [direct replay](data.py) visits all 255 nonzero live guards, and both words give $X=rr^t$ on **all** 512 initial guard columns. Nine probes are minimal even under the loop promise. The transported universal span has dimension 44 on nine variables here, so adjoining the word gives all 45 coefficients before restriction. The restricted quadratics are unrestricted on eight variables. Rank eight requires at least eight columns, and the zero diagonal forces column sum zero, requiring a ninth. The all-zero transcript gives the same lower bound adaptively.

## A finite upper certificate

Generate all connected simple graphs with [nauty geng 2.8.9](https://pallini.di.uniroma1.it/). Symmetric binary comparisons with zero diagonal are exactly these adjacency tables up to simultaneous relabeling. Skip bipartite graphs and tables with $2n-s>10$. For $n\le6$ the only cases beyond the previous census are rank-two six-actor tables. [Full grade traversal](base.py) gives maximum 10 in that stratum.

| Actors | Connected | Eligible | Maximum price retained for transported seeds |
|---:|---:|---:|---:|
| 7 | 853 | 805 | 30 |
| 8 | 11,117 | 10,431 | 36 |
| 9 | 261,080 | 205,269 | 40 |
| 10 | 11,716,571 | 4,548,795 | 46 |

These are sufficient prices. In particular 46 is an upper bound for ten actors. [Seed engine](span.cpp) · [Histograms by span dimension and maximum price](hist10.txt) · [7](hist7.txt) · [8](hist8.txt) · [9](hist9.txt).

Grow $W$ from the universal odd-cycle seeds in [Growth](Growth.md). For a term $y_i(v^ty)$, subtracting it from its transport by $j$ gives
$$
 y_j[\Gamma_{ij}v^ty+(\Gamma v)_j(y_i+\Gamma_{ij}y_j)] .
$$
Thus one term suffices per retained difference. Keeping an independent list in increasing price is valid by linearity. Stop at trace codimension one or saturation. An invisible guard here means one annihilating the entire seed span. For proper smaller spans the code proves blindness at each such nonzero guard by integrating signs on the graph of masks, asserting consistency along every edge. This only bounds a word if it closes at that guard.

## The restriction audit

Group starts by the restriction of $h$ to $R$, including the zero functional. The spanning domain $U=R_0^\perp$ then depends only on this choice. Evaluate $W$ on a basis of $U$ and its pair sums. This determines the restricted dimension exactly. Let $Z$ be the span of monomial evaluations at certified blind guards **inside** $U$. Every grade loop is closed there, so subtract both $\dim Z$ and $\dim W|_U$ from the zero-constant quadratic dimension on $U$. Zero loss proves completeness even after further restriction to the live orbit.

At loss one, if $T$ is independent of $Z$, either trace is impossible or one trace-one word suffices. The contraction is defined on $U$ because $\Gamma$ is a symmetric tensor supported there. Enumerate symmetric tensors on $R_0$ satisfying the diagonal identity in [Growth](Growth.md). Nullity is at most three in this census. A failed trace screen finishes the case. A passed screen is only necessary. The [second certificate](residual.cpp) handles the remaining graph and restriction pairs.

| Completion route | Count |
|---|---:|
| Seven perpendicular roots | 48,136 |
| Same identity with simultaneous pair conjugations | 41 |
| Direct 75-call words | 2 |
| Six-root mixed residuals | 250 |
| Rank-four parity exclusion | 218 |
| Universal completeness plus alternating residuals | 26 |
| Tree parity and universal completeness | 49 |

These count sufficient certificates in the chosen search order. The search costs for decomposing roots are upper witnesses only. [Output](res.txt) · [Root search](action.hpp) · [Pair search](pack.cpp).

## Exceptional checks

In the first two rows the code recovers roots from the actor orbit by breadth first search. To reduce repeated cost, [pair transport](pack.cpp) initializes every orthogonal pair by two separate palindromes, relaxing along simultaneous conjugation edges of cost two. The final seven factors can be partitioned into three pairs and a singleton. Whenever a witness is used, a separate direct hit replay checks its price and every column of $X$.

Rank-four cases have $Q|_{R_0}\ne0$. Choose $Q(r)=1$ there. If $t\in R_0$ has $Q(t)=0,q(t)=1$, use $x,y,z=x+y+r$ for perpendicular roots $x,y$ and pair each with its translate by $t$. The program finds and checks the six letters as conjugated calls. The residual is $rt^t+tr^t+tt^t$ of trace one. If there is no such $t$, then $q$ vanishes on the kernel of $Q|_{R_0}$. Trace one would require $Q(\operatorname{diag}X)=1$. This equals rank parity for allowed matrices. In coordinates starting with $r$, the bottom block after the first entry is alternating if the first row vanishes. More generally if the first diagonal is one, pivot it away leaving an alternating block. If zero with nonzero first row, pivot an invertible two-by-two block on the first and a coupled coordinate with diagonal one. In a basis of the remaining singular directions killing that first row, the remaining block is alternating and the pivot correction there vanishes. Hence trace one requires odd length.

But on the four-dimensional quotient every transvection acts oddly on the six quadratic refinements with six zeros. In symplectic coordinates they are $Q_0+\ell$ for $Q_0=x_1y_1+x_2y_2$ and $\ell=B(a,-)$ with $Q_0(a)=1$, by translation. At a chosen first basis vector exactly two of the six vanish, and the transvection interchanges precisely those two. A grade relation induces identity there, excluding odd length.

For the last two rows of the table the code rechecks completeness for $X=0$ against **all** certified blind guards. Two words with equal residual differ by a universal identity because $\Gamma X=0$. In the 26 cases all allowed residuals are alternating. The program realizes every needed alternating pair by the doubled four-direction construction, directly checking the result. The remaining 49 are independently recognized as line graphs of ten-token trees. Their sole nonzero candidate residual would require odd length. Tree permutations are faithful on the even difference module, so a grade loop is even. This finishes the upper bound.

## Why a shorter loop cannot buy the last dimension

Both examples have one-dimensional radical with $Q(r)=q(r)=1$. An odd identity on the eight-dimensional quotient gives $X=rr^t$. Indeed $I+X\Gamma$ preserves $Q$ and fixes $R$. Trivial quotient action can only add multiples of $r$, which would change $Q$, so it is identity on the entire actor space. Symmetry and support now give $0$ or $rr^t$, distinguished by length parity. Conversely a trace-one grade relation must be an odd quotient identity. Thus this is an exact odd-girth problem. One can test the lower bound on the quotient without storing signs, because the panels show the trace survives.

Let $A_j$ be the quotient matrices reachable at exactly $j$ calls. Since calls are involutions, a shorter word of the same parity can be padded. An odd identity of length at most $2j-1$ exists exactly when $A_j\cap A_{j-1}$ is nonempty, by splitting and reversal. Both searches have empty intersection through $j=37$. At depth 38 the two sets first meet.

| Case | Size at 37 | Size at 38 | Frames touched through 38 |
|---|---:|---:|---:|
| [A](first.txt) | 4,811,752,133 | 6,131,845,361 | 45,891,388 |
| [B](second.txt) | 3,524,727,413 | 4,591,285,177 | 45,209,850 |

The search reaches billions of group elements. A generic hash table per element would dominate memory. The following compression is exact.

## Packing ordered frames

Use symplectic bases $(P,D)$ with four columns on each side. A group element is determined by its action on one initial basis. Fix the first half $P$. Every dual completion relative to a representative $D_0$ is $D_0+PS$ for a symmetric four-by-four matrix $S$. Orthogonality to $P$ forces the difference into its own span, and the new dual half is isotropic precisely for symmetric $S$. Hence each frame needs 1,024 bits. The number of possible frames is $255\cdot126\cdot60\cdot24=46,267,200$, counting successive choices outside the previous span within its perpendicular.

[The engine](frame.cpp) stores exact first halves with full equality after hashing. Under left multiplication a representative reaches a new frame with a fixed correction $C$ found by binary row reduction. All 1,024 positions move by $S\mapsto S+C$. The reverse edge uses the same shift. XOR of the ten index bits implements this permutation, using either vector instructions or scalar bit moves. Two parity layers suffice. Newly discovered frames cannot supply predecessors at the previous depth. For old frames the retained two-steps-earlier bits are legitimate by padding. [Quotient coordinates](quot.hpp) omit one marked radical coordinate. The fourth log field is zero for no intersection and otherwise one plus a packed meeting index.

[Recovery](recover.cpp) searches from the initial and meeting bases, joining frontiers to obtain paths of opposite parity. Their concatenation with one reversed is verified independently in [data.py](data.py) and [Lean](Law.lean). No lower bound relies on recovery. The parity layers, enumeration and general proofs are outside Lean.
