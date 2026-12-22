# Unified L2/axes/scalar realization

## Result and status boundary

This report supplies one **editor-proposed conditional realization** in which the restored L2 distribution, Bayesian gain types, axes/poles, anisotropic three-dimensional scaffold, moving contact markers, and Theorem 10 scalar law are connected end to end. The connection is not a Cartesian-product existence proof disguised as causation: the reviewed adoption frontier explicitly sets `kappa`, and `kappa` enters the already-proved review/hold allocation and gap law. This bridge is a declared constitutive choice, not a consequence of Bayes, geometry, or the author's imagery.

The geometry and lifting theorem are exact. The finite witness was executed in `check_unified.py`; 425 checks passed. All numerical parameters, profiles, metrics, token-to-type assignments, exposure schedule, contact kernels, and transition bridges below are editor-proposed synthetic choices. They are neither author ratifications nor empirical observations. No meaning is assigned to `T3`.

## 1. Types and assumptions

### Author-stated roles retained

- The gap between ideal carrier and worked scaffold may shrink (growth) or expand (decay), while remaining positive.
- L2 retains an adoption distribution rather than only a mean.
- Discrete beliefs may interact with the scaffold or not; nonrejection/content and contact are different roles.
- The top-down display has the named `isn't`–`is` and `ought not`–`ought` axes and four poles.
- Evidence updating may be represented through Bayesian priors and likelihoods; effort allocation may respond heterogeneously to perceived comparative return.
- Measurement and dynamics depend on the application. No universal causal law follows from combining these layers.

### Editor-proposed implementation choices

The choices are: a right circular cone with parameters `R,H`; the profile `f`; Euclidean distance restricted to horizontal slices; three tokens and the displayed compatibility complex; four equally weighted Bayesian types; the exposure values 2 and 4; target-token and fixed-`r` assignments; a normalized frontier multiplier; two positive contact kernels and one zero channel; Theorem 10's review period and constitutive density/allocation law; and all numeric values used by the executable.

### Empirical claims not made

Nothing here validates an adoption instrument, likelihood model, social population, semantic placement rule, effort unit, physical-energy interpretation, truth valuation, potency scale, causal coefficient, or real school trajectory. Evidence exposure is an external input and is not charged to the productive-work budget.

## 2. Exact anisotropic outer body

Let `R,H,eta>0` and

\[
 f(\theta)=1+\eta\sin^2(2\theta).
\]

Let the fixed ideal solid be

\[
 K=\{(r,\theta,z):0\le z\le H,\ 0\le r\le R(1-z/H)\}.
\]

For `d>0`, define `W_d` over `-d<=z<=H+d` by `0<=r<=s_d(theta,z)`, where

\[
 s_d(\theta,z)=
 \begin{cases}
 R+d f(\theta),&-d\le z\le0,\\
 R(1-z/H)+d f(\theta),&0\le z\le H,\\
 d f(\theta),&H\le z\le H+d.
 \end{cases}
\]

The formulas agree at `z=0,H`, so `W_d` is a compact star-shaped body with continuous boundary profile. Put `Omega_d=W_d\setminus K` and let volume mean ordinary three-dimensional Lebesgue volume.

The angular moments are

\[
 I_1=\int_0^{2\pi}f\,d\theta=\pi(2+\eta),
\]

because the average of `sin^2(2theta)` is `1/2`, and

\[
 I_2=\int_0^{2\pi}f^2\,d\theta
 =\pi\left(2+2\eta+\frac{3\eta^2}{4}\right),
\]

because the averages of `sin^2(2theta)` and `sin^4(2theta)` are `1/2` and `3/8`.

### Theorem U1 — volume, strict enclosure, nesting, and ideal approach

For every `d>0`, `K` is contained in the interior of `W_d`. If `0<d_1<d_2`, then

\[
 W_{d_1}\subset\operatorname{int}W_{d_2},\qquad
 \Omega_{d_1}\subset\Omega_{d_2},
\]

