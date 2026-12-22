# Acquiring signed interval relationships from samples

**Audit and scope correction:** The interval identities and conditional learning
claims below survive. An equivalent running-product baseline retains the
interval mechanism and shows no incremental role for the cone metric. Empty
fitted graphs cannot certify arbitrary seams; exact large-frontier examples
need separate approximate-risk analysis; leaving the pairwise family need not
destroy compact representations. See the
[counterexamples](../lab/results/interval_acquisition_falsification/REPORT.md)
and the [audit of those attacks](../lab/results/interval_falsification_audit/REPORT.md),
including a rare-context acquisition lower bound inside the interval family.
The source-side noise benefit compares different observation kernels.

Research construction, 2026-11-16. Mathematical acquisition operators above
canon; coordinates and cells are index sets over joint measures. This extends
[Shannon information on Obelisk cells](shannon-seams.md) from known-law
identities to learning from observations.

The strongest construction is an invertible cumulative transform that turns
an interaction throughout an interval into an interaction at its two
boundaries. For binary observations, interval parity becomes a product of two
cumulative signs. An unknown law built from these interval interactions becomes
an unknown pairwise Ising model, learnable from joint samples without its
partition function or probability table. The learned graph then identifies
which boundary summaries must survive a cut.

The useful geometric resource is **low boundary complexity of the interaction
supports**. An interval can contain arbitrarily many variables while having
only two endpoints. This supplies a concrete role for Obelisk's two-setpoint
structure. The result uses interval order and composition; it establishes no
additional statistical advantage from the 45-degree metric or volume factor.

## 1 The cumulative transform exposes boundary interactions

Choose ordered boundary heights `0<=h_0<...<h_n<1` on a fixed meridian, and
declare binary variables `X_1,...,X_n` for the elementary segments. They are
random coordinates under a joint measure, not moving objects. Define

`Z_0=1`, `Z_j=product_{k=1}^j X_k`, with every `X_k` in {-1,+1}.

This transformation is invertible: `X_j=Z_{j-1} Z_j`. For any interval a:b,

**`product_{k=a}^b X_k = Z_{a-1} Z_b`.**

Every factor preceding a appears twice and cancels. The cell with coordinates
`(r,h)=(1-h_{a-1},h_b)` has precisely these two boundary setpoints under
[geometry 4.1](../canon/geometry.md). Its interval statistic can be obtained
from the two summaries once they have been computed.

More generally, if a subset of indices consists of R disjoint intervals, its
parity becomes a product of their 2R boundary summaries. The anchor Z_0 is
constant when one endpoint is zero. This is a discrete boundary operation:
the transformed support records where membership in the original support
changes. Algebraic interaction order is reduced from support size to boundary
count. It need not be reduced for fragmented supports.

The sample transformation takes O(n) operations. Any requested interval
product then takes O(1) operations using stored summaries. All interval
products take O(n^2) rather than recomputing O(n) factors for each of O(n^2)
intervals. This is a concrete computational saving at identical sample access.
An equivalent prefix-product algorithm obtains the same saving.

## 2 Unknown interval laws become learnable endpoint graphs

Consider the declared model class

`p_X(x) proportional to exp[sum_{1<=a<=b<=n} J_ab product_{k=a}^b x_k]`.

The coefficients, signs and nonzero locations are unknown. The cumulative
transform gives exactly

`p_Z(z) proportional to exp[sum_{1<=u<v<=n} K_uv z_u z_v + sum_v t_v z_v]`,

where `K_uv=J_(u+1,v)` and `t_v=J_(1,v)`.

Intervals starting at the fixed anchor become fields. A one-variable interval
away from that anchor becomes an edge between adjacent summaries. No latent
variables are introduced, and the transformation preserves the partition
function and KL between complete laws by bijectivity. It does change which
coordinate subsets constitute a conditional-independence statement.

This family has O(n^2) possible interval terms, compared with the 2^n possible
parity supports of a completely unrestricted binary log density. Sparsity
means few nonzero interval terms. It is a structural hypothesis about the
unknown law, not knowledge of the unknown coefficients.

For each node u, the conditional law has explicit odds:

