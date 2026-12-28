# Entropy-binding portfolios: guarantees, obstructions, and variations

2026-11-17. Conditional mathematics above canon. This note formalizes the
portfolio proposal, including claims that fail without additional assumptions.
It does not establish novelty, a geometry-specific advantage, or a universal
learning algorithm. Proofs concern finite probability models unless stated
otherwise. All information quantities use base-two logarithms.

The geometrical cell remains an address, not a moving container. A source
configuration X, a distribution over addresses, and a conditional state at an
address are different objects. A binding supplies the relevant assignments;
canon does not select them. See [reference](../canon/reference.md),
[fields](../canon/fields.md), and [small folds, §§14–15](geometric-dynamics-investigation.md).

## 1. The objects a binding must specify

Fix a finite source X with law p, positive on its declared support. A target is
a stochastic kernel K(t|x). It can describe a branch, a relation to the fixed
reference A, an observable, or a future response under specified actions.
It need not be a prediction target. A deterministic reduction is Z=q(X).
An approximate target reconstruction is Q(t|z).

A binding records source/reference/context, observation access, q, target K,
reconstruction Q, loss, and resource cost. A population construction that knows
p and K is not automatically an acquisition algorithm. An implementable binding
can only use its actual observations. The cost of obtaining X or evaluating q
must be charged when that access is not given.

For a finite target family K_j, define population log-loss distortion

    L_j(q,Q_j) = sum_x p(x) KL(K_j(.|x) || Q_j(.|q(x))).       (1)

No weights between distinct targets are implicit. One can impose separate
L_j <= epsilon_j constraints, or explicitly choose a workload distribution.
Log loss is convenient because it has exact chain identities; other losses
define different optimization problems. Resource budgets and probability
distortions are not interchangeable units without declared conversion weights.

## 2. What an optimal small fold preserves

**Proposition 1 (optimal representative and sufficient boundary).** For a
fixed q, let Kbar_z = P(T in . | Z=z). Then

    L(q,Q) = I(T;X|Z) + sum_z p(z) KL(Kbar_z || Q(.|z)).      (2)

Consequently Kbar is the minimizing representative, unique on positive-mass
grains, and the minimum loss is zero exactly when K(.|x) is constant within
each positive-mass fiber of q.

**Proof.** In each fiber write log(K/Q)=log(K/Kbar)+log(Kbar/Q).
The second summand averages to KL(Kbar||Q), while the first is precisely the
conditional mutual information. Terms with zero source probability are omitted;
a reconstruction assigning zero to positive target mass incurs infinite loss.
Nonnegativity of KL proves optimality and its equality condition. This also
proves the statement at support boundaries. ∎

For a Bernoulli branch, (2) is exactly the mass-weighted small-fold identity
in §15 of the geometric investigation. No alternative entropy is needed to
express this part of the portfolio.

**Density reconstruction is a different target from sample identification.**
For fine-address masses p_i, positive reference masses v_i, and grains G, put
m_G=sum_G p_i, v_G=sum_G v_i, and ptilde_i=m_G v_i/v_G. Then

    KL(p||ptilde) = KL(p||v)-KL(p_grains||v_grains)
                 = sum_G m_G KL(p(.|G)||v(.|G)).             (2a)

This follows by inserting p_i/ptilde_i=(p_i/v_i)/(m_G/v_G).
It vanishes when the density relative to v is constant within each grain.
For p=v, even one grain reconstructs the population density exactly. It does
not identify which fine address an individual draw occupied: H(X|Z) can still
be positive. Equation (2) with T=X measures that latter, stronger task.

These two legitimate preservation objectives have an exact common accounting
when their joint reconstruction is specified. For
P(i,t)=p_i K(t|i), define Ptilde(i,t)=m_G(v_i/v_G)Kbar_G(t). Then

    KL(P||Ptilde) = KL(p||ptilde) + I(T;X|Z).                (2b)

Expand the log ratio into its address and conditional-target factors and sum.
Thus density and branch losses can be combined without an arbitrary weight
when this joint-law reconstruction is the actual objective. The reconstruction
convention v remains an input, and this is not a theorem that every portfolio
objective combines into one KL divergence.

