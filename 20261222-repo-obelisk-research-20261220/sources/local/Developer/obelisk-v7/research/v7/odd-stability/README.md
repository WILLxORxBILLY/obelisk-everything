# A sharp entropy bound and a counterexample to the overlap cutoff

The proposed implication for **all** odd blocks orthogonal to degree one is false.
The [matrix](C.tsv), [exact checker](verify.py) and [output](verify.txt)
give a counterexample on five modes. Run `python3 -B verify.py` here with SymPy.
The proof of the sharp bound on $d$ below is a separate written argument.

## Integer witness

Use the [diagonal deficit conventions](../six-deficit/README.md). Write
$v=\tau C^\dagger C$, $d=1+(D(C)-E(C))/v$ and
$a=\tau(|C^\dagger|\,|C|)/v$. Let $a_j$ be the Jordan–Wigner annihilators
in occupation order, first mode most significant. Put
$Z_j=1-2a_j^\dagger a_j$, $\gamma_7=a_4+a_4^\dagger$ and $T=a_1a_2a_3$.
Take
$$
 C=59T+6T^\dagger+
 \gamma_7\big[3(Z_1+Z_2+Z_3)+2 Z_1Z_2Z_3\big].
$$
The first three terms, counting the sum as one term, have degree three.
The final product has degree seven. Thus $C$ is odd with all ten linear
traces zero. The interference comes from adding a fourth-mode flip
conditioned on the first three occupations to the triple and its reverse.
A search rewarding overlap suggested this structure. Only the displayed
integer matrix enters the verification.

On the first three bits outside $000,111$, the coefficient of the fourth
Pauli flip is $\pm1$. On the two extreme strings it is 11 because
$\gamma_7$ already contains the first three parity signs. Diagonalizing
the fourth Pauli flip gives blocks, up to the idle fifth mode,
$$
 M_\pm=\begin{pmatrix}\pm11&-59\\-6&\pm11\end{pmatrix}.
$$
Thus each of $G=C^\dagger C,H=CC^\dagger$ has eigenvalue one 24 times
and the two roots $\lambda_\pm$ of
$x^2-3759x+233^2=0$ four times each. On the exceptional subspace
$\sqrt G=(G+233I)/65$ by the quadratic relation and positivity, and
likewise for $H$. The ordinary traces give
$$
 \operatorname{Tr}G=15060,\qquad
 a=\frac{\operatorname{Tr}\sqrt H\sqrt G}{15060}
 =\frac{956}{3765},\qquad 4a-1=\frac{59}{3765}>0.
$$
The degree-seven summand has squared Hilbert–Schmidt norm 128. Hence
$E(C)/v=3+4\cdot128/15060=11423/3765$. In nats,
$$
 d=1-\frac{11423}{3765}
 +\frac{6\ln(8/3765)+\sum_{\pm}\lambda_\pm\ln(8\lambda_\pm/3765)}{3765}.
$$
The checker brackets the discriminant square root by integer squares,
reduces the logarithm arguments to $[1,2]$ by powers of two, and sums
24 terms of the atanh series with a geometric tail. This gives
$$
 0.00548498362448 < d < 0.00548498362450 .
$$
In particular $d>0$ and $a>1/4$. On any $m=n-1\ge5$ modes use
$C\otimes I_{2^{m-5}}$. The same words have unchanged degree, the
normalized trace cancels the multiplicity, and absolute values tensor
with the identity. Both numbers are unchanged. Even the four-mode
restriction obtained by omitting the idle fifth mode works.

## Why this does not violate the state inequality

The cutoff is sufficient and loses information. The stronger estimates
(1) and (2) in the [six-mode argument](../six-deficit/README.md) already
cover this particular block. Indeed if the excess $L$ is positive,
$m<a+2\sqrt d<0.41$ (here $m$ is the diagonal overlap in that note).
Then $G_{\rm diag}/b>(1-0.41^2)^2/24>0.028$ while
$L/b\le e^d-1-d<0.000016$, using $d<0.0055$ and the exponential
series. Thus no compatible positive diagonal completion of this block
beats constant one at six modes. For instance it can occur in a positive
amplitude with both diagonal blocks $100I$ since $\|C\|<62$. The
off-diagonal part has degrees four and eight, so the full amplitude
already has zero degree-two part. A small diagonal quadratic perturbation
can give distinct nonzero occupation coefficients while preserving
positivity and the chosen off-diagonal block.

