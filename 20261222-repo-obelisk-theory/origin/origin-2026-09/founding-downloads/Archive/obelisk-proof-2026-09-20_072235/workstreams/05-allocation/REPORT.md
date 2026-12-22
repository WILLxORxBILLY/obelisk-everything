# Conditional allocation-to-geometric-gap transition

## Result and scope

This report gives a **conditional mathematical bridge**, not a universal social law. It proves four things:

1. A heterogeneous, locale-indexed distribution of agents can generate a monotone focal-effort response to perceived relative returns from a strictly concave allocation problem. The response is derived from choice, not assumed as an allocation equation.
2. In an entropy-regularized model with improving external alternatives, a strictly positive gap shrinks once, reverses exactly once, and converges to an explicit positive limit. An independent lagged effort–gap system gives a second witness. Neither transition requires attaining zero, completing the ideal, or entering an exhausted-work phase.
3. The entropy model has a sharp zero-sensitivity-floor threshold; the lagged model has a necessary-and-sufficient positive-response condition and an exact positivity bound.
4. Lower perceived returns and support loss do **not** by themselves imply gap expansion. Expansion requires an independently declared outward drift, maintenance deficit, destructive process, or another signed outward mechanism. Paired countermodels isolate this point.

The construction preserves distributions. It does not replace heterogeneous agents by a representative mean, sum gaps across ideals, or assume an interpersonal universal unit of “progress.” Aggregation occurs only for effort supplied to one specified application, in that application's resource unit.

## 1. Status of assumptions

### Author-stated or directly authorized qualitative premises

- The focal state is a positive separation between a worked surface/scaffolding and an approachable ideal boundary; shrinking is growth and expansion is decay.
- Exact zero need not occur.
- People differ in progress-maximizing tendency, individually and by locale.
- Allocation responds to perceived progress per expenditure relative to alternatives.
- Alternatives can be other approaches to the same ideal or approaches to different ideals.
- Endorsement can continue after active effort moves.
- Receptivity and belief change may be heterogeneous; their origins are outside this model.

These premises motivate an admissible class. They do not select the equations below.

### Editor-added constitutive assumptions for the theorem

- For the primary nonautonomous witness, binary entropy regularization, type-specific logistic shares, increasing external-return indices, illustrative density `rho(q)=1/q`, and logistic outward opening `a q(1-q/Q)`.
- For the independent lagged witness, a separable quadratic displacement cost around each person's baseline allocation.
- A common resource unit within the focal application (for example, hours or dollars), allowing focal effort to be integrated. Perceived progress scores remain person-specific utility inputs and are not compared across people.
- For the lagged witness, perceived focal relative return is affine in the local gap over the visited interval.
- Actual effort in the lagged witness adjusts toward desired effort at a common finite rate `kappa`. This is a sufficient closure restriction, not a universal claim; heterogeneous adjustment speeds would retain the distribution but generally would not close to two dimensions.
- Gross inward output and the outward drift/maintenance process are specified independently in each witness.

### Empirical obligations left open

Which measurement defines a locale's gap, which beliefs move its worked surface, the forms and calibration of perceived returns, whether actual agents solve or approximate the chosen problem, the adjustment rate, output coefficient, outward drift, and destination shares are empirical/application-specific. Mathematical consistency does not validate them.

## 2. Typed heterogeneous allocation model

Let `L` be a set of locales. Fix one locale `ell` and one focal approach `F` to an ideal `I`. The available option set is finite and partitioned as

- `{F}`: the focal approach;
- `S`: other approaches pursuing the **same ideal** `I`;
- `O`: approaches pursuing **other ideals**;
- optionally `N`: non-project uses.

This partition records destinations; it does not put the ideals on a common geometric scale.

The population in locale `ell` is a probability space `(Theta_ell, Sigma_ell, mu_ell)`. A type `theta` contains, without collapsing the type distribution:

- resource budget `b_theta > 0` in the local resource unit;
- baseline shares `pi_theta,j > 0`, with `sum_j pi_theta,j = 1`;
- progress-seeking weight `alpha_theta >= 0`;
- allocation flexibility `chi_theta > 0`;
- person-specific perceived-return scores `r_theta,j`;
- an endorsement mark `y_theta,I in {0,1}`;
- optional locale, prior, posterior, and receptivity data used to produce the person's own `r_theta,j`.

