# Can every participant be replaced?

[Rotatable vector model](index.html) · [Lean log](check.log) · [Replay](replay.sh)

Use exactly the [previous definition](../reciprocity/Return.lean) of collective replacement. A group S reproduces x when for each target t, x reaches t iff every member of S reaches t. This is equality of the common targets with the row of x. It compares existing incidences. It does not assume that any group acts, computes, or must preserve anything. No rule can be called replacement without saying which property is compared. Changing the target could change the answer.

## The Two Children Theorem

Use all nonempty finite binary strings. Two strings are other if they have different symbols at some position that both possess. The relationship is symmetric and silent on the diagonal. Each string sees at least one other. Profiles are all distinct, as proved in [Tree.bare](Tree.lean). The binary strings describe one counterexample. Bare otherness need not generate strings or binary branching.

For any x and t,

    D(x,t) iff D(x0,t) and D(x1,t).

A mismatch already present survives both extensions. If there is no mismatch, either t ends first or its next symbol agrees with one child. Thus the two children, themselves mutually positive, reproduce the parent exactly. Both have strictly more positive answers than the parent. Every position has this property, including every replacement. No duplicate profiles and no terminal positions are needed.

## The Missing Target Theorem

[Core.lean](Core.lean) works for any relation F between arbitrary types. A profile is indispensable if every group reproducing it includes at least one participant with exactly that profile. This differs from demanding a specific individual.

A profile is indispensable iff **there is a target missed by this profile but reached by every strict superset profile**. Every member of a reproducing group must contain the original row. If the group uses only strict supersets, the target defeats it. Conversely if no such target exists, taking all strict supersets reproduces the row. The empty intersection convention matches the previous study. For a silent diagonal, the missing self-target already prevents an empty group from reproducing any row.

## The Vanishing Basis Theorem

Call a family sufficient when it can reproduce each original row, without restricting the number of representatives. [CoreRows.erase](Core.lean) proves that a participant with a dispensable profile can be removed from *any* sufficient family. At a missing target, find a strictly larger row still missing it. A sufficient family must supply a row containing that larger row and still missing the target. It cannot be the removed row. This argument is pointwise and assumes no choice of a preferred replacement.

In the tree, every sufficient family stays sufficient after any finite deletion. Consequently no inclusion-minimal sufficient family exists. This statement concerns a static order of families, with no dynamic removal assumed. It does not permit deleting every position at once. An empty family cannot reproduce even one row.

## The Two Axes Theorem

[Tree.bothAxes](Tree.lean) proves that for any finite deletion list L there are groups S(x) of survivors such that

    D(x,y) iff D(a,b) for every a in S(x) and b in S(y).

One explicit choice uses every surviving row containing the original row. Alternatively in the string model use descendants deeper than any listed string for each removed participant. The result is representation given the groups. It is no claim that the induced table alone identifies the deleted names or their assignments. The fixed tree admits a simple finite construction by taking all continuations at any sufficiently large depth.

## The Active Profile Theorem

Now add the [earlier positive disagreement closure](Outside.lean). For every positive pair there is a position whose row consists of their disagreements. [Closure.antichain](Closure.lean) proves that if an active row is contained in another row, they are equal.

Suppose x sees y and a sees everything x sees. If a sees an extra t, x misses t. If y sees t, a bearer for y,t is seen by x and missed by a, a contradiction. Otherwise take u bearing the disagreement of a,t. Then y sees u, x misses u, and a sees u. Here x misses a since containment excludes x seeing a by the silent diagonal. Use u in place of t in the first case.

Every reproducing group for an active row is therefore nonempty and consists entirely of copies of that row. A particular individual is indispensable iff it is the only position with its row. No identification or uniqueness assumption was used. For example duplicating each position of a positive triangle preserves disagreement closure while making each individual replaceable by its twin. A silent row falls outside the theorem.

## The Profile Return Theorem

[Bridge.lean](Bridge.lean) connects the results to the preceding return laws. In the tree, for each chosen positive record some reverse table satisfies both nonempty-family triple-return laws while omitting that reverse. The quantifier is per record. No simultaneous omission of all reverses is claimed. With positive disagreement closure, even the forward singleton return law requires a copy of the original active profile in the returning group. The individual need not be the original.

## Checks

Use `sh replay.sh` under Lean 4.36.0. It checks seven modules using one job and warnings as errors, comparing three imported source copies to their originals. No Lake build. Run `node test.cjs` for 360 cases in the diagram. The simulated document checks answers and numeric coordinates, not actual browser rendering. No decoding or minimum repair experiment is posed.
