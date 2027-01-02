# Conditional Bayesian selection theorem for an expensive last mile

## Result and scope

This report proves a mechanism-level conditional result. If (i) people have heterogeneous prior odds, evidence channels, or adoption thresholds; (ii) those quantities remain fixed while conversions are attempted; (iii) targeted conversion costs add and do not spill over across people; and (iv) easier cases are selected first, then the cost of the next conversion is weakly increasing. The conclusion is not assumed as a generic “damping” term: each individual cost is derived from a Bayesian posterior-odds threshold and an explicit effort-to-likelihood-ratio channel.

The result is important but limited. It establishes a belief-conversion component of last-mile cost. It does **not** identify adoption with all movement of the worked surface, infer a universal belief-to-surface law, establish a genetic or environmental origin of receptivity, or show that any particular social population satisfies the assumptions. A separately stated measurement/coupling map is needed before conversion affects geometric gap reduction.

The strongest conclusions are:

1. **Finite sorting theorem (R1).** For fixed additive individual conversion costs derived from Bayesian thresholds, the cheapest way to convert exactly `m` of `N` people is to choose the `m` lowest costs. Along that schedule, successive costs are nondecreasing. This is a genuine exchange result, not an asymptotic metaphor.
2. **Finite populations do not literally diverge (R2).** If all `N` costs are finite, the last marginal cost is finite and total conversion cost is finite. An infinite cost assigned to one finite-population holdout is an endpoint obstruction, not a limit theorem.
3. **Population last-mile theorem (R3).** In a nonatomic population whose sorted conversion-cost quantile is `c(x)=(1-x)^(-alpha)`, the minimum cost of adoption mass `q` is `C(q)=integral_0^q c(x) dx`, its marginal `C'(q)` diverges as `q` tends to one, and full adoption costs infinity exactly when `alpha >= 1`. For `0 < alpha < 1`, marginal cost diverges but total cost is finite, so divergence of density alone does not imply nonattainment.
4. **Countable witness (R4).** With person `i` carrying adoption mass `2^(-i)` and Bayesian conversion cost `i`, easier-first adoption has residual mass `2^(-m)`, next-case cost `m+1`, and cumulative cost `m(m+1)/2`. Full weighted adoption cannot be obtained at finite cost.
5. **Gap corollary (R5).** Under the additional domain-specific assumption that every conversion contributes the same fixed amount `beta` to a chosen belief-dependent component of gap reduction, energy per unit of that component is `c/beta` and inherits the last-mile increase. Other surface motion remains unconstrained.

## 1. Claim-status and primitive ledger

### 1.1 Source-author commitments used

The frozen source contract records the following author-level semantics:

- **Author-stated:** receptivity is the provisional term; its genetic/environmental origins are outside this model.
- **Author-stated candidate mechanism:** persistent receptivity differences and earlier adoption by easier cases may leave harder remaining belief changes.
- **Author-stated boundary:** this mechanism explains a component of progress depending on such changes, not every possible surface movement.
- **Author-stated:** growth/decay concerns the gap between worked scaffolding and an unoccupied approachable axiomatic boundary; exact zero is not required.
- **Author-stated:** the belief-to-surface mechanism depends on what is measured; no universal application-independent coupling has been fixed.
- **Author-proposed, not fixed:** Bayesian priors and updating are a candidate account of receptivity.

No claim below investigates the origins of receptivity.

### 1.2 Editor-added mathematical assumptions

All the following are explicit additions rather than consequences of the geometry, thermodynamics, or Bayes's theorem alone.

**A1 (binary proposition for the local update).** For each person `i`, `H` is the belief proposition at issue and `not-H` is its complement for this decision. This binary reduction is local to the theorem.

**A2 (proper Bayesian evidence model).** Person `i` has prior probability `pi_i in (0,1)`, prior odds

`o_i = pi_i/(1-pi_i)`.