**Corollary 1 (coarsest simultaneous exact boundary).** For finitely many
targets, define

    x ~ x' iff K_j(.|x)=K_j(.|x') for every j.                (3)

The equivalence classes are the unique coarsest deterministic reduction with
zero loss for every target, up to labels. Indeed, Proposition 1 requires every
valid fiber to lie within a class, and taking the classes attains zero loss.

This concerns the listed marginal target laws. If their JOINT law matters, it
must be included as a target. Its coupling is not determined by its marginals.
For context-dependent kernels the same result holds for each fixed context;
one context-independent exact map must respect every required context.

**Corollary 2 (no universally lossless nontrivial fold).** If q merges two
positive-probability source states, a binary target distinguishes them: take
T=1{X=x0} for one merged state x0. Then I(T;X|Z)>0. Thus preserving every
possible target requires an injective q on the source support. ∎

What changes the conclusion: restrict the target family, allow nonzero loss,
enlarge storage, or supply side information that separates the merged states.

## 3. Many entropy values do not recover oriented relationships

**Proposition 2 (even the full subset entropy profile can be blind).** For
x in {0,1}^3 and 0<a<1, define the strictly positive laws

    p_+(x) = [1+a(-1)^(x1+x2+x3)]/8,
    p_-(x) = [1-a(-1)^(x1+x2+x3)]/8.                        (4)

Every proper-subset marginal is uniform under both laws. The two full laws
have the same multiset of probabilities. Hence their Shannon and all ordinary
Rényi subset entropies coincide, including the full-set entropy and the
usual continuous parameter limits. All expressions formed solely from those
entropy values also coincide. Nevertheless,

    E_+[(-1)^(X1+X2+X3)] = a,
    E_-[(-1)^(X1+X2+X3)] = -a,
    TV(p_+,p_-) = a.                                      (5)

**Proof.** Summing over any omitted bit cancels the parity term. In the joint
law four atoms have each of the two probabilities, and flipping one bit
interchanges the laws. The parity expectations and total variation follow
by summing the eight atoms. ∎

The obstruction is invariance under relabeling, while the reference-sensitive
question distinguishes the labels. A signed parity statistic, the labeled
joint law, or an appropriate asymmetric reference can resolve it. Adding
more relabeling-invariant entropy functionals cannot. This is not an assertion
that every scalar statistic is insufficient: a specially designed scalar can
encode a finite law. It is a precise failure of this entropy profile.

This supports retaining the signed structure in
[information-map transforms](information-map-transforms.md), rather than
treating entropy means as complete representations.

## 4. A strict reason for multiple bindings, and a capacity limit

Let X=(U,V) be two independent fair bits, indexed as 00,01,10,11. The target
is either U or V. Each target has a zero-loss two-grain binding: q_U=U and
q_V=V. Their exact partitions are different and incomparable.

**Proposition 3.** No single representation Z with at most two outputs can
preserve both targets exactly, even if its encoder is stochastic. In fact,

    H(U|Z)+H(V|Z) >= H(U,V|Z)
                    = 2-I(U,V;Z) >= 2-log2|Z| >= 1.        (6)

Thus the mean of their log-loss distortions is at least 1/2 bit. Retaining U
attains this bound. The common exact boundary has four classes.

**Proof.** The first inequality is conditional entropy subadditivity. The
second bound uses I(U,V;Z)<=H(Z)<=log2|Z|. Exact preservation would make the
left side zero. ∎

If the target index C in {U,V} is known BEFORE encoding, the conditional
encoder Z=X_C preserves the selected target using one bit. This does not
preserve both bits simultaneously. C must be available to the decoder, or its
transmission cost must be included. A generic encoder given the same C can
do exactly the same thing: this is a contextual-selection advantage over
fixed context-independent bindings, not a special advantage of the cone.

The target index being unknown until AFTER irreversible compression restores
the obstruction (6). Retaining both outputs restores sufficiency but costs up
to two bits. A spatial contiguity constraint further changes what is feasible:
q_V on the listed ordering is not a two-interval partition.

