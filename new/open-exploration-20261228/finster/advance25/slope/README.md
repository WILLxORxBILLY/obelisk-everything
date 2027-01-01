# 156 · Exact unrestricted budget slope and the 42 insertion contacts

[Budget theorem, 152](../../frontier24/primary/README.md) · [Five-row method](../../frontier24/primary/Insertion.md) · [Indefinite product and four-root inputs, 34](../../boundary/probe/README.md) · [Linear contact proof](Localization.md) · [Original cube](../../range/README.md) · [Certificate](insertion.json) · [Ledger](ledger.csv)

The sign cube is sharp even allowing **every** admissible spectral split, radius and orientation. For the constrained action $J(B)$ of Report 152,
$$
 \boxed{\sigma=1/36,\qquad
 \lim_{9/80\le b<c\to9/80}\frac{J(c)-J(b)}{c-b}=-1/36.}
$$
The coefficient of the first-order gap from the best multiplier bound is exactly $\lambda-1/36\ge 7/172-1/36$, where $\lambda$ is the first global W multiplier of [142](../../closure23/phase/README.md). The ordinary right derivative is also $-1/36$ with Finster's stronger identity constraint, by 152. This result concerns the actual budget curve. The unrestricted global price crossing at $7/172$ does not follow from an insertion theorem.

### Normalization and result

Use Borel probability measures on Hermitian $4\times4$ matrices x with at most two eigenvalues of each strict sign and integrable trace of mean one. For independent x and y take the four moduli of product eigenvalues with algebraic multiplicity and padding by zeros. The boundedness kernel T is the square of their sum. The action kernel S is their sum of squares minus $T/4$. Minimize the double integral of S with the double integral of T bounded above by B. These are the supplied [Finster functionals and hypotheses](../../frontier24/primary/README.md). Report 152 reduces the derivative to trace-one insertions.

Work here with $X=4x,Y=4y$ each of trace four. For the four moduli of the eigenvalues of $XY$ use M for their mean, R for their mean square. At $k=1/36$ the cost
$$
 C(X,Y)=\frac{64}{1+4k}(S(x,y)+kT(x,y))=\frac{9R-8M^2}{10}
$$
is averaged over the uniform ten words W at $X=I+\Gamma(\pm\sqrt2 e_i)$. Denote that average by $\Phi(Y)$. Here $\Gamma$ uses five pairwise anticommuting Hermitian involutions in the irreducible four-dimensional representation. Write $\mathcal C$ for the 32 sites $Y=I+\sqrt2\Gamma(\epsilon)$ with $\epsilon\in\{\pm1\}^5$.

**All-spectrum theorem.** For every admissible Y of trace four,
$$
 \Phi(Y)\ \ge\ 9/10,\qquad
 \Phi(Y)=9/10\ \Longleftrightarrow\ Y\in\operatorname{supp}W\cup\mathcal C .
$$
Moreover $\Phi(Y)-9/10\ge c(d+d^2)$ for an absolute $c>0$ and distance d from this union in the norm $\|A\|^2=\operatorname{tr}(A^2)/4$ on Hermitian matrices. Local linear constants $1/6$ at the cube and $3/50$ at W suffice on sufficiently small balls. We give the [direct compression proof](Localization.md) separately.

At W the physical cross prices are $(S_0,B_0)=(1/80,9/80)$. Each cube probe has cross prices $(0,9/16)$ by the polynomial $(z^2-2Hz+9)^2$ for $XY$, with $H=3$ or $-1$ by Clifford multiplication. It attains $(S_0-0)/(9/16-B_0)=1/36$. Thus the theorem solves the maximization of 152, including equality. Its maximizing set E is precisely $\mathcal C/4$ in trace-one units. For unrestricted optimizers at $B=B_0+\delta$ aligned as there, the mass outside the fixed small word neighborhoods is
$$
 p=\frac{10}{9}\delta+o(\delta).
$$
Indeed every weak limit of the rescaled outside restriction in 152 integrates $2(t(y)-B_0)$ to 1, and this integrand is $9/10$ on E. Every probability on E yields an optimal first-order path, with total coefficient $10/9$. This statement gives no preference among the sign weights at higher order.

## 1. The determinant supplies the missing joint term

Use $\tau=\operatorname{tr}/4$, $v=\sqrt2 w$ and
$$
 Y=I+V+Z,\quad V=\Gamma(v),\quad Z=i\sum_{j<l}z_{jl}\Gamma_j\Gamma_l,\qquad
 t=|v|,\quad s=|z|^2,\quad A=t^2+s-1,\quad g=\sqrt{\det Y}.
