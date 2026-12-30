# 41 · All radii under conditional angular moments

[Pair formula](../../support/codes/README.md) · [Common shells](../../support/triples/README.md) · [Earlier conditional test](../../joint/conditional/README.md) · [Indefinite products](../../geometry/README.md) · [Generator](check.py) · [Independent reader](replay.py) · [Lean controls](Roots.lean)

## 1. The theorem

Use the supplied price $L=64(S+\kappa T)/(1+4\kappa)$ at $\kappa=7/172$. Start with trace-one shapes $(I+\sqrt a H(X))/4$ with **any** $1\le a<\infty$ and unit simple bivectors X. Use $A=\mathbb E_\mu a$, $\nu=a\mu/A$, $i=1-2/a$. For independent draws $(X,i),(Y,j)$ write $m=X\cdot Y$, $z=|X\wedge Y|^2$. Suppose that at almost every root and leaf mark j the conditional averages over Y satisfy

$$
 \overline m=0,\qquad \overline{m^2+z/3}=1/5,\qquad \overline{m^3}=0,\qquad \overline{mz}=0. \tag{1}
$$

Then $L\ge47/50$ with equality precisely at W or D up to common unitary. Arbitrarily correlated radii are allowed subject to (1). In particular one may choose any spherical 3-design in **a different Clifford star at each radius**, or mixtures of those designs. Indeed the first and third tensors vanish and the second-moment identity follows by counting complement edges as in [Report 24](../../joint/conditional/README.md). The stars need no common axis. This removes the interval restriction of that conditional theorem for these laws. Its own hypotheses on odd moments were weaker. [Report 36](../../boundary/lift/README.md) still needs no angular conditions anywhere in its band.

There is a quantitative estimate. Use the central interval $I=[-2/25,1/4]$, corresponding to $50/27\le a\le8/3$. For $i,j$ put
$$
 q_i=\sqrt{(1+i)/2},\quad t_i=\sqrt{(1-i)/2},\quad
 l=l_{ij}=q_iq_j-t_it_j,\quad b=b_{ij}=q_iq_j+t_it_j,\quad
 G=(20+20ij-27(i+j))/100.
$$
Define a nonnegative premium $V(i,j)$ as follows. If both marks lie in I use
$$
 (i-j)^2/200 + i^2(i-1/5)^2/2 .
$$
On every other pair use the largest of $0,1/5-lb$ and, **only when** $0\le l\le.45,\ b\ge.6$, $(1+b)P(l)$, then subtract G. Here $P(l)=(1-5l^2)/(10+30l)$. We prove
$$
 \boxed{L\ge47/50 + A^2\mathbb E_{\nu^2} V(i,j).} \tag{2}
$$
Section 6 gives a transfer to split spectra and a test with no exact moment assumptions. All terminating decimals denote rationals. Use positive traces with squared-trace reweighting for physical measures of average trace one. The [finite moment bound](../../support/mixed/README.md) ensures finite A at finite price. Multiply the normalized lower bound by the square of the total squared-positive-trace weight, at least one with equality only at constant trace one, and discard nonnegative contributions outside it.

## 2. Localizing the loss

By the two-block formula,
$$
 L-.94=A^2\mathbb E_{\nu^2}(J-G),\qquad
 J=\tfrac12\sum_{c=m\pm\sqrt z}[(c-l)(c+b)]_+
   +.18(a_+-a_-)^2,\qquad a_\pm=\max(q_iq_j,|t_it_j+m\pm\sqrt z|).
$$
The clipped quadratic is convex. Its mean at the two endpoints dominates its mean at the scalar that uses m with probability $2/3$ and either endpoint with probability $1/6$. That scalar has conditional moments $0,.2,0$ by (1). Unclipping gives $\overline J\ge .2-lb$. For $0\le l\le.45$, $b\ge.6$, put
$$
 v=(1+l)/(1+5l),\qquad K=(1+b)/(1+v)^2 .
$$
The clipped quadratic dominates $K(c+v)^2(c-l)$. Below l the latter is nonpositive, and above l the comparison after removing $c-l$ is concave with equality at one. At l use $(l+v)/(1+v)\le(1+l)/2$ and $.6+l\ge1.6(1+l)^2/4$. Taking moments gives $(1+b)P(l)$.

