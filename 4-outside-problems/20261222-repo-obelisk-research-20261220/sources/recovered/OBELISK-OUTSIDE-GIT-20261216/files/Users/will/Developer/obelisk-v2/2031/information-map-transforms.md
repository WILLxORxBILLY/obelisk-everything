# Conditioning and block reduction of the information map

Research derivation, 2026-11-16. Finite classical probability, above canon.
This continues [Shannon seams](shannon-seams.md) and the endpoint-restricted
order hierarchy in [S1, section B](../sources/S1_independent_investigation.md).
The primitive supplies interval addresses; it does not prescribe the probability
law, conditioning variable, or reduction channel. No chronological dynamics,
forecast target, or identification with L2/L3 is needed for these results.

**Result:** lossless grouping adds signed cell functions. Lossy reduction takes
a conditional exponential average of them. Conditioning reweights them and can
create or remove endpoint dependence. The exact information-loss remainder is
a conditional KL divergence. Preserving all that information requires the
likelihood ratio to be constant on the reduction fibers. Preserving only its
sign, its entropy mean, or its interaction-order histogram is insufficient.

## 1. Objects, units, and layers

Fix one meridian and ordered boundary indices. The cell with setpoint heights
`h_i < h_j` has `(r,h)=(1-h_i,h_j)`. Let `p` be a strictly positive joint law
on a finite Cartesian alphabet of variables `X_1,...,X_n`. Work in **nats**:
divide every log-information expression by `ln 2` for bits. This rescales the
base-two cell functions in the preceding note.

For an interval, write its endpoints as L,R and its intervening variables as M.
The same letters may denote consecutive vector blocks later. Define

```
q(l,m,r) = p(l,m) p(m,r) / p(m),
W(l,m,r) = ln[p(l,m,r)/q(l,m,r)],
kappa = E_p W = I_p(L;R|M).
```

`q` is the conditional-independence gluing law. A positive or negative W means
the configuration is respectively enriched or suppressed relative to that law;
it is not universally a sign of correlation. For a single cell denote W by
`w_ij`. Geometry locates the interval; p and the conditioning choice supply its
information. Neither arm length nor interval span fixes interaction order.

Keep the following distinct throughout:

| Layer | Object | What a transformation changes |
| --- | --- | --- |
| Address and context | endpoints, intervening variables, additional context | interval, block membership, conditioning set |
| Shannon strength | kappa or its order increments | nonnegative means under a specified law |
| Signed structure | W, or the order functions psi_q | configuration-dependent likelihood relationships |
| Source interaction order | the original maximum-entropy hierarchy | provenance retained through transformation |
| Output interaction order | hierarchy rebuilt on reduced variables | the number and identity of variables have changed |
| Observation and reliability | acquisition channel and estimation error | separate from the population identities below |

Finite laws with zeros obey the KL and entropy identities on their supports.
For pointwise formulas use the nonnegative likelihood ratio `exp W=p/q`;
W can be minus infinity where p vanishes. Conditional expressions are only
asserted on positive-mass conditioning events. The positive-law assumptions
avoid undefined subtraction of infinite signed fields.

## 2. Conditioning has an exact signed increment

Let C be an additional, jointly specified context variable. It need not be
independent of L,M,R. Let `W^c` be the endpoint field recomputed from `p(.|c)`.
Bayes' formula gives

```
W^c(l,m,r) = W(l,m,r) + Gamma_c(l,m,r),

Gamma_c = ln[ p(c|l,m,r) p(c|m)
              / (p(c|l,m) p(c|m,r)) ].                         (1)
```

**Proof.** Substitute the conditional joint and the three conditional marginals
into `ln[p(l,m,r|c)p(m|c)/(p(l,m|c)p(m,r|c))`. The p(c) factors cancel. The
remaining factors split into W and Gamma. Thus (1) is pointwise, before taking
any expectation.

For one selected context value c, changing the expectation measure also matters:

```
kappa^c - kappa
  = (E_{p(.|c)} W - E_p W) + E_{p(.|c)} Gamma_c.               (2)
```

The first term is selection of different configurations; the second changes
the endpoint relation within that selected law. Averaging over C removes the
first term and gives the exact chain-rule identity

```
I(L;R|M,C) - I(L;R|M)
  = I(L;C|M,R) - I(L;C|M).                                   (3)
```

Neither (2) nor (3) has a prescribed sign. With independent fair L,R and
`C=L XOR R`, conditioning exposes one bit of dependence. With `L=R=C` fair,
conditioning removes one bit. These are support-boundary examples of the
same law, not exceptions. A noisy parity version is strictly positive.

