# Can consistency force access to constituent turns?

No. The same completed unary action admits an independent extension to every finite number of charges. It erases the seven-turn distinction even if one can query the entire family. A different extension exposes the distinction to a reference. The choice of extension is additional structure.

[Lean classification](Fusion.lean) · [Direct Obelisk proofs](Boundary.lean) · [Replay](proof.log) · [Enumeration](checks.py)

## What consistency means here

Start with binary charge addition and the alternating pairing B. The elementary turn is Tq(x) = x + B(x,q)q. It is additive by bilinearity. An action on a group means a rule G taking any finite tuple of charges to another tuple with the same slots. Having such a rule is an experimental hypothesis. We distinguish three requirements.

1. Regrouping. The total output equals T of the total input. Add the inputs in any block and in its complement. Feeding those two charges to the two-input rule must give the same first answer as adding the original outputs of that block. The empty block is permitted.
2. Duplication. On two identical copies of the entire tuple, each first-copy output equals its original value. This compares two mathematical inputs, without assuming a physical copying operation.
3. Replacement. Equal completed unary operations with equal aggregate charge may be substituted in every larger experiment. This would exclude the proposed access by assumption.

None is claimed to follow from a bare comparison relation. Independent action satisfies all three. It also respects deletion, permutation, padding by zero and all existing pairing relations for turns.

## Classification under regrouping

Write s for the total, and A_s(x) for the first output on (x,s−x). Taking a singleton block fixes the entire response

    G(x₁,…,xₙ)ᵢ = A_s(xᵢ).

Apply the two-slot block test to the first two elements of (x,y,s−x−y). It gives A_s(x+y)=A_s(x)+A_s(y). A singleton experiment gives A_s(s)=T(s). Conversely, these two identities imply every block equation by additivity. Thus every solution applies one common additive map to all slots. The map may depend on the total. The proof works for abelian groups. Composition of two such rules respects regrouping (Fusion.lean, form and combine).

In a binary group, duplicating a tuple gives total zero. Duplication consistency therefore forces every original output to equal A_0(xᵢ). Apply the same argument to a singleton to get A_0(x)=T(x). Independent action is the unique extension under these requirements (doubleForces). Requiring consistency under arbitrary deletion also suffices by deleting every slot but one.

## The rival

For each elementary turn choose A_s to be the identity if Tq fixes s and Tq otherwise. This satisfies regrouping, agrees on singletons and is reversible since B(s,q) is unchanged. It even pads by zeros. Within the more restrictive family x ↦ x + f(B(x,q),B(s,q))q, the block and singleton bit equations allow exactly two tables. Additivity in the first bit forces f(0,b)=0 and singleton agreement forces f(1,1)=1. Only f(1,0) remains free. The choices are independent action and this conditional rule (tableLaw). This count concerns that family only.

![Turns enabled for one pair and its duplication](Axes.svg)

Use the seven nonzero sums of 1,4,16 in the six-bit [model](../Loops.lean). Their mutual comparisons vanish. For inputs 2 and 8 the total is 10. The enabled axes are 1,4,17,20. These add 16 to each charge in total, giving 18 and 24. Their sum and pairing stay unchanged. All orders work because a turn along a silent axis leaves the other activation tests unchanged. Duplicating the pair makes every turn inactive. Thus regrouping allows the conditional rule and duplication excludes it. Applying the rule separately to each factor differs from applying it once to their completed identity. This is the precise extra access.

## Recovery and its price

The two cases are the empty word and the seven-turn word. Each statement here uses [Obelisk.recovery_iff_constant_on_fibres](/Users/will/Developer/obelisk-v6/core/Obelisk/Recovery.lean), which equates recovery with constancy of the target on observation fibres.

- everyArityFails. The two cases have equal total charge and equal independent outputs at every finite arity, but opposite case labels. They collide.
- noFactor. The same unary observation fibre has different conditional pair outputs. Those outputs cannot be computed from the completed unary information.
- invariantFails. Any pair readout invariant under a simultaneous elementary turn gives identical answers in the two cases. Each conditional step either acts on both by the same turn or leaves both alone. The argument applies to every group size for this particular conditional rule. The Lean statement is for the pair.
- minimumRepair and bitSuffices. An additional reading repairs the two-case collision exactly if its values differ. One Boolean is necessary and sufficient in information capacity. Comparing the first conditional output with 32 supplies it. The extra reference and factorwise coupling are supplied. The result does not price their physical implementation.

The Python check interns equal readings and calls Obelisk Core on seven finite tests. It checks all 4,096 pairs and all 5,040 axis orders on the witness. The direct proofs, rather than finite samples, establish the unbounded-arity claim. Run bash verify.sh inside this folder with the prebuilt v6 dependencies. Lean 4.36.0 runs with -j1 -DwarningAsError=true. The six-bit code is the coordinate realization of the written binary formulas. The abstract classification and concrete checks are separate Lean modules.

## Do the block laws at least preserve the internal pairing graph?

No, even requiring reversible actions and covariance under relabeling by linear isometries. Here is a written counterexample for one elementary turn. If B(s,q)=1 use Tq on every slot. Otherwise use

    A_s(x) = x + B(x,s)q.

This is additive and fixes s by alternation in the silent branch. It is involutive there since B(q,s)=0. The active branch is also involutive and stays active. Every formula is covariant under simultaneous relabeling of the axis and charges. With q=1 the tuple (8,2,14) has total 4 and one positive pair. The rule gives (9,2,15) with two positive pairs. Thus regrouping alone leaves genuine collective behavior possible. This example for a single axis does not assert that a seven-axis product changes the graph or that otherness selects this rule.
