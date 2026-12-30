# Analytic audit and a quantitative rigidity theorem

> **Subsequent result.** The global comparison assumed or left open below has been [certified and replayed](../residual/README.md). This report preserves the argument at its original stage.

I audit the argument at [ELEVEN §Proof][11] starting from its supporting inequality. The **only scalar comparison needed below** is the non-strict bound that the proposed normalized kernel is at most the normalized pair cost everywhere on the admissible domain. The proofs here do not certify that comparison. In particular, any remaining gap in the cell estimates leaves the unrestricted minimum conditional. The exact angular calculation, spectral lemmas and fixed-spectrum result below stand independently.

[Rigidity.lean](Rigidity.lean) verifies the constructive inverse spectral test, the normalized spectral distance estimate, the fixed-spectrum gap identity, its sign and its equality alternatives over the reals. It leaves the matrix geometry and measure argument to the proofs below. Tested with Lean and Mathlib v4.36.0 using `lake env lean /absolute/path/to/geometry/Rigidity.lean` in a built Mathlib checkout. The printed axioms are `propext`, `Classical.choice` and `Quot.sound`.

## The exact one-point domain

A point of positive trace $t$ is written as $x=(t/4)N A$ with
$N=\|4x/t-I\|_{HS}>0,\ w=2/N,\ A=wI/2+X$, so $\operatorname{tr}X=0,\ \operatorname{tr}X^2=1$. The positive and negative slots of $A$, padded by zeros to two each, have ordered magnitudes $a_1\ge a_2, b_1\ge b_2$. Use the [source coordinates][coord] for the eigenvalues of $X$, namely $h/2\pm s,-h/2\pm k$ with $s,k\ge0$. Write
$$
 z=s+k,\quad d=s-k,\quad \xi=hz,\quad m=m_2=a_2 b_2,\quad m_1=a_1b_1.
$$
Then $h^2+z^2+d^2=1,\ z\ge |d|,\ h-z\ge |w-d|$. Direct multiplication gives
$$
 4m=(h-z)^2-(w-d)^2,\quad
 m_1+m=(1-w^2)/2-d^2,\quad m_1-m=\xi-wd.
$$
In particular $0<w\le1$. Expansion gives $\operatorname{tr}X^3=3d\xi$ and $\|X^2-I/4\|_{HS}^2=\xi^2+d^2-d^4$.

Here is an if-and-only-if version of the region test. With
$\xi=(1-w^2)/2-d^2+wd-2m$, the closed domain allowing the limit $w=0$ is
$$
 w\ge0,\qquad m\ge0,\qquad 3d^2\le1,\qquad \xi\ge |d|\sqrt{1-2d^2}.
$$
Indeed $h\ge z\ge |d|$ gives the third bound. The function $u(1-d^2-u)$ increases on $[0,(1-d^2)/2]$, giving the fourth at $u=z^2$ compared with $u=d^2$. Conversely take $h\pm z=\sqrt{1-d^2\pm2\xi}$. The smaller radicand equals $4m+(w-d)^2$. Thus $h-z\ge|w-d|$ and $z\ge0$. The same monotonicity gives $z\ge|d|$. Recover $s,k=(z\pm d)/2$. This also proves the source's cut $(w-2d)^2+2d^2\le1$ by $|w-2d|\le h-z+|d|\le h$. Necessity is sufficient for using this cut to discard boxes.

## Products in indefinite signature

The following fills in details of [FOUR §Pair inequality][4] and [NINE §A gap][9]. The proof works without a fixed trace, which matters for inversion and sign reversal. Write $x,y$ for any invertible Hermitian matrices of inertia $(2,2)$, $N=xy$ in this section only, $r_1\ge\dots\ge r_4$ for its eigenvalue moduli, and
$D=a_1b_1a'_1 b'_1,\ d_0=a_2b_2a'_2 b'_2$
using magnitudes for these matrices. Then $\prod r_i=Dd_0$. The form $[v,u]=v^*yu$ makes $N$ self-adjoint.

**Null eigenvector.** If $Nv=\lambda v$ and $[v,v]=0$, then $d_0\le|\lambda|^2\le D$. Apply $x^2\le (a_1-b_1)x+a_1b_1 I$ to $yv$, then its analogue for $y$ to $v$. The linear terms vanish. Both inequalities reverse with subscripts 2. Nonreal eigenvalues give null eigenvectors by self-adjointness. A nontrivial Jordan chain for a real eigenvalue also gives one, since $v=(N-\lambda)u$ implies $[v,v]=[u,(N-\lambda)v]=0$. A real eigenspace with mixed or degenerate form contains a null vector too.

