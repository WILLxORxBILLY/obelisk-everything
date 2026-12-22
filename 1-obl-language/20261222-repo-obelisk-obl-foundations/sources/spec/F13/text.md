## F13. Derivation

A derivation is a justified construction within a formulation. Example:

```
a
b
[a,b]
[[a,b],b]      // same profile as a: (a+b)+b = a
```

`a` and `[[a,b],b]` have the same outcome profile but different construction traces. This matters whenever operations consume resources, disclose information, produce ports or alter subsequent permissions.

**Verified (session cell 22):** `(a⊕b)⊕b = a` on all inputs.

**Settles O1.1 (intensional vs extensional).** Both, separated: a query's _profile_ is its meaning; its _derivation_ is its trace. Equality of meaning is profile equality; traces are defined on derivations.

**Requirements (determinism)**

- _No silent rewriting._ The reference semantics must not simplify `[[a,b],b]` to `a`, since that changes the derivation and so the trace. Optimizations are permitted only as separate, explicit transformations that report themselves.
- _Canonical linearization._ A derivation is a sequence; the same DAG admits several orders. The trace uses textual (program) order.
- _Justification._ Each step names its rule (reading, `[·,·]`, `*`, or an 𝒜-permitted interaction) and its premises, so a checker can re-verify the derivation step by step. This is the D6 "Certificates" row made concrete.

**Open**

- **O13.1** In the pure fragment no observable distinguishes `a` from `[[a,b],b]` except cost and trace. The distinction becomes operational only once 𝒜 includes interactions that consume, disclose or alter permissions (A1).