## 5. Exactly when selecting a portfolio improves expected performance

Let W be a finite workload/context, observed before choosing a binding from a
finite menu B. Let r_b(w) be its expected declared loss, including any
binding-specific cost already converted to that loss scale. Define

    R_fixed = min_b E r_b(W),
    R_oracle = E min_b r_b(W),
    G = R_fixed - R_oracle >= 0.                            (7)

**Proposition 4 (portfolio gain criterion).** G>0 iff no single binding is
optimal in every positive-probability context. If an exact selector has
expected extra cost s on the same scale, its gain over the best fixed binding
is exactly G-s. For a selector with expected excess loss eta over the oracle,
the gain is G-s-eta.

**Proof.** For each b, r_b(w)-min_a r_a(w)>=0. Its expectation is zero iff it
vanishes almost surely. A finite menu attains its minimum, yielding the iff.
The cost and excess-loss statements follow by subtraction. ∎

For the two-bit example and equally likely targets, using log loss, G=1/2
bit. With optimal binary prediction and 0–1 loss, the menu {q_U,q_V} instead
has G=1/4. The numerical threshold depends on the declared loss.

If W is unobserved and a selector's choice is independent of it, randomizing
over bindings gives a convex combination of their mean risks and cannot beat
R_fixed. Informative observations of W, repeated tasks permitting learning,
or cheaper identification change this conclusion. An estimated selector
requires a bound on eta; an oracle formula does not provide one.

This theorem concerns a comparison class of fixed bindings. It gives no
strict gain over an unrestricted algorithm already allowed the same
context-dependent choice. A portfolio is one implementation of such an
algorithm, not a separate information resource.

### A constructive portfolio of contiguous Obelisk folds

Choose 0<=h_0<...<h_n<1 on one meridian. The grain of fine bins i+1,...,j
has endpoints h_i,h_j and therefore the admissible cell
(r,theta,h)=(1-h_i,theta,h_j). Its two setpoints encode the endpoints. This
assigns interval grains to fixed addresses; it does not move cells or fix a
probability law through geometry.

Suppose each grain can use one of M implementable binding types, with known
cost c_b(i,j) under ONE declared objective. The cost includes its expected
distortion and any additive resource/description charge, including announcing
the chosen type when necessary. Assume the full objective is a sum of grain
costs and that choices on separate grains have no additional compatibility
constraints. For exactly k nonempty grains define

    F(0,0)=0; F(0,j>0)=infinity,
    F(k,j)=min_(k-1<=i<j, b in B) [F(k-1,i)+c_b(i,j)].      (7a)

**Proposition 4a (finite optimal interval portfolio).** This recurrence gives
the global optimum in O(K n^2 M) operations once the costs are available.
Every feasible partition has a last grain i+1,...,j and a binding b. Its prefix
cost is at least F(k-1,i). Conversely each minimizing prefix and last grain
form a feasible partition. Induction proves both optimality and attainability.

This is a concrete solver for many small folds, not an acquisition theorem.
The cost of estimating the entries is separate. If all types permit the same
unrestricted representative and have identical costs, Proposition 1 makes
their optimal costs identical: the extra portfolio labels add no value.
If types retain different structures or have different acquisition/precision
costs, their cost curves can cross and the selector becomes useful.

Comparing a branch loss in one grain to a quantum loss in another without a
shared objective does not satisfy the hypothesis. Cross-grain relationships,
dynamic closure, global code-length constraints, or separate target budgets
can destroy additivity. Then the state must track the needed joint structure
or resource vector, or a different optimization must be used; the displayed
polynomial bound no longer follows. The unrestricted exact target partitions
in (3) also need not be contiguous; that restriction can increase the optimum.

## 6. A finite-data guarantee, under explicitly sufficient access

