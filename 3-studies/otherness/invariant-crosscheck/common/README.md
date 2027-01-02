# What does otherness force in common?

[Interactive comparison tables](index.html) · [General proof](Constraint.lean) · [Otherness and countermodels](Other.lean) · [Lean log](check.log) · [Diagram checks](diagram.log)

Take the original symmetric relation D, with a positive pair and no positive self-comparison. The two positions in D are argument slots, not a sender and receiver. No third object, time, sample distribution or access to a fact is given. Distinguish a constraint on possible combinations, a fact about the pair, and a common answer.

## The Forbidden Combination Theorem

If D(x,y), then D(y,x). Both positions can occupy both slots, yet neither D(x,x) nor D(y,y) holds. Thus the possible pairs are strictly fewer than the combinations of their separately possible entries. This does not require x or y to know anything. It holds for every positive pair. Reversing the arguments is a logical consequence of symmetry, not a second event.

[forced](Other.lean) uses exactly this inference. The shared type in D is needed to state symmetry and no self-comparison. The general proof takes unrelated types X,Y and only a compatibility R between them. Without even the otherness premises, a full product is possible and the conclusion no longer follows.

## The Implication Theorem

Let P range over predicates of the first slot and Q over predicates of the second. A valid rule P ⇒ Q means every allowed pair satisfies it. Call it informative if P is true somewhere among allowed pairs and Q is false somewhere among allowed pairs. Validity then forces both predicates to vary. These tests are quantified over, with none supplied or privileged. An informative rule exists exactly when some combination of separately possible entries is forbidden. Moreover

    R(x,y) iff every valid implication P ⇒ Q holds at (x,y).

To exclude a forbidden (x,y), use Q(b) = R(x,b) and P(a) = every partner allowed for a is allowed for x. P holds at x, Q fails at y, and the implication is valid. The rule is a static entailment. No causal direction follows. See [implications and information](Constraint.lean).

## The Missing Corner Theorem

What if only equivalences P ⇔ Q are retained? Let H contain the combinations passing all such valid tests. [closed, least and exact_iff](Constraint.lean) prove H is the smallest relation containing R in which any three corners of a rectangle force its fourth. It equals R exactly when R already obeys that rule. In particular the logical expansion never asserts that a forbidden pair physically occurs.

    Allowed     A B       All common equalities permit     A B
    1           + +       1                                + +
    2           + .       2                                + +

At the three allowed corners, P(2) ⇔ Q(A) ⇔ P(1) ⇔ Q(B). No equivalence can reject (2,B). The implication “row 2 implies column A” rejects it. The reverse implication fails at (1,A). The three allowed corners are enough and necessary for failure of exact reconstruction somewhere. The chain can be longer for a specific missing pair.

By [Obelisk.recovery_iff_constant_on_fibres](Recovery.lean#L7), on allowed incidences a nonconstant answer separately determined by each projection exists iff a varying equivalence exists. [common_iff, flat and gap](Constraint.lean) show this is exactly when H still excludes some combination of active entries. Arbitrary answer sets are covered because unequal answers can be separated by a predicate. This is a diagnostic for that interpretation of common information. It is not an assumption in the exclusion or implication proofs.

## The Odd Walk Theorem

For connected symmetric D containing an edge, all pairs pass every valid equivalence iff there is an odd closed walk. [erase and oddFlat](Other.lean) apply the [previous walk theorem](../relative/Relative.lean). On a triangle all six off-diagonal entries are positive, but the equality tests allow all nine. They lose even the prohibition against a positive self-comparison. The original relation still excludes the diagonal.

## The Joint Fact Theorem

On the triangle 012 with only one extra edge 03, the statement “there exists a position positive to both ends” holds on 01 and fails on 03. It is symmetric and invariant under relabeling. Yet the answer from either endpoint alone must be constant if it is to be the same fact recoverable separately for every allowed pair. See [exampleJoint and exampleFlat](Other.lean). On a bare triangle every ordered positive pair can be carried to any other by permutations. [noAnonymous](Other.lean) proves every relabeling-invariant answer with fixed output meanings is constant there, without any recovery requirement. Hence joint variation is possible and not compulsory.

## Verification

Run `sh replay.sh` and `node test.cjs`. Four Lean files checked with Lean 4.36.0, one job, warnings as errors. The script compares the two copied dependencies with their sources, including read-only v7 Recovery. The vector diagram computes the logical expansion by filling three-corner gaps. A simulated document test compares the expansion with every predicate pair on all 512 three-by-three relations. It checks data and coordinates, not browser rendering.