**Extremizing $r_1r_4$.** Hold $x$ fixed and maximize over the compact unitary orbit of $y$. If $r_1=r_2$, the product is at most $\sqrt{Dd_0}$. If a bottom eigenvalue has a null eigenvector then $r_3r_4\ge d_0$, so $r_1r_4\le r_1r_2\le D$. Otherwise the largest eigenvalue in modulus is real and simple and the bottom eigenvalues are real and semisimple, each with definite eigenspace. Here we must treat ties and the indefinite metric.

For anti-Hermitian $H$, vary $y$ by unitary conjugation, so $\dot y=Hy-yH$. Define $P_v=vv^*y/[v,v]$. For a simple real eigenvalue the derivative of its log modulus is
$$
 \frac{v^*y x\dot y v}{\lambda[v,v]}=
 \frac{v^*\dot y v}{[v,v]}=\operatorname{tr}((P_v^*-P_v)H).
$$
At a repeated definite bottom eigenvalue the right derivative for the smallest log modulus in its cluster is the minimum of this expression over its eigenvectors. To see it, enclose that eigenvalue by an isolated small circle and integrate the resolvent to obtain a differentiable projection onto the moving root space. Project a fixed basis and orthonormalize in the definite form $\pm y(t)$, definite by continuity. The restricted matrix is Hermitian. At zero it is scalar, so differentiated basis changes cancel in its compression (use the left eigenvectors $v^*y$). The derivative divided by $\lambda$ has exactly the displayed Rayleigh quotients. The first-order expansion and the Hermitian min-max bound now give the assertion, also for negative $\lambda$. Take the minimum across clusters if both signs tie.

Write $P_1$ for the top projection. At a maximum, in every direction the minimum derivative of the sum of the two logs is nonpositive. The corresponding compact set of real linear functionals therefore has zero in its convex hull by strict separation. Thus $T=P_1+\rho$ is Hermitian for a convex combination $\rho$ of bottom projections. Indeed $\operatorname{tr}((T^*-T)H)=0$ for every anti-Hermitian $H$. Since $T^*=yTy^{-1}$ and $[T,N]=0$ in commutator notation, it commutes with both matrices.

One qualification to [FOUR][4] is important. The individual $P_v$ need not be ordinary positive matrices. For instance $y=\operatorname{diag}(1,-1)$, $v=(2,1)^t$ gives $P_v=\left(\begin{smallmatrix}4&-2\\2&-1\end{smallmatrix}\right)/3$. The required positivity is in the definite metric of **each** bottom eigenspace. Distinct real eigenspaces are form-orthogonal and the projections annihilate the complementary root spaces. Hence $\rho$ is diagonalizable with nonnegative eigenvalues summing to one. Its rank determines which common invariant subspace is isolated by the eigenvalue 1 of $T$.

* Rank one gives a reducing two-plane containing the top and one bottom vector. If both restricted matrices are indefinite, the absolute determinant gives the bound. If both are definite, flip signs independently to make them positive on the plane. Then $a_2a'_2\le r_4\le r_2\le b_1 b'_1$, giving $r_1r_4=a_1a'_1a_2a'_2\le D$. If only one is definite, exchange factors and flip signs as needed so it is $x>0$ there. Write the two restricted spectra of $y$ as $(u,-v)$ and $(U,-V)$. Then $a_2\min(u,v)\le r_4\le r_3\le b_1\min(U,V)$. These bounds follow from the norm bound for the inverse of the first block and, on the second, by sandwiching $-V I\le y\le U I$ between square roots of $-x$. Thus $r_1r_4\le a_1b_1\max(u,v)\min(U,V)\le D$.
* Higher rank isolates the top line. Make both factors positive there. On the complement both have inertia $(1,2)$. The middle eigenvalue of $x-\zeta y^{-1}$ is negative at zero and nonnegative at $\zeta=b_1b'_1$, by restriction to the negative two-plane of $y$. Crossing gives an eigenvalue of $xy$ in this interval. Hence $r_4\le b_1b'_1$, as required.

Inversion gives $r_1r_4\ge d_0$, since reversing factor order preserves the spectrum. The determinant now puts $r_2r_3$ in the same interval.