At effort `e >= 0`, an experiment has conditional laws `P_{i,e}(.|H)` and `P_{i,e}(.|not-H)`. For the evidence outcome actually presented, `y_i(e)`, assume both relevant probabilities/densities are positive and define its likelihood ratio

`L_i(e) = dP_{i,e}(.|H)/dP_{i,e}(.|not-H) evaluated at y_i(e)`.

The posterior odds are therefore

`O_i(e) = o_i L_i(e)`.                                                     (1)

This is Bayes in odds form. `L_i` is not a posterior probability, and a prior is not an update rate.

**A3 (favorable evidence/effort path).** The realized or stipulated favorable evidence path has

`ell_i(e) := log L_i(e) = r_i e`, with `r_i > 0`.                           (2)

Here `r_i` is diagnostic log-likelihood-ratio yield per unit effort under the person's evidence model. It can represent different access, comprehension, trust in the source, or likelihood assessments, but it is not an arbitrary multiplier applied to a posterior after Bayes. Equation (2) is a substantive channel assumption. The theorem is pathwise/conditional on the indicated evidence outcome; it is not a claim that random experiments guarantee favorable evidence.

Equation (2) can arise from a genuine family of experiments rather than a disguised non-Bayesian damping rule. For each effort `e`, let the reported outcome be `+` and set

`P(+|H)=1/2`, `P(+|not-H)=exp(-r_i e)/2`.

Then the reported `+` has exactly `L_i(e)=exp(r_i e)`. The family need not be treated as a nested sequential experiment; it is an effort-indexed collection of increasingly discriminating tests. A nested stochastic channel could also be used, but would produce a random stopping cost rather than the deterministic realized-path cost proved here.

**A4 (decision threshold).** Person `i` adopts only if posterior probability is at least `tau_i in (0,1)`. Its odds threshold is

`theta_i = tau_i/(1-tau_i)`.

The threshold represents willingness to adopt at a given posterior. It is separate from prior commitment and from assessment of evidence.

**A5 (stable separable intervention).** During the scheduling horizon, `o_i`, `r_i`, and `theta_i` are fixed; converting one person does not change another person's prior, evidence channel, threshold, or cost. Effort is perfectly targetable and total effort is the sum of individual efforts. Adoption is treated as irreversible over this horizon.

**A6 (planner objective for R1).** Each adoption counts as one case. The planner seeks the least effort for exactly `m` conversions. This is not yet a geometric-gap objective.

Assumptions A1–A6 are modeling choices. Whether they describe a particular application is empirical and is not proved here.

### 1.3 Three distinctions Bayes requires

Taking logarithms of (1), adoption occurs exactly when

`log o_i + ell_i(e) >= log theta_i`.                                      (3)

Thus three conceptually different quantities enter:

- **Prior commitment:** `log o_i`. A low prior raises the needed evidential log-odds change.
- **Evidence assessment/channel yield:** `ell_i(e)` and, in the linear case, `r_i`. This determines how much likelihood-ratio evidence the person attributes to an effort-indexed package.
- **Willingness to adopt:** `log theta_i`. Two people with the same posterior can choose differently because their action thresholds differ.

A person may update exactly by Bayes yet not adopt because the prior was low, the evidence was not very diagnostic under that person's likelihood model, or the action threshold was high. Conversely, adoption does not demonstrate unusually high “update responsiveness.” Receptivity is therefore not defined as agreement with the school. In this theorem a person's **conversion difficulty** is a derived composite of these three ingredients.

## 2. Individual Bayesian conversion cost

### Lemma R0 (threshold cost)

Under A1–A4, define the log-odds burden

`a_i = log theta_i - log o_i`.

The least effort on the favorable path needed for adoption is

`c_i = inf {e >= 0 : ell_i(e) >= a_i}`.                                  (4)

For the linear channel (2),

`c_i = [a_i]_+ / r_i`, where `[z]_+ = max(z,0)`.                           (5)

