# A field-derived readout and its controlled predictive state

2026-11-16. Conditional research outside canon. No novelty claim.

## Result

A specified reaction–transport model yields an observation law without
postulating a hidden-state-to-association matrix. A scalar association contrast
fails after a mode-selective intervention. Two counts do form an exact
controlled reduction under a stated intervention menu: 16 microscopic interior
states reduce to 9 count states. For an observer with noisy data, the reusable
predictive state is a posterior over those 9 states, not merely two means.

Four masks identify the counts at the population level while cancelling a
stable singleton background. With calibrated background and transport, a
finite-hypothesis likelihood bound gives 1,176 acquisition windows for at most
5% initial classification error in the specified numerical instance. This is
a sufficient budget, not an optimum. Exact controlled closure then prevents
that initial error from growing with forecast horizon in the joint future-law
comparison. Posterior filtering avoids committing to a hard classification.

The positive result has a precise boundary: microscopic site-selective control,
unrecorded rate differences, or retained exterior packets can destroy this
reduction. Explicit counterexamples below show all three issues. A second
derivation removes the drain assumption: retaining the two exterior pending
counts restores an exact controlled state for the asynchronous tick model.
A 2,080-state truncation has a uniform overflow bound below `3.7×10⁻⁸` per tick
at κ=1. Its observation and transition must be updated jointly.

## 1. What can and cannot be derived from the present foundations

[Fields §§1.1, 1.5–1.6 and 2.5](../canon/fields.md) supply neither an evolution
equation nor coupling, traces, transmission or detector dynamics. Thus there is
no unique canonical observation law to derive. Experiment 01 declares a burst
law and footprints; Experiment 02 retains that law while testing closure under
different modal relaxation rates. The previous
[geometric-dynamics investigation](geometric-dynamics-investigation.md) directly
declared a pair-source distribution depending on hidden state.

Here the additional assumptions are moved earlier in the causal chain: specify
interior reaction sites, catalytic offspring, exterior transport, detection
and control. Then compute the entire observation law from those rules. This
closes the mathematical derivation **within that candidate mechanism**. It
does not independently establish that either canonical field obeys it.

The implementation is [field_transport_closure.py](../lab/field_transport_closure.py).
It leaves the existing experiments and canon unchanged. Spatial sites remain
fixed. The binary variables below represent interior activity; they are not a
claim that canonical cells move or contain objects.

## 2. A complete microscopic mechanism

### 2.1 Interior field and control

There are two classes of interior catalytic sites, two sites per class:

`x=(x_11,x_12,x_21,x_22) ∈ {0,1}⁴`,
`n_k=x_k1+x_k2`, so `n=(n_1,n_2)∈{0,1,2}²`.

The two sites in a class feed the same boundary port. Their detailed occupancy
is hidden; their expressed configuration is held at a common reference during
readout. Distinct microscopic preparations can therefore share configuration.
This note studies the read and subsequent control; it does not derive the
earlier configuration-returning write protocol from these reactions.

An intervention u supplies probabilities `(α_k(u),β_k(u))`: independently for
each site, an inactive site activates with probability α_k and an active site
deactivates with probability β_k. These are discrete reaction pulses, not an
assertion that arbitrary α,β arise from sampling one homogeneous continuous-time
generator. Optional exchanges of the two sites in a class preserve the count.
Controls may depend on previously observed outcomes. All sites within a class
use the same parameters. This last restriction is essential.

### 2.2 Interior-to-exterior reaction

During an acquisition window the interior is held fixed. Each active catalytic
site independently emits at rate κ/τ for duration τ. Its reaction is

`I*_k → I*_k + 2 E_k`.

Here `E_k` starts at exterior transport port k, adjacent to its boundary
coupling location. The catalyst is unchanged; this is an explicitly supplied
two-field coupling and a non-depleting readout. It requires a source of excitation
energy, for which no work-efficiency claim is made. Hence the number of source
episodes in class k is Poisson with mean `κ n_k`.

