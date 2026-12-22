# What otherness alone can force

[Lean source](Otherness.lean) · [Check log](lean.log) · [Previous theorem](../dependence/README.md)

## Where the two arguments live

Even bare inequality depends on both arguments. More generally let B be a symmetric binary comparison, silent on the diagonal, with separate rows for different positions. An encounter means only B(a,b) = 1. No update is specified.

Throughout, Rec(r,t) denotes the left side of Obelisk.recovery_iff_constant_on_fibres. That theorem makes it equivalent to t being constant wherever r is equal. All collisions below use that theorem directly. Rec tests a mathematical implication. It assigns the system no task.

**The relation itself.** Compare (a,a) with (a,b), then (b,b) with (a,b). Holding either coordinate fixed allows the answer to change. Neither projection recovers B. This argument needs only the positive entry and the two silent entries. Even the domain can be restricted to these three pairs. It does not assert the system can prepare them. See relationItself.

**A joint property of readings.** Now the variable is a single existing position x. Write A(x) = B(a,x), C(x) = B(b,x). A Boolean property t depends jointly on the readings if Rec((A,C),t) and neither Rec(A,t) nor Rec(C,t). Such a t exists exactly when A and C agree somewhere.

Indeed, absent agreement, each determines the other, so either alone suffices for every property of the pair. Conversely a and b supply 01 and 10. An agreement supplies 00 or 11. The property “the answers differ” is false on the agreement and true on both other patterns. Holding either reading fixed still permits a change. This constructs a mathematical witness, with no gate presumed available to the system. See intrinsic. On two positions with ordinary inequality even this property cannot vary. See pairOnly.

**An internal third.** Require the witness to equal B(c,·) for an existing c, precisely the earlier joint predicate. On four positions with inequality, 0 and 1 agree at 2 and 3. Their disagreement property is 1100 in column order 0,1,2,3. Neither 2 nor 3 can represent it or any other joint property, since their rows split the common 11 fibre. The inputs themselves are unary. See fourGap.

## Every starting table admits both outcomes

An extension preserves every original comparison and distinguishes the original positions. It may add positions. The following statements concern embeddings of tables, not alternative descriptions of an unchanged complete domain.

* **Nowhere.** Replace each position by a clique of four, preserving the old comparisons between different cliques. Every row remains distinct. For any two positions a,b and any third c, choose d in c's clique with a version index different from all three indices. Both inputs give the same answers on c and d. Yet c distinguishes itself from d. Thus Obelisk.recovery_iff_constant_on_fibres rules out recovery of every third row from the pair. This works even on silent pairs. See thickTable through nowhere.
* **Everywhere.** Start with the original rows. A formal position records a row p on the original domain and an evaluation f on rows. An original x starts with B(x,·) and evaluation at x. Whenever f(q) is positive, form the pointwise disagreements of p,q and of their evaluations f,g. This is an explicit construction of an extension. It places no closure requirement on the starting table. Induction proves f(q) = g(p) and f(p) = 0 on generated positions. Hence equal rows have identical evaluations on all generated rows. Identify equal rows. The induced table is symmetric, silent, separated by original columns, and closed under positive disagreement. The preceding necessity theorem gives an internal joint consequence for every positive pair. There are at most 2^n rows for n original positions. See Gen through everywhere and finiteSpace.

**Least finite completion.** For a finite starting table, this second extension embeds over the originals into every finite extension having a joint consequence at every positive pair. The preceding finiteClosure theorem forces disagreement closure in any such target. Inductively lift a generated (p,f) to a target position z whose answer on every target w is f applied to w's restriction to the originals. For atoms take the original image. For a step use the forced disagreement of the lifted parents. Distinct restrictions give distinct lifts. Choosing original images for original rows preserves all old positions, and mutual evaluation preserves every comparison. See liftEval, least and finiteLeast. This entails minimum cardinality and uniqueness at that cardinality up to isomorphism fixing the original table. It does not require a unique embedding into larger targets. For infinite targets the embedding proof requires disagreement closure, which mere joint dependence need not supply.

The two-position example grows to three in the least completion. The new row is 11 on the originals. Its own column supplies the previously missing 11 pattern for the two original rows. Enlarging the domain changed which properties could depend jointly on the readings.

## Boundary

No positive encounter was defined by a third effect. The only unconditional dependence proved at every positive pair is for the two arguments of the comparison itself. Moving from a fact about ordered pairs to a new participant is an additional existence claim. Neither a physical process that adds positions nor an automatic execution of the cyclic action follows. The [earlier finite equivalence](../dependence/Dependence.lean#L310) and its repair proof against Obelisk.recovery_iff_constant_on_fibres apply to the completed table.

Run bash replay.sh in this directory. The script checks Lean 4.36.0 with one job and warnings as errors, recompiling the two local prerequisites and reading the existing v7 recovery module.
