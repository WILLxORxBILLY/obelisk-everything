## F11. A program

A program is a finite construction of queries from existing queries. Full adder:

```
u     = [a,b]
sum   = [u,c]
carry = [a*b,u*c]          // 2 changes
```

Reduced:

```
sum   = [[a,b],c]
carry = [a,[a,b]*[a,c]]    // 1 change
```

since `a ⊕ (a⊕b)(a⊕c) = ab ⊕ ac ⊕ bc`. Zero changes cannot suffice because carry is nonlinear.

**Verified (session cell 20):** both programs give sum and carry correctly on all 8 inputs; carry is not affine (no XOR/constant expression equals it), so 1 is optimal.

**Settled by F11**

- _Sharing (O5.2):_ assignments name reusable results, so a program is a DAG; cost = number of distinct `*` nodes. A named result is paid once.
- _Multi-bit results (O1.5):_ a program is a finite set of named queries; outputs are tuples of them.

**Requirements on assignments (determinism)**

- Single assignment, no rebinding or shadowing; definitions acyclic (each name uses only earlier names or readings).
- Named results are pure: binding only shares, never changes meaning, so `name = e` can be inlined without changing any outcome (cost may rise).
- Canonical identity of shared nodes is by name, not by structural equality, unless the spec chooses hash-consing; must be fixed for identical traces.

***

