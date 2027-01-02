# Minimum viable boundaries for Shannon binding

Research capture, 2026-11-17. Candidate constructions above canon. The central
proposal is to begin probabilistic investigation with a small operational
distinction, then acquire further distinctions as needed. A complete semantic
model of the domain need not precede the first useful separation.

The Sociophysics frontier session (a file outside this repository:
`/Users/will/Developer/turn-master-1/history/SOCIOPHYSICS_FRONTIER/record/sociophysics frontier.md`, line 687)
develops this through negative specification, an initial orientation, an
“interesting coin flip,” and finally a “minimum viable boundary.” Its ending
reconnects the proposal to acquisition through an ordered boundary-query
record. That sequential mechanism already has formal treatment in this
repository; the bootstrap question is what can be established before its
candidate state and query models are fully supplied.

## The initiating distinction

The pivotal statement is: “it is simple the defining of the universe of
probabilities. the minimum viable boundary.” Earlier, the founder asks for
“at least one bit of negation with respect to A.” These concern the first
distinguishable alternatives on which a probability description can operate.
They do not require the initial distinction to contain the completed field law,
metric interpretation, semantic model, or acquisition policy.

A concrete starting object is a recognizable rejection test

`r(x) in {0,1}`, with `r(x)=1` meaning certified incompatibility.

Its two classes are **rejected** and **not yet rejected**. The latter can remain
richly unresolved. On a declared input domain Ω, the event `E={x:r(x)=1}`
generates the four-set event algebra `{empty, E, Ω\E, Ω}` when both classes are
nonempty. This supplies a finite initial observable description even if Ω is
infinite. Alternatively, the two observable outcomes can be specified abstractly
before selecting a detailed underlying realization.

The session also gives a second entry: choose an unresolved, observable binary
question. The negative-witness route contributes a constraint; the question
route contributes a measurement to resolve. Both can initialize a finite
description. Neither forces equal probabilities. A fair prior is an optional
choice after the distinction has been established.

This corrects the emphasis of the recent fair-bit discussion: declaring
`P(B=A)=P(B=not A)=1/2` already assumes the binary frame whose construction is
at issue here. The substantive opportunity is establishing that frame cheaply.

## Initial orientation through exclusions

The source principally discusses excluding configurations incompatible with a
fixed A. The current question also suggests excluding candidate interpretations
of A. Those can be organized as two levels of one candidate construction:

- A rejection rule removes configurations within a proposed interpretation.
- An observed contradiction removes proposed interpretations or bindings.

The canonical A remains fixed; the second level concerns our unresolved account
of its operational binding. Let H be such a candidate family. After witnesses
`e_1,...,e_t`, retain

`H_t = {h in H : h is consistent with every e_i}`.

Suppose the next operation needs only an orientation `o(h)`. That orientation is
settled as soon as `o` is constant on `H_t`, even if many interpretations remain.
For example, candidates `(direction, mechanism)` can have two possible
directions and an arbitrarily large family of mechanisms. A witness that rules
out one direction settles the orientation without selecting any mechanism.
The witness must actually distinguish the directions; a symmetric exclusion
will leave them both possible.

This is the strongest reconstruction of the proposed saving: determine only
the distinctions needed to orient the next operation. Full reference
identification can be deferred. It is an application of target-specific
identification, rather than a claim that one witness determines every axis.
The session's suggestion that negative tests may be cheaper than a complete
positive model is especially relevant when short contradiction certificates
are available.

## A quantitative Shannon connection for exclusion

The following calculation develops the source's proposal; it is not a formula
already stated in that session. Let π be a prior on candidate interpretations
or configurations, and let C be the surviving event with `π(C)>0`. Hard binding
by a justified constraint gives

`π_C = π(. | C)`.

For finite candidates, and more generally when this conditioning is defined,

**`KL_2(π_C || π) = -log_2 π(C)`.**

On C, the likelihood ratio is the constant `1/π(C)`, which proves the identity.
If the exclusion removes half the prior mass, the conditioned law is one bit
of KL from the original law. For a uniform finite prior, this also equals the
decrease in Shannon entropy. For a nonuniform prior, the entropy difference
need not equal that KL or even be positive.

Successive nested survivor sets `C_0 ⊇ ... ⊇ C_t`, starting at the whole prior
space, give additive log survival ratios:

`-log_2 π(C_t) = sum_i -log_2 π(C_i | C_(i-1))`.

This gives a precise candidate meaning to acquiring orientation by successive
exclusions. The information comes from justified constraints or observations;
renormalizing a law does not supply their evidence. Noisy evidence should
generally reweight candidates rather than delete them with certainty.

## Exclusion can establish relationships before semantic interpretation

A small example captures the connection to the higher-order seam work. Begin
with three fair independent formal bits and rule out the four assignments
with odd parity. Under the conditioned uniform law, the four survivors are

`000, 011, 101, 110`.

Each individual bit remains fair. Each pair remains independent. Yet the third
bit is determined by the first two, and joint entropy has fallen from three
bits to two. The binding contributes one bit of relational constraint without
changing any one-bit or two-bit marginal law. The bits need no domain-specific
names for this relation to be defined.

For the interval representation, write `X_i=(-1)^B_i` and cumulative signs
`Z_j=product_(i<=j) X_i`. The constraint becomes `Z_3=+1`: an interval-wide
relation becomes an endpoint condition. This is a concrete link between
negative specification and [interval acquisition](interval-acquisition.md).
Here the parity rule is supplied. Discovering an unknown rule is additional
work; the example shows what a binding can organize once acquired.

## The walk already has a formal sequential treatment

The signal-bearing sequence is not a newly discovered gap in the repository.
The original "Rotating polarity and the staircase theorem" report (a file outside this repository:
`/Users/will/Developer/turn-master-1/history/CODEX_SHARES/cone/record/files/research/rotating-polarity-staircase-2026-11-15/REPORT.md`, line 239)
defines consistent-state sets after a transcript and proves an exact adaptive
decision-tree recurrence. Its information-accounting section gives the
successive conditional information terms and the growing transcript filtration
`sigma(T_0) ⊆ ... ⊆ sigma(T_k)`.

The active [adaptive acquisition note](adaptive-acquisition.md) carries this
forward. Its angular example establishes logarithmic adaptive query depth
against a linear fixed-query requirement in the specified persistent-angle
experiment. Its address example proves that early answers can have zero
immediate target information while selecting the useful later query. The
executable [Transcript](../math/py/obelisk_run/contract.py) and
[runner](../math/py/obelisk_run/runner.py) preserve ordered observations and
feed that history into subsequent decisions.