Only this reaction creates paired exterior opportunities. Distinct catalysts,
episodes and packet motions are independent conditional on x. Two offspring
from the same episode are independent in their subsequent motion but share
their emission event. Replacing the stoichiometry by one offspring will give
the null result in §3. The use of reaction propensities is a standard stochastic
kinetics construction; the particular reactions and spatial rules here are
new model assumptions, not consequences of that framework.
[Primary background: Gillespie](https://pubs.acs.org/doi/abs/10.1021/j100540a008).

### 2.3 Exterior transport and detection

For each packet, at its current port i:

- With probability 2/3 it exits to detector bin i.
- With probability 1/3 it crosses to the other exterior port.
- After two transport ticks any surviving packet is killed, without a detector hit.

This is a finite graph transport law with absorption. It can be embedded at
fixed locations near Γ, but no slope, equal-arm identity or special cone metric
is used. The same graph on another interface gives the same calculation.

Write the transient and absorption matrices as

`T=[[0,1/3],[1/3,0]]`, `B=diag(2/3,2/3)`.

The one-packet first-arrival kernel before the deadline is derived by summing
the possible paths:

`P=B+TB=[[2/3,2/9],[2/9,2/3]]`.

Each row sums to 8/9; the missing 1/9 is killed. For L ticks the general kernel
is `P_L=Σ_{j=0}^{L−1}T^j B`, with survival probability `3^(−L)`.
No arbitrary footprint normalization is applied.

A detector mask `g=(g_1,g_2)∈[0,1]²` retains each arriving packet independently
with probability g_i in bin i. This thinning occurs **per packet**, including
when both offspring hit the same bin. The retained record is only whether the
whole window was empty. Independent singleton background arrivals in the two
bins have Poisson means `b=(b_1,b_2)` per window.

Windows begin with no exterior packets. The mask stays fixed while emission
and transport finish; windows end drained. If a transport tick lasts Δ, a safe
per-window allocation is `τ+2Δ`. Holding the interior, gating the source and
clearing survivors are operational capabilities assumed here and must be
charged. Without this protocol the count summary can fail (§7).

## 3. Derivation of the observation operator

Let `a_k(g)=P_k·g`. One emitted packet is undetected with probability `1−a_k`.
One pair is wholly undetected with probability `(1−a_k)²`. For a Poisson number
M of pairs with mean `κ n_k`, its generating function gives

`E[(1−a_k)^(2M)]=exp(κ n_k[(1−a_k)²−1])`.

Multiplying independent classes and backgrounds therefore yields exactly

`p_0(n,g)=exp(v_n(g))`,
`v_n(g)=−b·g−κΣ_k n_k[2(P_k·g)−(P_k·g)²]`.       (1)

Thus the detector's Bernoulli likelihood follows from reaction counts and
first-arrival paths. It was not assigned by choosing a desired association.
In quadratic notation its matrix is

`K(n)=κ Pᵀ diag(n) P`.

Unlike Experiment 01's independent-per-bin burst law, this model allows two
packets in one bin and has exactly two offspring. Diagonal quadratic terms
therefore exist and there are no cubic or higher terms in the log-empty law.
These are different mechanisms, not interchangeable implementations.

**Single-offspring null.** Replacing `2E_k` by `E_k` gives
`v_n(g)=−b·g−κΣ_k n_k(P_k·g)`, which is linear. Every quadratic balanced
contrast vanishes. Coupling or transport alone does not produce the relational
signal; the shared reaction episode supplies it in this model.

## 4. Four masks acquire the controlled count state

Choose `0<h≤1/2` and use

`g_A=(h,0)`, `g_B=(0,h)`, `g_C=(h,h)`, `g_D=(2h,0)`.

For their population log-empty probabilities define

`C=v_C−v_A−v_B`, `D=v_D−2v_A`.

Equation (1) gives, with no small-h approximation,

`C=κh² (8/27)(n_1+n_2)`,
`D=κh² [(8/9)n_1+(8/81)n_2]`.                    (2)

The stable singleton background and linear emission terms cancel. Let
`c=C/(κh²)` and `d=D/(κh²)`. Inverting these two equations gives

`n_1=27(3d−c)/64`, `n_2=81(3c−d)/64`.           (3)

Thus C alone merges the two classes; adding D distinguishes them. All nine
count states have distinct population contrast vectors. Under the full probe
menu no two of these states can be merged while preserving all readout laws
at a fixed calibrated background. This is minimality among deterministic
partitions of this finite state space, not a universal memory lower bound.

Unknown source rate, unknown thinning, or changing transport alter the inverse.
Background cancellation requires the same b across the four settings. An
arbitrary setting-dependent background can mimic changes in C and D.

### 4.1 A finite certificate with calibration

Suppose b, κ and P are calibrated. For each candidate n compute its four
Bernoulli empty probabilities `p_nj`. Use m independent windows per setting
and classify by maximum likelihood over the nine count states. Empty counts
per setting retain the likelihood of the individual binary readings.

For a true state s and alternative t, Markov's inequality on the square root
of the likelihood ratio gives

`Pr_s(L_t≥L_s) ≤ A_st^m`,
`A_st=∏_{j=1}⁴[√(p_sj p_tj)+√((1−p_sj)(1−p_tj))]`.

**Proof.** On `L_t/L_s≥1`, its square root is at least one. Its expectation
under s is the affinity of the two data laws. Independence factors that
affinity over masks and windows. The same statement holds on supports with
zero probabilities by the usual likelihood convention. A union bound over
the eight alternatives proves the claim below. ∎

Let `A_*=max_{s≠t}A_st<1`. Uniform classification error is at most
`8 A_*^m`, so `m≥log(8/δ)/(−log A_*)` suffices.

For `κ=1`, `h=1/2`, `b=(0.1,0.2)`:

- The closest pair under this bound is `(1,2)` versus `(2,1)`.
- `A_*≈0.98287563367`.
- `m=294` gives a bound about `0.0498505`: **1,176 total windows**.
- Total scheduled acquisition time is at most `1,176(τ+2Δ)`, plus switching
  overhead, under the stipulated hold and drain capability.

The numerical evaluation uses floating-point arithmetic, with a margin below
0.05; the probability inequality itself is analytic. This budget presumes
known nuisance parameters. It is not a theorem about the uncalibrated source.

### 4.2 Stable but unknown background

For comparison, an elementary certificate can use (3) without knowing b.
Assume `p_*≤min_j p_0(n,g_j)` is independently certified. With m windows per
setting, all four empirical probabilities are within η with probability at
least `1−8exp(−2mη²)`. Clip them to `[p_*/2,1]` and take logarithms. For
`η≤p_*/2`, each log error is at most `2η/p_*`. Equations (2)–(3) imply

`max_k |n_hat_k−n_k| ≤ (243/8) η/(p_*κh²)`.

Choosing `η=min(p_*/2,2p_*κh²/243)` makes this at most 1/4, so nearest-integer
decoding recovers n. Take `m≥log(8/δ)/(2η²)`.

This bound is very loose. For `κ=1,h=1/2`, `b_i≤0.2`, `n_i≤2`, the four-mask
minimum is `p_*≈0.0515382`; the bound gives about **903 million windows**.
That is an upper bound from this proof, not a required cost or an impossibility
result. It shows why the 1,176-window calibrated certificate must not be
advertised as background-free. Efficient inference with uncertain calibration
remains a substantive acquisition question.

## 5. Does the state survive further interventions?

### 5.1 A sharp failure for one contrast

Compare `n=(1,0)` with `n'=(0,1)`. They have the same C. Their current
empty/nonempty law is also identical for every equal-bin mask `(h,h)`, since
both transport rows have the same sum.

Now deactivate each active class-1 site with probability 1/2, leave class 2
unchanged, and read using `g=(1/2,1/2)`, κ=1 and no background. Put
`r=exp(−56/81)`. The next empty probabilities are

`p_0((1,0) after control)=(1+r)/2`,
`p_0((0,1) after control)=r`.

Their total-variation distance is `(1−r)/2≈0.2495523`. Any predictor depending
only on the shared scalar C has worst-state TV error at least half of that,
about **0.1247762**, for this one-step task. This is an exact counterexample,
not an out-of-distribution fitting artifact. Raw readings from the unequal-bin
masks can contain more information than C; the failure concerns retaining C
alone, not every possible use of the raw transcript.

### 5.2 The two counts are an exact controlled quotient

Given n and action u, in class k let

`S_k∼Binomial(n_k,1−β_k(u))`,
`B_k∼Binomial(2−n_k,α_k(u))`,
`n'_k=S_k+B_k`,                                  (4)

with the stated independent reactions. This distribution depends on x only
through n. Exchanges within a class leave it unchanged. Equation (1) likewise
depends only on n. Hence for any two microscopic states with the same counts,
the probabilities of entering every count class and of each allowed reading
agree, for **every allowed action**.

**Theorem.** Under the held, drained read protocol and class-homogeneous
interventions, n is sufficient for the joint law of all future count targets
and detector records under any policy based on past records and known actions.

**Proof.** Equation (4) defines the reduced controlled transition kernel.
Equation (1) defines its observation kernel. Their one-step conditional laws
agree for every representative x of a count class. Induct on steps. Under an
adaptive policy identical past records select identical controls and probes,
so the same induction applies. Extension to all finite horizons follows.
No independence or exchangeability of the initial microscopic preparation is
needed once its count law is retained. ∎

This is controlled lumpability/bisimulation, with both transition and
observation conditions verified for the actual mechanism. The general
controlled reduction framework is established mathematics.
[Primary reference: Givan–Dean–Greig](https://www.sciencedirect.com/science/article/pii/S0004370202003764).

For more than two sites per class the same proof gives counts from 0 to N_k,
reducing `2^(N_1+N_2)` microscopic states to `(N_1+1)(N_2+1)` count states.
The readout remains (1), but the nine-hypothesis budget above does not transfer
unchanged: affinity, saturation and number of alternatives must be recomputed.

## 6. The observer's predictive state is a belief, not two averages

Noisy acquisition need not identify n exactly. With known calibration, retain
`π_t(n)=Pr(n_t=n | retained readings and actions)`.
For control u and the next mask g, compute

`π_t^−(m)=Σ_n π_t(n) Q_u(n,m)`,
`π_{t+1}(m) ∝ π_t^−(m) p_0(m,g)^e [1−p_0(m,g)]^(1−e)`,

where e=1 means empty. This posterior over nine states is a sufficient
predictive statistic for the permitted controlled observation process. It has
eight free probabilities, even though the physical quotient has two count
coordinates. Reading “two-dimensional state” as “two numbers of uncertainty”
would lose information.

**Mean-only counterexample.** A known state `(1,0)` and a half-and-half mixture
of `(0,0)` and `(2,0)` have the same count means. At the equal-bin mask above
their empty probabilities are r and `(1+r²)/2`. The difference is
`(1−r)²/2≈0.1245527`. A plug-in mean predicts the wrong mixture law even with
no intervention. Full posterior sufficiency is stronger than mean closure.

If b or reaction parameters are unknown, the posterior must also account for
them, or a justified elimination/calibration procedure must replace it. A
marginal posterior over n alone generally cannot update the raw likelihood
correctly when n and an unknown background are correlated.

Alternatively, certified initial count decoding with error δ followed by the
exact quotient gives joint future-law TV error at most δ at **every finite
horizon**. Couple true and decoded counts initially; on the event they agree,
use the same controlled transition and observation randomness forever. This
is a joint-law guarantee, not a uniform bound on conditional errors after
arbitrarily rare future records. If the quotient itself has a uniform per-step
defect ε, the bound becomes `min(1,δ+Tε)` as in
[predictive-state.md](predictive-state.md).

## 7. Where this reduction fails, and a robustness bound

**Site-selective action.** The microscopic states `(1,0,0,0)` and `(0,1,0,0)`
both have counts `(1,0)`. Erasing only the first site sends their counts to
`(0,0)` and `(1,0)`. Thus adding that action destroys count lumpability.
Resolving site identity, restricting the action menu, or proving those sites
remain behaviorally equivalent is necessary. The grouping is relative to the
future controls, not an intrinsic geometry-only partition.

**Unknown response parameters.** Two count-identical states with different
retained deactivation rates respond differently. Treating those rates as known
when they encode hidden history repeats the missing-coupling problem in the
earlier loop example. The complete predictive state must include the parameter
or a joint posterior over it.

**Exterior state not drained.** With zero active interior sites and zero
background, an empty exterior gives no clicks. One already present packet at
port 1 with two ticks of lifetime remaining has probability `(8/9)(1/2)=4/9`
of producing a click under the same
two-tick read. Interior counts are identical but future laws differ. Therefore
the exact quotient is a result at the protocol's drained decision times. An
asynchronous model must include exterior transport state or its conditional
law; the present calculation does not prove it can be discarded.

**Imperfect holding.** If interior state-changing reactions have total hazard
bounded by R during a read block of duration t, their probability is at most
`1−exp(−Rt)≤Rt`. This adds a coupling error to the frozen-source calculation.
More windows can improve sampling while increasing this drift error. The
certificate needs a real hold/deadline budget, not just enough repeated trials.

**Small symmetry violations.** Suppose each site's activation/deactivation
probability differs from its nominal class value by at most ε_a. Couple each
Bernoulli reaction using the same uniform random number. The probability any
of the four outcomes differs is at most `4ε_a`. Suppose also that each actual
one-packet route law, including loss, is within TV ε_p of its class route law,
with the same emission rate and background and independent packets. Couple
each pair: its mismatch probability is at most `2ε_p`. Since at most four
sites emit with mean κ each, Poisson coupling bounds one window's observation
error by `1−exp(−8κ ε_p)≤8κ ε_p`.

Consequently, for T rounds consisting of one intervention and one drained
window, an ideal count model started with error δ has joint-law error at most

`min(1, δ+T(4ε_a+8κ ε_p))`.                      (5)

The actual initial microscopic allocation within a count class can be arbitrary.
The uniform one-step couplings do not require it to be exchangeable. Equation
(5) charges every read window; a many-window action is not one such round.
Emission-rate changes, background drift, packet interactions and imperfect
draining need their own bounds and are not covered by these two parameters.

## 8. Removing the drain assumption: the asynchronous field instrument

The following extension keeps packets in flight and permits an intervention
every tick. It is still a discrete reaction–transport model, not a continuum
PDE derivation. Specify the within-tick ordering:

1. At the beginning, interior counts are n and exterior pending counts are
   `e=(e_1,e_2)`. All pending packets have already survived one transport tick.
2. Each active interior site emits Poisson(κ) pairs during this tick. Old
   pending packets take their second transport step, and new packets take
   their first. Detection uses one mask for the tick.
3. Old packets that fail to absorb expire. New packets that cross become the
   next pending population. The class-homogeneous reaction pulse u updates
   interior activity at tick end, independently of emissions given the old n.

Thus interior activity can change between every pair of readings, and the
exterior is never artificially cleared. The tick-end decision state is
`s=(n_1,n_2,e_1,e_2)`. The exterior counts are unbounded; the fixed two-tick
lifetime means no further packet-age coordinate is needed. Longer lifetimes
would require additional age classes.

Let `z=(z_1,z_2)` be generating-function variables. Define the **joint**
empty-reading/next-exterior-count generating function

`H_0(z | n,e,g) = E[1_{empty} z_1^(e'_1) z_2^(e'_2) | n,e,g]`.

An old pending packet at port k contributes `1−(2/3)g_k`: it either absorbs
without detection or expires. A new packet from k contributes
`(2/3)(1−g_k)+(1/3)z_{3−k}`: absorption must be undetected, while crossing
creates a packet at the other port. A pair squares this factor. Poisson
generating functions therefore give the exact instrument

`H_0(z)=exp(−b·g) ∏_k[1−(2/3)g_k]^(e_k)`
`       × exp{κΣ_k n_k[((2/3)(1−g_k)+(1/3)z_{3−k})²−1]}`.       (6)

The unconditioned next-exterior PGF is `H_all(z)=H_0(z | n,e,0)`; the joint
nonempty PGF is `H_1=H_all−H_0`. Multiplying each coefficient by `Q_u(n,n')`
from (4) gives the full joint law of `(n',e',reading)`.

This is a derived stochastic observation-and-transition operator. The reading
and next exterior state generally are **not conditionally independent**:
knowing no packet was detected changes the posterior on packets still in
flight. Multiplying a marginal readout likelihood by an independent exterior
transition would lose that information.

For explicit computation write each class factor as
`exp(c_0+c_1 z+c_2 z²)`. Its coefficients obey

`f_0=exp(c_0)`,
`f_j=(c_1 f_{j−1}+2c_2 f_{j−2})/j`, with `f_{−1}=0`.

The implementation uses this recurrence to build the joint exterior kernel;
it keeps overflow mass explicitly. A posterior on `(n,e)` updates with that
joint kernel, summing over the previous state, rather than using the simpler
independent-transition formula in §6.

**Controlled sufficiency.** The old packet identities affect neither factor
in (6): only port counts matter. The microscopic interior allocation affects
neither (6) nor (4): only class counts matter. Therefore `(n,e)` is an exact
controlled quotient under the same class-homogeneous intervention menu.
The induction proof of §5 applies with the joint reading/transition kernel.
Its posterior is sufficient for all future allowed readings and count targets.
Site-selective controls and unknown response parameters still require the
extensions identified in §7.

**Consistency with the drained law.** Start with e=0, emit only on tick one,
turn the source off on tick two, hold n, and use the same mask. Substitute
`z_j=1−(2/3)g_j` into the tick-one PGF to account for undetected tick-two
arrivals. Its single-packet factor becomes

`1−(2/3)g_k−(2/9)g_{3−k}=1−P_k·g`.

Consequently (6) reduces exactly to (1), for zero background or with background
means added over the two ticks. The held/drained read is a special experiment
of the field process, not a disconnected observation model.

### 8.1 A finite predictive approximation with an explicit error

Every next-pending packet comes from a new pair; the previous e cannot increase
its count. Conditional on n, each pair produces a Binomial(2,1/3) number of
survivors, and the number of pairs is Poisson with mean `κ(n_1+n_2)≤4κ`.
For t>0 the exponential moment of the total pending count is bounded by

`E exp(t(e'_1+e'_2)) ≤ exp{4κ[((2+exp(t))/3)²−1]}`.

Thus the probability of exceeding a cap R is at most

`η_R = inf_{t>0} exp{4κ[((2+exp(t))/3)²−1]−t(R+1)}`.           (7)

This is uniform over controls, past pending counts and current microscopic
states. At κ=1 and R=20, the optimizing positive value satisfies
`exp(t)=−1+sqrt(1+9(R+1)/8)`, giving
`η_R≈3.6948051×10⁻⁸`. A coefficient recurrence evaluates the actual maximal
one-step tail at approximately `3.26056×10⁻⁹`, below the analytic bound.

Retain all states with `e_1+e_2≤20` and one explicit absorbing overflow state.
There are `9×21×22/2+1=2,080` states. Preserve the true observation/transition
law before overflow; subsequent overflow behavior can be assigned arbitrarily.
For initial pending counts within the cap, coupling until the first overflow
gives joint future-law TV error at most `min(1,Tη_R)` over T ticks, including
adaptive controls and probes. At 10,000 ticks the bound is below `0.000370`.

This controls the joint law and expected bounded losses. It does not guarantee
small conditional error after every rare observation history. Nor does it
give a 1,176-window identification theorem for the asynchronous state: that
certificate applies to the held/drained preparation. The finite approximate
posterior is now available as a computational state, with an explicit tail
budget rather than an assumption that transit memory can be ignored.

## 9. Verification and consequences for 2031

Run `python3 2031/check_field_predictive_closure.py`. The checker:

- Derives finite transport paths and checks loss probabilities through eight ticks.
- Verifies 72 exact observation/contrast/inversion cases with rational arithmetic,
  including the single-offspring null and same-bin pair contributions.
- Verifies 720 exact class-transition comparisons over all 16 microscopic states,
  nine output count states and five representative control settings. The proof
  above covers the full class-homogeneous parameter family.
- Follows all binary reading histories for six adaptive rounds: 126 posterior
  updates match the aggregated 16-state filter to maximum error `4.45×10⁻¹⁶`.
- Independently simulates 48,000 windows from individual emission and transport
  events. Four empty-frequency comparisons lie within 0.82 standard errors of
  (1). This tests the formula against the mechanism, rather than sampling only
  from that formula.
- Computes the calibrated likelihood certificate. In 900 independently sampled
  acquisitions at its budget, the classifier makes one error. The simulation
  is a diagnostic, not the proof of the 5% guarantee.
- Checks the scalar, mean-only, site-selective and undrained-state counterexamples.
- Checks 36 exact two-tick compositions recovering (1) from (6), and 108
  nonnegative, normalized truncated joint kernels, including their explicit
  overflow probabilities and generating-function comparisons.
- Independently simulates 20,000 asynchronous ticks. The joint empty/pending
  PGF estimate is within 0.04 standard errors of (6), and the pending-tail
  recurrence lies below the Chernoff certificate (7).

Recorded output is [field-derived-predictive-state-results.json](field-derived-predictive-state-results.json).
All calculations are standard-library only. No external data or physical field
measurement was used. No canonical field law or geometry-specific benefit is
asserted.

This advances the 2031 direction by connecting a microscopic mechanism to a
derived observation operator, a costed acquisition and an intervention-closed
reduction in one model. With overlapping field evolution and readout, the
extended instrument retains transit memory and admits a certified finite
approximation. The remaining obstacles include acquiring/calibrating that
extended state efficiently, learning unknown rates and choosing summaries
when controls resolve microscopic distinctions. An informative statistic is
not automatically a reusable state; the transition and joint readout operators
determine which distinctions can actually be discarded.
