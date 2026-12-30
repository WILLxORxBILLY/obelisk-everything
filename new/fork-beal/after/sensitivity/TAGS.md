# 2. One negative source forces a whole family of answers

[Contract and first theorem](FIBRE.md) · [Formal core](Tags4.lean) · [Reports](Tags4.log)

## 2.1 The diagonal obstruction

Assume NP differs from coNP and a sound total omission verifier for **two** nested fixes exists. Keep its certificates, including multiple permitted answers. For plain CNFs $G,F$, use the guarded pair on
$$
 G,\qquad G\land F
$$
with independent variables in the conjunction. Let $E_j(G,F)$ mean that some certificate omits rank $j$. These are NP predicates. Every pair is nested. The actual ranks are 0 if $G$ fails, 1 if $G$ succeeds and $F$ fails, and 2 if both succeed. The first case never requires a bit from an infeasible restriction.

Fix a polynomial length bound $p(n)\ge n$ and **any** NP subset $L$ of the unsatisfiable formulas. For arbitrarily long negative $G$ of length $n$, all the following hold at once.

| Tag $F$ | Certified ranks, exactly |
|---|---|
| Any satisfiable $F$ of length at most $p(n)$ | $\{1\}$ |
| Any $F\in L$ of length at most $p(n)$ | $\{2\}$ |
| $G$ itself | $\{1\}$ |

Each corresponding tuple has true rank 0. Equalize the variable and clause layouts for the different tags if desired by using a fixed padded tag convention. The theorem uses the same convention throughout, including on the diagonal. The conclusion is about **all** accepted certificates.

**Proof.** Mark a source when $E_2(G,G)$ holds, or some short $F$ satisfies either $\mathrm{SAT}(F)\land E_2(G,F)$ or $L(F)\land E_1(G,F)$. This is in NP. On a positive source the first two events would omit true rank 2. The last would omit true rank 1, since $L$ is sound. Thus the mark contains only negatives. As in section 1, there are arbitrarily long unmarked negatives. Soundness bars 0 there, and the mark excludes exactly the additional choices needed for the table. Totality finishes the proof. See `flag_negative` and `slice`.

For these $G$, the short section of $E_2(G,\cdot)$ is sound for failure and covers any specified $L$, yet it misses the specific negative $G$ inside its own length window. A complete negative test cannot be read from this section. This obstruction allows arbitrary dependence on syntax.

An infinite order consequence follows by choosing $L$ to include the finitely many earlier negatives at each step. For $i<j$, $E_2(G_j,G_i)$ holds but $E_2(G_j,G_j)$ fails. The reverse triangle is unconstrained. Rows are pairwise different, and the finite leading matrices need not have the triangular form of the earlier comparison example. No bound on realizing lengths follows. More generally, the NP subsets of UNSAT form a countable family. By avoiding successively larger finite unions, one strictly length-increasing sequence of negatives eventually avoids every such predicate. This is an existence proof. Neither the list of sound predicates nor the choice of the sequence is asserted to be effective.

## 2.2 A fixed disjoint coNP pair

There is a single pair depending only on the verifier. Define on well-formed pairs $(G,F)$
$$
 D_0=\{\text{all accepted ranks equal 2}\},\qquad
 D_1=\{\text{all accepted ranks equal 1}\}.
$$
Reject malformed inputs on both sides. Each predicate is in coNP because one contrary certificate suffices to refute unanimity. They are disjoint on **all** inputs by totality on this particular family, including positive sources. [`exclusive`](Tags4.lean) is the logical step.

Let $A_0,A_1$ be any disjoint NP pair. For a string $y$ specialize the positive verifier of $A_1$ to a CNF $F_y$ with existence equivalent to $y\in A_1$. Append an injective, self-delimiting tag for $y$ by ordered tautologies, so $|F_y|\ge|y|$. Take $L=\{F_y:y\in A_0\}$. Guess $y$ and the $A_0$ certificate, recompute the entire encoding and compare. This witnesses NP membership. Disjointness gives $L\subseteq\mathrm{UNSAT}$. On the negatives of section 2.1, the map $y\mapsto(G,F_y)$ sends the respective sides into $D_0,D_1$ for every tag within the bound. Both sides can be made nonempty by taking a trivial disjoint pair with witnesses on both sides.

For any fixed integer $r\ge1$, choose $p(n)$ large enough to cover $|F_y|$ for **all** $|y|\le n^r$. The same $n$-bit parameter $G$ then works on that entire initial segment for infinitely many $n$. The single target pair is independent of the source pair. At endpoints $N=n^r$ the parameter length is $N^{1/r}$. No algorithm for choosing it is asserted. This is an infinitely-often, shared-parameter embedding, with no guarantee at intervening lengths and no uniform many-one completeness claim. The diagonal sequence above even works eventually for each fixed choice of the pair and exponent.

For each fixed $|y|$ use a verifier circuit with value input wires fixed by units, a gate for each AND or NOT, and an output unit. With $u$ such units for inputs, $p_w$ certificate bits, $a$ AND and $b$ NOT gates, the counts before the tag are $V=u+p_w+a+b$, $C=u+3a+2b+1$, $L_{\rm lit}=u+7a+4b+1$ with constants included in $u$. An ordered tag of $h$ bits adds $h$ binary clauses and $2h$ literals on an existing variable. A unary length delimiter and the bits use $2|y|+1$ tags. Fix gate and tag order. For the conjunction add the variable counts, concatenate the lists after disjoint renaming and recompute the index width by [section 1.3](FIBRE.md#13-cost-decoding-and-bit-lengths). This is polynomial in the actual lengths for fixed machines. On each length slice, all tags vary only signs. The assignment predicates of both bases coincide across the slice because $G$ fails. All committed predicates are empty.

**Limitation.** If the predicates overlap somewhere, $F_y$ could be satisfiable on an $A_0$ witness. Then $L$ need not be sound. Simply restricting the argument to the symmetric difference would require proving the other predicate has no witness. This is precisely where the original exclusive-promise problem exceeds this disjoint-pair theorem. For more than two guards, omitting 0 and one justified positive rank can still leave several outputs.
