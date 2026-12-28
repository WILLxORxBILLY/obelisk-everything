# A sublinear-radius test without any star-overlap term

Use [the angular measure and definitions](Proof.md). The adjacency A here acts on the cube vertex labels. It is independent of the signed physical operator T. Earlier filters in the study acted on the spectrum of T. The present filter changes the distance between the two tested stars while keeping the powered state fixed.

Let $f_j=\mathbb E_{d(v,w)=j}\Re\phi(W_v W_w)$, including every edge at the two endpoints. For a polynomial P let $b_j$ be the sum of the entries of $P(A)$ on the j-th shell of any one row. The signed test is
$$
 Z(P)=\sum_{4\le j\le\deg P,\ j\ {\rm even}} b_j f_j .
$$
Every edge of either star is disjoint from every edge of the other. Neither a self term, a shared-vertex term nor the square exception occurs. In particular the old K is absent from **both the data and the error budget**. Only the averaged shell readings are needed. For symmetric powered data an individual choice of the vertex pair gives the same f by cube transitivity.

## 1. Short radius with a uniform error bound

Let $L=\lceil\sqrt r\log r\rceil$, $a=1-2/r$, and let $C_L$ be the Chebyshev polynomial of the first kind. Use
$$
 P(x)=[C_L(x/a)/C_L(1/a)]^2 .
$$
It is even of degree $2L$, equals one on the two endpoints and lies in $[0,\delta]$ on $[-a,a]$ with $\delta=1/C_L(1/a)^2\le4/r^4$. Indeed $\operatorname{arcosh}(r/(r-2))=2\operatorname{artanh}(1/\sqrt{r-1})\ge2/\sqrt r$. No angular eigenvalue except the endpoints lies outside this interval. Since there is zero mass at −1,
$$
 J\le\int P\,d\mu=\sum_j b_j f_j \le J+r\delta .
$$
For each individual matrix entry Walsh inversion gives magnitude at most $2^{1-r}+\delta$. Also $|f_j|\le r$. The zero- and two-step shells have $1+\binom r2$ vertices. Thus
$$
 |Z(P)-J|\le r\delta+r(1+\binom r2)(2^{1-r}+\delta)=o(1).
$$
This version works for every state, even without the simultaneous measurement theorem, when the f values are averaged over vertex pairs. [window.py](window.py) computes the sharper error $r(\delta+|b_0|+|b_2|)$ by integers. The row polynomial recurrence uses $C_{2L}+1=2C_L^2$. At a given vertex in shell j a neighbor decreases distance in j ways and increases it in $r-j$ ways. The output [window.json](window.json) stores the retained shell numerators with one denominator, including the shell cardinalities.

## 2. Polynomial sensitivity and sublinear radius together

The preceding test has very large alternating coefficients. To control noise take $m=\lceil\log r\rceil$, b the largest positive odd integer at most $r/m^{3/2}$ for large r, $a=(1-2/r)^b$, and
$$
 P_*(x)=x^8[C_m(x^b/a)/C_m(1/a)]^2 .
$$
Its radius $8+2mb=O(r/\sqrt{\log r})=o(r)$. The coefficient sum in absolute value of $C_m(x^b/a)$ is at most $(1+2/a)^m$ by induction in the recurrence. Since every power of A is stochastic, $\sum_j|b_j|\le4^{2m}$ for all sufficiently large r. This is polynomial in r. An absolute error $\epsilon$ in each supplied shell reading costs at most $4^{2m}\epsilon$. This is a worst-case deterministic guarantee.

