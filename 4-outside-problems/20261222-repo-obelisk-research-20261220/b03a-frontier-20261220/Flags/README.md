# Sparse frame code

`Flags.lean` is a self-contained Lean proof of an alternative to the classical flag factor in §2 of `frontier/tradeoff/TRADEOFF.md`. It uses a larger space of labels to make the action free and the kernel proof elementary. From this directory run

```sh
../lean.sh -o Flags.olean Flags.lean
../lean.sh Axioms.lean
```

Both checks passed with Lean and Mathlib 4.36.0. The inspected results use only `propext`, `Classical.choice`, and `Quot.sound`.

## Construction and results

Write \(V=\mathbb F_2^k\), \(G=\mathrm{GL}(V)\), \(N=|G|\), and \(v=2^k\). For each \((g,x)\in G\times V\), give all \(s=2N+3v+2^{k^2}\) slots a cycle of equality checks. Each other check uses at most one extra incidence per slot.

* Two slots per \(h\in G\) compare \((g,hx)\) and \((gh,x)\). In particular, the comparison at the identity frame forces every value to depend only on \(gx\).
* Three types of slots enforce additivity on \((g,x),(g,y),(g,x+y)\) for every ordered pair. Their labels are respectively \(y,x,x\), so the slot and the local vector determine the row even when a vector vanishes.
* Additional slots indexed by binary square matrices are used only on the cycle. Their inclusion gives a direct lower size bound. The zero matrix slot in each cycle is marked.

The checked results in namespace `FrameCode` give a concrete matrix `check` with \(Q=Nvs\) sites and \(M=Nv(s+N+v)\) indexed rows. The theorem names are listed in `Axioms.lean`. Rows and columns have weight at most three. Marked columns have weight at most two and restriction to marks detects nonzero kernel words. The kernel consists exactly of words \(L(gx)\) for linear forms \(L\), has dimension \(k\), and every nonzero word has weight \(Q/2\) by translation of labels. In particular this gives classical distance \(Q/2\) for \(k\ge1\). For \(k\ge1\),
\[
 2^{k^2}\le Q,\qquad M\le 2Q,\qquad Q+M\le 2^{7k^2}.
\]
The same left multiplication acts freely on sites and indexed rows. Under pullback it gives all dual automorphisms, preserving the marks. The equivalence `bits` uses the standard dual basis and `cnot_action` realizes every ordered CNOT in those coordinates.

## Scope

The size upper bound assumes \(k\ge 1\). The other algebraic and incidence proofs need no dimension hypothesis. CNOTs require distinct indices. The Lean verification covers this classical factor, including its action. It does not compute the original complete-flag counts, establish inner quantum-code existence or formalize weight reduction. [Reduction.md](Reduction.md) gives separate paper proofs of the smaller nine-slot regular construction and the free-action adaptation of Hsieh, Li and Lin.
