# One exchange recovers the cube's neighbour response

[Earlier work](../self-enactment/COLLECTIVE.md) obtained the adjacency matrix by adding increments of twelve exchanges and applying a parallel update. Remove both assumptions. Ask a **single static question** at one original port p. The three neighbours are u, v and w. They each meet p, and are pairwise silent.

    s = produce(produce(produce(p,u),v),w)
    answer = turn(s,p)

All three products are positive. Thus s is p+u+v+w. Since p meets its three neighbours, B(s,p)=1, and the answer is the profile of its neighbours. All plus signs here describe the values computed by produce. No changes from different turns are combined. The expression itself has three produce nodes and one turn. No trace or iteration enters.

There are six orders of the three neighbours. Each gives the same expression value. In fact the unary functions x ↦ produce(x,u) and x ↦ produce(x,v) commute on **every** input exactly as needed here when B(u,v)=0. If either contact is cold, both two-fold compositions give zero. If both are hot, both give the sum of the three profiles. This proves order independence without issuing one of the orders. The same construction works at every vertex of odd degree with independent neighbourhood. At even degree the final turn of this formula is cold.

## What is forced in the cube

Treat the eight counterfactual answers as a function on ports, a static table. Require a deterministic actor value natural under simultaneous port renaming, produced from the original anchors using only positive produce nodes, that could move the specified port. These are explicit criteria for **which exchange**, not a premise that any exchange has happened.

The cube symmetries fixing port zero permute its three coordinates. A fixed coefficient mask must be constant on each of four distance shells. For contact with port zero the first shell must be included. This gives eight possible masks. Intersection with the full native production closure leaves just 22 and 23. Transitivity transports the same choice to all other ports.

| Actor at p₀ | Answer | Minimum produce gates from ports, allowing sharing | Mutual table of the eight possible answers |
|---|---|---:|---|
| 23, port plus neighbours | 22, neighbours | 3 | Original cube |
| 22, neighbours | 23, port plus neighbours | 4 | Zero |

Therefore either of **two separate additional criteria** selects the first row uniquely within the production menu.

* Minimize the number of binary produce gates to construct one actor value. [single.py](single.py) explores every bank obtainable with at most four gates, allowing sharing. Banks retain all old values. Zero or already available outputs cannot help at minimum. The four search levels have 12, 114, 964 and 7,623 banks. The cost is specific to the constructor menu. It is not the original count of change gates.
* Require that the alternative answers, if themselves regarded as a comparison system, retain at least one positive pair. Write B for the cube adjacency. The two tables of answer columns are B and I+B. Since B²=I, their comparison matrices are BᵀBB=B and (I+B)ᵀB(I+B)=0. No answers are made resident. This is a test of a function, not a round. The original positivity condition on the input alone does not impose positivity on this answer family.

[Single.obl](data/Single.obl) checks all 48 directed expression orders and both tables. [Alternatives.obl](data/Alternatives.obl) runs native force across all eight masks, with both deletions. Allowing arbitrary other terms leaves four positive-table choices. Dropping the positive-table condition leaves two produced choices. [Exact ledger](data/single.json).

The three neighbours cannot be placed in a unique serial order by a symmetry of the marked port. A response value can be unique even when its literal expression has to choose a first port. Under equivalence by the commuting unary productions the six expressions above give one class. The construction of a class and the issue of an instruction remain different.
