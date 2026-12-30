# Exactly which variable fixings preserve the promise?

[Promise semantics](../Promise.lean) · [G00557 source scope](../../PROVENANCE.md#what-the-transfer-actually-says) · [Lean proofs](Fix.lean) · [Dependency reports](Fix.log)

**New result.** For a promised one-bit CNF, consider all sets of suffix positions that can simultaneously be fixed to zero while keeping the promise. The possible families of these sets are **exactly the downward closed families containing the empty set**. Even a formula of two clauses can have a minimal conflicting set as large as the entire suffix. This constrains arguments that rely on compatibility of many individually valid restrictions.

## 1. The criterion uses a common witness

Use the ordered formulas of `Passage.Promise`. Let $F$ have a unique extendible prefix $y$, possibly with many suffix completions. Append a list $U$ of signed variable commitments as separate unit clauses. Keep all variable indices and the designated prefix unchanged. This operation permits duplicates and contradictions. The resulting formula is promised exactly when

$$
\exists z\quad F(y,z)\ \land\ \bigwedge_{(v,b)\in U}(y,z)_v=b.
$$

Any surviving assignment already satisfies the old formula. Thus the answer remains $y$. Sequential commitments compose by concatenation. These are `semantics`, `preserves`, `retained` and `compose` in [Fix.lean](Fix.lean).

* For a prefix bit, precisely the branch equal to its forced value survives (`prefixUnit`).
* For a suffix bit, at least one branch survives. Each surviving branch has an old witness with that value, and both may survive (`suffixUnit`, `suffixBranches`).
* Committing a complete suffix $z$ preserves the promise iff $F(y,z)$ holds (`complete`). This statement is about a specified assignment. Verification of a supplied pair $(y,z)$ by reading the clauses provides no such pair in advance.

A panel's guaranteed behavior on promised inputs places no corresponding correctness condition on a failed branch. Every surviving branch has the same prefix. Neither fact identifies which branch survived from its prefix label alone. The panel can still read the entire syntax.

## 2. All possible compatibility patterns

Let $S$ denote a set of suffix indices to be fixed to zero. Whenever $S$ is feasible, the same witness works for every subset. The empty set is feasible by the original promise. Conversely, let $P$ be any such family on $d$ indices. Take a one-bit prefix $x$ and use

$$
 (x)\ \land\ \bigwedge_{e\in E}\bigvee_{i\in e} z_i,
 \qquad E=\{e\subseteq [d]: e\notin P\}.
$$

No forbidden set is empty. The formula forces $x=1$ and admits the all-ones suffix. After fixing $S$ to zero it survives iff each $e$ contains an index outside $S$, as witnessed by making every unfixed bit true. By downward closure this is equivalent to $S\in P$. See `survives`, `realization` and the two directions in `classification`.

The proof explicitly lists forbidden sets, possibly exponentially many. Minimal forbidden sets alone suffice by inclusion. For $q$ listed sets the base formula has $1+q$ clauses and $1+\sum_e |e|$ literals. No polynomial-size representation of arbitrary families is asserted.

## 3. A uniform sharp obstruction

For $d\ge1$ use the single forbidden set $[d]$. Thus $F_d=(x)\land(z_0\lor\cdots\lor z_{d-1})$. The clauses can be written by a fixed loop over the indices, without any advice. After appending $r$ negative suffix units covering $t$ distinct suffix positions, there are **exactly** $2^{d-t}-1$ satisfying assignments. Their nonempty sets of true suffix positions range over the unfixed coordinates. This is an exact unweighted count. Its parity is one whenever $t<d$ and zero at $t=d$. That coincidence between parity and existence is specific to this family. Every proper subset of the $d$ commitments preserves the promise and their union fails. See `fixture`, `sharp`, `count` and `conflict`.

| Negative suffix fixings for $d=2$ | Valid suffixes at $x=1$ | Count | Encoded bits |
|---|---|---:|---:|
| None | 01, 10, 11 | 3 | 22 |
| $z_0=0$ | 01 | 1 | 30 |
| $z_1=0$ | 10 | 1 | 30 |
| Both | None | 0 | 36 |

Use the [atlas coding convention](../atlas/scale/README.md) with $g(n)=2\lfloor\log_2 n\rfloor+1$ and $a=\lceil\log_2(d+1)\rceil$. The exact size in bits of the single-edge family including all $r$ extra units is

$$
 g(d+1)+g(1)+g(3+r)+(1+r)g(2)+g(d+1)+(d+1+r)(a+1).
$$

The terms count the three headers, all clause-length fields and all signed literal indices. In general $r$ appended units on $V$ variables change an original $C$-clause input length by $g(C+r+1)-g(C+1)+r(4+\lceil\log_2 V\rceil)$. The single-edge family with $r\le d$ has $O(d\log(d+1))$ bits and a full assignment has $d+1$ bits. These coding calculations are by hand.

For every fixed $r_0$, choosing $d>r_0$ defeats the inference from compatibility of every subcollection of at most $r_0$ fixings to compatibility of all of them. This remains a statement about a single formula's completions. It does not bound arbitrary polynomial-time observations across independent promised formulas, and it does not establish any finite ambiguity cap or complexity separation.

## 4. Replay

With [pinned dependencies](../../INDEX.md), Lean 4.36.0 at `611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`, mathlib at `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`, and `Promise` plus dependencies on `LEAN_PATH`, run from this directory with a fresh build directory `$D`.

```sh
set -eo pipefail
lean -j2 -DwarningAsError=true -o "$D/Fix.olean" Fix.lean | diff -u Fix.log -
```

Exit status 0. All 15 dependency reports use only standard Lean dependencies. No admissions or native decision shortcut were used.