## The sharp upper bound on five modes survives

Let $C$ now be any nonzero odd five-mode matrix with zero degree-one
component. Scale it to $\operatorname{Tr} C^\dagger C=1$.
We show $d(C)\le3\ln2-2$ without an optimization assumption.

Let $J$ be the product of the five real Majoranas $a_j+a_j^\dagger$.
It is symmetric and unitary, interchanges parity sectors and satisfies
$J\gamma_i^T J^\dagger=\gamma_i$ for each Majorana. Transposition here
is complex linear. For a word $W$ of length $k$, reversing the letters
gives $(WJ)^T=(-1)^{k(k-1)/2}WJ$. Consequently $CJ$ is block diagonal,
with complex skew-symmetric part coming exactly from degrees 3 and 7.
Denote its two blocks by $A,B$ and their skew parts by $S_A,S_B$.

On odd words the hopping operator $K(C)=\frac12\sum_i\gamma_i C\gamma_i$
has eigenvalue $k-5$, so $N=5\,\mathrm{Id}+K$. Transport $K$ by right
multiplication by $J$. The transported map exchanges the two diagonal
blocks, is Hilbert–Schmidt self-adjoint, and has norm two on the skew
subspace by the two eigenvalues there. The symmetric part contributes
nonnegatively because degrees 5 and 9 have eigenvalues 0 and 4, and
degree 1 is absent. Thus, with ordinary Frobenius norms,
$$
 E(C)/v\ge5-4\|S_A\|_F\|S_B\|_F. \tag{1}
$$

Let $x_1\ge\cdots\ge x_{16}$ be the singular values of $A$, and put
$u=(\sum_j x_{2j-1}^2)^{1/2}$ and $w=(\sum_j x_{2j}^2)^{1/2}$.
Then
$$
 \|S_A\|_F^2\le\tfrac12\sum_j(x_{2j-1}+x_{2j})^2
 \le\tfrac12(u+w)^2 .
$$
Indeed a complex skew matrix has paired singular values. On each
positive eigenspace of $S_A S_A^\dagger$ of eigenvalue $s^2$ the
antiunitary $z\mapsto S_A\bar z/s$ squares to $-I$, forcing even
multiplicity. Pair $S_A$ with $A$ in the Frobenius inner product.
The result is $\|S_A\|_F^2$ by orthogonality of the symmetric part.
The singular-value trace inequality bounds it by
$\sum_j s_j(x_{2j-1}+x_{2j})$ for paired values $s_j,s_j$.
Cauchy–Schwarz gives the first bound, and the triangle inequality the second.
Define $r,t$ similarly for $B$. By (1),
$$
 E(C)/v\ge5-2(u+w)(r+t).
$$

The squared singular values of $C$ form a probability vector $p$.
Grouping by block and odd/even position in the sorted lists gives
$q=(u^2,w^2,r^2,t^2)$. The entropy chain rule gives $H(p)\ge H(q)$.
The square graph has bipartition $\{u,w\},\{r,t\}$, so the
[ordinary binary cube inequality](../majorana-interval/README.md)
gives
$$
 2\ln2-H(q)\le2-2(u+w)(r+t).
$$
Indeed sum $(\sqrt{q_i}-\sqrt{q_j})^2$ over its four edges.
Since $D(C)/v=\ln32-H(p)$, substitution yields
$$
 d(C)\le 3\ln2-2-[H(p)-H(q)]\le3\ln2-2<2/25 .
$$
A single triple attains the bound by degree three and four equal
nonzero singular values. This proves the maximum, without asserting
uniqueness of the Spin orbit. At equality the binary inequality
requires uniform $q$, the grouping loses no entropy and $E(C)/v=3$.
Thus every maximizer has four equal nonzero singular values and pure
degree three. The five-mode skew argument uses the special transpose
signs and degree multipliers in this size. The tensor counterexample
refutes the combined stability statement at all larger sizes independently
of whether this separate sharp maximum extends.
