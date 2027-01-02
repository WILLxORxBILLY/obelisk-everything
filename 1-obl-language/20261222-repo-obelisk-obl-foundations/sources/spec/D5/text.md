## D5. One additional operation for nonlinear computation (author's item 4)

**Statement (author).**

$\operatorname{change}(p,q)(x) = p(x)\,q(x)$

It earns its place when general Boolean computation is required while preserving the existing cost model.

**Amendment (author).** Recursive XOR alone cannot construct AND from independent input bits and constants:

| Available operations                  | Two-input Boolean functions expressible |
| ------------------------------------- | --------------------------------------- |
| XOR and constants                     | 8                                       |
| XOR, constants and one shared product | 16                                      |

The nonlinear capability is necessary; its particular spelling is optional.

- _Verified (session cell 7):_ XOR + constants give exactly the 8 affine functions; adding one product gives all 16. The 8 non-affine functions are each exactly `((x⊕a) ∧ (y⊕b)) ⊕ c`, i.e. one AND inside free affine wrapping. So under the cost model "XOR free, product costs 1", AND, OR, NAND, NOR, implication etc. all cost exactly 1, and any of them could stand in for `change` without changing costs.
- _Resolves O5.1:_ constants are available as inputs, so general Boolean computation holds (consistent with cell 5: with a constant-1 probe the closure is functionally complete relative to the probes).
- _Reinforces O5.2:_ the author's wording "one shared product" implies a product can be reused, which supports DAG sharing (cost per distinct product), not tree duplication. Still to confirm.

**Grammar (now)**

```
query :=
    input
  | other(query, query)
  | change(query, query)
```

**Reading.** `change(p,q)` is AND: it yields 1 exactly where both p and q yield 1. With `other` (⊕) it gives the Boolean ring GF(2)\[probes]: every program has an algebraic normal form (a ⊕-sum of ∧-products of probes).

**Laws.** Commutative, associative, idempotent (`change(p,p) = p`); distributes over `other`; `change(p,0) = 0`.

**Verified (brute force, |X| = 8, random probes: session cell 5)**

- _Reach:_ the closure of probes under `other` and `change` is exactly `{ g ∘ (probes) : g(0,…,0) = 0 }` (300/300 trials). Every Boolean combination of the probes is reachable **except those outcomeing 1 where all probes outcome 0**. No constant 1, no negation.
- _Completeness with a constant:_ if a constant-1 probe is among the supplied probes, the closure is every function that factors through the probes (functional completeness relative to the probes).
- _Preservation:_ `R ⊢ p ∧ R ⊢ q ⇒ R ⊢ change(p,q)` (2000/2000). Together with D4, the checker still only needs to check the probes.

**Cost model (not yet defined; proposed reading)**

- No cost model has been written down yet. The natural one consistent with D2/D5: `other` free, `change` costs 1. That is the _multiplicative complexity_ of a Boolean function.
- It matches the quantum picture: `other` is a CNOT-level (Clifford) operation with no ancilla; `change` needs a Toffoli (non-Clifford, T gates, an ancilla and uncomputation). Counting `change` nodes ≈ counting Toffolis/T gates, the dominant fault-tolerant cost.

**Open (raised by D5)**

- **O5.1 Constant 1.** "General Boolean computation" requires a constant-1 (or any probe that is 1 wherever all others are 0). Supplied as a probe, or added to the grammar?
- **O5.2 Cost model.** Confirm `cost = number of change nodes`. Trees have no sharing, so a repeated subterm is paid twice; is that intended, or should programs be DAGs (with sharing fixed canonically)?
- **O5.3 Normal form.** ANF is canonical for meaning, but cost is a property of the term. Traces/cost must be defined on terms, meaning on ANF.

**Determinism notes**

- ∧ is exact, commutative, associative: outcomes are evaluation-order independent.
- Cost is a deterministic function of the term. It is _not_ a function of the meaning, so equal-meaning programs can differ in cost (by design).

***