$$
This is the entire trace-four Hermitian space by the trace-orthogonal basis. Let K be the real skew matrix with upper entries $z_{jl}$. Squaring gives $Z^2=sI+\Gamma(D)$, with $D_i=\tau(\Gamma_i Z^2)$ and $|D|\le s$. Set $b=v\cdot D$. Clifford multiplication gives
$$
 A^2-g^2=|D|^2+\|VZ+ZV\|^2-4b\ \ge\ -4(1+t)b. \tag{1}
$$
For the identity take $U=V+Z$. Its normalized second and third traces are $t^2+s$ and $3b$, since $Z^2$ has only scalar and vector parts. The anticommutator $VZ+ZV$ is orthogonal to those parts. Thus $\tau U^4=(t^2+s)^2+|D|^2+\|VZ+ZV\|^2$. Substitute in $\det(I+U)=1-2\tau U^2+4\tau U^3/3+2(\tau U^2)^2-\tau U^4$.

For $t>0$ set $J=V/t$ and $Z_c=(Z+JZJ)/2$. Then $VZ+ZV=2tJZ_c$ and $\tau(JZ^2)=\tau(JZ_c^2)$, since the anticommuting part has square of zero J-trace by cyclicity, and mixed terms have zero trace against J. Hence $\|VZ+ZV\|^2=4t^2\|Z_c\|^2\ge4t|b|$. At $t=0$ the inequality is immediate. For later use, along any unit n the same argument gives
$$
 |D\cdot n|\le s-|Kn|^2 .
$$
Indeed the commuting projection for $\Gamma(n)$ retains exactly the bivectors avoiding n in an adapted orthonormal basis. The squared norm removed is $|Kn|^2$.

For $e=\pm 2e_i$ put $X_e=I+\Gamma(e)/\sqrt2$ and use the [spectral estimates of 34 §2](../../boundary/probe/README.md), specialized to its parameter $r=1$:
$$
 \begin{gathered}
 H_e=\tau(X_eY)=1+e\cdot w,\quad
 L_e=\tau((X_eY)^2)=2H_e^2-A+2B_e,\\
 B_e=\frac{4s-|Ke|^2}{2}+\frac{e\cdot D}{\sqrt2},\\
 0\le g\le A,\quad R\ge M^2\ge\max(g,H_e^2),\quad R\ge L_e,\quad
 4M^2-3R\le g,\quad 2M^2-R\le A.
 \end{gathered}
$$
The last two use the four-modulus inequality and the indefinite product pairing, including zero roots. No disjoint-root assumption occurs.

Assume $\Phi\le9/10$. Since $C\ge R/10$, averaging over e gives
$$
 E L_e=14/5-A/5+8s/5\le9,\qquad E(L_e+4H_e^2)=42/5+7A/5\le45 .
$$
Here $E B_e=6s/5$. Thus $A\le27$ and $t^2\ge(7A-23)/8$. On $5\le A\le27$, $25(7A-23)>8(A-5)^2$ by concavity and the endpoints. Including $A<5$ gives $A\le5(1+t)$. Now (1) gives the **joint charge**
$$
 \boxed{A-g\ \ge\ -\tfrac25 v\cdot D.}\tag{2}
$$
In fact $(A-g)(A+g)\le10(1+t)(A-g)$, which avoids any division by g or A. The same vector D in all ten products now constrains the determinant term.

### Why the older scalar relaxation really fails

Choose $w=(19/20)(1,1,1,1,1)$, $s=9/10$. Set Z to zero on the positive eigenspace of $J=V/t$ and traceless with eigenvalues $\pm\sqrt{2s}$ on the negative one. This is a bivector since it is traceless and orthogonal to every vector by compression. The resulting Y is admissible since $t>3$. Then $D=-s v/t$ and $KK^t=(s/2)(I-vv^t/t^2)$. For the latter, K lies in the perpendicular four-space by commutation with J. Its two skew singular blocks have equal magnitudes since $|D|=s$ saturates twice their product bounded by the sum of their squares.

Retain the true $H_e,L_e,A=357/40,B_\pm=s(6/5\mp\sqrt{2/5})$ but make the **false** substitution $g=R=M^2=A$ on each row. Both $H_\pm^2+B_\pm<A$ by $63/100<\sqrt{2/5}<64/100$. Thus all the displayed scalar estimates prior to (2) hold, and the fake price is $357/400<9/10$. This single witness blocks any proof relying solely on those estimates and the common bivector forms. It violates (2) since $b=-ts$. The substituted determinant is impossible. [Exact check](contacts.py).

