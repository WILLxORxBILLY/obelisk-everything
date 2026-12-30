# 09 · At the hinge

[Offline atlas](atlas/Hinge.html) · [Replay](Replay.md) · [Verification](verification.log) · [Report 08](../cross/README.md) · [Starting commit](https://github.com/WILLxORxBILLY/obelisk-everything/commit/42a35c7c46f0c898efb89f562aa6b37ebd05b264)

**The unrestricted crossing remains open.** The marked demicube passes even after optimizing every weight. A second exact law defeats the new sufficient test but costs more. Its entire contact geometry can be classified globally. The remaining question is equivalent to a finite matrix inequality with a scalar minimization and no assumed support bound. No strict cheaper law was found.

## 1. Start at the failed cubic test

Use [squared positive trace normalization](../support/mixed/README.md), independent draws from one probability μ on trace-four shapes, and $L=64(S+\kappa T)/(1+4\kappa)$ on their trace-one representatives. At $\kappa=7/172$ the target is $L\ge47/50$.

| Realized law | S | T | Price at $7/172$ | Status |
|---|---:|---:|---:|---|
| W, ten words | $1/80$ | $9/80$ | $47/2752$ | Unique orbit at the original budget |
| D, sixteen signs | $5/512$ | $23/128$ | $47/2752$ | Outside that budget |

The [unrestricted proof at 1/8](../residual/README.md), [phase bounds](../structure/README.md) and [previous restrictions](../cross/README.md) stand. The objective and the sampling instruction are supplied. The comparison algebra supplies the finite incidence data used in the tests.

In the [original fixture](../cross/wide/README.md#6-a-sharp-limitation-on-the-actual-sixteen-rows), mark the radius by $x=.8-2/a=\rho$ times the first sign, $0<\rho\le1/40$, where a is squared group separation. The law ν proportional to $a\mu$ is uniform. The failure $B_3/V=16/875>1/1300$ is genuine. On 48 of the 160 directed adjacencies both signs are low. The physical hinge opens by exactly $1.2\rho$ in radius-normalized units. [Report 53](wide/README.md) gives $L-.94=45\rho/32$. Releasing all sixteen probabilities gives, by [Report 55](capacity/README.md),
$$
 \min_\mu (L-.94)=
 \frac{9\rho(100+161\rho-200\rho^2)}{10(64+144\rho-320\rho^2+225\rho^3)}>0.
$$
The leading charge cannot be optimized away.

![Fixed directions and a moving test](atlas/57-two-fixtures.png)

## 2. Mixed radii and what survives

[53](wide/README.md) replaces the old cubic debit by a payment localized at the interaction hinge. Three positive definite coefficient matrices, an independent third draw and **44,529 rational signs** cover the full two-sided band $1250135003645/518107029458\le a\le1250135003645/482108973458$. Write $V=E_\nu x^2$, $A=E_\mu a$, $e$ for maximum block split, m for the plane cosine and $\ell=(\sqrt{(1.2+x)(1.2+y)}-\sqrt{(.8-x)(.8-y)})/2$ at two marks. Then
$$
 L-.94\ge .36A^2\left(.14V+E_{\nu^2}\mathbf1_{|m-\ell|\le.025}
       (|m-\ell|-.4(x-y)^2)\right)-70664E_\mu e^2.
$$
In a cheaper balanced law within the band **more than 7/40 of the squared mark difference** must be concentrated on $|m-\ell|<.4(x-y)^2$. This excludes even dependent laws with conditional cosine density at most 100 there. The strip can carry atoms.

![Signed payment and the open strip](atlas/58-payment.png)

[54](orbit/README.md) supplies a sharp caution. Move both radii and directions by an auxiliary Lorentz boost with parameter $p=1/400$ in the stated rational parameterization. All 80 contacts stay shut. The bracket becomes negative and the actual gain lies strictly between 40 and 41 millionths. The two tests in the first plate therefore expose different losses.

**Global closure.** If all distinct auxiliary products are at most $-1$, with equality and zero wedge on the 80 demicube edges, the remaining 40 entries must all equal $-3$. No neighborhood restriction is used. The geometry is a single transformed star. A separate determinant-list comparison pays for the entire unbounded family in arbitrary orientations and excludes split clouds under the explicit conditional ceilings of 54. The identity of all 80 edges is a hypothesis. Mere concentration near the hinge need not imply it.

![Completing the opposite pairs](atlas/59-closure.png)

## 3. Split spectra and quantitative isolation

[52](split/README.md) gives an inertia bound for arbitrary admissible pairs, exact on balanced pairs in one Clifford star when both pencil signs and singular limits are included. On the sixteen projected directions it proves the crossing for arbitrary clouds throughout $200/83\le R^2\le200/77$ and maximum split $10^{-4}$, uniquely at D. A capped operator displacement extends the test to movable orientations with an explicit debit. [54 §3](orbit/README.md#3-conditional-payment-at-one-orientation-with-arbitrary-spectra) adds a second, unbounded within-orientation estimate.

[51](width/README.md) and its [cap addendum](width/Caps.md) replace both existential widths of 48. For $I_-=[\sqrt2,\sqrt{5/2}]$, $I_+=[\sqrt{5/2},\infty)$ and block splits $p,q$, put $b_I=E_\mu\min(1,\operatorname{dist}(R,I)^2+(p^2+q^2)/2)$. Write $d_2$ for quadratic Wasserstein distance to the nearer unitary orbit of W and D.

| Sufficient condition | Guaranteed lower bound on $L-.94$ |
|---|---:|
| $\min(b_{I_-},b_{I_+})\le10^{-1024}$ | $10^{-515}d_2^4$ |
| Maximum of the fourteen absolute cap mass errors plus mean absolute potential error at most $10^{-100000}$ | $10^{-100005}d_2^4$ |

The constants are conservative. The proof uses fourth powers at repeated roots and an adjacent cap intersection bound sharp at D. Neither width exhausts the mixed region.

![Split clouds and isolation](atlas/60-isolation.png)

## 4. The exact surviving question

[55](capacity/README.md) retains the full actual cost matrix C. Put $g_i=\sqrt{\det X_i}$ and $F=C-.14gg^\top$. A strict failure exists **if and only if** some finite admissible list and positive d satisfy
$$
 \operatorname{diag}(d)-F\succ0,\qquad
 \min_{t\ge0}\left(t^2/.14+\sum_i(1-tg_i)_+^2/d_i\right)>50/47 .
$$
The actual masses would be proportional to $(1-tg_i)_+/d_i$ at the minimum. Even Gaussian rational input data suffice with the [upper certificate](capacity/check.py), which needs no product-root approximation. The exact tests at deliberately relaxed thresholds are verifier controls only. A false positive from a weakened lower table does not falsify the crossing. The open step is to exclude this simultaneous matrix and scalar obstruction on all actual lists, or realize one. A natural target is to combine the simultaneous tensor caps of 55 with the narrow-strip concentration of 53 to control approximate contacts without prescribing the graph.

![Optimal weights and the exact scalar test](atlas/62-free-masses.png)

## 5. Beal, records and occurrence

[50](record/README.md) keeps the three instructions separate. For the declared positive-amplitude four-cycle mark, across the exact selectors at fixed amplitude,
$$
 L_{\rm retained}<L_{\rm shared\ count}<L_{\rm independent}.
$$
These sharp ranges reverse the order of the cubic diagnostic and all remain above .94, including with the original four-call restriction. Only the independent row prices the averaged law for the stated variational problem. A refinement of a shared record changes the pair law exactly when it changes the conditional output probabilities on a set of positive probability. The signed quadratic cost test, feasible-set test and decision test are given separately in 50.

Retaining the actual conditional response takes 90 distinguishable records. Reproducing only the pair table with a freely chosen conditionally iid seed takes 64, 66 or 69 states. Three slots identify all 90 weights. With the length restriction relaxed, **nine** calls is the first cutoff admitting two selectors with identical entire final map distributions but different chances of an empty history and different mean execution costs. They even differ in the shared-count price. These are statements about declared sampling and disclosure. The geometry supplies no occurrence rule.

![Exact selector ranges](atlas/61-records.png)