No comparison of `r_theta,j` with another person's scores is made. A type may Bayesian-update a belief used in a score, but posterior belief, receptivity, endorsement, and effort are distinct coordinates.

For feasible allocations

`Delta_theta = {e in R_+^J : sum_j e_j = b_theta}`,

define desired effort as the unique maximizer

`e_theta^*(r) = argmax_{e in Delta_theta} [ alpha_theta sum_j r_theta,j e_j
                         - (1/(2 chi_theta)) sum_j (e_j-b_theta pi_theta,j)^2/pi_theta,j ].`  (A)

The quadratic term is a reallocation/friction cost. Strict concavity makes the choice unique. On any interval where the optimizer is interior, define

`rbar_theta = sum_j pi_theta,j r_theta,j`.

Then the first-order conditions give

`e_theta,j^* = b_theta pi_theta,j
             + chi_theta alpha_theta pi_theta,j (r_theta,j-rbar_theta).`  (1)

Outside such an interval, the exact solution is the corresponding weighted projection onto the simplex. The theorems below explicitly remain in an interior interval; this avoids pretending differentiability through corners.

The desired-allocation distribution is the pushforward

`nu_ell,q = (theta -> e_theta^*(q))_# mu_ell`.  (2)

Thus the modeled object is a distribution. Its clusters, tails, locale conditionals, and correlation with endorsement or receptivity remain available. A later integral of focal effort is a physical total for a specified dynamic, not a claim that the integral is a sufficient statistic for the social population.

## 3. Non-tautological allocation comparative statics

### Theorem A (individual and distributional response)

Fix a type `theta` at an interior optimum. Add a common perceived-return shock `z` to every option in a group `G subset J`, leaving other scores fixed. Let

`Pi_theta,G = sum_{j in G} pi_theta,j`, and
`e_theta,G^* = sum_{j in G} e_theta,j^*`.

Then

`d e_theta,G^*/dz = chi_theta alpha_theta Pi_theta,G(1-Pi_theta,G) >= 0`.  (3)

It is strictly positive exactly when `alpha_theta>0` and `0<Pi_theta,G<1`. For `k notin G`,

`d e_theta,k^*/dz = -chi_theta alpha_theta pi_theta,k Pi_theta,G <= 0`.  (4)

For a shock to the focal option alone,

`d e_theta,F^*/d r_theta,F
 = chi_theta alpha_theta pi_theta,F(1-pi_theta,F)`.  (5)

**Proof.** Equation (1) follows from the Lagrangian. Under the group shock, `d rbar_theta/dz=Pi_theta,G`. Sum the derivative of (1) over `j in G`:

`chi alpha sum_{j in G} pi_j(1-Pi_G)
 = chi alpha Pi_G(1-Pi_G)`.

For `k notin G`, only the weighted average changes, giving (4). Strictness follows from the displayed product. QED.

This is not the tautology “allocation rises because allocation rises with return.” Equation (3) is a consequence of a declared optimization problem. Other objectives can give different magnitudes, corners, inertia, or no response; that dependence is exposed rather than hidden.

For a scalar shock `z`, each type's focal effort moves monotonically, so the pushforward distribution is ordered under the coupling that holds `theta` fixed: if `z_2>z_1`, then

`e_theta,F^*(z_2) >= e_theta,F^*(z_1)` for `mu_ell`-almost every `theta`.  (6)

Consequently every increasing integrable test function `phi` satisfies

`integral phi(e_theta,F^*(z_2)) dmu_ell
 >= integral phi(e_theta,F^*(z_1)) dmu_ell`.  (7)

Equation (7) is first-order stochastic dominance of the full focal-effort distributions. It is stronger than a statement about their means and does not assume normality or unimodality.

### Same-ideal and other-ideal destinations

If only the focal perceived return changes, (4) applies separately to every destination. For a focal-return decrease, desired resources rise in both `S` and `O` whenever their baseline weights are positive. Define, without combining their meanings,

`R_same(theta)=sum_{j in S} e_theta,j`,
`R_other(theta)=sum_{j in O} e_theta,j`.

