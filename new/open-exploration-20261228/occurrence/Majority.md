# What survives the first act?

[Lean proof](Majority.lean) · [replay](majority.sh) · [occurrence](README.md)

Read O22.1 in sources/spec/F22/text.md alongside **framework-20261223/checks/pending/F22Enacted.lean**. The latter is a pending formulation, pinned blob bff91d31f9fd40ac27dfc7fda1596f596dc08e08 on both the consolidated base and 9e2ebc5e9f491490d55e74263c7b9d357b3c11b7. In its own terms the historical theorem every_query_is_enacted stands. It constructs a history for each query. Asking for one continuing history that visits every query, possibly at different times, is a stronger test I introduce here. Neither statement says which history actually occurs.

## Rule and result

Initially there is one thing of every meaning. Keep everything. Each act uses a pair u,v with B(u,v)=1 and appends the meaning v+u. Count only such acts. Silent pairs in the source fold do nothing and may be erased. There is no restriction against reusing things. For each probe y, the display says yes when **strictly more than half** of all things present have B equal to 1 with y. Read the entire function of y at a prefix. Zero always says no.

Write L for the list of appended meanings, with repetitions. Let Y be any desired set of nonzero yes answers.

**Reachability theorem.** Some legal continuation, possibly empty, displays exactly Y iff

    for every x in L there is at least one y in Y with B(x,y) = 1.

So the answer to “can I still get there?” depends only on which products have ever appeared. Each new product permanently rules out some whole displays. The first act always does so, whichever pair acts. A repeat rules out none.

**Proof.** These arguments use the archived World conditions and the same silence at zero as the source. Every appended x is nonzero since B(u,v+u)=1. Conversely pick u with B(u,x)=1 and act on x+u to append x. Both inputs were there from the start. Thus every list of nonzero products is legal.

For y nonzero the initial population ties. The excess of yes votes over no votes is

    m(y) = sum over x in L of (2 B(x,y) − 1).

A batch by z turns each original thing other to z once. Its products are precisely the things other to z, with the original multiplicities. By the archived added_self and added_other lemmas, its excess is positive at z ≠ 0 and zero at every other nonzero probe.

Sum m over the batch by x. Interchange the sums and use symmetry of B. Each past product different from x contributes zero. Each copy of x contributes the positive batch size. Thus if x has occurred, some probe other to it must say yes. This holds after all further acts, proving necessity.

Conversely take one batch for every y in Y. For each occurrence x already in L, take one extra batch for a witness y in Y other to x. Reserve one x from that extra batch to account for the copy already present. Append everything missing, in any order, using the legal pairs above. The total additions are a permutation of the batches. Their excesses are positive precisely on Y among nonzero probes. This also works for Y empty exactly when L is empty. ∎

## What this settles

1. **A past act can be detected.** There is at least one yes iff a positive act took place. The initial set of meanings never changes. Counts matter. This statement concerns the complete display. One observed no is generally inconclusive.
2. **The reachable displays recover precisely the set of past products.** For a fixed x ask whether the display of all nonzero y silent to x remains attainable. It is attainable iff x has never been added. Every other nonzero product has a witness silent to x by World.tell. This is a mathematical test of possibilities, with no extra read port assumed.
3. **No trajectory visits two distinct singleton displays.** If just b is to say yes in the future then every product so far has B(x,b)=1. After any positive act this already makes b say yes. So a display saying yes only at a different probe is impossible earlier. This argument applies at finite prefixes of infinite runs too.
4. **These targets really are queries.** For each nonzero a, take the AND (F9 change) of all input comparisons B(u,–) for u other to a. The list is nonempty. Every other point fails at least one factor by tell. Use XOR (other) of these singleton functions for any set, including a zero function by self-XOR. Thus in a nontrivial binary symplectic space the weak enactment theorem cannot be strengthened to a universal trajectory. Even willing, endless execution cannot do this. Covering all singleton queries takes at least as many separate starts as nonzero points, and that many suffice for the singletons.
5. **Preservation depends on what is being preserved.** Preserving *all* remaining whole displays permits exactly repetitions of old products. At birth it permits no positive action. The signed source-report problem [upstairs](../Unique.md) preserves a different object and has one safe question at its starting bank. There is no contradiction.

The reachable, recover, detect and exclusive declarations prove the iff, product test, event detector and singleton obstruction directly against the imported Q and perform. Items 4–5 are written consequences. Run `L=/absolute/path/to/lean-4.15.0/bin/lean sh majority.sh` here. Local exit 0, Lean 4.15.0 (11651562caae), no holes, printed dependencies for the four theorems are propext, Classical.choice and Quot.sound. No change to the historical source.
