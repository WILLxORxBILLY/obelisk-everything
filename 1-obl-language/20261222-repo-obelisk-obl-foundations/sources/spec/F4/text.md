## F4. Recursion

`[p, q](x) = p(x) ⊕ q(x)`; no maximum depth.

```
Query := input | [Query, Query]
```

`[·,·]` is native notation for `other`.

**Consequences (verified, session cell 11: 3000 random D with |U| ≤ 7, plus complete graphs K\_2..K\_7)**

- F2 makes D the adjacency matrix of a simple graph, i.e. an _alternating_ form over GF(2). Distinct queries = row space of D; their number is exactly `2^rank(D)`, and `rank(D)` is always **even** and ≥ 2 (witnessed positivity).
- _Self-silence lifts:_ for any anchor set T, the query `[q_a]_{a∈T}` yields 1 an even number of times on T itself (`tᵀDt = 0`).
- _Constant 1 depends on D:_ reachable for K\_n with n even, not for n odd. So "constants are available as inputs" (D5 amendment) is **an additional assumption** under F1–F4, to be stated.
- Depth is unbounded syntactically but meaning is finite: depth adds no expressive power beyond the row space.

**Open**

- **OF.1 Constant availability** (above).
- **OF.2 Finite U.** `recover` is decidable by one pass only if U is finite (O7.3).
- **OF.3 Quantum model of F2 (proposed).** The Pauli commutation relation (1 = anticommute) satisfies all three conditions exactly; witnessed positivity = some pair anticommutes. D as a graph also defines a graph (stabilizer) state. Candidate canonical realization for the D6 "specialized realization" row.
- `change` (D5) is not in F4's grammar; expected in a later section.

***