## 2. Certificate with varying quadratic forms

As in [152](../../frontier24/primary/Insertion.md), take convex combinations separately on each row and average. The five lower bounds for C now act on $(H_e^2,A,g,B_e)$ by
$$
 \frac1{10}\begin{pmatrix}
 0&0&1&0\\1&0&0&0\\10&-9&0&10\\6&-3&-2&6\\4&0&-3&0
 \end{pmatrix}.
$$
Their validity follows by the preceding linear inequalities ([Lean](Exact.lean)). Write the averaged lower form as $\sum a_e H_e^2+m A+n g+\sum f_e B_e$. For $u\le\min(m,m+n)$ and $0\le p\le m-u$,
$$
 m A+n g-uA=(m-u)(A-g)+(m+n-u)g\ \ge\ -\tfrac25 p v\cdot D.
$$
Thus after subtracting $9/10$ it suffices to certify the two forms
$$
 P(d,w)=\sum a_e(d+e\cdot w)^2+u(2|w|^2-d^2)-(9/10)d^2,\qquad
 Q_w(z)=u|z|^2+\sum f_e B_e(z)-\tfrac25p\sqrt2\, w\cdot D(z)
$$
nonnegative, using $d=1$ in the application. Q is now **affine in w**, so a single test at a central orientation would not suffice.

Signed permutation of coordinates sorts $w_1\ge\cdots\ge w_5\ge0$, possibly changing the chirality. In these coordinates $D_i(z)=\pm\sum_{j<k,l<m}\epsilon_{jklmi} z_{jk}z_{lm}$ with the same sign for all i. Include both signs. The [tree](insertion.json) covers the homogeneous cone $d\ge0$ with this ordering. Start with the d-axis and the five runs of ones in w at $d=0$. The two roots replace ray 0 or 1 respectively by their sum. Internal $[i,j,r,L,R]$ replaces ray i or j by the primitive ray along $2^r u_i+u_j$. Both children together cover every nonnegative combination by comparing the two coefficients, including the common boundary.

A leaf $[a,b,W']$ gives ten rows of convex weights as integers divided by $10^8$, order $+,-$ for each coordinate. Choose $u=\min(m,m+n,b/10^{10})$ omitting null b, and $p=\min(m-u,a/10^8)$. The ledger stores p multiplied by $10^{12}$. All polarized entries of P on the six rays are strictly positive except diagonal zeros on the two possible rays $(1,1,0,0,0,0)$ and $(1,1,1,1,1,1)$. Thus only these two rays can give equality at $d=1$.

When $p>0$ all six rays have positive d. Check Q at all six $w/d$ values. Their convex hull is exactly the slice at $d=1$. For $p=0$ check Q once since w drops out. Substitute $\pm70711/100000$ for the common signed $1/\sqrt2$ in both B and the charge, writing $\sqrt2=2/\sqrt2$. These endpoints enclose the true signed coefficient by squaring. The matrix bound at the endpoints extends by affinity to all required forms. In particular $Q_w\ge |z|^2/100000$. Therefore equality requires $z=0$ and a word or cube site. Both attain equality by the prices above. Cases with $\Phi>9/10$ were already strict.

### Replay

The [first reader](check.py) uses exact integer leading minors and normalized polars. The [second reader](replay.py) reconstructs the joint contraction directly from realified Pauli anticommutators, obtains every product form by multiplication, checks prefix completeness, uses polarizations by addition and certifies positive coefficients of $\det(xI+M)$ for each symmetric residual M. A nonpositive eigenvalue would give a nonnegative root. The [ledger](ledger.csv) covers 53 cones and 1,113 polars including 27 diagonal contact zeros. There are 316 matrix tests and 3,160 positive leading minors. The least nonzero max-norm normalized polar is $48771/1250000000$. Numerical convex optimization was used to discover proposed rational weights. The proofs use only the stored exact witness. No floating-point solver is required in replay.

With Python 3.11+, python-flint 0.9.0 and Lean 4.36.0 with Mathlib, run from this directory.

```sh
set -eu
python3 -B check.py >check.log
python3 -B replay.py >replay.log
python3 -B contacts.py >contacts.log
lean -j1 Exact.lean >lean.log
```

[Integer log](check.log) · [Pauli log](replay.log) · [Contact log](contacts.log) · [Contact data](contacts.csv) · [Lean log](lean.log). Lean covers the cap, scalar charge, coefficient combination and five rows. The determinant identity, spectral inputs, cone argument, contact analysis and invocation of the measure theorem of 152 are written proofs. The finite matrix and coverage checks are executable certificates.