[Shannon seams section 6](shannon-seams.md#6-repeated-seams-and-higher-order-consequences)
also accounts for errors over whole sequential path laws:

`KL_2(P_path || Q_path) = sum_t E_P[epsilon_t(H_t)]`

for its specified conditional interval approximation. This is distinct from
an acquisition advantage, but it already makes history and the sequence of
seams explicit.

The session's final correction should therefore be preserved as an instruction
for interpreting the proposed mechanism: evaluate the ordered, contextual
boundary-query record and its useful retained summary. An isolated normalized
cone point need not contain the information accumulated by that procedure.
The query model matters: a single persistent object, retained readings from
one episode, and independent fresh samples support different relationships.

## Existing fold paths and the entropy atlas

The [small-fold construction in geometric dynamics](geometric-dynamics-investigation.md#143-a-tree-of-small-folds-reconstructs-the-finite-law)
is a second explicit sequential construction already in the active repository.
Given a finite law and partition tree, it retains branch masses and orientation.
A leaf probability is the product of conditional branch probabilities along
its path. Its equations (14.3)–(14.5) decompose entropy and relative entropy
over the tree and identify the exact information discarded below a pruning.
Thus path-based reconstruction, orientation retention, and pruning costs are
already formal objects here, alongside the adaptive-query transcript.

The later supplied entropy-atlas summary (a file outside this repository:
`/Users/will/.codex/attachments/75e57c30-39e0-4cd0-8a03-024b51c08add/Pasted text.txt`)
provides a complementary interval reconstruction claim. With
`kappa_ij=I(U_i:U_j | U_(i+1:j-1))` and
`R_m=sum_(j-i>m) kappa_ij`, it states

`R_m(rho)=D_2(rho || sigma_m)+R_m(sigma_m)`,

where sigma_m maximizes entropy among global quantum states matching rho's
interval density matrices of length at most m+1. For a finite-dimensional
full-rank rho, the identity has a short derivation: define the Markov entropy

`S_M,m(tau)=sum_j S(U_j | U_(max(1,j-m):j-1))_tau`.

The conditional-information chain rule gives
`R_m(tau)=S_M,m(tau)-S(tau)`. Matching the local density matrices makes S_M,m
equal for rho and sigma_m. Maximum-entropy optimality gives
`D_2(rho || sigma_m)=S(sigma_m)-S(rho)`. Subtracting the two expressions for
R_m proves the identity, and nonnegative conditional mutual information gives
`D_2(rho || sigma_m)<=R_m(rho)`.

For the classical finite-memory chain, the residual R_m of the reconstructed
law vanishes. This is the cutoff specialization of the exact frontier identity
already in [Shannon seams section 4](shannon-seams.md#4-a-geometric-cut-has-an-exact-information-price).
The quantum statement requires local density matrices, not merely their
entropies. The supplied summary's numerical-run counts remain reports from
that source; its linked sandbox package was not supplied with the text.

This supplies a coherent proposed composition: initialize the observable
boundary, acquire a contextual sequence of distinctions, retain signed or
state-valued records, and use the resulting information atlas to price a
reduction. The query transcript, partition tree, and interval atlas are
different constructions. Their composition must specify how observations
provide or estimate the laws and local states used by the recovery formulas.

The cited [information-lattice work](https://arxiv.org/abs/2105.11206) organizes
quantum information by location and scale. The cited
[kinematic-space work](https://arxiv.org/abs/1505.05515) defines an auxiliary
Lorentzian geometry using conditional mutual information. In the proposed
interval coordinates, `b=1-r`, `a=h`, so an interval metric
`g db da` becomes `-g dr dh`; coordinate directions varying one endpoint are
null when the metric is nondegenerate. This is an interval-space interpretation,
not a claim that the two projection arms are physical light rays.
The supplied CFT expression `g=c/(3L^2)` uses natural-log entropy; expressing
the same entropy in bits divides that coefficient by ln(2).

## What the matrix correspondence contributes

The session's matrix map has eigenvalues `D+r` and `D-r`, with `D=1-h`, so
matrix positivity coincides with `r<=D`. For `D>0`, trace normalization retains
`r/D` and angle while identifying common contraction rays. This supplies a
structural representation in which scale can be separated from normalized
state.

The apex is the zero matrix and cannot itself be trace-normalized. Binding
could supply a selected limiting ray or family of rays. The substantive idea
is a boundary condition selected by reference information, not normalization
of zero. Likewise, a signal-bearing walk must change observable relationships
or its boundary record; common contraction alone leaves the normalized state
unchanged.

This correspondence can support the instrument without requiring every
observation in its transcript to fit into a single normalized matrix.

## The research opportunity that remains

The larger sociophysics arc seeks the smallest effective description sufficient
for a specified future question. The minimum-boundary proposal supplies a
possible beginning for that process: establish a cheap distinction, reject
incompatible interpretations, acquire only the orientation needed to choose
the next query, and refine the retained description when new distinctions
matter.

Existing staircase results assume supplied candidate states and query response
rules. The open extension is to acquire enough of that structure incrementally
to execute useful steps before a full model is available. Its value would be
measured by the cost of initial orientation and subsequent useful prediction,
including the cost of discovering the rejection tests. This is the connecting
problem between the source's minimum viable boundary and the repository's
existing sequential acquisition machinery.

## Source passages to preserve

All locations below refer to the supplied Sociophysics frontier session:

| Passage | Contribution |
|---|---|
| Lines 18–28 and 492–510 | Discover the smallest sufficient description and the coarse map itself. |
| Lines 687–716 | Negative specification, partial rejection, and deferred interior modeling. |
| Lines 726–746 | A reference anchored through counterexamples and unresolved orientation. |
| Lines 811–838 | One certified distinction as the initial operational foundation. |
| Lines 842–872 | Constraint-led and question-led initiation. |
| Lines 876–886 | The founder's minimum viable boundary formulation. |
| Lines 895–916 | The conversational error of demanding the completed theory at initiation. |
| Lines 983–996 | Signal in the trajectory and its boundary-crossing record. |
