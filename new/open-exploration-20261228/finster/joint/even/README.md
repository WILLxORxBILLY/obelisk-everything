# 21 · How much reversal rules out a cheaper law?

[Pair price and harmonic lift, §§1 and 3](../../support/codes/README.md) · [Measure reduction](../../support/mixed/README.md) · [Rigidity](../../support/triples/README.md) · [Certificate](build.py) · [Leaves](cells.csv) · [Independent replay](replay.py) · [Lean controls](Blur.lean)

## All radii, all planes, unequal signs

Use $L=64(S+\kappa T)/(1+4\kappa)$ at $\kappa=7/172$. For trace-one balanced points $X=(I+\sqrt a\,U)/4$, take **any** joint probability $\mu$ of squared radius $a\ge1$ and oriented plane U. Let R reverse U keeping a fixed. Suppose $\mu\le19 R\mu$ as measures. Equivalently, conditional on the radius and the unsigned plane, both orientations have probability at least **one twentieth**. Then
$$
 L(\mu)\ \ge\ 47/50 + \mathbb E a\ \mathbb E(\sqrt a-\sqrt2)^2/5000 .
$$
Only the uniform words W attain $47/50$ modulo unitary equivalence. This includes arbitrary rotations depending on radius, any number of stars and continuous distributions. The factor 19 is sufficient, with no sharpness claim. In particular this extends Report 15's reversal theorem to unbounded radii and biased signs. D is entirely one-sided.

For a general admissible law require this hypothesis after normalizing the positive traces and weighting by their squares. The lower bound multiplies by $(\mathbb E\tau_+^2)^2\ge1$ for physical trace $\tau$ of mean one, since the omitted costs are nonnegative. Equality needs constant trace one. Finite cost implies the required second moments by Report 15. One can first restrict to $a\le A$, which preserves the ratio, normalize and take limits. Interpolation with the [balanced upper switch](../../structure/bridge/README.md) gives W throughout $[7/172,1/6]$ on this class.

## Reduction to one exact inequality

Put $\pi=(19\mu-R\mu)/18$. This probability gives $\mu=(19\pi+R\pi)/20$. For independent draws the relative sign is unchanged with probability 181/200. Define $t=1/\sqrt a,s=1/\sqrt b$, $q=\sqrt{1-t^2},r=\sqrt{1-s^2}$, $h=\sqrt2\,t-1,k=\sqrt2\,s-1$. Set
$$
 H(c)=(c+ts)^2-q^2r^2,\qquad
 F(c)= (7q^2r^2-47t^2s^2)/50+
 (181[H(c)]_++19[H(-c)]_+)/200 .
$$
The actual excess over $47/50$, averaged over the independent sign changes and divided by ab, dominates the average of F at the two cosines $m\pm d$ of the planes drawn from $\pi$. This drops a nonnegative variance. By convexity that average dominates $\mathbb E F(m+dZ)$ with Z uniform on $[-1,1]$.

Write
$$
 P=(1,c,c^2-1/5,(7c^3-3c)/4,(21c^4-14c^2+1)/8).
$$
These are the zonal polynomials on the unit sphere in five real dimensions with the second degree scaled by $4/5$. The certificate proves on the **closed** cube $0\le t,s\le1$, $|c|\le1$,
$$
 F(c)\ge (h^2+k^2)/10000+
 \sum_{n,M,v}P_n(c)\frac{p_v(h)p_v(k)}{1000M},
 \qquad p_v(h)=\sum_{j=0}^3 v_j h^j .
$$

| n | M | v in ascending order |
|---:|---:|---|
|0|1000|0,433,858,552|
|1|562|562,1159,113,−542|
|2|1000|1000,575,−2390,−1814|
|3|248|248,−349,−1037,−341|
|3|1000|0,671,524,−296|
|4|1000|0,1140,−76,−1366|

Each averaged harmonic term integrates nonnegatively by the six-dimensional lift of Report 16, using radial feature $a p_v(h)$ after restoring ab. The two remaining terms give the stated premium. Equality forces $a=2$ and Report 14 gives W.

Without any ratio hypothesis the same proof with $\pi$ equal to the original law gives a necessary test. If its score is $47/50-\epsilon$, the mean score against its reversal must exceed its own by at least $200/19$ times the sum of the premium and $\epsilon$. For split shapes one may project to the involution of Report 15 and subtract the actual expected positive part of the projected minus original pair cost in the same units. This last test has a loss and does not identify split spectra with planes.

## Exact coverage

Use $t=\cos(\pi/4+2\arctan x)$ so $\sqrt2(t,q)=(1-2x-x^2,1+2x-x^2)/(1+x^2)$ and likewise y for s. Sort $|x|\ge|y|$. Take
$$
 x=\sigma(207107/500000)u,\qquad y=x(2v-1),
 \qquad \sigma=\pm1,\quad 0\le u,v\le1 .
$$
The rational endpoint exceeds $\sqrt2-1$. On the physical domain $\ell=qr-ts$ has sign $\sigma$ allowing zero. Put $b_0=qr+ts$. Split $|c|$ at $0,\sigma\ell,b_0,1$ and interpolate with coordinate z. These are ordered by nonnegativity and Cauchy. For nonnegative cosine the active factors are $(|c|-\ell)(|c|+b_0)$ on sectors 1,2 and also sector 0 if $\sigma<0$. At negative cosine use $(|c|+\ell)(|c|-b_0)$ on sector 2 and also sector 0 if $\sigma<0$. At a knot either prescription agrees. Swap weights for negative c. Outside the physical interval only the resulting polynomials are extrapolated.

With $D=2(1+x^2)(1+y^2)$, multiplication by $D^7$ clears the denominators, four powers for the harmonic and three for the features. D and the cosine numerator have multidegree at most $(4,2,1)$ with D independent of z, hence the test has degree at most $(28,14,4)$. Tensor Bernstein coefficients suffice by nonnegative basis functions. The ledger records sign, sector, cosine sign, binary path and count of zero coefficients. Bisect axes $(z,v,u,z,u,v)$ cyclically, zero for the left child. All **135 closed leaves** have nonnegative coefficients, including degeneracies.

[Generation log](build.log) uses exact power expansions. The [second implementation](replay.log) evaluates the cleared branches on 26,100 rational grid points, uses the Gegenbauer recurrence, inverts the exact Bernstein evaluation matrices, bisects by adjacent sums and requires both children at each internal node. The integer divisions in the recurrence are exact by the displayed formulas with scale 120 and the remaining powers of the denominator. The two calculations may differ by positive constant factors. Both check all 293,625 coefficient signs and zero counts. There is no inference from a floating mesh. [Lean](lean.log) checks the sign mixture, compactification, endpoint and premium identities only.
