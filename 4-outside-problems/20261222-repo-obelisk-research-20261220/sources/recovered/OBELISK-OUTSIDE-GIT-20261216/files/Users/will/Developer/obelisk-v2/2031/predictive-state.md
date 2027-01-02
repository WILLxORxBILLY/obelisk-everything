# Theory toward the 2031 vision

Research note, 2026-11-16. Candidate mathematics; no canonical amendment and no claim of novelty.

## Direction and provenance

The working destination is a model that learns which microscopic details matter,
derives a usable collective law, and changes scale without losing information
needed for prediction. The historical source is the assistant's proposed vision
in the archived **Turn 25**, dated 2026-11-13, following the user's “tldr”
([source V1](archive/README.md#source-keys), retrievable with
`python3 2031/archive/archive.py show V1`).
That proposal also names regime detection, intervention simulation, transfer,
and signals that survive multiple representations. Its 2031 date is a research
horizon, not evidence that these capabilities will exist.

The current authority is [state](../canon/state.md), especially §§2.3, 3.2,
4.3 and 4.4. Configuration need not be sufficient; trace can affect later
transitions; complete state is sufficient but need not be minimal. Nothing in
that canon supplies a finite state space, an observation law, or controlled
dynamics. Those are explicit assumptions below. Historical proposals are used
to choose a research question, not imported as axioms.

**The immediate question:** which distinctions in complete state can a model
discard while preserving a declared forecast under the actions we intend to use?

This connects the [frontier's](../FRONTIER.md) acquisition questions to future
response relevance. Recovering an association is useful only if it preserves a
distinction that matters to the selected future response.

## A finite, controlled realization

Declare a finite complete-state set `X`, a finite action set `U`, and a transition
matrix `P_u(x,x')` for each action. These are discrete-time research assumptions.
Let `g:X→Y` be a deterministic target reading, and `q:X→Z` a proposed summary,
with `Z=q(X)`. Configuration is a separate map `c:X→C`.

An exact autonomous summary must satisfy both:

1. **Target preservation:** `g = ḡ ∘ q` for some `ḡ`.
2. **Transition closure:** whenever `q(x)=q(x̃)`, for every `u,z'`,

   `Σ_{q(x')=z'} P_u(x,x') = Σ_{q(x')=z'} P_u(x̃,x')`.

These are restrictions on a declared model, not deductions from the cone.

### Proposition 1: exact closure and its scope

The two conditions are necessary and sufficient for a single summary transition
law `P̄_u(z,z')` and target map `ḡ` to reproduce the summary and target path laws
from every initial complete state, under every policy using only the observed
summary history and its own randomness.

**Proof.** Necessity follows by considering the target at time zero and the
summary distribution after one fixed action from any two states in one fiber.
For sufficiency, define `P̄_u` by the displayed sum, which is independent of the
representative. Conditional on any summary history and its next action, every
compatible complete state gives the same next-summary distribution. Averaging
over those states leaves that distribution unchanged. Induction gives all finite
summary path laws, and composition with `ḡ` gives the target path laws. ∎

The policy restriction matters: an action selected using hidden complete state
can reveal extra information. Also, preserving one target at one horizon can
require less information than preserving an autonomous summary process. This
proposition deliberately asks for the latter, stronger property.

### Corollary: a constructive smallest exact summary

Start with the partition into equal values of `g`. Repeatedly split a block if
two of its states have different transition probabilities into any current
block under any action. Stop when no split occurs.

This terminates on a finite set and gives the coarsest target-preserving closed
partition, unique up to labels. To see minimality, any closed target-preserving
partition refines the initial partition. If it refines a current partition,
its within-block equality of transition probabilities also holds into each
union of its blocks. It therefore refines the next split. Induction establishes
the claim at termination. This is a model-based construction: it assumes the
transition matrices are known. It is not an estimator from limited data.

## Why intervention and trace change the answer

Let `X={(c,m): c,m∈{0,1}}`, where `c` is configuration and `m` is a retained
trace bit. Set `g(c,m)=c`. Declare two deterministic actions:

- `hold`: `(c,m) ↦ (c,m)`;
- `release`: `(c,m) ↦ (c XOR m,m)`.

With only `hold` available, `q(c,m)=c` is an exact summary. With `release`
available, the states `(0,0)` and `(0,1)` have identical configuration and
different next targets. The same is true of `(1,0)` and `(1,1)`.
The coarsest closed target-preserving partition therefore has two blocks under
`hold` alone and four under both actions.

This supplies a precise failure mode for a proposed 2031 simulator: a summary
can predict perfectly under its passive operating conditions and fail under a
new intervention. A causal claim additionally needs evidence that the declared
action kernels describe actual interventions. The algebra supplies no such evidence.

Here the trace is necessary for the release forecast. Conversely, append a bit
`n` that neither changes the target nor affects transitions of `(c,m)`. Detecting
`n` adds no predictive value for this task. Detectability and relevance are
separate obligations.

## Acquisition is an additional requirement

A summary of complete state need not be recoverable from available readings.
Let `H` be a finite-valued transcript available before the forecast, and let
`B(h)={x: Pr(X=x,H=h)>0}` under a specified preparation and observation protocol.
Exact recovery almost surely by a function `f(H)=q(X)` is possible
on that support if and only if `q` is constant on each nonempty `B(h)`.

**Proof.** A single transcript forces a single output of `f`; hence all compatible
states must have the same summary. Conversely, assign that common summary to
each supported transcript. ∎

In the example, a current-configuration reading leaves both trace values
possible. It cannot recover the four-state summary. If the model permits a
release probe and retains both configurations, `m=c_before XOR c_after` becomes
available, but the probe also changes configuration. A real acquisition design
must account for that change, noise, elapsed time, and its cost. A posterior over
hidden state can support prediction without exact recovery; it is a different
candidate summary whose closure and size must also be established.

## Approximate closure with an explicit error budget

For distributions on a finite set, use `TV(p,r)=½Σ|p-r|`. Suppose the target is
preserved exactly and a chosen macro kernel satisfies, uniformly in `x,u`,

`TV(q_*P_u(x,·), P̄_u(q(x),·)) ≤ ε`.

Then, from matching initial summaries, the true and macro **path** distributions
through `T` transitions differ in TV by at most `min(1,Tε)` under a shared
summary-history policy. Consequently any `[0,1]`-valued loss on the target path
has expected-value error at most this amount.

**Proof.** While the histories agree, couple the policy randomness so the actions
agree. The conditional true next-summary distribution is a mixture over hidden
states in the current fiber; convexity preserves the ε bound. Couple that
mixture to the macro transition with mismatch probability at most ε. A union
bound over the first mismatch gives `Tε`. Bounded-loss error is bounded by TV. ∎

The bound assumes a uniform guarantee, including under the allowed actions.
Average training error is insufficient. Estimation error, observation error,
and model error must be controlled separately before this becomes an empirical
forecast guarantee. The bound can also become uninformative at long horizons.

## What portability and model agreement must establish

For two domains `d=1,2`, declare separate state maps `q_d:X_d→Z`, compatible
action meanings, target maps, and kernels. If both projected kernels are within
`ε_d` of the same macro kernel and both targets factor through the same `ḡ`,
then matched initial summaries and a shared summary-history policy give target
path distance at most `min(1,T(ε_1+ε_2))`, by the preceding bound and the triangle
inequality. For differing initial summary distributions, add their TV distance.

This is a conditional definition of transferable predictive structure. Shared
notation or similar plots do not establish its premises. Learning the maps and
checking them in a second domain remain research tasks.

Agreement between models alone has no comparable guarantee: two models can
both predict a certain zero when the target is certainly one. Their disagreement
is zero and both are wrong. Disagreement is a candidate diagnostic to test for
regime warning, not an invariant warning signal supplied by this mathematics.

## Mean closure, predictive law and the price of a summary

The investigator sequence adds an important choice of target. An autonomous
equation for a mean does not necessarily close the law of future observations.
For a minimal example, let two hidden preparations have future responses
uniform on `{-1,+1}` and `{-2,+2}`, respectively. Both means are zero; their
variances are 1 and 4, and their laws have TV distance 1. Any summary merging
the preparations predicts the mean exactly but cannot predict both laws. A
single forecast has worst-preparation TV error at least `1/2`, by the triangle
inequality. A hidden variable can matter through future noise rather than drift.

This motivates a task specification before selecting a dimension:

| Forecast task | What must the summary preserve? |
|---|---|
| One expected response | The corresponding conditional mean. |
| One future distribution | The whole declared conditional law at that time. |
| A finite collection of future observations | Their joint law, including temporal covariances. |
| A continuously observed path | The path law in a declared metric, a stronger and potentially much more expensive demand. |
| A reusable controlled simulator | The target and transition closure under its allowed policies. |

The number of real coordinates, their stored precision in bits, and the number
of observations needed to acquire them are separate budgets. A small theoretical
state need not be cheaply measurable. The [adaptive-acquisition note](adaptive-acquisition.md)
develops this distinction, and the [memory note](memory-and-mediated-relations.md)
shows how one static association can hide many dynamic response modes.

## Dynamically generated approximate sufficiency

The archived investigator's turns 3–11 study a more ambitious possibility:
dynamics can suppress the influence of discarded state on a chosen future
observable after a positive waiting time. The useful principle is to control
that influence quantitatively, even when exact finite-state closure fails.

For one-dimensional symmetric exclusion on a periodic lattice, the sequence proposes a spectral
encoder and a Gaussian future predictor, with a later smooth-test error bound
of the form

```text
C_(J,L,T) [N^(-1/2) + log(2+N)/N + b
           + exp(-c K² τ)/K² + 1/(NK)].
```

In this source model, `N` is system size, `K` the retained spectral cutoff,
`b` quantization resolution, and `τ>0` a waiting time. The target is a fixed
finite collection of future slow-mode observations, and constants can depend
on that selection and horizon. This is the historical candidate bound from
[P1, turn 11](archive/README.md#source-keys), not a newly certified theorem.
The bound averages conditional smooth-test error at the observation time under
the preparation law; it is not a pointwise guarantee for every observed
microscopic configuration.

The current [SSEP review](geometric-dynamics-investigation.md#10-the-recovered-ssep-result-what-can-actually-be-used)
retains an exact covariance identity and checks counterexamples, but leaves
uniform heat-kernel constants, the full multitime Gaussian comparison and
quantized decoder estimates unverified. Those obligations stay attached to
the bound. A fixed finite-system law and a nondegenerate Gaussian law have
TV distance 1 when the former has finite support; a smooth-test approximation
therefore cannot be substituted into the `Tε` TV guarantee above.

The immediate research use is a pattern to test: fix a target, metric, waiting
time, action family and admissible preparations; bound the discarded modes'
effect; then measure encoding and acquisition costs. It does not yet supply an
optimal encoder, a general conservative-system theorem, or a dynamically
reusable controlled state. Reduction must account for any history dependence
introduced by eliminating hidden coordinates, together with prediction and
memory costs.

## Work selected by the 2031 destination

| Work | Deliverable | Failure that would be informative |
|---|---|---|
| Specify a future response and allowed actions | A forecast task, horizon, loss, and action semantics | The proposed relational reading has no added predictive value |
| Find the necessary state distinctions | Exact partition for a finite realization; approximate closure bounds for reductions | Trace cannot be compressed to the proposed summary |
| Acquire those distinctions | Observation protocol with noise, disturbance, budget and deadline accounted for | Necessary state distinctions remain observationally indistinguishable |
| Learn a compact effective law | A complexity penalty and prospective comparison with configuration-only and history-aware baselines | Compression saves no cost at matched predictive error |
| Change representation and domain | Explicit maps to a common summary, with measured transfer error | A seemingly shared structure fails outside its fitted domain |
| Test interventions and warnings | Held-out actions; predefined event, lead time, false alarms and forecast loss | Passive accuracy or model agreement does not survive the test |

For [Experiment 01](../lab/exp01_two_field_boundary.py), the concrete next
question is whether its acquired contrast retains the state distinctions needed
for a specified future response, across its allowed writes and continuations.
Its declared burst law supplies a place to investigate this; the present note
does not certify that law or the experiment's results. Compare contrast-only,
configuration-only, accessible-history and full-state predictors under matched
budgets, and retain the generic comparator required by FRONTIER §E.

The geometry-specific question is where the cone actually constrains the
transition or acquisition law and improves this tradeoff. None of the results
above uses cone geometry; every one has a generic finite-system counterpart.

## Verification

Run `python3 2031/check_predictive_state.py`. It exhaustively enumerates
the 15 partitions of the four-state example, checks the claimed coarsest
partitions, demonstrates the acquisition obstruction, and checks a stochastic
ε=1/8 example against the path-error bound for all action strings through six
steps and all four initial states. It also checks the equal-mean/different-law
example above. Arithmetic uses exact rational numbers.
These finite checks support the examples; the general results rest on the proofs
above. No empirical data, new field law, or forecast of 2031 is validated here.

The corollary's partition refinement assumes known kernels. For a data-side
estimator, see [spectral predictive state](spectral-predictive-state.md). It
recovers the same 2/4 split as a Hankel rank from action–observation
probabilities alone, and it gives an example where the linear predictive state
is strictly smaller than any closed partition.