Then

`d R_same/d r_F = -chi alpha pi_F Pi_S`,
`d R_other/d r_F = -chi alpha pi_F Pi_O`.  (8)

The focal approach loses effort in either case. But relocation to `S` can preserve or improve work toward ideal `I`, while relocation to `O` need not. The focal-gap equation alone cannot decide an ideal-wide result; that requires a separately typed measurement for the other approach and, if desired, an explicitly justified within-ideal aggregator. No gaps belonging to different ideals are added here.

### Continuing endorsement

The endorsement coordinate `y_theta,I` does not enter the resource constraint or require positive focal effort. Set

`dot y_theta,I = 0`.  (9)

Then an agent with `y_theta,I=1` can reduce `e_theta,F` and increase `R_same`, `R_other`, or both while continuously endorsing `I`. This is a coherence construction, not an empirical assertion that endorsement is always constant.

## 4. From heterogeneous choices to one local gap equation

Let `q(t)>0` be the focal locale's measured geometric gap. It is not a universal cross-ideal coordinate. Suppose, over the interval actually visited,

`r_theta,F(q)=u_theta+s_theta q`, with `s_theta>=0`,  (10)

and other perceived scores are constant. Larger gaps then offer weakly higher perceived focal progress per unit resource; approaching the ideal lowers comparative perceived return. Combining (1) and (10),

`e_theta,F^*(q)=a_theta+b_theta^q q`,
`b_theta^q=chi_theta alpha_theta pi_theta,F(1-pi_theta,F)s_theta >=0`.  (11)

The full desired-effort distribution is still retained. For the focal surface dynamic, total desired focal effort is

`A(q)=integral e_theta,F^*(q) dmu_ell(theta)=A_0+Bq`,  (12)

where

`B=integral chi_theta alpha_theta pi_theta,F(1-pi_theta,F)s_theta dmu_ell(theta)`.  (13)

This integral is justified because its terms are allocations of the same local resource to the same focal approach. It is not an average “person,” and it does not average semantic gaps or interpersonal utilities. Under the nonnegative factors in (13),

`B>0` iff the set on which
`alpha_theta s_theta>0` and `0<pi_theta,F<1`
has positive weighted measure (apart from null or zero-flexibility types).  (14)

Thus heterogeneity can weaken, strengthen, or eliminate the response. It has not been assumed away.

Let actual individual focal effort adjust as

`dot e_theta,F = kappa(e_theta,F^*(q)-e_theta,F)`, `kappa>0`.  (15)

With common `kappa`, integrating (15) gives the exact aggregate closure

`dot E = kappa(A_0+Bq-E)`,
`E=integral e_theta,F dmu_ell`.  (16)

The distribution itself continues to obey (15); equation (16) does not replace it.

Now separate gross output from retention. Assume

- gross inward productive output: `P(t)=cE(t)`, `c>0`;
- independent outward drift or maintenance demand: `d>0`.

The geometric law is

`dot q = d-cE`.  (17)

Equivalently,

`q(t)=q(0)+dt-integral_0^t cE(s) ds`.  (18)

The integral in (18) is cumulative gross progress. It does not disappear when current effort falls. Net retention fails only because the explicitly declared outward term `dt` offsets it. Lower return changes allocation; it is **not** itself a decay term.

Examples of what `d` might represent depend on the measurement: environmental drift, maintenance burden, loss of previously required scaffolding, or an adverse exogenous transformation. The theorem does not decide which, if any, is empirically appropriate.

## 5. Primary theorem: entropy allocation, rising alternatives, and one reversal

This section gives a second, independent allocation specification and the requested long-run transition. It is an **editor-proposed candidate**, not author-ratified. Unlike the lagged system in Section 6, its reversal is driven by explicitly improving outside alternatives.

### 5.1 Heterogeneous entropy-regularized shares

Take finitely many individual/locale types `j=1,...,n` with fixed resource weights `w_j>0`, `sum_j w_j=1`. The finite case makes the proof transparent; the same formulas extend to an integrable type distribution under dominated/uniform hypotheses. Type `j` has:

- progress sensitivity `beta_j>=0`;
- an idiosyncratic focal-gap value coefficient `v_j>0`;
- baseline log-odds `b_j`;
- a perceived outside-return index `A_j(t)`;
- an endorsement mark `y_j,I`, and a destination tag saying whether the outside option pursues the same ideal or another ideal.

Type `j` chooses the focal resource share `s in [0,1]` to maximize

`H(s)+s z_j(q,t)`,
`H(s)=-s log s-(1-s)log(1-s)`,
`z_j(q,t)=beta_j[v_j q-A_j(t)]+b_j`.  (36)

Strict concavity gives the unique choice

`s_j(q,t)=sigma(z_j(q,t))=1/(1+exp[-z_j(q,t)])`.  (37)

This is a derived allocation response:

`partial s_j/partial q = beta_j v_j s_j(1-s_j)>=0`,
`partial s_j/partial A_j = -beta_j s_j(1-s_j)<=0`.  (38)

Strictness holds exactly for positive sensitivity at finite scores. Thus a larger focal gap can look more improvable, while a rising perceived outside return draws effort away. `beta_j` varies by individual/locale and may be zero. Scores are used only within type `j`; no interpersonal utility scale is posited.

Retain the full marked distribution

`nu_(q,t)=sum_j w_j delta_(s_j(q,t), beta_j, v_j, A_j(t), y_j,I, destination_j)`.  (39)

The physical focal effort share

`S(q,t)=sum_j w_j s_j(q,t)`  (40)

is used in the output equation because the weights represent commensurable resource budgets, not because the mean share describes the population. Same-ideal and other-ideal departures remain distinguishable by the destination marks in (39). Endorsement can continue by setting `dot y_j,I=0` independently of (37).

For zero-sensitivity types, allocation is fixed at `sigma(b_j)`. Define the irreducible share floor

`S_inf=sum_{j: beta_j=0} w_j sigma(b_j)`.  (41)

This floor is a useful consequence of heterogeneity: no claim that everyone chases comparative progress is needed.

### 5.2 Output and outward mechanism

For this illustrative realization only, choose required work density

`rho(q)=1/q`, `0<q<Q`.  (42)

If usable focal work-input power is `kS`, the gross rate of residual-volume removal is input divided by density:

`P(q,t)=kS(q,t)q`.  (43)

This is gross inward progress. Add a separate gap-opening process

`G(q)=a q(1-q/Q)`, `a,k,Q>0`.  (44)

It may represent application-specific drift or maintenance failure. It is not inferred from falling returns, entropy, thermodynamics, or the density choice. Net geometry is

`dot q=G(q)-P(q,t)
      =q F(q,t)`,
`F(q,t)=a(1-q/Q)-kS(q,t)`.  (45)

Equation (45) cleanly separates output from retention: cumulative productive removal is the integral of (43), while (44) can reopen gap. Lower allocation reduces (43); it does not itself create (44).

### Theorem C (unique positive-gap reversal and exact limit)

Assume:

1. `a,k,Q>0`; `w_j>0`, `sum_j w_j=1`; `beta_j>=0`, `v_j>0`.
2. For every responsive type (`beta_j>0`), `A_j` is `C^1`, strictly increasing, and `A_j(t)->infinity`.
3. At least one positive-weight responsive type has `A'_j(t)>0` for every `t>=0`. (This sharpened derivative assumption is used only for strict uniqueness/curvature at the turn.)
4. `a>kS_inf`, and

   `q_star=Q(1-kS_inf/a) in (0,Q)`.  (46)

5. The initial gap satisfies

   `0<q_0<q_star`, and `F(q_0,0)<0`.  (47)

Then the unique solution of (45):

- remains in `(0,Q)` for every finite time;
- initially shrinks;
- has exactly one critical time `t_m>0`;
- has a strict positive minimum at `t_m` and expands for every `t>t_m`;
- converges to the explicit positive limit `q_star`.

At the turn both terms in (45) are positive and equal: `G(q(t_m))=P(q(t_m),t_m)>0`. Hence the reversal occurs with continuing productive effort, before zero gap, and without an exhausted-work phase.

**Proof.** The vector field is continuous in time and locally Lipschitz in `q`. Since (45) has the multiplicative form `dot q=qF`,

