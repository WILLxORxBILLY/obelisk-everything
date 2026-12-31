# 02 · A closed dimension formula for every n

## Theorem 2 · A polynomial-sign staircase

Keep the exact all-word contract of Chapter 01. This chapter gives a nonrecursive formula for $D_Q(n,\beta)$ with bounded sums, products, integer coefficients and signs of univariate polynomials in $p=\beta^2$. In particular it uses no real-root oracle, choice of optimal tree, implicit extremum, unbounded search or limit evaluation. The expression is large. Its purpose is an exact staircase in the presence of the radical obstruction, not speed. The [working reductions](03-use.md) avoid it when much smaller certificates are available.

For $0<p\le1/2$, $D_Q=2\lceil n/2\rceil$. For $1/2<p\le1$ the formula is
$$
 \boxed{\displaystyle
 D_Q(n,\beta)=2n-\sum_{d=1}^{2n-1}
       \operatorname{sgn}\!\left(
       \mathcal S(H_{n,d,0})+\mathcal S(H_{n,d,1})\right).}
 \tag{1}
$$
Everything in (1) is specified below by $n,d,p$. In particular a sign at zero is zero. If floor and arithmetic are preferred, use
$\operatorname{sgn}(z)=\lfloor z/(1+|z|)\rfloor-\lfloor -z/(1+|z|)\rfloor$.
The expression counts the feasible charged sizes up to $2n-1$. It uses the **value** of the requested bias directly. It does not extract each breakpoint by radicals.

### A. A fixed polynomial supplied by the experiment

Create these formal real coordinates, writing a complex vector as two real vectors and a Hermitian matrix of order $d$ in its $d^2$ real coordinates.

* Two Hermitian matrices $O,Z$ of order $d$.
* Signs $\ell_v,\phi_{vj},\sigma_{ij}$ for $1\le v\le d,\ 1\le i,j\le n$, with $\ell$ indexed only by $v$. At this stage each is an indeterminate.
* Three complex $d$-vectors $x_i,y_i,w_i$ and two real coordinates $a_i,c_i$ per case.

