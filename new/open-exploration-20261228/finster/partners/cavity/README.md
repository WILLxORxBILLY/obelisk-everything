# 114 · An inverse row must pay for every omitted partner

[Actual kernel, 72](../../consistency/charge/README.md) · [Inverse coupling, 103](../../matching/inverse/README.md) · [Determinant choice, 110](../../oneside/determinant/README.md) · [Pivot isolation, 113](../relative/README.md) · [Constrained deletion, 117](../reduce/README.md)

**Strict defeat sieve.** The original reciprocal inverse conditions have a quantitative consequence after projecting out a pivot panel. The surviving inverse column must pay a Euclidean norm for **every single remaining shape**, simultaneously. These norms add with a known resultant vector. The resulting bound is sharp even on actual Clifford tables at raised targets. It remains available when the inverse diagonal vanishes. Combining it with determinant selection gives a test with a **strictly negative sixteenth row**. It can test arbitrary proposed exterior replacements while using the actual iid quadratic. This is a restriction on a first defeat. It does not exhibit one.

## 1. Removing one more partner

Let n be the first size of a strict defeat. Use compact K of 72 throughout, **without** normalizing its diagonal. Take any defeating list of that size. By [91](../../population/correspondence/README.md), $R=-K^{-1}$ is entrywise nonnegative and positive off the diagonal. Every proper block is PSD. Each block of size at most $n-2$ is positive definite by extending a null vector through two different proper blocks, as in [115](../exchange/README.md). Hence n distinct points, all of positive trace, are required.

Take any block A of m sites, a distinguished site i outside it, and the remaining set T of $t=n-m-1\ge2$ partners. Set
$$
 M=K-K_{:A}K_{AA}^{-1}K_{A:},\quad h_j=\sqrt{M_{jj}},\quad r=h_i>0,\qquad
 \rho=aR e_i,\quad a=1/(\mathbf1^\top R e_i),\quad b=\rho_i .
$$
The probability ρ is a conditional of the auxiliary coupling. Its use here is algebraic. The independent price of ρ itself is $-ab$ because $K\rho=M\rho=-a e_i$. When $b=0$ this law has price zero. The law from the margins in 103 always strictly wins for this hypothetical full table.

Define
$$
 x=a/r^2,\quad u_j=M_{ij}/r^2,\quad v_j=h_j/r,\qquad W=\sum_{j\in T}\rho_j v_j .
$$
Deleting j from ρ gives a vector with squared M length $\rho_j^2 h_j^2-ab$ and inner product $-a-\rho_jM_{ij}$ with i. Indeed the M row at j against ρ is zero. The restriction of M is PSD by the Schur complement in the proper face. Cauchy gives
$$
 \boxed{\quad\|(x+\rho_j u_j,\sqrt{xb})\|_2\le\rho_j v_j,\qquad
 \|((t-1)x-b,t\sqrt{xb})\|_2\le W.\quad} \tag{1}
$$
The second inequality sums the first and uses $\sum_T\rho_j u_j=-x-b$. Both the signs and the factor t matter. In particular $x\le\rho_j(v_j-u_j)$, so each residual direction has a quantitative exclusion from positive alignment with i.

Take i of largest residual among the remaining shapes. Then $W\le1-b$ and
$$
 (t-1)^2x^2+((t-1)^2+1)xb+2b\le1 . \tag{2}
$$
In fact $W\le1-b-\rho(A)$ makes this strict when A is nonempty. For **fixed** A the second inequality in (1) holds for every choice of i, even those below the largest pivot. Thus the same symmetric inverse supplies all the column budgets. In terms of the omitted count one has
$$
 t\le 1+\sqrt{(W^2-b(x+b))/(x(x+b))}
$$
by completing the square. No prior lower bound on x is assumed.

## 2. A finite search on this same column

Set $m=15$ and choose sixteen greedy pivots in K, with i last. This uses proper positive definite blocks only. For this section maximize $-\det K$ at the first defeating size. The compactness argument of 110 §1 works unchanged with this choice of diagonal. Write $H_y=K(y,y)$, $B=a+bH_i$. For any replacement Y put
$$
 \alpha=-\sum_{j\ne i}\rho_j K(Y,j),\qquad
 z=K_{A,Y}-(\alpha/B)K_{A,i}.
$$
Then
$$
 \alpha>\sqrt{bBH_Y}\quad\Longrightarrow\quad
 \boxed{\alpha^2/B+b\,z^\top K_{AA}^{-1}z\le a+bH_Y.} \tag{3}
$$
In particular $\alpha\le\sqrt{B(a+bH_Y)}$ without a branch. At the original site $\alpha=B$.

To prove it write P for the entire block without i, and w and v for its columns against Y and i. With $l=\rho_{-i}$ one has $Pl=-bv,\ l^\top Pl=bB$. Under the stated condition, using mass $\alpha/H_Y$ at Y and l elsewhere gives value $bB-\alpha^2/H_Y<0$ before normalization. If $b>0$, P is invertible by the cofactor formula and the determinant ratio bound gives $b(w^\top P^{-1}w-H_Y)\le a$. The squared norm splits as in [110](../../oneside/determinant/README.md), since $P^{-1}v=-l/b$. The residual inverse norm on P dominates that restricted to A by maximizing $2z^\top u-u^\top K_{AA}u$ over vectors supported on A. If $b=0$, P has nullspace exactly the line through l. The determinant ratio is $\alpha^2/B^2$ by the adjugate formula, proving (3).

