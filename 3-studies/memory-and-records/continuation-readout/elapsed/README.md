# Elapsed distinction and the probability of order

[Lean source](Probe.lean) · [Axiom checks](probe.log) · [Independent enumeration](arithmetic.log) · [Prior return refinements](../refinements/README.md)

**Claim under audit.** The anonymous interaction and consistency under erasing all completed return tests determine a unique law on raw changes, without a bound on relative weights.

**Verdict — refuted.** Change rates 1/4 and 1/2 pass, give the same structural reading including both complete clock functions, and disagree already on the next event. They also pass the stronger condition of reusing the same suffix law after every return. There is, however, a unique conditional distribution on the order of the returns once both counts are fixed.

## The experiment

An adjacent ordered pair of the [three-position exchange](../actual/Native.lean) acts, and the event reports 0 for unchanged or 1 for changed. An unchanged interaction is taken to be reportable. The [future language](../future/Futures.lean) has two states. A path P permits 0 to P and 1 to T. The triangle T permits only 1 to P. Start at P. An anonymous return is a finite history ending back in the same class of possible futures. Its unique spelling uses A = 0 and B = 11. In the Lean code a Boolean word x spells those return letters, while pack x is the raw change word. The evolution does not supply a stored history or a probability measure.

A candidate law gives nonnegative real masses to finite prefixes, with root mass one, ordinary splitting and zero on illegal words. Full support means every legal prefix has positive mass. Erasure means that inserting and summing a finite exhaustive return test before any future suffix preserves its mass. This is an additional condition on the candidate law. It is stronger than forgetting a label. The prior proof [eraseExactly](../refinements/Probe.lean#L746) shows that it is equivalent to swapping adjacent A and B anywhere in a sequence of returns, with an arbitrary trailing raw suffix. No numerical bound or assumption of independent returns enters this equivalence.

## Which events add a distinction?

Given a legal event, ask whether *another report was possible there*. This can be computed from the current shape. The indicator is one at P and zero at T. Every full-support candidate law gives strictly smaller prefix mass after exactly these events. To prove this, split the prefix into its two children. Mass decreases strictly precisely when the unchosen child has positive mass. Full support identifies that condition with legality. This establishes the excluded-alternative count without selecting a probability law.

There is also a difference in the opportunities for the next contact. The compulsory T to P event restores the possibility of 0. A direct P to P event excludes an alternative, yet leaves the next possibilities unchanged. In [forcedChangesMenu](Probe.lean#L31) these conclusions use the guarded continuation theorem. Counting state changes is a third convention. It can also be expressed by the two counts below on complete returns.

Let N be the number of contacts and K the number of events excluding a possible alternative. For a completed history with a direct returns and b excursions,

    N = a + 2b       K = a + b       a = 2K − N       b = N − K.

In particular N−K counts compulsory transitions. A local clock assigning one to a branching event and fee c to a compulsory event reads K + c(N−K). Every additive real time on completed return words has the form a T(A) + b T(B). No local history storage follows from this classification. Each increment can be recognized as it happens. The final state P can be reached after arbitrarily many increments.

## What the two counts force

For completed x,y, the following statements are equivalent.

1. They have the same N and K.
2. They contain the same multiplicities of A and B.
3. Every additive real clock on return words agrees on them.
4. Every coherent full-support erasure law assigns equal mass to h x w and h y w for every completed prefix h and every raw suffix w.

The first three follow by solving the two integer equations and applying additivity. Equal multiplicities imply a permutation. Every adjacent exchange preserves the weight even in context, so the fourth follows. For the converse take two admissible witness laws. The half-rate law reads the mass as 2 to the power −K. The law of rate (3−√5)/2 reads the mass as r to the power N with r = (√5−1)/2. Both bases are strictly between zero and one, forcing both counts to agree. Their use as separating examples requires no selection rule. See [exactInvariant](Probe.lean#L126) and [allTimeSame](Probe.lean#L154).

Thus within a given attainable class (N,K), all the choices of N−K excursion positions among K slots have the same weight, even with the same surrounding observations. Dividing by the total for this finite class gives the uniform conditional law whenever that total is positive. This last counting formulation is a written corollary. The Lean proof directly checks the equivalence and the binary schedule version below.

The [recovery proof](Probe.lean#L183) takes all surrounding responses under all admissible models as the target. An additional record works exactly when equal tags imply equal count pairs. One attaining decoder puts all the direct returns before all the excursions. Neither coordinate alone suffices. A single integer could encode the pair. The minimality statement concerns distinctions, not the number of physical registers. Conversely [rateRepair](Probe.lean#L229) grants the entire clock map and the full support of histories, groups and suffixes. On the reusable family R(p), recovery of the numerical law still requires a tag injective in p. The single real u(1) attains this lower bound.

## A fair bit without a chosen rate

Group consecutive returns in disjoint pairs. Keep AA and BB as ties, and call either AB or BA a tick. The two orientations give 011 and 110. Each costs three contacts and two branches. The tick definition, starting alignment and retained order reader are choices.

Fix any finite schedule of ties and ticks, retaining the identities of ties. For any completed prefix and any raw suffix of positive joint schedule mass, each of the 2^m possible orientation strings for m ticks has conditional probability 2^(−m). Each orientation change is a permitted adjacent exchange. The [Lean proof](Probe.lean#L272) verifies distinctness, invariance and normalization. The underlying sequence can be dependent. This conditions on a finite schedule and makes no assumption that it is ever observed. The disjoint pair convention is the classical von Neumann extraction procedure for independent biased bits discussed by [Peres (1992)](https://doi.org/10.1214/AOS/1176348543). Here the exact finite conditional claim is proved directly from the earlier return erasure condition. No priority claim is made.

For the reusable family the probability of a tick in one pair is 2p(1−p). After n pairs the no-tick probability is (1−2p(1−p))^n and converges to zero at each interior rate. The [deadline theorem](Probe.lean#L473) rules out any universally fair deterministic labeling of an exhaustive finite return tree. For its all-direct leaf of length n, choose p = 1/(4(n+1)). Bernoulli's inequality makes that leaf alone heavier than one half. Under erasure alone, even full support allows the half mixture of rates zero and one half. At every finite horizon the all-direct prefix retains at least half the mass.

[readerRepair](Probe.lean#L419) distinguishes three live states at return boundaries for this reader, namely empty, A pending and B pending. Each has a different future output trace, and all three occur with shape P. The given transition and output functions attain this minimum. Pairing requires memory beyond the erased shape. This is a limit on this particular reader, without a claim that every possible fair extractor has the same state cost.

[calibration](Probe.lean#L327) tests a possible extra principle. At each return context require the odds of B versus A to equal the odds of AB versus BA. The latter are one by erasure. Full support allows cancellation, giving the half law at every return and thus on all raw words. The new premise equates two different experiments. It is not forced by erasure and supplies the calibration itself.

## Verification and dependencies

Self-review of the [hashed sources](sources.sha256). The two-count classification, direct recovery lower bounds and decoders, conditional order theorem, finite deadline obstruction and persistent-tie witness passed Lean. Unconditional uniqueness failed. Calibration is conditional. Physical realization of a persistent register by the three-position table remains unavailable. No claim is made for arbitrary systems, unreported contacts, independent sampling, actual scheduling or physical time.

Run `bash replay.sh` here. [inputs.sh](inputs.sh) checks the previous study sources one file at a time under Lean 4.36.0 and replays their receipts, including all 61 results of the last study. [canon.log](canon.log) and [signatures.log](signatures.log) record the topic and rival checks. The probability matches concern a separate commutator fixture and six-site leakage. The former was replayed and the latter supplies no executable there. The graph-weight adversary was also replayed. No Lake build or change to either main checkout was required.

[check.py](check.py) traverses graph moves directly. It checks every bit word of length at most 12 for completed returns, and every tie and tick schedule through six pairs for one dependent mixture with a fixed trailing excursion. Deadline samples include n = 1000. The all-depth conclusions rely on Lean, independently of these finite checks.
