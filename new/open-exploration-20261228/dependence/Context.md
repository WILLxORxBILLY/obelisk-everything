# Exactly which dependencies suffice in finite systems?

[Lean proof](Context.lean) · [Native separation](Reuse.obl) · [Enumeration](Finite.py) · [Cost in the two triples](Cost.md)

## Statement

Use a fixed alphabet of total deterministic commands. Let q(w) be the complete observable state after a word w from the given start. Equality is [F22](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F22/text.md) equality. Thus equal q values stay equal under any common suffix. Assume only finitely many reachable q values. For each word w, let F_w send each reachable state to the state reached by doing w there.

**Theorem.** Every step at every reachable state preserves capacity for further distinction iff both conditions hold.

1. Each command acts as a permutation of the reachable states.
2. The state reached by a word from the given start determines the transformation F_w. In other words, two fragments agreeing on that one input agree on every reachable input.

The second condition is a concrete dependency in the sense of D4. The value of a stored fragment must suffice to apply it in a different incoming context. If later operations actually apply stored fragments on all such inputs without consulting the original trace, this requirement follows from correct operation. Merely **continuing** from the state supplied by a fragment does not require it. This is the [F14](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F14/text.md) distinction between equality under future continuations and interchangeability inside a surrounding computation.

The test does not require actual execution from all these states or a selection law. It concerns what would be determined there. A partial law tested only on words legal from both starts needs its own argument. See [Guards](Guards.md).

## Proof

State preservation at a prefix p by command a means

    q(pau) = q(pav)  implies  q(pu) = q(pv).

Assume this holds at every prefix. Repeated cancellation starting with the last letter of p gives q(pu)=q(pv) ⇒ q(u)=q(v). Consequently the values q(pu) as u varies decode every attained q(u). Their range is a subset of the same finite set. The decoder is bijective, so the converse implication holds too. This proves condition 2 by varying p.

For one letter a, prefixing a therefore permutes the reachable q values. A positive power of this permutation is the identity. In particular q(a^m)=q(empty) for some m>0. Condition 2 now gives q(p a^m)=q(p) for **every** p. So the actual command, which appends a on the right, has a two-sided inverse given by m−1 more copies. This is condition 1.

Conversely, equality of q(pau) and q(pav) implies F_u and F_v agree on the image of F_pa by condition 2. This image is the whole state set by condition 1, so in particular q(pu)=q(pv). ∎

The reachable transformations form a group under composition, and condition 2 says that a transformation is identified by where it sends the starting state. Equivalently the group acts regularly. This characterization is a standard fact about regular actions applied to the F22 preservation question. No claim of priority for the group theory is intended.

## Neither hypothesis alone works

* **All commands reversible.** The native [Reuse.obl](Reuse.obl) uses the three nonzero points of one binary plane and total named requests a,b. Both native reuse and reversible pass on the complete comparison record. The c row is determined by the a and b rows jointly but neither singly. From c the empty word and a give different states. From c after b they both give a. The evaluator refutes recovery on those two rows. Moreover the fragment aba and the empty fragment agree on c but disagree on a. This fails condition 2. The doubling of perspectives is important. The native [dictionary](../../../3-studies/memory-and-records/endogenous-285a9/Dictionary.md) checks that appending the same action preserves and reflects equality of **input records**. Here we ask about prefixing the same action to two **experiments**. There is no conflict.
* **All fragments reusable on arbitrary inputs.** A one-letter reset from 0 to 1, fixing 1, has just two transformations, the identity and reset. Their values on 0 identify them. Reset is not onto and merges the empty experiment with reset. This is an abstract two-state sharpness example.

## The least extra information that could suffice

Suppose we may refine the stored state to r(w), with q(w) recoverable from it. A refinement satisfying preservation refers to distinctions of the **refined** state. It does not alter the original projected answers.

**Finite refinement theorem.** Such a finite reusable and everywhere preserving refinement exists iff each original command permutes the reachable q states. When it exists the unique coarsest refinement, up to renaming, is the entire transformation F_w.

Indeed the first half of the proof applied to r shows that r(u)=r(v) forces r(pu)=r(pv) for every p. Thus q(pu)=q(pv) for every p. Every sufficient refinement must determine F_w. The same returning power argument for r forces a returning power on q and hence surjectivity there. Conversely if each command is onto, storing F_w gives a finite record that updates by composition. It recovers q(w) by evaluation at the starting state. Prefix equality for transformations can be cancelled since every prefix is onto. This proves the claim. In fact the necessary bounds did not even require assuming that r updates itself. The constructive record does update itself.

For a deterministic system with n reachable states this record has between n and n! values when it exists. For example all permutations are generated by a cycle and a transposition of consecutive positions, attaining n! for n≥2. On the native three-point plane above, the original three states require six transformations. If the only stored data are the current three-point state, no relabeling of it can accomplish this. F19's action of a word on arbitrary targets is an example where storing an operator instead of its value on one input is a natural internal requirement.

## Where finiteness enters

With infinitely many states the reverse inclusion after cancellation can fail. Condition 1 can also fail outright. The unary state given by the natural-number length of the word retains every distinction after prefixing, although the successor misses zero. The two sufficient conditions still suffice even without finiteness, and surjectivity suffices in place of permutation. This is why the [irreversible capacity example](../capacity/Crossing.md) with unbounded counts is compatible with the finite theorem.

## Checks

[Context.lean](Context.lean) formalizes the cancellation, both directions of exact_test, necessity for any finite refinement, and sufficiency and reuse for the contextual record. It represents that record by p ↦ q(pw), equal exactly when the transformations agree. Its finite range for finite q follows since equal initial q(p) have equal results under w. The file uses [Return.lean](../preserve/Return.lean) from this branch. The [independent check](Finite.py) enumerates all 31,933 accessible labeled two-command tables on one to four states with fixed root 0. It compares synchronized reachability of endpoint pairs against direct enumeration of transformations and the permutation test. Of these tables 54 pass. [Replay](replay.log).
