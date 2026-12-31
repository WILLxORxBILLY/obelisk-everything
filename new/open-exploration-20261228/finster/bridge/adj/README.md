# 63 · A sharp determinant correction and an exterior-cube payment

[Earlier global tensor, 57](../../closure/support/README.md) · [Large spectral comparison, 45](../../cross/split/README.md) · [Price normalization, 15](../../support/mixed/README.md) · [Ordered pairing](../../geometry/README.md#products-in-indefinite-signature) · [Exterior bound in THIRTEEN](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b0e26f1e063d2b4ca9edaa0542a6c85f9ccc8c00/finster-20261230/THIRTEEN.md) · [Stationarity, 19](../../support/rank/README.md)

## 1. A global exclusion with no angular or radial hypothesis

At $\kappa=7/172$, take independent X,Y from one law on trace-four shapes. These are Hermitian four-by-four matrices with at most two strictly positive and two strictly negative eigenvalues. Set $r_i=|\lambda_i(XY)|$, counting algebraic multiplicities, $s=\sum r_i$, $C=.215\sum r_i^2-.045s^2$, $L=\mathbb EC$. On the trace-one representatives $L=64(S+\kappa T)/(1+4\kappa)$, and W and D cost $.94$. With variable physical traces first use the positive-trace reduction of 15, multiplying the normalized bound by the square of the total squared positive trace mass, at least one. All finite decimals denote rationals.

Write
$$
 M_X=\operatorname{tr}X^2,\quad g_X=\sqrt{\det X},\quad
 G=\mathbb E g_X,\quad N=\mathbb E g_X^2,\quad
 f(u)=u^2-(u-.226)_+^2,\quad F=\mathbb E f(g_X).
$$
Put $\Lambda=256(.03986 s_*-.01818-.004625s_*^2)/s_*^4$ with
$s_*=(5979-3\sqrt{3224649})/925$. Then $8.29468<\Lambda<8.29469$.

**Theorem.** For every finite-price law, including arbitrary mixtures of ranks, spectra, masses and orientations,
$$
 \boxed{L\ \ge\ .9403+.05 F+\|\mathbb EV-J\|^2+\mathcal A
 -\min\{.4234 G^2,\ \Lambda N^2,\ 1.875GF\}.} \tag{1}
$$
The feature V is given below. The nonnegative signed exterior-cube payment is
$$
 \mathcal A=\mathbb E\,d_X d_Y\big[e_3(r)-\operatorname{tr}(\operatorname{adj}X\operatorname{adj}Y)\big],
$$
where $e_3$ is the third elementary symmetric polynomial. If N is infinite omit the second option. For instance $\mathcal A$ uses a strictly positive pair contribution on $X=\operatorname{diag}(3,3,-1,-1)$, $Y=\operatorname{diag}(-1,-1,4,2)$. The bracket there is 204.

Three consequences at $L\le.94$ are
$$
 \boxed{G>.043,\qquad N>.006,\qquad
     g_X\le.226\ \text{almost surely}\ \Longrightarrow\ N>.0097.}
$$
Indeed if $G\le.043$, the third option requires $.0003\le(1.875\cdot.043-.05)F$, incompatible with the first. For the next bound discard F and use the second option. For the last, $F=N$ and the quadratic in N is concave, so test both endpoints. In particular every singular-only population costs at least $.9403$. The restrictions apply equally to nonsingular laws, even if only the mean G is small. At stationarity with this price, every supported shape satisfies $g_X<157$ by $.14g_X G\le.94$.

The coefficient $\Lambda$ is **sharp on actual admissible pairs** for the fixed uncentered feature and allowances in (3) below. Enforcing every spectral constraint on that pair, even exact matrix realizability, cannot reduce it. This is a limitation on a particular kernel. It does not show that (1) is sharp for product measures, and does not settle the unrestricted crossing.

## 2. The shared feature

Use sorted groups $1+R\pm p,1-R\pm q$ as in 57, $R\ge1$, $0\le p\le R+1$, $0\le q\le R-1$. Set
$$
 U_X=(R+1+p)(R-1+q),\qquad H_X=\operatorname{tr}\operatorname{Sym}^3 X=8+3M_X+2R(p^2-q^2).
$$
Use
$$
 V_X=(a_X X,b_X\operatorname{Sym}^2 X,d_X\operatorname{Sym}^3 X),\quad
 J=(.195 I_4,(.01/\sqrt{.0066})I_{10},.18 I_{20}),
$$
in the direct sum with Hilbert–Schmidt products. For $M\ge11.5$ take
$$
 D=\min(.09/M,.01875/w-.00838/w^2),\quad w=\max(1.5,U),
 \qquad d=\sqrt D,\quad a=\sqrt{.03986-.33D},\quad b=\sqrt{.0066},\quad E=.01818.
$$
Set D to zero first if $H<0$. For $8\le M<11.5$ index [the rational table](marks.csv) by $\lfloor20(M-8)\rfloor$. It uses the coefficients of 57 with new allowances E. Our one-point and pair statements are
$$
 2\langle J,V_X\rangle-\|J\|^2-E_X\ge .9403+.05 f(g_X),\tag{2}
$$
$$
 C+E+\min(.4234\,\pi,\Lambda\pi^2)
 \ \ge\ \langle V_X,V_Y\rangle+
 d_Xd_Y\big[e_3(r)-\operatorname{tr}(\operatorname{adj}X\operatorname{adj}Y)\big],
 \qquad E=(E_X+E_Y)/2,\quad \pi=g_Xg_Y .\tag{3}
$$

**Exterior term.** For eigenvalues z of XY set $t=\sum z_i,\ Q=\sum z_i^2$. These and $e_3(z)$ are real by Hermiticity and the reverse product identity. Triangularization gives
$$
 h_3(z)=tQ+e_3(z),\qquad
 e_3(z)=\operatorname{tr}(\wedge^3(XY))=\operatorname{tr}(\operatorname{adj}X\operatorname{adj}Y).
$$
Here $h_j$ is complete homogeneous. These identities include singular and defective products. Thus in replacing $h_3(z)$ by $h_3(r)$ we can retain the full displayed exterior payment, since $tQ\le s\sum r_i^2$. It is nonnegative by the triangle inequality. From the trace bound in THIRTEEN it dominates
$$
 \mathbb E\,d_Xd_Y\left[e_3(r)-\sum_{i=1}^4\lambda_i(\operatorname{adj}X)\lambda_i(\operatorname{adj}Y)\right]_+
$$
with both eigenvalue lists sorted in decreasing order. This follows from the doubly stochastic matrix of squared basis overlaps. An alternative integrated lower bound is
$$
 \mathcal A\ge\left[4(\mathbb E d_X g_X^{3/2})^2-\|\mathbb E d_X\operatorname{adj}X\|^2\right]_+
$$
by AM–GM on the four triple products and independence. The signed term can therefore be used either with a spectral cap or with a common matrix moment.

## 3. Sharp product slicing

Let $A=a_Xa_Y,\ B=b_Xb_Y,\ D=d_Xd_Y$ here. By §2, a sufficient scalar test is
$$
 C+E+\min(.4234\pi,\Lambda\pi^2)\ge A s+B h_2(r)+D h_3(r).
$$
Put $\alpha=.43-B-2Ds,\ N_s=(.17-B-Ds)s^2-As+E$. The left side less the right before the minimum payment is $N_s-\alpha e_2(r)-D e_3(r)$. By the ordered pair theorem, split the four moduli into two pairs of sums u,v and products $P\ge Q$ with $P,Q\le U_XU_Y$. Then $u+v=s$, $PQ=\pi^2$, $Q\le\pi$ and
$$
 \alpha e_2+D e_3=\alpha(uv+P+Q)+D(Pv+Qu).
$$
Throughout, $s\le\sqrt{M_XM_Y}$, $Ds\le.094$ and $\alpha>0$ by the mark bounds.

**Collapse.** Replace the smaller product Q by zero keeping both sums fixed. The increase in slack is $Q(.43-B-D(u+2v))\le.4234Q$. The collapsed scalar slack is nonnegative by the three-survivor checks in §5. This proves the linear option everywhere and the quadratic option at $P\ge.4234/\Lambda$.

**Small sum, $s\le.8$.** For the quadratic option maximize
$$
 \alpha(uv+P+Q)+D(Pv+Qu)-\Lambda P Q
$$
over the larger rectangle $0\le P\le u^2/4,\ 0\le Q\le v^2/4$. The expression is affine in either coordinate separately. At a corner with a zero product there are at most three survivors. The direct inequality $N_s\ge\alpha s^2/3+Ds^3/27$ holds on this interval by the tests below. At the other corner, with $j=uv\in[0,s^2/4]$, the payment is
$$
 \alpha s^2/4+(2\alpha+Ds)j/4-\Lambda j^2/16 .
$$
This increases throughout the interval since $B\le.017,\ D\le.011$. Thus all four equal moduli are worst on this corner. The test is
$$
 (.00875-5B/8-5Ds/16)s^2-As+E+\Lambda s^4/256\ge0 .\tag{4}
$$
For the two small-sum tests it suffices to test each mark against itself by $2ab\le a^2+b^2$ on the feature coefficients multiplying nonnegative modulus polynomials. For high marks the three-survivor check is affine in the self value D, so test $0,.09/11.5$. In (4) the coefficient of D is $s(.33-5s^2/16)\ge0$. At D zero, the needed multiplier is the maximum of
$$
 256(.03986s-.01818-.004625s^2)/s^4 .
$$
Differentiation gives the claimed $\Lambda$, with equality at $s=s_*$. The endpoint $s=0$ itself passes since E is positive. Low marks pass even with $8.29468$.

**Large sum, $s\ge.8$.** We may now take $P,Q\le .4234/\Lambda$. The coefficients of P and Q before the penalty are at most $.4234$. Thus the payment above $\alpha uv$ is at most $.4234^2/\Lambda$ by $(.4234-\Lambda P)(.4234-\Lambda Q)\ge0$. It suffices to bound
$$
 B_s=(.0625-.75B-.5Ds)s^2-As+E\ge .4234^2/8.29468 .
$$
On $[.8,4]$ test self coefficients by the same averaging argument. Also $B_s'$ is positive at 4 for every pair by those self checks, and is a concave quadratic. Thus on $[4,S]$ we need only the two endpoints, with $S=\sqrt{M_XM_Y}$ enlarged by replacing low marks' M by their bin upper endpoints.

If at least one mark is high, $DS\le\sqrt{.094\cdot.09}<.092$ and $B\le.129\cdot.08125$. Thus $B_S\ge.0085S^2-.054 S$, sufficient at all $S\ge8$. If both are low let $m_i$ be their upper endpoints, and
$$
 h_i=(.0625-.75b_i^2-.5 d_i^2 m_i)m_i^2-a_i^2 m_i .
$$
Cauchy applied to $b_i,d_i\sqrt{m_i},a_i/\sqrt{m_i}$ gives $B_S\ge(E_i+h_i m_j/m_i+E_j+h_j m_i/m_j)/2$. The ratios lie in $[1/2,3/2]$. Each table entry satisfies $E_i+\min(h_i/2,3h_i/2)>.4234^2/8.29468$. All univariate tests above are in [the scalar verifier](scalar.py) and [its independent control](scalar_replay.py).

## 4. The multiplier cannot be decreased, even on actual products

Let $t=s_*/4$, $R=20$, $a=21$ in this paragraph. Choose $B>b>0$ with $B+b=38$, $a^2 B b=t^2$. Put $X=\operatorname{diag}(a,-B,a,-b)$. For Y take the direct sum of two real orthogonal conjugates of $\operatorname{diag}(a,-b)$ and $\operatorname{diag}(a,-B)$, each with squared rotation cosine
$$
 c=\frac{2t+a(B+b)}{(a+B)(a+b)}\in(0,1).
$$
These are nonsingular admissible trace-four shapes with the same unequal spectrum. Each two-by-two block product has trace $2t$ and determinant $t^2$. Thus all four roots equal t, even though one need not assume diagonalizability. Both marks have $H<0$, since $p=0$ and $q^2=19^2-Bb>360$. Their cubic coefficient is zero. The linear and quadratic traces equal the modulus polynomials exactly. The actual pair therefore attains (4), with $\pi=t^2$ and $\Lambda\pi<.4234$. Any smaller coefficient of $\pi^2$ fails (3), even if the exterior charge is dropped. This tests one admissible pair. The self pairs of an iid population are different obligations.

## 5. Continuum certificates

**Three survivors and low marks.** Use [57 §§3–4](../../closure/support/README.md#3-a-single-feature-for-all-shapes). Only E and the number of intervals change. With $m=8+i/20$, use the previous lower trace estimates at m. For $g_i^+=(i+1)/80$, subtract $.9403+.05 f(g_i^+)$ instead of $.941$ when setting the available E, rounded down to $10^{-6}$. This proves (2) on that bin because $g_X\le R^2-1\le(M_X-8)/4$. The [low checker](floor.py) tests the three-survivor polynomial on every low-low bin pair and the mixed ones with the other coefficient interval $[0,.089]$ cut into 96 closed parts. It uses exactly the ordered-product cap, three branches and clipped scalar minimization in 57. The [replay](low_replay.py) interpolates the physical three-survivor costs on each subinterval and uses exact Sturm counts. [Coverage](coverage.csv) comprises 2,485 low-low and 6,720 mixed boxes, 40,985 initial segments and 42,253 positive leaves. The high-high collapsed test is unchanged from [45 §4](../../cross/split/README.md#4-exact-verification-of-3). Its primary and replay outputs are checked by the earlier drivers.

**High one-point comparison.** Here write D for the square of the individual coefficient d again, and $P_0=\|J\|^2+.01818$. The two lower bounds
$$
 \sqrt{.03986-.33D}\ge .19964-.843D,\qquad
 \sqrt{.03986-.33D}\ge .199649-.8265D-1.8D^2=:a_*(D)
$$
follow by squaring on $[0,.09/11.5]$. At $M\ge400$ use $a\ge.192$, $dH\ge0$ and $.05 f(g)\le.0226(M-8)/4$ to verify (2) by a linear bound. Otherwise $1\le R\le10$, and $H=20+12R^2+(6+2R)p^2+(6-2R)q^2>0$ by the endpoints of $q^2$.

For the norm branch set $v=\sqrt{M/4-1}\in[1.369,10],\ w=\sqrt{1+v^2},\ H_0=8+12w^2-2v(v-1)^2$. Since $q^2\le(R-1)^2-g^2/(R+1)^2$ and $R\le v$, monotonicity on $[1,\infty)$ gives
$$
 H\ge H_0+2v g^2/(v+1)^2 .
$$
Now $d=.15/w$. Put $l=.226,\ u=.108v/[w(v+1)^2]\in(0,.05]$. Maximizing separately on $[0,l]$ and $[l,\infty)$ gives
$$
 .05 f(g)-u g^2\le(.05l)^2/u-.05l^2 .
$$
Thus it suffices to prove $x+y/w>0$ for
$$
 x=1.56(.19964-.843D)+.02(8+2w^2)-P_0-.9403+.05l^2,\qquad
 y=.054H_0-(.05l)^2w^2(v+1)^2/(.108v).
$$
On $[1.369,6]$ verify $y>0,\ y^2-x^2 w^2>0$. On $[6,10]$ verify $x>0,\ xv+y>0$. [Both](scalar.py) [readers](scalar_replay.py) clear positive denominators.

For the U branch, $U>1.8$ since the other choice of D is smaller for $U\le1.8$. Parameterize the complete cube by $R=1+9r,\ p=(R+1)u,\ q=(R-1)v$. Set $K=.01875U-.00838$, so $D=K/U^2$. In place of $f(g)$ use any upper bound
$$
 F_0=g^2,\qquad F_t=.226(g^2/t+t)-.226^2\quad(t\ge .226).
$$
For $g\ge.226$ the second estimate is AM–GM. For $0\le g\le.226$ check the two endpoints of the concave difference $F_t-g^2$. Define
$$
 Z_t=U^4[1.56a_*(D)+.02(8+M/2)-P_0-.9403-.05 F_t].
$$
The two sufficient polynomial tests are $Z_t\ge0$ and, alternatively, $.36^2H^2 K U^6-Z_t^2\ge0$. [The ledger](high.csv) labels 0,1,2 discard cells strictly below $M=11.5$, above $M=400$, or below $U=1.8$ respectively. Labels 3,4 use the first test for $t=0,5$. Labels 5 through 11 use the second for $t=0,1/2,4/5,2,5,15,50$. Each path bisects at midpoints, lower half L and upper R, in repeating coordinates $r,r,u,v$.

[Direct expansion](high.py) converts rational coefficients to Bernstein form and checks strict signs on all 438 leaves. The [independent reader](high_replay.py) builds the polynomial from spectral power sums by interpolation, checking an extra point and using independent integer restriction matrices. The degrees are bounded coordinatewise by $(12,6,6)$ for Z and $(24,12,12)$ for the squared test. The root box includes $U=0$ where the cleared polynomial is evaluated by continuation. The reader checks prefix disjointness and full mass of the binary subdivision. No sampled eigensolver is used.

## 6. From pairs to a common law

For $a=.226,\ h=1.875$, we have $\Lambda a<h$ and $.4234<ha$. For $u,v>0$ write $b(u)=f(u)/u$. Then
$$
 \min(.4234,\Lambda uv)\le h\min(a,uv/a)\le h[b(u)+b(v)]/2 .
$$
For the last inequality use AM–GM if both are at most a and monotonicity if both are at least a. Otherwise $u>a\ge v$ and $b(u)=2a-a^2/u,\ b(v)=v$. At $v=a^2/u$ equality holds. Below this point the left slope is larger, above it the left side is constant. Multiply by $uv$ and extend by continuity. With $u=g_X,v=g_Y$, independence gives the third payment in (1).

Now integrate (3), use (2) and expand the Hilbert–Schmidt square around J. All expectations except possibly N exist by [19](../../support/rank/README.md) since finite price implies $\mathbb E M<\infty$, $g\le M/4$, and $d_X\sqrt{M_X}$ is bounded. In particular $\mathcal A$ is bounded in absolute value before averaging by a constant times $M_X M_Y$. This proves (1).

Run the six readers from this folder with Python 3, SymPy, NumPy and python-flint, then Lean 4.36.0 with the matching Mathlib on LEAN_PATH. [Lean](Adj.lean) checks scalar implications only. The original three-survivor reduction, the integration and the computer certificates are separate from those controls.

~~~sh
set -eu
for r in floor high scalar low_replay high_replay scalar_replay
do
    python3 -B "$r.py" > /tmp/adj63-run
    cmp /tmp/adj63-run "$r.log"
done
lean -j1 Adj.lean > /tmp/adj63-run
cmp /tmp/adj63-run lean.log
~~~
