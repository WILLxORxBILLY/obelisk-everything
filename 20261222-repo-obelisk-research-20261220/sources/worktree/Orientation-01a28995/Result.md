# Can one charge determine every orientation?

**Yes, in the precise stabilizer sense of the previous pass.** A signed participant can consist entirely of a relation between its others. Fixing that relation can leave only the identity symmetry. This disproves the proposed inference from exclusively relational constitution to a residual symmetry.

## A charge made of its others

Take three interchangeable marks. For each mark its two forms are the two ways of ordering its others.

| Charge | Forms |
|---|---|
| A | BC, CB |
| B | CA, AC |
| C | AB, BA |

There is no preferred positive column. Fix BC. Its first and second roles fix B and C individually. A is the only remaining mark. All six forms were interchangeable before the choice. Fixing just {B,C} leaves the swap of B and C.

So far this only proves a fact about the marks. Could the encounter itself admit additional symmetries hidden by the notation?

## Throw away the marks

For two different charges, take the unshared mark of the right input, then the unshared mark of the left. Reverse the result exactly when both inputs begin with the shared mark. This witness uses only equality and position. Exchanging inputs reverses the answer since the test is symmetric and the unshared marks trade places. The answer belongs to the remaining charge.

| First input | CA | AC | AB | BA |
|---|---|---|---|---|
| BC | AB | AB | AC | CA |

Erase the names. **Take the only result occurring twice in the given row.** Call it b. Now read that very row at the opposite of b. Call the answer c.

    x = BC        b = AB        c = F(BC,BA) = CA

This gives one form of each charge. Their opposites exhaust the remaining participants. All mark permutations preserve the rule and act transitively, so the calculation holds for every root. Any symmetry fixing x fixes its repeated answer, then the opposite column and that column's answer. It must fix all six. Even opposition itself is recoverable from the encounter domain as the sole distinct inactive partner.

The decoder uses only one outgoing response row and the pairing. No other row, external sign convention or record of earlier events is required. Given access to the whole law, iterating the repeated-answer operation gives the same two cyclic orientations.

    BC → AB → CA → BC
    CB → AC → BA → CB

A trivial stabilizer permits other conventions too. The displayed rule specifies which relative orientation is recovered. The proof neither selects an absolute positive sign nor guarantees that any probes execute.

## What is forced by the three-mark description?

Suppose the only relabelings under consideration are the permutations of three marks acting coherently on two forms per mark, and suppose these permutations act transitively on all six forms. Then the ordered-others representation is forced up to relabeling. The six permutations send a chosen form to six different images. Pair that form with an order of its others and transport along those six permutations. Each form is reached once, so this gives a well-defined bijection respecting all permutations and the projection to the underlying mark. Its initial pairing has two conventions. This is why the order model is natural. A coherent transitive action of the mark permutations is a hypothesis. Extra symmetries of the entire encounter have to be tested separately, as above.

## Why the sign can nevertheless disappear

The first two orders BC with CA and CA with BC produce AB and BA respectively. Put each answer in the very same source role.

| Source | Receiver CA | Receiver BC |
|---|---|---|
| AB | CB | CA |
| BA | CB | AC |

Every form has a distinct action row. Every permutation of the underlying charges is allowed. Still, one receiver loses the distinction and one preserves it. Even requiring every participant to have an observable orientation somewhere leaves this example intact. A fixed reference frame and a sign-sensitive continuation are different properties.

For a matched control, reverse the initial result whenever the shared mark has the same position in both inputs, including when both positions are last. This is law 1686. Each row now gives four distinct answers. Simultaneously reversing the two other charges fixes the root and preserves the law. A fixed receiver therefore sends opposite inputs to opposite answers. The previous [two-stabilizer theorem](../Signed-Encounter-01a28995/Result.md) stands. The premise that would make it automatic fails.

## The unsigned limit

Grant the unsigned three-charge comparison only. If the signed forms are prospective independent lifts, flipping one other charge's two forms preserves all comparisons and the fixed participant. No intrinsic decoder can distinguish those alternatives. Even with a signed root fixed, two other free signs have four completions and require two binary answers to recover. If the charge is literally its unsigned comparison row, those two forms have already collapsed to one row. A free orientation is then absent from the quotient.

A relational orientation can be forced without any ordered input fields in other structures. See [the uncolored binary example and exact criterion](Binary.md). No result here derives a chosen encounter table, the existence of a first signed result or actual scheduling from bare inequality.

[Verification and source guide](Audit.md) · [Turn index](Reader.html) · [Lean proof](Probe.lean) · [Finite checks](test.py)

## One row fixes the roles and still leaves a prediction undecided

Keep the same four column names. Two laws (1236 and 1812) agree exactly on the displayed row and therefore its reverse column. Both allow all permutations of the three unsigned charges, are transitive on the six signed participants, and have distinct rows. The intrinsic one-row decoder gives the same frame in both. Yet CA meeting AB gives BC in the first law and CB in the second. The missing fact is about how the other participants respond to each other. The observation cannot determine that fact even though no relabeling fixing the root can move any participant. [Native collision](receipts/two-laws.json)
