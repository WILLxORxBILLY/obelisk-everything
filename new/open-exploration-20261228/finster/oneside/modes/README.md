# 112 · An invariant one-sided proof needs at least 735 negative directions

[Finite certificate theorem](../minorant/README.md) · [Corrected angular obstruction, 14](../../support/triples/README.md) · [Two-sided cost, 106](../../matching/harmonic/README.md) · [Clifford geometry](../../structure/planes/README.md) · [Exact data](angular.csv)

**Theorem.** Let B be a continuous symmetric real kernel, invariant under simultaneous unitary conjugation, below the actual pair excess at $\kappa=7/172$. Suppose $\iint B\,d\nu\,d\nu\ge0$ for every probability on the orbit of the balanced spectrum at $a=40/17$. Its negative index is at least **735**, already on this one spectrum. This counts negative eigenvalues on finite lists, maximized over lists. In particular a passing invariant polynomial in 108 must have at least this many negative directions. The same lower bound applies on changes of mass of total zero.

Without any invariance requirement, write B in trace-four units as a continuous positive Gram minus a continuous Hilbert Gram of v, plus $f(x)+f(y)$ with f continuous. Then on each Clifford star in this orbit,
$$
 \int\|v-\bar v\|^2\ \ge\ 5488000/150547903 .
$$
The integral is over the unit four-sphere with uniform probability. In compact units multiply by $(17/57)^2$. These are lower bounds. No optimality of the dimension or of the constant is asserted.

## 1. A signed comparison of pair experiments

Work in trace-four units on $I+\sqrt a\,\Gamma(x)$ for $x\in S^4$. Write $t=x\cdot y$, $l=3/20$, $a=2/(1-l)$, $v_*=23/35$. The pair excess is
$$
 F(t)=.14(a-1)^2-.94+a^2(1+t)(t-l)_+ .
$$
Use the rotational pair test of [14](../../support/triples/README.md) at $1,-v_*,l$ with probabilities
$$ X=71/986,\quad Y=1715/6554,\quad Z=1280/1921 .$$
Its mean F is $-252/41905$. This is a fictitious coupling with uniform marginals. The common-spectrum theorem excludes it as an iid price.

Write $P_j$ for the normalized degree j zonal polynomial on $S^4$, $M_j=X+YP_j(-v_*)+ZP_j(l)$. We construct another angular law with moments $R_j$ as a **convex combination of true iid experiments**. All matrices use this same radius. Select an experiment once and use independent draws within it. Also average a common rotation of the entire experiment.

* With probability $\alpha=805451747/4434990000$ use the ten signed coordinate axes.
* With probability $\beta=121348/443499$ use the uniform orbit O of $(3,1,0,0,0)/\sqrt{10}$ under signed permutations, with 80 distinct points.
* Otherwise use the uniform sphere.

Each experiment has nonnegative B expectation by hypothesis. The mixture of product laws is used only to take a nonnegative combination of these inequalities. The orbit itself has physical normalized price $18183/14450$.

We obtain
$$
 M_j-R_j=0\quad(j=0,1,2,3,4,6),\qquad
 0<M_j-R_j\le161667/980000 \quad\text{otherwise}. \tag{1}
$$
This removes the entire fourth and sixth degree, including **negative** corrections of arbitrary size there. It improves on comparing only with the uniform sphere.

For verification let $W_j=(1+(-1)^j+8P_j(0))/10$ and let $O_j$ average $P_j$ against one full row of O. Use $R_0=1$, $R_j=\alpha W_j+\beta O_j$ for $j>0$. Degrees one to three vanish by symmetry, isotropy and direct substitution. The rows at degrees four and six give the two equations determining the mixing weights.

| Degree | Fictitious pair | Axes | Orbit O |
|---|---:|---:|---:|
| 4 | 93/1000 | 3/10 | 56307/400000 |
| 6 | 33770627/1097600000 | 11/80 | 271139/12800000 |

For a single 80-point control matching just the first four moments, use the same orbit construction on $(\sqrt{1-u},\sqrt u,0,0,0)$ with $0<u<1/2$ and $u(1-u)=(10-\sqrt{31})/35$. Indeed for two iid orbit draws $E t^4=s^2/5+3(1-s)^2/20$ where $s=(1-u)^2+u^2$. The two contributions count one index to the fourth power and two distinct squared indices in the expansion. Substitution in $P_4=(21t^4-14t^2+1)/8$ gives $93/1000$.

[Direct enumeration](check.py) verifies (1) through 48 by $(j+3)P_{j+1}=(2j+3)tP_j-jP_{j-1}$. The [second reader](replay.py) counts overlaps of the two nonzero coordinates, and uses the integral of $(t+i\sqrt{1-t^2}u)^j$ with density $2\sqrt{1-u^2}/\pi$ on $[-1,1]$. These are the corrected transverse moments of 14. For every $j\ge48$ the absolute value is bounded by
$$ H(t)=E(t^2+(1-t^2)u^2)^{24},\qquad E u^{2i}=\binom{2i}{i}/(4^i(i+1)). $$
Thus $M_j$ lies within $e=YH(v_*)+ZH(l)$ of X. Replacing every zonal value by H in the two real orbit rows gives an upper bound $R_*$ for $|R_j|$. Both readers check $X-e-R_*>.018$ and $X+e<.08$ rationally. The largest difference occurs at degree five.