Successive contexts telescope pointwise when each increment uses the already
conditioned law. Their order affects the individual increments, but the final
law given both contexts is identical wherever that joint event has positive
probability. An intermediate reduction can prevent this equivalence; section 7
identifies exactly what it discards.

## 3. Lossless blocking adds a rectangle, including signed structure

Partition an interval into consecutive blocks L,M,R. A block retains the full
tuple of its constituent variables. Repeated probability-chain telescoping gives

```
W_{L,R|M}(x) = sum_{i in L, j in R} w_ij(x_i,...,x_j),
I(L;R|M)     = sum_{i in L, j in R} kappa_ij.                  (4)
```

For fixed j, summing over i cancels intermediate conditional probabilities,
leaving `ln[p(x_j|L,M,R_<j)/p(x_j|M,R_<j)]`. Summing over j gives
`ln[p(R|L,M)/p(R|M)]`, which is W. Its expectation proves the second identity.

This supplies a geometric transformation law: a coarse cell is an endpoint
rectangle of fine cells. It preserves the joint relation exactly. It does not
claim that physical volume is Shannon information, or that within-block
relationships disappear: they remain in the block's marginal law. Formula (4)
also holds inside every fixed additional context c. If a new geometric chart
assigns representative heights to the blocks, that assignment must be declared;
the rectangle identity itself does not select those representative heights.

## 4. Lossy reduction is a conditional exponential average

Take any fixed stochastic channel `K(y|x)` applied equally to P and Q. Write
`P_Y=KP`, `Q_Y=KQ`, and `R(x)=P(x)/Q(x)=exp W(x)`. Expectations below use the
joint reference law `Q(x)K(y|x)`. Direct summation proves

```
P_Y(y)/Q_Y(y) = E_Q[exp W(X) | Y=y],
D_Y(y) = ln[P_Y(y)/Q_Y(y)]
       = ln E_Q[exp W(X) | Y=y].                              (5)
```

For deterministic reduction, a fiber is the set of inputs mapping to y; for
stochastic reduction the posterior reference weights also include K. The
weights are from Q, not uniform unless Q makes them uniform. Keeping only the
mean of W within a fiber generally fails (5). Keeping its sign fails as well.

The KL chain rule on the joint laws `PK,QK` supplies the exact remainder:

```
D(P||Q) = D(P_Y||Q_Y) + Loss_K,
Loss_K  = E_{P_Y} D(P_{X|Y} || Q_{X|Y}) >= 0.                 (6)
```

**Proof.** Split `ln[P(x)/Q(x)]` into the output log ratio plus the posterior
log ratio given y, and integrate under `P(x)K(y|x)`. The shared K cancels.

### 4.1 A retained context makes this the coarse cell law

If `Y=(U,M,V)` and the channel is local and independent across endpoints,

`K(u,v|l,m,r)=K_L(u|l,m) K_R(v|r,m)`,

then the image of the gluing reference is still the gluing reference:

`Q_Y(u,m,v)=p(m)p(u|m)p(v|m)`.

Consequently `D_Y=W_{U,V|M}`, and

```
kappa_out = kappa_in - Loss_K,
Loss_K = I(L;R|U,M) + I(U;R|V,M).                            (7)
```

The second formula follows by expanding `I(L,U;R|M)` two ways, and then
`I(U;R,V|M)` two ways. The local-channel conditional independences remove the
extra terms. Endpoint reduction with the full context retained cannot create
conditional dependence. Shared extra noise between the endpoint channels would
violate the stated factorization and must be modeled separately.

### 4.2 Erasing context produces a separate gluing correction

Let a local block reduction return `Y=(U,Z,V)`, where Z summarizes M. Take
independent channels from each block, with endpoint channels allowed to depend
on the retained fine context M if explicitly specified. Define

```
G_Y = P_{U,Z} P_{Z,V} / P_Z,
B_Y = ln(Q_Y/G_Y).
```

The output cell is then

```
W_out = D_Y + B_Y,
kappa_out = kappa_in - Loss_K + E_{P_Y} B_Y.                 (8)
```

This follows by inserting Q_Y between P_Y and G_Y in their log ratio and using
(6). The last term is a signed correction, not necessarily a KL divergence.
It measures the failure of pushing the fine gluing reference forward to agree
with rebuilding a gluing reference from the reduced marginals.

There is also a useful direct chain-rule form. If `Z` is generated from M alone,
independently of the endpoint-channel noise, then

