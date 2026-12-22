## D7. The resulting language (author's item 6)

**Statement (author).**

```
q ::= input
    | other(q, q)
    | change(q, q)     // paid extension
```

and one external judgment:

```
recover(record, query)
```

Everything else must justify its existence through construction, a specific operational requirement, or an additional model assumption.

**Reading**

- Expressions: ⊕/∧ terms over supplied probes (D3–D5). `change` is the only priced construct, which confirms the cost model "number of `change` nodes" (O5.2, sharing still to settle).
- `recover(record, query)` is the D4 judgement `R ⊢ q`: is `query` determinable from `record`? It is _external_: it judges programs and is not itself a query, so it cannot appear inside `q`.
- Three admissible justifications for anything further: (1) construction from the core, (2) a specific operational requirement, (3) an explicitly stated additional model assumption.

**Known pending admissions (from the D6 amendment)**

- **A1 Execution law** (model assumption): what interactions can happen, i.e. the successor structure on which Trace, State and Memory are defined.
- **A2 Selection mechanism** (operational requirement for autonomous agents): which permitted interaction is enacted.

**Open (raised by D7)**

- **O7.1 Output of `recover`.** Is it a bit, or a bit plus certificate (canonical counterexample pair when false; the factoring map when true)? Determinism requires the certificate, if any, to be canonical (O4.5).
- **O7.2 Form of `record`.** Is a record a tuple of queries (self-contained; recover reduces to checking the probes, by D4/D5 closure) or an external partition/function (a second supplied input)?
- **O7.3 Decidability.** `recover` is decidable by one grouping pass when the argument space X is finite. The spec must require finite X or specify what `recover` does otherwise.

**Determinism requirements for A1/A2 (to be imposed when they are admitted)**

- The law must be a function of (record/trace, interaction) with no unspecified choice.
- Selection must be a total function of the agent's record with a fixed, specified tie-break. Probabilistic selection is admissible only as an explicit seed in the record.
- This is where the mission's determinism guarantee is actually at stake: the static core is deterministic by construction (D3–D5); A1 and A2 are not, unless specified that way.

***