and the second inclusion has positive-volume difference. Moreover

\[
 \boxed{G(d):=\operatorname{vol}(\Omega_d)
 =\left(\frac{RH I_1}{2}+\pi R^2\right)d
 +\left(\frac{H I_2}{2}+R I_1\right)d^2+I_2d^3.}
\]

`G'(d)>0` for all `d>=0`, `G:(0,infinity)->(0,infinity)` is a bijection, and `W_d` approaches `K` in Hausdorff distance while `vol(Omega_d)->0` as `d->0+`.

**Proof.** In every interior cone slice, the outer radius exceeds the ideal radius by `d f(theta)>=d`. The lower and upper buffers put the ideal base and apex strictly inside in the vertical direction as well. The continuous boundary profile and compactness then give `K subset int(W_d)`. More explicitly, every ideal lateral point has positive radial clearance, every base point has positive clearance into `z<0`, and the apex has both positive upper clearance and positive radius there.

Increasing `d` expands both vertical interval endpoints. On every common slice its radial profile increases by `(d_2-d_1)f(theta)>0`; the old top and bottom are also interior to the new vertical interval. Thus `W_{d_1} subset int(W_{d_2})`. Removing the same `K` preserves residual inclusion. Strict positive difference will also follow from the strictly increasing volume formula.

For a polar slice, area is one half the integral of squared radius. The lower buffer contributes

\[
 \frac d2\int_0^{2\pi}(R+df)^2d\theta
 =\pi R^2d+RI_1d^2+\frac{I_2}{2}d^3.
\]

Writing `R_z=R(1-z/H)`, the middle shell contributes

\[
 \int_0^H\frac12\int_0^{2\pi}[(R_z+df)^2-R_z^2]d\theta dz
 =\frac{RH I_1}{2}d+\frac{H I_2}{2}d^2,
\]

since `integral_0^H R_z dz=RH/2`. The upper buffer contributes `I_2d^3/2`. Summing proves the boxed expression.

All three polynomial coefficients are strictly positive, so

\[
 G'(d)=\frac{RH I_1}{2}+\pi R^2
 +2\left(\frac{H I_2}{2}+RI_1\right)d+3I_2d^2>0.
\]

Hence `G` is continuous and strictly increasing, with `G(d)->0` at zero and `G(d)->infinity` at infinity. The intermediate-value theorem gives the stated bijection. It also gives positive volume `G(d_2)-G(d_1)` for the nested difference.

Finally, every point in the middle shell is at horizontal distance at most `d(1+eta)` from `K`. In either buffer it is within Euclidean distance at most

\[
 d\sqrt{1+(1+\eta)^2}
\]

of the base disk or apex, respectively. Since `K subset W_d`, this bounds the Hausdorff distance and sends it to zero. The polynomial gives volume convergence. QED.

This is strict enclosure of the **solid carrier**, not occupation of its ideal boundary by a marker or semantic content.

## 3. Exact lifting of any positive scalar trajectory

### Theorem U2 — residual-volume lift

Let `J` be any time interval and let `q:J->(0,infinity)` be any positive trajectory. Define

\[
 d(t)=G^{-1}(q(t)),\qquad W(t)=W_{d(t)},\qquad\Omega(t)=\Omega_{d(t)}.
\]

Then, for every `t`,

\[
 \operatorname{vol}(\Omega(t))=q(t)>0.
\]

The lift preserves all order comparisons: `q(t_2)<q(t_1)` iff `d(t_2)<d(t_1)`, and similarly for equality and increase. Thus scalar growth/decay signs transfer to nested geometric contraction/expansion. If `q` is absolutely continuous, so is `d`, and almost everywhere

\[
 d'(t)=\frac{q'(t)}{G'(d(t))}.
\]

Consequently `sign(d')=sign(q')` whenever the derivative exists. If `q(t)->0`, then `d(t)->0`, the residual volume tends to zero, and `W(t)` approaches `K`; positivity at every finite modeled time still prevents attainment.

