# 179 · A continuous split-spectrum theorem by the second product trace

[Sign blocks and units 177](../sectors/README.md) · [Discrete incidence 178](../sectors/Fifteen.md) · [Bivectors and projection 07](../../structure/planes/README.md) · [Scalar core](Scalar.lean) · [Exact matrices](check.py) · [Measurement cost 180](Nine.md)

## 1. Result

At $\kappa=7/172$ consider the full mean-trace-one problem under the following additional assumptions on the positive-trace part. Use the trace-square probability on trace-four shapes as in 177. Choose any set of **mutually orthogonal unsigned unit simple bivectors** in $\mathbb R^6$. Orthogonal here means zero inner product in $\Lambda^2$, not disjoint planes. There can be up to fifteen. On label i use
$$
 X=I+rH_i+Z,\qquad H_i=H(U_i),
$$
with two sign blocks as in 177, allowing reversal, singularities, arbitrary radius and block rotations. Z commutes with $H_i$ and has trace zero on each block. With conditional expectations set $a_i=E_i r^2,\ V_i=E_i\tau Z^2$, $\tau=\operatorname{tr}/4$. Suppose
$$
 E_iZ=E_i(rZ)=0,\qquad 1+V_i/a_i\le\sqrt{6/5}. \tag{1}
$$
Then
$$
 S+(7/172)T\ge47/2752
$$
with **only W** up to common unitary at equality. All moments may depend on the label. Sign bias, split sizes and orientation within blocks need not be independently chosen. The ceiling is on a conditional second moment. There is no pointwise bound beyond admissibility. For example one can reverse each internal split vector fairly conditional on its size and signed radius, including a sufficiently rare component at maximal splitting.

This and 178 are incomparable. On Pauli axes 178 allows much larger splitting and a small mixed mean. Here the pair wedges can range continuously from zero to one, including arrangements without a common graph of meeting or commuting pairs. Balanced orthogonal labels already followed from [82](../../survivors/union/README.md). The new part is **matrix splitting** and a sharp bound within the scalar comparison below.

## 2. All mixed products

Write $x_i=a_i+V_i-1$, $B(x)=1.06+2x+.14x^2$, $z_{ij}=|U_i\wedge U_j|^2$. We will show
$$
 C_{ii}\ge .94+B(x_i),\qquad
 C_{ij}\ge .94+(-1/4+5z_{ij}/12)B(\sqrt{x_ix_j})\quad(i\ne j). \tag{2}
$$
Here $C_{ij}$ is the independent product price in 177. The kernel $B(\sqrt{x_ix_j})$ is PSD by three monomials. **Using the same mark on both sides is essential.**

On one sign plane use 177 §4 with $y=a-1$ and $m=Er$. Both the u and b vectors vanish. With $h=.59<179/300$, $S_++S_-=2V$, the extra above $2+2y+.14y^2$ is at least
$$
 2m^2+2h(2+y-2|m|)V\ \ge\ 2h(2+y)V-2h^2 V^2.
$$
This exceeds $(2+.28y)V+.14V^2$ for $V>0$ since $V\le(1+y)/10$. Equality requires no splitting and $m=0$.