`q(t)=q_0 exp(integral_0^t F(q(u),u)du)>0`  (48)

for every finite time. At `q=Q`, the field is `-kQ S(Q,t)<0`; hence `(0,Q)` is forward invariant.

For responsive types, (38) and `A'_j>=0` give

`F_q=-a/Q-k sum_j w_j beta_j v_j s_j(1-s_j)<0`,  (49)

`F_t= k sum_j w_j beta_j A'_j(t)s_j(1-s_j)>0`.  (50)

The final strict inequality uses assumption 3. For `q in [0,Q]`,

`sup_q s_j(q,t)
 <= sigma(beta_j[v_jQ-A_j(t)]+b_j) ->0`

for every responsive type. Finiteness of the type set therefore gives uniform convergence

`S(q,t)->S_inf`,
`F(q,t)->F_inf(q)=(a/Q)(q_star-q)`  (51)

on `[0,Q]`.

To prove convergence, fix `epsilon>0` small enough that the comparison band lies in `(0,Q)`. By uniform convergence, for all sufficiently large `t`,

- if `q<=q_star-2epsilon`, then `F(q,t)>=a epsilon/Q>0`;
- if `q>=q_star+epsilon`, then `F(q,t)<=-a epsilon/Q<0`.

At the two band boundaries the vector field points inward. A trajectory outside the band reaches it in finite time: below it, `dot q/q` has a fixed positive lower bound; above it, `dot q/q` has a fixed negative upper bound. It then remains in the band. Letting `epsilon` decrease to zero proves `q(t)->q_star`.

By (47), `dot q(0)<0`. Since the limit `q_star` is strictly above `q_0`, the derivative must eventually be positive, so at least one critical time exists. Let `g(t)=F(q(t),t)`. At any zero of `g`, equation (45) gives `dot q=0`, and

`dot g=F_q dot q+F_t=F_t>0`.  (52)

Every zero therefore crosses strictly from negative to positive. Two zeros are impossible: after the first upward crossing, reaching another would require a positive-to-nonpositive crossing somewhere, but every zero is upward. Thus the critical time is unique, the trajectory shrinks before it and expands after it. Finally,

`ddot q(t_m)=q(t_m)F_t(q(t_m),t_m)>0`,  (53)

so the turn is a strict minimum. Positivity follows from (48), and both `G` and `P` are positive at their equality because `q(t_m) in (0,Q)` and finite-score logistic shares are positive. QED.

### Sharp floor contrast

The threshold `a>kS_inf` is sharp for a positive asymptotic gap in this model.

- If `a<kS_inf`, then `F(q,t)<=a-kS_inf<0`; the gap decreases and converges to zero asymptotically.
- If `a=kS_inf`, write `S=S_inf+R` with `R>0` at finite times. Then

  `F(q,t)=-a q/Q-kR(q,t)<0`.  (54)

  Again the gap decreases; its only possible limit is zero.
- If `a>kS_inf`, Theorem C gives `q_star>0`, and conditions (47) are sufficient for exactly one shrink-to-expand reversal.

No case reaches zero in finite time because of (48). The zero-sensitivity floor therefore does not force a representative type; it changes the exact long-run threshold through a separately visible subdistribution.

### Executed entropy witness

The check script uses three marked types:

- weight `0.45`, `beta=0.8`, `v=1.3`, `b=0.2`, `A(t)=0.7t`, same-ideal destination;
- weight `0.35`, `beta=1.7`, `v=0.6`, `b=-0.4`, `A(t)=0.3+0.35t`, other-ideal destination;
- weight `0.20`, `beta=0`, `b=-1`, a zero-sensitivity floor type.

With `a=k=Q=1`,

`S_inf=0.053788284273999024`,
`q_star=0.9462117157260009`.

Starting at `q_0=0.55`, the initial rate factor is `F(q_0,0)=-0.0563360318438022`. A deterministic RK4 execution found one reversal near `t=0.458`, a positive minimum near `0.5433036365`, and `q(200)` within `3e-14` of `q_star`. This numerical run illustrates the proved theorem; it does not replace the proof.

### Theorem D (autonomous scalar no-reversal obstruction)

