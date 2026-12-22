# End-to-end composition witness

## Verdict

A nontrivial composition exists. The construction below simultaneously instantiates discrete individually nonrejected beliefs, partial school labels, literal rotation, contact and inactivity, a genuinely three-dimensional conical ideal and surrounding scaffold with a strictly positive gap, a domain-selected measurement map, required-work density, Bayesian heterogeneous receptivity, and heterogeneous relative-return allocation. Under one explicit application law it proves an interval of progress, diminishing marginal geometric return, reallocation away from the focal approach, a subsequent interval of gap expansion, and nonattainment of the ideal.

This is an **existence/coherence theorem for one explicit domain-specific realization**, not a proof that every admissible measurement has these dynamics and not empirical validation of the social mechanisms.

## Claim-status ledger

| Layer | Status here |
|---|---|
| Individually nonrejected discrete beliefs; optional schools; beliefs can rotate, contact, or fail to contact | Author-stated structural semantics, explicitly realized below |
| 3D ideal/scaffold, positive gap; shrinking is progress and expansion is decay; no attainment | Author-stated structural semantics, explicitly realized below |
| Measurement is domain-selected | Author-stated framework constraint; the map below is one editor-selected witness |
| Density means required work per unit residual region removed | Author-stated meaning; the particular `kappa/u` field is a witness-only constitutive choice |
| Persistent receptivity differences and easier cases adopting earlier | Author-proposed mechanism; the tempered-Bayes formula and numerical distribution are witness-only |
| Allocation responds to perceived return relative to alternatives, heterogeneously | Author-proposed mechanism; entropy-regularized logit choice is witness-only |
| Gap-opening rate, review timing, and coupling between holdout composition and work multiplier | Additional mechanism assumptions, not consequences of the geometry, Bayes, or allocation alone |
| Algebraic identities, positivity, direction changes, diminishing return, reallocation, and the no-go result | Proved consequences of the stated definitions and mechanism assumptions |
| Applicability to actual schools, people, or energy expenditure | Empirical hypotheses; not proved here |

## 1. Definitions: structural primitives

### D1. Nonrejection is not deduction or joint consistency

Let the propositional language have atoms `p,q`, and let the axiom be

\[
A:=p\lor q.
\]

For a formula `b`, define individual nonrejection by

\[
N_A(b)=1 \quad\Longleftrightarrow\quad \exists v\,[v\models A\land b].
\]

Use five discrete belief tokens

\[
(b_1,b_2,b_3,b_4,b_5)=(p,\neg p,q,\neg q,p\leftrightarrow q).
\]

Each is individually nonrejected: witnesses respectively include `(p,q)=(1,0),(0,1),(0,1),(1,0),(1,1)`. But `b1` and `b2` are not jointly satisfiable. Thus this finite realization preserves the contract's distinction between individual nonrejection and deductive closure or joint consistency.

A school label is a **partial annotation**, not a mandatory partition:

\[
\ell(b_1)=\ell(b_2)=\mathsf A,\quad
\ell(b_3)=\mathsf B,\quad
\ell(b_4)\text{ undefined},\quad
\ell(b_5)=\mathsf B.
\]

Nothing below infers a school boundary from these labels.

### D2. Rotation, contact, adoption, and inactivity are separate

Let every token have an angle

\[
\theta_j(t)=\theta_j(0)+\omega_jt\pmod {2\pi}
\]

and let the contact kernel for a measurement direction `phi` be

\[
k_\phi(\theta)=\frac{1+\cos(\theta-\phi)}2\in[0,1].
\]

Let `x_j(z)` be adoption status and `chi_j` be interaction eligibility. These are distinct. At the initial evidence level used below, `x_1=x_2=x_3=1`; set `chi_1=chi_2=1` but `chi_3=0`. Hence `b3` is present/adopted and rotating but inactive: its presence does not force surface change.

A domain `D=(phi,w_1,...,w_5)` selects the measurement

\[
M_D(t,z)=\sum_{j=1}^5 w_jx_j(z)\chi_jk_\phi(\theta_j(t)).
\]

This is a parameterized measurement map, not a universal causal law. For the theorem choose `phi=0`, `w1=w2=1`, all other weights zero, `theta1(t)=t`, and `theta2(t)=t+pi`. Then

\[
M_{D_*}(t,z)=k_0(t)+k_0(t+\pi)=1
\]