For completeness $lb=(i+j)/2$, $ij=l^2+b^2-1$, $|l|\le b\le1$, $G=.2(b^2+l^2)-.54lb$. When $l\le0$ use $.2-lb-G=.2(1-b^2)-.46lb-.2l^2$, positive except at $b=1,l=0$. When $l\ge.45 b$ and $b>0$ we have $G<0$ by convexity in $l/b$. On the remainder with $b\le.6$ use $.2-.6^2(.2+.46\cdot.45+.2\cdot.45^2)>0$.

For the remaining cases $(1+b)P(l)-G$ is concave in b. At $.6$ it is strictly positive up to $l=.45$. At one it equals $-3l(1-2l)(1-5l)/(50(1+3l))$, nonnegative from $.2$ to $.45$. For $0\le l\le.2$ and an exterior mark x use $b\le1-(l-r)^2/2$ where r is the endpoint of I crossed by x. Indeed $(x-lb)^2=(1-b^2)(1-l^2)$, hence $b\le lx+\sqrt{(1-l^2)(1-x^2)}\le1-(x-l)^2/2$. Both new upper endpoints give strict positivity by the [univariate checks](check.log). Thus every exterior pair pays a strictly positive premium. It suffices to restrict the probability to I and renormalize. This step keeps the same conditional angular laws. The probability of two central marks restores the correct factor in (2).

## 3. The unexpanded three-draw inequality

Restrict to I. For leaf y with mark j and root x of mark i put $p=(m-l)_+$, $n=(l-m)_+$, $W=(1-m)p$, $g=(m+b)p$, $o=J-g$. Take
$$
 \lambda_i=(3-13i+8i^2)/2>0 .
$$
At marks $0,.2$ the respective weights $1.5,.36$ make the two contact slacks stationary under moving the **entire shell**. A single constant weight fails that test. Denote conditional means of $p,n,mn,n^2$ by $p_{ij},M_{ij},T_{ij},N_{ij}$, retaining x. With an independent third point of mark k,

$$
 \mathbb E\left[
 \lambda_i (T_{ij}T_{ik}-l_{jk}M_{ij}M_{ik})
 -\lambda_k N_{ik} p_{ij}\right]\le0. \tag{3}
$$

Project $\mathbb E_y n_{xy}Y$ onto X. Its norm squared uses $Y\cdot Z=l_{jk}+p_{yz}-n_{yz}$. The slack sums the transverse squared norm, $\mathbb E n_{xy}n_{xz}n_{yz}$ and $\mathbb E p_{yz}(n_{xy}-n_{xz})^2/2$, all weighted by $\lambda_i$. Reroot the last positive-edge cost at y and rename the old root k. This explains $\lambda_k$ on the last term. Equation (3) need not hold at a fixed triple of marks.

Set $P_{ij}=P(l_{ij})$, $T^0_{ij}=P_{ij}-.2$, $M^0_{ij}=l+P_{ij}$, $N^0_{ij}=lM^0_{ij}-T^0_{ij}$. Denote (3)'s integrand after these substitutions and $p_{ij}\mapsto P_{ij}$ by D. Write $d_p=p_{ij}-P_{ij}$ and likewise for the other rows. Then

$$
 d_M=d_p,\qquad d_T=d_p-\overline W+\bar z/3,\qquad d_N=l d_p-d_T .
$$

The first product contributes a nonnegative remainder $\mathbb E_{x,i}\lambda_i(\mathbb E_j d_T)^2$. Split the M product by differences, using symmetry between j,k. In the last product take the difference of p with the **actual** N as coefficient. Reindex the term containing $P_{ij}\,d_N(i,k)$ by interchanging j and k, **then exchanging the root and the new j leaf in that term alone**. This second exchange is valid because before conditional expectation the difference is $n_{xy}^2-N^0_{ij}$, symmetric in the two complete draws. Explicitly
$$
 \mathbb E\lambda_k P_{ij}d_N(i,k)=\mathbb E\lambda_j P_{ik}d_N(i,j)=\mathbb E\lambda_i P_{jk}d_N(i,j).
