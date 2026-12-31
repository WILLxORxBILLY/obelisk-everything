# A · Five units have exactly order eight

**Theorem.** On the signed odd wall of [08 A](../08/Orders.md), $K(5)=8$. Offset four already attains the maximum. More generally, two lists of five pairs in $(1+4\mathbb Z_2)^2$ with equal coordinate multisets, equal product multisets and equal symmetrized moments at
$$
  (\alpha,\beta)=(1,3),(2,4),(1,5),(2,6)
$$
have equal unordered pair multisets **provided the oriented lists have no common atom or are identical**. Here the assertion for disjoint lists follows below. We need only the disjoint case. This is a computer-assisted proof with exact integer ideal checks. No height bound is assumed.

## Reduction to five patterns

In a candidate of order above eight, cancel common cells. Mass at most four is excluded by [08 A](../08/Orders.md). At five, the product $h=xy$ has equal first four power sums because even powers cost twice their exponent and odd powers cost two more. The fifth elementary coefficient agrees by the margins. Newton therefore matches the products, including multiplicities. Index by this matching. The positive pairs are $(x_i,y_i)$ and the negatives $(x_{p(i)},y_{q(i)})$, with
$$x_i y_i=x_{p(i)}y_{q(i)}.$$
A fixed point of either permutation repeats a cell by cancellation of a unit. Equality $p(i)=q(i)$ repeats a cell too. Conjugate both permutations together, optionally exchange axes and optionally reverse both lists (invert both permutations). All four tests and the hypotheses survive. [Exhaustion](patterns.py) gives exactly five representatives, printed with their linear parametrizations in the [log](rigidity.log). This does not require distinct products or distinct rows.

Divide every coordinate by $y_4$ using indices 0 through 4. Put $X_i=\log(x_i/y_4)/4,\ Y_i=\log(y_i/y_4)/4$ in $\mathbb Z_2$. The convergent logarithm on $1+4\mathbb Z_2$ and exponential on $4\mathbb Z_2$ are inverse by the formal identities and absolute 2-adic convergence. Thus $Y_4=0$ and $X_i+Y_i=X_{p(i)}+Y_{q(i)}$. The kernel bases in [rigidity.py](rigidity.py) have an identity minor on the free coordinates and integer entries. Hence they cover every integral solution over $\mathbb Z_2$. Write $a,b,c,d,k$ for the five free variables.

## A finite certificate at the additive level

Let $\Delta$ mean positive sum minus negative sum, including **both orientations** in each. For indeterminates $A,B$ put $F_j=\Delta(AX+BY)^j$. For every $j$,
$$
 F_j=AB(A-B)^2 \sum_{i=0}^{\lfloor(j-4)/2\rfloor}
 B_{ji}(A+B)^{j-4-2i}(AB)^i.
$$
Margins kill the axes and product matching kills the diagonal. Symmetry gives the double root there. All divisions are integral by primitivity and the symmetric polynomial theorem. In particular $F_0,\ldots,F_3=0$. To reproduce the coefficients set $A=1,B=U$ and subtract earlier terms in order of ascending power $U^{i+1}$. This is triangular with unit diagonal.

Use $T_{ji}=B_{ji}/c_{ji}$ with the following divisors, in increasing $i$.

| $j$ | $c_{ji}$ |
|---|---|
| 4, 5 | 12 and 10 respectively |
| 6 | 30, 30 |
| 7 | 7, 7 |
| 8 | 56, 28, 56 |
| 9 | 18, 18, 36 |
| 10 | 30, 30, 60, 30 |

Write $G=(T_{40},T_{50},T_{60},T_{61})$ and $I=(G)$ in $\mathbb Z[a,b,c,d,k]$. The following are the complete finite ideal checks. Patterns are numbered 0 to 4 as in the log. Take $L=(1)$ except in pattern 3, where $L=(a,b,c,d)$.

* Each division in the table is exact. For $7\le j\le10$, $T_{ji}L\subset IL$, with $2T_{80}$ in place of $T_{80}$.
* Except in pattern 3, $T_{71}\in(G_1,G_2,4G_3,G_4)$ using one-based indices.
* In pattern 3, $3G_3\in(G_1,G_2,G_4)$.

[Replay](rigidity.py) generates the polynomials from the pair constraints and reduces every stated generator over the **integers** in Singular 4.4.1. Rational ideal membership would lose the crucial factor four. Only zero remainders are used. The independent [last-pattern check](cycle.sing) is optional mathematically. In pattern 4, $x_i=C y_{i-1}$, so the four tests factor into $C^\alpha-C^\beta$ times cyclic antisymmetric sums. If $C^2=1$ the unordered lists agree. Otherwise the factors are nonzero since $1+4\mathbb Z_2$ is torsion free. Adjacent $y$ values cannot be equal by disjointness or opposite by congruence. Saturating by these adjacent differences and sums after setting the last label to one forces $\sum y_i=0$, impossible for five units.