```
kappa_out = kappa_in
  - I(L;R|U,M) - I(U;R|V,M)
  + I(U;M|Z) - I(U;M|V,Z).                                  (9)
```

First apply (7) retaining M, then (3) in reverse to remove M while retaining Z.
The two nonnegative subtractions quantify endpoint loss. The final difference
is the signed effect of removing context. It is not the same decomposition as
the full-channel loss and gluing correction in (8).

**Example.** M is a fair bit; L and R are independent noisy copies of M, each
correct with probability 0.9. Then `I(L;R|M)=0`. Erasing M gives
`I(L;R)=1-h_2(0.18)=0.3199229543` bits. Here P=Q, so (6) loses zero contrast;
all the new cell information comes from B_Y. This is a change in conditioning
structure, fully consistent with data processing.

## 5. The exact signed information that must survive

The following answers depend on what is to be preserved.

**Compute a specified output law.** Given Q_Y, retaining
`r_Y(y)=E_Q[R|Y=y]` is necessary and sufficient to determine P_Y. It is also
enough for the output cell after recomputing its marginals and B_Y. This is
an output-law statement; a lone scalar entropy can have many equivalent laws.

**Preserve the entire original P-versus-Q information.** Equality in (6) holds
exactly when

```
P_{X|Y}=Q_{X|Y}  (P_Y-almost surely),
equivalently R(x)=r_Y(y) on the support of Q(x)K(y|x).         (10)
```

For positive laws this follows directly from the posterior ratio
`P(x|y)/Q(x|y)=R(x)/r_Y(y)`. For deterministic reduction, R must be constant
on every fiber. Conversely that condition makes the posterior KL zero. Thus
R, or equivalently W, is the coarsest deterministic statistic preserving this
binary statistical comparison, up to one-to-one recoding of its values.
It need not be the coarsest representation of an individual entropy number.

**Preserve multiple relational tests.** Keep the vector of their likelihood
ratios and the declared reference laws; each test satisfies (10) separately.
For the full original ordered law, the one-variable marginals and all signed
cell functions already give the exact reconstruction

`p(x)=product_i p_i(x_i) exp(sum_{i<j} w_ij(x))`.

This is an exact relational representation, not automatically a compact one.
Different cell gluing references are not interchangeable. Nor does preserving
P-versus-Q contrast alone preserve the canonical CMI when context is discarded:
the correction B_Y in (8) must still be included.

## 6. Interaction orders survive as provenance, not fixed output labels

For one m-variable interval, let p_q be the unique maximum-entropy law matching
all marginals that do not jointly include both endpoints, and also matching
endpoint-spanning marginals with at most q variables. As established in S1,
`p_1=q` (the gluing law), `p_m=p`, and

```
psi_q(x) = ln[p_q(x)/p_{q-1}(x)],
W(x) = sum_{q=2}^m psi_q(x),
E_p psi_q = D(p_q||p_{q-1}) = H(p_{q-1})-H(p_q) = kappa_q >= 0. (11)
```

The expectation identity follows from matching the moments spanning
`ln p_q` and `ln p_{q-1}`; both p and the corresponding projection have the
same expectations of those functions. Their log ratios telescope pointwise.
A psi_q is an increment attributable to admitting order q. It need not be a
pure q-body log-linear monomial: fitting order q can refit lower-order terms.

### 6.1 Transport the source hierarchy exactly

Push **each** p_q through K and define

```
psi_q^K(y) = ln[(Kp_q)(y)/(Kp_{q-1})(y)],
sum_q psi_q^K = ln[(Kp)/(Kp_1)] = D_Y.                       (12)
```

For each q, (5) gives the more informative formula

`psi_q^K(y)=ln E_{p_{q-1}}[exp psi_q(X)|Y=y]`.

Each adjacent projected comparison loses exactly a conditional KL as in (6),
so `D(Kp_q||Kp_{q-1}) <= kappa_q`. However these KLs use different expectation
measures and **do not generally sum to** `D(Kp||Kp_1)`.

The shares that do sum are `E_{Kp} psi_q^K`, and individual shares can be
negative. A checked four-bit law followed by two AND block maps gives, for
source orders 2,3,4 respectively,

`(-0.0044630039, 0.0085887358, 0.0005427202)` nats.

Their sum is `0.0046684521` nats, the output contrast. The checker constructs
this law reproducibly with seed 628. This is an explicit counterexample to
treating source-order transport as moving positive entropy masses independently.

### 6.2 Recompute output order separately

