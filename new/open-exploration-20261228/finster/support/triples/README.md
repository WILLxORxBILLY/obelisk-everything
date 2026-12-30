# 14 · Three planes close the gap between the words and the demicube

[Incidence](../../structure/planes/README.md) · [Angular formula and rigidity](../../structure/shell/README.md) · [Generator](certify.py) · [Harmonics](harmonic.py) · [Independent reader](replay.py) · [Checks](check.log) · [Lean](Triple.lean) · [Axioms](lean.log)

## Sharp theorem

Let the positive-trace part of an admissible law on $\mathbb C^4$ have the form
$$ X=\tau(I+\sqrt a\,U)/4 ,\qquad U=U^*,\quad U^2=I,\quad \operatorname{tr}U=0.$$
Allow one common $a\ge1$, arbitrary orientations including planes outside every fixed Clifford span, arbitrary masses and trace factors. Impose mean trace one. The ten words W win on this entire class **exactly** on $[7/172,1/6]$. At $7/172$ the minimum of $S+\kappa T$ is $47/2752$. The only minimizers there are W and the uniform demicube D separately, up to unitary conjugacy. Each has trace one. In the interior only W wins. At $1/6$ add the centered isotropic projection laws in a Clifford star.

Within the pair relaxation below the best bound misses the target at **every** $2<a<5/2$. A specified extension using three sampled planes suffices on the whole class. Order three is sharp for this hierarchy. No minimum polynomial degree or impossibility for all conceivable two-variable arguments is claimed. Mixed radii on unrestricted directions and split eigenvalues require more.

## Units and reduction

Use $s=64S,t=16T,\alpha=4\kappa,\beta=\alpha/(1+\alpha)$ and price $(s+\alpha t)/(1+\alpha)$. At the lower crossing $\beta=7/50,\rho=1-2\beta=18/25$, W and D cost $47/50$. Work first with trace one. For $1\le a\le2$ the [unclipped bound](../../structure/shell/README.md) gives $1+a^2/5-(1-\beta)(a-1)^2$. It is strictly concave with the smaller endpoint at 2. For $a\ge2$ put $l=1-2/a$. For two oriented planes write $m=\operatorname{tr}(UV)/4$, $z=d^2$ the squared exterior product, so the two cosines are $m\pm d$ in $[-1,1]$. The price equals $\beta(a-1)^2+a^2\mathbb E J$, with
$$
 f(m)=(1+m)(m-l)_+,\qquad
 J=\tfrac12[f(m+d)+f(m-d)]+\tfrac{\rho}4[(m+d-l)_+-(m-d-l)_+]^2 .
$$
It suffices to prove $\mathbb E J\ge G=(10l^2-27l+10)/50$. For $9/20\le l<1$ this is strict by $J\ge0$.

## Pair bound with explicit reserves

For $0\le l\le9/20$ set
$$
 v=\frac{1+l}{1+5l},\quad K=\frac2{(1+v)^2},\quad B=2v-l,\quad L=l+B/3,
 \quad c=K(v^2-2vl+3/8),\quad w=(1-m)(m-l)_+.
$$
Then $B,c>0$ and
$$
 J\ge K[(m+v)^2(m-l)+(m+B/3)z]+w/4+z/14. \tag{1}
$$

* If $m\ge l$, unclipping f only decreases it and the difference in positive parts is at least d. Thus $J\ge f(m)+(1+\rho/4)z$. Use $K(1+B/3)\le1+\rho/4-1/14$. Also $1+m-K(m+v)^2=(1-m)(2m+1+2v-v^2)/(1+v)^2\ge(1-m)/4$.
* If $m<l$, put $r=l-m$, $x=v+l$. At $d=r$ the right side is negative since
$$ K[(m+v)^2/r-m-B/3]=K(x^2/r+2r-8x/3)>Kx/7\ge1/14. $$
The strict inequality follows by completing a square as in Lean. At $d=0$ the right side is nonpositive, so linearity in z settles the interval.
* For $d>r$ the derivative of the right side in d is at most $KL^2/2+2KL(d-r)+1/7$, using $(m+B/3)r\le L^2/4$. Since $d-r\le1$ and $KL^2/2+\max(0,2KL-1)+1/7\le1/2$, this is at most $(1+l)/2+d-r$, the derivative of the averaged f. The variance is increasing.

