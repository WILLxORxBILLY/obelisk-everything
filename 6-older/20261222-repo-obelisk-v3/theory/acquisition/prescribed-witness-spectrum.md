---
title: A Spectral Criterion for the Prescribed Witness
status: proved-theorem
layer: acquisition
sources:
  - theory/acquisition/coactivity-overhead-bound.md
  - theory/acquisition/off-center-witness.md
---

# A spectral criterion for the prescribed witness

Let $X+i[G,X]=T=uu^*-vv^*$, let $w=c(G)v$ be the **unnormalized** pullback and set $F=(Xw)^*(X+aI)Xw$. Put $p=(1+a)/2$ and $q=(1-a)/2$.

**Theorem.** For every finite spectrum in $[-h,h]$, every orthonormal complex pair and $a=(1+4h^2)^{-1/2}\ge1/3$,
$$
 F\ \le\ (1+a)a^2\bigl(p-\|w\|^2\bigr).
$$
In particular the prescribed witness works in every dimension whenever $\sum_j |v_j|^2|c(x_j)|^2\ge p$. The criterion depends only on the spectral measure of $v$. It allows arbitrary occupations and phases of $u$ and any number of distinct levels.

## Proof

Use the time Hilbert space with measure $e^{-t}\,dt$ and values in the physical Hilbert space. The map $(Jz)(t)=e^{itG}z$ is an isometry. With $I-T$ acting pointwise, define $R=J^*(I-T)^{1/2}$ and $Q=R^*R$. The integral formula for the resolvent gives $RR^*=I-X$. Since $2\cos\alpha\,g=e^{-i\alpha}k_h+e^{i\alpha}k_{-h}$ and the inner product of these two summands is $a$, one has $\|g\|^2=2(1+a)/(4\cos^2\alpha)=1$. The unit time vector $e(t)=g(t)v$ satisfies $Re=\sqrt2\,w$, since $(I-T)^{1/2}v=\sqrt2\,v$. In particular $\langle e,Qe\rangle=2\|w\|^2$ and $XR=R(I-Q)$. These identities give
$$
 2F=\langle e,Q(1-Q)^2(1+a-Q)e\rangle.
$$

For a real variable $z$ one has
$$
 (1+a)a^2(1+a-z)-z(1-z)^2(1+a-z)
 =(z-1-a)^2\bigl((z-q)^2+a^2-q^2\bigr).
$$
The right side is nonnegative since $a\ge1/3$ implies $a\ge q$. Applying the identity to $Q$ proves the theorem. It also retains the exact remainder:
$$
 2F=2(1+a)a^2(p-\|w\|^2)
 -\|(Q-q)(Q-1-a)e\|^2
 -(a^2-q^2)\|(Q-1-a)e\|^2.
$$
At $a=1/3$ only the first squared norm remains. A counterexample at that endpoint would have to satisfy
$$
 \|(Q-1/3)(Q-4/3)e\|^2 < \tfrac8{27}(\tfrac23-\|w\|^2).
$$

## The endpoint residual

At $a=1/3$, write $s=\|w\|^2$, $L=X+I/3$ and $\zeta=(X+\tfrac23 I)w$. Let $S=(I-T)^{1/2}$, so $Sv=\sqrt2\,v$ and $Su=0$. The sign $F\le0$ is exactly the inequality
$$
 \int_0^\infty e^{-t}\Big\|\sqrt2\,S e^{itG}\zeta-\tfrac49 g(t)\,v\Big\|^2\,dt
 \ \ge\ \tfrac{16}{81}-\tfrac8{27}s.
$$
The two sides differ by $-2F$. In particular the integrand energy equals $\tfrac{16}{81}-\tfrac8{27}s$ when $F=0$.

To see this, expand the integrand. With $U_t=e^{itG}$,
$$
 \int e^{-t}\|SU_t\zeta\|^2\,dt=\langle\zeta,(I-X)\zeta\rangle,