**Two positive and two negative roots.** Maximize the positive product over the part of the orbit having this property. It is closed since the determinant stays nonzero. The two generalized spectral spaces are form-orthogonal and nondegenerate (move powers of $N-\lambda I$ across the form and use invertibility on the other space). On each, $N$ can be interpolated linearly to $+I$ or $-I$ while $yN$ remains a nondegenerate Hermitian form. Since $yN=yxy$ has inertia $(2,2)$, the positive counts $p,q$ of the two restrictions of $y$ satisfy $p+q=p+2-q=2$. Both are one. A repeated root thus gives a null eigenvector by the preceding argument and the product bound follows directly or by the determinant. Otherwise the four real simple roots stay real with signs unchanged in a neighborhood. The derivative of the log product gives that the sum of the two positive spectral projections is Hermitian as above. Its reducing plane has both factors indefinite by the two inertia calculations, giving the determinant bound. Replace $y$ by $-y$ for the negative pair and use the determinant for the lower bounds.

Consequently there is a partition into two pairs, each real of like sign or conjugate, with both products in $[d_0,D]$. For all real roots of one sign use the size pairing. For a nonreal pair use the null estimate and determinant, and the remaining real pair if present has like sign. To include singular points approximate the **factors** by filling zero slots with small signed eigenvalues. Pass to a subsequence of the bounded paired roots retaining a fixed pairing type, using continuity of the characteristic polynomial. This gives the closed pairing conditions needed for the sign step, including zero products. It does not require every preselected pairing to persist.

## Exact angular Gram verification

The [kernel table][inv] is used in [exactfull.py][full] and [bulk.c][bulk]. The [older test][random] examines a random matrix. [pauli.py](pauli.py) verifies every polynomial coefficient with rational arithmetic and reads no originating code or certificate. The [kernel check](../kernel/check.py) independently reconstructs the mixed component and verifies the radial matrices.

Allow arbitrary traceless Hermitian $X$ in $A=wI/2+X$. Write $M=\operatorname{tr}X^2$, $\tau=\operatorname{tr}X^3$, $E=X^2-MI/4$, $J=XE-\tau I/4$. Let $[u,v]$ denote the kernel pairing $u$ on one side with $v$ on the other, via real Hilbert-Schmidt inner product or ordinary multiplication. Use $[u]=[u,u]$. Write $t,q,g$ for the traces of the first three powers of the product $AA'$. Then
$$
 h_2,e_2=(t^2\pm q)/2,\quad
 h_3,e_3=(t^3\pm3tq+2g)/6,\quad s_{21}=(t^3-g)/3.
$$
Define
$$
 C(a,b,r)=(aMw+bw^3)/2+r\tau/3,
 \qquad L(a,b,c,e)=(aM/12+bw^2/4)X+cwE/2+eJ.
$$
Set $H=L(9,21,7,1),\ D=L(-3,1,-1,1)$,
$s_i=L(6,10,0,0),L(0,24,4,0),L(3,11,7,1)$ in order and
$$
 G=\frac1{1344}\begin{pmatrix}428&-126&8\\-126&147&-84\\8&-84&176\end{pmatrix}.
$$
The exact checks give quadratic features $U,W$ and cubic features $Y,Z$, with ranks 84, 20, 300, 265 respectively, depending only on $X$. Write $V$ for $U$ polarized on $(X,E)$. The identities are
$$
\begin{aligned}
 h_2 &= [(M+5w^2)/2]/10+[3wX+E]/6+[U],\\
 e_2 &= [(-M+3w^2)/2]/6+[wX-E]/2+[W],\\
 h_3 &= [C(3,5,1)]/20+[H]/21+[2wU+V]/2+[Y],\\
 s_{21} &= [C(-1,5,-1)]/20+\sum_{ij} G_{ij}[s_i,s_j]-[H]/21
           +[wU-V]/2+3[wW]/2+[Z],\\
 e_3 &= [C(-1,1,1)]/4+[D].
\end{aligned}
$$
The minus sign in the fourth line stays inside the matrix assembly. No separate positivity of that signed contribution is needed.

Run `python3 pauli.py` here. Use the orthonormal Pauli tensor basis $P_i/2,\ i=0,\ldots,15$, identity first. Multiplication of the unscaled elements gives a power of $\sqrt{-1}$ times the element indexed by bitwise XOR. A trace vanishes unless the XOR of all indices is zero. The script sums all potentially nonzero trace terms, checking cancellation of imaginary coefficients. For the first two lines, subtract the displayed scalar and traceless terms and verify that the remaining real monomial coefficient matrices are independent of $w,w'$ and positive semidefinite. Their Gram factors give $U,W$. For $V$, replace each quadratic monomial $X_iX_j$ in the Gram feature by $(X_iE_j+E_iX_j)/2$ in basis coordinates. This uses the same Gram space as $U$. Now subtract the lower features in the final three lines. The fifth residual vanishes and the third and fourth are again independent of $w,w'$ and positive semidefinite. The verifier tests block membership of every nonzero coefficient, symmetry, and exact rational elimination, requiring any zero pivot to have zero remaining row. A PSD coefficient matrix gives real polynomial features by finite-dimensional factorization.