If the set in (4) is empty, set `c_i=infinity`.

#### Proof

By Bayes's odds identity (1), posterior adoption is equivalent to `o_i L_i(e) >= theta_i`. All quantities are positive, so taking logarithms preserves the inequality and gives `ell_i(e) >= a_i`. Taking the least nonnegative effort gives (4). Under (2), this becomes `r_i e >= a_i`; because `r_i>0` and effort cannot be negative, its least solution is `[a_i]_+/r_i`. QED.

The lemma derives a cost; it does not say that Bayes itself makes evidence yield linear, thresholds fixed, or outcomes favorable.

### Concrete exact witness W1

It is convenient to give prior and threshold in log-odds. Let `b_i=log o_i` and `t_i=log theta_i`. Consider five people:

| person | prior log odds `b_i` | threshold log odds `t_i` | evidence yield `r_i` | derived `c_i` |
|---|---:|---:|---:|---:|
| A | -2 | 2 | 2 | 2 |
| B | 0 | 3 | 3 | 1 |
| C | 1 | 4 | 1 | 3 |
| D | -1 | 1 | 4 | 1/2 |
| E | 2 | 1 | 5 | 0 |

For every positive-cost person, `b_i+r_i c_i=t_i` exactly. Person E is already over the decision threshold and costs zero. The example shows why one cannot rank people from priors alone: B has a lower prior than C (`0<1`) but converts more cheaply (`1<3`) because B's evidence channel supplies log likelihood ratio more rapidly. Nor can one rank from evidence yield alone: thresholds and priors matter too.

## 3. Finite easier-first theorem

### Theorem R1 (finite sorting and exchange)

Let `I={1,...,N}` with `N<infinity`. Under A1–A6 suppose each derived cost `c_i` in (4) is finite. Write the order statistics

`c_(1) <= c_(2) <= ... <= c_(N)`.

For every `m in {0,...,N}`:

1. The minimum additive effort needed to convert exactly `m` people is

   `K_m = sum_{j=1}^m c_(j)`.                                             (6)

2. A schedule that converts people in nondecreasing cost order attains (6) simultaneously for every prefix `m`.
3. Its incremental cost is

   `K_m-K_(m-1)=c_(m)`,                                                    (7)

   which is weakly increasing in `m`, and strictly increasing wherever adjacent ordered costs differ.
4. If all costs are distinct, the minimizing `m`-set is unique for each `m`; with ties, all minimizers differ only within tied boundary costs.

#### Proof

Fix `m`. Let `S` be any `m`-person set that is not a set of `m` smallest costs. Then some `i in S` has cost strictly greater than some `j notin S` (or weakly greater in a tie). Replacing `i` by `j` preserves cardinality and weakly lowers `sum_{k in S}c_k`, strictly if the inequality is strict. Repeating this finite exchange eliminates every inversion and produces a set of the `m` smallest costs. This proves (6) and the tie/uniqueness statement.

A single nondecreasing full ordering has exactly those minimizing sets as prefixes, proving simultaneous prefix optimality. Subtracting adjacent prefix sums in (6) gives (7); order statistics are nondecreasing by definition. QED.

This theorem does more than assume “the last mile is expensive.” It derives each fixed `c_i` from a proper odds update and proves that selection changes the composition of the remaining pool. No person's own `c_i` increases. The population-level marginal rises because lower-cost cases leave first.

### Corollary R1a (remaining-pool resistance)

After the first `m` easier-first conversions, every remaining person has cost at least `c_(m+1)`. Hence the minimum remaining cost is nondecreasing with `m`. This is compositional selection, not within-person hardening.

### Exact witness W2

For W1, the sorted order is `E,D,B,A,C`, with marginal costs

`0, 1/2, 1, 2, 3`

and prefix costs

`0, 1/2, 3/2, 7/2, 13/2`.

