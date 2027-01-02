# What changes when ancestral readings cannot be pooled?

**Result.** A child can be permanently unpredictable to each whole parent branch, even when every route changes its input and every act has parents. That gives local novelty without a first act. On an unchanged case every pair distinguished by the child was already distinguished somewhere. A hidden transfer can supply a new distinction relative to all old observations.

[Interactive lab](Lab.html) · [Reproduction, sources and handoff](HANDOFF.md) · [Lean](Carry.lean) · [Run log](Replay.txt)

![Separate branches, a travelling input and every active route](Preview.png)

| Question | Result |
|---|---|
| Does the immediate split tell us what a single branch knows? | [Equal shapes, opposite recovery](FORK.md) |
| Can that ambiguity persist indefinitely? | [Two infinite completions of one finite seed](LIMITS.md) |
| Can we read without pooling? | [A single carried probe, one final read](CARRY.md) |
| Who supplies the order of turns? | [Sharp preparation and travel costs](PRICE.md) |
| Does change at every route force a beginning? | [Unique fully active assignment](ACT.md) |
| Can a new pair escape every earlier reading? | [Two hidden routes and an exact distance threshold](INCIDENCE.md) |

## The experiment

Use the [previous act identity](../act-identity/README.md) and the [order-free tree](../intrinsic-order/TREE.md). The same nonzero profile x denotes a distinction and its native act. Its reading on the unknown case v is qₓ(v)=B(x,v). A positive parental explanation a,b→z is the native produce(a,b)=z=a+b with B(a,b)=1. Cases initially range over the whole separated binary profile space, including zero. No clock, privileged origin or installed joint reader is assumed.

## What the earlier argument priced incorrectly if used operationally

The [earlier frontier identity](../intrinsic-order/BRIDGE.md) remains an identity of functions. The record (qₐ(v),qᵦ(v)) determines q_z(v). Possessing both correct answers on the same case is an extra capability. An identity does not transfer a bit between sites.

We therefore ask three distinct questions, in increasing order of granted access.

* **One reading.** The observer may choose any single strict ancestor, without carrying information from a previous reading. The choice may depend on public structure. A case-dependent choice is itself a channel.
* **One branch.** For each parent separately, give the observer even the whole tuple of readings in that parent's ancestry, including the parent itself. No cross-branch observations. This stronger control tests for hidden shortcuts. It is not presumed available.
* **Pooled.** Only as a positive control, allow both parent readings on the same case. A direct probe of the already constructed child is a different way to obtain the answer.

## The first forced gain

For any two distinct nonzero profiles x,z, the two functionals qₓ and q_z are independent over the binary field by separation. Hence all four pairs of answers occur. For every strict ancestor x different from z and every observed bit qₓ(v), both values of q_z remain possible. Thus **no single ancestral reading determines the child**. Once the child itself is read the answer is determined. In a finite uniform model this gains exactly one conditional bit. The ambiguity result needs no probability law.

But an individual pair of cases is a different meaning of distinction. For d=v+w and a positive product,

    q_z(d) = qₐ(d) XOR qᵦ(d).

If the child separates v,w, exactly one parent already separates them. Equivalently Δq_z is the symmetric difference of the two parental separation sets. No pooling is needed to prove that pointwise statement. It does not tell a site which parent separated the pair. In logical terms, for each individual observer there can be a pair it misses, even though no one pair is missed by both parents and separated by the child.

## Reopening every old branch

[audit.py](audit.py) reacquires 64 historical port contacts and 2,048 movement answers with native force, validates the full [comparison rows](data/AllRows.obl) and loads the [previous finite dependency witnesses](../intrinsic-order/data/tree.json). It asks native covers for each parent cone independently. The returned collision drives the ambiguity certificate. Where covers succeeds, breadth-first search on the learned comparison rows finds the shortest XOR recovery and native derive checks it. For finite banks linear separation proves minimum subset size even allowing arbitrary decoding. A dependent subset can be shortened. A target outside its span admits a probe on which all retained answers vanish and the target does not.

| Finite witness | Products | Single parents sufficient | Neither full branch sufficient | Branches sufficient with two reads | With three |
|---|---:|---:|---:|---:|---:|
| Original closure | 33 | 0 of 66 | 16 | 14 | 3 |
| Full menu | 50 | 0 of 100 | 16 | 28 | 6 |

In the full menu, product 253 has parents 255 and 2. The branch at 255 alone contains readings 254 and 3, whose XOR is already 253. Product 176 admits a three-reading shortcut through 182, 249 and 255. In contrast both full branches of product 255 fail in this finite witness. A failure on a truncated branch cannot by itself exclude a deeper shortcut.

[Exact ledger](data/audit.json) · [Original tests](data/LocalPorts.obl) · [Full tests](data/LocalFull.obl). The two finite witnesses were built for a different purpose. Their counts are not sampling estimates. For a bank of m rows at rank r the subset search visits at most 2^r states, considering m transitions per state. It optimizes number of binary ancestor readings on the same case, excluding their preparation, acquisition and routing.
