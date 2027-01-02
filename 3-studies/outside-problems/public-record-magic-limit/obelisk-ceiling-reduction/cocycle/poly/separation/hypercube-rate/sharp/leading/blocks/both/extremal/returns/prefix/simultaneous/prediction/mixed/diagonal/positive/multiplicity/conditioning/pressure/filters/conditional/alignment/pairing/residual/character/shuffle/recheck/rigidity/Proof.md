# A uniform separation from the flat Gram optimum

Let $r$ be odd, $M=2^{r-1}$, and let sites and centers be the two parity classes of the $r$-cube. Put $S=A/\sqrt r$ for the site-by-center incidence block and denote its polar factor by $U$. The symmetric dilation of $S$ is $D$. Define
$$
 m=M^{-1}\operatorname{tr}|S|=2^{-r}\sum_{l=0}^r\binom rl|r-2l|/\sqrt r,
 \quad Q_j=\prod_{i\sim j} Z_i,\qquad
 \beta=\frac1{M\sqrt r}\sum_{i\sim j}\langle-\mathrm iY_i Q_j\rangle.
$$
Here $|S|=(S^T S)^{1/2}$. The [previous argument](../Barrier.md) identifies $1/m$ as the exact flat cross-Gram optimum and proves strictness at fixed dimension. The new result excludes even asymptotic saturation.

**Theorem.** Take $K=2^{1000000}$. For every odd $r\ge(16K)^2$ and every physical state,
$$
 \boxed{m|\beta|<1-2^{-4000001}.}
$$
Consequently the limsup of the flat operator norm in this normalization is at most $(1-2^{-4000001})\sqrt{\pi/2}$. The same statement holds after arbitrary vertex switches. This is a qualitative improvement over finite strictness. The quantitative exponent here is deliberately loose.

## 1. Flux on one orbit

By convexity it suffices to treat a pure state. Conjugating by all $Z_i$ changes the sign of the objective, so assume $\beta\ge0$. The eigenvalues of $D$ are $(r-2l)/\sqrt r$ by the cube Walsh basis, with multiplicities $\binom rl$. Thus $U$ is orthogonal and has constant edge entry $m/\sqrt r$ by transitivity and Frobenius pairing. The second and fourth moments are $1,3-2/r$, so interpolation gives $1/\sqrt3\le m\le1$.

Work in the simultaneous $Y$ eigenbasis, where $y\in\{\pm1\}^M$ and $Q_k$ flips the signs on star $k$, giving $y^k$. Use phases making these flips unsigned. Write
$$
 H=S^Ty,\quad L=U^Ty,\quad w_k=-\mathrm i Q_k\psi,\quad
 p(y)=|\psi(y)|^2,\quad J_k(y)=\operatorname{Re}(\overline{\psi(y)}w_k(y)).
$$
Then $J_k(y^k)=-J_k(y)$ and $|J_k(y)|\le |\psi(y)\psi(y^k)|$. For any real test $g$,
$$
 [g,J_k]:=\sum_y g(y)J_k(y)=\tfrac12\sum_y(g(y)-g(y^k))J_k(y).
$$
Normalized list norms and pairings use the average over list indices and the sum over basis outcomes. The cross pairing $[y_i,J_k]$ vanishes off edges. Hence
$$
 d^2:=M^{-1}\sum_k\|L_k\psi-w_k\|^2=2(1-m\beta),\qquad \beta\le2.
$$
Use $a=M^{-1}\sum_k\mathbb E_p |L_k|$. Cauchy–Schwarz gives $M^{-1}\sum_{k,y}|J_k(y)|\ge a-d$.

On an orbit $y,y^k$, write $L_k(y)=v+u$, $L_k(y^k)=v-u$, $u=mH_k(y)$. The residual matrix is $vI+\mathrm iX+uZ$. The first two terms together have singular values $\sqrt{1+v^2}$. Consequently
$$
 \Pr_{k,y}(|H_k|\le t)\le d^2/(1-t)^2\quad (0<t<1).
$$
Here and throughout, a random center is uniform and $y$ has law $p$.

Define $f(h)=3h-4h^3$ on $|h|\le1/2$ and $\operatorname{sgn}h$ outside. Then $|f|\le1$, $|f'|\le3$ and $f'$ is 12-Lipschitz. With $F_j=f(H_j)$,
$$
 M^{-1}\sum_j[F_j,J_j]\ge a-10d.\tag{1}
