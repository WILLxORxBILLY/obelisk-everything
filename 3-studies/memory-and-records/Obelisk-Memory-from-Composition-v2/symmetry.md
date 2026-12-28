# Three interchangeable marks

## The Remaining Mark Theorem

Suppose the only supplied distinction is equality versus difference. Add a rule taking two marks to one mark of the same set, respecting **every renaming**. Require both arguments to matter. These are operational assumptions. We do not assume a number of marks, commutativity, idempotence or a table of outcomes.

If there are at least three marks, the answer to \(aa\) must be \(a\), since all other marks can be moved while fixing \(a\). For a distinct pair a rule returning either input must pick that position on every distinct pair, by symmetry. This would be a projection. An answer outside the pair must be fixed by all permutations fixing the two inputs, which is possible only when there is a unique remaining mark. On two marks the four rules respecting the interchange are the two projections and their complements, each ignoring an argument. One mark gives no dependence.

Thus the set has **exactly three** marks and the rule is forced:
\[
 a*a=a,\qquad a*b=\text{the remaining mark when }a\ne b .
\]
This argument works for infinite sets too. A partly defined operation, an answer in a different set, or fewer allowed renamings changes the problem.

## The Nine Records Theorem

Require that a triple has the same answer from either cut, and that **the answers to triples** respect renaming. No symmetry action on the internal records is assumed. Every realization now needs **nine records**, three per answer. This is attainable for arbitrary lengths.

**Proof.** In fact we only need the table on distinct pairs and the cyclic renaming of answers on the six triples of three different marks. Choose any such \(a,b,c\). Write \(T(abc)\) for the triple answer and let \(r\) cycle \(a\to b\to c\to a\). The only symmetry equations needed for this pair are
\[
 T(cab)=r^{-1}T(abc),\qquad T(cba)=rT(bac).
\]
If the record of \(ab\) were the singleton \(c\), both \(cab\) and \(abc\) would reduce to the **same** two records \(c,c\). The first equation forbids equality because the rotation fixes nothing. This step needs no prescribed answer for \(cc\).

If the records of \(ab\) and \(ba\) agreed, one could replace that block in both positions. Thus \(T(abc)=T(bac)\) and \(T(cab)=T(cba)\). The equations would give \(r^{-1}x=rx\) for the common first answer \(x\). A three-cycle never does that.

Two distinct ordered pairs with the same answer are reversals. Thus the six off-diagonal pairs and the three singletons are all forced apart. Each fiber contains a singleton and both orders of the other marks. [Lean checks both contradictions](Boundary.lean).

**Construction.** Keep the first and last marks. Compose and read by
\[
 (a,b)\cdot(c,d)=(a,d),\qquad e(a)=(a,a),\qquad p(a,b)=a*b .
\]
This join is associative, and its answers respect every renaming. It works for any length. The construction chooses how to answer longer expressions. The lower bound makes no such choice.

For example, \(A,BC,CB\) all answer \(A\). Appending \(B\) in this realization gives \(C,B,A\) respectively. Prepending \(B\) gives \(C,A,B\). The two tests together separate all three records. Other optimal realizations can give different triple answers.

## The Unordered Triple Theorem

If the three distinct inputs must be completely unordered, **no amount of internal memory** lets a deterministic machine choose one of the three marks equivariantly. Their unordered collection is fixed by every permutation of the alphabet. Its output would have to be fixed as well. A slot order is one way to escape that obstruction. It provides positions, with no assumption that they denote times.

This separates three experiments on the identical pair table. Without symmetry on longer answers the optimum is five. With symmetric renaming of answers and reusable ordered blocks it is nine. With completely unordered triples and equivariance there is no deterministic mark-valued answer.

## The Ordered Pair Theorem

