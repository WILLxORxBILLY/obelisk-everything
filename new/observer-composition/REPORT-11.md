# 11 · What is there before fusion?

[Try choosing a probe](primitive/index.html) · [Lean](primitive/Cuts.lean) · [Dependencies](primitive/evidence/cuts.log) · [Journal](JOURNAL.md)

**One witnessed difference forces a family of genuine divisions. Nothing forces a preferred division into owners.** The first kind of division is the partition into cases that give the same answer to a question. We can derive a comparison between such divisions without admitting fusion, addition, an action or a new item. The gap between *being definable as a question* and *being represented by an available item* is essential.

## 1 · Begin with three facts

[F1](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F1/text.md) gives items. [F2](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F2/text.md) gives binary answers $D(x,y)$ with

$$D(x,x)=0,\qquad D(x,y)=D(y,x),\qquad D(a,b)=1\text{ for some }a,b.$$

[F3](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F3/text.md) reads a row. We use [D4](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D4/text.md) as an ordinary logical test. Equal given answers must imply equal required answers. Leave out D2, F4 and F8, which already specify the sum. Leave out every decision about owners, clocks and execution.

Hold $a$ fixed. Put together precisely the probes $s,t$ with $D(a,s)=D(a,t)$. Both classes occur. The item $a$ itself is in one and $b$ in the other. These are the **unique coarsest classes** preserving the question asked by $a$. Any identification across them changes that answer, and no refinement is required to answer it. This works for every active item. Relabeling the original table merely relabels the family of divisions.

It matters which premise did the work. Without a positive witness the table could be zero. Without self-silence it could be constantly one. With more answer values the same argument gives at least two classes. It would no longer force exactly two. Reciprocity lets the same division be read from either slot.

### What stronger claims fail?

* **A distinguished global boundary.** On three pairwise positive items every permutation preserves all comparisons. Every proper two-way division singles out one of them. No division is invariant under all permutations. The whole family of three is invariant. Even the two-item positive table has no invariant choice of an *oriented* side.
* **A single contact for substantial parts.** Take the cycle on five items. Every division of sizes two and three has two different nonzero cross rows. For neighboring items on the small side, each sees a different singleton. For nonneighbors they see different pairs. Thus even after allowing a choice of division, the single shared incidence test of [06 §3](REPORT-06.md) fails everywhere with at least two items per side.
* **Any compulsory transmission.** If a division is specified, the minimal message needed to answer all opposite probes identifies the item's cross row. This is D4. The two-item positive table has just one possible row from either side against the other. The required answer is constant on that domain. A difference exists while no variable message is necessary. F2 contains no dynamics saying a message is exchanged.

## 2 · A question present even without a product

Restrict a probe $t$ to the two candidates $x,y$. What equality relation does it induce on those candidates? There are just two possibilities. It either identifies them or separates them. Name the latter outcome one.

$$ S_{xy}(t) = [D(t,x)\ne D(t,y)]. $$

This is a predicate on existing answers, invariant under simultaneously renaming the two outcome values. The relation itself can be specified without naming either outcome. Any record sufficient to tell which partition is induced must distinguish these two cases whenever both occur. The coarsest record is that partition. We have asked a precise question. No primitive operation taking two items to a third has been assumed.

**Recovery at this level is a cardinality fact.** If the probe identifies the candidates, the second answer equals the first. Otherwise only one other answer exists. Thus one answer and the separation status always recover the other answer. With three possible values, knowing that the first is zero and that the two differ leaves two possible second values. This explains both the force of the argument and its limit.