**Proof.** U1 makes `G^{-1}` well-defined and strictly increasing, which proves exact volume and order preservation. Since `G'>=G'(0)>0`, the inverse is continuously differentiable with derivative `1/G'(G^{-1}(q))` and is globally Lipschitz. The chain rule for absolutely continuous functions gives the derivative formula. The limit claims follow from continuity of the inverse at zero and U1. QED.

This theorem lifts a supplied scalar law; it does not derive that law from geometry.

## 4. Four pole-minimal horizontal approaches

Orient the top-down frame by `theta=0` (`is`), `pi` (`isn't`), `pi/2` (`ought`), and `3pi/2` (`ought not`). Fix `z in (0,H)` and put `R_z=R(1-z/H)`. The outer horizontal scaffold point at angle `theta` is

\[
 p_{d,z}(\theta)=((R_z+df(\theta))\cos\theta,
 (R_z+df(\theta))\sin\theta,z).
\]

### Theorem U3 — exact pole minimizers for the declared profile and metric

Measure ordinary Euclidean path length **within this horizontal slice**, with destination the closed ideal cross-sectional disk `D_z={r<=R_z}`. Then

\[
 \operatorname{dist}_{\rm slice}(p_{d,z}(\theta),D_z)=df(\theta).
\]

Its global minimum is `d`, attained exactly at the four named pole angles.

**Proof.** The Euclidean distance from a point of radius `rho>=R_z` to the centered closed disk is `rho-R_z`: radial projection attains it, while the reverse triangle inequality is the lower bound. Substitution gives `df(theta)`. Since `eta,d>0`, this equals `d` exactly when `sin(2theta)=0`, namely at `theta=k*pi/2`. QED.

The theorem does **not** address unrestricted three-dimensional shortest paths to a sloped cone, and it derives neither semantic truth nor potency. The axis embedding, horizontal path class, Euclidean metric, endpoints, and alignment of profile minima with labels are all declared implementation choices. An isotropic profile or a `cos^2(2theta)` profile supplies immediate countermodels to uniqueness or pole minimality under the same qualitative labels.

## 5. Typed content, adoption, and contact maps

Use the existing compatibility complex

\[
 \mathcal C=\{\varnothing,\{p\},\{n\},\{r\},\{p,r\},\{n,r\}\}.
\]

These three maps remain distinct:

1. **Content/nonrejection map:** `E_b={A in C:b in A}` is a subset of compatibility worlds. In particular `E_p` and `E_n` are nonempty but disjoint.
2. **L2 adoption map:** a sampled type is sent to an admissible package in `C`; its pushforward is a probability law on packages.
3. **Contact map:** a token is sent to a point of the outer scaffold plus a separately typed interaction coefficient.

Sharing the token label does not identify these codomains. Nonrejection is not adoption, and adoption is not contact.

### Explicit joint L2/Bayesian law

There are four equally weighted gain types

\[
 r_j\in\{2,1,1/2,1/4\}.
\]

Each begins with log prior odds `-2`; at externally supplied evidence exposure `e`, its selected proper likelihood channel has Bayes factor `exp(r_j e)`, so posterior log odds are `-2+r_j e`. Adoption of its target token occurs at posterior odds at least one, producing thresholds

\[
 c_j=2/r_j\in\{1,2,4,8\}.
\]

As in Theorem 10, proper channels can be realized by `Pr(E_e|H)=1/2` and `Pr(E_e|not H)=exp(-r_j e)/2`. The target tokens are `(p,n,p,n)`. Types 1 and 3 also carry fixed `r`; types 2 and 4 do not. Thus at the two reviews:

\[
 P_2=\tfrac14(\delta_{\{p,r\}}+\delta_{\{n\}}+\delta_{\{r\}}+\delta_\varnothing),
\]

\[
 P_4=\tfrac12\delta_{\{p,r\}}+\tfrac14\delta_{\{n\}}+\tfrac14\delta_\varnothing.
\]