Let a finite group act doubly transitively on \(n\ge3\) marks. This means any ordered distinct pair can be carried to any other. Suppose the binary answer is equivariant and depends essentially on both arguments. Demand equivariance of the final answers to words through length \(n\), together with free substitution of reusable blocks. Then **all \(n(n-1)\) ordered distinct pairs and all \(n\) singletons must be distinguishable**. Exactly \(n^2\) records suffice for every length.

Only the observed answers need the symmetry. The group can always be taken to be its finite permutation image. The stabilizer of a mark moves every other mark, so the pair rule is idempotent. On distinct inputs, choosing either input once would make it a projection. Thus the answer to a distinct pair is different from both inputs.

### How a hidden equality travels

The rows and columns are automatically injective. Fix a mark \(a\). The image of \(b\mapsto a*b\) for \(b\ne a\) is nonempty, avoids \(a\), and is invariant under the stabilizer of \(a\). That stabilizer is transitive on the remaining marks. The image must therefore be the whole complement, and finiteness makes the row a bijection. The column argument is the same.

Assume two different ordered distinct pairs \(ab,cd\) have equal records. Their answers agree, so \(a\ne c\) and \(b\ne d\).

Under the collision assumption, every replacement
\[
 (ga,gb)\longrightarrow(gc,gd)
\]
preserves the final answer inside any surrounding of permitted length. To see this, undo the renaming on the entire word, use the original equality of records, then rename the answer. No group action on records is used.

Choose a permutation \(\sigma\) in the group with no fixed point. One exists because the average number of fixed marks is one by counting point stabilizers, while the identity fixes all \(n\). Form a finite directed graph whose vertices are pairs (original mark, current mark). For each group element \(g\), include an edge
\[
 (\sigma^{-1}gc,\ ga)\longrightarrow (gb,\ gd).
\]
It says that the current position can be completed to its desired renamed value while passing a change to its neighbor.

Let \(h\) be the size of an ordered-distinct-pair stabilizer. Every vertex has indegree \(h\) except the diagonal, which has zero. Every vertex has outdegree \(h\) except the targets \((x,\sigma x)\), which have zero. This follows from double transitivity applied to \((b,d)\) and \((c,a)\). Sources and targets are disjoint. The graph has \(n(n-1)h\) edges.

Pair each incoming edge with an outgoing edge at every balanced vertex. Following these pairings partitions the edges into cycles and \(nh\) paths from diagonals to targets. Some path has at most \(n-1\) edges. Start the word with the first coordinate of its initial vertex, then append the first coordinate of each successive vertex. Each edge replaces an adjacent pair, completing one more letter to its \(\sigma\)-image. The final target completes the last letter. Thus a word of length at most \(n\) and its fixed-point-free renaming have the **same** answer. Equivariance forbids this.

A pair sharing a record with a singleton would, by transporting every contextual equality, force all \(n(n-1)\) distinct pairs to behave like their single answers. Some two would then agree in all tested surroundings, contradicting the same argument. The first-and-last construction proves sufficiency.

[Follow the replacements in 3D](flow.html)

## The Prime Horizon Theorem

For an odd prime \(p\), the midpoint rule on residues respects the doubly transitive group \(x\mapsto ux+v,\ u\ne0\). Every row and column is injective. Thus \(p^2\) records are necessary and sufficient. **The horizon \(p\) in the proof cannot be shortened in general.**

Indeed, through length \(p-1\), record the sum modulo \(p\) and length modulo \(p-1\). Both add under composition. Interpret the second component by the representative in \(1,\ldots,p-1\), and read the sum divided by that representative modulo \(p\). This gives the ordinary modular average through length \(p-1\), equivariantly. The same finite machine gives defined answers at all lengths but can lose equivariance at length \(p\). It has only \(p(p-1)\) records.

For an explicit failed merger, take \(01\) and \(10\), which have the same midpoint. If interchangeable, their affine images would permit every adjacent swap of different marks. In the word \(0,1,\ldots,p-1\), move the zero all the way to the right. The result is the original word translated by one in every position. No answer can equal its own translate by one. The path argument covers even those proposed mergers which are not reversals.