`log[p(Z_u=+1|Z_-u)/p(Z_u=-1|Z_-u)]`
`    = 2 t_u + 2 sum_{v!=u} K_uv Z_v`.

The unknown global partition function cancels. Therefore nodewise conditional
logistic regression learns signs and locations directly from sampled rows.
It needs neither exact conditional sampling nor estimates of every possible
conditioning stratum. Each observed row contributes to a shared conditional
regression function.

Define the endpoint-model width

`Lambda = max_u (|t_u| + sum_{v!=u}|K_uv|)`.

[Wu, Sanghavi and Dimakis, Theorem 1](https://proceedings.neurips.cc/paper_files/paper/2019/file/aa36c88c27650af3b9868b723ae15dfc-Paper.pdf)
prove that l1-constrained logistic regression gives uniform edge-parameter
accuracy epsilon with failure probability at most delta from

`N = O(Lambda^2 exp(12 Lambda) epsilon^-4 ln(n/delta))`

i.i.d. joint samples, given a valid width bound. A minimum nonzero edge
magnitude beta and epsilon<beta/2 permit graph recovery by thresholding.
These are worst-case sufficient bounds with hidden constants, not practical
sample prescriptions. Optimization accuracy must also be controlled; their
Theorem 3 specifies a finite optimization procedure.

[Klivans and Meka, Theorem 5.2](https://arxiv.org/html/1706.06274v1)
give an online alternative with parameter-recovery sample complexity
`O(Lambda^2 exp(O(Lambda)) epsilon^-4 ln(n/(delta epsilon)))`
and runtime `O(n^2 N)`. The important scaling for this construction is that
original interval length is absent; transformed model width remains relevant.
A large number of interactions meeting one endpoint can make width large.

[Interaction screening](https://arxiv.org/html/1605.07252v3) supplies another
convex local learning objective. The cited paper's proved setup uses zero
external fields; it should not be applied unchanged to arbitrary anchored
interval terms. General conditional learning is preferable to a raw
correlation threshold when interactions overlap or form loops.

The fitted K is an interaction parameter, not the Shannon cell mass kappa
from the previous note. Conditional information can contain contributions
from indirect paths and from marginalized variables. The benefit is learning
a compact signed model without first evaluating that full information map.

## 3 A complete finite-sample guarantee in a useful subclass

For a transparent first acquisition theorem, suppose the unknown endpoint
graph is a matching, with no fields and nonzero `|K_uv|>=beta>0`.
Edges share no endpoint, but their corresponding original intervals can
overlap, nest, and be long. The graph and signs are unknown.

Its moments are exactly

`E[Z_u Z_v] = tanh(K_uv)` on an edge, and zero on a nonedge.

Given N independent full observations of X, transform each row and estimate
all `M=n(n-1)/2` endpoint moments. For any radius r, Hoeffding and a union bound
give

`Pr(max_{u<v}|mu_hat_uv-mu_uv|>=r) <= 2M exp(-N r^2/2)`.

Consequently,

**`N >= (8/tanh(beta)^2) ln(2M/delta)`**

suffices to identify every edge and sign with probability at least 1-delta,
using threshold `tanh(beta)/2`. Use a strict error event or a slightly larger
integer N to avoid a threshold equality. No knowledge of the edge locations,
their individual strengths, or the joint law is needed.

Coefficient estimates are `atanh(mu_hat)` on the selected edges; confidence
intervals follow by applying atanh to the simultaneous moment intervals.
Intervals reaching -1 or +1 produce an infinite coefficient endpoint rather
than a fictitiously finite guarantee.

This class also permits direct Shannon seam pricing. Define

`g(mu)=1-h_2((1+mu)/2)`.

For a prefix cut k, the mutual information between the two sides of Z, and
the KL loss from removing all crossing matching edges, are exactly

`sum_{u<=k<v} g(tanh K_uv)`.

Every edge has independent parity noise in this model. Thus the sum follows
either from product factorization or from independent edge log-likelihoods.
On the same simultaneous confidence event, replace each absolute mu by
`max(0,|mu_hat|-r)` and `min(1,|mu_hat|+r)` to obtain lower and upper bounds on
the cut loss. Since the event covers all moments, choosing a cut after seeing
the estimates does not invalidate this guarantee within the model class.

This is a full acquisition-to-Shannon construction: sampled observations
identify signed relationships, which identify seams with confidence bounds,
without a probability table or entropy estimation on a large alphabet.

## 4 A sample-only acquisition example

The accompanying check generates sixteen-variable observations with four
hidden interval interactions. The learner receives X rows, beta=0.65 and
delta=0.01. It does not receive the generating coefficients, their locations,
or exact probabilities.

| Original interval | Hidden coupling | Estimate from samples |
| --- | ---: | ---: |
| X_2 through X_9 | +0.80 | +0.8842 |
| X_4 through X_13 | -0.90 | -0.8219 |
| X_6 through X_11 | +0.70 | +0.7373 |
| X_8 through X_15 | -0.65 | -0.6135 |

All raw one-variable and two-variable marginals are exactly uniform. A method
restricted to those population marginals cannot distinguish this law from
independence. This is verified algebraically from the matching law; it does
not mean finite-sample raw correlations are numerically zero.

The stated sufficient bound gives **247 full joint episodes**, or 3,952 raw
binary readings. All four locations and signs are recovered in the seeded
example. The uniform moment radius is about 0.2858, so magnitude confidence
intervals are broad; successful sign discovery should not be presented as
high-precision parameter measurement. The 99% claim is the class-conditional
theorem, rather than an empirical success rate estimated from this one run.

[The acquisition figure](interval-acquisition.png) compares the raw and
transformed empirical moments from those same observations, then places the
four recovered interactions at their actual two-setpoint cell addresses.

A second check learns a general eight-node endpoint model with loops, mixed
signs and fields using constrained conditional logistic regression. From
12,000 independent episodes, it recovers all seven edges with maximum edge
error about 0.0264. Exact probabilities are used only by the separate source
and validator. This illustrates the algorithm on a broader model; it does
not calibrate a finite-sample confidence theorem for that numerical solver.

## 5 Learned frontiers give sufficient summaries of the unread segment

Once the endpoint graph is known, define its active earlier endpoints at cut k:

`B_k={u<=k : some edge (u,v) has v>k}`.

The conditional law of `Z_{k+1:n}` given all earlier Z depends on the earlier
values only through `Z_(B_k)`. To prove this, condition the Ising density on
the earlier variables: all terms confined to the earlier side cancel in
normalization, and the remaining cross terms involve exactly B_k.

To predict the remaining original variables X, also retain the current carry
Z_k, because `X_(k+1)=Z_k Z_(k+1)`. Therefore

**`S_k=(Z_k, {Z_u : u in B_k})`**

is a sufficient summary for the unread original segment:

`Law(X_(k+1:n) | X_(1:k)) = Law(X_(k+1:n) | S_k)`.

This is a statement about an ordered configuration, not an imposed law of
chronological evolution. The summary uses at most `|B_k union {k}|` bits.
It is sufficient, and need not be minimal.

In the sixteen-variable example, at cut k=12 the only still-open edges are
(3,13) and (7,15). Retaining **Z_3, Z_7 and Z_12** is sufficient. The twelve
earlier raw bits can be replaced by those three bits for predicting the last
four variables under the model. The interaction graph was acquired from data.

A separate exact eight-variable check groups 64 possible six-bit histories
into four two-bit summaries and verifies their entire conditional suffix
distributions agree, to numerical error below 1.2e-16.

The active frontier is determined by the interval endpoints that remain open
as the cut advances. A globally sparse graph can still have a large active
frontier. Prediction cost is governed by this boundary size, not sparsity
alone. This is where the interval geometry organizes an actual reduction
in retained information.

## 6 Approximate seams can be bounded without a partition function

For a general endpoint Ising family, partition all endpoint variables into
L, M and R, with M possibly empty, and delete the crossing edges C between
L and R.
Let p be the true law, q the law with those couplings removed, and put

`V(z)=sum_{e in C} K_e z_(e1) z_(e2)`, `S=sum_{e in C}|K_e|`.

Then `q=p exp(-V)/E_p exp(-V)` and, in natural units,

`KL(p||q)=E_p V + ln E_p exp(-V)`.

Since V lies in [-S,S], Hoeffding's lemma and a direct range bound give

**`KL_bits(p||q) <= min(S^2/2, 2S)/ln 2`.**

This bound needs no evaluation of the partition function or joint entropy.
It is conservative and does not assert equality with the coupling sum.
If the deletions make L and R conditionally independent given M, then

`I_p(L;R|M) <= KL(p||q)`.

Indeed, the exact gluing law `p(l,m)p(m,r)/p(m)` minimizes KL over laws
factoring across that separator. The coupling-deleted law is one candidate
in that family.

On a simultaneous parameter-confidence event `|K_e-K_hat_e|<=epsilon_e`,
replace S by `sum_{e in C}(|K_hat_e|+epsilon_e)`. Include every possible
crossing edge unless absence has been certified under the model's minimum
signal assumptions. Summing only selected edges without accounting for missed
ones is not a valid upper bound.

The exact eight-variable example has a cut with S=0.85. Its conditional
mutual information is 0.1817 bits, its coupling-deletion KL is 0.2393 bits,
and the bound is 0.5212 bits. These values are source-side validations of the
inequality, not confidence bounds inferred from that example's samples.

KL between complete laws survives the inverse transform, so the same global
approximation error applies to X. Coordinate-specific conditional independence
does not automatically transfer to identically named X blocks. The retained
carry in section 5 is essential to translating the separator correctly.

## 7 Acquisition noise determines whether the boundary reduction survives

There are two different mathematical observation kernels.

**Noise on elementary coordinates.** Suppose the available observation is
`Y_i=X_i E_i`, with independent sign flips of probability q. Then an interval
of length L has

`E[product Y_i] = (1-2q)^L E[product X_i]`.

Computing noisy prefixes makes errors preceding the interval cancel, but
the L internal errors remain. For estimating this parity moment to fixed
accuracy after debiasing, the Hoeffding sufficient sample budget is multiplied
by `(1-2q)^(-2L)`. This also describes the small-signal scaling of this
parity-moment channel. It is not a lower bound for every possible structured
estimator using additional information.

**Noise on boundary summaries.** Suppose the source can first form exact Z,
and the observation kernel returns `R_j=G Z_j E_j`, where G is one arbitrary
common sign per episode and endpoint errors have independent flip rate q.
For distinct endpoints,

`R_u R_v=Z_u Z_v E_u E_v`,

`E[R_u R_v]=(1-2q)^2 E[Z_u Z_v]`.

The common sign cancels. Attenuation depends on the two boundary readings,
independent of the interval's length. Fields require observing the anchor
`R_0=G E_0` as well. This model can be realized as exact source-side summary
computation followed by noisy transmission or readout; no physical transport
interpretation is required.

At q=0.05 and L=32, the parity-moment sample multipliers are about 848.16 for
elementary-coordinate noise and 1.524 for boundary-readout noise. Their ratio
is about 556.48. These compare different observation kernels, rather than
showing a 556-fold gain from postprocessing the same corrupted observations.

For the matching class, a known flip rate permits moment debiasing and the
corresponding concentration calculation. For a general endpoint graph, noisy
R need not itself have a pairwise Ising law. The clean-sample logistic
guarantee does not automatically apply to R; that case needs a noise-aware
learner or an explicit latent observation model.

This makes the acquisition requirement concrete: **preserve a composable
joint summary before independent observation noise is introduced**. If only
already-corrupted elementary data are available, the cumulative transform
alone cannot provide the second kernel's advantage. An access-matched generic
instrument allowed the same summary kernel obtains the same benefit.

## 8 Generalizations and sharp failure cases

The endpoint reduction extends beyond binary parity. For increments in any
finite group G, including a noncommutative group, put

`Z_0=e`, `Z_j=X_1 X_2 ... X_j`.

Then `X_a ... X_b=Z_(a-1)^(-1) Z_b`. Any log-density term
`phi_ab(X_a ... X_b)` becomes a two-variable potential
`phi_ab(Z_(a-1)^(-1) Z_b)`. The resulting finite-alphabet pairwise model can
use general discrete graphical-model learners. Wu et al., Theorem 2, supplies
one such bound with dependence on alphabet size, centered interaction
parameters and width. Counts modulo q and finite group-valued transformations
are examples. A finite alphabet and manageable potential width are material
conditions for that learning theorem.

Several limits locate the next work precisely:

- **Fragmented supports:** R intervals produce up to 2R nonconstant endpoint
  factors. The check includes a four-prefix interaction whose every pairwise
  moment is zero. A two-body learner can miss it completely. General
  higher-order MRF learning has interaction-order-dependent computational
  costs; [Hamilton, Koehler and Moitra](https://arxiv.org/html/1705.11107v1)
  connect the difficulty to learning parity with noise.
- **Wrong geometric alignment:** Contiguity is a hypothesis about how domain
  relationships map to the ordered boundary. The map must respect the declared
  reference and cannot be obtained for free by searching all permutations.
- **Fresh marginal access:** If each query sees only a proper subset of a fresh
  parity-constrained episode, the two parity hypotheses can have identical
  transcript laws under every adaptive policy. Joint summaries require joint
  access. Rotation of unrelated marginals does not supply it.
- **Pair correlation in general graphs:** Indirect paths, fields and loops
  prevent the matching theorem's simple correlation rule from applying.
  Conditional regression addresses the stated pairwise family; it does not
  certify an arbitrary distribution belongs to that family.
- **Unmodeled interactions:** Good fit on the selected pair features cannot
  certify the absence of higher-order prefix structure. A nonzero held-out
  residual witness can reject the model; zero on a finite witness menu only
  certifies that menu to its stated resolution.
- **Overconfident absence:** Exact edge absence needs a class assumption such
  as a minimum nonzero strength. Otherwise report an upper bound at a stated
  resolution, not that a weak relationship does not exist.

The first extension should be an explicitly bounded library of two-interval
or group-valued interactions, compared on held-out observations against the
one-interval family. Residuals of the form
`[Z_u-tanh(t_hat_u+sum_v K_hat_uv Z_v)] f(Z_-u)` are natural signed witnesses.
Under the exact conditional model their expectation vanishes for every
bounded f. Selected nonlinear f can expose missed interactions, with
simultaneous concentration bounds or independent validation data. This is a
route for expanding the geometry's effective support, not a universal model
certificate.

## 9 What has been earned and what remains

The construction earns three linked capabilities for a declared domain class:

1. Reduce long interval interactions to boundary interactions using a fixed,
   invertible, inexpensive transform.
2. Learn their unknown signs and locations from joint samples through known
   pairwise-model learning methods, without first knowing the joint law.
3. Convert the learned structure into sufficient boundary summaries and
   conservative information-loss certificates.

The acquisition advantage will be strongest where the domain's real
relationships have few boundaries in an admissible Obelisk chart and where
joint summaries can be obtained reliably. Those are concrete conditions to
test. A cone rendering of otherwise arbitrary features would not establish
them. The current proof supplies the interval algebra and learning reduction;
establishing useful domain alignment and a suitable observation kernel is the
remaining substantive research problem.

## 10 Verification and evidence

Run `python3 2031/check_interval_acquisition.py`. It checks all 16,384
state/support pairs at n=7 for the boundary identity; performs sample-only
matching and conditional-logistic acquisition; independently checks exact
moment invisibility, sufficient frontier summaries, partition-free KL bounds,
the noise identities, and 1,296 noncommutative S3 interval products. Results are in
[interval-acquisition-results.json](interval-acquisition-results.json).
The source generators know their laws; the learner functions receive only
samples and stated model bounds. Exact enumeration is confined to source-side
generation and validation of small examples.

The focused literature pass used Parallel, an Emergent Mind search, and
primary full-text theorem checks. Semantic Scholar returned HTTP 429 for the
targeted query; the arXiv metadata endpoint was already rate-limited earlier
in this session, so primary arXiv HTML and publisher PDFs were used instead.
The exact cumulative transform and bounds above are derived explicitly;
no novelty or cone-exclusive complexity claim is made. Details and corrections
to the research service output are recorded in
[interval-acquisition-evidence.json](interval-acquisition-evidence.json).