$$
To verify this, the loss relative to absolute current on $|H|\le1/2$ is at most $2\Pr(|H|\le1/2)\le4d$ by orbit symmetry and $\min(1,4d^2)\le2d$. Elsewhere only wrong signs cost. Order the pair with $u\ge0$, let $A_0,B_0$ be the two amplitude moduli, and let $J_k(y)=tA_0B_0$, $|t|\le1$. Zero amplitudes contribute no current. The residuals projected along the amplitude phases are
$$
 e=(u+v)A_0-tB_0,\qquad e'=(v-u)B_0+tA_0.
$$
If $t<0$, then $2|J_k(y)|\le B_0|e|+A_0|e'|$ by subtraction. Summing the two losses per orbit and using Cauchy–Schwarz costs at most $2d$. Together with $a-d$ this even gives $a-7d$.

## 2. Controlling all neighboring stars at once

Let $T=M^{-1}\sum_{j,k:\,\mathrm{dist}(j,k)=2}[F_j,J_k]$ with ordered pairs. We claim
$$
 |T|\le500rd\qquad(r\ge256,\ d\le1).\tag{2}
$$
A neighboring flip changes $H_j$ by at most $4/\sqrt r$. Expanding the difference in the antisymmetry identity gives a linear part
$$
 M^{-1}\sum_{j,k:\,\mathrm{dist}=2}\sum_{i\sim j,k}
 [f'(H_j)y_i,J_k]/\sqrt r
$$
and a remainder. The pointwise absolute remainder after the half factor is at most $48/r$. It vanishes unless both endpoints have $|H_j|\le3/4$ since the intervening segment must meet the active interval. Using $2|J_k|\le p(y)+p(y^k)$, summing over $\binom r2$ neighbors and applying the small-ball estimate bounds the total by $384rd^2$.

Write $g_i=y_i r^{-1}\sum_{j\sim i}f'(H_j)$. The linear part equals
$$
 r\,M^{-1}\sum_{i,k}S_{ik}[g_i,J_k]
 -M^{-1}\sum_j[H_j f'(H_j),J_j].
$$
The second term is at most $3d$ in absolute value by Cauchy–Schwarz on the active interval. Jensen gives $M^{-1}\sum_i\mathbb E_p g_i^2\le36d^2$. The first term would lose a factor $\sqrt r$ using the raw norm of $S$.

**Cancellation.** The matrix $[g_i,J_k]$ is supported only at distances one and three. A more distant flip leaves every contributing variable unchanged. For $t>0$ form the real site-center block $R_t$ of
$$
 (1+t^2/r)^{r/2}\sin\left(\arctan(t/\sqrt r)\sqrt r\,D\right).
$$
The direction flips commute and square to the identity. Expanding the complex exponential as their product gives entry $(-1)^{(l-1)/2}(t/\sqrt r)^l$ at odd distance $l$. Thus $R=4R_1/3-R_2/6$ equals $S$ at distance one and zero at distance three. Its norm is at most $4\sqrt e/3+e^2/6<4$. Replacing $S$ by $R$ in this pairing is exact. Cauchy–Schwarz now gives $24rd$ for the first term. This proves (2).

## 3. A bounded inverse and a divergent diagonal

Set $B=\min(K,|S|^{-1})$ by spectral calculus, $b=\operatorname{tr}(B)/M$. All diagonal entries are $b$, and all distance-two entries equal some $b_2$ with $|b_2|\le K/\sqrt{\binom r2}\le2K/r$ by the row norm. All more distant entries have zero pairing with $[F_j,J_k]$. Thus (1) and (2) give
$$
 b(a-10d)\le c+1000Kd,\qquad c=\|Bw\|_{\mathrm{list}}.\tag{3}
$$
To bound $c^2$, replace the first $w$ in $\langle w,B^2 w\rangle$ by $L\psi$ at cost at most $K^2d$. By edge transitivity, $UB^2$ has constant edge entry $\operatorname{tr}(|S|B^2)/(M\sqrt r)$. Off edges the real cross pairing vanishes. Therefore
$$
 c^2\le \beta\operatorname{tr}(|S|B^2)/M+K^2d\le2b+K^2d.\tag{4}
$$
This use of the common state permits an inverse weight whose first moment grows while the norm cost in (3) grows only as its square root at small defect.

For completeness, $b\ge100000$ follows by elementary counting. For odd $r$, one central atom of the normalized sign sum has mass at least $1/(2\sqrt r)$, by induction starting at one since the ratio on going from $r$ to $r+2$ is $(r+2)/(r+3)\ge\sqrt{r/(r+2)}$. At $t$ steps from the nearer mode, with $(2t+1)/\sqrt r\le1/2$, the relative mass is
$\prod_{s=1}^t(1-4s/(r+1+2s))\ge1-2t(t+1)/r\ge7/8$.
Each such atom has mass at least $1/(3\sqrt r)$. For $h=2^{-j}$, $2\le j\le1000000$, the band $h\le |s|<2h$ contains at least $h\sqrt r-2\ge7h\sqrt r/8$ atoms and contributes at least $1/8$ to $b$. These bands are disjoint.

## 4. Two complementary bases force a large absolute moment

Repeat the proof with sites and centers interchanged. The simultaneous $Q$ basis is a full Walsh basis relative to the $Y$ labels because $A^T A=I$ over the binary field (odd degree, even common-neighbor counts). In that basis $Y_i$ flips the dual star. Use $+\mathrm iY_i\psi$ for the dual current vector so the objective is unchanged. The same $d,b$ work for the dual absolute moment $a'=M^{-1}\mathbb E_q\|Uz\|_1$, where $z$ labels $Q$ outcomes of law $q$. We prove
$$
 \max(a,a')\ge1/100.\tag{5}
$$

For any orthogonal $V$ let $E_V=\{y:\|Vy\|_1\le M/40\}$. Round $Vy$ to a nearest integer vector $n$. Each rounding error squared is at most half the absolute input since its magnitude is at most both $1/2$ and the absolute input. Thus $\|n\|_1\le M/20$ and $\|y-V^Tn\|_2^2\le M/80$. The signs of $V^Tn$ (break zero ties toward plus) determine $y$ up to a set of at most $M/80$ disagreements. Counting integer vectors and error sets with weight $32^{-1}$ per unit of combined cost gives
$$
 |E_V|\le\left(32^{1/16}\frac{33}{31}\frac{33}{32}\right)^M\le1.37^M.
$$
Indeed $\sum_{n\in\mathbb Z}32^{-|n|}=33/31$ and $1+1/32=33/32$.

Let $P,Q$ project onto these small sets in their respective bases, using $U^T,U$. All transition amplitudes have modulus $2^{-M/2}$. The Frobenius bound gives $\|PQ\|\le(1.37/\sqrt2)^M\le0.98^M<1/10$ for $M\ge128$. For any unit state the two probabilities sum to at most $1+\|PQ\|$. Indeed the map $\psi\mapsto(P\psi,Q\psi)$ times its adjoint has diagonal blocks bounded by identity and off-diagonal blocks $PQ,QP$. The two outside probabilities are at most $40a,40a'$ by Markov. This proves (5).

## 5. Contradiction and scope

If $K^2d\le1$, take the larger absolute moment. Since $100000\le b\le K$, (3) implies $c\ge b/100-11>b/200$, contradicting $c^2\le2b+1$ from (4). Thus $K^2d>1$ and $m\beta<1-1/(2K^4)$.

Row signs can be switched with individual $Z_i$. Column signs can be switched arbitrarily using products of the $Y_i$ since $A$ is invertible modulo two. Thus the conclusion holds throughout the flat switching class. More generally a signing that disagrees with some flat switch on a fraction $\eta$ of edges changes the normalized objective by at most $2\sqrt{e\eta}$ by the [squared response budget](../Proof.md) and Cauchy–Schwarz. The same limsup bound therefore holds whenever $\eta=o(1)$.

The proof works with any cutoff $K\ge1000$ whenever $b\ge100000$, $r\ge256$ and $M\ge128$. No convergence rate assumption on the state is used. For a fully general signing the polar edge coefficients, the inverse filter's distance-two entries and the cancellation operator need not satisfy the symmetries used here. The argument does not upper bound that supremum by the flat value.