The executable checker enumerates every subset for every cardinality and all `5!=120` schedules. No schedule has a prefix cheaper than the sorted prefix.

## 4. What finite populations can and cannot establish

### Proposition R2 (finite bound and endpoint obstruction)

For fixed finite `N`:

- If every `c_i<infinity`, then `max_m(K_m-K_(m-1))=c_(N)<infinity` and `K_N=sum_i c_i<infinity`.
- If at least one `c_i=infinity`, complete adoption is infeasible under the stated channel, but this is a discrete infinite-cost holdout, not a marginal tending to infinity through an infinite sequence of finite stages.

#### Proof

A finite set of finite real numbers has a finite maximum and finite sum. If a cost is infinite, any schedule including it has infinite cost. There is no infinite index sequence inside a fixed finite population, so the phrase “diverges as the endpoint is approached” is inapplicable without a population family, continuum, or repeated/infinitely divisible tasks. QED.

Consequently, a finite empirical sample can show a steep maximum or an increasing sequence; it cannot by itself prove mathematical divergence. One may study `N -> infinity`, but that is a new limit assumption and must not be backdated into a fixed population.

## 5. A population-limit theorem with true divergence

### Added population assumptions

**P1.** Individuals are indexed by `x in (0,1)` with Lebesgue population mass. This is a nonatomic idealization, not a literal finite population.

**P2.** Costs have already been sorted by easier-first rank and satisfy

`c_alpha(x)=(1-x)^(-alpha)`, with `alpha>0`.                               (8)

This can be produced by the Bayesian threshold formula, for example by setting common `r=1`, common threshold log odds `0`, and prior log odds `log o(x)=-(1-x)^(-alpha)`. That witness uses increasingly contrary priors. One could instead hold priors fixed and let evidence yield decrease, or raise decision thresholds, subject to the same derived cost quantile. Equation (8) is an added tail-shape assumption, not a consequence of Bayes.

**P3.** The planner may choose any measurable set `S` of people; converting it costs `integral_S c_alpha(x) dx`, and adoption mass is its measure.

### Theorem R3 (optimal population cost, diverging marginal, and integrability split)

Under P1–P3, the least cost of converting adoption mass exactly `q in [0,1)` is

`C_alpha(q)=integral_0^q (1-x)^(-alpha) dx`                               (9)

and an optimum is the easier-first interval `[0,q]` (up to null sets). Explicitly,

- if `alpha=1`, `C_1(q)=-log(1-q)`;
- if `alpha != 1`, `C_alpha(q)=((1-q)^(1-alpha)-1)/(alpha-1)`.

For every `q<1`,

`C_alpha'(q)=(1-q)^(-alpha)`,                                             (10)

so marginal cost tends to infinity as `q` increases to one. Yet:

- for `0<alpha<1`, `C_alpha(1-)=1/(1-alpha)<infinity`;
- for `alpha>=1`, `C_alpha(1-)=infinity`.

Therefore diverging marginal density does **not** alone entail infinite total work. Full-mass adoption is unattainable under every finite budget in this model exactly for `alpha>=1`.

#### Proof

Fix `q` and any measurable `S` of mass `q`. Let `A=S\[0,q]` and `B=[0,q]\S`. Since `S` and `[0,q]` have equal mass, `A` and `B` have equal mass. Monotonicity of `c_alpha` gives `c_alpha(x)>=c_alpha(q)` on `A` and `c_alpha(x)<=c_alpha(q)` on `B`. Hence

`integral_A c_alpha >= c_alpha(q) measure(A) = c_alpha(q) measure(B) >= integral_B c_alpha`.

After canceling the common intersection,

`integral_S c_alpha - integral_[0,q] c_alpha = integral_A c_alpha-integral_B c_alpha >=0`.