Write $X$ for all $m=2d^2+(7n+1)d+n^2+2n$ coordinates in any fixed order. Let $P=P_{n,d}(X;p)$ be the sum of squares of all the real and imaginary residuals below. Use all matrix entries. Zero residuals can be dropped.
$$
\begin{aligned}
 &s^2=1 &&\text{for each listed sign }s,\\
 &O^2+Z^2=I,\quad (\ell_v+\ell_{v'})O_{vv'}=0 &&(v,v'),\\
 &\|x_i\|^2=\|y_i\|^2=1,\qquad
   (\ell_v-1)x_{iv}=(\ell_v+1)y_{iv}=0,\\
 &(\phi_{vj}-\sigma_{ij})x_{iv}=0,\qquad
   (\phi_{vj}-(-1)^{[i=j]}\sigma_{ij})y_{iv}=0,\\
 &w_i=O y_i,\qquad x_i^*w_i=a_i,\qquad a_i^2=p+c_i^2.
\end{aligned}
$$
Thus $\deg_X P\le4$ and $\deg_p P\le2$. No parameter must be selected by the reader. Every matrix below is a formula for coefficients of formal polynomials. The coordinates in this paragraph do not remain as inputs.

**Why these are precisely the right residuals.** At a real zero, $O$ is a Hermitian contraction exchanging the $\ell$ colors. Case $i$ loads $(x_i+(-1)^{b_0}y_i)/\sqrt2$, reversing a fixed phase if $a_i<0$. For an indicator command $j$ apply the diagonal signs $\phi_{vj}$. The two components pick up the same global sign and the relative sign changes exactly for $i=j$. For a general table apply the product for the ones in a supplied column, a single fixed diagonal operation. Measuring $(I\pm O)/2$ gives the required bias. There is no access to the sign table as a separate register. It specifies matrix entries. $Z$ only certifies a norm inequality.

Conversely the forest reduction of [Report 10 §01](../report-10/01-normal.md) takes any successful device to a diagonal sign implementation of no greater size. Its edge vectors give $x_i,y_i$, its character labels give $\phi,\sigma$, and its bipartition gives $\ell$. Set $Z=\sqrt{I-O^2}$. Unused dimensions can be padded with zero readout and arbitrary signs. Thus $P$ has a real zero exactly at feasible sizes. Full row rank is used for necessity, not for this construction. The original action need not be abelian.

The set $P\le1$ is bounded. Each sign is bounded, and the diagonal residuals of $O^2+Z^2=I$ bound every row of both matrices. The normalization equations bound $x_i,y_i$, then the equations for $w_i,a_i,c_i$ bound all other entries. This also excludes false feasibility through an escaping sequence of ever better loaders.

### B. Explicit finite matrices

For **any** such sum of squares in $m$ real coordinates with bounded unit sublevel, put
$$
 I=\{0,\ldots,4\}^m,\quad N=5^m,\quad L=12m+8,\quad
 J=\{\alpha\in\mathbb N^m:|\alpha|\le L\}.
$$
Use a formal letter $z$. No evaluation at a sufficiently small real number occurs in (1). Write $[X^\gamma]$ for coefficient extraction. Construct the square matrix $R$ indexed by $J$ by the following two column types:
$$
 R_{\gamma\alpha}=
 \begin{cases}
 6z^2[\gamma=\alpha] &\alpha\in I,\\
 -[X^\gamma]\big(X^{\alpha-5e_j}\partial_j P\big)
   &\alpha\notin I,\quad j=\text{first index with }\alpha_j\ge5 .
 \end{cases}
$$
All of these are local integer coefficient operations. Set $h_0=1,\ h_1=z-P$. The two $N$-square symmetric matrices in (1) have entries
$$
 (H_{n,d,l})_{\alpha\beta}=
 \sum_{\kappa\in I}\sum_{\gamma\in J}
 (R^L)_{\kappa\gamma}
 [X^\gamma]\big(X^{\alpha+\beta+\kappa}h_l\big),\qquad \alpha,\beta\in I .
 \tag{2}
$$
The expression has degree at most $2L+2$ in either $z$ or $p$. Products, matrix powers with specified nonnegative exponents and determinants in this formula denote finite sums and products. No matrix inverse occurs.

### C. Evaluate the sign functional

For a matrix in (2) put $M=N(2L+2)$ and
$$
 c_{ij}(p)=[T^i z^j]\det(TI_N-H),\qquad
 0\le i\le N,\quad 0\le j\le M .
$$
With $s_{ij}=\operatorname{sgn}c_{ij}(p)$ define
$$
 a_i=\sum_{j=0}^M s_{ij}\prod_{k<j}(1-s_{ik}^2),\qquad
 V(a)=\sum_{i<j}\frac{a_i^2a_j^2-a_i a_j}{2}
                 \prod_{i<k<j}(1-a_k^2),\qquad
 \mathcal S(H)=V(a)-V\big(((-1)^i a_i)_i\big).
 \tag{3}
$$
The $a_i$ of (3) are local scalar signs, unrelated to the formal amplitudes in A. Equations (1)–(3) use only signs of explicit integer polynomials of degree at most $M$ in $p$, and signs of integers. Matrix indices, products and coefficient ranges all have supplied finite bounds. In particular the specialization at a breakpoint takes place **before** the first nonzero coefficient is selected. This detail includes equality and handles vanishing leading coefficients.

### D. Proof of the formula

**Finite algebra.** Fix a real $p$ and temporarily let $z>0$. Consider the stationary equations of $P+z^2\sum_i X_i^6$,
$$
 6z^2 X_j^5+\partial_j P=0 .
$$
After division by $6z^2$ their leading monomials in graded order are the pairwise coprime pure powers $X_j^5$. They form a Gröbner basis by the product criterion. Explicitly, writing the equations as $X_j^5+r_j$, the pair difference $X_k^5 r_j-X_j^5 r_k$ has the lower representation $(X_k^5+r_k)r_j-(X_j^5+r_j)r_k$. Hence the quotient has basis $X^\alpha,\alpha\in I$, even at singular parameter values. One reduction by $R$ multiplies the class by $6z^2$ and lowers total degree by at least two on any unreduced term. Degree at most $12m+4$ suffices for every input to (2). After $L$ applications the result is entirely in the basis. Equation (2) therefore gives $(6z^2)^L$ times the matrix of
$$
 (f,g)\longmapsto \operatorname{Tr}_{\rm alg}(\text{multiplication by } h_lfg).
$$

**Why signature counts actual real points.** The finite real algebra splits into its local factors at real roots and conjugate pairs. On a real local factor of dimension $a$, multiplication by an element is its real residue times identity plus a nilpotent. Its trace is $a$ times that residue. The form on that factor has signature $\operatorname{sgn} h_l$ at the point, independently of multiplicity. A complex pair contributes a positive multiple of $\Re(h_lfg)$ on the complex residue, of signature zero. The nilpotent directions lie in the radical. This proves the needed trace-form identity directly, including multiple roots. Positive scaling leaves signature unchanged.

**Why (3) gives this signature.** For sufficiently small positive $z$ the sign of each characteristic coefficient is that of its first nonzero power, or zero identically. Equation (3) is exactly this finite selection and the number of variations ignoring zeros. Since a real symmetric matrix has only real eigenvalues, Descartes' rule is exact for positive and negative eigenvalues separately. Indeed the two variation counts bound those counts from above and their sum cannot exceed the degree after removing a zero root. Across a gap of $g$ powers their combined increase is at most $g$. Thus the difference counts the signature, even with a nullspace. The small parameter is used only in this proof.

**Why the sign is feasibility.** The two signatures together give weight two at every real stationary point with $P<z$, one if $P=z$, and zero if $P>z$. If $P$ has a zero $X_*$, the coercive perturbed objective has a real minimum with $P\le z^2\sum X_{*i}^6<z$ for sufficiently small positive $z$. Conversely, if no zero exists then the bounded unit sublevel gives a positive lower bound for $P$. For small positive $z$ all weights vanish. This proves that the summand of (1) is exactly the feasibility indicator. Finally padding is legal and $2n$ dimensions always suffice. Counting feasible dimensions below $2n$ proves (1).

### E. Size, scope and alternatives

This gives a closed sign expression for the staircase value for every real input. Exact comparison of the supplied real to algebraic constants remains intrinsic to a discontinuous function. The formula is not an assertion that all real inputs can be distinguished by reading a bounded number of decimal digits. The degree and size bounds are very large. The proof uses the standard Hermite trace-form method and a pure-power perturbation. The specific bounded expressions and realization equivalence here are for the charged toggle experiment. They do not decide arbitrary released-outcome recurrence.

The same sign functional can be applied to the much smaller test of any fixed compressed tree. A nonnegative sum of squared real and imaginary residuals for that test is given in [10 §02](../report-10/02-algebra.md) and [10 §04](../report-10/04-certificate.md). At a fixed $p$ include the bank inequality with a real squared slack, even for an empty bank. Its unit sublevel is bounded by the norm slack and witness normalization. A zero-coordinate constant residual can be tested directly. [The exact implementation](signs.py) includes small independent stress tests of (2)–(3), repeated roots and a continuum of unperturbed solutions. The full matrices of (1) are a formula, not a claim of large-scale numerical evaluation.
