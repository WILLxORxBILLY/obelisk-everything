# What can the product remember when a division moves?

[Move the divisions](Seams.html) · [Formation](Product.lean) · [Necessity](Division.lean) · [All history words](Words.lean) · [Autonomous return](Return.lean)

**The product can carry the original vacancy's location through arbitrarily many moves of the divisions. It takes no additional register. It takes a consistent order of the two source roles.** If both orders remain possible and their choice is unrecorded, even the entire final triple with all future probes is insufficient.

## The experiment

Use two sites L and R on one field and B on the other. A clean vacancy is the group identity, packed as 0. This is stronger than a zero visible label. On the active distinct contacts studied here, the histories belong to the existing 16-state group Q₈ × C₂. A label is the low two bits. Among the 12 active histories, each has eight possible active partners with a different visible label.

In the earlier [launch experiment](../compatibility/Launch.lean) a write reads the two visible labels and applies their fixed lifted generator. The following two inputs both reached (9,10,11). Here, at the very first write, let u be the history on the vacant site's field and v the history across the boundary. Multiply the complete histories. With u first the two trajectories start as follows.

| Before | After filling | Ordered total L R B | After retiring | After eight writes |
|---|---|---|---|---|
| (0,10,11) | (1,10,11) | −1 | (1,0,11) | (0,10,11) |
| (9,0,11) | (9,6,11) | +1 | (0,6,11) | (9,0,11) |

The visible command is unchanged in this regime. The persistent update has changed. In particular, the new write can sense the signs of the two sources. A command computed from visible inputs alone cannot reproduce it on arbitrary signed inputs, even with independent helpers. See [Access](Access.lean) and [Observers](Observers.lean).

## Why it works

Use ordinary group notation in this paragraph, with identity 1 and the central sign −1. The two active histories square to −1 and anticommute. For a left vacancy, the full product is (uv)uv = −1. For a right vacancy it is u(uv)v = +1. In the opposite multiplication convention both signs swap. Choosing which register to call L for calculation has no physical effect. Exchanging the sites exchanges the decoded answer. No distinguished axis, external clock or stored address is used. The same-field versus opposite-field distinction is intrinsic to the destination. Choosing which role comes first is an additional convention.

A move across the first division takes (x,y,z) to (xg,g⁻¹y,z), with g the ordinary generator of the untouched site's visible label. Use the corresponding operation on the other two cyclic pairs. The [previous certificate](../compatibility/Closed.lean) checks preservation of the full total for all three moves, including the wrap-around pair because the total is central. All claims about division moves allow arbitrary finite sequences of exactly these moves. A division move is a simultaneous redistribution of history, a separate operation from a single physical write.

[Product](Product.lean) proves that the total decodes the vacancy for every arrival and subsequent move sequence. [Return](Return.lean) shows that every relocated triple is still a valid formation, with the same vacant address and possibly different source histories. In particular, erasing the inferred participant and applying the formation rule again gives exactly the relocated triple.

## Making the vacancy travel

At each candidate destination x compute its proposed next history (uv)x, taking u and v relative to that candidate. Require active distinct sources. Disallow any proposal that leaves a visibly empty register with nonidentity history. Both sites apply the same test.

Immediately after formation, writing the new participant again would leave −1. Writing the older one gives the identity since (uv)v = −u and (−u)u = 1. Thus only the old participant retires. Each transfer replaces u by uv, reverses the vacant address and leaves v untouched. Two transfers take u to −u. Four bring every register back exactly. With the opposite order the same proof uses v(vu) = −u. This cleanliness condition is a supplied restriction. Reversible writes alone permit a marked vacancy.

[Exact enumeration](mechanism.log) found 192 clean starts per order, 384 recurrent states and 48 cycles of length eight. The eight-write claim concerns uninterrupted operation. It does not promise that an unknown redistribution of the histories will cancel on its own.

## Why an order is necessary

Fix a local formation function f(u,v) that fills the vacancy and leaves the sources intact. Require the resulting visible triple to be active and distinct. An observer gets the complete relocated triple and all possible future redistributions. The earlier rank certificate supplies paths to canonical representatives. [Division](Division.lean) proves that recovery is possible exactly when the sets of totals for left and right formation are disjoint.

If f(u,v) = f(v,u), compare (f(u,v),u,v) with (v,f(v,u),u). These are cyclic permutations, hence have the same total, yet the vacancy was on opposite sides. The two triples can actually be moved to one common state. This argument covers arbitrary symmetric formation functions in the stated class.

[Words](Words.lean) allows f to choose any finite product of the two input histories, with length, repetitions and order depending on the inputs. Inverses are expressible by three copies. The only elements generated with the required third label are uv and vu. Mixing conventions across inputs produces an opposite-side collision. Thus precisely two complete functions work, each using one order everywhere. This stronger classification uses no independent group constant. It concerns a uniform rule relative to the destination, with both fields and their roles given.

Even before moving a division, (0,2,3) using same-field first and (1,0,3) using opposite-field first both form (1,2,3). One bit specifying the order suffices and is necessary on the combined family. An extra per-event bit is unnecessary if a single order is part of the law.

## What gets lost

The vacancy's address is distinct from the entire starting configuration. The latter includes the two original source histories. When the redistribution sequence is unknown, all 96 pairs at a given address can reach a common triple. An index with 96 values suffices to distinguish them alongside the address, or seven binary probes. With the movement sequence available, undoing each move by three more and reversing their sequence restores the original full triple. The vacancy can then be erased exactly. Recording that sequence would be extra memory.

[Originals](Originals.lean) proves both bounds over the full future observation. The lower bound embeds 96 distinguishable starts into every adequate supplementary record. The upper bound gives an explicit index of the two input histories. [Native and local checks](exact.log) replay the seven binary probes and the reconstruction by known inverse paths independently.

## How to check the result

- [Obelisk order constraints](order-graph.json) compare each of the 96 source pairs with the first one. The opposite-side collisions rule out either disagreement with its order. A common third phase and two complementary ports encode each binary choice. The incidence fold counts six assignments including the three placements of the common phase, giving two orders. Requiring symmetry of the product of the first pair under reversal of the source roles makes this graph infeasible. The graph solver checks the same constraints. [Code](mechanism.py) and [run](mechanism.log).
- [Native observations](observations.json) and [local observations](observer-local.json) cover the full 192 reachable triples per order and the three redistribution actions. In a fixed convention the total alone suffices. Mixing both conventions without identifying them costs one bit. Retaining only the visible labels at a fixed convention also costs one bit. [Observers](Observers.lean) covers all finite future probes. The older mixed write stays subject to its previous collision.
- The [viewer](Seams.html) distinguishes undoing a known move from decoding the address without looking at the move list. The [scripted viewer check](demo.cjs) uses a DOM stub.
- Run `sh replay.sh` in this folder with the earlier local side studies present. It checks their saved controls, compares native receipts, compiles the new modules in sequence, then runs the [axiom audit](Probe.lean). This is a side study with no changes to the live registry. The only permitted dependencies in [proof.log](proof.log) are the three standard axioms.