for all `t`, even though the two discrete contacts rotate and each periodically reaches zero. Beliefs `b3,b4,b5` remain represented but are unmeasured in this selected domain.

### D3. Genuine 3D ideal, scaffold, and exact positive gap

Let the ideal body be the solid right cone

\[
K=\{(x,y,z)\in\mathbb R^3:0\le z\le1,\ x^2+y^2\le(1-z)^2\},
\qquad V:=\operatorname{vol}(K)=\pi/3.
\]

Take an interior point `c=(0,0,1/4)`. For residual gap volume `q>0`, define

\[
\lambda(q)=\left(1+\frac qV\right)^{1/3},\qquad
B(q)=c+\lambda(q)(K-c).
\]

The material scaffold is the outer surface `partial B(q)`; `K` is the unoccupied ideal reference. Convexity and `c in int K` imply `K subset int B(q)` for every `q>0`. Homothetic volume scaling gives

\[
G(q):=\operatorname{vol}(B(q)\setminus K)
=\lambda(q)^3V-V=q>0.
\]

Therefore `q` is exactly the 3D residual volume, not a proxy. Progress means `q` decreases and decay means `q` increases.

Let `p_K(x-c)` be the Minkowski gauge of `K-c`. In the shell define the cumulative volume coordinate

\[
u(x)=V\bigl(p_K(x-c)^3-1\bigr).
\]

The set `{x in B(q)\K:u(x)<=s}` has volume exactly `s` for `0<s<=q`, so `du` is the shell-volume element after angular integration.

### D4. Required-work density and diminishing return

For a positive holdout/composition multiplier `kappa`, choose the explicit required-work density

\[
\rho_\kappa(x)=\frac\kappa{u(x)}.
\]

This has units of required work per unit residual volume removed. It is not stored energy and is not a claim about literal joules. Removing the shell from gap `q_a` to `q_b`, where `0<q_b<q_a`, requires

\[
W_\kappa(q_a\to q_b)=\int_{q_b}^{q_a}\frac\kappa u\,du
=\kappa\log\frac{q_a}{q_b}.
\]

Thus the local gap-volume return per unit effective work is

\[
-\frac{dq}{dW}=\frac q\kappa.
\]

It strictly decreases as progress makes `q` smaller; increasing `kappa` lowers it further. Total work to `q=0` diverges in this witness, but that divergence is a constitutive choice, not something Bayes or the framework forces.

### D5. Heterogeneous Bayesian receptivity (one-way selection only)

Give each carrier the same prior log-odds `-2` for adopting its token, and let one unit of evidence have base likelihood ratio `e`. Receptivity `r_j>0` tempers the log-likelihood gain:

\[
O_j(z)=\exp(-2+r_jz),\qquad
x_j(z)=\mathbf1\{O_j(z)\ge1\}.
\]

For

\[
(r_1,r_2,r_3,r_4,r_5)=(2,1,1,1/2,1/4),
\]

the adoption thresholds are `(1,2,2,4,8)`. At `z=2`, the first three are adopted. Reaching the next two thresholds takes additional evidence amounts `2` and `4`. Normalize these tranche costs by the first amount, yielding the stage multipliers

\[
\kappa_0=1,\qquad \kappa_1=2.
\]

**Application-specific bridge:** the theorem assumes this selected holdout multiplier scales the adoption-related component of the work density. Bayes alone does not prove `rho=kappa/u`, and the geometric `1/u` factor is independent of the finite Bayes sorting calculation. When the gap later expands, evidence and adoption are **not reversed**: `kappa` remains `2`. Gap opening is a separate process below, not “negative adoption work.”

### D6. Heterogeneous relative-return allocation

There are two equally weighted allocator/locality types `h=1,2`, with sensitivities

\[
\beta_1=8,\qquad \beta_2=2.
\]

The selected-domain perceived returns are

\[
R_A(q,\kappa,t)=M_{D_*}(t)\frac q\kappa=\frac q\kappa,
\qquad R_B=2/5.
\]

For type `h`, define its share `s_h in [0,1]` assigned to A as the unique maximizer

\[
\max_{0\le s\le1}
\left\{s(R_A-R_B)+\frac1{\beta_h}[-s\log s-(1-s)\log(1-s)]\right\}.
\]

Strict concavity and the first-order condition give

\[
s_h=\sigma(\beta_h(R_A-R_B)),\qquad
\sigma(y)=\frac1{1+e^{-y}}.
\]

The aggregate effort share is therefore

