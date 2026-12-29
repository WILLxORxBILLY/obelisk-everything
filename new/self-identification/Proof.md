# What can the expression infer from its own comparisons?

[Study](README.md) · [Proof of the earlier F22 reduction](../visibility/README.md#three-ranks-replace-the-search-through-futures) · [Exhaustive checks](audit.py)

## 1. Complete state and internal evidence

Let x be a finite binary profile, B the alternating comparison form and ρₐ(x) = B(a,x). Work modulo zero comparison rows. On this quotient B is nondegenerate by [F8](../active-existence/sources/spec/F8.md). All ranks concern comparison rows. The proof also works in redundant coordinates by taking annihilators of row families in the input space.

A complete deterministic carrier record C with equal outputs and equal successor records whenever C(x)=C(y) satisfies

    C(x) = C(y)  ⇒  Qₓ(w) = Qᵧ(w) for every continuation w.

Induct on w. The empty case is equality of outputs. For a first action use equality of successor records and the induction hypothesis. Partial operations also require equality of permissions before each update. Thus the F22 projection factors through C. This statement quantifies over potential responses. Evaluating that projection and retaining a separate label never enter the argument. See OwnState.carrier in [SelfRecord.lean](SelfRecord.lean).

For self-testing, give an unknown profile x and a family S of fixed marks to a common comparison expression. It may reuse the target, compare it with itself, and form arbitrary finite profile terms using other, turn and produce. Boolean postprocessing is permitted. For two inputs x,y, equality of every such comparison is equivalent to

    ρₛ(x) = ρₛ(y) for every s in S.

The forward implication uses the individual comparisons. Conversely all initial pairwise comparisons agree. The diagonal always vanishes. The same expression builds matching linear combinations of the input and marks in both cases. At a turn or production the controlling comparison agrees by bilinearity, so the same branch and coefficients are taken. The resulting table still agrees. This inductive argument is the [earlier two-slot theorem](../identity/Self.lean) specialized in OwnState.internal_iff to two copies of x and a stored zero turn, which acts as the identity. Zero can also be made as other(x,x). The specialization gives no extra measurement.

If x is the only input, every such profile term is x or zero. Every comparison vanishes. This does not imply x has zero comparison row, because a positive partner can exist outside those ingredients. If marks include every probe and every offered actor of the fixed dictionary below, their initial readings already determine F22 by OwnState.all_marks. Neither extreme requires a new interaction.

## 2. The exact condition at a particular history

Let H, A, G be the fixed probes, turn actors and total production actors. The order and number of actual calls are unspecified. Compute two spans, closing along positive edges through A ∪ G before taking the span.

* L starts at H.
* M starts at H ∪ G.

A target is live if some L row is positive on it. The [prior reduction](../visibility/Visibility.lean) proves that this is equivalent to some future positive probe. Two targets are F22-equivalent exactly when both are dark on L, or they agree on M. A nonzero comparison row can still be dark for a particular menu.

For a live x, let S be the comparisons available for a self-test. Equal evidence means an alternative is x+z with z ∈ S⊥. By the reduction, this alternative represents the same state precisely when z ∈ M⊥. Thus

    every compatible input has the same F22 class
        iff S⊥ ⊆ M⊥
        iff M ⊆ span(S).

At a dark x replace M by L, since the question is then whether every alternative stays dark. The first equivalences are OwnState.identification and OwnState.dark in [SelfRecord.lean](SelfRecord.lean). The second uses finite-dimensional duality. The F15 question here compares all input profiles compatible with the supplied evidence. On a restricted alternative set the annihilator test is sufficient, and necessity can fail. For instance, knowing an exact named input can remove all ambiguity.

Now let the same fixed word of offered actors a₁,…,aₙ hit throughout. Write tᵢ for the XOR of the first i actors, with t₀ = 0. Both native operations have xᵢ = x + tᵢ on this path. The fact of positive contact at step i implies

    ρₐᵢ(x) = 1 ⊕ B(aᵢ,tᵢ₋₁).

Thus the performed positive word itself certifies the initial comparison with each encountered actor. Conversely agreeing on those readings reproduces all the hits. Every pair of retained targets satisfies

    B(xᵢ,xⱼ) = B(x,tᵢ+tⱼ) ⊕ B(tᵢ,tⱼ).

Hence even the whole table of past targets and every nested comparison add nothing beyond the initial marks and the actors used. The current target and the known word reconstruct the earlier targets by XOR. This works equally from the origin or endpoint. Formally, OwnState.matching, difference_kept and history in [Kept.lean](Kept.lean) give the same alternative set and the same preserved displacement. The word is given as a witnessed sequence. No data about untried actors, probabilities of the sequence or private choices are silently added.

Take S = span(H, encountered actors), or include other explicitly granted marks. The quantity

    g = dim(S + M) − dim S

is the number of independent marked coordinates still free. On the full carrier there are exactly 2^g possible M assignments because restricting M to S⊥ leaves rank g. If the record certifies a positive probe, all these are different F22 classes. In general, if there is any compatible dark target, the assignments with L = 0 instead form one class. Their count is 2^j, where j = dim(S + M) − dim(S + L), by the same restriction argument. The exact number of states is then 2^g − 2^j + 1. For a live actual target there is a single possible state precisely when g = 0.

## 3. Requiring the same class at every positive step

If x is live and a hits, its successor is x+a. By the F22 reduction,

    x ∼ x+a    iff    B(r,a) = 0 for every r in M.

This condition depends only on the actor once the hit and liveness hypotheses hold. Since equality preserves liveness, it iterates. See OwnState.one and path in [Kept.lean](Kept.lean). Returning to a class after leaving it is a weaker condition.

Put R = M ∩ M⊥, the radical of the pairing restricted to M. If the initial marks are just H, all actors gained on a positive, stepwise identity-preserving path lie in M⊥. Since span(H) ⊆ M,

    S ∩ M  ⊆  (span(H) + M⊥) ∩ M  =  span(H) + R.

Consequently at least dim M − dim(span(H) + R) independent marked coordinates remain unresolved. If B restricted to M is nondegenerate, no extra independent M coordinate can be learned this way. This is a bound on available information, independent of how the actors are ordered.

A direct witness can avoid dimension counting. Take z in M silent against H but positive against some marked row. Every actor of such a path is silent against z. Therefore x and x+z have the same positive contacts, initial answers, complete internal comparisons and difference z at the end. Their states differ by liveness of x and the marked discrepancy. OwnState.hidden, obstruction and twin prove the annihilator version, with twin specialized to an actual marked z. In [Being.obl](Being.obl), z may be c or d. In [NoLoss.obl](NoLoss.obl), z may be a.

### Which informative contacts can actually occur?

Here is an exact refinement of the radical bound. Let P contain the offered actors orthogonal to M. In the positive comparison graph on P start from actors hitting x. Let Eₓ be all vertices reachable from those roots, including the roots themselves.

Every positive class-preserving word uses only Eₓ. Indeed every actor used lies in P. If its initial reading was zero, a positive reading at its use requires a positive edge to at least one preceding actor. Induct on the order of occurrence.

Conversely choose a shortest path from any root to a desired vertex in Eₓ. Only its first vertex initially hits, and there are no chords since either would shorten the path. Apply the actors in path order. Each next actor now hits by its single edge to the preceding part. Every call preserves the class. Reverse the word to restore x. Each inverse call still hits since B(a,x+a) = B(a,x), and the same actor undoes its own hit. Concatenating finitely many such returning words witnesses every actor in Eₓ together.

Therefore some positive history at x preserving its class throughout gives complete identification exactly when

    M ⊆ span(H ∪ Eₓ).

This conclusion concerns the evidence of a particular feasible history. Constructing it by referring to x supplies no procedure for an observer initially uncertain of x. The reachability argument and the dimensional count are written proofs. [audit.py](audit.py) compares them with direct state refinement and a search of the full graph of positive class-preserving transitions.

## 4. What selection can and cannot supply

Fix any set X of candidate inputs, initial marks S and a fixed menu. Grant the selector the entire previous word and every comparison term built from the initial target, marks and encountered actors. A deterministic choice based on these data takes the same next label or stops in both worlds whenever those data agree. This describes the scope of a test of proposed selectors. It is not a new execution law.

**Theorem.** A procedure terminating on every input in X, guaranteed to perform only positive contacts, can recover the initial F22 class from this record for every input in X if and only if agreement on the initial S readings already implies F22 equivalence on X.

**Necessity.** Pick x,y in X with the same initial S readings. At the empty prefix, the selector has equal comparison evidence. Whenever both runs have followed the same prefix and all contacts have been positive, section 2 gives identical internal evidence at that prefix. Thus they make the same decision, including a decision to stop. Induction through the two finite runs gives equal words and equal final evidence. A correct identification would give them the same original F22 class. This proof does not require maintaining the same class at each step.

**Sufficiency.** Use the empty suffix. The original comparison record already meets F15. No particular program for explicitly printing the name of a class is asserted.

[PositiveDecision.lean](PositiveDecision.lean) defines this comparison-based test and verifies OwnState.same and OwnState.no_gain for arbitrary candidate sets and word lengths. Permitting the selector to consult the complete hidden private state instead can make its choice itself informative to someone observing it. Permitting a miss can distinguish two candidates. In [NoLoss.obl](NoLoss.obl), a missed turn keeps the target and the other alternative changes. In [OneHit.obl](OneHit.obl), one outcome restores the information sought while the other erases the target. Both possibilities are part of the existing dictionary.

The essential quantifiers differ. A successful contact on one input can be informative. A single strategy guaranteed to make positive contacts on every compatible input cannot turn shared internal evidence into different answers. This is why an ex post fact of execution and an ex ante obligation to select cannot be interchanged.
