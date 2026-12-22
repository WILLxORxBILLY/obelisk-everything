# The two missing horizons

The six-endpoint experiment now has an exact optimum at every pulse budget. The first strict loss, at six pulses, is followed by a second and then a third. The quantum memory needed for exact answers has already stopped growing at three.

| Pulse budget | Available probes | Optimal classical strength |
|---|---:|---:|
| 0 | 1 | $1$ |
| 1 | 2 | $1/\sqrt2$ |
| 2 | 4 | $1/\sqrt3$ |
| 3 | 6 | $1/2$ |
| 4 | 9 | $1/\sqrt5$ |
| 5 | 11 | $1/\sqrt5$ |
| 6 | 13 | $0.435381862744052353786724150146783766260762745\ldots$ |
| 7 | 14 | $0.433611432708752425916079473759249254331561841\ldots$ |
| 8 and above | 15 | $(3+2\sqrt3)/15$ |

Here the root pulse is available. The input is an arbitrary two-qubit state. A classical record must be made before the reader chooses one reachable probe. For every state a binary sign must have its original mean times a common attenuation, with no price on the finite number of classical outcomes. [One parity sector is enough](../endpoint/Endpoint.md) gives the graph, the measurement construction and all rows except six and seven. This note gives the two additional rows as exact algebraic numbers, with [rational bounds](intermediate.log) of width $10^{-45}$. The general weighted-support theorem is [McNulty, Facchi and Pascazio, Proposition 6](https://arxiv.org/pdf/2611.06592#page=16).

## A smaller formula for seven pulses

Let $u$ be the unique root in $(0.2348,0.2349)$ of

$$u^6-2u^5+18u^4+24u^3-100u^2+56u-8=0.$$

Then the optimum for seven pulses is

$$\boxed{b_7=\frac{2-4u-u^2}{u(6+8\sqrt u)}.}$$

The derivation below first treats both budgets together. At six pulses we specify a unique isolated solution of five integer polynomial equations. The isolation boxes and certificate are part of the definition, so selecting a numerical root by eye is unnecessary.

## The finite spectral calculation

At budget $k$ the available edges are $\{i,j\}$ with $1\le i<j\le6$ and $i+j\le k+3$. Each edge receives a weight $w_i$ according to its orbit under relabelings preserving this graph. Here $i$ in $w_i$ indexes an orbit. The order and multiplicities $m_i$ are as follows.

| Budget | Vertex groups | Edge orbits in order | Weights per edge | Multiplicities |
|---|---|---|---|---|
| 6 | $A=123,\ B=45,\ C=6$ | $AA,AB,AC,BB$ | $a,b,c,d$ | $3,6,3,1$ |
| 7 | $A=1234,\ B=56$ | $AA,AB$ | $a,b$ | $6,8$ |

The maximizing measurement and a separating weight vector will certify one another. There is no need to assume an optimal measurement has any symmetry.

Form a real skew matrix $S$ with entries $\pm w_i$ on edges and zero elsewhere. Switching signs at vertices preserves the singular values and can set row one positive. Write $s_1,s_2,s_3$ for one singular value from each equal pair. Define

$$A_2=\sum_i m_iw_i^2,\qquad A_4=\sum_{|I|=4}\operatorname{Pf}(S_{I,I})^2,\qquad p=|\operatorname{Pf}(S)|.$$

Expansion by principal minors gives $\det(yI-S)=y^6+A_2 y^4+A_4 y^2+p^2$. Thus $A_2=\sum s_i^2$, $A_4=\sum_{i<j}s_i^2s_j^2$ and $p=s_1s_2s_3$. The quartic

$$P(x,w)=(x^2-A_2)^2-4A_4-8px$$

has roots $\pm s_1\pm s_2\pm s_3$ with an even number of minus signs, by multiplication. Its largest root is the signed support $s_1+s_2+s_3$. Either fixed chirality can realize this value after a suitable vertex switch, as proved in the [parity argument](../endpoint/Endpoint.md).

The [checker](check_intermediate.py) enumerates all $2^8$ or $2^9$ remaining sign assignments, grouping identical polynomials near the stated solutions. Only two different quartics co-maximize in each case. The sign strings specify the upper triangle in lexicographic order of the available pairs after dropping the five pairs incident to vertex one.

| Budget | Quartic | Remaining signs | Number in class |
|---|---|---|---:|
| 6 | $P$ | ---+-+-- | 12 |
| 6 | $Q$ | --+---+- | 24 |
| 7 | $P$ | ---+-+--- | 24 |
| 7 | $Q$ | -+----+++ | 16 |

## The algebraic answer and a measurement attaining it

Use $P_i,Q_i$ for weight derivatives and $P_x,Q_x$ for root derivatives. Differentiate with respect to **all** weights before setting $a=1$. Introduce a mixing probability $t$ and put

$$J_i=tP_i Q_x+(1-t)Q_i P_x.$$

Take the unique solution of

$$P=Q=0,\qquad m_1J_i=m_iJ_1\quad (i>1),\qquad a=1$$

in the radius $10^{-50}$ boxes centered at the exact finite decimals in the checker's **centers** table. The coordinates below are rounded for orientation.

| Budget | $b$ | $c$ | $d$ | $x$ | $t$ |
|---|---:|---:|---:|---:|---:|
| 6 | 0.655626 | 0.294021 | 0.360271 | 3.559721 | 0.379667 |
| 7 | 0.484575 | — | — | 4.282607 | 0.709755 |

Then the optimal strength is exactly

$$\boxed{b_k=\frac{x}{\sum_i m_i w_i}.}$$

**Upper bound.** All weights are positive. At this solution every quartic has nonnegative value, strictly positive derivative and strictly positive second derivative at $x$. The second derivative increases to its right. Thus no signing has a root above $x$, and the two specified classes attain it. A common strength times the total weight cannot exceed this weighted support.

**Lower bound.** For each active signing choose a top eigenstate in the sector after switching if necessary. The derivative of its largest root with respect to orbit weight $w_i$ is $-P_i/P_x$ or $-Q_i/Q_x$. These are sums of signed edge expectations over that orbit. Indeed the fixed maximizing state gives a linear lower support to the differentiable leading eigenvalue near these weights, with equality at the chosen point. The parity match persists locally because the Pfaffian stays nonzero.

The sector POVM of the parity argument can report the chosen sign times the conjugation character for each edge. This yields the signed expectation as the coefficient of its observable. Average over graph automorphisms, carrying signs along and storing the permutation tag. Endpoint permutations can always be lifted to signed permutations of determinant one by correcting one endpoint sign. Equivalently one can use the permuted optimal seeds. Each orbit now receives its derivative divided by $m_i$. Mix the two constructions with probabilities $t,1-t$. The result in orbit $i$ is $-J_i/(m_iP_xQ_x)$, the same in every orbit. Its weighted sum is $x$ by the defining expectations, so every edge attains the claimed strength.

For seven pulses write $u=b^2$. At $a=1$, subtracting the two quartics gives $P-Q=-16(ux+u^2+4u-2)$. Substitution into $u^4 P$ yields $(u^2+2u-2)$ times the sextic above. The first factor is negative throughout the indicated interval. The sextic changes sign there and has positive derivative throughout, proving the simpler formula.

## What the rational certificate proves

Run **python3 check_intermediate.py** with Python 3.9 or later. The proof uses integers and fractions. The decimal centers were found numerically. Only the rational inequalities below are needed to certify them.

1. The code checks the orbit partitions by all vertex permutations, normalizes every signing and builds its Pfaffian polynomials. As an independent check it compares the predicted determinant against integer elimination at one test input per signing.
2. For a polynomial $f=\sum_\alpha c_\alpha z^\alpha$ and $\|z\|_\infty\le5$ the sum of absolute entries of its $j$th derivative is bounded by $\sum |c_\alpha| (|\alpha|)_j 5^{|\alpha|-j}$, with falling factorial and terms of insufficient degree omitted. The first derivative bound controls signs throughout each box. This certifies the branches of the absolute Pfaffians, the strict inequalities for all competing quartics and both derivatives required above.
3. Let $F$ list the simultaneous equations with $a=1$, $z_0$ the rational center, $R=10^{-50}$, and $L=DF(z_0)^{-1}$. The checker verifies the inverse and proves $\|LF(z_0)\|_\infty<10^{-70}$. The second derivative bounds give $\|I-LDF(z)\|_\infty<10^{-35}$ on the entire box. Thus $z\mapsto z-LF(z)$ maps this closed box strictly into itself and is a contraction. Its unique fixed point is a nonsingular zero of the integer polynomial system. In particular these coordinates are algebraic.
4. Bounding the numerator and denominator of the strength over that same box gives the two displayed strings of 45 digits. This proof certifies the optima without relying on convergence of an optimizer or on floating-point eigenvalues.