Let `tilde p_k` be the maximum-entropy hierarchy built from P_Y on the output
variables. These projections generally differ from Kp_q. Their differences
give nonnegative **output-order** increments; they answer a different question
from the source-order shares in (12). Conditioning also need not commute with
maximum-entropy projection.

For example, a four-variable parity constraint is source order four. Fixing
one variable gives a three-variable parity constraint. Grouping the four into
two vector blocks makes it a two-block relationship. Its source label is still
four, while its output label is two. Marginalizing a participating bit instead
erases it. These operations must not be conflated.

Eliminating a variable can also produce higher output orders. A pairwise latent
star `p(x,z) proportional to exp[0.7 z sum_i x_i]`, for four sign-valued leaves,
has marginal `p(x) proportional to cosh[0.7 sum_i x_i]`. For the endpoint-
restricted leaf hierarchy, its order-2,3,4 increments are approximately
`(0.03021154, 0, 0.00678919)` bits. High output order need not imply a microscopic
interaction of that order. The zero order-3 result here follows from global
sign symmetry and is also checked numerically.

### 6.3 Joint signed alignment, not separate order strengths

For a block rectangle, insert the fine-cell decomposition (11) into (4):
`W=sum_{i in L,j in R,q} psi_{ij,q}`. Equation (5) becomes

`D_Y=ln E_Q[exp(sum_{i,j,q} psi_{ij,q}) | Y]`.

The components occur **inside the same exponential average**. Their joint
alignment on each fiber matters. Separate means, separate histograms, or
separate component distributions cannot generally substitute for the joint
conditional distribution.

More precisely, for source-component index a define

`F_y(t)=ln E_Q exp(sum_a t_a psi_a) | Y=y`.

Then `D_Y=F_y(1)`, while the first derivatives at zero are conditional component
means, the second derivatives are conditional covariances, and higher
derivatives are joint cumulants. These are derivative orders in an auxiliary
tilt, distinct from interaction-order labels q. The derivative statements are
exact for finite positive laws. A Taylor series at zero is only a local
representation; convergence at t=1 is not presumed.

## 7. Conditioning after reduction: the missing cross-moment

Suppose a later observation C=c has likelihood `e_c(x)=Pr(C=c|x)`, and its
generation is conditionally independent of the channel K given x. Use the same
likelihood for P and Q. Conditioning both laws and then reducing gives

```
(KP^c)(y)/(KQ^c)(y)
  = [E_Q(e_c R|Y=y) / E_Q(e_c|Y=y)] * E_Q e_c / E_Q(e_c R).   (13)
```

This follows by summing the unnormalized measures `Pe_c,Qe_c` through K and
then dividing by their event probabilities. Zeros of the denominator exclude
an unreachable conditioned output. To obtain the new canonical cell, rebuild
its gluing reference just as in (8).

Even knowing both `E_Q(R|Y)` and `E_Q(e_c|Y)` is insufficient. The unnormalized
difference between true conditioning and conditioning the reduced law using
the reference-averaged likelihood is exactly

```
K(Pe_c)(y) - P_Y(y) E_Q(e_c|Y=y)
  = Q_Y(y) Cov_Q(R,e_c | Y=y).                               (14)
```

Thus the missing structure is the alignment of the relational likelihood
ratio with the later context inside the reduction fiber. If e_c is a function
of Y alone, the covariance vanishes and conditioning commutes exactly with
reduction. Zero covariance is also sufficient for a particular comparison.
It is necessary for equality of the unnormalized outputs. Equality only after
normalization is weaker: the two unnormalized measures may be proportional.

For a declared finite context menu, the cross-moments `E_Q(e_c R|Y)` together
with their reference event weights determine every corresponding unnormalized
output, hence its conditional information map. This is an exact menu-specific
retention criterion. A menu containing indicators of every microscopic event
can require the full law. There is no general small representation guaranteed
by the cell geometry.

For repeated reductions X -> Y -> Z with the same transported reference,
`E_Q[E_Q(R|Y)|Z]=E_Q(R|Z)`. Equation (6)'s losses telescope. If the gluing
baseline is rebuilt between stages instead, each baseline change must be
retained explicitly as in (8); the signed correction cannot be discarded.

## 8. A complete soluble example: parity through arbitrary local block maps

Use signs x_i in {-1,+1} and

`p_eta(x)=2^(-m) [1+eta product_i x_i]`, with `|eta|<1`.

Partition the variables into nonempty disjoint blocks B_g, and apply independent
local channels to produce Y_g. Let Q be uniform independent signs, Q_g the
induced law of Y_g, and