As in [Report 11](../../structure/shell/README.md), $m,m^2+z/3-1/5,m^3+mz-3m/8$ are Gram kernels. Their coefficients in (1) are $c,KB,K$. With $H=\mathbb E m=\|\mathbb E U\|^2_{\rm HS}/4$,
$$
 \mathbb E J\ge F+cH+\mathbb E w/4+\mathbb E z/14,\quad
 F=K(B/5-v^2l),\qquad
 \Delta=G-F=\frac{3l(1-2l)(1-5l)}{50(1+3l)}. \tag{2}
$$
This proves the bound when $l=0$ or $1/5\le l\le9/20$, strictly for $l>1/5$. The remaining case has $\Delta>0$.

## The constraint that needs a third point

Fix $0<l<1/5$. If any law has $\mathbb E J\le G$, choose a minimizing law on the compact orbit. It exists by continuity and weak compactness. Its potential against every point is at least its energy by differentiation toward a point mass, so the potential equals that energy on its support by continuity and averaging. Since f is convex on $[-1,1]$, $J\ge f(m)$. For independent samples $x,y,u$, let $p_{xy}=(m_{xy}-l)_+$ and $n_{xy}=(l-m_{xy})_+$. At anchor x define rows by averaging over y,
$$
 h=\mathbb E_y m,\quad R=\mathbb E_y m^2,\quad g=\mathbb E_y f(m)\le G,\quad
 p=\mathbb E_y p_{xy},\quad \bar w=\mathbb E_y w,
$$
$$
 M=\mathbb E_y n_{xy}=p+l-h,\qquad
 T_*=\mathbb E_y m n_{xy}=g-p+lh-R,\qquad
 N=\mathbb E_y n_{xy}^2=lM-T_*.
$$
The following inequality charges excess alignment of negative neighbors against the positive edges available **at those neighbors**,
$$
 \boxed{\mathbb E[T_*^2-lM^2-pN]\le0.} \tag{3}
$$
Indeed, identify each plane with its unit bivector. Project $\mathbb E_y n_{xy}y$ onto x to obtain $T_*$. Its squared norm is $\mathbb E_{y,u}n_{xy}n_{xu}m_{yu}$. Subtract $lM^2$, replace $m_{yu}-l$ by $p_{yu}$ and use $2n_{xy}n_{xu}\le n_{xy}^2+n_{xu}^2$. Integrate and permute the root to y or u. This gives $\mathbb E pN$. Projection also gives $\mathbb E h^2\le H$, and the second Gram kernel gives $\mathbb E R\ge1/5-\mathbb E z/3$.

## Charging all defects

Write $e=G-g\ge0$, $b=p-G/2=(\bar w-e)/2$, and set
$$
 A=1/5-3G/4,\quad J_0=1/5-G-3l^2-2lG,\quad W_0=l(-2/5+3G+2l),
$$
$$
 D=A^2-G^2/16-l(l+G/2)(l+G)
 =l(1-5l)(20l^3+176l^2+519l+170)/5000.
$$
Expanding the expression in (3) gives exactly
$$\begin{aligned}
 T_*^2+pT_*-lM(M+p)
  ={}&D+2A(R-1/5+e)+J_0 b+W_0 h\\
     &-(1/4+2l)b^2+3lbh-lh^2+(T_*+p/2+A)^2.
\end{aligned}$$
Drop the square and use $3lbh\ge-lh^2-9lb^2/4$, $b^2\le G(\bar w+e)/4$ since $0\le p\le g\le G$. The coefficient loss on each of $\bar w,e$ is bounded by
$$
 |J_0|/2+(1+17l)G/16\le1/10\le 2A.