**Proposition 5 (validation bound).** Fix M candidate implementable pipelines
independently of a validation sample of n iid episodes. A pipeline can itself
contain a portfolio selector. Suppose every candidate's loss on every episode
is available and lies in [0,1]. If hat b minimizes validation loss, then with
probability at least 1-delta,

    R_hat_b <= min_b R_b + 2 epsilon,
    epsilon = sqrt(ln(2M/delta)/(2n)).                      (8)

**Proof.** For Y in [0,1], put f(lambda)=ln E exp(lambda(Y-EY)).
Then f(0)=f'(0)=0 and f'' is the variance of a tilted variable in [0,1], at
most 1/4. Integration gives f(lambda)<=lambda^2/8. Independence, exponential
Markov, and minimization in lambda give
P(|hat R_b-R_b|>epsilon)<=2 exp(-2n epsilon^2). A union bound gives simultaneous
deviations. On that event R_hat_b<=hat R_hat_b+epsilon<=hat R_b*+epsilon
<=R_b*+2epsilon. ∎

If the menu contains a selector with excess eta and overhead s relative to
the context oracle, selecting among these pipelines has risk at most
R_oracle+eta+s+2epsilon, assuming these quantities use the same bounded-loss
scale. Thus G>eta+s+2epsilon is a sufficient strict-gain condition.

This is not directly a bound for unbounded log loss. A probability floor,
bounded alternative loss, or a suitable tail assumption is needed, changing
the benchmark or the concentration argument. Nor does an acquired record
necessarily reveal what an unperformed query would have returned. The
full-information hypothesis must be supplied by the experiment, a justified
simulator, or an observation design; otherwise exploration and different
bounds are required. Distribution shift and validation-driven invention of
new candidates invalidate this proof as stated.

## 7. Adaptation is sometimes necessary, but greedy information gain can fail

For a known finite persistent-state model, let b be a posterior on X. Query
q has a finite outcome alphabet, known response K_q(y|x), cost c_q>=0, and
does not disturb X. Conditional on X and the chosen query, its response has
this kernel regardless of previous responses; persistent noise must instead
be included in X or another sufficient state. Let D be a finite menu of
terminal decisions with loss ell(x,d), and let the query menu be finite too.
At most n queries remain. Define b_qy by Bayes' rule for positive-probability
outcomes. Then

    V_0(b) = min_d sum_x b(x) ell(x,d),
    V_n(b) = min{ V_0(b),
                  min_q [c_q + sum_y P_b(y|q)V_(n-1)(b_qy)] }. (9)

**Proposition 6.** Equation (9) attains the minimum expected terminal loss plus
query cost among all policies with at most n queries.

**Proof.** A policy either stops or chooses a first query. Conditional on its
answer, the problem has posterior b_qy and at most n-1 queries. Induction gives
a lower bound on every continuation; choosing a minimizing first action and
the minimizing continuations attains it. Finite menus attain the minima. ∎

This is a constructive existence result, not a polynomial-time claim. Known
query kernels, persistence, and a specified prior/loss are assumptions. A
latent model index can be included in X, but the candidate model family and
response kernels still have to be supplied or learned. Disturbing classical
queries require action-dependent state transitions; quantum measurements
require instruments and conditional density states, not this fixed-X update.

**Counterexample to one-step greed.** With independent fair U,V and target
T=U XOR V, either query alone has I(T;U)=I(T;V)=0. Together they give one bit.
Under 0–1 loss, stopping costs 1/2; one query cannot improve it; both queries
cost 2c and eliminate error. If 0<c<1/4, the optimal policy takes both, while
a policy requiring positive immediate target-information gain stops. At
c>=1/4, stopping is optimal or tied. Longer lookahead or a joint-query action
changes the failure. This also defeats a general diminishing-returns premise:
I(T;V|U)=1>I(T;V)=0. Such a premise needs additional structural assumptions.

## 8. When detecting insufficiency is impossible

Let theta0,theta1 be two possible models. For a fixed allowed acquisition
policy pi, let P0^pi,P1^pi be the transcript laws and let F0,F1 be target
distributions. Put d=TV(F0,F1), a=TV(P0^pi,P1^pi). A target estimator hat F
may use the full transcript and independent randomness.