$$
No symmetry of the conditional rows at a fixed root is asserted. Thus
$$
 \mathbb E D\le\mathbb E[A_0 d_T+B_0 d_p],
\quad A_0=\lambda_i(.4-2P_{ik}-P_{jk}),\quad
 B_0=\lambda_i[lP_{jk}+l_{jk}(M_{ik}+M^0_{ik})]+\lambda_k N_{ik}. \tag{4}
$$
This uses the same law at each position. No minimizing-support hypothesis enters.

## 4. Paying the two row differences

Use the same v,K formulas throughout I, including negative l. Put
$$
 B=2v-l,\qquad e=J-K[(m+v)^2(m-l)+(m+B/3)z],\qquad
 w=K(l+1+2v)-1 .
$$
The polynomial being subtracted has mean $(1+b)P(l)$ by (1). Hence $d_p=(\bar e+\overline W-\bar o)/(1+b)$. We need
$$
 o\ge0,\qquad e\ge w W+(.17+.35m)z,\qquad o-e\le K(m+B/3)z. \tag{5}
$$
Indeed J dominates g by convexity. At $z=0$ use the cubic comparison for g, since its slack above l is $W[K(m+1+2v)-1]$ and $w>0$ (use $l\ge-.08$, $v\le23/15$, $b\ge.985$). This also proves the last inequality. Here $K\le.827$, $KB/3<.34$, $K(v+l)<2/3$ by the [univariate tests](check.py) or monotonicity. The bounds on l,b follow in §5.

When $m\ge l$, unclipping gives the quadratic term z. Write $d=\sqrt z$. If the smaller cosine has not crossed $-b$, the magnitude difference is at least d. Otherwise it equals $2m+b-l\ge l+b\ge.905d$. Thus up to $m=.5$ the coefficient available is at least $1+.18(.905)^2$, exceeding $.827m+.34+.17+.35m$. From $.5$ to $.625$ the difference is at least $.75d/(1-m)$ since it equals $\min(2d,d+m-l)$ and $d\le1-m$. Compare at $.5$ and use that the derivative of $1+.18(.75/(1-m))^2$ is at least $1.62$. Above $.625$ the available coefficient is $1.72$.

Below l write $r=l-m$, $X_0=v+l$. At $d=0,r$ the polynomial plus the proposed z term is nonpositive. At r this uses
$$
 K X_0^2-(8K X_0/3+.17+.35l)r+(2K+.35)r^2>0 .
$$
The discriminant is negative at both choices $b=.985,1$ by the check, and the displayed expression is affine in b. Interpolate in z up to $d=r$. At $d=r+u$ with $0<u\le1$, the increase is bounded by $(.703-.65r)(2r+u)u$ since $K\ge.30$. This is at most $(.452+u/2)u$ by testing $u=0,1$ after division by u and maximizing the two quadratics in r. The upper branch of J alone supplies at least this much. This proves (5).

Set $C=(A_0+B_0)/(1+b)$, $C^+=\max(C,0)$, $C^-=\max(-C,0)$. Subtract the integrand on the right of (4) from $\bar e$. The difference is
$$
 (1-C)\bar e+C\bar o-(C-A_0)\overline W-A_0\bar z/3 .
$$
Use $(1-C^+)\bar e-C^-\,\overline{(o-e)}$ as a lower bound for the first two terms. The $mz$ contributions vanish **at this root** by (1). We have $C^+<1$. Thus it suffices that the following two quantities are positive after summing the two orders of i,j, since W,z themselves are symmetric:
$$
 (1-C^+)w+A_0-C^+,\qquad
 .17(1-C^+)-A_0/3-.34 C^- . \tag{6}
$$
For this final symmetrization use bounds on $C^\pm$ depending only on marks. In particular use
$$
 M_{ik}\le(\sqrt{.2+l_{ik}^2}+l_{ik})/2,\qquad
 N_{ik}\le .2+l_{ik}^2
