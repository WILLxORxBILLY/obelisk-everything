# 20 · Independent triples with conditional radii

[Angular variables and physical normalization](../../support/codes/README.md#1-units-and-the-actual-pair) · [Original shell theorem and corrected harmonics](../../support/triples/README.md) · [Compactification](../../support/mixed/README.md) · [Exact generation](build.py) · [343 coefficients](radius.csv) · [Independent reader](replay.py) · [Lean](Rows.lean)

## 1. Result

Use $L=64(S+\kappa T)/(1+4\kappa)$ at $\kappa=7/172$, with target $47/50$. Start with any probability $\mu$ of balanced trace-one shapes $(I+\sqrt a\,U)/4$ with $2\le a\le5/2$. Write $\nu=a\mu/\mathbb E_\mu a$, $i=1-2/a$, so $0\le i\le1/5$. Each point is a unit simple bivector x. For two points let $m=x\cdot y$, $z=|x\wedge y|^2$. A sufficient condition at each radius j, almost surely and against almost every sampled anchor x, is
$$
 \mathbb E_{y\mid j}m=0,\qquad
 \mathbb E_{y\mid j}(m^2+z/3)=1/5,\qquad
 \mathbb E_{y\mid j}(m^3+mz)=0 .
 \tag{1}
$$
Also suppose $\mathbb E_{\nu^2}mz\ge0$. Then
$$
 \boxed{\displaystyle
 L(\mu)-47/50\ \ge\
 \tfrac32(\mathbb E_\mu a)^2
 \left[\operatorname{Var}_\nu(i)/50+
 \mathbb E_\nu(5i)^2(1-5i)/1000\right].}
 \tag{2}
$$
Here and below the second expectation is of the whole cubic. W and D are the only equality laws **at the target**, up to conjugacy. By the [balanced upper switch](../../structure/bridge/README.md) and interpolation W wins throughout $[7/172,1/6]$ in this class. D makes the lower end sharp.

For example, at each radius use an arbitrary spherical 3-design in a Clifford star, varying both the design and the star with radius. This can include D with arbitrary rotation and no sign reversal. The first and third tensors vanish. To see the second constraint, project x onto the star with squared length b. The five star basis vectors have sums of $m^2,z$ equal to $b,3(1-b)$ by counting complement edges. Both expressions are quadratic in y. Thus (1) holds even across different stars, and the vanishing third tensor implies the last joint test. Mixtures of such designs at each radius work too. The proof below gives a signed error test (9) **without** any design assumption.

General mean-one trace laws are covered by imposing the hypotheses on the normalized positive-trace part reweighted by trace squared as in Report 15. Restore the square of its total mass on the entire lower bound, including the constant. Nonpositive traces add only nonnegative costs. Equality at the target requires trace one. All decimal constants below are rational.

## 2. A family of necessary conditions on one common law

Let x be a unit vector sampled from **any** probability, with scalar marks t and q, and set $\ell_{xy}=q_xq_y-t_xt_y$, $p_{xy}=(m_{xy}-\ell_{xy})_+$, $n_{xy}=(\ell_{xy}-m_{xy})_+$. For any bounded nonnegative weight function $f(x,y)$ and any probability on the anchors, draw y and u independently from one common leaf law. With $V_x=\mathbb E_y f(x,y)y$, write $T_x=x\cdot V_x$. Then
$$\begin{aligned}
 &\mathbb E_{x,y,u}\big[f(x,y)^2p_{yu}+\ell_{yu}f(x,y)f(x,u)\big]-\mathbb E_x T_x^2\\
 &=\mathbb E_x\|V_x-T_x x\|^2+
 \mathbb E_{x,y,u}\left[f(x,y)f(x,u)n_{yu}
 +\tfrac12 p_{yu}(f(x,y)-f(x,u))^2\right]\ \ge0 .
 \tag{3}
\end{aligned}$$
This follows by expanding the squares, using symmetry in the leaves and $\|V_x\|^2=\mathbb E_{y,u}f(x,y)f(x,u)m_{yu}$. It permits arbitrary reweighting of the leaves **together**, and arbitrary anchoring on strata. It also applies to split matrices as unit traceless Hermitian vectors under normalized trace. No spectrum enters (3).

For the rest use three iid draws from $\nu$, $t_i=\sqrt{(1-i)/2}$, $q_i=\sqrt{(1+i)/2}$ and $f=n$. Let i be the anchor's mark and j,k the other two marks, independent copies. Write $p_{ij},M_{ij},T_{ij},N_{ij}$ for expectations of $p,n,mn,n^2$ over y conditional on j, holding **x itself** fixed. Integrating (3) and moving the root in its first term to y gives
$$
 \mathbb E[T_{ij}T_{ik}-\ell_{jk}M_{ij}M_{ik}-N_{ij}p_{ik}]\le0 .\tag{4}
$$
The two rows in the last product now have a common root. It would be invalid to require (4) separately for every fixed triple of marks. Conditional expectations here can be disintegrated on compact metric spaces, or computed by weighted sums.

## 3. Paying for deviations at an individual pair

Write $l=\ell_{ij}$, $b=q_iq_j+t_it_j$. Thus $0\le l\le.2$ and $.994\le b\le1$ by the angle ranges (see §5). The angular part J of the price divided by the product of squared radii is
$$
 J=\mathbb E_c[(c-l)(c+b)]_+
  +.72\operatorname{Var}_c\max(q_iq_j,|t_it_j+c|),
 \quad c=m\pm\sqrt z
$$
with equally likely signs. The normalized excess is $J-G_{ij}$ with $G_{ij}=.94t_i^2t_j^2-.14q_i^2q_j^2$. Define
$$\begin{gathered}
 v=(1+l)/(1+5l),\quad K=(1+b)/(1+v)^2,\quad B_0=2v-l,\quad
 P_{ij}=P(l)=(1-5l^2)/(10+30l),\\
 W=(1-m)(m-l)_+,\quad o=J-(m+b)(m-l)_+,\quad
 e=J-K[(m+v)^2(m-l)+(m+B_0/3)z].
\end{gathered}$$
Convexity gives $o\ge0$. The estimate used below is, for $.1\le A\le.25$, $0\le B\le.38$, $C=(A+B)/(1+b)$,
$$
 (2/3-C)e+Co\ \ge\ (C-A)W+(A/3+.2275m)z . \tag{5}
$$
In fact $C\le19/60$, $2/3-C\ge.35$, and $C-A\le.15$.

**Above the clip** $m\ge l$, dropping clipping gives $o\ge1.18z$, strengthened to $1.72z$ for $m\ge.6$. Indeed the larger modulus rises above the common floor by $m-l+\sqrt z$. If the smaller is clipped the difference is at least $\sqrt z$, and otherwise it is $2\sqrt z$. The lower cosine cannot fall below $-b$ here since $1-b\le2l$ by the angle range. For $m\ge.6$ both cosines exceed or equal l. Also
$$
 (m+b)(m-l)-K(m+v)^2(m-l)
 = W[K(m+1+2v)-1]\ge .45 W .
$$
The coefficient $K(m+B_0/3)$ is at most .75 up to .6 and at most 1.05 throughout. Hence $e\ge .45W+.43z$ up to .6 and $e\ge .45W+.67z$ above. Substitution gives (5).

**Below the clip** set $r=l-m$, $X=v+l$, $d=\sqrt z$. We prove
$$ e\ge\max(0,.24+.65m)z .$$
For $d\le r$ it suffices to compare the polynomial plus the proposed reserve with zero at $d=0,r$ since J is nonnegative. At r the zero-reserve comparison reduces to $X^2+2r^2-8Xr/3\ge0$. For the affine reserve it is
$$
 KX^2+(2K+.65)r^2-(8KX/3+.24+.65l)r\ge0 .
$$
This is linear in K, and the discriminant is nonpositive at both endpoint choices $b=.994,1$. For $d=r+u$, $0\le u\le1$, the positive upper branch alone contributes $(l+b+u)u/2$. The polynomial with reserve grows by at most
$$
 (.79-1.14r)(2r+u)u\le(.497+u/2)u
$$
for the affine reserve since $KX\le5/8$, $K\ge.49$. For zero reserve the coefficient is at most $5/12-.49r$ instead. In this latter case check $(5/12-.49r)(2r+u)\le.497+u/2$ at $u=0,1$ by completing squares, as for the first bound. Thus both comparisons persist. Since $.35(.24+.65m)=.084+.2275m$, (5) follows. [Exact arithmetic](build.log) checks the stated univariate estimates by substituting $l=t/(5+5t)$ and testing coefficient signs after clearing denominators. The endpoint at infinity follows by continuity.


## 4. Summing over the same measure

Write $T^0_{ij}=P_{ij}-.2$, $M^0_{ij}=l+P_{ij}$, $N^0_{ij}=lM^0_{ij}-T^0_{ij}$. Let $D_{ijk}$ denote the left integrand in (4) at these baseline rows and $\Delta_{ij}=G_{ij}-(1+b)P_{ij}$. Use a bar for the conditional average at x,j. Set
$$
 h=\bar m,\quad R=\overline{m^2+z/3}-.2,\quad
 g=K[(v^2-2vl)h+B_0R+\overline{m^3+mz}],\quad d_p=p_{ij}-P_{ij}.
$$
These definitions imply
$$\begin{aligned}
 \bar J&=(1+b)P_{ij}+\bar e+g,\qquad
 d_p=(\bar e+g+\bar W-\bar o)/(1+b),\\
 d_T&=T_{ij}-T^0_{ij}=d_p-\bar W+\bar z/3+lh-R,\\
 d_M&=M_{ij}-M^0_{ij}=d_p-h,\qquad
 N_{ij}-N^0_{ij}=l d_M-d_T.
\end{aligned}$$
Indeed $K(B_0/5-v^2l)=(1+b)P_{ij}$ and $mn=mp+lm-m^2$. In (4) discard $\mathbb E_x(\mathbb E_j d_T)^2\ge0$. Expand the product of the M rows by differences and use the symmetry exchanging j,k. In the last term use $N_{ij}p_{ik}-N^0_{ij}P_{ik}=N_{ij}(p_{ik}-P_{ik})+P_{ik}(l d_M-d_T)$. It follows that
$$
 \mathbb E D_{ijk}\le \mathbb E[A d_T+B' d_p-(B'-N_{ik})h],\qquad
 A=.4-3P_{ik},\quad B'=\ell_{jk}(M^0_{ik}+M_{ik})+N_{ik}+lP_{ik}. \tag{6}