Thus `[0,q]` is optimal and (9) follows. Direct integration gives the two formulas. The fundamental theorem of calculus gives (10). The limit of (10) is infinite for every `alpha>0`; evaluation of the antiderivative at `q -> 1` gives the stated finite/infinite split. QED.

### Corollary R3a (explicit nonattainment under finite budget)

For `alpha=1`, the maximal affordable mass under budget `B<infinity` is

`q(B)=1-exp(-B)<1`.

For `alpha>1`, it is

`q(B)=1-[1+(alpha-1)B]^(-1/(alpha-1))<1`.                                 (11)

For the concrete exact witness `alpha=2`,

`C_2(q)=q/(1-q)`, and `q(B)=B/(1+B)<1`.                                  (12)

Thus finite effort approaches but never reaches full adoption in these population idealizations. The nonattainment comes from the nonintegrable cost tail, not from Bayesian updating alone and not from the bare statement that marginal cost rises.

### Finite approximants

For each finite `N`, sample ranks `x_j=j/(N+1)`, `j=1,...,N`. The largest cost is `(N+1)^alpha`, finite for every `N`, but grows without bound as `N -> infinity`. This distinguishes two claims:

- within any fixed sampled population, last-case cost is bounded;
- across the specified population-limit family, the bound diverges.

No contradiction is present; the quantifiers differ.

## 6. Countable construction

A countable construction avoids pretending that there is a uniform probability distribution on the positive integers.

### Theorem R4 (weighted countable last mile)

For people `i=1,2,...`, assign population/adoption weight

`p_i=2^(-i)`

and Bayesian conversion cost

`c_i=i`.

The latter is realized exactly by a common threshold with log odds `0`, a common evidence yield `r_i=1`, and prior log odds `log o_i=-i`. Under easier-first scheduling, after converting people `1,...,m`:

`A_m=sum_{i=1}^m p_i=1-2^(-m)`,                                          (13)

`R_m=1-A_m=2^(-m)`,                                                       (14)

`K_m=sum_{i=1}^m c_i=m(m+1)/2`,                                          (15)

and the next-case cost is `c_(m+1)=m+1`, which tends to infinity. The cost per next unit of weighted adoption is

`c_(m+1)/p_(m+1)=(m+1)2^(m+1)`,                                         (16)

which also tends to infinity. Full weighted adoption has cost `sum_i i=infinity` and is not attained by any finite-cost set.

Moreover, for target mass `A_m`, the prefix `{1,...,m}` is the unique finite-cost minimizer.

#### Proof

Equations (13)–(15) are the geometric- and arithmetic-series identities. Equation (16) is their quotient. Both forms of marginal cost diverge.

Any finite-cost set is finite because every selected person costs at least one. Suppose such a set reaches mass at least `A_m` but omits some `k<=m`. If `k<m`, even selecting every person after `k` while retaining all people before `k` yields mass at most

`sum_{i<k}2^(-i)+sum_{i>k}2^(-i)=1-2^(-k)<1-2^(-m)=A_m`,

so the target is impossible. If it omits `k=m`, equality with `A_m` would require selecting every person after `m`, which has infinite cost; a finite-cost set falls short. Thus every finite-cost feasible set contains `1,...,m`; adding anyone else only raises cost. The prefix is the unique finite-cost minimizer. Finally, full mass one requires all positive-index weights because every weight is positive, and their costs sum to infinity. QED.

This construction gives both weighted approach to one and true nonattainment, while retaining a countable set of distinct people. The assigned weights are a representation choice; ordinary head counts in a countably infinite population have no uniform normalized measure.

## 7. Feeding the result into one belief-dependent gap component

Adoption must not be identified with the whole worked surface. Introduce a domain-specific decomposition solely for a chosen measurement:

`G = G_other - Delta_b`,                                                   (17)

where `G` is the measured residual gap, `G_other` collects every contribution not credited to the conversions in this theorem, and `Delta_b` is the **credited belief-dependent gap reduction**. This is not asserted to be universal, and `G_other` may vary for unrelated reasons in a dynamic application.

