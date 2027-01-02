## F14. Equivalence

| Equality    | Requirement                                                    |
| ----------- | -------------------------------------------------------------- |
| Syntactic   | Same construction                                              |
| Extensional | Same outcomes on every admitted case                           |
| Mechanical  | Same behavior under every authorized continuation              |
| Trace       | Same required ports                                            |
| Resource    | Same relevant costs                                            |
| Contextual  | Interchangeable inside every permitted surrounding computation |

_Terminology (author):_ operational → **mechanical**, historical/history → **trace**, events and provenance → **port**.

A compiler must establish the equality required by the formulation before replacing one expression with another.

**Relations (argued, pure fragment)**

- Syntactic implies every other equality.
- Contextual implies extensional (take the empty context).
- In the pure fragment, extensional implies contextual _for outcomes_: `[·,·]` and `*` are pointwise, so profile equality is a congruence. Contextual-with-cost does not follow: `a` and `[[a,b],b]` are extensionally equal and differ in derivation; `a*b` vs `[[a*b,c*d],c*d]` differ in cost.
- Resource and extensional are independent.

**Decidability**

- Syntactic, resource (change count) and trace (derivation compare): decidable by inspection.
- Extensional: decidable on finite X (compare profiles), via ANF or truth table.
- Mechanical and contextual: depend on 𝒜. Decidable in the pure fragment; in general undecidable once A1 admits unbounded continuations, so they must be established by certificate, not search.

**Consequences for the spec**

- _Formulation gains a required-equality component._ Which equality a rewrite must preserve is part of 𝓕 (F12); proposed as a field of C/𝒜 or a sixth element `E`. Open: **O14.1**.
- _Rewrites carry certificates._ Every compiler replacement records (equality kind, justification) in the trace; F13's "no silent rewriting" becomes "no uncertified rewriting".
- _The determinism guarantee is itself an equality._ The mission requires: same program and inputs ⇒ outputs extensionally equal **and** traces equal under trace equality, across runs and machines. The test suite checks exactly these two.

---

