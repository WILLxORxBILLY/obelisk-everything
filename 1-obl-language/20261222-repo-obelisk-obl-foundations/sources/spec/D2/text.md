## D2. One recursive constructor: otherness

**Statement (author).** There is one recursive constructor, otherness.

$\operatorname{other}(p,q)(x) = p(x) \oplus q(x)$

**Reading.** `other(p,q)` is the query "do p and q disagree on x?" It yields 1 exactly where p and q differ. Its accept set is the symmetric difference of theirs.

**Laws (follow from ⊕)**

- Commutative: `other(p,q) = other(q,p)`.
- Associative: `other(p, other(q,r)) = other(other(p,q), r)`.
- Self-cancelling: `other(p,p)` is the constant-0 query. Nothing is other than itself.
- Identity: `other(p, 0) = p`, where `0` is that constant-0 query.
- So queries under `other` form a vector space over GF(2) (a group in which every element is its own inverse).

**Settles**

- Queries are _constructed_: `other(p,q)` is a term, a finite tree. This leans O1.1 towards intensional meaning, since a term records how its outcome is computed.
- Totality (O1.4), conditionally: evaluating a finite tree is structural recursion, so if the leaves are total, every query is total.
- Quantum reading is exact. As phase oracles, `U_{other(p,q)} = U_p · U_q`; as bit oracles, running `U_p` then `U_q` on the same target bit gives `y ⊕ p(x) ⊕ q(x)`. Otherness _is_ sequential composition of oracles, with no ancilla or garbage.

**Open (raised by D2)**

- **O2.1 Leaves.** A recursive constructor needs base cases. What are the atomic queries? The natural choice is projections `bit_i(x)` (the i-th bit of x), possibly with a constant `1`.
- **O2.2 Expressiveness.** Closing leaves under ⊕ gives only their GF(2) span. With projection leaves, that is exactly the linear (parity) functions: Bernstein–Vazirani territory, CNOT-only circuits, classically simulable. AND or any other nonlinear query is unreachable unless it is a leaf or a later constructor supplies it.
- **O2.3 Term vs. value equality.** `other(p,q)` and `other(q,p)` give the same outcomes. Are they the same query, with the same trace? A canonical form (e.g. a set of leaves mod 2) would make equality and traces order-independent.

**Determinism notes**

- ⊕ is exact, and commutativity/associativity mean the outcome cannot depend on evaluation order.
- The trace still can, unless traces are defined on a canonical form or the order is fixed by the term (O2.3).

***

