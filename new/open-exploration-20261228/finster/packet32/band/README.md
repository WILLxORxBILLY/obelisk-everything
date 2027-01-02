# 220 · All reference frames at once and the exact cost of the exterior

[Compact units 72](../../consistency/charge/README.md) · [Band theorem 36](../../boundary/lift/README.md) · [Uniform spectral width 51](../../hinge/width/README.md) · [Insertion 34](../../boundary/probe/README.md) · [Finite completion 216](../flat/README.md)

A strict defeat would force a finite law satisfying **strictly positive excess potential at every balanced probe at every squared radius from 2 to 5/2, in every orientation**. This includes all W and D frames simultaneously. There is also a single extremal law with an exact two-level potential, a spectral gap separating the two parts of its support, and one joint positive semidefinite constraint across the parts. The finite and extremal laws need not coincide. We give a sharp scalar variational identity for the remaining problem. We have not proved the scalar vanishes.

## 1. Unlimited additions of certified shapes

In trace-four units put $K_0=C-.94$ as in 216. Write A for all $I+RU$ with $2\le R^2\le5/2$ and U any traceless Hermitian involution. Every law on A has nonnegative excess, and the only zeros are uniform W and D up to unitary conjugation by [36](../../boundary/lift/README.md). The only input from 34 is strict insertion into either such zero law off its support.

Start with **any** finite cheaper probability P, as exists under a strict failure. Minimize
$$
 K_0(P+\alpha,P+\alpha),\qquad \alpha\ge0,\quad\operatorname{supp}\alpha\subset A
$$
with no mass constraint. A minimum exists. Otherwise a sequence of bounded-above values with masses tending to infinity would have a weakly converging subsequence of normalized additions. Dividing by squared mass shows the limit is a zero law on A. Its cost against P is strictly positive by 34 since P cannot be carried by A. The nonnegative quadratic and eventually positive linear term then force divergence. Bounded masses give compactness and continuity.

Thus for the minimizer $M=P+\alpha$ the total excess is still strictly negative. First variation gives $K_0(Y,M)\ge0$ on all of A and equality on the support of the addition. In particular M normalized has flat adjustments for **every** W and D. To obtain strict inequalities add a sufficiently small positive mass of the equally mixed uniform W and D in any fixed orientations. Its excess potential is strictly positive on A by 34 since those two supports have disjoint spectra. By compactness its minimum there is positive. Approximate the addition by finite subpartitions on A. Continuity on the compact product makes the potential approximation uniform in the probe and ensures the strictly negative total sign persists. Normalize at the end. The construction retains each original atom at positive mass.

Conversely any such law with negative price excess is a strict defeat. Together with 216 this yields an equivalent test on ten-site W-flat packets in a fixed frame with the additional continuum of strict row constraints on their **mixture**. At the level of 215 use sixteen-site D-flat packets in any chosen orientation, again enforcing the simultaneous tests on the mixture. Individual packets are not required to meet the continuum of tests. The extra constraints remove no strict violations of the unrestricted assertion.

The proof also works verbatim for any compact set of trace-four shapes with certified nonnegative excess, only W or D as possible zeros, and their strict insertion property. For example the split band of [194](../../recovery29/restitution/README.md) admits the same finite construction. Do not take unions of separately certified sets without proving their mixed comparison.

## 2. A sharp exterior penalty

Pass to the compact space of z with $\tau(z^2)=1$, $t_z=\tau z\ge0$, and the original inertia bound. Let $A'$ be the compact image of A by $X\mapsto X/|X|$, $E$ its open complement, $e=1_E$. Use the homogeneous product price and $K(z,y)=C(z,y)-.94t_z^2t_y^2$ of 72. Write $I(\nu)=K(\nu,\nu)$. Define
$$
 s_*=\sup_{\nu\ \mathrm{probability},\ \nu(E)>0}
 \frac{[-I(\nu)]_+}{\nu(E)^2}.
$$
Equivalently this is the least nonnegative s making $K+s\,ee^\top$ copositive on the entire shape space. Only interactions where **both** sites are outside are altered. The penalty is an analytical diagnostic. It is absent from the objective.

Let $\delta=\min I$ on compact probabilities and $b=6\cdot10^{1024}$. Then
$$
 [-\delta]_+\le s_*\le b^2[-\delta]_+.