Every package is in `C`. Both laws are non-point-masses and retain complete joint co-adoption information; for example `P_2(p and r)=1/4`, `P_4(p and r)=1/2`, and `P_e(p and n)=0`. The witness does not rely on the false general claim that every compatibility complex admits a non-point-mass law: a singleton admissible pattern space does not. Nondegeneracy here follows from the explicitly displayed multiple admissible patterns.

## 6. The declared coupling to Theorem 10

At exposure 2, thresholds 1 and 2 have cleared; the next threshold is 4, so the next-frontier increment is `4-2=2`. At exposure 4, the next threshold is 8, so the next-frontier increment is `8-4=4`. Normalize the first increment to `kappa_0=1`; the reviewed ratio sets `kappa_1=4/2=2`.

The controller retains the richer typed review law `nu_e = sum_j (1/4) delta_(j,c_j,target_j,rFixed_j,package_j(e))` and the external exposure `e`. The displayed `P_e` is only its package marginal. It is not a sufficient controller state: `P_2=P_3` for this example, yet the remaining increment is 2 at exposure 2 and 1 at exposure 3. Nor would an unpaired multiset of costs restore their association with adoption states.

Define `Delta(e,nu_e)=min{c_j-e : target_j is not yet in package_j(e)}`. On this declared deterministic threshold domain, not adopted is equivalent to `c_j>e`. Both reviewed states have a remaining target. Normalize by `Delta(2,nu_2)` to obtain the displayed kappa values. The corrected coupling, now consumed by the executable rather than just checked against hardcoded kappa values, is:

\[
 (\nu_2,e=2;\nu_4,e=4)\longrightarrow
 \text{reviewed typed frontier}\longrightarrow
 (\kappa_0,\kappa_1)=(1,2)
 \longrightarrow \rho(u)=\kappa/u
 \longrightarrow \text{allocation/gap law}\longrightarrow d=G^{-1}(q).
\]

Parent correction B1: `test_typed_frontier.py` first failed for the omitted retained-state interface, then passed after the code and this statement were corrected. The marginal insufficiency counterexample is retained.

The arrow from frontier to density is a declared constitutive bridge. It is not a Bayesian identity or a geometric theorem. Exposure `e=2,4` is an exogenous observation/evidence input. No exposure cost is subtracted from the productive input below; an application wishing to do so needs a separate budget and law.

Reuse exactly the Theorem 10 allocation function with sensitivities 1 and 4,

\[
 F(R)=\frac{\sigma(R-2/5)+\sigma(4(R-2/5))}{2},
\]

review interval `tau=3`, opening coefficient `delta=3/10`, `q_0=1`, and review/hold rule

\[
 a_n=F(q_n/\kappa_n),\qquad
 q'=q(\delta-a_n/\kappa_n)
\]

on each epoch. This is the already-proved allocation law with the L2-reviewed `kappa` fed into it, not a separately sampled independent field.

The exact epoch solutions are

\[
 q_1=q_0\exp[3(\delta-a_0)],\qquad
 q_2=q_1\exp[3(\delta-a_1/2)].
\]

The executed values were

| quantity | value |
|---|---:|
| `a0` | 0.7812418048659365 |
| first log rate | -0.48124180486593654 |
| `q1` | 0.23604674663780906 |
| `a1` | 0.337258450514821 |
| second log rate | 0.13137077474258949 |
| `q2` | 0.35007316959222734 |

Thus the first epoch geometrically contracts and the second expands, while both stay positive. For the executed geometry `R=2,H=3,eta=3/5`, inversion gave

\[
 d_0=0.026357444006103112,
\quad d_1=0.0063320294752113,
\quad d_2=0.009365779327366253,
\]

and the checker found `G(d_i)=q_i` to displayed floating precision. This is the exact mathematical lift evaluated numerically, not an approximate definition of volume.

### Productive-work identities

Since `rho(q)=kappa/q`, productive input `a` removes volume at gross rate `a/rho=aq/kappa`; opening adds `delta q`. On a held epoch,

