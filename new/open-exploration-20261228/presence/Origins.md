# Does the presence of an expression prove it was enacted?

[Lean lemmas](Seeds.lean) · [Native four-position case](Twins.obl) · [Exhaustive checks](Seeds.py)

**Availability alone leaves occurrence open. Permanently retained products can carry evidence of an event when the starting supply is constrained.** The interesting case is when we have no list of the starting items.

## What existence means in the sources

[F1](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F1/text.md) calls U the collection of available items. [F3](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F3/text.md) assigns a query to each. [F7](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F7/text.md) takes their linear span. The [implementation account](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/obl-implementation-edition/Implementation.md#L97) separates a source occurrence, a value and an enacted interaction. The [operational discussion](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md#L1837) calls a launch the beginning of an acting unit. If that is what is present, a launch is given. It does not follow that the unit has executed even one of its queries. The [enactment discussion](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/obl-complete-edition/Foundations.md#L1074) explicitly permits a question to remain unresolved.

One could try a stronger relational test. Require every item to be needed to distinguish two possible probes. The two-item table with one positive edge already has a perfect pairing on its profile space. On that space both anchors are indispensable, since either reading alone distinguishes only two of four profiles. An unperformed turn and a turn followed by its inverse still give identical profiles. On the two original items alone either anchor suffices, illustrating why the probe domain matters. See [the earlier irreducibility audit](../../../3-studies/otherness/Otherness-Actuality/Instantiation.md) and [the empty-history test](../events/Start.md).

## Test an origin condition instead

Use the [permanent product model](../events/Birth.md). X is a finite set of named present positions. A positive comparison of existing a,b can append one fresh position c with row Q_c=Q_a+Q_b. Each paid act here is exactly one such production. All positions persist. A **triangle** is a triple of this kind. Any two of its members can produce the third by self-silence and bilinearity. Roles are positions even if several positions have identical profiles.

A supply is any subset from which all X can be produced using just these positions. Call it **irredundant** when deleting any one supplied position makes this impossible. This is inclusion minimality. It does not minimize cardinality or choose an execution order. Assume only that the initial supply was irredundant for this test. No register rule imposes this economy on the actual origin.

### Theorems

1. Some act is forced exactly when X contains a triangle. Every individual position can nevertheless be in an irredundant supply. It can also be absent from some such supply exactly when it belongs to a triangle.
2. For a profile that can be produced, let m be the number of its positions. At least m−1 productions of that profile are certain. The bound is sharp separately for each profile.
3. A particular unordered pair of positions is forced to have acted exactly when its product profile occurs at least twice and **that pair is its only possible producer**. More generally a family of producers of that one profile is forced at least m−1 times if it contains all producers. If it omits even one, it can be avoided entirely.

### Proof

Any triangle makes the full supply redundant. With no triangle nothing can be added. A member can be omitted by starting from all other positions and minimizing if it is in a triangle. A position in no triangle can never be added.

To see that a specified position x can always be supplied, only the triangle case needs work. Choose a present probe t with B(t,x)=1. Call the positions having reading one **positive for t**. In any triangle there are zero or two such positions, by XOR. Connect the two by an edge whenever there are two. Supply all positions with reading zero and one representative of each connected component on the one side, choosing x for its component. This suffices since an edge's third member was supplied, so one can follow edges. A component can never receive its *first* member through production since one parent would already be in it. Each of the chosen representatives is thus indispensable in this supply. Delete redundant zero-side supplies until none remain. This proves the first assertion. [Presence.seed](Seeds.lean) formalizes the component obstruction.

All copies of one producible profile have the same possible producers. Neither parent can have the product profile since the parents compare positively. Suppose two copies were supplied. Keep just the first of those two and use it in place of the second whenever needed. No positive step can require two equal profiles as its two parents. After everything else is available produce the missing copy. The original supply was redundant. Thus at most one copy was supplied. The preceding construction shows that any desired copy can be the one, proving sharpness.

Choose an irredundant supply containing one such copy. Use that representative whenever the history calls for a later copy. Delay every other copy until all other profiles are present. At that point any one chosen pair of producers can make every delayed copy. This proves the family and individual claims. Crucially, the lower bound only needs **at most one starting copy of the product profile**. Irredundancy implies it for producible profiles. Multiple positions of an unproducible profile must all be supplied.

## A certain interaction with no certain product position

Let a and b compare positively, with c and d both having the row of a+b. The possible irredundant supplies are ab, ac, ad, bc and bd. Every position occurs in some supplies and is missing from others. Yet a and b have to act together. Their contact is the unique way to create a second copy of c's profile. From ab they must do it twice. From ac they can first make b, then make d by comparing a and b.

If all four can be supplied initially, nothing forces that contact. The whole initial table is then exactly the same observable table as the produced one. [Twins.obl](Twins.obl) computes the turns and checks profile recovery, including the collision of c and d. The origin and history labels in its second test come from the argument above. [Seeds.py](Seeds.py) independently computes all successful supplies and intersections of compulsory contacts over all possible production orders by backward recursion, on every nonzero symmetric self-silent table through six positions. It checks the criteria on the tables admitting triangles.

## A constraint that follows without any assumption of economy

For any actual construction, agreement of two probes on every supplied position implies agreement on every product, step by step. [Presence.recover](Seeds.lean) verifies this [D4 principle](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D4/text.md) for arbitrary histories. The supplied positions therefore already distinguish everything the resulting comparison profiles can distinguish. The actual production can still matter because a new position can serve as a parent. This motivates measuring the difference between a sufficient set of readings and a sufficient set of starting positions.