Specializing $M=1,\ \tau=3d\xi$ and multiplying features by the prescribed scalar monomials gives the six matrix tests. The final F,G,R entries of [the kernel][bulk] use $[X],[1],[E]$ directly. Writing $V_*=34/5$, subtraction in the scalar block is $(V_*/16)[w^2]$, since $N^2w^2=4$. Thus the verified PSD blocks give
$$
 K(A,A')=\frac{V_*}{16}w^2(w')^2+\sum_j[\Phi_j]
$$
for finite-dimensional features. This is a kernel identity. Cross terms can have either sign.

## From a non-strict comparison to quantitative rigidity

Suppose $L_{1/8}(A,A')\ge K(A,A')$ for all admissible pairs, where $L_\kappa=\sum r_i^2-(1/4-\kappa)(\sum r_i)^2$. We do **not** need a description of the contact set or a strict lower bound in any cell for the following implication.

Let $B$ denote the scalar coefficient matrix after subtraction of $(V_*/16)[w^2]$. By the [exact matrix check](../kernel/check.py) it has just one null direction, evaluation of the scalar monomials at $w_*=1/\sqrt2,\ \xi=d=0$. In particular, the coefficient vector $b$ of
$$
 Q=(w-w_*)^2+(2\xi)^2+d^2
$$
lies in its range since the monomials $1,w,w^2,(2\xi)^2,d^2$ occur and $Q$ vanishes there. Consequently $B\succeq cbb^t$ for some $c>0$ by positive definiteness on the range. The matrix check verifies $c=10^{-6}$. The preceding kernel identity therefore holds with $c[Q]$ extracted and the residual still PSD.

For an arbitrary Borel probability measure $\mu$ with finite mean trace $\int t=1$, write $t_+=\max(t,0)$. Then in trace-one units
$$
 \boxed{S+T/8\ \ge\ \frac{17}{640}\left(\int t_+^2\,d\mu\right)^2
    +\frac{c}{256}\left(\int_{t>0}t^2N^2 Q\,d\mu\right)^2.}
$$
Indeed truncate to $t\ge1/R,\ \|x\|_{HS}\le R$ without renormalizing. The cost is nonnegative by Cauchy-Schwarz so discarding other pairs can only lower the integral. Multiply the kernel inequality by $t^2 N^2 (t')^2 (N')^2/256$. All features are bounded and Borel on the truncation, using continuity of the ordered eigenvalues, so residual integrated terms are squared norms. Retain the two displayed terms only. Their integrands before squaring are nonnegative, so monotone convergence gives the stated result even for infinite second moments. This addresses the noncompactness issue left implicit in [ELEVEN][11] and goes beyond the [finite-weight lemma][meas].

There is a distance interpretation. In the eigenbasis defining $h,z$, set $U=\operatorname{diag}(1,1,-1,-1)$. Then $h^2\ge1/3$ and
$$
 \|X-U/2\|_{HS}^2=2(1-h)\le2(z^2+d^2)\le6\xi^2+2d^2.
$$
Since $N/2-\sqrt2=-N(w-w_*)/\sqrt2$, the elementary squared triangle bound gives
$$
 \left\|x-\frac{t}{4}(I+\sqrt2 U)\right\|_{HS}^2
 \le \frac{t^2N^2}{4}Q.
$$
Thus the excess over the supporting constant controls deviation from the required spectrum, even before proving uniqueness of the directions.

Since $\int t_+^2\ge(\int t_+)^2\ge1$, equality forces $t=1$ almost surely. The second term forces $Q=0$ almost surely. Hence the measure is concentrated on $(I+\sqrt2 U)/4$ with traceless Hermitian involutions $U$. This proof avoids deducing facts about a measure-zero diagonal from an almost-everywhere pair statement.

## The fixed-spectrum gap identity and uniqueness

This part is unconditional. It also handles non-atomic measures, extending [FORCED questions 2 and 3][forced] and the [finite-sum Lean proof][fixed]. Use trace-four units for this section. Two traceless Hermitian involutions $U,V$ on $\mathbf C^4$ split simultaneously into two two-dimensional blocks. Indeed the unitary $UV$ has its nonreal eigenspaces paired by $U$ with conjugates, producing two-planes with both traces zero. On the remaining $\pm1$ eigenspaces the two operators commute. Joint signs $++$ and $--$ have equal multiplicities, as do $+-$ and $-+$, by the two trace equations. Pair them. Thus on each block $UV+VU=2c_i I$, $-1\le c_i\le1$. The product $(I+\sqrt2 U)(I+\sqrt2 V)$ there has determinant 1 and trace $2(1+2c_i)$. Its two eigenvalue moduli sum to $2+4p_i$ with $p_i=\max(c_i,0)$, including double roots.

