# 110 · Every site must minimize against its inverse matching partners

[Compact sign equivalence, 72](../../consistency/charge/README.md) · [Minimal lists, 91](../../population/correspondence/README.md) · [Inverse matching, 103](../../matching/inverse/README.md) · [Ten-point theorem, 23](../../joint/rank/README.md) · [Balanced pair formula, 16](../../support/codes/README.md)

**A global necessary condition on an unrestricted defeat.** Suppose some independent population beats the lower crossing. There is then a smallest-size defeating list on which each site minimizes a different linear potential over the *entire* matrix domain. The coefficients come from one inverse coupling on this same list. Each potential excludes the site being tested. The result forces an interaction of positive cost above the determinant floor or a defective product at every nonsingular site. No radius, splitting, graph or orientation hypothesis enters the theorem. The conditions below still allow unknown lists. The crossing remains open.

## 1. Select a determinant extremum

Use the compact domain of 72. Equivalently evaluate the homogeneous kernels on any representatives X with nonnegative trace, at most two eigenvalues of each strict sign and $X\ne 0$. Write $\tau=\operatorname{tr}/4$,
$$
 C(X,Y)=.215\sum r_j^2-.045(\sum r_j)^2,\qquad
 K(X,Y)=C(X,Y)-.94(\tau X)^2(\tau Y)^2,\qquad
 k(X,Y)=\frac{K(X,Y)}{\sqrt{H(X)H(Y)}},\quad H(X)=K(X,X)
$$
where the $r_j$ are all product eigenvalue moduli with multiplicity. Here $H>0$. Indeed for $\tau X>0$, scale to $\tau X=1$ and use $C(X,X)\ge .86 V\ge3.44$ from 23, where V is the variance of the four squared eigenvalues. For zero trace $C(X,X)\ge.14(\tau X^2)^2>0$. Thus k is continuous on the compact domain, unchanged by positive scaling in either argument, with diagonal one. Positive diagonal congruence preserves existence of a negative probability quadratic by rescaling weights and renormalizing. To recover a negative law in the original compact K from weights p for k, use masses proportional to $p_i/\sqrt{H(X_i)}$ on compact representatives. Then apply 72.

If the crossing fails, take the least size n of a strictly defeating list by 72. By 23, $n\ge11$. Among such lists maximize $-\det k$, writing k also for the table. This maximum exists. Indeed by 91 every such table has negative determinant, positive definiteness on the zero-sum subspace and positive semidefinite proper principal blocks. The argument of 91 applies directly to the normalized table. Take a maximizing sequence and its compact limit, including a convergent subsequence of minimizing weights. The limiting determinant is strictly negative. A possibly boundary limit p still satisfies $kp=0$ if the minimum tends to zero. This follows from $k_m p_m=c_m\mathbf1$ at every interior minimum. Invertibility rules it out. Hence the limit strictly defeats the target.

Let $R=-k^{-1}$. By 91 it is symmetric, entrywise nonnegative, strictly positive off the diagonal. With $s=1/(\mathbf1^\top R\mathbf1)$, $Q=sR$ is the matching coupling of 103 and $p=Q\mathbf1$ gives independent excess $-s$ for k. No label has zero trace because a zero-trace row is nonnegative. The original independent price is distinct from evaluating the kernel on matched pairs.

## 2. The replacement theorem

Fix any i, ordered first. Put
$$
 k=\begin{pmatrix}1&v^\top\\ v&A\end{pmatrix},\qquad
 R e_i=\binom d u,\qquad B=1+d .
$$
Thus $A\succeq0$, $d\ge0$, $u>0$, $u^\top v=-B$, $Au=-d v$ and $u^\top Au=dB$. For any allowed replacement Y set $w_j=k(Y,X_j)$ on the remaining indices, $\alpha=-u^\top w$. Then
$$
 \boxed{\displaystyle \sum_{j\ne i} R_{ij}\,k(Y,X_j)\ \ge\ -1-R_{ii}.} \tag{1}
$$
Equality holds at $X_i$. When $d>0$ equality requires $w=v$. This identifies the price readings on the other labels, without asserting that they identify the source.