$$
by Cauchy and (1). The [74-cell check](charges.csv) encloses these bounds, using the monotonicity of $l+P(l)$, the decrease of $\lambda,P,v$, and upward integer square roots for the M bound. The code uses the positive and negative parts of each scalar coefficient for the upper and lower bounds of $B_0$. For w its formula decreases in v when $l+v>0$. Rows record lower bounds for the sum of $1-C^+$ and both signs in (6), multiplied by $10^9$ and rounded down. All are strictly positive. The individual upper bound on $C^+$ is also less than one directly from $\lambda\le2.046$, $P\le.128$, $M\le.382$, $M^0\le.3$, $N\le.2625$, $1+b\ge1.985$ and $.4-3P(.25)<.283$ (or the tighter interval tests).

It follows that
$$
 \mathbb E (J-G)\ \ge\ \mathbb E[(1+b)P_{ij}-G+D]. \tag{7}
$$

## 5. Certifying the three radii

Write $s=(i+j)/2,\ d=(i-j)^2$ here. From $l=\sin((\arcsin i+\arcsin j)/2)$ and $b=\cos((\arcsin i-\arcsin j)/2)$ we have $l\in I$, $1-b\le d/(8(1-.25^2))\le .134d$, $b\ge.985$, $l=s/b$, $1/b<1.016$ and $|l-s|\le.14|s|d$. Put $p=P(s), M=s+p, N=.2-p+sM$. Then
$$
 p-.0076d\le P_{ij}\le p+.0045d,\quad |M^0_{ij}-M|\le .028d,\quad
 N^0_{ij}\le N+.026d,\quad (1+b)P_{ij}\ge 2p-(.0152+.134p)d.
$$
Indeed $-P'(x)=1/6+2/(15(1+3x)^2)$ lies between .21 and .398. On $x\ge0$, $-xP'(x)$ increases up to $1/4$ and is below .053. On $x<0$ use $.08\cdot.398$. For N use $N'=2x+P(x)+(1-x)(-P'(x))>0$. It is increasing on $[0,.25]$ since $N''=2+2P'-(1-x)P''>0$ there, and $N'(.25)<.70$. The negative half moves to smaller x.

In D use the lower estimates for $.2-P$, the upper ones for the subtracted product $N^0P$. For the M product write $(s,d),(u,e),(w,f)$ for the midpoint and squared separation on edges ij,ik,jk. Since $0\le M,M^0\le.3$, an upper bound for $l_{jk}M^0_{ij}M^0_{ik}$ is
$$
 w M(s)M(u)+.00315 f+.0021(d+e).
$$
These substitutions define a rational lower bound on (7)'s integrand. Subtract V, average over all six permutations and multiply by $(10+30s)(10+30u)(10+30w)$. Each product of two P factors uses different edges, hence the result is a polynomial of degree at most eight per variable.

The [primary proof](check.py) uses 192000 as an extra positive clearing factor. Split each axis at $-.01,0,.01,.19,.2,.21$. Only 84 triples of intervals remain by symmetry. At a two-sided contact a positive quadratic can have negative Bernstein coefficients on arbitrarily small boxes touching it. In boxes using **both** adjacent intervals of a single contact t, and only those, first subtract
$$
 h_t\sum_{\text{opposite interval pairs }x,y}(x+y-2t)^2 ,
 \qquad h_0=13,\quad h_{.2}=38
$$
before the 192000 factor. All 61,236 tensor Bernstein coefficients are now nonnegative including 32 zeros. [Ledger](radius.csv) stores the minimum positive value after multiplication by $192000(8!\,100^8)^3$ and the zero count. [Independent replay](replay.log) interpolates from 729 rational nodes and checks coverage. [Lean](lean.log) checks scalar identities including the exchange and splitting steps. The integral proof is given here.

Thus (2) holds. Equality excludes every exterior mark, then the variance term forces a constant central mark at a zero of the quartic. [Report 14](../../support/triples/README.md) identifies exactly W and D.

## 6. Split spectra at arbitrary radii

Take any trace-four X with spectrum $1+R\pm p,1-R\pm q$ in the [admissible region](../split/README.md). Here use the **actual** $a=\tau((X-I)^2)=R^2+(p^2+q^2)/2$ with $\tau=\operatorname{tr}/4$. Set
$$
 U=(X-I)/\sqrt a,\quad w=a-1,\quad g=\sqrt{\det X},\quad
 d=R^2-1+pq,\qquad \delta=(R-1)p+(R+1)q .