\[
F(R_A)=\frac12\sigma(8(R_A-2/5))
       +\frac12\sigma(2(R_A-2/5)).
\]

`F` is strictly increasing, while the unequal `beta_h` instantiate heterogeneous progress-seeking. This is a declared bounded-choice mechanism, not a universal utility law.

## 2. Mechanism assumptions for the witness

These assumptions are not definitions and are not derived from the author-stated structure.

**M1 (reviewed allocation).** Total work power is one. At review times `t_n=3n`, set `a_n=F(q_n/kappa_n)` and hold the actual A allocation constant on `[t_n,t_{n+1})`; B receives `1-a_n`.

**M2 (domain-specific surface law).** Productive A work closes gap according to the density accounting, while an independent proportional opening/erosion process has rate `delta=3/10`:

\[
\dot q(t)=q(t)\left(\delta-\frac{M_{D_*}(t)a_n}{\kappa_n}\right)
=q(t)\left(\frac3{10}-\frac{a_n}{\kappa_n}\right).
\]

The positive `delta q` term is an explicit gap-opening mechanism. It is not inferred from reduced funding, entropy, Bayes, or thermodynamics.

**M3 (selection event).** Start with `q_0=1`, `kappa_0=1`. At the first review the evidence state has moved from `z=2` to `z=4`, so `b4` has adopted and the harder remaining tranche gives `kappa_1=2`; keep `kappa=2` during the demonstrated reopening. This is one-way compositional selection, not reversible practice dynamics.

## 3. Main theorem and proof

### Theorem C1 (explicit composed progress–reallocation–expansion witness)

Under D1–D6 and M1–M3, let

\[
a_0=F(1),\qquad
q_1=\exp\left(3(3/10-a_0)\right),
\]

then switch to `kappa_1=2` and set

\[
a_1=F(q_1/2),\qquad
q_2=q_1\exp\left(3(3/10-a_1/2)\right),\qquad
a_2=F(q_2/2).
\]

Then:

1. `0<q1<q0`: the first epoch is geometric progress.
2. Marginal return `q/kappa` falls during that progress and falls again at the selection switch: diminishing returns.
3. `a1<a0` and `1-a1>1-a0`: effort reallocates from A to B while ideal endorsement need not change.
4. `q2>q1>0`: the second epoch exhibits gap expansion.
5. `a2>a1`: after that regression enlarges the gap, the next desired allocation to A increases, so the natural increasing need/return response is retained rather than suppressed.
6. For every finite time in both epochs, `q(t)>0`; the scaffold never reaches the ideal.

#### Proof

On each epoch all coefficients are constant, so the unique solution of M2 is

\[
q(t_n+s)=q_n\exp[(3/10-a_n/\kappa_n)s],\quad0\le s\le3.
\]

This is positive for finite `s`, proving item 6 and the displayed endpoint formulas.

Since `1>2/5`, both sigmoid arguments in `F(1)` are positive. Hence `a0>1/2>3/10`; the first exponent is negative and `0<q1<1`, proving item 1. More sharply, `a0>1/2` implies `q1<e^{-3/5}<0.55`, hence `q1/2<0.275<2/5`. Both sigmoid arguments defining `a1` are therefore negative, so `a1<1/2`. Consequently

\[
3/10-a_1/2>3/10-1/4=1/20>0,
\]

which proves `q2>q1>0`, item 4.

The function `F` is strictly increasing because each sigmoid is strictly increasing. Since `q1/2<1`, `a1=F(q1/2)<F(1)=a0`, proving item 3. Since `q2>q1`, strict increase also gives `a2=F(q2/2)>F(q1/2)=a1`, proving item 5.

Finally, D4 gives marginal removal return `q/kappa`. It decreases continuously as `q` falls in epoch zero; at the review it changes from `q1` to `q1/2`, a further strict fall. This proves item 2. All six claims therefore follow. ∎

### Exact evaluated witness

The executable evaluation produced

| quantity | value |
|---|---:|
| `a0` | 0.8801811061729288738753886137151929220 |
| `q1` | 0.1754250630345991019514308020786407976 |
| `a1` | 0.2123595649186542768962210672241914071 |
| `q2` | 0.3137738843871637852105942137092948364 |
| `a2` | 0.2529465194671525736484168497428637271 |

Thus A's share falls from about `0.8802` to `0.2124`, the exact positive residual gap first falls from `1` to about `0.1754` and then rises to about `0.3138`, and the allocation response after expansion rises to about `0.2529`.