$$
because $\int e^{-t}U_{-t}(I-T)U_t\,dt=I-X$. The cross term uses $Sv=\sqrt2\,v$ and $w=\int e^{-t}g(t)U_{-t}v\,dt$:
$$
 \int e^{-t}g(t)\langle SU_t\zeta,\,v\rangle\,dt=\sqrt2\,\langle\zeta,w\rangle.
$$
The inner product is real. Since $\|g\|=1$,
$$
 \int e^{-t}\Big\|\sqrt2\,SU_t\zeta-\tfrac49 g(t)\,v\Big\|^2\,dt
 =2\langle\zeta,(I-X)\zeta\rangle-\tfrac{16}9\langle\zeta,w\rangle+\tfrac{16}{81}.
$$
Let $\eta=Lw$, so $\zeta=\eta+w/3$ and $Xw=\eta-w/3$. Then $L(Xw)=L\eta-\eta/3$ and
$$
 F=\langle\eta,L\eta\rangle-\tfrac23\|\eta\|^2+\tfrac19\langle\eta,w\rangle,
$$
hence $\langle\zeta,L\zeta\rangle=F+\tfrac43\|\eta\|^2$. Also $I-X=\tfrac43 I-L$, so
$$
 \langle\zeta,(I-X)\zeta\rangle=\tfrac89\langle\eta,w\rangle+\tfrac4{27}s-F.
$$
Substitution cancels $\langle\eta,w\rangle$ and leaves $\tfrac{16}{81}-\tfrac8{27}s-2F$.

The same expansion splits the integrand. On the orthogonal complement of $\mathrm{span}\{u,v\}$ one has $S=I$, while $Su=0$. Therefore
$$
 \sqrt2\,SU_t\zeta=2\langle v,U_t\zeta\rangle\,v+\sqrt2\,P_\perp U_t\zeta,
$$
and the squared norm is the sum of the line along $v$ and the complement of both ports. The component along $u$ does not appear. Checked against the moment form by `test_endpoint_residual_matches_the_witness_form`.

## Factorization of the gap

Let $Q$ act on the time space as above, and let $e(t)=g(t)v$. The moments $\langle e,Q^ke\rangle=2\langle w,(I-X)^{k-1}w\rangle$ for $k\ge1$, together with the residual identity, give
$$
 \int e^{-t}\|r(t)\|^2\,dt-\Big(\tfrac{16}{81}-\tfrac8{27}s\Big)
 =\langle e,\,Q(Q-\tfrac43)(Q-1)^2 e\rangle.
$$
The scalar polynomial is $z(z-4/3)(z-1)^2=z^4-(10/3)z^3+(11/3)z^2-(4/3)z$. It is negative on part of $(0,4/3)$ and positive on $(4/3,2]$, so nonnegativity is not a property of every spectral measure of $Q$. Equality holds when $Qe=(4/3)e$, which is the balanced opposite-endpoint pair: there $s=2/3$ and $F=0$. Thus $F\le0$ at this threshold is exactly
$$
 \langle e,\,Q(Q-\tfrac43)(Q-1)^2 e\rangle\ge0.
$$

## Range in the diameter and negative-port measure

Write $d=(1+\sqrt{1+4h^2})/2$, $r=1/a$, $b_x=h^2-x^2$, and $D_x=(1+b_x)^2+4x^2$. The endpoint overlap satisfies
$$
 |c(x)|^2-p=\frac{b_x(1-d b_x)}{rD_x}.
$$
This gives the witness sign for **all** spectra and ports when $d h^2\le1$, equivalently $0\le\eta\le\eta_0$ for the positive root of $\eta^6+16\eta^2-64=0$. For larger diameters through $2\sqrt2$, any number of levels with $v_j\ne0$ may occupy the bands $h^2-x_j^2\le1/d$. The weighted criterion also covers interior levels whenever the full weighted sum is nonnegative. The [off-center three-level certificate](off-center-witness.md) applies independently of this weighted condition.

## Simultaneous perturbations into arbitrarily many levels

