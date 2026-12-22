# Two local perspectives under one exchange symmetry

[Lean](Perspective.lean) · [Native six-bit example](perspective.py) · [Verification](perspective.log) · [Preceding orientation study](ORIENTATION.md)

## What symmetry allows

An absolute selector names one participant as the single evaluator. If exchange fixes the complete configuration, a selector respecting exchange would have to name both alternatives at once. Perspective.no_absolute rules this out even without reversibility. An invariant report cannot recover a hidden choice between exchanged endpoints. By Obelisk.recovery_iff_constant_on_fibres its common fibre contains both answers. Exactly two auxiliary labels are necessary and sufficient (reader_min via Intrinsic.erased_min). This states the price of supplying a choice, not a procedure to generate one.

A relative reading has two arguments, the participant reading and the participant being read. Symmetry requires R(i,j)=R(1−i,1−j). Its matrix must have equal diagonal entries and equal off-diagonal entries. If each reader distinguishes the two candidates, only equality and its complement survive (classification). Both readers can act at once. No globally privileged assignment is needed.

## A reversible encounter

Change the two-pair model to two groups of three unordered charges. Group membership is available. Initially each is a triangle of positive comparisons. The cross table from A={x,a,b} to C={y,c,d}, in display order only, is

    1 1 1
    1 0 0
    1 0 0

This table admits exchanging the two sides. Each triangle on its own admits every permutation. Thus it cannot select a unique member locally (no_local). At contact each side has a unique member hitting all three opposite members. Call these x and y. The full initial geometry already identifies these two positions relative to the contact. Neither side can find its own from its initial internal comparison table alone.

Keep x and y. Simultaneously turn the two remaining charges on each side about the opposite contact member. The outputs are

    A' = {x, a+y, b+y}       C' = {y, c+x, d+x}.

No side moves first. Each aggregate sum stays unchanged because the added charge occurs twice. The internal edge between a+y and b+y stays positive by common-turn invariance. Their comparisons with x both become zero. The other side has the same local structure. All nine cross comparisons are positive (expand by bilinearity or use Perspective.cross for the four changed pairs).

After contact, each triangle has become one positive edge and one isolated vertex. The isolated vertex now identifies the local contact member without consulting the partner. To reverse, use those two isolated members as the controls in the same operation. The two domains are disjoint, and this rule is an involution on their union. It requires no stored phase bit. Acting again undoes the new local distinction.

## The operational question

Offer the reader either x or y. The two noncentral members on each side agree, so no choice of their order matters. Before contact either member's comparison gives 1 against both. After contact either gives 0 against its own centre and 1 against the other. By Obelisk.recovery_iff_constant_on_fibres, the earlier reading fails on the two candidates and requires one additional bit, while the later reading suffices (access, reader_min). The restriction is to this comparison channel. A global observer could distinguish the roles beforehand. The ability to tell two possible probes apart does not imply a persistent personal identity.

A local reader can detect that contact has occurred even in the absence of a presented probe, by counting internal positive edges. Classifying the two candidates requires that the candidate be accessible. The end state has two equally legitimate reader-relative orientations. A designated single evaluator cannot be recovered.

## Whole-system symmetry and scope

In the native model take A={1,4,8} and C={2,19,35}. Their six vectors form a basis. The linear map exchanging corresponding basis vectors preserves the comparison form. It exchanges A and C before contact and A' and C' afterwards. The checker verifies involution, XOR, comparisons and turns on the entire six-bit space. This is invariance of the relational configuration under an automorphism, not equality of the two lists of raw integers. Exchange alone without relabelling charge coordinates would fix an ordered pair of identical states only.

The construction moves an existing relational distinction into local reach. It does not derive the initial grouping, the cross table, the occurrence of contact or subjective experience. It has no auxiliary register, named side or external direction. It does require three charges per side in this example. No general minimality of that number is claimed.

Run bash check.sh here. Lean verifies the selector obstruction, binary classification, response laws, exchange covariance and reversibility in contact-adapted coordinates. The derivation above and 2,592 relabelling checks verify the anonymous selection and inversion in the concrete example.