## 4. Exact obstruction and its resolution

### Theorem C2 (no reversal in the naive instantaneous scalar model)

Fix `kappa>0`, `delta`, and a continuously differentiable strictly increasing allocation response `F`. Consider the instantaneous autonomous model

\[
\dot q=q\,h(q),\qquad
h(q)=\delta-\frac1\kappa F(q/\kappa),\qquad q>0.
\]

A nonconstant solution cannot first have `dot q<0` and later have `dot q>0`.

#### Proof

`h` is strictly decreasing. It has at most one positive root `q*`. Local Lipschitz continuity gives uniqueness. If there is no root in the trajectory's range, the sign cannot change. If a root exists, `q(t)=q*` is an equilibrium and uniqueness forbids any other solution from crossing it. A solution above `q*` has `h(q)<0` and can only approach `q*` from above; a solution below it has `h(q)>0` and can only approach from below. Therefore a progress-to-expansion crossing is impossible. ∎

This exposes a genuine incompatibility among three independently natural initial choices: one scalar state, fixed alternatives/composition, and instantaneous increasing allocation as the gap enlarges. Merely saying “returns fell, so allocation fell, so regression followed” does not solve the autonomous crossing problem.

The witness resolves rather than hides it by adding state/time structure explicitly:

1. allocation is reviewed and held between review times, rather than instantaneously reset; and
2. the selected remaining population changes `kappa` from `1` to `2` after easier cases leave.

Either kind of nonautonomy can alter the vector field; the theorem uses both. During reopening, `kappa` stays at `2` and Bayes/adoption is not run backward. At the next review, the larger gap raises desired A allocation (`a2>a1`), but that response can still be too small to offset the opening term. Thus “allocation increases when regression enlarges the gap” is compatible with ongoing expansion and with relative-return allocation once timing and the independent opening process are typed correctly.

## 5. Consequential assumption checks

- **No opening process:** if `delta=0`, M2 gives `dot q=-a_nq/kappa_n<=0`; reallocation alone cannot produce gap expansion.
- **No interaction:** if the selected-domain measurement is `M_D=0`, adopted rotating beliefs do not generate productive closure; this formally preserves “may interact—or may not.”
- **No alternative comparison:** deleting `R_B` removes the claimed relative-return interpretation even if a numerical share formula remains.
- **No density bridge:** Bayes threshold ordering still proves compositional selection, but it does not by itself imply geometric diminishing returns. Conversely, `rho=kappa/u` gives geometric diminishing returns without proving that real receptivity has the chosen distribution.
- **No review/state change:** Theorem C2 blocks a progress-to-expansion reversal in the naive instantaneous scalar system.
- **Finite integrable density instead:** a different density may preserve positive finite-time gaps under an additional kinetic law, but the logarithmic work identity and the particular return `q/kappa` would change.

## 6. Empirical hypotheses left open

The following are testable or calibratable claims, not mathematical consequences of the framework:

1. tempered likelihood gain is a useful operational measure of receptivity;
2. real adoption order is sufficiently stable that easier earlier cases leave systematically harder remaining changes;
3. the remaining-adopter tranche multiplier scales the relevant required-work density;
4. the selected residual volume and `1/u` density correspond to a measured application;
5. people/locales allocate approximately by the stated entropy-regularized relative-return rule;
6. the opening term is positive, proportional to gap, and independent of the removal mechanism over the modeled interval;
7. evidence/update timing and allocation review timing match the epoch specification.

No claim about genetic origins, universal utility, universal school boundaries, literal physical energy, or universal belief-to-surface dynamics is needed or established.

## 7. Executable verification

Run:

```bash
cd /Users/founder/exports/obelisk-proof-2026-09-20_072235/workstreams/08-composition
python3 witness.py
```

Artifacts:

- `witness.py` — exact high-precision endpoint calculation and assertions;
- `witness-output.json` — machine-readable parameters, Bayes thresholds, endpoints, and checks;
- `trajectory.csv` — 301 samples from the exact piecewise exponential solution;
- `trajectory.svg` — dependency-free plot of contraction followed by expansion;
- `run-output.txt` — captured actual stdout.

The run asserted all theorem inequalities and the antipodal-contact identity numerically (maximum floating error `4.440892098500626e-16`). The proof above, not the sampled trajectory, establishes the claims for the exact formulas.
