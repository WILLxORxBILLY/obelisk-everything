## D1. One kind of expression: the query

**Statement (author).** There is one kind of expression: a query. A query is something that can cause a computation relative to an argument.

$q : X \rightarrow \{0,1\}$

**Reading.** A query tests an argument `x ∈ X` and yields exactly one bit.

**Settles**

- The language has a single syntactic category. Everything else must be built from queries.
- Outcomes are exact and two-valued: no floating point at this level.
- As written (`→`), a query is total: every argument gets an outcome.
- Queries line up with the standard quantum _oracle_ model. A classical function `q : {0,1}^n → {0,1}` lifts exactly and deterministically to a unitary, either `U_q|x⟩|y⟩ = |x⟩|y ⊕ q(x)⟩` or the phase form `|x⟩ ↦ (−1)^{q(x)}|x⟩`. Deutsch–Jozsa, Bernstein–Vazirani, Simon and Grover are all stated in terms of such queries.

**Open (raised by D1)**

- **O1.1 Meaning:** is a query's meaning its outcome (extensional) or its outcome plus the computation that produced it (intensional)? The mission requires identical _traces_, so the computation must be specified somewhere.
- **O1.2 The argument space X:** what can X be? The quantum lifting needs X to be finite (bit strings).
- **O1.3 Arguments as expressions:** if queries are the only expression, what are arguments `x`? Either they are built from queries, or there is a second kind of thing (values).
- **O1.4 Totality:** how is totality guaranteed (finite X, structural recursion, fuel, …)?
- **O1.5 Multi-bit results:** are they tuples of queries, or something else?
- **O1.6 Effects:** does "cause a computation" allow effects, or are queries pure?

**Determinism notes**

- A total function on finite inputs is deterministic by construction. D1 introduces no risk of its own.
- The risks are downstream: unbounded X (non-termination), evaluation order once queries compose, equality/encoding of arguments, and what counts as the trace.

***