$$
Take $B=\min(.38,B')$. In particular $.1\le A\le.25$. Substituting the row identities, the integrand on the right of (6) becomes
$$
 C(\bar e+g-\bar o)+(C-A)\bar W + A\bar z/3
 +(Al-B'+N_{ik})h-AR+(B'-B)d_p .
$$
Equation (5) applies **before averaging over y** since the coefficients depend only on x,j,k. Thus, defining
$$
 \mathcal R=\mathbb E[(2/3-C)g+.2275\overline{mz}
 -(Al-B'+N_{ik})h+AR-(B'-B)d_p],
$$
we have
$$
 \tfrac23\mathbb E_{\nu^2}(J-G)\ \ge\
 \mathbb E[D_{ijk}-\tfrac23\Delta_{ij}] + \mathcal R .\tag{7}
$$
Under (1) we have $g=h=R=0$ and $B'=B$. Indeed $N_{ik}\le.2+\ell_{ik}^2\le.24$ and $M_{ik}\le(\sqrt{.2+\ell_{ik}^2}+\ell_{ik})/2\le.35$ by Cauchy. Also $M^0_{ik}\le.25$ by the derivative bounds on P, giving $B'\le.2(.25+.35)+.24+.02=.38$. So $\mathcal R\ge0$ given the remaining joint test. Neither sign balance nor constant potential is required.

## 5. The three-radius certificate

Let $I=5i,J'=5j,K'=5k$ in $[0,1]$. We prove
$$
 \mathbb E[D_{ijk}-\tfrac23\Delta_{ij}]
 \ge \mathcal P:=\mathbb E[(i-j)^2/100+I^2(1-I)/1000] . \tag{8}
$$
For a pair write $s=(i+j)/2$, $d=(i-j)^2$. Set $t_i=\cos\theta_i$. Then $2\theta_i=\pi/2+\arcsin i$, $b=\cos(\theta_i-\theta_j)$ and $lb=s$. Thus $1-b\le d/(8\cdot.96)\le.131d$, $b\ge.994$ and $s\le l\le s+.027d$. Also $1-b\le2l$ by these bounds. Since $-.3\le P'\le0$ on this interval, with $p=P(s)$ we get
$$
 P_{ij}\le p,\quad M^0_{ij}\le s+.027d+p,\quad
 N^0_{ij}\le.2+s^2-(1-s)p+.023d,\qquad
 \Delta_{ij}\le .2(1+ij)-.27(i+j)-2p+.03d .
$$
For N the added coefficients sum to at most $.027(.4+.1+.3)$, for $\Delta$ to at most $.131(.1)+2(.3)(.027)$.

In $D_{ijk}=(.2-P_{ij})(.2-P_{ik})-\ell_{jk}M^0_{ij}M^0_{ik}-N^0_{ij}P_{ik}$ use these upper bounds in every occurrence, and do the same for subtracted $\Delta$. Subtract the proposed premium in (8). **Average over the six permutations** of I, J′, K′, using independence and identical law. The resulting function is nonnegative on the closed cube. In detail multiply by
$$
 281250000000000\,(10+3I+3J')(10+3I+3K')(10+3J'+3K').
$$
Each denominator cancels, since the two factors involving P in a product always use different edges. Counting degrees gives at most six in each variable. In the tensor Bernstein basis of degree six [the numerator](radius.csv) has 338 positive and five zero coefficients. This proves (8) including repeated or extreme radii. The [reader](replay.log) independently evaluates the ledger and the rational lower expression on the full product of seven distinct nodes along each axis. Polynomial interpolation proves identity. [Lean controls](lean.log) include (3)'s edge term, the row algebra and the key quadratic comparison.

Combining gives the unconditional diagnostic on this band,
$$
 \boxed{L(\mu)-.94\ \ge\ \tfrac32(\mathbb E_\mu a)^2(\mathcal P+\mathcal R).}\tag{9}
$$
This proves (2). At target equality under its hypotheses, (8) forces a constant mark at zero or .2. Report 14 supplies the two equality laws. More generally even with failed moment tests a cheaper law requires $\mathcal R<-\mathcal P$. For arbitrary split spectra on the band take $a=\operatorname{tr}((X-I)^2)/4$ for trace-four X, use x equal to the normalized traceless part, $z=0$ and m its normalized trace inner product. Apply this argument with the virtual scalar J evaluated at m. Simple bivectors were only used for the actual price formula. To (9) **add**
$$
 (\mathbb E_\mu a)^2\mathbb E_{\nu^2}
 \left[C(X/\sqrt a,Y/\sqrt{a'})-.14 q_i^2q_j^2-J\right]
$$
where C is the [actual price](../split/README.md). This is an identity for the correction, without a sign assertion. It retains (3) on all spectra. Controlling the combined signed remainder or finding a defeating measure is open.

## 6. Even four jointly sampled planes can pass the wrong tests

In [hidden-return 04.6](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b28d9b9897622839569b9bd345b86f25a9376985/new/hidden-return/04/REPORT-04.md#L70-L83), three restored sign probes at agreement probability $1/4$ give a PSD sign Gram but no common assignment, since every assignment has at least one agreeing edge. The hypotheses here differ. Even **actual exchangeable joint realizability through four points** alongside all continuous PSD pair tests does not suffice for our independent sampling constraints.

Use the [corrected Report 14 pair law](../../support/triples/README.md#exact-order-two-optimum-on-the-whole-missing-interval) at $0<l<1/5$ with masses
$$
 x=P(l)/(1-l),\qquad y=(1+5l)^3/[10(1+3l)(1+2l+5l^2)],\qquad 1-x-y
$$
at cosines $1,-v,l$. Draw one of the following experiments with weights $x,3y,1-x-3y$ and uniformly permute four slots, then apply a common Haar rotation in a single star.

* All four vectors coincide.
* Use two matched pairs with cosine $-v$ inside either pair and l across them.
* Use four vectors with all off-diagonal cosines l.

The weights are nonnegative by [the scalar checks](build.log). The middle Gram has eigenvalues $1+v$ twice and $1-v\pm2l$ with $1-v-2l=2l(1-5l)/(1+5l)\ge0$. The last is positive definite. All fit in five dimensions. Each pair has exactly the required isotropic law, since two of six edges in the middle experiment are matched. Its conditional angular moments at every root have the target values, and every continuous PSD kernel has nonnegative pair expectation by the corrected harmonic proof. Yet iid draws from any one law with that pair distribution are impossible. On the single shell the rows in (4) would be constant with the baseline values (by the pair conditional distribution), giving $\mathbb E D_{ijk}>0$ by (8) and $\Delta_{ii}>0$ from Report 14. At $l=1/10$ the weights are $19/234,81/130,173/585$ and the violation of (4) is exactly $87/33800$. This is a failure of the relaxation, not an admissible improvement. No claim is made about exchangeability at arbitrary finite order.