Let fixed alternatives and instantaneous allocation reduce an application to the autonomous scalar ODE

`dot q=f(q)`,  (55)

where `f` is locally Lipschitz. A nonconstant solution cannot shrink, reach an equilibrium, and then expand.

**Proof.** A reversal requires a time `t_m` with `f(q(t_m))=0`. The constant path `q(t)=q(t_m)` is then a solution through the same state. Local uniqueness forces the original solution to coincide with it around `t_m` and hence, by continuation, on its connected interval. This contradicts nonconstancy. Equivalently, an autonomous one-dimensional trajectory cannot cross an equilibrium. QED.

Thus rising local cost plus an instantaneous fixed-alternative allocation can approach a positive fixed gap but cannot produce the requested temporal reversal. A genuine reversal needs nonautonomous comparative opportunities as in Theorem C, an additional state/lag as in Section 6, or another explicitly modeled mechanism.

## 6. Alternative sharp transition theorem for a lagged coupled system

Consider the coupled system

`dot q = d-cE`,
`dot E = kappa(A_0+Bq-E)`,  (C)

with `c,d,kappa>0`, `B>=0`, and with allocations interior on the visited state range. Suppose `B>0` and

`0<=A_0<d/c`,
`E_* = d/c`,
`q_* = (d/c-A_0)/B >0`.  (19)

Choose an inherited-allocation initial condition

`q(0)=q_*`,
`E(0)=E_*+h`, `h>0`.  (20)

The extra `h` can be the lagged allocation inherited from an earlier larger gap. It is not an exhausted-work condition.

### Theorem B (necessary and sufficient turning condition; exact positivity condition)

Under (C), (19), and (20):

1. The gap initially shrinks: `dot q(0)=-ch<0`.
2. A finite first time `t_m>0` exists at which `dot q(t_m)=0`, followed immediately by an interval with `dot q>0`, **if and only if `B>0`** within the admissible class `B>=0`.
3. At the turn, `E(t_m)=d/c>0` and gross productive output is `cE(t_m)=d>0`. Hence the transition does not require zero output, exhausted feasible work, or ideal attainment.
4. Let `D=-min_{t>=0}(q(t)-q_*)`, whose exact formula is given below. The gap remains strictly positive for all time **if and only if**

   `q_*>D`.  (21)

   Equality touches zero; a smaller `q_*` crosses it. Thus (21) is sharp, not merely sufficient.

**Proof.** Put `x=q-q_*`. Since `E=(d-dot q)/c`, differentiating the first equation and using the second yields

`ddot x+kappa dot x+c kappa B x=0`,
`x(0)=0`, `dot x(0)=-ch`.  (22)

Write `a=kappa/2` and `Omega^2=c kappa B`.

If `B>0`, there are three cases.

- **Underdamped** (`Omega>a`). Let `omega=sqrt(Omega^2-a^2)`. Then

  `x(t)=-(ch/omega)e^{-at} sin(omega t)`.  (23u)

  The first velocity zero is

  `t_m=omega^{-1} arctan(omega/a)`.  (24u)

- **Critical** (`Omega=a`). Then

  `x(t)=-ch t e^{-at}`,
  `t_m=1/a=2/kappa`.  (23c)

- **Overdamped** (`0<Omega<a`). Let `beta=sqrt(a^2-Omega^2)`. Then

  `x(t)=-(ch/beta)e^{-at}sinh(beta t)`,
  `t_m=beta^{-1} artanh(beta/a)`.  (23o)

Direct differentiation shows `dot x<0` before each displayed `t_m`, equals zero there, and is positive immediately afterward. Conversely, if `B=0`, (22) gives

`dot x(t)=-ch e^{-kappa t}<0` for every finite `t`;  (25)

there is no expansion. This proves the iff statement for `B>=0`. (If one mathematically permits `B<0`, the restoring sign reverses and the same initial state also has no positive velocity crossing.)

For `B>0`, the first negative extremum is deepest: in the overdamped and critical cases it is the unique minimum, and in the underdamped case later negative extrema are multiplied by a strictly smaller exponential envelope. Therefore `D=-x(t_m)` and strict positivity is equivalent to (21). Explicitly,