For distinct labels omit subscripts, use primes for the second site and write $q=\sqrt{x x'}$, $P=E\tau(XYXY)$ and $z=z_{ij}$. Then
$$
 E\tau(XY)=1,\qquad P\ge 2-q^2+2aa'z\ge 2-q^2+\tfrac53(1+q)^2z. \tag{3}
$$
Indeed at zero splitting the second trace is $2-(a-1)(a'-1)+2aa'z$ by the two cosines $\pm\sqrt z$ in [16](../../support/codes/README.md). To bound the change put $A=X-I,\ A'=Y-I$. The quadratic terms gain $V+V'$. The terms in $E\tau(A^2 A')$ and its reverse vanish since $E A^2$ is a combination of I and $H_i$, orthogonal to $E A'$. The quartic term in which either site contributes exactly one Z vanishes by $E(rZ)=0$. The two-remainder terms at a single site cost at most $Va'+V'a$ by trace Cauchy. The last term costs at most $E\tau(Z^2Z'^2)=VV'$ since the two squares are block scalars. This gives the first bound. For the second use (1) and $(1+x)(1+x')\ge(1+q)^2$.

Here is the scalar loss calculation. As in 177 and 178 we have
$$
 C_{ij}\ge F(q,P):=\max\{.14,\ 1-1.72q^2,\ .14P,\ .32P-.18q^2\}.
$$
The first two use Jensen on the first trace and $E z_X\le x$ for the paired spectral mark of 177 by AM–GM. The last uses $E\sqrt{\det X\det Y}\le(a-1)(a'-1)\le q^2$. No conditional coupling is introduced. For every $P\ge2-q^2$,
$$
 \boxed{\quad F(q,P)\ \ge\ .94+\frac{B(q)}{4(1+q)^2}(P-3-2q).\quad} \tag{4}
$$
Substitution of (3) gives (2).

**Proof and exact boundary check.** The right-hand slope lies strictly between zero and .32. For $0\le q\le1/10$ keep just the second and fourth lines in F. Their intersection at $P=(100-154q^2)/32$ minimizes the gap for that pair of lines. The gap there times $3200(1+q)^2$ is
$$
 86+1880q+1955q^2-3084q^3-4965q^4>0 .
$$
For $1/10\le q<1$ take just the fourth line at $P=2-q^2$. The gap times 100 is $(1-q)(93q-7)/2$. At $q=1$ it vanishes only at $P=1$. For $q>1$ keep the first, third and fourth lines on the whole real line in P. Their maximum minus the target attains its minimum at 1 or $q^2$. The two gaps times 100 are respectively
$$
 \frac{(q-1)(7q+27)}{q+1},\qquad
 \frac{(q-1)(21q^2-30q+29)}{2(q+1)} .
$$
Both are strictly positive. [Lean](Scalar.lean) checks these sign steps after clearing denominators.

**Sharp loss threshold.** One cannot replace $5/3$ by a smaller positive coefficient $\gamma$ in the last lower bound of (3) and deduce (2) just from that bound and F. Set $P=1,\ z=(q^2-1)/(\gamma(1+q)^2)$ for $q>1$. Then $F=.14$. The desired gap divided by $q^2$ tends to $.14(1/4-5/(12\gamma))<0$ for $1<\gamma<5/3$. Smaller coefficients only weaken the premises. For $\gamma=8/5$ the script gives finite violating inputs. This is sharpness of the relaxation, **not** of the spectral hypothesis. Such large radii and such small P need not be compatible with low determinant cost.

## 3. Common law and equality

The angular matrix in (2), with diagonal 1, is the restriction of
$$
 G(U,V)=\tfrac54\langle U,V\rangle^2+\tfrac5{12}|U\wedge V|^2-\tfrac14 .
$$
It is PSD on all simple unit bivectors by [07](../../structure/planes/README.md). Explicitly it is $5/3$ times the Gram of the residuals of $UU^t$ after orthogonal projection off the operators $L_A(v\wedge w)=Av\wedge w+v\wedge Aw$ for symmetric A. Thus summing (2) on one population of masses w leaves a nonnegative sum of three squared norms. The proof tests actual joint moments, rather than transporting independent pairs to a fictitious common star.

At equality every occupied diagonal forces balanced spectra and zero mean signed radius. Distinct occupied axes have $P=q=1$ and $z=0$. They correspond to mutually anticommuting generators. In this set G has off-diagonal $-1/4$, so PSD limits the set to five and zero energy on the constant radial feature forces exactly five with equal weights. Now on independent distinct labels the hinge in 16 must vanish a.s. since $q=1$ and the determinant floor already gives .14. Thus $(r^2-1)(r'^2-1)\ge1$ a.s. and it has mean one. Independence forces deterministic $r^2=2$ throughout. The zero signed means give W. Restore physical trace as in 177.

## 4. An unrestricted separating test

For **any** finite or measurable label assignment (independent kernels conditional on the individual draws), choose proxy unit simple planes $U_i$ and nonnegative marks $x_i$ with integrable B features. The conditional lower comparison
$$
 \ell_{ij}=\max\{.14h^2,h^2-1.72 b_i b_j,.14P,.32P-.18e_i e_j,J_{ij}\}
$$
uses $h=E\tau(XY)$, $b_i=E_i z_X$, $e_i=E_i\sqrt{\det X}$ and the mixed J of 177. Its ingredients are one-site moments through degree two of X and $|X|$, and scalar spectral readings. Define $D_{ij}=\ell_{ij}-.94-G_{ij}B(\sqrt{x_i x_j})$. Then
$$
 L-.94\ge E D_{ij} + E[G_{ij}B(\sqrt{x_ix_j})] .
$$
The last term is the explicit sum of squared feature means. This is useful as a **sufficient** test for nonnegative price by retaining the signed discrepancies, or by checking their nonnegativity entrywise. The proxy cancels if one simply sums all entries. There is no unrestricted claim about the sign of that sum. In §2 the conditional test succeeds with no root solving even for continuously split populations. [181](Collision.md) exhibits a price-raising law where a bottleneck remains even with fifteen arbitrary labels and enhanced off-diagonal access, for the specified J method.

Given n atoms and k fixed labels with spectral data, computing the conditional moments and all these tests takes $O(n+k^2)$ arithmetic operations for deterministic labels in dimension four, with $O(k)$ storage if the matrix entries are streamed. Dense probabilistic assignments may cost $O(nk)$ to read. The analysis supplies neither a free assignment nor a physical commutator meter.
