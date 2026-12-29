# Which distinctions does continued operation require?

[Problem and counterexample](README.md) · [Lean](Components.lean) · [Finite pair checks](Independent.py)

## Scope and lineage

Use the unguarded named-turn law in [Free](../../../3-studies/otherness/gamma-necessity-01a2913b/Free.md). The archived [Obligation](../../../3-studies/otherness/gamma-necessity-01a2913b/Obligation.lean) already proves that a mixed bit freezes a record in connected wiring, even allowing different underlying realizations. [Otherness-Propagation](../../../3-studies/otherness/Otherness-Propagation/README.md) §3 describes invariant **linear** subspaces of spanning menus. Here we characterize arbitrary reusable partitions on **fixed**, possibly disconnected wiring. No linearity of the record, spanning hypothesis, prescribed output, controller, probability or storage budget is needed for the classification.

Cases are distinct profiles of bits sᵢ on a finite named actor set. Let M be the fixed symmetric binary comparison matrix with zero diagonal. Requests are total. The i-th turn sends

    sⱼ ↦ sⱼ XOR (sᵢ AND Mᵢⱼ).

We work on any union of orbits, that is, any domain closed under these turns. They are involutions. This covers F18 with the menu's comparison profile as the state. Claims about additional hidden coordinates, guarded moves or varying wiring would need a separate argument.

## The component theorem

Connect actors i,j if Mᵢⱼ = 1. On an orbit a component varies if two reachable cases differ on it. A reusable record is a code with a well-defined update for every actor, including silent requests. It sees a component on an orbit if some turn in that component changes the code somewhere there.

**Theorem.** On a single orbit every reusable record is equivalent up to renaming its values to projecting the original bit vector onto a subset of the varying components. Every such projection works. The record is live at every state iff the subset is nonempty.

*Lower bound.* Suppose the same record value occurs with both answers at i. Turning i fixes that value since it fixes a silent representative. A positive representative and its successor therefore have the same value while differing at every neighbor. The ambiguity spreads through the component, so all its turns fix that value. Turning elsewhere carries the ambiguity to the new value because it changes none of those bits and the record is reusable. Thus throughout the orbit this component cannot be seen. Contrapositively, every bit of every seen component is determined by the record.

*Upper bound.* If two reachable states agree on the seen components, take a word connecting them and delete all turns of unseen components. Each deleted step fixes the record at that point and reuse propagates equality through the rest of the word. In the original bits the shortened word leaves the unseen coordinates untouched and has the same action on the seen ones. Hence it returns to the original state, proving equality of records. Conversely component projections update directly. Finally, if all turns fix the record at any one point then every word fixes it there, making it constant on the whole orbit. This proves liveness of any nonconstant projection. ∎

**Consequences on a nontrivial orbit with k varying components:**

* Exactly 2^k reusable partitions exist and 2^k−1 are live. Distinct subsets give different partitions since a turn changing any chosen component leaves all others intact.
* Two cases must be kept distinct by **every** live reusable record iff they differ on **each** varying component. Projection onto any one is a witness in the other direction.
* With one varying component every distinction is mandatory. With two or more, no nonconstant report is mandatory. Indeed the component orbits form a Cartesian product because disjoint turns can be executed independently. A function of either one of two independent coordinates must be constant.
* For any specified instantaneous view, its minimal F22 predictive state keeps exactly the components on which the view depends. A component is relevant if some two cases differing only there give different views. The full future record is reusable and must retain every relevant component. Projecting onto all of them suffices, since any irrelevant changes can be made one component at a time and the projection updates itself. Thus a connected orbit needs only one nonconstant view to force the full predictive state.

## Several orbits

For a component K, its projected orbit is the set of K-profiles visited in an orbit. Call K together with this set a **choice**, available to the orbit when the component varies. Sharing an actual K-profile already implies identical projected orbits, by closure under all K turns.