- underdamped:
  `D=(ch/omega)e^{-a t_m} sin(omega t_m)`;
- critical:
  `D=ch/(ae)`;
- overdamped:
  `D=(ch/beta)e^{-a t_m}sinh(beta t_m)`.

At a turn, (17) gives `E=d/c`; this is positive and yields gross output `d`. QED.

### Interpretation of the sharp condition

`B>0` is not assumed directly as “effort falls near the ideal.” It is derived in (13) from the choice model. By (14), it occurs precisely when a positive-measure set has all of: some progress-seeking tendency, some flexibility, a genuine focal-versus-alternative margin, and a perceived focal return that rises with gap. If any one factor vanishes almost everywhere, `B=0` and this inherited-allocation transition does not occur.

Finite adjustment is also doing real work. It carries high earlier effort into the shrinking phase and then lets desired effort fall enough to undershoot the maintenance threshold. This is not an obligatory history for all schools; it is one explicit mechanism.

## 7. General sharp threshold independent of the linear witness

Let any application have

`dot q = D_out(t,q)-P(t,q,E)`,  (26)

where `P>=0` is gross inward output and is weakly increasing in effort. Then at every state and time,

`gap expands  <=>  D_out>P`,
`gap is stationary <=> D_out=P`,
`gap shrinks   <=>  D_out<P`.  (27)

These are necessary and sufficient instantaneous conditions, not definitions of allocation.

At a matched `(t,q)`, suppose reallocation lowers effort from `E_H` to `E_L<E_H` and output is strictly increasing over that range. A sign flip from shrinkage to expansion occurs exactly when

`P(t,q,E_L)<D_out(t,q)<P(t,q,E_H)`.  (28)

Allowing weak endpoint signs replaces strict inequalities accordingly. Equation (28) is the sharp bridge: choice comparative statics can produce `E_L<E_H`, but a separately supplied outward/maintenance term must lie between the two output levels. Lower returns alone provide neither inequality.

## 8. Explicit heterogeneous numerical witness

Use one locale, three options `F,S,O`, where `S` pursues the same ideal and `O` another ideal. There are two equally weighted types. Both have `b=2`, baseline shares

`(pi_F,pi_S,pi_O)=(0.5,0.3,0.2)`,

common `chi=2`, and focal perceived scores `r_F=u+2q`, while `r_S=r_O=0`.

- Type 1: `alpha=0.5`, `u=-3`.
- Type 2: `alpha=1.5`, `u=-1/3`.

Their focal desired efforts are

`e_1,F^*(q)=0.25+0.5q`,
`e_2,F^*(q)=0.75+1.5q`.  (29)

Hence the full desired distribution has two distinct atoms and

`A(q)=0.5+q`; thus `A_0=0.5`, `B=1`.  (30)

Set

`c=d=kappa=B=1`, `h=0.2`.

Then

`E_*=1`, `q_*=0.5`, `a=0.5`, `omega=sqrt(3)/2`,
`q(0)=0.5`, `E(0)=1.2`.  (31)

The exact path is

`q(t)=0.5-(0.2/omega)e^{-t/2}sin(omega t)`.  (32)

Its first turn occurs at

`t_m=(pi/3)/omega approximately 1.2092`,
`q_min=0.5-0.2 exp[-pi/(3 sqrt(3))] approximately 0.3908>0`.  (33)

At that minimum, `E=1` and gross progress equals the outward drift. Immediately later `E<1`, gross progress remains positive, and the gap expands. Neither type ceases to have a feasible productive allocation. Taking `y_1,I=y_2,I=1` preserves endorsement throughout.

When `q` falls, equations (4) and (8) transfer desired effort from `F` to both `S` and `O` in the baseline destination ratio `0.3:0.2`. This explicitly realizes both kinds of relocation without treating them as equivalent outcomes for the ideal.

## 9. Countermodels and non-entailments

### Countermodel C1: lower return and support loss, but no gap expansion

Keep the same choice model and effort adjustment, but set outward drift to zero:

`dot q=-cE`, with `E>0`.  (34)

As `q` shrinks, perceived focal return and desired focal support fall. Nevertheless `dot q<0`; the gap continues shrinking. This proves that lower relative return and support loss do not logically imply geometric decay.