Set $b_i=\max(-c_i,0)$, $P=p_1+p_2,\ B'=b_1+b_2,\ C=c_1+c_2$. Direct expansion gives
$$
\begin{aligned}
 L_{1/8}&=2+12C+4(C^2+c_1^2+c_2^2)+R,\\
 R&=6(p_1-p_2)^2+4\big((2-B')B'+\sum_i b_i(1-b_i)+2PB'\big)\ge0.
\end{aligned}
$$
Let $F(U)$ be the restriction of $U\otimes U$ to the symmetric square of dimension 10. Its trace is 2. Inserting the projector $(I+\mathrm{swap})/2$ gives
$2\langle F(U),F(V)\rangle=(\operatorname{tr}UV)^2+\operatorname{tr}((UV)^2)$.
Using $\operatorname{tr}UV=2C$ and $\operatorname{tr}((UV)^2)=4(c_1^2+c_2^2)-4$, independent sampling gives the exact identity
$$
 \mathbb E L_{1/8}-34/5 =
 6\|\mathbb E U\|_{HS}^2+2\|\mathbb E F(U)-I/5\|_{HS}^2+\mathbb E R.
$$
At equality the mean is zero and $R=0$ on the entire support squared. Indeed $R$ is continuous by the first formula and the trace identities. A strictly positive value would persist on a rectangle of positive mass. Its zero set requires either both cosines equal to $-1$, hence $V=-U$, or both equal and nonnegative. For fixed support point $U$, $\operatorname{tr}(UV)/4$ is positive near $V=U$ and integrates to zero. The only possible negative contribution is the singleton $-U$, so it must have **positive atom mass**. Applying this at $-U$ forces $U$ to be an atom too. For any other axis the common cosine must be zero by testing against both signs, giving anticommutation.

At most five axes are possible. Diagonalize the first as $Z\otimes I_2$. Anticommuting with it makes the second off-diagonal with unitary off-diagonal block, reducible to $X\otimes I_2$ by a block unitary. Every further axis is $Y\otimes H_i$ with $H_i$ a two-dimensional Hermitian involution. If two or more occur, none can be scalar, so their Pauli vectors form an orthonormal set in $\mathbb R^3$. At five axes this is a full frame, unique up to conjugation and sign changes. Explicitly diagonalize the first $H_i$, fix the phase of the next off-diagonal entry, then the last is $\pm Y$. All signs are present.

The same-point cost is 50 and every other cost 2. With at most ten atom weights $p_j$, the total $2+48\sum_j p_j^2$ reaches $34/5$ exactly at ten equal weights. Conversely this frame exists by the same Pauli construction. Its mean size term is $(144+9\cdot16)/10=144/5$ and mean causal term $16/5$. Dividing both by 256 gives $9/80,1/80$. Given the unrestricted scalar comparison, the supporting inequality forces both equalities whenever $T\le9/80$ and $S\le1/80$. The basis change in this statement is unitary.

[4]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/af428fa80610b086ee44f6834c107fb2fcb6ddfc/finster-20261230/FOUR.md#L24-L48
[9]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/af428fa80610b086ee44f6834c107fb2fcb6ddfc/finster-20261230/NINE.md#L44-L59
[11]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/af428fa80610b086ee44f6834c107fb2fcb6ddfc/finster-20261230/ELEVEN.md#L35-L43
[coord]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/af428fa80610b086ee44f6834c107fb2fcb6ddfc/finster-20261230/eleven/AllPoints.lean
[meas]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/af428fa80610b086ee44f6834c107fb2fcb6ddfc/finster-20261230/eleven/Meas.lean
[inv]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/af428fa80610b086ee44f6834c107fb2fcb6ddfc/finster-20261230/eleven/forcedcheck.py#L34-L49
[full]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/af428fa80610b086ee44f6834c107fb2fcb6ddfc/finster-20261230/eleven/exactfull.py#L1-L17
[bulk]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/af428fa80610b086ee44f6834c107fb2fcb6ddfc/finster-20261230/eleven/bulk.c#L1-L5
[random]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/af428fa80610b086ee44f6834c107fb2fcb6ddfc/finster-20261230/earlier/blockcheck.py
[forced]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/af428fa80610b086ee44f6834c107fb2fcb6ddfc/finster-20261230/FORCED.md#L59-L94
[fixed]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/af428fa80610b086ee44f6834c107fb2fcb6ddfc/finster-20261230/earlier/Forced.lean#L18-L107
