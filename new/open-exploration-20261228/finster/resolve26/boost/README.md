# 169 · A determinant certificate at the crossing, for arbitrary spectra over all boosted labels

[Exact optimizer and first rival 167](../rigid/README.md) · [Joint count test 168](../cross/README.md) · [Normalization 142](../../closure23/phase/README.md) · [Fixed-spectrum equality](../../geometry/README.md#the-fixed-spectrum-gap-identity-and-uniqueness) · [Certificate](slabs.csv) · [Independent audit](audit.py) · [Lean](Boost.lean)

## 1. The theorem

At $\kappa=7/172$ use the trace-four normalization and iid cost $C$ in 168. Put $\lambda=7/50$ and $d(X)=\sqrt{\det X}$. Write $\mathcal C$ for the integral of C. The physical price $S+\kappa T$ is $(1+4\kappa)\mathcal C/64$.

Use the 42 original labels $(z_i,m_i)$ from 167b, the ten signed axes with $m=1$ and the thirty-two cube signs with $m=3$. Choose **any** $y\in\mathbb R^5$ with $u=|y|^2<2$. Define
$$
 L=1-u/2,\qquad d_i^*=\frac{(m_i-z_i\cdot y)^2}{L}.
$$
These are the exact determinants' square roots after a common Lorentz transformation of $(\sqrt2 z_i,m_i)$ and the Clifford lift. Indeed the last row of a future-preserving Lorentz transformation has the form $(-y/\sqrt{2L},1/\sqrt L)$, and the norm identity forces $|v_i|^2-1=d_i^*$ at the transformed site. This includes arbitrarily large boosts, all directions and all the branches in 167.

**Theorem.** Suppose the part of a trace-four law with $d<47/7$ consists of atoms injectively assigned to the 42 labels, subject only to $d(X_i)\ge d_i^*$. Allow any remaining population, including a continuous law, on $d\ge47/7$. All orientations, both spectral splittings, weights and correlations between these data are arbitrary. Then
$$
 \boxed{\mathcal C\ \ge\ 47/50 + (729/4000000)u.}
$$
Equality with $47/50$ is possible precisely for W up to common unitary, with $y=0$. This also excludes cheaper arbitrary-trace laws when their trace-normalized positive part satisfies the test, by the trace-square reduction of 142. Specifically discard nonpositive traces, weight the remaining shapes by trace squared and normalize. The removed costs are nonnegative and the total squared-trace factor is at least one by the mean trace constraint. If this second moment is infinite use truncations with factor eventually above one. Equality requires trace one almost surely.

This proof works with the diagonal and the determinant floor. It does **not** require individual cross contacts to persist after changing spectra. The one-site restriction below $47/7$ counts atoms, not just distinct spectra. It cannot be dropped by merging atoms at equal determinant.

## 2. A sharp scalar diagonal bound

For every admissible trace-four shape,
$$
 C(X,X)-\lambda d(X)^2\ \ge\ 4(1+d(X)).
$$
Equality holds precisely for spectra $(1+a,1+a,1-a,1-a)$, $a\ge1$. Indeed, if $\xi$ is uniform on its four eigenvalues, the left side is
$$
 (1-\lambda)\operatorname{Var}(\xi^2)+\lambda\big((E\xi^2)^2-d^2\big)
$$
We control both terms. Write the eigenvalues as $(1+a)\pm s$ and $(1-a)\pm t$, with $a\ge1,\ |s|\le1+a,\ |t|\le a-1$, padding by zeros if necessary. Then
$$
 E\xi^2=1+a^2+(s^2+t^2)/2,\qquad d=\sqrt{((1+a)^2-s^2)((a-1)^2-t^2)}\le a^2-1.
$$
Consequently $(E\xi^2)^2-d^2\ge(2+d)^2-d^2=4(1+d)$, strictly with any splitting. Also
$$
 \operatorname{Var}(\xi^2)-4(1+d)
 =4(a^2-1-d)+2((a+1)^2+a)s^2+2((a-1)^2-a)t^2+(s^2-t^2)^2/4.
$$
If $a=1$ then $t=0$. Otherwise $a^2-1-d\ge(a+1)t^2/(2(a-1))$ by $\sqrt{1-x}\le1-x/2$. The resulting coefficient of $t^2$ is $2(z^2-z+2/z)>0$ with $z=a-1$ (split at $z=1$). This proves the bound with rigidity.

## 3. The population inequality

Put
$$
 r=7/54,\quad c=27/100,\quad R=1+d,\quad h=[1-rR]_+,\quad G_0=5(1-2r)^2=2000/729.
$$
Sum over atoms with $d<47/7$ to define $G=\sum h_i^2/R_i$, and let $A=E d$. More generally the following argument works for any law supported on a countable atomic part below the threshold and arbitrary remaining part, provided $G$ is finite. Write $p_i$ for the actual atom masses. The determinant bound $C(X,Y)\ge\lambda d(X)d(Y)$ holds by AM–GM. The diagonal bound and independence yield
$$
 \mathcal C\ \ge\ \lambda A^2+4\sum_i p_i^2 R_i
 = \tfrac{47}{50}+\lambda(A-1)^2+4c^2(G_0-G)
   +4\sum_i R_i(p_i-c h_i/R_i)^2
   +8c\, E[rR-1]_+ . \tag{1}
$$
The identity follows by expansion and $Eh=1-r(1+A)+E[rR-1]_+$. Infinite cost needs no check. Otherwise $A$ is finite, and the squares are summable by the diagonal bound and the hypothesis on G. Thus any strict improvement requires $G>G_0$ or failure of the atomic condition. The fully balanced D law has $G=16(1-5r/2)^2/(5/2)>G_0$ and $\mathcal C=47/50$. This shows why the test alone cannot decide the unrestricted question. It simply drops all cross excess above the determinant floor and some diagonal information.

The summand $h^2/R$ decreases strictly with d below the cutoff and is zero after it. Our theorem follows if
$$
 G^*(y)=\sum_{i=1}^{42}\frac{[1-r(1+d_i^*)]_+^2}{1+d_i^*}\le G_0-u/1600. \tag{2}
$$
At $u=0$, equality $G=G_0$ requires all ten word labels and $d=1$ on each. Then equality of the squares in (1) forces $p_i=1/10$ leaving no further mass. Equality on the diagonal requires balanced spectra. Equality off diagonal requires equal product moduli since $\lambda>0$ and the variance and AM–GM terms are nonnegative. Hence every off-diagonal price, including S and T separately, is the word value. The [fixed-spectrum equality theorem](../../geometry/README.md#the-fixed-spectrum-gap-identity-and-uniqueness) forces W up to unitary. Conversely W realizes equality.

## 4. Reducing all boost directions to two scalar inequalities

Define
$$
 g(L,b)=\frac{[1-r(1+b^2/L)]_+^2}{1+b^2/L}.
$$
This is increasing in L and decreasing in $|b|$, in the weak sense. The word part is the sum of five pairs $g(L,1-x)+g(L,1+x)$ with $x=|y_i|$. For each antipodal sign pair only $g(L,3-s)$ can contribute, where $s=|z\cdot y|$. We use
$$
 s^2\le5u,\qquad \sum_{\rm 16\ pairs}s^6\le16\cdot(241/25)u^3 .
$$
The sixth moment bound is exact. At fixed squared norm the Rademacher sixth moment is maximized with all five squared coordinates equal. Holding the other signs fixed, the two-coordinate symmetric random sum has fixed second moment and fourth and sixth moments increasing in the product of the two squared coordinates. In detail these latter moments are $B^2+4D$ and $B^3+12BD$ for $B=a^2+b^2,D=a^2 b^2$. Expanding after adding the other coordinates increases the sixth moment strictly when an unequal pair is equalized in squared size. Compactness gives the maximum. With equal coordinates the absolute sign sums have counts $1,5,10$ at $5,3,1$ among the 16 pairs. Hence the factor is $(5^6+5\cdot3^6+10)/(16\cdot5^3)$.

### Small parameters

When $u\le1/36$, $3-\sqrt{5u}>\sqrt{47/7}$, so there is no sign contribution. On words no clipping occurs. Write $C_0=u/2$, $D_0=1+L$ and $p=x^2$. The reciprocal part of the word pair is
$$
 \frac{2L(D_0+p)}{(D_0+p)^2-4p}.
$$
Its increment from p zero is at most $p(D_0+2C_0)/(2D_0)$. Indeed the combined numerator of the difference is $2Lp(D_0+2C_0-p)$ and the denominator is $D_0(4L+(p-C_0)^2)$. Adding the linear-in-R part $r^2R$ of each clipped expression and summing yields
$$
 G^*-G_0\le C_0\left(\frac{-3+C_0}{1+L}+\frac{14r^2}{L}\right)\le -u/2.
$$
For the last estimate use $0\le C_0\le1/72$ and $71/72\le L\le1$.

### The rational slabs

For $1/36\le u<2$, [32 rational intervals](slabs.csv) cover the entire squared-radius range with matching endpoints. In each row write $[l,b]$ for the slab, $L_*=1-l/2$, $\sigma$ for slope, p for price. The two scalar sufficient tests are
$$
 \begin{aligned}
 5(g(L_*,1-x)+g(L_*,1+x)-\sigma x^2)+\sigma b+p
   &\le G_0-b/1600,\qquad 0\le x\le3/2,\\
 16(241/25)b^3 g(L_*,3-s)&\le p s^6,\qquad 0\le s\le3,\quad s^2\le5b.
 \end{aligned}
$$
The first bound sums by $\sum x_i^2=u$ and $\sigma\ge0$. The second bound also covers $s>3$ by monotonicity away from 3 if this range is needed. In that case the test at $s=3$ is included. The sixth moment inequality bounds the total cube contribution by p. Together these give (2).

Only the last slab $[193/100,2]$ replaces the second test. Order the sixteen absolute projections decreasingly, choosing the representative signs to give nonnegative inner products. The second largest is at most $2\sqrt u<2.83$, since averaging any two distinct signs gives norm at most two. The third largest is at most $\sqrt{3u}<5/2$ since among three different signs two have Hamming distance at least two. Here $L\le7/200$ and $g(7/200,1/2)=0$. Thus the entire cube contribution is at most $g(7/200,0)+g(7/200,17/100)<57/50$, the last price.

## 5. Replay and scope

[prove.py](prove.py) builds the scalar certificates by exact rational subdivision. Its search checks strict word slack, with the quantitative lower bound then certified independently. For each x cell $[a,b']$, replace $|1-x|$ by its distance minimum, $1+x$ by $1+a$, and $x^2$ by $a^2$. For an s cell up to 3 use $3-b'$ and $a^6$. [audit.py](audit.py) independently reads the slabs and uses integer products on a uniform mesh of each recorded depth. It verifies every word bound with the stated $1/1600$ margin and every required cube bound, including the terminal combinatorial test. Exact counts and the smallest certified ratio are in [audit.log](audit.log). Subdividing the mesh further is unnecessary. No transcendental or binary floating computation enters the acceptance test. [Boost.lean](Boost.lean) checks scalar square completions, the small-radius identities, the sixth moment calculation and the diagonal expansion. The reduction from general laws and the geometric arguments are written proofs.

The search tunes only the radial price and slope after the angular reduction. With m accepted scalar cells, replay takes $O(m)$ rational operations and does not enumerate angular grids or atom weights. This is a fixed-dimensional result. The signs and axes come from the earlier geometry. A common Lorentz parameter, the matrix realization and the iid price belong to this supplied variational problem. The proof neither identifies physical sources nor requires an execution rule.