**Proposition 7 (observable-boundary obstruction).**

    max_i E_i TV(hat F,F_i) >= d(1-a)/2.                  (10)

**Proof.** Include shared independent estimator randomness in the transcript;
it does not change total variation. Relative to a common dominating measure,
let m=min(dP0,dP1). Its mass is 1-a. The sum of the two risks is at least
the integral against m of TV(hat F,F0)+TV(hat F,F1), at least d(1-a) by the
triangle inequality. The larger risk is at least half the sum. ∎

If every allowed policy has identical transcript laws in the two models,
no acquisition strategy reduces this lower bound below d/2. A detector of a
model-dependent property has equal output distributions in these models too;
it cannot reliably declare that a binding is sufficient in one and insufficient
in the other.

Example: a persistent X=(c,m) is read only through c. Its target after
`release` is c XOR m. The states (0,0),(0,1) have identical current readings
but opposite targets. Repeated nondisturbing reads of c do not help. Reading
m, or executing `release` and observing the response when that experiment is
permitted, separates them. A forecast-before-release task cannot use the
future response as a free current observation.

**Positive certificate under additional assumptions.** Suppose a model class
Theta and confidence sets C_t satisfy

    P_theta(theta in C_t for every t) >= 1-delta.           (11)

If at a possibly data-dependent stopping time tau the target image
{F_theta: theta in C_tau} is nonempty and has TV diameter at most epsilon,
choosing any member satisfies

    P_theta(tau is finite and TV(hat F,F_theta)>epsilon) <= delta.

This follows immediately on the simultaneous coverage event. There is no
promise that stopping occurs, nor a conditional-on-stopping coverage guarantee
when stopping is rare. Fixed-time coverage alone is not sufficient at an
arbitrary stopping time.

For a finite known noiseless deterministic candidate model, target identification
is possible iff every target-discordant pair is separated by an allowed query.
Necessity is indistinguishability; sufficiency follows by asking a finite list
of pair-separating queries. This is the basis of the decision-tree result in
[adaptive acquisition](adaptive-acquisition.md). Unknown alternatives outside
Theta are not ruled out by its certificate.

## 9. Composition: exact loss accounting and a failure of joint closure

**Proposition 8 (nested reduction accounting).** For a single joint law and
Markov chain T -> X=Z_0 -> Z_1 -> ... -> Z_k,

    I(T;X|Z_k) = sum_(j=1)^k I(T;Z_(j-1)|Z_j).             (12)

**Proof.** Each term on the right is H(T|Z_j)-H(T|Z_(j-1)), by the Markov
property. The sum telescopes to H(T|Z_k)-H(T|X), the left side. ∎

Stochastic reductions are allowed. The identity also holds conditional on a
fixed common context if the conditional Markov assumptions hold. If a later
step acquires new data, the displayed chain no longer describes the process;
the acquisition transcript must be incorporated. Losses for different targets,
references, or incompatible contexts cannot simply be summed using (12).

For sequential probability models, a separate exact identity is

    KL(P(Y_1:n)||Q(Y_1:n))
      = sum_t E_P KL(P(Y_t|Y_<t)||Q(Y_t|Y_<t)).             (13)

**Proof.** Factor both path probabilities into conditional probabilities,
take their log ratio, and average under P. Assume P is absolutely continuous
with respect to Q, or allow infinite values. ∎

Identical one-time marginals do not ensure a small path loss: two fair bits
that always agree and two independent fair bits have identical marginals,
but their path KL in the correlated-to-independent direction is one bit.

**Counterexample (combining autonomous summaries need not preserve closure).**
Take X=(U,V,H) in {0,1}^3 and the transition

    draw W fair independently; X'=(W, W XOR H, H).          (14)

U alone has a closed fair next-state law; V alone also does. Their combined
summary (U,V) is not closed: states with the same U,V but different H have
respectively correlated and anticorrelated next pairs. Thus the common
refinement of two closed partitions need not be closed. Their marginal laws
leave an unspecified joint coupling.

