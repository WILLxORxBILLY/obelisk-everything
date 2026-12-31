# A · The cancellation order

Keep the [07 measurement model](../07-walk/Acquisition.md). Bins run from 0 through $n-1$, cuts from 0 through $m-1$ with $m=n-1$. A query at cut $i$ returns the cumulative probability through bin $i$, equivalently the probability that both lifted walkers lie below $k=i+1$. Use one attempted directed move per pair per tick, including reflected holds. Initial margins are supplied exactly. The installed cuts are the leftmost $\lceil m/2\rceil$. For the statistical experiment a query instead gives one binary outcome on a fresh preparation. Time, arithmetic and independent starts are different costs.

## Main theorem

For fixed integer $Q\ge2$ consider all nonnegative triangular probability tables with entries in $Q^{-1}\mathbb Z$. Compare distinct tables with identical initial margins. Let $\Delta$ be the best guaranteed maximum absolute gap in the acquired list. Require one common schedule with $r=m(m-1)/2$ scalar entries and full continuous rank. Write $N$ for the minimax starts for exact identification with risk at most $1/3$. For large $n$,
$$
 \Delta=\Theta_Q(n^{-K(Q)}),\qquad N=\Theta_Q(n^{2K(Q)}).
$$
The sharp precision is $K(Q)\log_2 n+O_Q(1)$ fractional bits. A deadline of order $n^2$ suffices and every $o(n^2)$ deadline loses a diverging factor. For preservation of just the logarithmic exponents, the threshold is $T/(n^2/\log n)\to\infty$. Even a sufficiently large **constant** times $n^2/\log n$ suffices for polynomial prices. The converse at $o(n^2/\log n)$ is superpolynomial.

| $Q$ | $K(Q)$ | Power of starts | Extremal mechanism |
|---|---:|---:|---|
| 2 | 4 | 8 | [07 corner](../07-walk/Delay.md) |
| 3 | 6 | 12 | scaled alternating six-cycle |
| 4 | 8 | 16 | two compensating rectangles |

Here is the exact integer invariant for all fixed $Q$. It removes time, heat kernels, statistical experiments and limits in $n$. It still involves unbounded integer labels.

## One wall suffices

Use distances $a\ge b\ge0$ in bins from the **right** wall. Take a nonzero signed integer table $D_{ab}$ with zero row and column sums and positive mass at most $Q$. Put
$$ z_a=(-1)^a(2a+1),\qquad
 M_{uv}=\sum_{a,b}D_{ab}(z_a^u z_b^v+z_a^v z_b^u).$$
The order $k(D)$ is the least cost of a nonzero test. Even-even tests cost $u+v$. Odd-odd tests cost $u+v+2$. Mixed parities are excluded. Then
$$K(Q)=\max_D k(D).$$
An order-$K$ witness is placed at $(n-1-a,n-1-b)$, its positive and negative parts normalized by $Q$ with identical padding. Every occupied bin is far from every installed tap. [B](Upper.md) proves the all-time upper bound on gaps and squared Hellinger distances. [C](Lower.md) proves necessity of this wall test even for moving supports with several scales. [D](Design.md) pays for rank, the deadline and sampling. The odd-odd surcharge comes from summing an alternating wave through a cut in **each** coordinate.

A separate rectangle between walls is allowed as a witness. Its left and right coordinates use their respective distances. Test ordered monomials separately there. Scaling all left odd coordinates by a sufficiently large integer congruent to 1 modulo 4 puts them beyond all the right distances, preserving the zero tests after symmetrization. This is why a rectangular cancellation is included in the one-wall maximum.

## Three atoms

Cancel common cells. A zero-margin signed table decomposes into alternating simple bipartite cycles by following an unused positive edge from a row and a negative edge back from a column. Thus there is one rectangle or one six-cycle. For a rectangle $M_{22}$ is twice a product of differences of distinct squares.

Write a six-cycle as cyclic minus anticyclic matching of row labels $x_i$ and column labels $y_i$ in signed odd coordinates, with the unused matching indexed by $i=i$. Define
$$ [u,v]=\sum_{i\bmod3}u_i(v_{i+1}-v_{i-1}). $$
This is the determinant with rows $1,u,v$. Cancellation beyond order four requires $[x,y]=[x^2,y^2]=0$. Hence $x=A y+B$ and $x^2=C y^2+E$ componentwise. Since the three $y_i$ are distinct and $A\ne0$, the quadratic identity forces $B=0$. Thus the missing matching is exactly proportional in the signed coordinates. Conversely this condition cancels every test below six.

Now $M_{24}=A^2(1-A^2)[y^2,y^4]$. The determinant is a nonzero Vandermonde. Equality $A^2=1$ would give identical distance sets. Their largest column would need two distinct rows at least that large, impossible. Thus the order is exactly six. For instance use column distances $(0,1,2)$ and row distances $(2,7,12)$, with signed ratio five. Alternatively put the same three distances $(0,1,2)$ on opposite walls. The cycle then cancels both fourth-order terms and has a nonzero ordered sixth-order moment. This latter obstruction even survives access to **all** cuts.

Merely checking ordinary even moments can misclassify a cycle. The executable search in [orders.py](orders.py) includes a control where $M_{22}=0$ but $M_{11}\ne0$.