\[
 a\tau=\kappa\log(q_{\rm start}/q_{\rm end})+\kappa\delta\tau.
\]

The executed phase values were

| phase | positive productive input | displacement term | opening offset | error |
|---:|---:|---:|---:|---:|
| 0 | 2.3437254145978095 | 1.4437254145978096 | 0.9 | 0.0 |
| 1 | 1.011775351544463 | -0.7882246484555369 | 1.8 | 0.0 |

The negative displacement term in phase 1 is not negative productive work; positive input is more than offset by opening. U2 makes these identities coexist with exact geometric volume at every sampled time.

## 7. Moving markers without a false rigid-orbit claim

Use the interior slice `z=H/2`. Let

\[
 \theta_p(t)=t,\quad\theta_n(t)=t+\pi,\quad
 \theta_r(t)=t+\pi/2,
\]

and map token `b` to the outer point

\[
 m_b(t)=((R/2+d(t)f(\theta_b))\cos\theta_b,
 (R/2+d(t)f(\theta_b))\sin\theta_b,H/2).
\]

Choose positive active-channel weights

\[
 w_p(t)=\tfrac12(1+\tfrac12\cos t),\qquad
 w_n(t)=\tfrac12(1-\tfrac12\cos t),
\]

so both lie in `[1/4,3/4]` and sum to one. Give `r` interaction coefficient zero. Thus the realization contains two active moving contact channels and one moving but inactive marker; marker movement does not imply interaction.

This is angular motion **along a fixed-orientation anisotropic profile**, not a rigid `SO(2)` orbit of the whole surface. At fixed `d`, rigidly rotating the `theta=0` point preserves radius `R/2+d`, whereas the actual boundary point at angle `theta` has radius `R/2+d f(theta)`, generally different. In addition, `d(t)` changes with the scalar trajectory. The ideal cone remains circular, but the worked scaffold has only the profile's fourfold geometric symmetry.

The contact weights are not used to manufacture `kappa`; the explicit L2 frontier is the coupling used in this witness. Conversely, the L2 law does not turn contact geometry into a causal law.

## 8. Execution and scope

`check_unified.py` is dependency-free. It independently samples both angular moments, integrates the three volume pieces, checks the cubic at three depths, checks positivity and nesting, executes the exact Theorem 10 formulas, inverts `G` at 121 time samples, verifies derivative signs and exact volumes, verifies both positive-work identities, constructs and checks both complete joint adoption laws, checks the frontier-to-`kappa` ratio, checks four pole minima, and checks moving on-surface markers with two positive channels and inactive `r`.

Actual run:

```text
python3 check_unified.py > check_stdout.txt
exit 0
status: passed
check_count: 425
```

Machine-readable details are in `CHECK_OUTPUT.json`; concise stdout is in `check_stdout.txt`.

### Strongest conclusion

A single declared parametric model can simultaneously realize the restored L2 distribution/co-adoption layer, Bayesian gain frontier, axes and exact horizontal pole minima, anisotropic enclosing scaffold, moving typed contacts, Theorem 10 contraction-to-expansion law, exact residual volume, and positive productive work. Its nontrivial causal connection is the explicitly declared L2-frontier -> `kappa` -> review/hold-law bridge. None of the representation alone selects that bridge.

### Unresolved obligations (not faked closed)

- `T3` remains undefined and unmapped; this report assigns it no relation to `q`, `q'`, `d`, L2, or any axis.
- Arbitrary semantic contents still lack an author-ratified placement map, metric, numerical axis scale, truth valuation, and potency order.
- Pole minimality is proved only for the declared horizontal Euclidean problem, not unrestricted three-dimensional paths.
- The Bayesian channels, population weights, external exposure process, frontier normalization, density bridge, contact kernels, opening process, and allocation response remain uncalibrated implementation hypotheses.
- The theorem establishes conditional mathematical coherence and an executed witness, not empirical truth or a universal law for schools of thought.
