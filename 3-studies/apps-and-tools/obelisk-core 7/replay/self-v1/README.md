# Obelisk on its own signed calculus

This replay pins the native Obelisk Core 1.0.0 executable. Its SHA-256 is recorded in summary.json. Each saved request carries the expected receipt. Each saved result is the exact native output. From the native package run

```sh
./replay/self-v1/check.sh
```

To replay one case directly

```sh
./obelisk run < replay/self-v1/requests/03-self-real.json
```

The replay needs macOS on Apple silicon and the packaged binary. It needs no Node, Python, model call or network access. The optional generate.mjs compiler for the experiment assembles the recorded requests and makes independent assertions. Node is used for regeneration only. All experimental calculations in the receipts run through the native launcher.

## What follows from binary × sign

The first request derives the crossing truth table (00,01,10,11mapsto0,0,0,1). Reversing the order of (X) and (Z) flips the mark. (X^2=Z^2=I) and (J^2=(XZ)^2=-I). On (m) cells, use (X^x Z^z) in normal order. The multiplication law adds one sign reversal for each overlap of the left (Z) mask and the right (X) mask. The [Lean kernel](../../proofs/BinarySign.lean) proves the action and associativity for every finite word length. The derived crossing implements AND. Binary disagreement implements XOR. With constants these implement every finite Boolean formula, including the exact selector used by the finite compiler. This is an expressibility statement and leaves the cost of a formula to be proved separately.

The real sign has two values. The four-valued phase (i^p) uses an independent complex scalar. The lift gives (Y=iJ) and (Y^2=I). The table distinguishes the two cases.

| One-cell algebra | Full words | States when observing both masks | States when observing one sign bit and allowing both composition slots | Minimum sign readings including the initial bit |
|---|---:|---:|---:|---:|
| Real signed words | 8 | 4 | 8 | 3 |
| Complex phase lift | 16 | 4 | 16 | 4 |

The native executable generated all 256 products of the 16 complex words. Its own finite compiler used those products as a composition table. It checked all 64 and 256 quotient products for the real and lifted groups respectively. An independent enumeration checked all 4,096 groupings in the lifted table. The result exhibits exactly which distinctions become available only through access to compositions.

In the real case, the initial sign gives the sign bit. Multiplying on the left by the coordinate (Z_j) changes that sign by (x_j). Multiplying on the right by (X_j) changes it by (z_j). Observing the same sign after those two operations for each coordinate recovers the full word in (2m+1) bits. For the complex lift, read the high bit of (p). Multiplication by (i) changes that high bit exactly when the low bit of (p) is one. This adds one reading for a total of (2m+2). The number of signed words gives the matching binary information bound in each case. Reading the masks alone loses the phase under every composition because the mask law depends only on the masks.

## Equality route

The executable found an exact polynomial-time route on a recognizable class. Once clauses have been recognized or provided as affine constraints (Au=b) over GF(2), apply the alternating comparison construction to the blocks formed by (A) and ([Amid b]). The rank of (egin{pmatrix}0&A\A^mathsf{T}&0end{pmatrix}) is twice the rank of (A). Indeed, its kernel requires both (Ay=0) and (A^mathsf{T}x=0) on independent input coordinates. The ranks give consistency. When ranks agree, the solution count is (2^{n-operatorname{rank}A}) for (n) input bits. Finite-field elimination gives the polynomial bound on these recognized inputs.

The two Petersen instances encode parity on 15 edge variables. The coefficient rank was 9. The even-demand instance had augmented rank 9 and 64 satisfying assignments. The odd-demand instance had augmented rank 10 and zero assignments. The native Boolean compiler also combined the odd-demand equations to obtain (0=1). Each edge occurs twice among the vertex equations. Exhaustive assignment independently confirmed the two counts.

The historical escape pair pads one clause with all four sign choices on two extra literals. The native Boolean compiler verified the padding identity on all 32 local assignments. The identity holds because every fixed assignment to the two added inputs falsifies both added literals in exactly one of the four clauses. Thus the four clauses reduce back to the original clause. The same native rank and parity calculation applies after that normalization. This extends the particular panel below with a structured additional probe.

The general equality target is a single correct deterministic polynomial-time 3-SAT decider. The affine route and local normalization leave formulas outside this recognized family.

## Separation route

The saved historical pair has 64 and zero satisfying assignments. All eleven historical probe columns agree. The native compiler recomputed the labels from the two literal CNFs and returned the collision when asked for a decoder from those columns. The prior probe columns enter as data from the historical study. The native replay does not recompute their eleven individual algorithms. Adding the padding and parity probe breaks the collision. The exact labels are used only as required outputs during the finite repair check.

A separate self-test establishes an exponential residual-state count for the native compiler under one ordering, including for unsatisfiable instances. In the satisfiable family, (n) independent equalities (x_i=y_i) have (2^n) assignments. In the inconsistent family, a fresh (d_i) encodes (x_ioplus y_i) and a clause requires some (d_i=1). Every equality forces its (d_i=0). The variable orders are specified in each request.

| Formula family | Pairs | Solutions | Blocked residual states | Interleaved residual states |
|---|---:|---:|---:|---:|
| Independent equalities | 14 | 16,384 | 49,149 | 42 |
| Equalities plus required disagreement | 12 | 0 | 16,380 | 48 |

These are memoized residual states, with terminal success and conflict cases excluded by the compiler. They are independent of elapsed time. In the blocked order, after setting all (x) variables the remaining (y) constraints still distinguish (2^n) prefixes. In the interleaved order each completed pair erases its independent constraint. More exactly the satisfiable family has (3(2^n-1)) versus (3n) states. Before the first (y) there are (2^n-1) truncated (x) prefixes. The sum of widths at (y_1,ldots,y_n) is (2^{n+1}-2). In the inconsistent family, each completed (y_i) also leaves a state awaiting (d_i). The widths of those states sum to (2^n-1), giving (4(2^n-1)). Interleaving leaves (4n) states. These are bounds on the specified recursion and orders.

The asymptotic control verified indefinitely many test indices in an exact unary automaton. The disagreement relation is (D(q,n)=[q=n]). Each fixed (q) stops separating after (n=q), and any common threshold fails. Its target disagrees at every stage. A concrete modeled family is a single positive 3-clause on a fresh triple versus all eight clauses on that triple. Each equality-to-the-fixed-positive-formula test separates at its own index only. A single efficient clause-count test distinguishes the pairs at every stage. The recorded native samples verify four indices of this construction, and the automaton verifies the abstract diagonal relation for all indices.

The original asymptotic theorem supplies a precise separation criterion. One sequence of opposite 3-CNF pairs must eventually fool **every fixed deterministic polynomial-time test**, with a threshold allowed to depend on the test. The finite panel, the native search-order bound, and the automaton control leave this universal condition open. The positive and negative experiments therefore establish scoped results and derive neither (P=NP) nor (P
e NP).

The original Lean check treats countable test families closed under finite signed formulas. Writing (S^{\perp_\infty}) for its sequence complement, its checked theorem gives (P=NP\) exactly when (P^{\perp_\infty}=NP^{\perp_\infty}) after instantiating the countability and closure of (P) in the written complexity argument. The original module was rechecked separately. Its receipt is recorded in proof-checks.txt. The native replay makes no class-wide instantiation.
