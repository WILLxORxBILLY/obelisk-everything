# When the two records force a common composition law

**Two two-bit records suffice for an order-sensitive joint experiment exactly when the eight transport classes obey the quaternion composition law of the returns, up to relabeling and a parity choice. Disagreement costs exactly one more bit.**

The main Lean results are [boundary](SharedBoundary.lean), [sharp](JointBit.lean) and [comparison](JointTheorem.lean). The assumptions can also be tested on nine short experiments.

## Experiment and scope

Keep the previously specified [return machine](FourSlots.lean), including repeat persistence, order detection and a successful triangle versus repeat test at every preparation. Its two records have sixteen joint values. By [regular_iff](RegularReturn.lean) its actions are the marked regular action of G = Q₈ × C₂. Use any fixed preparation.

Use the [rank-one transport model](EndTable.lean) for a rational bulk cocycle trivial on the two comparison subgroups, any odd central crossing, any of the four quaternion graphs, any of the three cyclic stabilizers and any compatible decoration. A transport consists of a coset shift and rational phases. Two transports count as equal when they have the same shift and differ only by a local phase convention.

Supply three commands A, B and C. On the return side they have their original meaning. On the transport side choose **any** three allowed transports, even repeated ones. A word uses the same list of commands on both sides. Each side composes by its own law. There is no map between the endpoints in these premises.

Call an assignment order-sensitive when exchanging two blocks in some word uv versus vu changes the transport class. Joint capacity counts the fewest codes from which both the exact return state and the transport class can be recovered, over arbitrary finite words. This allows arbitrary encoders and imposes no update law on the code. It counts endpoint information, with no access to discarded histories. No claim is made about physical energy or a fundamental limit on storage.

## The operational equivalences

For each legal assignment, the following are equivalent.

1. The nine words AA, AB, AC, BA, BB, BC, CA, CB, CC give exactly seven distinct transport classes.
2. There is a single yes/no question about histories that both endpoints can answer and for which some swapped blocks give different answers. No sign, order probe or decoding function is specified in advance.
3. Transport is order-sensitive and the two records suffice for the joint endpoints.
4. All words agree on the following quotient, for one fixed choice of k. Write the return history as (q,e) in Q₈ × C₂. Two transports are equivalent precisely when the return values q z^(ke) agree, where z is the central sign and k is zero or one.

The last condition gives the multiplication on every class because this quotient is onto Q₈ and respects concatenation. Both k choices occur. They agree on the quaternion subgroup and differ on the independent parity generator. Thus there is no unique identification of every label. The argument derives the common eight-element law while retaining the separate sixteen-element return action.

[JointNine](JointNine.lean) proves the short test. The count is by last occurrence up to gauge. A finite kernel calculation checks that seven outcomes force the quaternion branch and a pair of noncommuting letters. It verifies each generator step on sixteen representative histories. Induction extends these steps to all words. Conversely either of the two quotient maps gives seven outcomes. The count is an exact mathematical test using gauge-class equality. A physical apparatus for deciding such equality is outside this model.

## Why the law is forced

Consider the set J of pairs of endpoints reached by the same word. It is closed under simultaneous multiplication. Every return state is reachable. In either eight-element transport table any two noncommuting elements generate the whole table. Thus order sensitivity suffices to reach all eight classes.

Suppose one return state occurs with two different transports. Multiplying one pair by the inverse of the other produces a nontrivial transport over the identity return. A square or a commutator extracts the central transport sign. That sign can now be changed at **every** return state. Comparing AB and BA also makes the return sign independently changeable with the transport fixed. Every common question loses the order distinction. Every exact joint code needs at least 32 values.

Conversely, suppose there is no such ambiguity. Closure of J then makes its endpoint assignment a surjective homomorphism. This is where multiplicativity is deduced. The return sign must map to the transport sign, since a preimage of an order-four rotation has a nontrivial square. A dihedral reflection cannot be an image. Its preimage would have to square to the identity, hence be central in Q₈ × C₂, whereas the reflection is noncentral. Restriction to Q₈ gives an isomorphism. The independent C₂ element has only the two possible central images.

The exact upper bound comes from the visible quotient. The return determines the parity of each command, so it determines the visible transport coset for *any* choice of the three commands. Each coset has just two elements. One extra bit suffices.

[Relation argument](JointRelation.lean) · [Quotient classification](JointFactor.lean) · [Capacity bounds](JointSize.lean) · [Arbitrary words and recovery](JointWords.lean) · [Raw gauge classes](JointTransport.lean)

## Bulk implication and controls

Among all legal order-sensitive assignments the minimum is 16 iff the bulk matches C76, and 32 iff the bulk is trivial. A specific assignment on C76 can still waste the extra bit. [possible](SharedBoundary.lean) connects existence of a seven-outcome assignment to C76 and existence of a common order observation to the earlier boundary gluing result.

The following controls delimit the conclusion.

* With the trivial bulk, assign the three visible axes to r, m and rm. They match every visible return label on every word. AABB restores the return state but flips the transport sign. The synchronized pair realizes all 32 compatible endpoints. This refutes automatic sharing from a common command stream and visible agreement alone.
* Dropping order sensitivity admits a nonconstant commuting dihedral assignment within 16 states.
* Dropping the return test admits the earlier C₄ ⋊ C₄ machine with an order-sensitive dihedral quotient inside the same 16 states.

[Aligned and commuting controls](JointControls.lean) · [Transport and return controls](JointLimits.lean)

## Verification

The [independent enumeration](shared_boundary.py) closes the paired transition graph for all 512 ordered assignments in each table. It checks common questions through connected components of the bipartite endpoint graph. Each branch has 336 order-sensitive assignments. Of those, 48 in the quaternion table and none in the dihedral table fit in 16 states. All remaining order-sensitive assignments need 32. These frequencies are enumeration results. The equivalences and exact capacity alternatives are Lean theorems.

The [standalone replay](replay.sh) uses the local compiled core, fresh study objects and single-threaded Lean. The [receipt](verify.txt) includes the axiom reports. The new studies are outside the live guard registry.