`a_g(y)=E_Q[product_{i in B_g} X_i | Y_g=y]`.

Independence under Q factorizes the expectation in (5), proving

```
P_Y(y) = product_g Q_g(y_g) [1 + eta product_g a_g(y_g)].      (15)
```

This is an exact reduction law for every such local block channel. It locates
precisely what survives: the signed conditional block-parity functions a_g.
If one is identically zero the constraint disappears. If each output records
its block parity, every a_g is a sign and the entire likelihood ratio survives.
For at least two blocks, every proper block marginal remains the reference
product; any surviving dependence has pure full-block order in the maximum-
entropy hierarchy of those blocks.

For m=4 and two blocks of two signs, let Y_g indicate that both signs in its
block are +1 (AND after conversion to bits). Then

`Q_g(1)=1/4, Q_g(0)=3/4, a_g(1)=1, a_g(0)=-1/3`,

and the output table is

```
P(0,0)=(9+eta)/16,    P(0,1)=P(1,0)=(3-eta)/16,
P(1,1)=(1+eta)/16.
```

| Input | Input dependence, bits | AND output dependence, bits | Lost, bits |
| --- | ---: | ---: | ---: |
| eta=+0.8 | 0.5310044064 | 0.0475981913 | 0.4834062151 |
| eta=-0.8 | 0.5310044064 | 0.0641391253 | 0.4668652811 |

Every input subset entropy and every input order increment agrees between
these laws. The same channel distinguishes their information strengths after
reduction. Therefore **no transformation rule based only on the original
entropy map, even augmented with all subset entropies and order increments,
can determine the reduced information map in general**.

Using block parities instead of AND gives 0.5310044064 bits at either sign:
the original relation is retained exactly in two bits of output. This preserves
the particular relational comparison, not every microscopic observable.

Conditioning k original variables to signs c_i instead gives a parity law on
the remaining variables with coefficient `eta product_i c_i`; marginalizing
any participating variable erases the relation. These are three exact, sharply
different transformation laws for the same source-order constraint.

## 9. Exact retention for a whole menu of operations

There is a finite-dimensional answer more precise than retaining the full joint
law. Fix a positive reference law nu on the microscopic alphabet and write
`R=P/nu`. Declare a finite menu of contexts e_c and reduction channels K_t;
include the unconditioned context `e_0=1`. Define the functions on input states

```
f_{t,c,y}(x) = e_c(x) K_t(y|x),
V = span{1, all f_{t,c,y}} in L2(nu).
```

Every unnormalized joint output probability is the linear functional

`Pr_P(C=c,Y_t=y) = <R,f_{t,c,y}>_nu`.

Thus two laws give exactly the same joint outputs for this menu **if and only
if** their likelihood ratios have the same orthogonal projection onto V:

```
all menu outputs agree  <=>  Pi_V R = Pi_V R'.                (16)
```

**Proof.** Equality of all outputs and normalization means `R-R'` is orthogonal
to each generator of V, hence to V. The converse follows by taking each inner
product. The fixed normalization coefficient leaves `dim V - 1` independent
linear coordinates. Each nonzero omitted direction in `V intersect 1^perp`
can distinguish positive laws `nu(1+epsilon v)` and nu for sufficiently small
epsilon. Hence these directions are necessary for the declared joint-output
criterion, not merely sufficient.

This gives an exact quotient of signed relational structure by what the menu
cannot distinguish. The projected function need not itself be a nonnegative
density; it is a descriptor from which valid menu outputs are recovered. From
each output law, compute its conditional information map and output-order
hierarchy. To retain **source-order provenance** as well, apply the same menu
projection to every source p_q separately, keeping those labels and any source
order strengths that are to be reported. Projection of P alone need not determine
the nonlinear maximum-entropy projections p_q. The fine gluing reference must
likewise be carried if its contrast and correction are to be tracked.

Enlarging the context menu enlarges V. In the checked four-bit AND example,
the two-output-bit law has rank 4 (three free probabilities). Including the
value of the first input bit raises the joint-output rank to 6. Two positive
input laws indistinguishable by the first menu differ by 0.05 in a joint event
probability under the enlarged menu. A menu that identifies every microscopic
event spans the full space. Small exact closure is therefore a property of
the law representation and the chosen operation menu, not geometry alone.

### 9.1 Explicit signed-coordinate laws for all binary distributions

For uniform product reference nu on m signs, the subset characters
`chi_S(x)=product_{i in S} x_i` are an orthonormal basis. Every law has

