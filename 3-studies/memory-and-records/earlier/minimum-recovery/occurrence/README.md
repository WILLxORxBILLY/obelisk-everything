# The Occurrence Theorem

**An answer determines no fact of execution that varies among ways of obtaining that answer.** In particular, the algebra of otherness cannot certify that even one comparison was performed. It can identify comparisons on which a question depends.

[Lean proof](Occurrence.lean) · [Exact witness](Witness.lean) · [Four-bit code](Code.lean) · [8K figure](common-8k.png) · [Verification](check.log)

The next boundary is isolated in [Trace.md](Trace.md). It gives the minimum added coordinate required for occurrence to become an operand.

The compositional boundary begins in [Composition.md](Composition.md). A trace combined by XOR records parity, so two occurrences become indistinguishable from none. [Join.md](Join.md) constructs the persistent law in the full question calculus and shows why composition symmetry leaves the choice open.

The plan helpers are named `askNegated` and `firstQuery`. These names let the package be imported alongside the pair-view study, whose support theorem and first table used the same names as the earlier plan helpers.

### What can be asked without an event domain?

In the [existing question calculus](../recursive-otherness/Terms.lean), $D$ is a symmetric binary reading with zero diagonal. A question compares two answers by disagreement. On two answer values this operation is forced by symmetry, a silent diagonal and at least one positive comparison of answers. Write it $\oplus$. These are the repository's working hypotheses. No claim that the original verbal primitive alone supplies these hypotheses is needed.

A bare comparison specifies an answer. Asking the same question, using its answer as an input elsewhere, or testing every consequence produces terms interpreted in the same algebra. There is no time coordinate, store, chosen evaluator or second domain of occurrences in that definition.

Here is a direct obstruction. For any answer $r$ and any comparison $e$,

$$r\oplus(e\oplus e)=r.$$

The two sides agree under every substitution. Replacing one by the other anywhere in a question preserves every answer by substitution. Even the entire function of all possible inputs therefore fails to determine whether the expression mentions $e$ when $r$ omits it. More fundamentally, writing the left side does not establish that anybody evaluated it.

To test a putative decoder of actual use, give it the complete derived table and the answer function on **all** tables. As an external test of that decoder, compare two evaluation plans. One returns zero immediately. The other reads an entry and returns zero on either branch. They agree on every input. If the decoder identifies whether a read was made in a run, the same argument must yield both answers. This is **noOccurrence** in Lean. The auxiliary plans specify what the proposed decoder would have to get right. They supply no information to the decoder and assert no physical history. A rule excluding idle tests would restrict this example. Below, even shortest calculations lose their source.

The exact general criterion is elementary. A yes/no property is recoverable from retained data if and only if it is constant on each set of alternatives giving those data. Necessity follows by applying the proposed decoder to equal values. For sufficiency assign each attained value the common answer, with any default elsewhere. In particular, static answers alone cannot certify execution over these alternatives. This proves neither that comparisons never occur nor that actuality and possibility are identical. A claim that occurrence always changes something observable requires an additional premise. A distinction in a record would be enough only if it actually discriminates the alternatives in question.

## The Common Answer Theorem

In Obelisk's [64-name twisted table](../four-probes/Four.lean) let $D_i(t)=D(i,t)$ and $F=D_4\oplus D_{39}$. Then

$$F=D_7\oplus D_{36}=D_{12}\oplus D_{47},\qquad
 D(4,39)=D(7,36)=1,\quad D(12,47)=0.$$

The equalities persist when the common probe is **any finite derived question** by Recursive.complete. The value $D(a,b)$ compares the two source names directly. It is different in meaning from the function $D_a\oplus D_b$ evaluated against common probes. Even that mutual value is lost when only the function survives. Restricting to positive source pairs still leaves the first two possibilities with no shared operand. No unary Boolean function of one row computes $F$ on all unnamed probes, by Four.noUnary. Hence every displayed recipe is shortest in the model where one reads original rows at an unknown common probe and compares the answer bits.

There are exactly 16 unordered two-row XOR recipes. They are disjoint because fixing one row forces its partner by XOR with $F$ and all original rows are distinct. A list of recipes is a mathematical preimage, with no implication that a recipe was selected.

![Four readings of both operands](common.svg)

At probes $Q=(1,2,12,24)$, all four outputs of $F$ vanish. Hence each candidate pair agrees at all four probes. Keep the common bits

$$c(a,b)=(D_a(1),D_a(2),D_a(12),D_a(24)).$$

All sixteen bit strings occur exactly once. Moreover $D(a,b)=1-D_a(1)$ on this set. [Code.lean](Code.lean) checks the decoding table in both directions in the kernel. The first bit selects the cube, then probes 2, 12 and 24 select height, depth and horizontal position. The diagram encodes the four readings. Its edges indicate one-bit changes, with no proposed physical transitions.

**Conditional minimum.** If one of these pairs is supplied and its identity is hidden, four binary answers suffice and fewer cannot work in the worst case. A depth-three binary tree has at most eight leaves. With a positive pair promised, the first bit is fixed and three answers are necessary and sufficient. No probability law enters this counting argument. Access to common input readings is additional information. All 16 codes can be computed in advance. No code by itself certifies that an operation occurred.

## The Three-Color Dependence Theorem

Here the table is allowed to vary over **all** symmetric zero-diagonal Boolean tables on fixed names. This differs from the fixed witness above. A restricted table family may forbid the single-edge changes used in this proof.

Let $B_D(s,t)$ be the repository comparison of two derived terms. Mark each original name $i$ by two bits $(s_i,t_i)$ giving the parity of its appearances on the two sides. For $i\ne j$ let $D'$ differ from $D$ just at $(i,j)$ and $(j,i)$. By expanding disagreement over the leaves,

$$B_{D'}(s,t)\oplus B_D(s,t)=(s_i t_j)\oplus(s_j t_i).$$

The right side is one exactly when the two marks are **different and both nonzero**. The only active marks are 10, 01 and 11. Thus every essential edge joins two different active classes, and every such edge is essential. The zero class is isolated. [Dependence.lean](Dependence.lean) proves this for arbitrary finite terms.

For instance, comparing $a\oplus c$ with $b\oplus c$ gives $D(a,b)\oplus D(a,c)\oplus D(b,c)$ for three distinct names. Changing any one edge changes the result. No order follows. In particular, asking the first two entries in either order gives the same disagreement. Lean proves order ambiguity in **noOrder**.

**Conditional access bound.** Suppose a deterministic evaluator must work on every such unknown table, learning it only through individual entries. If a run skips an essential edge, flip it. The same replies lead to the same leaf and the wrong answer on one table. Conversely a nonessential edge can always be bypassed by simulating zero there. Lean proves both **unavoidable** and **avoidable**, including adaptive queries. For finite names, grouping the leaf expansion by unordered edge leaves exactly one copy per essential edge, so the precise minimum number of reads is

$$n_{10}n_{01}+n_{10}n_{11}+n_{01}n_{11}.$$

This last count is a written corollary. The quantifier is over correct evaluations **if run**. The inference that one ran is unavailable. That is where operational necessity ends.

### Replay

Run **bash check.sh** in this directory using Lean 4.36.0 and Python 3.9 or later. The script rebuilds seven modules and two dependencies with warnings as errors, rejects printed placeholder dependencies and compares the finite audit with [verify.log](verify.log). That audit reconstructs the table independently, checks all 2,016 unordered pairs, and tests 98,304 single-edge changes on four names. Standard Lean logical dependencies appear in the log. No new axiom is declared. Run **python3 -B plate.py** to regenerate the vector plate.
