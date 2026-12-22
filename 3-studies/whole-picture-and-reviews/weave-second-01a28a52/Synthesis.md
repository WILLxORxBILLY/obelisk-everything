# Can an encounter supply the algebra that remembers it?

[Experiment with six endpoints](Lab.html) · [Read the 1,065 annotated turn appearances](Reader.html) · [Evidence and verification](Evidence.md)

Take six marks. A participant is a pair of marks. Two participants can meet when they share exactly one mark. Their result is the two remaining marks. Give each pair two possible orientations. **How much of the algebra of this world can be recovered by letting its participants meet again?**

A surprising amount. Under the precise reuse conditions below, there are fifteen binary answers to recover. One per participant. They determine the entire signed multiplication on permitted encounters, up to how we name the two orientations. They even decide whether completing those encounters requires 32 or 64 distinct group elements.

Now hide the law and let an observer split the six marks into two fields. Give the observer every one of those answers whose pair crosses the boundary. Let the observer try every possible boundary on fresh independent samples. Two populations still give identical data. In one population **every** law needs 32 elements. In the other **every** law needs 64. Two cuts on the same law suffice under the population constraint. Without it, the sharp answer is three.

The resource that resolves the difference is the ability to hold a law fixed across questions. That is also the resource inside the algebraic proof. Its shortest argument uses the same participant twice.

## 1. What the first pass started too late to explain

The first pass priced a machine after specifying what the machine could do. This pass asks how an operation can become a participant in its own right, how its sign can affect the next operation, and when those locally observed rules can belong to a single global multiplication.