### Added coupling assumptions

**G1 (fixed comparison).** While comparing conversion schedules, `G_other` is held fixed. This isolates a component; it does not claim other surface effects are absent in reality.

**G2 (equal fixed contribution).** Every converted case contributes the same `beta>0` to `Delta_b`, with no interaction:

`Delta_b(S)=beta |S|` in a finite population, or `Delta_b(q)=beta q` in the normalized population model.

**G3 (causal credit).** The application-specific measurement justifies crediting those conversions with this component. Mere presence/adoption of a belief does not supply G3.

### Corollary R5 (last-mile cost for the credited component)

Under R1 and G1–G3, along the optimal finite schedule the marginal effort per unit credited belief-dependent gap reduction is

`(K_m-K_(m-1))/(Delta_b(m)-Delta_b(m-1))=c_(m)/beta`,                     (18)

which is nondecreasing.

Under R3 and the population version of G2,

`dC_alpha/dDelta_b = c_alpha(q)/beta -> infinity` as `q -> 1`.             (19)

Equivalently, if effort `E` is spent optimally and differentiably,

`dDelta_b/dE = beta/c_alpha(q) -> 0`.                                     (20)

For `alpha=1`, `q(E)=1-exp(-E)`, so

`Delta_b(E)=beta(1-exp(-E))`.

The credited component has diminishing returns and never reaches `beta` at finite effort. Nothing here forces the **total** gap `G` to reach zero, or even to decrease, because `G_other` can move and because G3 applies only to the selected measurement. One may ensure an unoccupied ideal independently, for example by requiring `G_other>=delta>0`; this is an additional geometric/domain condition, not a result about adoption.

#### Proof

Under G2, each finite conversion changes `Delta_b` by `beta`; divide (7) by `beta` to obtain (18). In the population model, the chain rule with `Delta_b=beta q` and (10) gives (19), and reciprocation gives (20). Substitution of the inverse `q(E)` for `alpha=1` gives the final formula. QED.

## 8. Failure examples and necessity of assumptions

These are mathematical countermodels to overbroad entailments, not claims that the listed social mechanisms always occur.

### C1. Social reinforcement can make marginal conversion cost fall

Two people initially have fixed-path costs `1` and `100`. Convert the first for cost `1`. Suppose that visible adoption is itself evidence which the second person assesses as likelihood ratio `exp(99.9)` in favor of `H`. This is a legitimate Bayesian likelihood contribution if it reflects that person's conditional social-signal model. The second person's remaining log-odds burden falls from `100` to `0.1`, so realized marginal costs are `1,0.1`, decreasing.

This violates A5: one conversion changes another's evidence. It shows that heterogeneity plus Bayes does not imply increasing costs when there are spillovers. Negative social reaction could instead raise later costs. The sign is not supplied by Bayes.

### C2. A changing evidence technology can reorder cases

Person 1 has burden `1` and yield `1`, hence cost `1`. Person 2 has burden `3` and initial yield `1`, hence cost `3`. If a new test or argument raises person 2's diagnostic yield to `10` before the second conversion, that cost becomes `3/10`, below the first marginal. This violates channel stability in A5. Last-mile ordering is conditional on the evidence environment, not permanent personal essence.

### C3. Varying ideal/gap weights defeat the equal-weight gap corollary

Let two conversion costs be `(1,2)` but their credited gap reductions be `(1/100,1)`. Easier-first conversion has effort per gap unit `(100,2)`, sharply decreasing. If the actual planner objective is gap reduction rather than head count, converting the nominally harder second person first is more efficient. Thus R1 remains true for minimizing the cost of `m` adoptions, but R5 does not follow without G2 or another condition ensuring `c_(m)/beta_(m)` is nondecreasing.

