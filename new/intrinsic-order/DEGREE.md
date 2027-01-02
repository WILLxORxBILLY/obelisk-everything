# Finite primitive contact cannot supply the bound

It is tempting to argue from finite expression syntax, finite descriptions, finite raw neighbourhoods or a finite list of primitive answers per act. The following *single* model defeats all four routes, even if the raw ports are kept as a distinguished set.

## Two-sided path

Let the original ports be consecutive two-element subsets pᵢ={i,i+1} of the integers. This labelling is for the proof. The structure on ports is just adjacency on an unoriented two-sided path. Compare finite even sets by the parity of intersection and use symmetric difference for other. This is alternating. On the generated span it is separated by the original ports. A set silent to all pᵢ has constant membership along the entire path and finite support, hence is empty.

Each port meets exactly two ports. The positive production closure of the ports consists exactly of **all two-element subsets**. Edges with one common endpoint produce the third edge of their triangle. Any finite interval can be crossed by a finite expression, giving its endpoint pair. No other type of set can be produced positively from two edges. Each resulting act meets at most four raw ports. Nevertheless, for the act {i,j} every third integer k gives the decomposition

    produce({i,k},{k,j}) = {i,j}.

These are all its decompositions. Thus no act has finite branching. The closure is connected and countable, so the [tree extension theorem](TREE.md) applies. An enlarged carrier with **all** nonzero finite even sets is also connected and closed. Indeed two different nonzero profiles define independent binary functionals, so they have a common positive probe. That carrier is still countably infinite and each element still has finitely many raw positive readings. The tree theorem therefore applies to this version as well.

Even with the primitive port subset marked, translations move every finite nonempty profile, and a reflection exchanges any two specified raw ports. No selected first act or invariant strict total order can survive these symmetries. The proof does not use a prior orientation or origin on the path. F2 assumes at least one positive comparison. [F7](https://github.com/WILLxORxBILLY/obelisk-everything/blob/479904b6f2ffff877f056d3c17cc427059ed5bdd/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F7/text.md) explicitly notes that finite rank does not follow from F1–F2. A language implementation with a finite declared model bounds that particular run.

## Exactly what finite inspection misses

Replace the path by an odd cycle on n≥5 points. The same incidence calculation works because the constant one vector has odd weight. Port comparisons separate all even sets. There are n(n−1)/2 distinct positively generated edge acts, each with n−2 possible decompositions. Every original port still meets two original ports. Each generated edge still meets at most four original ports.

Any finite computation on a specified finite patch of the infinite path using compare, other, produce and turn, followed by deterministic operations on the same read tables, agrees with a sufficiently large odd cycle. Embed all mentioned ports and their immediate neighbours in its interior. The Gram entries are identical. By induction each expression has the same coefficients on its input ports in both models, so all compared values agree. A finite proper path of cycle edges is linearly independent in the incidence representation, just as on the line. Thus even equality of the generated profiles agrees. An adaptive procedure that halts after such a finite set of inspections follows the same transcript. A global enumeration or an oracle for completeness is a different resource.

A sharp example uses only local exploration from one port. Each question opens an already discovered raw port, returning the complete pair of its neighbouring port names. Names can be tested for equality only. Given the promise of an n-cycle or the two-sided path, the worst-case number of openings to distinguish them is **n−1**. After k distinct openings the opened ports form a contiguous interval. Until k=n−1 the two exposed ends can be distinct as on the path. At k=n−1 they coincide on the cycle. Reopening an old port gains no information. No finite stopping rule can certify the infinite alternative against cycles of unbounded size. This calculation concerns the specified neighbour-list interface, without free adjacency or number-of-ports queries.

## Exact native test

[ports.py](ports.py) asks native force for the input rows and for vanishing of each candidate product. Only positive native answers extend the bank. Terms are deduplicated by their complete profile, including the relation among all n raw rows. Every predicted profile and every decomposition through the first port is checked again on actual nested expressions. The omitted final layer has no fresh outputs.

| Raw ports | New acts by construction depth, including ports | Distinct acts | Decompositions per act | Native rerun |
|---:|---|---:|---:|---|
| 5 | 5, 5 | 10 | 3 | [Ring5](data/Ring5Closure.obl) |
| 7 | 7, 7, 7 | 21 | 5 | [Ring7](data/Ring7Closure.obl) |
| 9 | 9, 9, 18 | 36 | 7 | [Ring9](data/Ring9Closure.obl) |
| 11 | 11, 11, 22, 11 | 55 | 9 | [Ring11](data/Ring11Closure.obl) |
| 13 | 13, 13, 26, 26 | 78 | 11 | [Ring13](data/Ring13Closure.obl) |

[All parent pairs at the chosen port](data/rings.json). The native search tests choose(N,2) distinct pairs for N acts and stores that many pair keys. Each displayed vanishing test reads n projections. The infinite result is a proof by construction, not an extrapolation from these finite runs.
