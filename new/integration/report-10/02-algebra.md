# 02 · A finite algebraic price for every tree

Theorem 1 reduces unlimited reuse to a tree with fixed multiplicities. This chapter makes its threshold a number specified by integer arithmetic, ordered real roots and a terminating selection rule. It removes the remaining continuous optimization from the dimension formula. For input specified by a rational squared bias one may instead use the much smaller direct decision test below. No efficiency bound of practical size is claimed for the general root formula.

## Theorem 2 · Root prescription

Orient blocks from the right color to the left color, with total dimensions $b,a$ respectively. Form the following real polynomial $P$ by writing each complex variable as two real coordinates and summing the squares of all real and imaginary residuals. Include every displayed equation once. $t,u_e,v$ are real. $Y$ is complex $a\times b$, $Z$ is complex $b\times b$. For every edge $e=(i,j)$ from block $j$ to block $i$, introduce complex vectors $w_e,z_e$ of sizes $h_j,h_i$.
$$
 \begin{split}
 Y^*Y+Z^*Z&=I_b,\qquad t^2+v^2=1,\\
 w_e^*w_e&=1,\qquad z_e=Y_{ij}w_e,\qquad z_e^*z_e=t^2+u_e^2 .
 \end{split}
$$
The entries of $Z$ certify a norm inequality. They are not part of the physical storage. Write $x=(t,x_2,\ldots,x_M)$ for all the coordinates. The following rules involve only this specified polynomial of degree at most four.

1. Use an indeterminate $d$ and the monomials $x^I$ with all $0\le I_j<5$. To construct a square matrix $A(d)$ of order $5^M$, reduce each $t x^I$ by repeatedly using the smallest offending index $j$ and replacing
   $$
   x_j^5 \longmapsto
    \frac{d\,1_{j=1}-\partial_j P}{6d^2}.
   $$
   Each resulting monomial has strictly lower total degree at a replacement. The symbols $T$ and $d$ are formal variables. The coefficients of the final expression give column $I$.
2. Take the nonzero coefficient of the **lowest power of $d$** in the Laurent polynomial $\det(TI-A(d))$. Clear rational denominators to obtain an integer polynomial $J(T)$. Keep its distinct real roots in $[0,1]$. Let $\eta$ be the minimum distance between two such roots, or one if there is only one. Use any positive rational lower bound on $\eta$ obtained by disjoint rational root isolation.
3. Choose an integer $L$ with $4(a+b)/L$ smaller than that lower bound. Form all complex matrices $W$ of shape $a\times b$ whose real and imaginary parts belong to $\{-L,\ldots,L\}/L$. Compute the real algebraic number
   $$
   z=\max_W\frac{\min_{(i,j)\in E}\|W_{ij}\|}
                       {\max(1,\|W\|)} .
   $$
   These norms are square roots of the greatest roots of Gram characteristic polynomials. Define $B(\tau,s)$ to be the unique retained root in
   $$
   [z,z+4(a+b)/L].
   $$
   Equivalently refine $L$ by doubling until the interval singles out a root. Endpoints are included. This last finite grid is for **identifying an exact root**, never for making a decision by approximate comparison at that root.

### Proof of existence, exactness and termination

A zero of $P$ exists at $Y=0,t=0$. All zeros are in the real coordinate cube of radius one. The greatest $t$ on this compact set is exactly the largest achievable minimum block norm $B_*$ by taking a square root of $I-Y^*Y$ and choosing right singular vectors. Attainment is essential for the weak inequalities in the recurrence.

For $0<d<1$ minimize on the whole real space
$$
 P(x)-dt+d^2\sum_j x_j^6 .
$$
The function is coercive, and at every minimizer all the replacement identities hold. Comparison with an attaining zero gives
$$
 P(x)+d^2\sum_j x_j^6\le d(t-B_*)+Md^2.
$$
The term $(t^2+v^2-1)^2$ first bounds $t$ uniformly as $d\downarrow0$, since quartic growth dominates the linear right hand side. Thus $P\to0$. The diagonal equations bound $Y,Z$, the unit conditions bound $w_e$, the linear output equations then bound $z_e$ and the remaining equations bound all scalar slack variables. Every limiting point is feasible, and $t\ge B_*-Md$, so $t\to B_*$.

Evaluating the ordered monomials at such a minimizer gives a left eigenvector of $A(d)$ with eigenvalue $t$. Its constant entry is one. No assumption that stationary points are isolated or that a quotient basis has the advertised size is needed. The determinant is monic in $T$, hence has a nonzero lowest Laurent coefficient. Dividing out the lowest power and taking the limit shows $J(B_*)=0$.

For the selection step take a closest entrywise grid point to an attaining $Y$. Its operator distance is bounded by its Frobenius distance, at most $2(a+b)/L$. Dividing by $\max(1,\|W\|)$ moves it by at most this much again. The minimum of the block norms is 1-Lipschitz in operator norm. All scaled grid points are contractions, so $z\le B_*\le z+4(a+b)/L$. This proves the selection rule even if there are spurious stationary values or repeated roots. Isolation and all comparisons can use square-free factorization, Sturm counts and rational intervals, with equality tested algebraically.

## Direct exact decision and synthesis

For given algebraic $p$ one can set $t^2=p$ in the equations, drop $v$, and ask for a real solution. Alternatively use real closed field elimination on the single parameter $p$ to obtain each threshold. The feasible portion of $[0,1]$ is closed and downward closed. Rational or algebraic sample points in an attaining cell give exact preparation vectors, phases and readout blocks by Chapter 01. In particular, for an arbitrary real bias choose the design at the corresponding **upper** algebraic endpoint. One needs only to locate the given bias among finitely many ordered constants. An unspecified real oracle returning finite precision intervals need not decide equality to a breakpoint.

[The executable recurrence](price.py) uses the direct decision version for rational squared biases outside the shortcuts of Chapter 03. It also has a mode emitting a complete real polynomial decision problem for a particular tree. The polynomial proof above is independent of any particular solver. It is intentionally a finite formula even where its determinant and grid would be too large to build. The analytic shortcuts and certificates in Chapters 03–04 avoid that cost on the reported instances.

## Integer generating rule for the list

For a tree with internal vertices, write down its internal tree first. At each vertex choose positive $s$ and nonnegative $a'$ and set
$$
 d_v=(r-1)s_v+1+a'_v,\qquad
 j=1+(r-1)\sum_v s_v+\sum_v a'_v .
$$
Discard if $j>n$, $s_v>qd_v$ or the internal degree exceeds $d_v$. Attach exactly the missing number of leaves. The edge formula follows by summing degrees. Every tree of Chapter 01 appears. One may work up to isomorphism, since no price depends on the names of the toggles. It suffices to keep the cheapest number of edges for each saving, then use the recurrence with arbitrary extra perfect singletons. This is an alternative to generating all trees on $n+1$ vertices.