Adding H restores closure. More generally, in a known finite controlled model,
start from the desired target partition and repeatedly split blocks whose
states give different probabilities into a current block under some action.
Every exact closed refinement must respect each split, so termination gives
the coarsest target-preserving closed partition. See
[predictive state](predictive-state.md). This is stronger than the static
equivalence (3). Changing the allowed action set can change this partition.

**An approximate alternative to enlarging the state.** Suppose a finite
controlled model has transitions P_u(x,x'), a summary q, and a proposed
summary transition law Pbar_u satisfying uniformly over x,u

    TV(q_*P_u(.|x), Pbar_u(.|q(x))) <= epsilon <= 1.         (14a)

For any shared policy using only summary history, and matching initial
summary laws, the true and reduced summary-path laws through n transitions
differ in TV by at most 1-(1-epsilon)^n <= n epsilon.

**Proof.** Given a true summary history, the next-summary law is a mixture
of q_*P_u(.|x) over compatible hidden states, so (14a) and convexity bound its
distance from Pbar_u by epsilon. While the two histories agree, couple the
policy randomness to choose the same action, and maximally couple the next
summaries. Their conditional chance of remaining equal is at least
1-epsilon. Induction bounds the probability of any mismatch by
1-(1-epsilon)^n; the coupling inequality gives the TV bound. ∎

Any target that is a function of the retained summary path inherits this
bound by data processing. Targets depending on omitted state need their own
error term. A bound averaged over a training distribution cannot replace the
uniform hypothesis for arbitrary initial states and policies.

For (14), use independent fair next pairs as the approximate joint summary
law. The one-step error is exactly 1/2 for either hidden H. Starting at fixed
H, the n true pairs all have that parity. The approximate path has this
property with probability 2^(-n), and is uniform on all pair sequences.
Their TV is exactly 1-2^(-n), attaining the bound. Thus accepting approximate
closure is possible, but repeated use can consume the entire error budget.

## 10. Quantum folds require a different retained structure

For declared conditional density matrices tau_i with weights w_i, let
m_G=sum_(i in G)w_i and taubar_G=sum_(i in G)w_i tau_i/m_G. The exact loss is

    C_Q(G) = sum_(i in G) w_i D(tau_i||taubar_G)
           = m_G S(taubar_G)-sum_(i in G)w_i S(tau_i).       (15)

For any candidate density matrix sigma,

    sum_i w_i D(tau_i||sigma)
      = C_Q(G)+m_G D(taubar_G||sigma).                     (16)

**Proof.** Expand D(rho||sigma)=Tr rho(log2 rho-log2 sigma), use linearity of
trace and sum_i w_i tau_i=m_G taubar_G. The mean's support contains the
supports of every positive-weight component. Nonnegativity of quantum relative
entropy gives optimality; incompatible sigma supports give infinite cost. ∎

This uses normalized conditional states and separate mass weights. It does
not use the entropy of the mass-scaled cell encoding as a branch distortion.

**Strict separation from population-only folding.** Define

    |psi_+> = sqrt(.8)|0> + sqrt(.2)|1>,
    |psi_-> = sqrt(.8)|0> - sqrt(.2)|1>.                   (17)

These states have the same populations (.8,.2) and entropy zero. In the
assigned cell-to-Bloch chart they have r=1,D=.6 and angles 0,pi. For equal
weights, the merged state is diag(.8,.2). Classical branch-fold loss is zero,
while C_Q=h2(.8) approximately .721928 bits. Z-basis measurement cannot
distinguish the states; X-basis '+' probabilities are .9 and .1, giving equal-
prior error .1 for the corresponding one-copy decision, versus .5 using only Z.

The example proves an operational distinction in the declared quantum model.
It requires phase-sensitive measurements in its allowed operation set. If
all states are diagonal in one common basis, quantum relative entropy reduces
exactly to classical KL and this extra distinction disappears. If only diagonal
observables are permitted and no later operation converts coherence into
populations, dephasing is operationally lossless for that restricted task.
Assigning a phase to classical probabilities is an encoding choice; it does
not recover an independently unknown source phase.

## 11. Average density weighting cannot protect arbitrary rare targets

For any nonnegative local loss e(X) and event E of probability alpha>0,

    E[e(X)|E] <= E[e(X)]/alpha.                            (18)

This is sharp: choose loss supported on E. Therefore an average error
epsilon only guarantees conditional error epsilon/alpha. Without a positive
lower bound on alpha there is no uniform implication.

For a Bernoulli(epsilon) target compressed to a constant, optimal 0–1 prediction
has average error epsilon but error one conditional on the rare event. Its
optimal log-loss distortion h2(epsilon) tends to zero too, despite losing the
rare distinction completely. Thus fine grains chosen by average density-weighted
loss need not protect all scientifically important exceptions.

What changes this: impose separate conditional-error constraints, choose an
explicit importance-weighted workload, or optimize a worst-case criterion over
a stated model/event family. Such changes may require more grains or data.
Protecting every positive-probability event against every binary target returns
to the injectivity obstruction of Corollary 2.

## 12. Coordinates alone do not improve an information limit

**Proposition 9 (reparameterization invariance).** Suppose phi is an invertible
change of representation, observation kernels and target laws are transported
through phi, and policies, precision, and their costs correspond bijectively.
Then the attainable risk-cost region is identical in the two representations.

**Proof.** Conjugate each observation and decision rule by phi and its inverse.
The resulting transcript and decision distributions are identical under the
corresponding source laws, with the same costs. This gives both inclusions of
the attainable regions. ∎

An injective cell chart therefore does not by itself establish an improved
statistical limit. A noninjective fold can discard distinctions as above.
Geometry can still matter through a restrictive model class, locality,
permitted cuts, regularity, numerical conditioning, or computation/precision
costs. Then the transported feasible policies or costs are not identical;
the particular difference must be specified and analyzed. This proposition
does not rule out a useful geometric algorithm or computational advantage.

## 13. The surviving proposition and the research work it leaves

The unconditional claim "a portfolio improves Obelisk" is false. A defensible
conditional claim is:

> For a specified task/model family with incompatible economical sufficient
> reductions, informative and affordable context acquisition, and valid
> composition/error accounting, a context-dependent portfolio can strictly
> reduce expected loss plus cost relative to every fixed binding in its menu.
> Its strict-gain condition is G > selection overhead + selection excess loss;
> an independently validated finite menu admits the additional bound (8).

This statement follows from Propositions 1–5. The other propositions delimit
what it does not buy: simultaneous storage for free, recovery of erased
orientation from entropy values, detection of unobservable failure, joint
closure from marginal closure, or a geometry-specific advantage from a chart.

To make the 2031 mechanism concrete, a proposed construction must specify a
model family, permitted observations/interventions, target family, candidate
reductions, and cost model. Then establish which targets are identifiable,
derive or bound the selection excess and overhead, and prove the relevant
static/dynamic composition conditions. Learning these ingredients incrementally
from a minimum viable boundary is a further problem; it is not solved merely
by writing an entropy objective or the model-known Bellman recurrence.

The elementary KL, bottleneck, decision-tree, and concentration arguments here
are not claimed as new general information theory. Relevant primary prior work
already inspected in the preceding review includes the
[information bottleneck](https://arxiv.org/html/physics/0004057v1), especially
its fixed-joint-law assumptions, and
[information-lattice constructions](https://arxiv.org/html/2512.20793v2).
The purpose of this note is to give Obelisk an explicit theorem/counterexample
contract, not to certify originality relative to that literature.

## Verification

[check_entropy_binding_portfolio.py](check_entropy_binding_portfolio.py) checks
finite witnesses with exact rational probabilities and exhaustive partition
and decision-tree comparisons where feasible; logarithms use floating point.
It checks entropy-profile blindness, incompatible reductions and contextual
gain, sufficient-kernel classes, optimal interval portfolios, telescoping loss, joint closure failure,
non-greedy acquisition, indistinguishability, a phase-sensitive witness, and
rare-event concentration. It does not numerically prove the general theorems,
validate a learned selector, or establish transfer to an unknown model class.