$$
Indeed whenever $I(\nu)<0$, $a=\int t_z^2 d\nu>1/11$ by [72](../../consistency/charge/README.md) using $C(\nu,\nu)\ge7/800$. Return to trace-four by weighting by $t_z^2/a$. Zero traces contribute nonnegative cost, so the shape law is cheaper and has finite second moment. Its clipped squared distance test $b_{I_-}$ of 51 is at most $\nu(E)/(2a)$ since $t_z^2\le1/2$ by inertia. Hence $\nu(E)>2\cdot10^{-1024}/11>1/b$. The lower estimate evaluates on a minimizing compact probability in case of strict defeat. No sharpness is claimed for b.

If $s_*>0$, a maximizer exists. Equivalently minimize I over nonnegative measures $\lambda$ with $\lambda(E)\le1$. Negative values require mass at most b and mass on E positive. Restriction to that total mass bound therefore loses no negative value. The feasible set is weakly closed since E is open. Compactness gives a minimizer with $\lambda(E)=1$ by scaling. In case of a strict defeat write $s=s_*$, $m=|\lambda|$, $a=\int t^2 d\lambda$. Then
$$
 1\le m\le b,\qquad I(\lambda)=-s,\qquad
 K(z,\lambda)\ge-s\,e(z)
$$
everywhere, with equality on each part of the support. Indeed $H=K+s\,ee^\top$ is globally copositive and vanishes on $\lambda$. Adding a point gives the lower bound and integration gives equality almost everywhere. On the support of $\lambda|_{A'}$ the potential is zero by continuity. On the support of $\lambda|_E$ it is $-s$ by the same argument. This second compact support cannot even meet $A'$ by the lower bound there. Thus the two sets are separated without requiring continuity of e at the boundary.

## 3. Quantitative separation and the interacting support

There are **no trace-zero support points** since their original compact K rows are nonnegative and they all lie in E. For every exterior support point z,
$$
 t_z^2\ge\frac{s}{.94 a}\ge\frac{2s}{.94m},\qquad
 \operatorname{dist}(z,A')\ge (s/(630m))^4 .\tag{2}
$$
The first assertion uses nonnegativity of C. For the second, put $d=|z-z'|$ in normalized Hilbert–Schmidt norm. Against a fixed y, the products along the straight segment have operator norm at most 4, and differ from $zy$ by at most $4d$. Every eigenvalue w along this path lies within $r=(2048d)^{1/4}$ of a root of $zy$. Indeed the least singular value of $wI-zy$ is at most $4d$, the other three at most 8, and their product is the absolute characteristic determinant. Each connected component of the four closed disks of radius r preserves its root count by continuity along the path. This gives a matching of endpoint roots with error at most $7r$, counting multiplicities. Thus the C error is at most
$$
 (.215\cdot4\cdot8+.045\cdot32\cdot4)\,7r.
$$
The trace correction costs at most $1.88d$. For $0\le d\le2$ the total is at most $630d^{1/4}$. Integrate against $\lambda$ and compare the exterior value $-s$ to any probe in $A'$.

On the **whole** joint support the kernel H is PSD. Use a signed perturbation of bounded density with respect to $\lambda$ in both directions. The linear term vanishes by the support identity and copositivity forces the quadratic term nonnegative. Approximate point masses by normalized restrictions to shrinking neighborhoods. Both pieces of the support are separated, so H is continuous there. In particular for any signed measures p,q carried there,
$$
 |K(p,q)+s p(E)q(E)|^2
 \le (I(p)+s p(E)^2)(I(q)+s q(E)^2).
$$
Every finite negative witness on this support therefore has exactly one negative eigenvalue on its K table, and K is PSD on signed changes of zero exterior mass. This is a restriction on a selected extremal support. It need not hold at every strict witness.

Writing $\lambda=\xi+\eta$ on the bank and exterior respectively gives
$$
 I(\xi)=-K(\xi,\eta),\qquad I(\eta)=I(\xi)-s .
$$
Thus $\eta$ need not alone be cheaper. By (2) the trace-four reconstruction has bounded support, and every active compact row has $K(z,\lambda)\le0$. After normalizing by $t_z^2a$ this means each active shape price against the reconstructed law is at most $.94$. Every balanced bank row is at least $.94$ with equality on used bank sites. If the bank component is nonzero, the normalized shape law on it cannot itself be a W or D zero, since its cross excess against the exterior would be strictly positive by 34.

The dichotomy is exact. Ruling out this separated support with $s>0$ suffices for unrestricted copositivity. A single such negative population would refute it. In particular, discarding the interaction between the bank and exterior based on their separate prices would miss precisely the possible cancellation quantified above.

## 4. Only a spectral collision can carry a diffuse part

We can choose the extremizer in §2 so that all the following hold simultaneously.

* The added balanced band has at most **619,838** support points.
* All mass outside the band is atomic except possibly on shapes having an actual nonzero opposite pair of eigenvalues. In trace-four units every such exceptional spectrum has the form
$$
 (a,-a,4+b,-b),\qquad a>0,\ b\ge0 .
$$
Zero padding by itself creates no exception. Every compact subset of a fixed-inertia stratum away from these collisions carries only finitely many sites.
* The atomic masses $p_i$ after trace reconstruction satisfy $(\sum_i p_i^{4/3})^{-3}<2^{56}$. In particular some atom has probability greater than $2^{-56}$. A possible diffuse part is included in the normalization.

On the compact joint support S of §3 take the nonempty convex set of positive measures with exterior mass one whose H potential vanishes throughout S. The constraint is linear and continuous since e is continuous on S. Each such measure has $I=-s$ and hence mass bounded by b. Choose an extreme point of this compact convex set. It remains a global minimizing measure. Use its support below.

Consider any measurable patch on which every product has nonnegative real spectrum. On it the product trace identity of [26 §2](../../joint/cutoff/README.md) gives
$$
 H(x,y)=.17\langle\operatorname{Sym}^2 x,\operatorname{Sym}^2 y\rangle
 -.26\langle\wedge^2 x,\wedge^2 y\rangle-.94 t_x^2 t_y^2+s e_x e_y .
$$
If there were more than 101 positive disjoint parts, a nonzero signed combination of their restrictions would preserve the 100 real symmetric-square coordinates and exterior mass (zero integrals for the perturbation). Thus its H square is nonpositive. By PSD the H potential vanishes throughout S by Cauchy. Small plus and minus multiples preserve feasibility, a contradiction. Inside the band use only 100 constraints. This bounds the support on relatively open patches by the same counts.

Write d for the ratio of the smaller positive magnitude minus the larger negative one to their sum, taking the positive part and the conventions of 26. For every reference complex two-plane, the shapes whose open caps from 26 §3 contain it are such a patch. The cap condition is open when $d>0$ by continuity of the two-dimensional positive spectral projection, including at zero negative eigenvalues. The cap volume is $V(d)=((1-\sqrt{1-d^2})/2)^4$. Hence the positive-d part is locally finite and
$$
 \sum V(d_i)\le101,\qquad \sum_{i\ {\rm in\ band}} V(d_i)\le100 .
$$
Since the band has $d\ge\sqrt{2/5}$ this gives the asserted integer bound. By [35 §6](../../boundary/coupling/README.md) the full reconstructed law has $E d^2>(16/575)^2$. Only atoms contribute here, and $V(d)\ge d^8/256$. Hölder therefore gives
$$
 (\sum p_i^{4/3})^{-3}<101\cdot256(575/16)^8<2^{56}.
$$
The atom conclusion follows using $\sum p_i\le1$.

For the remaining local assertion fix z with no nonzero opposite pair and restrict to its inertia stratum. The positive eigenvalues of $z^2$ have eigenspaces on which z is definite, including repeated eigenvalues. For x,y in this stratum near z, all eigenvalues of $xy$ near those positive eigenvalues are real positive. Indeed $xy$ is self-adjoint for the form y. For unit right eigenvectors of any of those clusters this form stays nonzero, since otherwise a subsequence approaching the base would give a null unit vector in a definite eigenspace. Hence the eigenvalue is real and proximity gives positivity. The clusters count exactly the rank of z by continuity with multiplicity. All remaining roots are zero by the common rank bound. This proves the patch property even for rank-deficient z. A countable cover within each stratum now proves atomicity there and finite subcovers give the local count claim for the restriction. The displayed exceptional spectrum follows by removing the opposite pair and using inertia and trace. This argument does not exclude infinitely many atoms accumulating at rank changes or at opposite pairs.

[check.py](check.py) verifies the scalar constants and a two-ray countermodel to ignoring bank interactions. [Bank.lean](Bank.lean) checks four scalar implications. The compact-variation, Gram and spectral arguments are written proofs.