Let $M$ be the minimum 2-adic valuation among the four evaluated $G$ entries, with $v(2)=1$. Pattern 3 has a nonzero generator of $L$ unless all columns coincide, already excluded. Evaluate the inclusion on a generator of **least** valuation and cancel its valuation. Then $v(T_{ji})\ge M$ through degree ten except $v(T_{80})\ge M-1$. If $M=\infty$ the same reasoning gives zero throughout. This step accommodates arbitrarily close coincidences.


## Why degree ten suffices

Valuations of polynomials here mean the minimum over coefficients. Suppose $M$ finite. For $1\le j\le10$, $v(F_j/j)\ge M-1$ by the table, including $j=8$. Put $E_\pm(t)=\prod(1-t(AX+BY))$ over the ten oriented forms of either sign. Modulo $t^{11}$,
$$
 E_+(t)/E_-(t)=\exp\left(-\sum_{j=1}^{10} F_j t^j/j\right).
$$
For $M\ge2$ every positive-degree coefficient on the right has valuation at least $M-1$ since $v(l!)\le l-1$. For $M\le1$ integrality of the quotient suffices. Hence $E_+-E_-$ has valuation at least $M-1$ in **every** degree by its degree bound. Taking the difference of logarithmic derivatives, with unit constant denominators, gives $v(F_j)\ge M-1$ for all $j$. Division by $AB(A-B)^2$ preserves this bound by Gauss multiplication.

Evaluate the quotient at the four test pairs in display order. Set $x=A+B,y=AB$, and let $N$ have rows $(1,x,x^2,y)$. Its inverse is
$$
 \begin{pmatrix}
 6&-14/3&-10/3&3\\
 -7/4&7/4&5/4&-5/4\\
 1/8&-5/24&-1/24&1/8\\
 0&1/3&-1/3&0
 \end{pmatrix}.
$$
Every integral polynomial in $x,y$ loses at most **two** valuation units after evaluation and application of this inverse. In row three the four coefficients times eight are odd and the nodes modulo two occur in equal pairs. For $j\ge11$, $v(4^j/j!)=j+\operatorname{popcount}(j)\ge14$. Thus every transformed exponential tail term has valuation at least $M+11$.

## The four equations contract

By the original multiplicative moment equalities, the four evaluations of $\sum_j4^j F_j/j!$ vanish. Divide each by its nonzero $AB(A-B)^2$ and apply $N^{-1}$. Through degree six the resulting vector is diagonal in $G$, with multipliers $4^j c_{ji}/j!$ of respective valuations $7,8,9,9$.

All terms of degrees eight through ten have transformed valuation at least $M+10$. Indeed the multipliers before interpolation at eight have valuations $12,11,12$. The first loses one in the ideal bound but its polynomial $x^4$ interpolates integrally. The second has polynomial $x^2y$ losing at most one. The third loses at most two. At nine and ten the multipliers have valuation at least twelve. At seven both multipliers have valuation ten. The two interpolation columns are
$$
 (192,-104,18,0)^t,\qquad(36,-39/2,9/4,6)^t .
$$
Consequently only $T_{71}$ can interfere. The first, second and fourth equations give respectively
$$
 v(G_1)\ge M+3,\quad v(G_2)\ge M+1,\quad v(G_4)\ge M+1 .
$$
In pattern 3 the refined inclusion immediately contradicts minimality. In the other four patterns it gives $v(T_{71})\ge M+1$. Reusing the second equation now gives $v(G_2)\ge M+2$. For the fourth equation we need one extra bit too. In that row $x^4$ has coefficient zero, $x^2y$ has coefficient 36, $y^2$ has coefficient 13 and the inverse row is integral. Thus terms from eight onward have valuation at least $M+11$ there, giving $v(G_4)\ge M+2$. The refined inclusion a second time gives $v(T_{71})\ge M+2$. The third equation now forces $v(G_3)\ge M+1$, a contradiction.

So $M=\infty$. All ten additive power sums match, hence $E_+=E_-$ by Newton. Unique factorization recovers the multiset of oriented linear forms and exponentiation recovers the unordered pairs. A signed wall label determines its distance and the triangular convention fixes orientation. Thus a disjoint nonempty wall trade is impossible.

For equality use the [two rectangles](../08/Orders.md) on offsets through four with one common padding atom. With mass at most five, the complete extremality test is zero margins, nonzero difference and vanishing $M_{11},M_{22},M_{13},M_{24}$. Cancellation above eight has just been excluded. This is also a finite list of cycle types with algebraic tests. Follow alternating edges until a simple bipartite cycle closes and subtract it, preserving signs on the remaining edges. Each cycle uses at least two positive units. Hence the only candidates are a single cycle of length eight or ten, two rectangles, or a rectangle plus a six-cycle, with shared vertices allowed. Within each type the four displayed equations are necessary and sufficient. This does not assert that every type is attained. [Exhaustion](checks.py) at offsets 0 through 3 checks the four equations on every five-unit multiset grouped by margins. None attains eight. Thus four is the smallest sufficient maximum offset.