## 2. The cost and the negative harmonic

For any continuous scalar function on the sphere the difference of its pair products in the two experiments is its quadratic form against the difference of the two latitude averaging operators. On degree j this operator has eigenvalue $M_j-R_j$ by 14. Thus for any continuous Hilbert feature the difference of the two Gram averages is nonnegative and bounded above by $(161667/980000)$ times the integrated squared centered length. Apply the scalar statement on coordinates, using finite projections and dominated convergence. The additive terms cancel by uniform margins. The B difference is at most $-252/41905$ by the pointwise bound and nonnegative real experiments. Division proves the radius bound.

If B is invariant, restrict to the star. Its kernel is zonal since the Clifford rotations lift to unitary conjugations. Some coefficient of degree five or at least seven must be strictly negative. In fact if the negative index is finite, remove its negative spectral part on the full compact orbit with invariant probability. The removed eigenfunctions are continuous by the integral equation, and the residual positive operator has pointwise PSD kernel by approximating point masses with local probability densities. Negative index on finite lists equals negative dimension of the integral operator by the same approximation and finite quadrature on any finite negative eigenspace. The negative part is invariant. On restriction to the star, if all of its features lack degrees five and above except six, their Gram difference vanishes by (1), a contradiction. Equivalently apply the zonal expansion to both PSD parts. Infinite index already implies the dimension bound.

## 3. Passing from one star to all unitary orientations

Here are details of the representation bound, to distinguish the cost of common invariance from a star-only rank count. Use the usual highest-weight classification, Weyl dimension formula and the identification $\operatorname{Spin}(6)=SU(4)$ from the exterior-square action. The latter acts on the real six-space of self-dual two-forms and identifies the balanced orbit with oriented two-planes. A Clifford star consists of a fixed first vector and a variable perpendicular unit vector, by the [simple bivector correspondence](../../structure/planes/README.md).

Complexify the finite-dimensional real negative eigenspace. Conjugation kills the center. For an irreducible constituent of $SU(4)$ with nonnegative Dynkin labels $(i,j,k)$ the partition is $(i+j+k,j+k,k,0)$, so $i+2j+3k=0$ modulo four. Its dimension is
$$ d=(i+1)(j+1)(k+1)(i+j+2)(j+k+2)(i+j+k+3)/12 . $$
The conjugate labels $(k,j,i)$ must occur too if distinct.

A rotation of a great circle in the star lifts to exponents $(1,1,-1,-1)/2$ on the four-space, also seen by exponentiating the product of two anticommuting generators times half the angle. The largest frequency supported by this representation is $(i+2j+k)/2$ by the highest weight, since the generator is dominant. Restrictions of a constituent to the star form a finite rotation-invariant space. If it contains degree n, it contains every harmonic of that degree by irreducibility and multiplicity one on the sphere. In particular the harmonic $(x_1+i x_2)^n$ exhibits frequency n. Thus at least one constituent has $i+2j+k\ge10$.

Under these constraints the only option of real cost less than 735 is $(0,6,0)$ of dimension 336. The first option at 735 is $(1,4,1)$. To check the enumeration it suffices to take each label below 20 because even the smallest dimension with one label 20 is $\binom{23}3>735$. Both readers verify the count by separate formulas.

Finally $(0,6,0)$ contributes **only even degrees through six** on the star. It is the harmonic symmetric sixth power of the real six-dimensional representation after complexification. Indeed the highest-weight vector to the sixth power is traceless by isotropy and the dimensions agree, $\binom{11}5-\binom95=336$. Evaluation at a reference oriented plane gives a functional fixed by $SO(2)\times SO(4)$, its stabilizer. In this tensor model such a functional is represented by an invariant harmonic polynomial in a single six-vector. Each factor rotates transitively on spheres, so the polynomial is a function of the two squared lengths. It is fixed also by a simultaneous reflection of the plane and its complement, which reverses the orientation of the plane. Transporting this assertion to every plane proves evenness. The frequency bound finishes the exclusion by (1). Every high-frequency constituent has zero mean by invariance, so imposing total mass zero retains the bound. To transfer zero-mean tests to finite lists, take a common partition into small cells and integrate each test density on each cell, preserving its total exactly.

This lower bound is about the number of negative directions of an invariant continuous lower kernel. It does not apply to a dual chosen separately on each actual list, to a nonlinear certificate, or to an unrestricted choice of noninvariant kernel. The 80-point experiment and the mixture in (1) are controls on a proof method. Neither is a cheaper population.

[Exact log](check.log) · [Independent log](replay.log). The harmonic and representation arguments are written proofs. No formalization of the classification of compact group representations is claimed.
