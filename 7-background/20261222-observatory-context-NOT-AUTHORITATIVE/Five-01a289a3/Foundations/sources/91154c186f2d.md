# What a triangle can learn without a preferred order

[Lean proof](Triangle.lean) · [Kernel output](lean.log) · [Independent enumeration](check.py) · [Results](check.log)

The [single-run machine](../single/README.md) used addressed rows and fixed elimination order. Here the question is smaller. Can three installed moves tell whether their generated subgroup detects the specified C76 class? Can they tell how it will respond to *every* future addition? The answers differ.

## Two comparisons settle present detection

Work in the [v7 product](../../../obelisk-v7/core/ObeliskV6/Bridges/QuaternionFourClass.lean), G = Q₈ × C₂. Let a, b, c lift the three different nonzero quaternion labels modulo sign. Allow either sign and either extra bit independently. Let H be exactly the subgroup they generate.

    C76 restricts nontrivially to H   iff   ab ≠ c AND ba ≠ c.

Any of the three choices for the singled-out move works. No chronological priority between the two comparisons is required. This is a symmetric logical test. Executing the operations and sensing equality are separate capabilities.

**Proof.** Project to (x,y,p), dropping quaternion sign. Write the three lifts as (1,0,u), (0,1,v), (1,1,w). They span the whole projection iff u+v+w = 1 over the binary field. Otherwise they span the graph p = ux+vy. In the full case their product supplies a lift of the extra direction. The [restriction theorem](../../../obelisk-v7/research/v7/convergence/audit/Restriction.lean) identifies full projection with nontrivial restriction. Products ab and ba have opposite quaternion signs, the same visible label as c, and extra bit u+v. Exactly one equals c if w = u+v. Neither does otherwise. The Lean theorem Triangle.internal proves this using the repository class and generated-subgroup assumptions. It does not establish that the physical twist is C76.

For a concrete collision, hold a = 9 and b = 10 in the repository encoding. The products are 3 and 7. Taking c = 3 or 7 gives a subgroup of size eight. Taking c = 11 gives size sixteen. All three visible inputs agree across these cases. Any protocol confined to visible labels and their pairing gets identical answers.

**Two tests are optimal in this menu.** Allow one Boolean equality between arbitrary group words in a,b,c, even with inverses, and no calibrated constants except identity. Move everything to one side. If the three exponent parities are unequal, visible projection forbids identity. If all are even, extra bits and input signs cancel, so the result is fixed. If all are odd, a nonzero triangle bit rules out identity, while for zero triangle bit either quaternion sign is possible by changing one input sign. No single equality or its negation suffices. The checker closes all word functions under right multiplication, which includes inverses by finiteness. It finds 16 word functions and four individual equality patterns. This bound assumes unknown signs. It need not apply to calibrated inputs or other detectors.

## What unlimited comparisons still cannot learn

When the triangle bit is zero there are four different graph planes. Each gives a different profile of answers to adding a calibrated vector, because completion occurs precisely outside the plane. Yet for any linear functional f on the visible two-space the map

    (q,p) ↦ (q,p + f(visible(q)))

is an automorphism. It transports any graph to any other, preserving the truth of every equality of words and all visible labels. The obstruction survives unlimited adaptive comparisons. A known calibration changes the experiment.

**Exact repair.** After the two-order test, two independent binary answers are necessary in the worst case to select among the four graphs. The completion predicates for adjoining (1,0,0) and (0,1,0) give u and v exactly. With a nonzero triangle bit the profile is already full. These are two logical tests on the original installation. They are not a protocol for two destructive additions on one installation. Alternatively, with fixed reference lifts of the two visible axes one can test their extra bits against a and b up to quaternion sign using word equality and the central sign a². One fixed reference direction still admits a nonzero shear vanishing on that direction. Two independent directions kill all shears. The exact number of physical writes is a different cost.

There are five profiles in this three-lift family, among the sixteen profiles for arbitrary starts. The finite checker gives three complete equality transcripts. One identifies the full profile. The other two each permit all four planes.

## A growth rule without a prescribed ordering

Consider the projected binary space V = F₂² ⊕ R. Let B be the alternating determinant of the two visible coordinates. Start with active vectors only, meaning nonzero visible label, spanning at least two visible directions. Retain old vectors. Whenever B(x,y)=1, allow x+y to join the collection. This is a model of retained comparison, not a reversible update of the original rows.

**Claim.** In every maximal productive run the eventual collection is exactly the active part of the original span W. For runs permitting idle steps require that a permanently enabled addition cannot be postponed forever.

**Proof.** Each productive step adds a new element of finite W. No addition can produce zero visible label. At saturation choose a,b of two distinct visible types. Use a,b,a+b as the three origins. The sets of offsets in R occurring above them are A,B′,C, all containing zero. Closure gives A+B′ contained in C, B′+C contained in A, and C+A contained in B′. Inserting zero gives equality of the three sets. Their common set is closed under addition, hence a binary subspace D. The closed set spans precisely span(a,b) plus D. Its span never changed, so D = W intersect R. This proves the claim and uniqueness without a priority order.

For the three initial lifts above, the closure has three active values if the triangle bit vanishes and six otherwise. The extra direction itself is never generated by an active comparison. Detecting that a newly produced value differs from an existing value over the same label needs a distinction finer than B. This is precisely where a set-based simulation can accidentally give itself an equality sensor. Retention, fair progress and full equality are inputs, not consequences of the pairing.

This closure is related to binary transvection orbits, an established subject studied by [Ahmet Seven](https://arxiv.org/abs/math/0303098). No claim of literature priority is made.

## Replay and scope

Run bash replay.sh with the built adjacent v7 checkout, or set V7 to its path. Run python3 -B check.py. Lean checks the C76 equivalence, the three order-independent tests and explicit collision. The minimality, calibration and general closure proofs above are written arguments. The checker enumerates 64 signed lifts under all six orderings. It checks all productive paths for active seed subsets spanning two visible directions at ambient radical dimensions one and two, and parallel closure on all bases of active vectors at dimension three.
