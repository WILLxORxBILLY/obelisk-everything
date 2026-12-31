# The comparison that becomes strict after two rounds

[Pair.lean](Pair.lean) proves a finite inequality for the deterministic pair map. It works over an additive commutative group with \(x+x=0\) and a symmetric, alternating, additive bit pairing \(B\). The finite family \(S\) is closed under positive sums. Its positive comparison graph is connected and distinct vertices have distinct comparison profiles on \(S\). The field `conn` states connectedness as induction along positive edges. No classification of families or assumption on the spectrum enters the proof.

Write \(N(w)=\{u\in S:B(w,u)=1\}\). The definition of \(Q\) uses the ordered sum

\[
 Q(x)_w=\tfrac12\sum_{u\in N(w)}x_{u+w}x_u.
\]

For positive weights on \(S\), `EdgeLe x K` means \(x_w\le K x_v\) for each ordered positive comparison \((w,v)\). The theorem `oneStep` preserves this bound. If \(|S|>3\) and \(K>1\), **`strictTwo`** proves

\[
 Q(Q(x))_w < K Q(Q(x))_v
 \qquad (w\in S,\ v\in N(w)).
\]

Both inequalities survive normalizing the weights, since all terms at a given step have the same degree. In particular, taking \(K\) to be the maximum ordered edge ratio gives a strict drop in two steps whenever weights differ. This argument uses ratios only on positive comparisons. The largest ratio over all pairs of meanings can grow.

## Where the strict inequality comes from

Fix a comparison \((w,v)\). Put \(a=w+v\), so \(v=w+a\). Write \(U(a,w)=N(a)\cap N(w)\).

1. `orient` selects the unique member of each producing pair that lies in \(N(a)\). Translating that member by \(a\) and keeping its partner fixed produces the paired expansion `orientMate`.
2. `paths` applies both identities twice. For \(y\in U(a,w)\) and \(z\in U(a,y)\), the coefficient \(W=Q(x)_{y+w}x_{z+y}\) is common to the expansions of both outputs. The corresponding terms are \(W x_z\) and \(W x_{z+a}\). The lemma `Wpos` proves positivity.
3. `reaches` and `decompose` show every vertex lies in \(N(a)\) or is the sum of two elements of it. Thus these neighbours distinguish any two different profiles, by `localSep`. If there were no neighbour of \(w\) in \(N(a)\) other than \(w+a\), decomposition would leave at most three vertices. The theorem `branch` supplies another such neighbour \(u\).
4. Distinguish \(w\) from \(u+a\) using some \(z\in N(a)\). The readings of \(w\) and \(u\) on \(z\) coincide. Replacing \(z\) with \(z+a\) if needed makes both readings positive. The two paths \(w\to z\to u\) and \(w\to w+a\to u+a\) give the exchanged endpoints in `pairedPaths`.
5. One of those endpoint ratios is at most one. This gives a strict term when \(K>1\). All other terms satisfy the weak bound.

The formal check ends at the two-step comparison. The limiting argument and the passage from the count recurrences to the share map are separate mathematical arguments.

## Replay

Use a prepared Mathlib checkout at `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` with Lean 4.36.0. From this directory run

```bash
MATHLIB=/path/to/prepared/mathlib ./replay.sh
```

The script compiles a fresh copy under a temporary directory, checks the toolchain and Mathlib revisions, and prints the source digest and axiom reports. [lean.log](lean.log) records the successful run. All six queried declarations use only `propext`, `Classical.choice` and `Quot.sound`. The source contains no admitted proofs or custom axioms.