Two state orbits have either equal or disjoint images in the record. Indeed from a common record value all other values of either image are obtained by the same named updates. Group input orbits by these images. In each group the seen components are identical, since visibility is determined by the action on the image. Equal record values force agreement on all those bits by the lower bound, even across orbits. Conversely take states x,y in one group with matching seen profiles. Some z in x's orbit has y's record value. Then z matches y on seen profiles, so x and z have the same record by the single-orbit theorem.

This proves the complete description. Choose groups of orbits, a common set of seen components per group with identical projected orbits there, and keep the group identifier and those bits. Every choice of this form works. For liveness require a nonempty selection of varying components per group. A singleton orbit makes global liveness impossible, so exclude such orbits in the following statements.

* Two cases can merge in a live record exactly when they agree on a component varying for both. Sufficiency follows by grouping their orbit or orbits on that projection and leaving the rest individually identified. More generally a set of cases can share a value iff they all match on at least one common varying component.
* A coarsest live record exists iff **every** orbit has just one varying component. In that case group by the one available choice and keep its bits. With two options in any one orbit, the only common factor of the corresponding projections there is constant, contradicting liveness.
* Unavoidable pairs need not suffice as a test of simultaneous mergers. On three planes take three states active respectively on pairs of planes AB, BC, CA with the same local nonzero point at every active position. Each pair can share a record value. All three cannot.

## Exact minimum size, if size is made an objective

Give each available choice a weight equal to the size of its projected orbit. The fewest values in a live reusable record is **the minimum total weight of choices covering all input orbits**.

Every group above retains at least one choice, and has at least that many record values. Pick one such choice per group, deduplicating identical choices, to obtain a cover of cost no greater than the record size. Conversely assign each input orbit a covering choice and output its identifier and its projected bits. These update together and are live. This proves both bounds.

Every minimum record must keep exactly one component per group. Otherwise projecting away one of two varying coordinates strictly decreases the Cartesian product size. Nor can two different groups in a minimum record use the same sole choice, since merging them saves values. In particular, two cases can merge in **a minimum record** iff some optimal cover contains a common choice where they match. Assign both orbits to that choice. Any other unused choice could be removed, contradicting optimality.

This optimization can encode arbitrary finite set cover in a compact description. Give each set one independent binary plane with two actors. For each element include the entire orbit active on exactly the planes of sets containing it, with all other planes zero. Assume every element is covered. Duplicate membership patterns can be identified. Each varying plane has three possible profiles, so the minimum size is three times the minimum number of covering sets. This is a statement about the incidence description. Expanding the state space can take exponential size. No complexity lower bound for an explicitly listed transition table is claimed.

## Verification

Lean 4.36.0 (611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9), Python 3.12.14, all local exit 0. Run from this directory in the checkout.

```sh
tmp=$(mktemp -d)
git show d92abba426b55635cc47e15e88d22c280556e9bf:3-studies/otherness/gamma-necessity-01a2913b/Obligation.lean > "$tmp/Obligation.lean"
(cd "$tmp" && lean -o Obligation.olean Obligation.lean)
lean Components.lean
python3 -B Independent.py
```

The original Obligation.lean (blob 4ef0a22946118ed93f0da56cc96e150b07d962d5) was separately compiled unchanged. Its freezes and recover use Quot.sound, changed and wiring also propext. The new independent Lean file proves the lower bound, the classification using record reachability and visible bits, the converse reuse of projections and the exact universal pair theorem on one orbit. Dependencies reported for necessary, classify, one_orbit, projected and forced are propext, Classical.choice, Quot.sound. No new axioms or proof holes. The consequences, cover reduction and grouping description have written proofs.

Independent.py tests all loopless undirected graphs on two through five actors on the full contact bit cube with fixed states excluded from the live test. It generates the least reusable equivalence merging a pair directly by closing under named updates. If this already freezes a record value, further merging cannot restore its liveness. Comparison with the varying-component criterion gives these counts.

| Actors | Graphs | Pairs tested | Forced apart |
|---:|---:|---:|---:|
| 2 | 2 | 3 | 3 |
| 3 | 8 | 129 | 120 |
| 4 | 64 | 6,157 | 5,829 |
| 5 | 1,024 | 464,175 | 451,380 |