### Compression preserving the interaction

Choose any L exterior probes. Put $d=18+L$ and choose an integer $N\ge d$. Test first sizes through $16+N$ directly using [115](../exchange/README.md) or [91](../../population/correspondence/README.md). For a larger first size, the following smaller system is necessary.

* Keep the sixteen marks with their exact masses from ρ. Keep at most N additional tail points, with possibly changed positive masses. Write q for this new probability, with $q_i=b$, $q_j>0$ at the first fifteen marks. The **whole retained table is PSD**, greedy order persists and $r>0$.
* Require $K_{A:}q=0,\ K(i,q)=-a<0$. Compute W on the retained tail using q. Require the second inequality in (1), with $t\ge N+1$ for the original tail. In particular $N^2x(x+b)+b(x+b)\le W^2$. Individual bounds in (1) are for the original masses only.
* Require (3) for each chosen Y using q. Probes may depend on the marks. The same q can be required for the chosen finite family. The quantified test permits a different q for different families.
* Charge the actual quadratic, including every diagonal and cross term. With $\eta=(t-N)/[(N-d+1)(t-d)]$,
$$
 \boxed{\qquad x^2\le I(q)/r^2\le -xb+\eta\,[W^2-b(x+b)] .\qquad} \tag{4}
$$

**Proof.** Work in the PSD block of M on T. The original tail has squared residual mean in units of $r^2$ equal to $b(x+b)$ by subtracting $b e_i$ from ρ. Tilt its weights to $\rho_j v_j/W$ and use Gram vectors divided by $r v_j$. They have unit lengths. Preserve the constant, and divided by $v_j$ preserve 1, the sixteen K rows and the L probe readings. Thus the rank budget is d. Undoing the tilt keeps W and all required readings. The vectors are well-defined because $h_j>0$.

Use the deletion proof of [117 §5](../reduce/README.md) on these unit vectors with no projection, allowing a nonzero starting mean. For clarity, at each size l first minimize squared mean preserving the tests. At an interior optimum the derivative along the test nullspace vanishes. The proof there bounds the increase of squared mean E at one deletion by $(1-E)/(l-d)^2$. Thus the fraction of $1-E$ lost by size N is at most
$$
 1-\prod_{l=N+1}^t(1-1/(l-d)^2)=\eta .
$$
After undoing the tilt the increase in tail energy divided by $r^2$ is at most $\eta[W^2-b(x+b)]$. The cross term with i is fixed, A has zero rows in M and the preserved A readings make $q^\top Kq=q^\top Mq$. This proves the upper bound. The retained table omits at least one partner. Cauchy against i in its PSD residual gives the lower bound, even when $b=0$.

One may eliminate the unknown integer size conservatively by allowing real $t\in[N+1,\ 1+\sqrt{(W^2-b(x+b))/(x(x+b))}]$. The upper bound in (4) increases with t, so a single substitution suffices. All of these inequalities are semialgebraic. At $L=1,N=28$, test actual sizes through **44**, then require just **44** shapes including the pivots, with relative energy at most $1/10$, the inverse constraints and an arbitrary single exterior comparison. A concrete choice is the first inward move of 110 on the compact representative followed by renormalization, at half the smallest absolute eigenvalue for invertible i, and i itself otherwise. One may instead quantify over all Y before choosing the tail.

If the conjecture holds these relaxed large systems cannot survive arbitrarily large N, even with no probes. Indeed they imply the long system of 113 with $c=0$ and relative bound $1/(N-d+1)$, so the collapse proof applies. Conversely an empty large system plus the direct checks proves the **sign**. To include possible extra zeroes one needs 113 or a separate rigidity argument. The determinant condition concerns first strict defeats only. A returned reduced q necessarily costs at least $x^2r^2>0$. Reporting it as an iid counterpopulation would reverse the conclusion.

## 3. Sharp physical controls

Use D from [16](../../support/codes/README.md), evaluated at compact normalization. Replace the target .94 by $.94+10\lambda/(16\cdot15)$ for $0<\lambda\le1$. The resulting K is
$$ (40/49)\,[I-(1/16+\lambda/240)J]. $$
Each proper principal block is PSD and the full uniform law strictly defeats this **raised** target. At $\lambda=1$ the inverse has zero diagonal. In every column $\rho$ is uniform on the other fifteen labels. After eliminating m of those ($0\le m\le13$) all residual lengths coincide and residual off-diagonals divided by $r^2$ equal $-1/(t-1)$. Thus $b=0,\ W=t/15,\ x=t/[15(t-1)]$ and **both** inequalities of (1) are equalities. At $m=0$ so is (2). For $\lambda<1$ the inverse diagonal is positive. These controls test minimality on the displayed support only. We never assume those D supports maximize determinant among all shapes at raised targets.

[Exact data](partners.csv) · [Matrix elimination](check.py) · [Independent scalar replay](replay.py) · [Lean](Partners.lean) · [Dependencies](lean.log). The reduction, determinant selection and finite stopping are written proofs.
