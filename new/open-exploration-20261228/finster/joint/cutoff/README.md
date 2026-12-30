# 26 · A finite upper cutoff for the entire balanced problem

[Finite alternative](../../support/rank/README.md) · [Index lower bound](../rank/README.md) · [Two-block formula](../../support/codes/README.md) · [Exact arithmetic](check.py) · [Independent floor proof](replay.py) · [Cap data](sizes.csv) · [Lean](Cap.lean)

## 1. Main statements at the crossing

* For arbitrary balanced spectra with **unrestricted** radius–orientation dependence, a strict defeat of W occurs if and only if there is a stationary positive definite witness on **11 through 79,099,391** trace-one shapes. Every such witness has a single squared radius at each oriented plane. There is a quantitative modulus of continuity below.
* For a single Clifford star the upper bound is **6,064**. In the narrower range $1\le a\le5/2$ it is 567, or 619,838 for general balanced orientations. No angular moment assumption is needed.
* For genuinely split spectra there is a **weighted count** depending on the gap between the positive and negative groups. This gives an explicit cutoff when the relative gap is uniformly positive. The count can lose all its force on interleaved spectra.

These are finite reductions. The bounds are large, and no enumeration at those sizes has been made. They count the size needed for a strict failure, not the cardinality of every admissible or minimizing law.

Use $X$ equal to four times a trace-one shape, $C$ the actual crossing kernel and $c$ its average. Thus $c=64(S+\kappa T)/(1+4\kappa)$. By Report 19 any strict failure admits a finite one with $C$ positive definite and $Cp=c\mathbf1$ for positive probability weights p, $c<47/50$. This follows by truncation, finite approximation and weight minimization with smallest support. Report 23 gives the lower cutoff eleven for all spectra. For balanced spectra $X=I+xU$, $x=\sqrt a\ge1$, such witnesses have $x^2<54/7$. Indeed $\mathbb E a>2$ by the unclipped inequality, and each row has price at least $.14(a-1)(\mathbb E a-1)$. All arguments after this reduction are simultaneous restrictions on that **same** support.

## 2. An index bound in a region of positive real products

For any sublist on which every product $XY$ has real nonnegative eigenvalues, including multiplicities, the matrix of actual costs is the restriction of
$$
 \frac{43}{50}\frac{\operatorname{tr}((XY)^2)}4
 -\frac{18}{25}\frac{(\operatorname{tr}(XY))^2}{16}
 =\frac{17}{100}\operatorname{tr}(\operatorname{Sym}^2 X\,\operatorname{Sym}^2 Y)
 -\frac{13}{50}\operatorname{tr}(\Lambda^2 X\,\Lambda^2 Y).
$$
The identity uses half the sum and half the difference of the two trace expressions for the unnormalized tensor traces. The second term subtracts a Gram matrix. The first is a Gram matrix of Hermitian operators on a complex space of dimension ten, thus has real rank at most 100. A positive definite witness can have **at most 100** points in any such sublist. This is a local statement about the actual price, with no PSD minorant.

## 3. A cap for each shape, including split spectra

Write the smallest positive magnitude as a and largest negative magnitude as b, padding with zeros to two slots of each sign. When $a>b$, let P be the complex two-plane of the positive group. Define
$$
 d_X=(a-b)/(a+b),\qquad
 r_X=\tfrac12\arcsin d_X .
$$
When $a\le b$ take $d_X=r_X=0$ and assign the empty cap. The cap consists of reference complex two-planes whose largest principal angle with P is less than $r_X$. This complex Grassmannian description does not require the six-dimensional identification.

**Lemma.** Two points whose caps intersect have nonnegative real product spectrum.

First suppose X,Y invertible, and write c,d for the analogous positive minimum and negative maximum of Y with positive plane Q. The largest principal angle between P and Q is at most the sum of the two angles via any reference plane. Indeed for each unit vector in P normalize its closest projection into the reference plane and then into Q, and apply the spherical triangle inequality. With $\phi_X=\arctan\sqrt{b/a}$ we have $r_X=\pi/4-\phi_X$, and likewise for Y. Thus every principal angle $\theta$ has
$$
 \cos\theta>\sin(\phi_X+\phi_Y)
 =(\sqrt{bc}+\sqrt{ad})/\sqrt{(a+b)(c+d)} .
$$
Set $t=\sqrt{abcd}$. With the same letters for orthogonal projections,
$$
 Y-tX^{-1}\succeq cQ-d(I-Q)-tP/a+t(I-P)/b .
$$
In principal-angle blocks put $z=\cos^2\theta$. The right side has second diagonal $c(1-z)-dz+t/b>0$ since $ac>bd$. Its determinant times ab is
$$
 -t^2+[(a+b)(c+d)z-ad-bc]t-abcd>0 .
$$
Consequently $H=Y-tX^{-1}$ is positive definite. Write $B=H^{1/2} X H^{1/2}$. Then $XY$ is similar to $B+tI$ and Y is congruent to $I+tB^{-1}$. Both B and Y have exactly two negative eigenvalues. The two positive eigenvalues of B already give two positive entries of $I+tB^{-1}$. Each negative eigenvalue of B must therefore be greater than $-t$. This proves positivity. Fill any missing negative slots by small negative values and take a limit. The strict angle bound persists for sufficiently small perturbations and nonnegative real spectrum is closed. This proves the lemma even at multiple roots.