## Uniform degree bound by products

After padding each list to equal length $q$ (or after cancellation), attach to each atom with signed coordinates $x,y$ the two integers $h=xy$ and $s=x^2+y^2$. They identify the unordered absolute pair via the roots of $X^2-sX+h^2$, and sorting recovers the triangular cell. A test $h^j s^\ell$ is available at cost $2(j+\ell)+2(j\bmod2)$ by expansion. These tests span the same filtered space by symmetric polynomial reduction in $x^2,y^2$.

Suppose all tests through $2q$ vanish. The first $q-1$ product power sums agree, and the total product agrees by the margins. Newton's identities recover the multiset of $h$. For each product group of multiplicity $d$, recover its $s$ power sums through $d$ in increasing order $\ell$. At step $\ell$ subtract groups already identified. There are at most $\lfloor q/\ell\rfloor$ groups left. Use powers $j$ from zero to one less than that number to separate them by Vandermonde. For $\ell\ge2$ these costs fit since $\ell+\lfloor q/\ell\rfloor\le q$ when $2\le\ell<q$ and $q\ge4$, and at $\ell=q$ only $j=0$ is needed. The smaller cases also fit. For $\ell=1$ the only obstruction is $q$ even with every product distinct. This proves $K(Q)\le2Q+2$ and $K(Q)\le2Q$ for odd $Q$.

In the exceptional case write $P(t)=\prod_i(t-h_i)$ and $v_i=s_i^+-s_i^-$. If nonzero, $v_i=c/P'(h_i)$ with $c\ne0$, by Lagrange interpolation against powers through $q-2$. The same kernel applies to $(s_i^+)^2-(s_i^-)^2$ for even $q\ge4$. Consequently $s_i^++s_i^-$ is constant. Moreover $\sum v_i/h_i^2=0$ by the margins. Differentiating $1/P(t)$ in partial fractions at zero gives $\sum 1/h_i=0$. Every $h_i\equiv1\bmod4$, so clearing denominators forces $4\mid q$. In particular $K(Q)\le2Q$ also for $Q\equiv2\bmod4$.

## Four atoms

It remains to exclude the exceptional case at four. Index both lists by their equal, distinct products, so
$$ h_i=x_i y_i=x_{\pi i} y_{\tau i}. $$
Here $\pi,\tau$ are permutations by the margins. None of $\pi,\tau,\pi^{-1}\tau$ has a fixed point. Such a point either repeats an atom or repeats a product. The nonzero kernel vector above rules out any repeated atom across lists.

If both are double transpositions, index by two bits so they toggle separate bits. The four product equations imply $h_{00}h_{11}=h_{01}h_{10}$ (multiply the equations at 00 and 11). Thus $\sum1/h_i$ factors and is nonzero since no two products are negatives. If one permutation is a four-cycle, label it $i\mapsto i+1$ modulo four, exchanging coordinates if needed. The other must be shift two or shift three. Indeed its allowed edges are the union of those two shifts, a single alternating cycle.

For shift three, $x_i/y_{i-1}$ is constant and again $h_0h_2=h_1h_3$. For shift two, $x_i y_i y_{i+1}=B$ is constant. Hence $h_i=B/y_{i+1}$, so all $y_i^2$ are distinct. But
$$ s_i^++s_i^-=(y_i^2+y_{i+2}^2)(1+C^2 y_{i+3}^2),\qquad C=B/\prod_j y_j.$$
Comparing $i$ and $i+2$ contradicts constancy. This proves the upper bound eight.

For equality take rows $(1,2,3,4)$ in wall distances and respective columns $(0,2,0,1)$ versus $(1,0,2,0)$. The four tests $M_{11},M_{22},M_{13},M_{24}$ vanish and $M_{33}=73728$. These are two rectangles sharing a column. The degree test is a necessary and sufficient characterization of all extremal wall patterns, with no uniqueness assertion for this example.

## Growth for larger Q

For $d\ge1$ use $d+1$ row distances spaced by two, beyond two fixed columns. Multiply the alternating binomial weights of order $d$ by the difference of the two column atoms. This costs $2^d$ positive atoms and kills row powers below $d$ since the row signs are constant. It gives order at least $2\lceil d/2\rceil+2$. Stronger witnesses can be found by equal sums of like powers. The exact invariant gives a sharp variational answer for each $Q$. These bounds do not give a general closed evaluation or a bounded-label search cutoff.

In fact $K(Q)=\Omega(\sqrt Q)$ by elementary counting. Take $p=1+d(d+1)/2$ and $2p\le Q$. For large $H$ there are order $H^p$ distinct $p$-subsets of $\{1,\ldots,H\}$ but at most $O_d(H^{d(d+1)/2})$ vectors of power sums through degree $d$. Subtract two colliding subsets. Map each label $i$ to wall distance $2i+4$, and tensor this difference with the difference of columns 0 and 1. All row powers through degree $d$ vanish, including the signed ones by constant parity. The order is at least $2\lceil(d+1)/2\rceil+2$. This is a counting construction at fixed $Q$, with no uniform bound on the physical size at which its asymptotics become useful.