For $|x|\le1$, the squared ratio is at most one by monotonicity outside the Chebyshev interval and the unit bound inside. On the interior angular spectrum it is bounded by $\delta_*=\operatorname{sech}^2(m\operatorname{arcosh}(1/a))=o(1)$. Indeed $1/a-1\ge 2b/r$ and $m\sqrt{b/r}=\Theta(m^{1/4})$. By [the joint high-mode estimate](Proof.md#d-the-positive-angular-measure) the integrated error is at most
$$
 r\eta^8+(e+O(r^{-2}))\delta_*=o(1),\qquad \eta^2=18\log r/r.
$$
Walsh inversion bounds every entry of $P_*(A)$ by the uniform eighth absolute moment of a mean of r independent fair signs. It is at most $105/r^4$ by pairing the eight positions. Consequently deleting shells zero and two costs at most $105r(1+\binom r2)/r^4=o(1)$. [stable.py](stable.py) applies the integer recurrence to shell totals with exactly these moves. The [finite data](stable.txt) distinguish the interior multiplier from the actual summed energy error.

Together the two filters prove
$$
 \boxed{\limsup J\le1/e\quad\Longleftrightarrow\quad
 \limsup Z(P)\le1/e\quad\Longleftrightarrow\quad
 \limsup Z(P_*)\le1/e.}
$$
All three limits are along odd dimensions, at the stated power. In particular the angular test can be implemented as a single binary trial given exact state access. Draw j proportional to $|b_j|$, draw a uniform pair of stars at distance j and one edge in each. Measure the Hermitian signed product if commuting, otherwise output a fair bit. Multiply the sign by $\operatorname{sgn} b_j$. The expected sign equals $Z/(r\sum|b_j|)$. If the sum is zero the statistic is already zero. For $P_*$ the required number of independent trials for fixed additive precision is polynomial in r by the variance bound for a binary variable. This is an oracle statement. The state, signing access, and sampling are additional resources. The algebraic calculation itself is deterministic.

## 3. Why the two filters have different costs

For any radial row of signed shell totals $b_j$ supported through radius D, let $g(k)$ be its multiplier at Walsh weight k. Assume $g(0)=1$ and $|g(k)|\le\epsilon$ for $1\le k\le t\le r$. Take the alternating sum over the characters from subsets of a fixed t-set. Expanding the product of $1-\chi_i$ gives $2^t$ times the signed row weight of displacements containing the t-set. Therefore
$$
 1-(2^t-1)\epsilon\le 2^t\sum_j |b_j|\binom jt/\binom rt
 \le (2D/r)^t\sum_j |b_j|.
$$
In particular no $D=o(r)$ and polynomial coefficient budget can force $\epsilon\le r^{-c}$ uniformly on all nonconstant degrees for any fixed $c>0$. Take $t=\lfloor(c/2)\log_2 r\rfloor$. The stable test uses the physical high-mode bound to avoid paying that uniform price. The lower bound concerns the undeleted filters, with unit constant multiplier.

**Complexity.** The integer recurrence uses polynomially many integer operations on polynomial-bit integers in r, for example $O(r(1+\deg P))$ scalar updates with $O((1+\deg P)\log r)$ bits for the short filter. The stable recurrence also multiplies by powers of $r-2$ with polynomial bit length. This analysis assumes the schedule parameters have been chosen. Integer schedules with the same orders follow by replacing natural log by the integer bit length and rounding square roots upwards. It does not bound the complexity of computing the supplied $f_j$ from scratch. Exact brute-force signing enumeration remains exponential in N.

## 4. A control at the product benchmark

There is a physical reason to avoid a raw-Q upper test. In the all-positive block use the product Bloch vector $(1/\sqrt r,0,\sqrt{1-1/r})$ at every site. Average the state with its side-exchanged image. To see this image exists, the commuting Y generators and the commuting Q generators have nonsingular binary pairing. The map interchanging them by a side-swapping cube reflection preserves these relations and extends to a matrix-algebra automorphism since their ordered monomials are a basis. It sends each edge operator to minus its reflected operator; two-letter readings and squared energy retain positive sign.

Writing $z=\sqrt{1-1/r}$ gives $s=z^{2r-4}/2$ since shared-site products involve $2r-4$ Z's and shared-center products have zero Y expectation. For the three disjoint types in (1), both sides have disjoint center neighborhoods except when the center distance is two. In the latter case the Z supports overlap in two positions. Accordingly $p=(z^{2r-2}+z^{2r-6})/2$, $q=u=z^{2r-2}$ for large r. In all cases $p,q,u\to1/e$. All but an exponentially small fraction of independent edges have disjoint supports, so $J\to1/e$ while $Q/r\to 1/(2e(e+2)^2)$ for the pair-difference definition of Q. This control is a physical state at the benchmark. It is not the powered signing law. In particular no cyclic transport identity for that state has been used.

[Lean](Filter.lean) checks the finite positive sum, the signed error step, recurrence identities and the deletion bound. The polynomial estimates, continuous measurement, and geometry are written arguments.

### Exact check of this control

For the side-averaged state the even-distance readings used by either filter are exactly
$$
 f_4=q+\frac6{r^2}(z^{2r-6}-q),\qquad f_j=q\quad(j\ge6\ \text{even}).
$$
For stars based at sites, 12 ordered distinct inward choices at distance four make the two centers have distance two. For stars based at centers the center distance stays four. The average therefore has coefficient 6. An initial check using 12 in the average failed. [control.py](control.py) includes direct enumeration at 7, 9 and 11 to guard the distinction.

For the true energy group the ordered edge pairs by their **center** separation. At equal center only the diagonal survives. At separation two there are two common sites, two zero-valued opposite pairs, $(r-2)^2$ disjoint choices with no cross incidence, and the rest conflict. Larger center distances give q after averaging and scaling. Hence
$$
 J=\frac{r+\binom r2((r-2)^2 z^{2r-6}/r+4s)+(M-1-\binom r2)rq}{Mr}.
$$
At $r=1025$ this gives $0.3680589967\ldots$, and $s=0.184209215\ldots$. The two filter errors on this exact input were $6.48\cdot10^{-13}$ and $3.12\cdot10^{-78}$, respectively, using rational arithmetic. [Full results](control.txt). The small positive excess over $1/e$ is finite-size and tends to zero. This is a test of the reconstruction, not a determination of the actual powered state at that dimension.