```
R(x) = sum_{S subset [m]} theta_S chi_S(x),
theta_empty = 1,   theta_S = E_P chi_S(X).                    (17)
```

These are signed subset moments. Their subset size is **not** the
maximum-entropy interaction order in (11); for example, pairwise interactions
can generate nonzero higher-order moments. They are useful coordinates for
computing transformations, after which Shannon order is evaluated separately.

For independent local block channels, let
`a_{g,S}(y_g)=E_nu[chi_{S intersect B_g}(X)|Y_g=y_g]`. The empty character is 1.
Linearity and block independence under nu give

```
P_Y(y)/(K nu)(y) = sum_S theta_S product_g a_{g,S}(y_g).       (18)
```

This extends (15) to arbitrarily many interacting signed subset moments. Each
moment has an exact image function; different images can cancel or coincide.
The image functions' linear dependencies give the unobservable directions in
(16). A feature may disappear completely under one block map and survive under
another. The representation costs up to 2^m coefficients in general.

For conditioning a set J of input variables to signs c, let T be a subset of
the remaining variables. Direct substitution and normalization in (17) gives

```
theta_T^(c)
  = [sum_{U subset J} theta_{T union U} chi_U(c)]
    / [sum_{U subset J} theta_U chi_U(c)].                    (19)
```

The denominator is `2^|J| Pr_P(X_J=c)` and must be positive. Formula (19)
shows exactly which signed source components combine into a conditioned
component, including their signs. Formula (18) then reduces it. Reversing
these operations requires the cross-moments in (13), unless the context is
already retained. These are explicit signed-coordinate transformation laws;
conflating their moment degree with Shannon interaction order would lose one
of the layers they are intended to preserve.

## 10. What this establishes and what to pursue next

The information map has exact rules under conditioning, lossless grouping,
and lossy local block reduction. The necessary structure for an output law is
the fiber-averaged **likelihood ratio**, with the transported reference; full
retention requires its constancy on fibers. Later conditioning additionally
requires its cross-moments with the context likelihoods. Original interaction
orders can be tracked through the projected hierarchy, while output orders are
recomputed on the reduced variables. Their mismatch is part of the map. For a
declared finite operation menu, (16) identifies exactly which signed directions
must survive; (18)-(19) implement the transformation in a complete binary basis.

The most focused next theorem is to characterize families of signed interval
functions and block/context operations that close on a small representation.
Equation (15) proves one such closure for a single parity interaction under
local block channels. Equation (18) extends the exact representation to several
constraints, but can require exponentially many coefficients. Determine when
the spaces in (16) remain small under repeated permitted operations, and when
new contexts force them to expand. This tests the structural seam directly, without
installing a forecast objective or supplying field dynamics to make a toy work.

## 11. Verification and prior mathematics

Run `python3 2031/check_information_map_transforms.py`. Results are in
[information-map-transforms-results.json](information-map-transforms-results.json).
Checks cover 25 positive four-variable conditioning laws; 20 six-variable
rectangle laws with 40 local stochastic channel cases; 20 joint conditioning/
reduction cases; iterated reduction; a support-zero case; eight positive
four-variable maximum-entropy hierarchies via iterative proportional fitting;
pure interaction orders; order changes under conditioning; a latent pairwise
star; negative transported order shares; the two explicit parity channels;
15 positive binary laws for the signed-basis reduction and conditioning laws;
and an exact rank comparison with a newly distinguishable context event.
Population tables are enumerated, not sampled. The algebraic proofs establish
the identities; numerical checks exercise independent probability-table and
projection calculations. The largest direct pointwise residual in this run is
about 1.2e-15 nats; order projections use finite numerical tolerances.

The KL chain rule, contraction under lumping, and maximum-entropy projection
geometry are established information theory. See
[Csiszar and Shields, sections 3-4, especially Lemma 4.1](https://www.renyi.hu/~csiszar/Publications/Information_Theory_and_Statistics:_A_Tutorial.pdf)
and [Amari, sections III-IV](https://people.csail.mit.edu/jrennie/trg/papers/amari-ig-hierarchy-01.pdf).
The interval relation is connected to the
[information lattice, sections 2-2.2](https://arxiv.org/html/2105.11206v4).
S1 supplies the particular endpoint-restricted hierarchy used here. The present
contribution is the explicit assembly, retention criteria, distinction between
source and output order, and worked obstructions in the Obelisk interval
representation. No novelty or empirical-performance claim is made.