I am keeping three of your statements separate. [“the dualities emerge”](Reader.html#S21.15) constrains what we may put at the beginning. [“it is just charge and otherness”](Reader.html#S21.18) identifies the intended starting point. [“the axiom is the algebra. y = binary x sign”](Reader.html#S20.10) supplies the algebraic formulation to investigate. The following choice of formal tests is mine.

Start with a symmetric yes/no comparison, silent on its diagonal, positive somewhere. An active pair gives a distinction. Comparing its answers to a common probe gives a disagreement. Comparing complete rows gives their binary sum. Already there is an important fork. A discrepancy can have a well-defined action without any existing participant having that row. In the [seven-charge witness](S09.md), two different pairs give the same missing row 1111000, while a permutation implements the exchange. In [DISTINCTION](S10.md) two different writes produce the same pattern of order disagreement. Comparison can underdetermine both the available population and the physical update.

Pass to formal collections under cancellation. If combining two probe answers is a binary rule with identity zero and self-cancellation, its four entries force XOR. The pairing on formal collections is the sum of the pairwise comparisons. Quotienting by everything silent against every probe makes it nondegenerate. Given an active pair a,b, subtract B(x,b)a+B(x,a)b from x. What remains is silent to both. Repetition gives paired coordinates. Here the **pairing structure emerges from the comparison after the cancellation assumption**. It does not require two independently named flips at the origin. Nor does the calculation make every vector an available actor. [The row construction](../location-completion/quadratic-boundary/Rows.lean) and [the sparse test](Sparse.md) keep those claims separate.

## 2. The shortest bridge from making a sign to using it

Suppose each charge has two forms. Write −A for the other form. Suppose a positive pair produces one form of its sum and swapping the order produces the opposite form. The [ordered-mark counterexample](../Signed-Encounter-01a28995/Result.md) makes an order sign at every encounter while ignoring the sign of every input. So producing signs alone does not make them effective.

Add a single kind of consistency. Whenever both bracketings can actually be executed they must agree, including the history A,B,A. Write R=AB. Then

    RA = (AB)A = A(BA) = A(−R) = −((−R)A).

The second contact has to distinguish the two possible first results. No separate instruction to remember, transmit or copy a sign was inserted. The argument used the availability of a parent again, the opposite-order rule and a consistency test. Remove access to the parent and the argument cannot even be performed. The [anchor collision](S01.md), the [erased delivery](S08.md) and the [living switch](S15.md) give three different reasons that access can fail.

On a single active triple there are 4,096 tables satisfying the order condition. Exactly eight satisfy the repeated-outer-letter checks. I enumerated the tables and independently got eight by native Obelisk SAT. [Calculation](local.py) · [Receipt](receipts/local.json)

## 3. From a three-letter check to arbitrary words

For a charge a use A twice against an eligible B. The answer has charge b. It either agrees with B or it reverses it. Call that bit q(a). Two reassociations show the answer is independent of the partner. The proof is in [Forced](Forced.md).

The larger question is whether all the triangles fit together. They can share participants, so a sign convention chosen to repair one triangle could spoil another. On the full nondegenerate binary comparison space, every triple with both bracketings legal supplies a four-line equation. **Those equations suffice.** If they all hold, one fixed choice of conventions at the participants realizes every permitted product inside one associative algebra. No test of a product between silent partners is needed. The [gluing proof](Gluing.md) works by splitting off one paired plane, summing around cycles, and removing the five remaining kinds of sign discrepancies. A sparse population instead has the [incidence dependency test](Sparse.md).

Under universal order reversal there are two branches in dimension at least four. Either q is a quadratic refinement of comparison, or it equals one plus a linear form off zero. The [single-defect lemma](../Otherness-Actuality/TriangleParity.lean) is essential here. It converts consistency on positive pairs into exactly one unresolved bit on independent silent pairs. In the first branch binary labels and a sign suffice. In the second a silent triple produces a central element whose square is the common sign. The group must double. If every charge has the same role under the signed law, q is constant, and the three square bits on a positive triple sum to one. Thus q is one everywhere off zero. Homogeneity selects that branch. The original bare comparison did not.

## 4. The stronger reduction when order sensitivity is allowed to vary

Now take a different premise. Either orientation of either input must matter when the other input is held fixed. We no longer prescribe which pairs care about order. Keep legal reassociation and the full set of nonzero charges of dimension d≥4.

Here two kinds of comparison separate. B says who can meet. K says which completed operations reverse sign when exchanged. They need not coincide. The [completion proof](Completion.md) reconstructs K on a space with just one additional binary direction r. It uses exact finite elimination in ranks four and six and a proof that the results agree on overlaps in every larger dimension. The second reviewer independently reproduced the ranks. This is a computer-assisted mathematical argument.

The entire law, up to local naming of signs, is one quadratic function Q on that enlarged space. Its polarization is K. The double-use readings determine Q. Exactly (d+1)(d+2)/2 independent binary readings suffice and are necessary. The extra direction has three possibilities.

| What the extra direction does | Smallest signed group | Operational distinction |
|---|---:|---|
| Commutes and squares positively | 2·2ᵈ | It can be removed |
| Commutes and squares negatively | 4·2ᵈ | It supplies a fourth phase |
| Changes order with another participant | 4·2ᵈ | It acts on a later comparison |

The third row is the strongest change from the earlier picture. A bit hidden from the original comparison can itself affect the multiplication. **Exactly four active order tests** decide whether it acts against one specified charge, even though no one can present r as an original participant. Three cannot suffice even adaptively under that one-bit query model. [Test and lower bound](Completion.md) · [Native rank check](receipts/directions.json)

In dimension four I enumerated all 32,768 possible quadratic laws up to sign conventions. There are 1,024 removable cases, 1,024 central-phase cases and 30,720 acting cases. These counts weight coordinate laws equally. They are not probabilities of occurrence in nature.

## 5. Why the six marks give a decisive experiment

The even subsets of six marks form a five-dimensional binary space. A subset and its complement compare identically by intersection parity against every pair. Identifying complements leaves four dimensions, with exactly one pair representing every nonzero class. The hidden direction r is the full set of six. This connects the [endpoint fan](../Grand-Weave-01a28996/Fifth/Fan.md) to the extra bit above without assigning an extra visible charge.

Draw an edge when the double-use answer is negative. Every graph on the six marks is a possible assignment. The order bit on a triangle is the parity of its three edges. The commutator of r with a pair is the difference in degree parity at its endpoints. Its square is the parity of the total edge count. Thus all three roles of r are directly calculable.

Restrict to even degrees. A triangle toggle preserves every degree parity and changes total parity. Every cut leaves at least three marks together. Toggle that unseen triangle. This pairs every even-total law with an odd-total law having identical data on the entire cut. It proves equality of distributions, far stronger than agreement of a mean or a single reading. Two cuts isolating two different disjoint pairs leave only three disjoint internal edges unknown. Degree parity fixes them. Drop the degree promise and a single unseen edge can defeat the verdict. [Three cuts then become necessary and sufficient](Composition.md).

[Try the two populations](Lab.html) · [Proof for any number of marks](Cuts.md) · [All successful pairs](cuts.json)

This is what the [COPY switch](S12.md), [fourth return](S20.md) and [governor calibration](S04.md) contribute together. The same data can be sufficient for one purpose and useless for another. The critical experimental question is which observations refer to the same underlying object. Even a complete set of separate distributions can lose that linkage.

## 6. What the quantum statement actually costs

A group element, a distinct linear operator, a distinct quantum channel and a distinguishable stored preparation are four different objects. The [quantum dimension proof](Quantum.md) separates them. Write 2s for commutator rank, l for radical dimension and ε for whether the square is nonzero on that radical. The smallest faithful complex unitary representation of the minimum group, with the common sign acting as −I, has dimension

    2^s (1+l−ε).

Paired directions force independent eigenvalue flips. Central directions need relative signs across sectors. One negative-square direction can use iI. Thus going from 32 to 64 elements can leave the required complex dimension at four. Another 64-element law needs eight. If every distinct class modulo sign must give a distinct conjugation channel, even iI disappears under conjugation and a relative sector is needed for that direction too. The dimension becomes 2^s(1+l). [Physical review](Physics.md)

The [native quantum calculation](receipts/interference.json) gives plus-port probabilities 1 and 0 for coherent opposite relative signs, and 1/2 after complete path marking. It assumes coherent control and calibrated readout. [Restoration without calibration](S07.md) can fake perfect return. [Internal comparison without reference](S11.md) can hide an entire reversal. [Conditional branch data](S23.md) can expose a difference that an average hides. These examples block a deduction of physical interference from algebra alone.

## 7. The common foundation and its limit

Here is the shortest version I can defend. **A result may replace its history precisely for the uses that survive the replacement. A result becomes an actor when the same rule can use it again. Agreement of those uses across shared participants is what lets a local rule become an algebra.**

The first sentence is the [recovery theorem](../../obelisk-v7/core/Obelisk/Recovery.lean) applied to the chosen contexts. The second names a physical or formal permission. The third has a proof here under the explicit binary, sign and reassociation hypotheses. A selector for which encounter actually happens is still missing. The [suffix witness](S22.md) and [routing collision](S21.md) show why future agreement cannot repair every loss of evidence about occurrence. The [first pass's reversible memory theorem](../weave-01a28a52/Theorem.md) begins after a command menu has been chosen and prices execution over time. It answers a different question from the smallest signed multiplication.

I would keep the original demand that the dualities emerge. Paired coordinates follow from cancellation and comparison. Sign transmission follows from the short reuse test under order reversal. A fourth phase or an acting hidden direction follows from the completed law in the indicated branches. Two forms per charge, participation of every formal direction, access to repeated trials, calibrated amplitudes and physical occurrence remain separate assumptions. The counterexamples explain exactly what is lost when each is removed.

[Logic review](Logic.md) · [Composition review](Composition.md) · [Physics review](Physics.md) · [Every session and source boundary](Evidence.md)