**Count.** Draw one Haar reference complex two-plane. All supported points whose caps contain it are in a single sublist from §2. Hence for every positive definite list, stationary or otherwise,
$$
 \boxed{\displaystyle
 \sum_X \left(\frac{1-\sqrt{1-d_X^2}}2\right)^4\le100 .}
 \tag{1}
$$
There are no p weights in this count. The weights displayed are probabilities of inclusion of distinct support points under one joint reference.

To verify the volume, span a plane by a standard circular complex Gaussian $4\times2$ matrix with two square blocks A,B along P and its perpendicular. Rotational invariance gives Haar measure. Put $U=A^*A,V=B^*B,T=U+V$. Each of U,V has density proportional to $\exp(-\operatorname{tr}U)$ or $\exp(-\operatorname{tr}V)$ on the positive cone. For a direct derivation let the first column have squared norm h, of density $h e^{-h}$. Decompose the second column in the adapted orthonormal basis. Its coordinates are independent circular normals, the first multiplied by $\sqrt h$ gives the complex off-diagonal and the other contributes an independent exponential squared norm to the Schur complement. The density factor $1/h$ cancels h. The joint density of T,V is therefore constant in V conditional on T on $0<V<T$. The cap requires $V<(\sin^2 r_X)T$ by the Rayleigh quotient on the spanned plane. The volume ratio in the four-real-dimensional space of Hermitian two-by-two matrices is $\sin^8 r_X$. This proves (1).

For balanced shapes $d_X=1/x$. Apply (1) with $x^2\le M$ to obtain
$$
 N\le \left\lfloor1600/(1-\sqrt{1-1/M})^4\right\rfloor .
$$
This proves the first cutoff. It also bounds the positive rank of **any** PSD actual cost support with that separation, by choosing any independent list of Gram vectors. In particular even a continuous minimizer of price at most $.94$ on the balanced space can be compressed to the stated bound by Report 19. In split coordinates $1+R\pm p,1-R\pm q$, the numerator $a-b$ is $2-p-q$. The same uniform cutoff applies whenever $(2-p-q)/(2R-p+q)\ge\sqrt{7/54}$ throughout the support. More generally (1) bounds the count above every positive gap threshold. A sequence of positive definite lists of diverging size must have an asymptotically vanishing fraction above any fixed positive threshold.

## 4. One star

Represent points as $X=I+\Gamma(v)$, $|v|=x$. Use caps on $S^4$ centered at $v/x$ of angular radius $\arcsin(1/x)$. Two directions in a common cap incidence have mutual angle less than the sum of those radii. Hence $1+v\cdot w>\sqrt{(x^2-1)(|w|^2-1)}$. Their price is
$$
 (1+v\cdot w)^2-.86(x^2-1)(|w|^2-1).
$$
The linear coordinates and traceless quadratic coordinates give positive dimensions five and fourteen. The scalar features $1,x^2$ have coefficient matrix with diagonal $.14,1/5-.86$ and off-diagonal $.86$, of negative determinant. Thus the positive index is at most twenty. Integrating the uniform cap with coordinate density $3(1-u^2)/4$ on $[-1,1]$ gives
$$
 \sum_X (2-3t_X+t_X^3)/4\le20,\qquad
 t_X=\sqrt{1-1/x^2}.
$$
This yields the remaining stated bounds. The [integer ledger](sizes.csv) is checked twice by [symbolic calculation](check.log) and [rational enclosure](replay.log).

## 5. A quantitative graph over oriented planes

For a balanced positive definite witness write x,y for the radii, $h=xy$, m for the inner product of the unit bivectors and z the squared exterior product. Write
$$
 Q(x,y)=(1+h)^2-.86(x^2-1)(y^2-1)-c .
$$
The centered kernel $C-c$ is PSD because $Cp=c\mathbf1$. Its diagonal is $Q(x,x)$. Unclipping the two cosine terms gives
$$
 C(X,Y)-c\ge Q(x,y)-(1-m)(2h+h^2(1+m))+h^2 z .
$$
But its upper bound by Cauchy is $P=\sqrt{Q(x,x)Q(y,y)}$. Direct expansion gives
$$
 50(Q^2-P^2)=(x-y)^2[c(7(x+y)^2+100)+36(x^2+y^2)+244h-14(h^2+1)] .
$$
Here $h+1/h<8$ and $x/y+y/x<16/5$ from $1\le x,y\le\sqrt{54/7}$. Thus the bracket is at least $204h$, and $0<Q\le6h$ by expansion. It follows that $Q\ge P$ and $Q-P\ge(x-y)^2/3$. Consequently
$$
 \boxed{(x-y)^2/3+h^2 z\le (1-m)(2h+h^2(1+m)).}
$$
This forces identical radius on duplicate oriented planes. It gives a Lipschitz bound on radius as a function of the bivector on the support, since $2(1-m)$ is squared distance. A proposed defeat need not be a graph before reduction to a minimizing support. The same proof applies to arbitrary balanced supports at a stationary PSD minimum within the same radial cap.

## 6. Meaning of the cutoff

Each fixed-size test uses Hermitian entries, positive weights, polynomial spectral data and positivity of finite matrices. On balanced shapes the two-block formula suffices to express the price with auxiliary real variables for square roots and maxima. A finite disjunction and quantifier elimination over real closed fields therefore give a terminating decision procedure **in principle** for the balanced crossing. This is much too large to call a computational solution. To extend the same argument to all spectra would require control where positive and negative magnitudes overlap, or a different uniform rank argument.

[Lean](lean.log) checks the tensor coefficients, pencil determinant, centered gap and final division. The cap measure and spectral arguments are written proofs.