Take $h>0$, fix unit endpoint axes $L,R$ at $-h,h$, and write $E=(L,R)$. Let the two columns $A,B$ of $V$ be arbitrary complex vectors orthogonal to both axes. The frame
$$
 (e_1,e_2)=(E+\epsilon V)(I+\epsilon^2 V^*V)^{-1/2}
$$
has orthonormal columns for all real $\epsilon$. Put $v=(e_1+e_2)/\sqrt2$, $u=(e_1-e_2)/\sqrt2$. Thus different exterior levels can have independent amplitudes and phases in the two ports.

Let $K(x,y)=1/(1+i(x-y))$, $\theta=\arctan(2h)$ and $K_\pm=K(x,\pm h)$. The corrected Rayleigh excess has the expansion
$$
 \frac{(Xw)^*(X+aI)Xw}{\|Xw\|^2}
 =\frac{\epsilon^2}{2a}\sum_j \binom{A_j}{B_j}^{\!*} H(x_j)\binom{A_j}{B_j}+O(\epsilon^4),
$$
where
$$
 H(x)=\begin{pmatrix}
 a^2-|K_+|^2 & a-e^{i\theta}\overline{K_+}K_-\\
 a-e^{-i\theta}K_+\overline{K_-} & a^2-|K_-|^2
 \end{pmatrix}.
$$
Both diagonal entries are nonpositive. With $b=h^2-x^2$,
$$
 H_{12}=-\frac{ab}{1-b+2ih},\qquad
 \det H(x)=\frac{4h^2 a^4 b(2-b)}{(1-b)^2+4h^2}.
$$
Thus every summand is nonpositive through $h=\sqrt2$. For a strictly interior level the form is negative definite except at $h=\sqrt2$, $x=0$. In particular, any nonzero perturbation into strictly interior levels, all off center, has strictly negative excess for sufficiently small nonzero amplitude, in every finite dimension.

To obtain the expansion, write $X=X_0+\epsilon X_1+\epsilon^2 X_2+O(\epsilon^3)$ and $z=(e^{i\theta/2}L+e^{-i\theta/2}R)/\sqrt2$. At zero amplitude $w=\sqrt p\,z$, $X_0 z=-az$, and $X_0$ vanishes on the exterior. The first derivative of $w$ is exterior. Consequently $Xw/(-a\sqrt p)=z-\epsilon X_1z/a+O(\epsilon^2)$. The coefficient of $\epsilon^2$ in the quotient is $z^*X_2z-\|X_1z\|^2/a$. Reflection of all exterior axes commutes with $G$ and exchanges $\epsilon$ and $-\epsilon$, so odd powers vanish.

In the frame $E$, writing $J_2$ for the two-by-two exchange matrix, the second-order endpoint block of $T$ is $(V^*VJ_2+J_2V^*V)/2$. Applying the entry formula for $X$ gives $z^*X_2z=\operatorname{Re}(A^*B)+a(\|A\|^2+\|B\|^2)/2$. The exterior coordinates of $X_1z$ are $-(e^{i\theta/2}K_- B_j+e^{-i\theta/2}K_+ A_j)/\sqrt2$. Combining these formulas gives the displayed matrix. The determinant follows by multiplying its diagonal entries and subtracting $|H_{12}|^2$.

The perturbation calculation alone gives no global sign for finite amplitudes with $\|w\|^2<p$.

## A dimension-independent extension above the overlap cutoff

There is a $\delta>0$ for which the prescribed witness works for **every** finite spectrum and every pair when $0\le\eta\le\eta_0+\delta$. The argument gives existence of this extension.

Write $h_0=\eta_0/2$ and use the scaled spectral variable $y=x/h$ when $h>0$. Let $\mu$ be the probability measure of $v$ on $[-1,1]$. In the scalar time Hilbert space define
$$
 f_h(y)=c(hy)k_{hy},\qquad \bar f=\int f_h\,d\mu,\qquad
 C=\int (f_h-\bar f)(f_h-\bar f)^*\,d\mu .