On binary labels, the truth table of this derived predicate is XOR. This observation alone is old, as in the [language walkthrough §1.1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6af2b68b/obl-20261223/OBL.md#L45). The important type distinction is that $S_{xy}$ is defined at the level of reasoning about probes. No item $z$ with $D(z,-)=S_{xy}$ is supplied. Take just two positive items. Both probes separate them, so this function is constant one. By self-silence **nothing in that table could represent it**. Even a nonconstant instance can be absent. Take a path of three adjacent edges $a$–$b$–$c$–$d$. For the pair $a,b$ the required row is $(1,1,1,0)$. No row has three hits.

There is a purely relational way to see the same predicate in the original table. Use any positive pair as the two possible representatives of answers. Compare the representatives of the two answers. By self-silence and reciprocity the result is independent of the witness and its orientation, and reports exactly separation. That is a calculation of a predicate. It does not guarantee a language instruction that routes one answer into another comparison.

## 3 · Do different probes give genuinely different boundaries?

For each question $X$, let $\partial X$ be the set of probe pairs it separates. It records exactly what D4 can see, forgetting the names of the outcomes. Now compare two pairs directly.

$$ C((x,y),(s,t))=[S_{xy}(s)\ne S_{xy}(t)]. $$

Equivalently, one of $s,t$ distinguishes $x,y$ and one does not. Look at the four answers in the corresponding two-by-two rectangle. An odd number of ones is exactly the condition for $C=1$. Reading by rows or columns gives the same result. Thus $C$ is reciprocal. It is self-silent since on a repeated pair the diagonal is zero and the off-diagonal entries agree. Reversing either pair leaves the answer unchanged.

**Exactly one obstruction to obtaining a new F2 table.** The following statements are equivalent in a witnessed table.

1. $C$ has no positive answer.
2. Every probe separates every positive pair.
3. For any anchor $a$, two items compare positively exactly when their answers to $a$ differ.
4. The table is a single complete bipartite graph with both classes nonempty, or equivalently has exactly two distinct, complementary rows.

Indeed $C((x,y),(x,t))$ compares $D(x,y)$ with the separation status at $t$. If all rectangles are silent, these coincide for all $x,y,t$, proving 3. Conversely 3 gives the single division in 4, where every separation status is constant in the probe. For the remaining direction, assume 2. A positive pair must be on opposite sides of every anchor's division. If a pair is silent but an anchor nevertheless separates it, the anchor and the member hitting it form a positive pair that the other member fails to separate. This contradicts 2. Finally if only two rows occur, choose a positive pair realizing them. Self-silence and symmetry force every comparison within a row class to vanish and all comparisons across the classes to hit.

It follows that **whenever there are three or more comparison meanings, some positive pair has a nonconstant separation question**. Every other positive pair can still be examined individually. Conversely, if $C$ has a witness, it has one involving two pairs sharing an endpoint. In such a triple the number of positive edges is odd, either one or three. No order, geometry, designated observer or probability is required to find these witnesses.

## 4 · Precisely what the new comparison forgets

Two tables $D,E$ on the same items yield identical $C$ if and only if some binary labeling $f$ obeys

$$ E(x,y) = D(x,y)\oplus f(x)\oplus f(y). $$

Here XOR is shorthand for inequality of bits, already derived as the separation test. The equation says to reverse exactly the edges crossing one division. This is the familiar operation of graph switching. It is used as a description of equality of records. No dynamical switch has been admitted.

For necessity, fix any $a$ and compare the rectangles $((x,y),(x,a))$. Take $f(x)=[D(a,x)\ne E(a,x)]$ and solve for the remaining entry. Conversely each changed label appears twice in every rectangle, so the rectangle answer is unchanged. Consequently one anchored row restores everything when $C$ is known. With $n$ named items each attainable $C$ has exactly $2^{n-1}$ symmetric self-silent tables before requiring positivity, since exactly the simultaneous complement gives the same switch. Only the zero rectangle record contains an all-silent table. The other records lose $n-1$ bits of the original presentation, even with all pair comparisons in hand.

**The loss happens at most once.** All diagonal pairs $(a,a)$ are silent against every pair in $C$. For any table with a universally silent item $o$,

$$ C((x,o),(y,o))=D(x,y). $$

Thus after the first construction, taking the same kind of differences again embeds the entire first table, without bringing in a new reference. Once there is a genuine distinction between boundaries it survives this iteration. In the exceptional single-division world the very first derived table is silent. [Cuts.lean](primitive/Cuts.lean) verifies the two cases, reconstruction, switching and embedding identities.

## 5 · The precise gap

There is a question a probe answers about a pair, and there is a further question about two probes' agreement on that pair. These follow by restricting the given relation and looking at equality. A selected physical boundary, separate private states and the existence of an internal representative are all stronger statements.

Asking directly for an item representing separation would give recovery by definition. [The next experiment](REPORT-12.md) asks only for some internally available question determined jointly by the two answers that neither alone settles. Does this force the same question?
