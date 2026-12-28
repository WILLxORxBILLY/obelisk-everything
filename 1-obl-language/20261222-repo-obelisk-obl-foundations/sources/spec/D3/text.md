## D3. The complete grammar

**Statement (author).** The entire recursive grammar is

```
query :=
    input
  | other(query, query)
```

**Reading.** There is exactly one leaf, `input`, and one constructor, `other`. Every program is a finite binary tree whose leaves are all `input`.

**Settles**

- O2.1 (leaves): there is one atomic query, `input`.
- O1.4 (totality): every term is a finite tree, so evaluation is structural recursion and always terminates.
- Syntax is closed: no names, literals, constants or binders.

**Amendment (author, resolves O3.1).** "That's it for recursive comparison." The `input` leaves are _probes_ drawn from a supplied comparison relation. The same probe can be reused across queries. So a program is a finite ⊕-tree over supplied probes, and its meanings are the GF(2) span of those probes. The probes themselves may be nonlinear; any nonlinearity enters through what is supplied, not through the grammar (O2.2/O3.3 resolved this way).

- **O3.4** What is the exact form of the supplied relation and how is a probe named in a term (e.g. `input_a` meaning `x ↦ C(x,a)`)? Its encoding must be canonical, since it is an input to every run.

**Consequence (literal reading: `input(x) = x`, X = )**

- By D2's laws, a term with n `input` leaves evaluates to `(n mod 2) · x`.
- So there are infinitely many terms but exactly **two** query meanings: `input` (identity) and the constant 0. The constant 1 and negation are unreachable.
- Term structure, though, is rich: the shapes with n leaves are counted by the Catalan numbers. Under this reading, everything interesting about a program sits in its _tree_, not in its outcome.

**Open (raised by D3)**

- **O3.1 What `input` denotes.** (a) the argument bit itself; (b) an indexed family `input_i` (bit i of x); (c) the argument is itself a query, which makes the language higher-order (O1.3); (d) something else.
- **O3.2 Meaning lives where?** If (a), outcomes carry at most one bit of information about the program, so the intensional reading (O1.1) — the tree / trace — must be what programs are _for_.
- **O3.3 Source of nonlinearity / constants.** Unchanged from O2.2: under readings (a) and (b), nothing nonlinear is expressible.

**Determinism notes**

- Fully deterministic under any reading: finite trees, total evaluation, exact ⊕.
- Trace order is fixed by the tree itself (left-to-right on the term), which resolves O2.3 for traces if terms are not quotiented.

***