$$
In these expressions $c,g,p$ depend on $h$. The squared remainder $N=\|(Q-1-a)e\|^2$ satisfies
$$
 N\ \ge\ 4\|\bar f-pg\|^2+2\big(\operatorname{Tr}C-\lambda_{\max}(C)\big).
$$
Indeed $Qe=\sqrt2(I-T)^{1/2}Jw$. Its $v$-component is $2\bar f$ and its $u$-component vanishes. Projecting $Jw$ onto the orthogonal physical complement of $v$ leaves a vector whose time covariance is $C$. Removing the single further physical direction $u$ subtracts at most $\lambda_{\max}(C)$ from its squared norm. This follows by writing the time functions of its coordinates as the columns of a matrix operator $A$, so $AA^*=C$ and $\|A\|^2=\lambda_{\max}(C)$. This proves the estimate.

Suppose there were counterexamples with $h_n\downarrow h_0$. Set $S=[-1/2,1/2]$. At $h_0$ one has $d h_0^2=1$. The scalar formula for $|c(hy)|^2-p$ shows that for all sufficiently large $n$ it is nonnegative outside $S$, since $d h_n^2(1-y^2)\le3d h_n^2/4$ there. Its negative part on $S$ is bounded uniformly by numbers $e_n\to0$ by continuity. Hence
$$
 0<p_n-\|w_n\|^2\le e_n\mu_n(S).
$$
At $h_0<\sqrt2$ the coefficient $a^2-q^2$ is strictly positive. The exact remainder identity and $F_n>0$ give $N_n\le K e_n\mu_n(S)$ with $K$ fixed.

Pass to a weakly convergent subsequence of the probability measures. The functions $f_{h_n}$ converge uniformly in Hilbert norm to $f_{h_0}$ on the compact interval. The means therefore converge in norm and the covariances in trace norm. For the latter statement, the functions $f_{h_0}(y)f_{h_0}(y)^*$ are trace-norm continuous. They can be uniformly approximated by finite sums of continuous scalar functions times fixed operators using a partition of unity.

Since $N_n\to0$, the limiting measure satisfies $\int f_{h_0}(y)\,d\mu=p_0g_0$. The endpoint identity
$$
 p g=\tfrac12\big(c(-h)k_{-h}+c(h)k_h\big)
$$
follows from $c(\pm h)=\sqrt p\,e^{\mp i\alpha}$ and $\cos\alpha=\sqrt p$. The time functions on both sides are continuous. Equality on the positive time axis determines all moments at zero of the compactly supported complex measure $c(h_0y)\,d\mu$, hence determines the measure by polynomial approximation. As $c$ is nonzero, $\mu=(\delta_{-1}+\delta_1)/2$.

Its covariance has rank one with a strictly positive top eigenvalue. Its leading line is spanned by $f_{h_0}(1)-f_{h_0}(-1)$. The leading projections of $C_n$ converge in operator norm to that line's projection by the positive spectral gap. On $S$, the distance from $f_{h_0}(y)$ to the span of the two endpoint exponentials has a strictly positive minimum by linear independence of three exponentials and compactness. Consequently the distance from $f_{h_n}(y)-\bar f_n$ to the leading line of $C_n$ is uniformly bounded below on $S$ by some $b>0$ for all large $n$. Integrating its square gives
$$
 N_n\ge 2(\operatorname{Tr}C_n-\lambda_{\max}(C_n))\ge 2 b^2\mu_n(S).
$$
A counterexample must have $\mu_n(S)>0$ by the overlap deficit. This contradicts $N_n\le K e_n\mu_n(S)$, proving the extension.

The [four-level certificate and its stability estimate](four-level-witness.md) give a different all-diameter result for arbitrarily many interior levels in two specified neighborhoods.

At $a=1/3$ the [critical remainder calculation](critical-witness-remainder.md) gives the sharp small-deficit law, proves the sign for squared overlap at most $1/2$, and reduces a sufficient global test to a fixed quartic on a moment set.
