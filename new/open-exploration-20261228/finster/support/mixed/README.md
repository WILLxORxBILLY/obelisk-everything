# 15 · Mixed radii, conditional reversal and the remaining unrestricted test

[Three-plane theorem](../triples/README.md) · [Pair price](../codes/README.md#1-units-and-the-actual-pair) · [Independent radial check](replay.py) · [Triangles](edges.csv) · [Generator](edges.py) · [Logs](check.log) · [Lean](Midpoint.lean) · [Axioms](lean.log)

Take the crossing $\kappa=7/172$ in spin two. The following two classes of balanced spectra have **arbitrary orientations, mixed radii and mixed traces**. Each has minimum $S+\kappa T=47/2752$.

1. If squared radius a and oriented plane are independent under the squared-positive-trace weighting, allow all $1\le a<\infty$. Only W or D minimizes. The proof applies individually to every cross pair of radii averaged against two independent samples from the same angular law.
2. If the conditional angular law at almost every a is invariant under $U\mapsto-U$ in that weighting, allow arbitrary dependence on $1\le a\le3362/961$. Only W minimizes. This includes radius-dependent choices of stars and of non-star configurations.

In both statements scale the positive-trace points to trace one. The only trace allowed at equality is one by [Report 14](../triples/README.md#equality-multipliers-and-traces). Truncate by radius after weighting. For a finite-price law the weighting is finite by the moment argument below. These conditions are alternatives. Neither follows from merely averaging signed points from different radii.

## Midpoint argument

In units $L=64(S+\kappa T)/(1+4\kappa)$ put $\beta=7/50$. For two radii write $t=1/\sqrt a,s=1/\sqrt b$. Divide the pair excess over $47/50$ by ab. By [the block formula](../codes/README.md#1-units-and-the-actual-pair) this is at least
$$
 B(t^2,s^2)+\tfrac12\sum_{c=m\pm d}[H(t,s,c)]_+,
\quad B(X,Y)=\frac{7(1-X)(1-Y)-47XY}{50},
\quad H=c^2+2tsc+t^2+s^2-1.
$$
The sum counts multiplicities. We dropped a nonnegative variance. The stronger claim is
$$
 \boxed{\mathbb E_{\rm common\ angular\ law} L_{\rm pair}(a,b)
 \ \ge\ 47/50+(\sqrt a-\sqrt b)^2/4000.} \tag{1}
$$
There is no restriction on that angular law. Averaging gives a premium at least $\operatorname{Var}\sqrt a/2000$ in these units.

First verify that Report 14 holds **even after dropping the variance** at the lower crossing. In its equation (1) only the branch $m\ge l$ used the variance. When $m\le3/4$, $K(m+B_{\rm ang}/3)\le13/14$, where $B_{\rm ang}=2v-l$. Indeed $2(3/4+(2v-l)/3)/(1+v)^2$ decreases in both variables here. Use the corners $(v,l)=(5/9,0),(29/65,1/4)$ on either side of $l=1/4$, giving $363/392,130/141$. When $m\ge3/4$, $1+m-K(m+v)^2\ge(5/8)(1-m)$. After paying $w/4$, the remaining $(3/8)(m-l)(1-m)$ covers $(9/50)d^2$ since $m-l\ge3/10$ and $d\le1-m\le1/4$. For $a\le2$ the proof already dropped variance. Thus the entire lower bound survives.

Put $r=(t+s)/2,u=r^2,h=(t-s)^2/4$. Then
$$
 H(t,s,c)=H(r,r,c)+2h(1-c),\qquad
 B(t^2,s^2)=B(u,u)+h(8u/5-7/25-4h/5).
$$
If the coefficient of h is at least $1/1000$, apply the strengthened common-radius bound to $a'=1/u$. The remaining cases follow from two elementary inequalities with $0\le h\le\min(u,1/4)$.

* At $u\le249/1000$, B itself exceeds $h/1000$, by bounding $(u-h)^2\le(249/1000)(u-h)$.
* Otherwise, if the coefficient is smaller than $1/1000$, then $u-h\le103/1000$. The angular expectation of the unclipped H is at least $1/5+2(u+h)-1$ by the first two Gram kernels. Adding B gives at least $43(u+h)/25-33/50-4(u-h)^2/5>h/1000$. See [Lean](Midpoint.lean).

Multiply by ab to get (1). At zero radial variance equality is classified by Report 14 for the actual price. Interpolation with the [upper endpoint for heterogeneous balanced spectra](../../structure/bridge/README.md#where-an-unrestricted-failure-at-the-upper-switch-must-live) now gives the entire sharp W interval on class 1. At $1/6$ the elementary unclipped bound rules out $1<\mathbb E a<2$ strictly and (1) rules out $\mathbb E a>2$ by changing $\beta$ from $7/50$ to $2/5$, since the variance term is also absent in the proof of (1). More explicitly the dropped-variance price increases by $(13/50)(\mathbb E a-1)^2$ and the target by $13/50$. When $\mathbb E a=2$ equality forces constant radius. At $\mathbb E a=1$ use projection rigidity.

## Reversal at each radius

Set $p=t^2+s^2-1$, $k(t)=1+23(t^2-1/2)/40-(t^2-1/2)^2$ and $K=k(t)k(s)$. On $31/(41\sqrt2)\le t,s\le1$ and $0\le y\le1$ the certificate proves
$$
 B(t^2,s^2)+\frac{[p+y^2+2tsy]_++[p+y^2-2tsy]_+}2
 \ge K(y^2-1/5). \tag{2}
$$
Equality requires $t=s=1/\sqrt2$. Write $q=\sqrt{1-t^2},q'=\sqrt{1-s^2}$, $\ell=qq'-ts$, $b_0=qq'+ts$. The breakpoints in y are $0,|\ell|,b_0,1$. The clipped average at them is respectively
$$
 [p]_+,\quad 2ts[-\ell]_+,\quad 2ts b_0,\quad 1+p.
$$
Between breakpoints the gap is either affine in $y^2$ or a quadratic in y with leading coefficient $1/2-K\le0$. So the four tests and $K\ge1/2$ suffice.

**Exact domain.** Parametrize $t=\cos(\pi/4+2\arctan x)$, hence $\sqrt2(t,q)=(1-2x-x^2,1+2x-x^2)/(1+x^2)$. Use variable y' for s. The sorted domain $x\ge y'$ is contained in $[-5/12,1/9]^2$, since $1-\sqrt2>-5/12$. On the actual domain $\ell\ge0$ iff $x+y'\ge0$, and $p=-\ell b_0$. Extend the resulting polynomials alone to the slightly larger triangles. Split along the sign line and use triangles from the origin to successive vertices
$$
 (4,4)/36,\quad(4,-4)/36,\quad(4,-15)/36,\quad(-15,-15)/36.
$$
The first triangle uses $\ell\ge0$. The other two use $\ell\le0$. On each triangle with nonzero vertices e and f put $(x,y')=(ie+jf)/(1+i+j)$ for $i,j\ge0$. Clearing positive denominators gives nonnegative coefficients and positive pure highest powers of both variables. Thus the inequalities are strict away from the origin, including the outer edge by homogenization. [edges.py](edges.py) proves all 15 signs directly. [replay.py](replay.py) independently reconstructs those polynomials up to positive scale from rational values by successive finite differences. Multiplication by $[(1+i+j)^4(1+x^2)(1+y'^2)]^6$ clears the knot tests (degree at most 24), and power four clears the K test (degree at most 16). The grid sizes are degree plus one in each variable. [Logs](check.log).

Average (2) over the conditional reversals and use both $y=|m\pm d|$. The right hand side becomes $K(m^2+d^2-1/5)$, with nonnegative integrated contribution even after multiplication by ab. Indeed $m^2+d^2/3-1/5$ is the centered symmetric-square Gram kernel, $ak(t)$ is a single radial feature and $k(t)>0$ on this interval. This proves class 2, with equality reduced to the word orbit. The cutoff is sufficient. No sharp radius cutoff is asserted.

## An unrestricted compact test with whole-support constraints

Here is a necessary and sufficient alternative for the **unrestricted** lower switch. It gives a finite detection bound for any fixed strict deficit and a necessary quantitative dependence or splitting test. It does not decide whether such a deficit exists.

Write $\tau=\operatorname{tr}/4$ and $C(X,Y)$ for the price of $X/4,Y/4$ in the units L. With product root moduli r and mean over four slots,
$$
 C=(1-\beta)\operatorname{mean} r^2-(1-2\beta)(\operatorname{mean}r)^2
 \ge\beta|\tau(XY)|^2 .
$$
For independent samples from any law with finite price this bounds the second moment of $\|X\|^2=\tau(X^2)$ in the sense $\mathbb E\|X\|^2<\infty$. Indeed on each bounded truncation the unnormalized integral of $|\tau(XY)|^2$ is the squared norm of a second-moment matrix in real dimension 16, at least the square of its trace divided by 16. In particular trace reweighting is legitimate.

Scale positive traces to one and use $X$ with $\tau(X)=1$ after multiplying by four. Then $a=\tau((X-I)^2)\ge1$ by inertia and Cauchy. Write $Y=X/\sqrt a=tI+V$ with $t=1/\sqrt a$, $\tau V=0,\tau(V^2)=1$. Include the boundary $t=0$ in the compact set of all such pairs $(t,V)$ with $0\le t\le1$ and the original inertia constraint on Y. Pass to probabilities proportional to a times the trace-reweighted mass. Define the continuous kernel
$$
 Q(Y,Z)=C(Y,Z)-(47/50)t^2s^2,\qquad \delta=-\min_\nu\iint Q\,d\nu\,d\nu .
$$
The minimum exists by compactness and continuity of the unordered polynomial roots. It is at most zero by W. The unrestricted switch holds iff $\delta=0$. A strict improvement gives a negative value by this reweighting, discarding nonpositive traces as above. Conversely the potential of a minimizing law is at least $-\delta$ everywhere, with equality throughout its support by first variation. If $\delta>0$, every support point satisfies
$$
 t^2\ge50\delta/47,\qquad a\le47/(50\delta).
$$
This follows from nonnegative C. Thus one can undo the weighting by $t^2$ and normalize to get an actual strict improvement. Moreover the matrix $(Q(Y_i,Y_j)+\delta)_{ij}$ is PSD for **every** finite list in that support. For a finite signed combination, subtract its total mass times the minimizing probability. Approximate each atom by the conditional probability of an increasingly small ball. The resulting zero-mass variation has bounded density for each fixed choice of balls, so the second variation is nonnegative. Pass to the limit and use constant potential. This argument includes arbitrary support cardinality and all principal minors.

There is also a finite witness bound. For N iid samples from a minimizer the expected empirical energy is at most $-(1-1/N)\delta+64/N$ since $\|Y\|_{\rm op}\le\sqrt8$ and hence $C(Y,Y)\le64$. For $N>1+64/\delta$ some empirical law wins. After undoing the weighting, inertia-preserving rational perturbations of those trace-one shapes and masses still win. Indeed first approximate boundary spectra by strict signature $(2,2)$ preserving trace, then approximate entries rationally within that open set. This gives a semidecision for failure. There is no uniform positive lower bound here on $\delta$ if nonzero.

### A necessary cost of dependence or splitting

At each shape choose the traceless involution U with positive eigenspace the top two eigenvectors of V, breaking ties measurably by deterministic Gram–Schmidt within each eigenspace. This minimizes $\|V-U\|$ by maximizing $\tau(VU)$. Write $\epsilon=\mathbb E_\nu\|V-U\|_{\rm op}$ and let $\eta$ be the total variation distance (supremum over events) between the joint law of $(t,U)$ and the product of its marginals. For any strict minimizer as above,
$$
 \boxed{\delta+\operatorname{Var}_\nu(t)/2000
 \ \le\ 128\eta+177(2\sqrt8\,16^3\epsilon)^{1/4}.}
$$
In fact one may replace the second term by the actual average positive decrease $[C(tI+U,sI+U')-C(Y,Z)]_+$ when passing from projected to original spectra. Also $128\eta$ can be replaced by the positive part of the change in mean projected cost from joint sampling to sampling the two marginals independently at each point. These two replacements hold simultaneously. This is useful when the uniform constants are weak.

Indeed for the product law apply (1) divided by ab, obtaining mean Q at least $\operatorname{Var}(t)/2000$. Undoing the independence alters C by at most $128\eta$ since it is in $[0,64]$ and the distance between tensor squares is at most $2\eta$. The subtracted term is unchanged. For the second error interpolate linearly between the two product matrices. Each has operator norm at most 8 and their difference has norm at most $D=\sqrt8(\|V-U\|_{\rm op}+\|V'-U'\|_{\rm op})$. Every intermediate root lies within $R=(16^3D)^{1/4}$ of an original root. Apply Hadamard's determinant bound to the original matrix minus that root times I in a basis starting with the intermediate unit eigenvector. Connected components of these four closed disks keep their root counts with multiplicity by continuity. Pairing within components moves a root by at most $7R$. Both the mean square and square of the mean of the moduli change by at most $16\cdot7R$. Since $16\cdot7(1-\beta+1-2\beta)<177$, Jensen gives the assertion.

Thus a balanced counterexample needs genuine radius–orientation dependence. A split counterexample can use spectral changes as well. The support PSD condition above concerns the *actual minimizing support*. It is quite different from demanding a PSD minorant on the full shape space, which fails by Report 14. [Report 17](../split/README.md) gives a stronger local test near either winning candidate.
