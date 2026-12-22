# Shannon information on Obelisk cells

Research derivations, 2026-11-16. This develops candidate constructions above
canon, using finite classical probability laws and the actual two-setpoint
geometry. The underlying information identities are established mathematics;
their assembly here is a proposed Obelisk instrument.

The continuation [Conditioning and block reduction](information-map-transforms.md)
derives the transformation laws for this map, distinguishes source and output
interaction order, and gives exact signed-information retention criteria.

The cleanest connection is to put a **signed log-likelihood function on each
cell**. Its expectation is conditional Shannon information. The geometry then
organizes which relationships must be retained together: a cut through the
cell triangle defines a reduced joint law, and the information in the discarded
cells is exactly its KL error. This makes a proposed informational boundary
quantitative and gives a way to budget its consequences through repeated
processing.

Fair noise is a particularly revealing starting point. Six individually fair
bits can contain no dependence, five bits of redundant dependence, or one bit
of irreducibly six-variable dependence. Their one-variable entropies are
identical. Obelisk's interval cells distinguish where these constraints become
visible when intermediate context is retained.

## 1 Geometry supplies the interval addresses

Fix an axiom A, an angle theta, and boundary heights
`0 <= h_1 < ... < h_n < 1`. Declare jointly observed finite-alphabet variables
`X_1,...,X_n` at those boundary addresses. Their joint law p is an input to the
construction; choosing these observations is part of the instrument design.

By [geometry 4.1–4.5](../canon/geometry.md), the cell joining endpoints i<j is

`(r,h) = (1-h_i, h_j)`.

Its setpoints have heights h_i and h_j, both arms have length `h_j-h_i`, and
the interior of that ordered interval specifies the conditioning context.
Thus the canonical cell domain is already an interval triangle. This
identification uses the existing projections rather than a fitted embedding.

Put `s_i=-ln(1-h_i)`. The logarithmic span is

`ell_ij = s_j-s_i = ln[r/(1-h)]`.

The geometric contraction `(r,D) -> (cr,cD)`, with `D=1-h` and `0<c<=1`,
translates both s endpoints by `-ln c`, preserving ell. Carrying the same
joint law to these translated addresses preserves all information values.
This is an equivariance of the representation; invariance of independently
sampled laws at different scales would be an additional empirical property.

## 2 A signed function at each cell

Use base-two logarithms in this section. For positive p, write `M=X_{i+1:j-1}`
and define the pointwise function

`w_ij(x_i,...,x_j) = log2[p(x_i,x_j|m)/(p(x_i|m)p(x_j|m))]`

`                  = log2[p(x_j|x_i,...,x_{j-1})/p(x_j|x_{i+1},...,x_{j-1})]`.

This function can have either sign. A particular configuration is supported
or suppressed relative to the law obtained by disconnecting the endpoints
given their intermediate context. Its mean is nonnegative:

`kappa_ij = E_p[w_ij] = I(X_i;X_j | X_{i+1:j-1}) >= 0`.

If `H(i:j)=H(X_i,...,X_j)` and an empty interval has entropy zero, then

`kappa_ij = H(i:j-1)+H(i+1:j)-H(i+1:j-1)-H(i:j)`.

This mixed finite difference is the direct bond to Shannon. Moving an
endpoint changes which contextual relationship is being tested. It is useful
to retain both objects: kappa measures the mean cost of removing a relationship;
w retains its configuration-dependent direction and effect.

For each fixed j, the conditional-probability ratios telescope:

`sum_{i=1}^{j-1} w_ij(x) = log2[p(x_j|x_1,...,x_{j-1})/p(x_j)]`.

Summing over j gives the exact reconstruction

`p(x) = product_i p_i(x_i) * 2**[sum_{i<j} w_ij(x)]`,

and averaging gives

`sum_{i<j} kappa_ij = sum_i H(X_i)-H(X_1,...,X_n) = TC(p)`.

TC is total correlation. The reconstruction explains why a cell with two
endpoint addresses can encode an interaction involving many variables:
**w_ij is a function of the whole interval, not merely two endpoint values.**
Storing an unrestricted function on that interval can still cost exponentially
many entries. The two-coordinate address is an organization of the dependence,
not a free compression of its contents.