### Countermodel C2: positive maintenance demand, but instantaneous allocation prevents overshoot

Keep `d>0`, `A(q)=A_0+Bq`, and impose instantaneous implementation `E=A(q)` rather than (16). Then

`dot q=d-c(A_0+Bq)=-cB(q-q_*)`.  (35)

For `q(0)>q_*`, the gap shrinks monotonically to the strictly positive `q_*` and never expands. Desired support falls during the approach, but no shrink-to-expand transition occurs. Thus maintenance plus monotone allocation response is still insufficient for the particular temporal reversal; lag or another mechanism is needed.

### Countermodel C3: support falls but remains above maintenance

In any model (26), choose a lower effort `E_L` with `P(E_L)>D_out`. Effort and active support fall, but the gap still shrinks. This is the failure of the left inequality in (28).

### Countermodel C4: same focal history, different destination meaning

Construct two populations with the same focal baseline share, focal perceived score, and therefore identical `E_F(t)` and `q_F(t)`. In population A, every nonfocal baseline share lies in `S`; in population B, it lies in `O`. The focal gap has the same transition in both. Yet A reallocates toward the same ideal and B toward another ideal. Therefore focal support loss and focal gap expansion do not identify abandonment of the ideal or the destination of resources.

### Countermodel C5: retained achievements with changing current output

Set `d=0` after any time `T` and retain (18). Reducing current effort after `T` reduces the rate of additional inward progress, but does not reverse the cumulative work already represented by `q(T)-q(t)`. Actual reversal requires `D_out>P` or a separately specified destructive term. “Lower returns” cannot be relabeled as spontaneous erasure.

### Countermodel C6: endorsement and effort are independent coordinates

Let every type have `y_theta,I=1` and let a focal-return shock drive focal desired effort toward a small positive boundary allocation. Equations (3)–(9) remain consistent. Thus declining effort does not entail repudiation. Conversely, one could change endorsement while holding effort fixed for contractual reasons. No identity between the variables is licensed.

## 10. What is proved and what is not

### Proved within the declared model

- Unique interior desired allocation and its exact formula.
- Monotone individual response and first-order stochastic dominance of the focal-effort distribution under a common own-return shock.
- Separate same-ideal and other-ideal destination responses.
- Exact aggregation of the heterogeneous adjustment equations when the common-rate closure applies.
- Necessary and sufficient turning condition `B>0` for the specified inherited-allocation state in the admissible `B>=0` class.
- Exact necessary and sufficient positivity condition `q_*>D`.
- A positive-output shrink-to-expand path with no zero-gap event and no exhausted-work phase.
- Sharp instantaneous maintenance/output threshold (28).
- Non-entailment of expansion from lower returns, support loss, or endorsement changes alone.

### Not proved

- That this quadratic objective, affine perceived return, common adjustment rate, linear output law, or constant drift is universally correct.
- That all schools, locales, ideals, or measurements can share a metric or parameter values.
- That receptivity has a particular genetic, Bayesian, or psychometric implementation.
- That relocation to another approach preserves the focal scaffold, or that relocation to another ideal damages it.
- That the author's whole framework is formally or empirically established.

The strongest valid conclusion is conditional: heterogeneous optimizing allocation plus improving comparative alternatives (or, separately, allocation lag) and an independently specified maintenance/outward mechanism can generate a strictly positive geometric gap that first shrinks and later expands. Neither diminishing relative returns nor support loss alone forces that outcome.

## 11. Executable verification

`check_model.py` executes 117 checks. It checks the optimization formula and constraints for the two-type quadratic witness; comparative-static derivatives and destination accounting; aggregate coefficients; the lagged ODE identity, analytic turning time, and positive minimum; the entropy optimizer first-order and concavity conditions; monotonicities of `F`; the zero-sensitivity floor and explicit `q_star`; a one-reversal positive-gap integration; uniform disappearance of responsive shares; and the no-drift, autonomous-instantaneous, zero-response, and floor-threshold contrasts. Its output is `verification.json`.

These are symbolic/numerical checks of the written construction, not a proof-assistant certificate and not empirical validation.