$$
Since $W_0\ge0$, integration gives
$$
 D\le(2A/3)\mathbb E z+\mathbb E w/10+2lH
 \le C(\mathbb E z/14+\mathbb E w/4+cH)\le C\Delta,\qquad C=1/2+4l .
$$
Here $C/14\ge2A/3$, $C/4\ge1/10$ and $Cc\ge2l$. But
$$
 \boxed{D/\Delta-C=\frac{60l^4+548l^3+4133l^2+129l+20}{300(1-2l)}>0.} \tag{4}
$$
This contradiction excludes the entire open interval, including singular, atomic and continuous minimizers. The proof uses no independence of angular coordinates within a point.

## Equality, multipliers and traces

At either remaining contact, (2) forces $H=\mathbb E z=\mathbb E w=0$, and the second Gram defect is zero. By [Report 07](../../structure/planes/README.md) the second moment is an incidence moment of maximal norm, hence a star. Complements have zero centered defect but $\mathbb E z=3/10$. Within the star the law is centered and isotropic and (1) allows only $1,l,-v$ as inner products by inspection at $d=0$. At $l=0$ these give five signed axes of mass $1/10$ each by taking the first two moments at each atom. At $l=1/5$ the three row counts are $1,10,5$ out of sixteen. The [negative-neighbor basis argument](../../structure/shell/README.md#rigidity-at-the-second-radius) gives precisely D. The [upper switch](../../structure/shell/README.md) and linear interpolation now prove the claimed interval and uniqueness. D beats W below it, P above it, by the [exact prices](../../structure/probes/README.md).

Discard nonpositive traces and all their pairs in the lower bound at these positive multipliers. Both pair costs are nonnegative. Weight the remaining normalized points by $\tau^2$. On any truncation the lower bound is multiplied by $(\int \tau_+^2)^2$ with the integral restricted to that truncation. Take increasing truncations. The full factor is at least one, with equality only for constant trace one by the mean constraint. This argument includes unbounded trace and any dependence of trace on orientation.

## Exact order-two optimum on the whole missing interval

Take the relaxation consisting of an exchangeable pair of planes, with nonnegative mean for every continuous PSD kernel. This contains every iid pair. On $0<l<1/5$ its minimum of $\mathbb E J$ is exactly F. Equation (1) is a certificate. For the reverse bound choose a uniform rotated pair in one Clifford star with masses
$$
 x=\frac{1-5l^2}{10(1-l)(1+3l)},\quad
 y=\frac{(1+5l)^3}{10(1+3l)(1+2l+5l^2)},\quad
 z_*=\frac4{5(1-l)(1+2l+5l^2)}
$$
at $1,-v,l$ respectively. Its moments through degree three are $1,0,1/5,0$. Its conditional cost is the constant $2(1-l)x=F$. It defeats every continuous PSD pair minorant with a larger constant, even if the minorant is specified on **all** planes.

**Correction after independent review.** Report 11 and the first draft of this report used the wrong transverse density. A coordinate on the sphere in four real coordinates has second moment $1/4$, not $1/5$. The corrected density follows from slicing by latitude and the even moments below follow by integration by parts. The new ledger and reader replace both old tail checks. The order-three proof above never used the harmonic tail.

Here are details extending the [short-interval harmonic proof](../../structure/shell/README.md#an-obstruction-at-every-harmonic-degree). By the zonal decomposition proved there it suffices that $x+yP_j(-v)+z_*P_j(l)\ge0$ for all j, where
$$ P_j(t)=\mathbb E(t+i\sqrt{1-t^2}\,s)^j,\qquad s\text{ has density }2\sqrt{1-s^2}/\pi\text{ on }[-1,1]. $$
The first moments settle degrees 0 through 3. [Rational coefficients](harmonic.csv) settle degrees 4 through 11 on $[0,1/10],[1/10,1/5]$, after removing a factor l in odd degrees and also $1-5l$ in degree 7.

For $j\ge12$ the modulus is bounded by $H_{12}(t)=\mathbb E(t^2+(1-t^2)s^2)^6$ with $\mathbb E s^{2i}=\binom{2i}i/(4^i(i+1))$. On $[1/50,1/5]$ we check $x-yH_{12}(v)-z_*H_{12}(l)>0$. Below $1/50$ and in even degree, $P_j(-v)=P_j(v)\ge-1/2$ by PSD on three equiangular vectors of inner product v. We check $x-y/2-z_*H_{12}(l)>0$. In odd degree $j\ge13$, $P_j(0)=0$. Write $r=|t+i\sqrt{1-t^2}\,s|$. For $j\ge3$, $j(1-r^2)r^{j-1}\le1$. The maximum occurs at $r^2=(j-1)/(j+1)$ and $(1+2/(j-1))^{(j-1)/2}\ge2$. The derivative of the base has modulus at most $(1-t^2)^{-1/2}$. Differentiating and using $\mathbb E(1-s^2)^{-1}=2$ gives
$$
 |P_j'(t)|\le 2/(1-t^2)^{3/2}<41/20,\qquad 0\le t\le1/50 .
$$
The final check is $(x-yH_{12}(v)-41z_*l/20)/l>0$ by continuous extension. These tests cover infinite harmonic degree.

## Where the order count comes from

For a precise order-three test, require exchangeable triples with the above pair conditions, and write products of rows as expectations of functions on xy and xu. Require nonnegative averaged squares of rows, and
$$ \mathbb E[k_{xy}k_{xu}(m_{yu}-m_{xy}m_{xu})]\ge0 $$
for $k=1,n$ (the squared transverse projection). For a minimum at most G require also $\mathbb E[(G-J_{xy})k_{xu}]\ge0$ for nonnegative pair functions k. These are all necessary for iid minimizers. The proof above works literally with averaged products. In particular the bound on the mean of $b^2$ uses only the nonnegativity of $(G-p)\bar w$ and $pe$ in this sense, since $J\ge f\ge p_{xy}$. The dropped squares are squares of rows. The two-point obstruction even has constant conditional cost. Thus adding just these order-three tests breaks the pair barrier.

There is an especially short obstruction for the exact false statistics even **without** the optimality condition. On their star the mean feature and centered second moment vanish for an iid realization. Hence its three row masses are the same at each point by the first two moments. Project the mean of the negative-neighbor indicator times the neighbor vector onto the anchor. Its squared length is at least $v^2y^2$ but at most $ly^2+(1-l)xy$ since unequal neighbors have product at most l. Yet
$$
 y(v^2-l)-x(1-l)=
 \frac{2l(1-5l)(5l^2+4l+1)}{5(3l+1)(5l^2+2l+1)}>0 .
$$
In the broader plane problem equality at F already forces a single star for iid realizations by (1) and incidence. Equation (3) makes the test stable against deviations from those three angles. It bounds the **combined** losses needed to repair the pair law.

## Reproduction

Run the two generators and then the independent reader in this directory with Python 3 and SymPy. Run Lean 4.36 with matching Mathlib. The [scalar table](coefficients.csv) and [harmonic table](harmonic.csv) store ascending coefficients of $(1+t)^r P((a+bt)/(1+t))$ for each degree-r numerator or denominator on $[a,b]$. The first table has $a=0$ and includes a strictness flag. Nonnegative coefficients and the indicated endpoint tests suffice. Replay reconstructs each rational function by a separate recurrence and verifies the identities by exact interpolation. Common denominators need degree at most 40 by inspection (at most 12 powers each for the two angular arguments, four for probabilities, two factored zeros and the remaining scalar terms). Ledger degrees are at most 32, so 81 distinct checks suffice after cross multiplication. Lean verifies the displayed scalar core including the strict final contradiction. Projection, harmonic analysis, compactness, equality and the measure argument are written proofs.
