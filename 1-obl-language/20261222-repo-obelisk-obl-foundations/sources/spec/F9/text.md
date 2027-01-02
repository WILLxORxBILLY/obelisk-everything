## F9. The nonlinear operation: change

Recursive disagreement alone generates only binary linear combinations. Arbitrary Boolean consequences need a nonlinear capability:\
`change(p,q)(x) = p(x)·q(x)`.

**Geometric realization.** Available when two input-dependent readings can occupy transverse axes A, Z with `B(A,Z) = 1`: `B(pA, qZ) = pq`. Forming and accessing those operands is an additional computational resource.

```
Query := input | [Query, Query] | (Query * Query)
```

| Symbol | Meaning           | Cost (shared Boolean model) |
| ------ | ----------------- | --------------------------- |
| x      | Available reading | Supplied                    |
| \[x,y] | Disagreement      | 0                           |
| x\*y   | Nonlinear change  | 1                           |

With the constant 1 available, this is Boolean complete. Restates D5 natively; confirms the cost model (O5.2 apart from sharing).

**Verified (session cell 19):** `B(A,Z)=1` and `B(pA,qZ)=pq` for all p,q ∈ . Boolean completeness with a constant-1 reading: session cells 5 and 7.

**Notes**

- _Where nonlinearity comes from._ B is bilinear, so it is linear in each operand. The product appears only because **both** operands depend on the same input x. The resource is exactly this: scaling an axis by an input-dependent bit (`p ↦ pA`). That is a controlled operation, not a consequence of F1–F8. Listed as assumption **R1 (controlled placement)**.
- _Degree._ One pairing of operands that are linear in x has degree ≤ 2. Higher degree needs a pairing's result fed back as a new reading, so nested `*` = repeated use of R1. Cost 1 per `*` counts these uses.
- _Constant 1._ Locally supplied by F5's _both_ on a frame; globally still an assumption (OF.1). Boolean completeness inherits whichever is assumed.
- _Quantum reading (background, not source-checked)._ `B(pA,qZ) = pq` is the commutation sign of `X^p` and `Z^q`: `X^p Z^q = (−1)^{pq} Z^q X^p`. Realizing it with input-dependent p,q is a controlled-phase (CZ/Toffoli-class) step, matching the non-Clifford cost reading of D5.
- _Open:_ sharing (one shared product, D5 amendment) still to fix as tree vs. canonical DAG.