These interval information values closely match the positive-scale part of
[Kvorning, Herviou and Bardarson's information lattice](https://arxiv.org/html/2105.11206v4),
§§2–2.2. Their lattice also includes on-site information relative to local
Hilbert-space dimension. The classical identities here follow directly from
probability ratios and do not require quantum dynamics. Earlier classical work
uses the same endpoint CMI conditioned on intervening variables for
[Markov order estimation](https://arxiv.org/html/1301.0148v1).

For laws with zeros, the identities hold on p's support with the usual
zero-mass conventions. Off-support likelihood reconstruction must be treated
separately; it is simplest to use the positive-law formulation for w.

## 3 Fair noise can contain a constraint of arbitrary order

Let `x_i` take values -1 and +1, and define, for m>=3,

`p_eta(x) = 2**(-m) [1 + eta * product_i x_i]`, with `-1 <= eta <= 1`.

Summing out any variable cancels the product term. Every proper subset is
therefore exactly uniform and independent, for every eta. All single-bit
entropies are one bit, and all unconditional pairwise mutual informations
vanish. Nevertheless,

`H(p_eta) = m-1 + h_2((1+eta)/2)`,

`TC(p_eta) = 1-h_2((1+eta)/2)`.

Only the outermost interval cell is nonzero:

`w_1m(x) = log2[1+eta*product_i x_i]`,

`kappa_1m = 1-h_2((1+eta)/2)`.

All other cells have zero mean and zero function on positive support. At
eta=+1 or -1, the constraint carries exactly one bit of total correlation,
regardless of m. The joint entropy is m-1 bits.

For six variables this gives three useful reference cases:

| Joint law | Each single-bit entropy | Nonzero interval information | Total correlation |
| --- | --- | --- | --- |
| Six independent fair bits | 1 bit | None | 0 bits |
| Six copies of one fair bit | 1 bit | Five adjacent cells, each 1 bit | 5 bits |
| Six fair bits with one parity constraint | 1 bit | Outermost cell, 1 bit | 1 bit |

The copy law has long-range unconditional dependence that intermediate
context screens completely. The parity law has no pairwise dependence, yet
conditioning on the intermediate variables exposes a perfect endpoint
relationship. These are different geometries of what appears locally noisy.

Changing eta to -eta leaves every subset entropy and every kappa unchanged.
It reverses the signed witness `E[product_i X_i]=eta` and changes which
configurations are permitted. Keeping only the entropy map would erase this
polarity. Near independence,

`kappa_1m = eta**2/(2 ln 2) + O(eta**4)`,

whereas the signed witness changes at first order. Entropy strength and
directional response carry different information.

This construction also defeats a probe that stops after one uninformative
context extension: the first m-2 context lengths all yield no predictive gain
for the final bit, and the last extension reveals the constraint. Probing
whole intervals or declared higher-order witnesses is necessary in this family.
If the parity witness is known, its sample mean estimates eta without learning
all 2**m probabilities. Discovering an unknown participating subset is the
harder task.

[Schneidman, Still, Berry and Bialek](https://arxiv.org/html/physics/0307072v1)
give the established maximum-entropy hierarchy for separating interaction
orders. Their XOR example has the same one-bit dependence invisible to pairs.
The interval map resolves location and span; this separate hierarchy resolves
irreducible interaction order. A distant cell does not by itself prove a
high-order interaction: dependent endpoints with independent intermediates
also occupy a distant cell.

## 4 A geometric cut has an exact information price

Choose one context start b_j per column, with `1<=b_j<=j`, and retain the
contiguous context `X_{b_j:j-1}`. Define a normalized reduced law

`q_b(x) = product_{j=1}^n p(x_j | x_{b_j:j-1})`.

When b_j=j, the factor is the marginal p(x_j). The retained cells in column
j have `b_j<=i<j`; the discarded cells have `i<b_j`. Pointwise telescoping
gives

`log2[p(x)/q_b(x)] = sum_j sum_{i<b_j} w_ij(x)`.

Consequently,

**`KL_2(p || q_b) = sum_j sum_{i<b_j} kappa_ij`.**

This is the exact expected excess log loss of the reduced joint model, in
bits per joint observation. It is also the minimum KL error among all
factorizations with these declared contexts: minimizing each conditional
cross-entropy chooses the corresponding true conditional of p.

An ell cutoff L is one concrete frontier:

`b_j = min{i<=j : s_j-s_i<=L}`,

`KL_2(p || q_L) = sum_{ell_ij>L} kappa_ij`.

Because interval lengths increase monotonically as the left endpoint moves
outward, this cutoff defines valid contiguous contexts. Arbitrarily erasing
isolated w cells need not produce a normalized law and is not covered by the
identity. The geometry of admissible cuts matters.

The function `E(L)=sum_{ell_ij>L} kappa_ij` is the exact approximation-error
curve. It is nonincreasing, with a downward jump equal to the mass of each
scale as that scale is admitted. Small geometric span is not guaranteed to
contain most of the mass; the parity example makes that failure explicit.

With known cell masses and declared additive context costs c_j(b), choose a
frontier by minimizing

`sum_j sum_{i<b_j} kappa_ij`, subject to `sum_j c_j(b_j)<=B`.

For integer costs, dynamic programming solves this finite problem. If F(j,B)
is the best error through column j, its recurrence is

`F(j,B)=min_b {F(j-1,B-c_j(b)) + sum_{i<b} kappa_ij}`.

The accompanying check compares this solution against exhaustive enumeration.
Its example cost is the number of context slots, a transparent proxy. Actual
storage, joint acquisition and inference costs require a different c_j.
For unconstrained Bernoulli conditional tables, row count grows as
`2**(j-b_j)`. Estimating the cell masses is also a separate cost.

## 5 A DMZ is a conditional separator with a measurable failure

Let L, M and R be consecutive blocks of variables, with M possibly empty.
The law that glues the overlapping descriptions LM and MR is

`q(l,m,r) = p(l,m)p(m,r)/p(m)`.

It preserves both overlapping marginals and has maximum entropy among laws
with those marginals. Direct substitution in KL gives

`KL_2(p || q) = I(L;R|M) = sum_{i in L, j in R} kappa_ij`.

The last equality follows by telescoping over i, then applying the chain
rule over j. Thus a rectangle of cells measures the failure of a proposed
separator. Zero mass means exact conditional independence; small mass means
that gluing through M has small average log-loss cost. The finite classical
gluing law and error identity need no recovery-map approximation.

Pinsker's inequality turns epsilon bits of lost information into

`TV(p,q) <= min(1, sqrt((ln 2)*epsilon/2))`.

This also bounds the change in expectation of any fixed observable valued in
[0,1]. Passing both laws through the same stochastic downstream channel cannot
increase KL. These statements concern the specified law and observation
channel; selecting a rare event or changing interventions can change the
relevant conditional law and its error budget.

For noninterval arrangements, consistent overlapping blocks can be organized
as a junction tree. [Chechetka and Guestrin](https://proceedings.neurips.cc/paper_files/paper/2007/file/0768281a05da9f27df178b5c39a51263-Paper.pdf)
develop conditional-information-based learning of thin junction trees, with
guarantees under fixed treewidth and sufficiently strong within-clique
dependence. Those structural assumptions are substantive. Arbitrary loops
cannot be priced by repeatedly summing overlapping rectangle masses.

## 6 Repeated seams and higher-order consequences

The same accounting extends to an entire sequence of stochastic processing
stages. Let H_t be the full history before stage t. The true stage emits an
ordered vector according to `p_t(x|H_t)`. For each history, approximate it by
the contiguous-context construction `q_t(x|H_t)`. Let P and Q be the resulting
path laws, with the same initial law, and let

`epsilon_t(h) = sum_discarded kappa_ij^(t,h)`.

The KL chain rule proves

**`KL_2(P_path || Q_path) = sum_t E_P[epsilon_t(H_t)]`.**

Proof: factor both path probabilities into conditional stage laws, take the
log ratio, average under P, and apply the single-stage identity at each
history. The expectation must use true histories. Measuring costs only on
histories visited by Q is not the same certificate.

Any final output generated by the same readout channel obeys

`KL_2(P_output || Q_output) <= sum_t E_P[epsilon_t(H_t)]`.

Hence the sum also controls all bounded final-observable errors through
Pinsker. This includes feedback because the kernels are conditioned on the
history. It supplies a precise interpretation of accumulated higher-order
effects: each local cut contributes to a global information-loss budget.
A static seam score alone cannot supply the conditional stage laws needed
for this result.

The check uses three feedback-dependent stages. The accumulated discarded
mass is 0.9965322538084541 bits; direct path KL is
0.9965322538084547 bits. A final-bit readout has nonzero but much smaller KL,
about 0.000612654 bits. These are toy-law calculations, not measured dynamics.

## 7 Perturbations and response at every order

To make first-, second- and higher-order responses explicit, declare a bounded
configuration function F supported on selected intervals, a positive reference
law p_0, and the finite exponential family

`p_lambda(x)=p_0(x) exp(lambda F(x)-psi(lambda))`,

`psi(lambda)=ln E_{p_0} exp(lambda F)`.

F specifies the perturbation; it may be a signed interaction function carried
by one cell or a sum of functions on several cells. Differentiating the finite
sums gives, for any observable O,

`d E_lambda[O]/d lambda = Cov_lambda(O,F)`,

`d**k E_lambda[O]/d lambda**k = cum_lambda(O,F,...,F)`.

There are k copies of F in the last joint cumulant. Thus response order is
precisely defined. If `F=sum_c f_c`, multilinearity expands the kth response
into sums of joint cumulants involving k cell functions. These include
cross-cell effects; adding their scalar entropy means would lose them.

The Shannon cost of this perturbation is

`KL_nats(p_lambda||p_0)=lambda psi'(lambda)-psi(lambda)`

` = sum_{k>=2} [(k-1)/k!] cum_k,p_0(F) lambda**k`, locally near zero.

The leading term is `lambda**2 Var_0(F)/2`. The first change in an observable
can therefore be linear while its information cost begins quadratically.
The series is a local Taylor expansion; the exact expression preceding it
holds for all finite real lambda in this finite-state construction.

For the parity example take `F=product_i X_i` under independent fair bits.
Then `psi(lambda)=ln cosh(lambda)`, `eta=tanh(lambda)`, and

`E_lambda[F]=tanh(lambda)`,

`KL_nats(p_lambda||p_0)=lambda tanh(lambda)-ln cosh(lambda)`.

The same outermost cell thus carries the m-variable constraint, its polarity,
and an exactly solvable response at every perturbation order. Interaction
order m, response order k, and the number of processing stages are distinct
indices. The geometry locates the functions involved; the probability law
and declared perturbation determine their responses.

## 8 Reflection makes logarithmic length a calibrated odds term

There is a second exact connection using the canonical meridional reflection,
`Phi(r,D)=(D,r)`, and its cylindrical-volume factor `D/r` from geometry 6.5.
Here the probability space is the off-axis, off-interface cylindrical
envelope. This is a separate candidate realization from the finite boundary
variables above; integrating the two requires a specified observation map.

Choose a probability density rho with respect to Euclidean cylindrical volume
`r dr dD dtheta`. Fold reflected pairs to

`Y=(u,v,theta)=(max(r,D),min(r,D),theta)`.

Keep a branch label B that distinguishes exterior from interior. At a fixed
folded address, the two branch densities are proportional to
`u*rho(u,v,theta)` and `v*rho(v,u,theta)`. Therefore, using natural logarithms,

**`logit P(B=exterior|Y) = ell + delta(Y)`**,

`ell=ln(u/v)`, `delta=ln[rho(u,v,theta)/rho(v,u,theta)]`.

Thus Obelisk's logarithmic span is exactly the geometric contribution to the
branch log odds for this declared reference measure. Reflection-symmetric
rho gives `p_0=logistic(ell)`.

Changing the reference measure reallocates the geometric and density terms;
it does not change the actual odds of a fixed probability law. For example,
the reflection-invariant reference `sqrt(rD) dr dD dtheta` has no geometric
odds bias of its own. Euclidean volume is a meaningful declared calibration,
not a probability law forced by canon.

For uniform cylindrical volume, direct integration gives

`P(B=exterior)=2/3`,

`H(B|Y)=4/3 - 1/(3 ln 2) = 0.8524349864 bits`,

`I(B;Y)=h_2(2/3)-H(B|Y)=0.0658608477 bits`.

To verify the integral, put `t=v/u`. Its marginal density is `2(1+t)/3` on
(0,1), and integrate `h_2(1/(1+t))` against it. The quotient supplies some
branch information, but leaves residual uncertainty. At the diagonal itself
the two preimages coincide, so a two-branch bit is not defined there; the
one-bit conditional-entropy limit is approached from off the interface.

If only Y is observed, the experiment sees the sum of the two branch weights.
Different branch laws can share this sum exactly. In particular, choose a
fixed quotient law g(y) and any two different branch probabilities p(y),q(y).
Their joint laws differ but their Y marginals are identical. The KL chain rule
identifies exactly what the fold can discard:

`KL(P_(Y,B)||Q_(Y,B)) = KL(P_Y||Q_Y)`
`                       + E_{P_Y} KL(Ber(p(Y))||Ber(q(Y)))`.

For positive mutually absolutely continuous reflected laws, define the signed
pointwise reflection contrast

`S(z)=ln[dP/d(Phi_*P)](z)`.

Then `S(Phi z)=-S(z)`, `E_P exp(-S)=1`, and
`E_P S=KL(P||Phi_*P)>=0`. These follow from change of measure and involution.
For uniform cylindrical volume, S=ln(r/D) and its mean is 1/2 nat.
The identities have the mathematical form of involution likelihood relations;
calling S thermodynamic entropy production would require additional physics.

## 9 Where uncertainty offers the most sensitivity

For a branch-resolving observation at fixed Y, consider a small unknown local
log-density contrast delta. Since `p_delta=logistic(ell+delta)`, the score is
`B-p_delta` and the Fisher information at delta=0 is

`J_delta(ell)=p_0(1-p_0)=1/[4 cosh(ell/2)**2]`.

The local KL expansion is

`KL_nats(Ber(p_delta)||Ber(p_0)) = delta**2 J_delta/2 + O(delta**3)`.

For this parameterization, an almost fair branch near the interface has the
greatest per-observation sensitivity to a local contrast. This supplies one
precise sense in which uncertainty can be the path to signal.

For a smooth global perturbation, the contrast itself may vanish at the
interface. Consider the explicit density family

`rho_lambda(r,D) proportional to exp[(lambda/2) ln(r/D)]`

relative to cylindrical volume, normalized on the full envelope. It is
integrable for `-4<lambda<2`, and gives `delta(Y)=lambda*ell`. At lambda=0,
the conditional branch Fisher information for lambda is instead

`J_lambda(ell)=ell**2/[4 cosh(ell/2)**2]`.

It vanishes both at ell=0 and as ell tends to infinity. Differentiation gives
the unique positive maximum at

`ell*tanh(ell/2)=2`,

`ell*=2.3993572805`, `r/D=exp(ell*)=11.0160938467`.

The maximum conditional Fisher information is 0.4392288399. This is an actual
geometric design result for the declared perturbation: select an intermediate
logarithmic scale balancing contrast growth against branch saturation.
It is per acquired branch observation at a fixed address. Accessibility,
address-dependent acquisition costs, and information in the quotient itself
would change the full experimental-design objective.

More generally, if `delta=lambda*f(Y)`, the conditional Fisher weight is
`f(Y)**2 p_0(1-p_0)`. The perturbation mode determines which apparently noisy
locations are useful. Fairness alone cannot rank all measurements.

## 10 What the equal arms can do in a specified channel

The interval Shannon identities apply to any ordered variables. The 45-degree
cone gives an additional Euclidean property: both projection arms have exactly
the same length in the common unit. A declared common-mode readout can exploit
this without introducing moving-particle ontology or interpreting h as time.

For a comparison cone `r=m(1-h)`, a pair of boundary heights b<a gives arm
lengths `L_r=m(a-b)` and `L_h=a-b`. They agree universally at m=1.
Declare two scalar observation channels

`U=Z+N(L_r)+e_1`, `V=-Z+N(L_h)+e_2`,

where Z is Gaussian with variance P, e_1,e_2 are independent Gaussian sensor
noise of variance sigma^2, and N is an independent common Gaussian nuisance
field indexed by length, with stationary covariance C. Then

`(U-V)/2 = Z + residual noise`,

`Var(residual) = sigma^2/2 + [C(0)-C(L_r-L_h)]/2`.

At equal arms the common nuisance cancels exactly. The Shannon mutual
information in this differential channel is

`I(Z;(U-V)/2) = (1/2) log2[1+P/Var(residual)]`.

For `C(d)=exp(-d**2)`, `a-b=0.4`, `P=1` and `sigma^2=0.04`, the values are
2.3571, 2.8362 and 1.7709 bits for slopes 0.5, 1 and 2 respectively.
These numbers follow from the specified channel, whose matched transfer and
common nuisance are essential assumptions. An alternative apparatus that
matches the two channels can obtain the same cancellation. This identifies a
specific way the Euclidean geometry could perform useful processing, with a
clear comparator and a measurable acquisition benefit.

## 11 The research direction this supports

The strongest next instrument would combine the interval functions w, their
means kappa, and admissible context frontiers. It would locate expensive
separator failures, retain signed witnesses at those locations, and choose a
reduced law within an explicit KL budget. For repeated processing, it would
track conditional discarded mass as the contexts change. Reflection adds an
independent calibration of branch asymmetry; matched arms offer a candidate
acquisition mechanism when the readout supports it.

The decisive open problem is **learning a useful frontier and its signed
witnesses without reconstructing the whole joint law**. Parity shows why
local entropy and one-step greedy probing cannot solve this generally. The
promising conditional claim is a class of domains whose dependence is sparse
in interval functions, with a measurement channel that can acquire those
functions economically. A fair test must compare the same joint observations
and costs against a generic interval or graphical model. The distinctive
Obelisk contribution would be a justified domain-to-boundary map and an
acquisition or computation advantage from its geometry.

Angle and multiple orderings could expose additional structure, but theta
has no canonical semantic label. Each angular observation chart would need
an explicit map, and overlapping charts cannot have their information masses
summed without accounting for redundancy. Higher-dimensional
[inclusion-exclusion information lattices](https://arxiv.org/html/2512.20793v2)
illustrate why loops can introduce signed overlap terms. That is a direction
for extending the instrument, rather than a property already supplied by
the single-meridian positive-cell construction.

## 12 Verification and source coverage

Run `python3 2031/check_shannon_seams.py`. The standard-library check covers
40 positive binary laws with 2–6 variables and 720 context frontiers;
pointwise likelihood reconstruction; rectangle gluing; parity and polarity;
contraction equivariance; dynamic programming versus exhaustive search;
three feedback stages; the parity perturbation response; reflection odds and
quotient invisibility; independent
quadrature for the fold entropy; Fisher sensitivity and its smooth-mode
optimum; and the equal-arm Gaussian channel. The largest numerical residual
in the frontier KL identity is 3.78e-15 bits. The proofs above establish the
finite identities; the checks exercise their implementation and examples.
Results are in [shannon-seams-results.json](shannon-seams-results.json).

The literature pass used Parallel research, the Semantic Scholar citation
trail from arXiv:2105.11206, an Emergent Mind semantic search, and targeted
primary-paper reads. The direct arXiv metadata API returned HTTP 429; HTML
paper access remained available. The review is focused, not exhaustive.
Primary passages read include the information-lattice definition and recovery
discussion in Kvorning et al.; the maximum-entropy hierarchy and XOR example
in Schneidman et al.; graphical-model definitions and conditional-information
learning guarantees in Chechetka and Guestrin; and the definition and
finite-sample discussion in Papapetrou and Kugiumtzis. Source access and
research-service corrections are recorded in
[shannon-seams-evidence.json](shannon-seams-evidence.json).