$$
We have $0\le g\le d\le w$. Use $m=\tau(UU')$, $z=0$ throughout the preceding proof. This uses ordinary unit vectors, so (3) applies. With $H=\tau(XX')$, Q,M the means of squared moduli and moduli of product roots, the [pairing lemma](../../joint/tube/README.md) gives $2M^2-Q\le dd'+\delta\delta'$. Since $M^2\ge H^2$, $Q\ge M^2\ge gg'$, the actual cost dominates both $.14gg'$ and $H^2-.86(dd'+\delta\delta')$. The virtual price in the proof is $.14ww'+[H^2-ww']_+$. Thus the universal deduction for using it is at most
$$
 \mathcal E=\mathbb E_{\mu^2}\max\{.14(ww'-gg'),\, .86(dd'+\delta\delta'-ww')\}.
$$
Consequently under (1) for these unit traceless parts, $L\ge.94+A^2\mathbb E V-\mathcal E$. One sufficient moment condition is a spherical 3-design in the same real five-dimensional subspace of traceless Hermitians at each mark. This allows both splits, subject to inertia. The test need not give the sign at large splits. Its units differ from the clamped mean in [Report 39](../split/README.md).

## 7. A necessary moment defect without assuming (1)

Here is a version that can be applied without knowing a sign for any discarded row covariance. At each root and leaf mark use
$$
 h=\overline m,\quad r=\overline{m^2+z/3}-.2,\quad c=\overline{m^3+mz},\quad t=\overline{mz},\quad
 Z=10(|h|+|r|)+2(|c|+|t|).
$$
For balanced spectra take the genuine planes and $\mathcal E=0$. For arbitrary spectra one may instead take the unit traceless parts and $z=0$ with the deduction in §6. In both cases
$$
 \boxed{L\ge.94+A^2\mathbb E_{\nu^2}(V-Z)-\mathcal E.} \tag{8}
$$

To see this, in the exterior region unclipping loses at most $|r|+2|h|$. In the cubic test the change in its mean is
$$
 H_0=K[(v^2-2vl)h+B r+c].
$$
There $v\in[.44,1]$, $0\le l\le.45$ and $K\le1$, so either loss is covered. On I the new formulas are
$$
 d_M=d_p-h,\quad d_T=d_p-\overline W+\bar z/3+lh-r,\quad
 d_p=(\bar e+H_0+\overline W-\bar o)/(1+b).
$$
Use $d_N=l d_M-d_T$. This adds $-(B_0-\lambda_k N_{ik})h$ to the right of (4). Clip $M_{ik},N_{ik}$ **only in the coefficient of** $d_p$ at their §4 upper bounds. With $E_{ik}=|h_{ik}|+|r_{ik}|$ the clipping amounts are at most $1.2 E_{ik},E_{ik}$. For the first use $2M_{ik}\le l_{ik}-h_{ik}+\sqrt{.2+l_{ik}^2+r_{ik}-2l_{ik}h_{ik}}$ and the tangent of the square root. The second follows directly from $n^2\le(l-m)^2$. As $|d_p|\le1.25$, clipping costs at most $3.4E_{ik}$, averaged with the same law as $E_{ij}$.

Now (6) applies with the clipped C. The other losses are bounded by
$$
 |B_0-\lambda_k N_{ik}|\,|h| + A_0(|lh|+|r|)+|1-C|\,|H_0|
 + |.35(1-C^+)-K C^-|\,|t|.
$$
Indeed the left side also gained $H_0$ from $\bar J$. The first coefficient is below .87 using $M_{ik}\le1.25$. We have $0<A_0<.59$, $-.5<C<1$, and $|H_0|\le 2.2|h|+1.02|r|+.827|c|$. These bounds and the clipping cost fit within the expectation of Z. This proves (8) by the unchanged scalar certificate. In particular, a balanced strict failure requires a positive conditional moment defect large enough to exceed the whole premium. Inequality (8) does not prove such a failure exists.