Here is a stronger local test, global in the choice of Y. For $\alpha>\sqrt{dB}$ and $d>0$,
$$
 \boxed{\displaystyle
 \frac{\alpha^2}{B}
 + d \left(w-\frac{\alpha}{B}v\right)^\top
      A^{-1}\left(w-\frac{\alpha}{B}v\right)
 \le B.} \tag{2}
$$
For $d=0$ delete the second term and require $\alpha>0$.

**Proof.** Write $k'$ for the replacement table. If $\alpha>\sqrt{dB}$ then the nonnegative vector $(\alpha,u)$ gives quadratic value $dB-\alpha^2<0$ in $k'$. It can be normalized to an independent probability. Thus the determinant ratio $(-\det k')/(-\det k)$ is at most one. In all cases $d=\det A/(-\det k)$. For $d>0$, A is invertible and $u=-d A^{-1}v$. By the Schur complement and orthogonal projection along v in the $A^{-1}$ metric, the ratio equals
$$
 d(w^\top A^{-1}w-1)
 =\frac{\alpha^2}B-d+
 d\left(w-\frac{\alpha}{B}v\right)^\top A^{-1}\left(w-\frac{\alpha}{B}v\right).
$$
For $d=0$ the kernel of A is exactly the line through u since k is invertible. Hence $\operatorname{adj}(A)$ is a positive multiple of $uu^\top$. Expanding both determinants gives ratio $\alpha^2$ since $u^\top v=-1$. This proves (2). For $\alpha\le\sqrt{dB}$ the strict form of (1) is automatic. Otherwise (2) gives $\alpha\le B$ and the stated equality test.

Each normalized off-diagonal row $u/\sum u$ is the conditional partner law given the first label and excluding same-label matches. Equation (1) is linear in the matching coefficients. In particular for any choice of comparison shapes $Y_i$ and arbitrary $a_i\ge0$ the sum
$$
 \sum_i a_i\sum_{j\ne i}Q_{ij}
 [k(Y_i,X_j)-k(X_i,X_j)]
$$
must be nonnegative. This is a one-sided test involving counterfactual shapes outside the list. One cannot demand it of a generic defeating list. Section 4 gives explicit controls for that distinction.

## 3. An inward price that every invertible site must pay

Scale every site to trace four. Write $g_i=\sqrt{\det X_i}$, $H_i=H(X_i)$ and
$$
 F(X,Y)=C(X,Y)-.14\,g(X)g(Y)\ge0.
$$
Indeed $C=.86\operatorname{Var}(r)+.14(\operatorname{mean} r)^2$ and the geometric mean of the moduli is $\sqrt{g(X)g(Y)}$.

Fix an invertible site $X=X_i$ and use $X(t)=X-t\,\operatorname{sign}(X)$ for $0<t<\min|\lambda(X)|$. The sign matrix is traceless since both signs occur twice. The path has constant trace and retains inertia. From (1) and equality at the site,
$$
 \boxed{\begin{aligned}
 \sum_{j\ne i}\frac{R_{ij}}{\sqrt{H_j}}
 [F(X(t),X_j)-F(X,X_j)]
 \ &\ge B(\sqrt{H_i}-\sqrt{H(X(t))})\\
 &\quad +.14(g_i-g(X(t)))\sum_{j\ne i}\frac{R_{ij}g_j}{\sqrt{H_j}} .
 \end{aligned}} \tag{3}
$$
Both terms on the right are nonnegative, with the first strictly positive. In particular the lower right derivative, defined as the limit inferior of the left side divided by t, is at least
$$
 \frac{2B}{\sqrt{H_i}}\left(.86\tau |X|^3-.72\tau X^2\,\tau |X|\right)
 + .07g_i\operatorname{tr}(|X|^{-1})
 \sum_{j\ne i}\frac{R_{ij}g_j}{\sqrt{H_j}}
 \ \ge\ \frac{.28B}{\sqrt{H_i}}\tau|X|^3>0.
$$
Indeed $H=.86\tau X^4-.72(\tau X^2)^2-.94$ here. Differentiate along the path and use $\tau|X|^3\ge\tau X^2\,\tau|X|$ by nonnegative covariance of a nonnegative variable with its square. The same calculation applies throughout the indicated interval. The derivative of g follows by the log determinant formula.

Suppose every product $XX_j$ with $j\ne i$ is diagonalizable and at the determinant floor. Then its four eigenvalue moduli coincide and are positive. If all vanish, diagonalizability gives $XX_j=0$, impossible by invertibility of X. At positive common modulus, each perturbed eigenvalue stays within $O(t)$ of the old spectrum, even for repeated roots. Conjugate by a fixed diagonalizer and apply the row disk bound to the diagonal plus an $O(t)$ matrix. Thus its four moduli differ from the common modulus by $O(t)$. Both the variance and the squared arithmetic minus squared geometric mean are $O(t^2)$ since the latter smooth nonnegative function has zero derivative at a positive constant tuple. Consequently the whole left side of (3) is $O(t^2)$, impossible.

**Every invertible site must therefore meet a different site with $F>0$ or with nondiagonalizable product.** In particular an all-floor list of invertible matrices must have a graph of defective products covering every vertex, with at least $\lceil n/2\rceil$ edges. The finite inequality (3) is stronger than this count. It prices the required response under a perturbation of a single site and remains valid when derivatives of individual product roots are singular.

## 4. Exact controls including the zero inverse diagonal

The [ledger](replacement.csv) contains physical Clifford examples at deliberately **raised targets** replacing .94. These are controls for the selection and exchange argument. None defeats .94. For W use the ten signed axes and for D the sixteen even signs divided by $\sqrt5$, each in one star. Set $X_i=I+\sqrt a\,\Gamma(x_i)$ and replace just the first site by $I+(1-u)\sqrt a\,\Gamma(x_1)$, $u=0,.001,\ldots,.012$.

| Menu | a | Raised target | Defective partners at the first site | Positive steps tested |
|---|---:|---:|---:|---|
| W | 2 | .95 | 8 | Both ratios below one |
| D | 5/2 | .95 | 10 | Both ratios below one |
| loose | 100/49 | 1 | 0 | Both ratios above one |
| face | 100/49 | $4a/9+.14(a-1)^2$ | 0 | Both ratios above one, $d=0$ |

The last two rows use W directions. At each target the original normalized table has diagonal one and constant negative off-diagonal, is strictly defeated by uniform weights, and all proper principal blocks are PSD. In the face case the nine-site blocks are singular. Thus the inverse and matching conditions alone do not imply (1), even on actual matrices. In the two expanded examples (1) fails before any of the indicated finite steps are needed, by the all-floor argument. On W and D the usual adjacent repeated roots are defective, and this simple exclusion does not apply.

The columns give $d=R_{11}$, $\alpha^2/B^2$, the determinant ratio, the last nonnegative term in (2) and the derivative floor in (3) divided by $\sqrt{H_i}$ in the u parameter. The latter equals
$$
 \frac{B(4a+2a\beta(a-1))+2a\beta(a-1)\sum u_j}{H_i},\qquad\beta=.14,
$$
where $u_j$ denotes the entries of the vector in §2. In all sampled replacements $\alpha>0$. A partner ratio squared above one makes the stronger determinant test fail as well.

[First calculation](check.py) · [Log](check.log) · [Independent reader](replay.py) · [Log](replay.log). The first calculation uses pair cosines and exact inverses. The reader constructs the four-by-four Clifford matrices, tests the quadratic equation for each product and recovers both ratios by a rank-one determinant formula. The theorem and its limiting and perturbation arguments are written proofs.

## 5. A one-sided contact inequality on every upper set of balanced radii

If there is a strict **balanced** defeat, repeat the determinant selection within that class. There is then one defeating list satisfying all the following inequalities simultaneously, including on contacts exactly at a clipping boundary. An unrestricted defeating list consisting entirely of balanced points and maximizing the determinant as in §1 also satisfies them. If splits are present the general test (3) still applies, and the formula here cannot simply be used on a balanced sublist while ignoring cross terms.

Write $X_i=I+\sqrt{a_i}H_i^0$ with a traceless Hermitian involution $H_i^0$, and $z_i=\sqrt{a_i-1}$. Retain $H_i=K(X_i,X_i)=4a_i+.14 z_i^4-.94$. Choose any upper set of radii, so that membership of i implies membership of all j with $a_j>a_i$. Ties can be separated freely. Use indicators $l_i$ and move all radii together by
$$
 a_i(t)=a_i(1-t l_i z_i),\qquad t\downarrow0.
$$
For each ordered pair $i\ne j$ put $U=l_i z_i+l_j z_j$. Omit pairs with $U=0$. Let $h=z_i z_j$ and $b=(l_i z_j+l_j z_i)/U$. Crucially $0\le b\le1$ by the upper-set property. For each of the two cosines c of [16](../../support/codes/README.md), set
$$
 x=1+\sqrt{a_i a_j}\,c,\qquad r=\max(h,|x|),\qquad
 w=(1+b)\mathbf1_{x\ge h}-(1-b)\mathbf1_{x<-h}.
$$
Use bars and covariance for uniform averaging on the two cosines. The demand is
$$
 \boxed{\begin{aligned}
 \sum_{i\ne j}\frac{R_{ij}U}{\sqrt{H_i H_j}}
 \left(\overline{rw}+.72\operatorname{Cov}(r,w)\right)
 \ \ge\ &
 \sum_i(1+R_{ii})\,\frac{l_i z_i a_i(4+.28z_i^2)}{H_i}\\
 &+\sum_{i\ne j}\frac{R_{ij}U}{\sqrt{H_i H_j}}
 \big(F_{ij}+b(\bar r-h)+.14h(h+b)\big).
 \end{aligned}} \tag{4}
$$
Here $F_{ij}=F(X_i,X_j)$. When the set contains any positive z, the first term on the right is strictly positive. If no incident cosine has $x\ge h$ the left side is nonpositive. Indeed then $w=-(1-b)\mathbf1_{x<-h}$ and r equals h outside this event and exceeds it inside. Thus a positive-side interaction is necessary, even allowing an arbitrary number of negative-side contacts. In particular **each individual site of maximum radius** must meet one. For the full set $b=1$ on every included pair and all negative-side terms in w vanish.

**Proof.** A small simultaneous motion still defeats the target by continuity using the original weights. Determinant maximality and the derivative of the log determinant give $\sum R_{ij} k'_{ij}\ge0$, using right derivatives at zero throughout. The diagonal stays one. The off-diagonal normalization terms sum to $\sum_i(1+R_{ii})H_i'/H_i$ by $Rk=-I$. Therefore
$$
 \sum_{i\ne j}\frac{R_{ij} C_{ij}'}{\sqrt{H_i H_j}}
 \ \ge\ -\sum_i(1+R_{ii})H_i'/H_i.
$$
By direct differentiation $(h^2)'=-Uh(h+b)$ and $x'=-U(x-1)/2$. If $h>0$ this gives $h'=-U(h+b)/2$. At $h=0$ we have $h'=0$ because a zero z stays fixed. Thus $r'=-U(r+b-w)/2$. At $x=h$ the positive branch moves faster than h, while at $x=-h<0$ the derivative of h dominates that of the negative branch because $b\le1$. At $x=h=0$ the positive branch is used. By 16,
$$
 C=.14 h^2+F,\qquad F=\overline{r^2}-h^2+.72\operatorname{Var}(r).
$$
Differentiating gives $C'/U=\overline{rw}+.72\operatorname{Cov}(r,w)-F-b(\bar r-h)-.14h(h+b)$, proving (4).

Both readers also check the full-set surplus per site divided by z at each **raised** target in §4. They use the positive-side contact counts and direct matrix trace derivatives respectively. The values are $133083/7190$ for W, $785241/59936$ for D, $-360073201/76525110$ for loose and $-10431/5600$ for face. No corresponding violating support at the original target is inferred.