For divisible independent contributions, sorting by cost-benefit ratio is the relevant fractional-knapsack rule. For indivisible people and a required total gap reduction, the optimization is generally a knapsack problem; naive ratio sorting need not be globally optimal. Calling every adopter equally potent would be an added measurement assumption, not Bayesian reasoning.

### C4. Same evidence, no adoption because willingness differs

Take two people with identical prior odds and identical likelihood ratios. Give one threshold odds `2` and the other threshold odds `20`. Evidence yielding posterior odds `5` makes the first adopt and the second decline. Both updated identically. Therefore willingness to act cannot be inferred from update correctness.

### C5. Same threshold and channel, different priors

With a common threshold and common evidence yield, a lower prior creates a larger burden and higher cost by (5). This is heterogeneous prior commitment, not lower mathematical responsiveness to evidence. Labeling it “non-Bayesian resistance” would be incorrect.

### C6. Diverging marginal, finite total

Choose `alpha=1/2` in R3. Then

`C_(1/2)(q)=2(1-sqrt(1-q))`,

so `C'(q)=1/sqrt(1-q)->infinity`, but `C(1-)=2`. A finite total budget can cover full population mass in the integral accounting even though the endpoint derivative diverges. Any claim of nonattainment needs nonintegrability, a power/rate constraint, indivisibility, or another separately stated mechanism.

### C7. Surface progress without adoption, or adoption without credited progress

Set `Delta_b=0` while an independent engineering component in `G_other` decreases: the gap shrinks without adoption. Conversely, let adoption rise while the chosen measurement assigns `beta=0` to those beliefs: no credited surface motion occurs. These are admissible whenever G3 is absent. They enforce the source boundary that beliefs may interact with the worked surface—or may not.

## 9. Exact verification

`check_receptivity.py` uses Python integer and `Fraction` arithmetic to check:

- all five exact threshold costs in W1;
- exact posterior log-odds equality at each positive threshold;
- every subset at all six cardinalities in W1;
- all 120 conversion schedules and every prefix;
- monotonic finite marginal costs;
- exact rational identities and inverse-budget formulas for the `alpha=2` population witness;
- exact countable mass, residual, cost, and next-cost identities for `m=1,...,12`;
- numerical values in the three main assumption-failure witnesses.

It writes `verification.json`. These executable checks support the concrete algebra and exhaustive finite witness. They are not a proof-assistant certificate, do not establish the general integrals, and do not validate any empirical assumption.

## 10. Exact theorem boundary

### Proved here

- Correct posterior-odds threshold conversion cost under an explicit likelihood-ratio/effort path.
- Finite easier-first optimality by exchange and nondecreasing marginal conversion costs.
- The impossibility of true asymptotic divergence inside a fixed finite all-finite-cost population.
- Continuum and countable constructions with true diverging marginal cost and, under specified tails, finite-budget nonattainment.
- The integrability distinction between diverging marginal density and infinite total cost.
- A conditional transfer to one explicitly defined belief-dependent component of measured gap reduction.

### Not proved here

- That receptivity has any genetic or environmental origin; that issue is bracketed.
- That actual people use the binary models, priors, likelihood assessments, thresholds, or stable channels assumed here.
- That favorable evidence can always be produced, or that conversion is deterministic ex ante.
- That people become individually less receptive over time.
- That every adoption moves a worked surface, that all adopters have equal ideal weight, or that adoption exhausts progress.
- That total gap must shrink, expand, reach zero, or track the adoption distribution.
- That the cost tail has a power-law form, a particular exponent, or any true divergence in a finite empirical population.
- That Bayesian updating, geometry, or thermodynamics alone selects the needed social coupling.

The independently valuable surviving theorem is therefore conditional and sharp: **stable heterogeneous Bayesian threshold costs plus additive targeting imply an increasing easier-first conversion margin; true divergence and nonattainment require an explicitly nonintegrable limiting tail; transfer to geometric progress requires an independently justified belief-to-gap map.**
