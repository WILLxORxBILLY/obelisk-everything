# 13 · Can the starting table decide?

[Try the four items](primitive/index.html) · [Finite construction and independent checks](primitive/complete.py) · [Exact data](primitive/evidence/completions.json) · [Local theorem in Lean](primitive/Joint.lean)

**Every finite starting table occurs inside a world with recovery and a world without it.** Both worlds give genuine joint answers to every positive pair. They agree on every old comparison. A third possibility is more severe. Every finite observation can fit inside a finite table where recovery holds, although no pair in the whole world has any joint answer at all.

This report changes the domain explicitly. A starting table is induced, so no comparison between existing items can be revised. An extension may add new probes. [D4](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D4/text.md) judgments over the enlarged domain need not agree with the earlier ones.

## 1 · The question

For a positive pair $x,y$ abbreviate the test from [12](REPORT-12.md) by (J). A row $Z$ is determined by $X,Y$ together and by neither alone. A table is closed when every positive pair has some such item. This is a mathematical property of [F2](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F2/text.md) tables, independent of a particular operation being admitted. Say a closed table has **recovery** when for every joint question either parent answer with the result determines the other parent answer.

The finite result of 12 has a converse. Whenever an actual row $Z$ answers precisely the disagreement of $X,Y$ on a positive pair, (J) holds. At $x,y,z$ the three answer triples are $011,101,110$. These certify both essentialities without a fourth probe. This proves the converse and gives the smallest internal witnesses. [Joint.internal](primitive/Joint.lean) checks it.

## 2 · The unique smallest finite completion

For a finite starting set $S$, keep all the original names even if their rows coincide. Write $R$ for their set of distinct rows. Form a set $L$ of functions on $S$ as follows.

1. Include every original row. Represent it by that original label.
2. When two represented rows hit one another, include their disagreement on $S$. Keep one expression for each distinct function. Repeat until nothing new is added.

The comparison in step 2 is well defined. After the proof of 12 has forced disagreement in every finite closed extension, we can use sums of bits to compute it. Represent an expression by the set of its labels with odd multiplicity. Compare two sets by counting the hits between their labels modulo two. This is symmetric, and self-comparison gives zero by pairing reversed terms and deleting the diagonal. Equal rows on $S$ give identical comparisons against every such set, by adding answers at its labels. In particular the calculation has no dependence on the choice of representatives. At most $2^{|S|}$ distinct functions can occur. This is a construction of a model after the necessity proof, with no sum law imposed on the original world.

Add one item for each member of $L$ absent from $R$, with the comparisons just defined. Every positive pair now has a disagreement row, so the converse above proves closure. The exact minimum number of extra items is

$$\boxed{|L|-|R|.}$$

Indeed in any finite closed extension each original item is present. By induction each expression used to generate $L$ has a representative there with the specified restriction to $S$. The inductive comparison between two such terms is the prescribed one, by expanding the forced disagreement rule down both trees. The joint result consequently exists there too. Distinct restrictions require distinct representatives. Picking one lift for each missing restriction gives a copy of the displayed completion fixing all original items. Therefore every finite closed extension contains such a copy, and the minimum is unique up to renaming the added items. The chosen copy inside a larger extension need not be unique. The same inclusion holds in any closed extension with recovery, even if infinite.

A second method appends one actual row and its reciprocal column for each missing disagreement, checking the enlarged table at every stage. [complete.py](primitive/complete.py) compared both methods and independently verified (J) by separated probe pairs on all 1,094 witnessed starting tables from two through five items. A single edge needs one extra item. The path on four vertices needs six. A triangle with one pendant edge also needs six. A five-cycle needs five. [Counts](primitive/evidence/complete.log).

### Exactly which old judgments must break?

Consider any list of D4 requirements on functions of the original answer coordinates. Compute them on the minimum completion.

* If one fails, its two counterexample probes occur in every finite closed extension. There is no way of preserving that requirement while completing the table finitely.
* If they all pass, the minimum itself is one simultaneous witness of feasibility.
* An assertion survives **every** finite closed extension precisely when it holds on the unrestricted cube of possible answers at the original coordinates. For necessity add two new probes with any proposed two patterns against $S$, set their mutual comparison freely and their diagonals to zero, then take a finite completion. For sufficiency, every added probe simply has some pattern in that cube.

The triangle and tail from 12 is an instructive failure. Its original pair of answers determines the third. Neither individual answer does. In any finite closed extension that determination must break, since the two existing failures of individual determination persist and the third row disagrees with the only possible joint row at the tail. A new distinction can invalidate a positive recovery judgment while leaving every original answer intact.

## 3 · The same finite start with no recovery

Adjoin infinitely many fresh labels hitting every old item and each other, with self-comparisons still zero. Take as items **all nonempty finite cliques** in the resulting graph. Relate $P$ to $Q$ precisely when every member of $P$ hits every member of $Q$. Singletons preserve the entire old table. A clique is silent to itself and the comparison is reciprocal.

When $P,Q$ hit, their union is another clique. It hits a probe precisely when both $P$ and $Q$ do. The probes $P,Q,P\cup Q$ and a fresh singleton outside the two sets certify all four input cells. Hence the answer is joint and recovery fails. The same construction works for an infinite starting graph by using a disjoint supply of new labels. Even an originally isolated label can acquire a hit to a new item, without changing the earlier table.

Old elements that supplied a joint question over the old probe list may cease to do so. This is how the example can contain an entire finite closed table with recovery without inheriting its rule on the bigger domain.

## 4 · A sharp local criterion with no global size limit

For an already closed world the following are equivalent.

1. Recovery holds everywhere.
2. Every finite set of items is contained in some finite **induced** closed table in that world.
3. Every triple consisting of a positive pair and any joint answer to it lies in some such table.

Under 1, start with a finite set, adjoining a witnessed pair if needed. Close it inside the world by choosing representatives of the forced disagreement rows for positive pairs. There are only finitely many combinations of the original functions on the entire world, so this stops. Those rows remain joint on restriction by the three internal witnesses of §1. This proves 2. It implies 3.

For 3, suppose $Z$ is simultaneous hits for $X,Y$. Its formula still holds in the smaller table, whether or not it still qualifies as joint there. The finite table must have a disagreement representative for $x,y$. Compare the two representatives. The simultaneous-hit one misses both parents, so the disagreement representative misses it. The disagreement representative hits both, so the simultaneous-hit representative hits it. This violates reciprocity. This proof works even if the smaller table is infinite with bounded positive clique size. [Joint.localize](primitive/Joint.lean) checks the stronger version.

**Pairs do not suffice.** In the infinite disjointness model of 12 any two hitting items lie in a triangle with a fresh singleton. Any two distinct silent items lie in a complete tripartite graph of class sizes $2,1,1$ using two fresh singletons. Both small tables are closed. Yet the pair together with its union lies in no finite closed subtable. These are witnesses for overlapping pairs as well as disjoint ones. It is the demand to include the answer in the same consistent fragment that changes the conclusion.

## 5 · Why closure cannot be inferred from arbitrarily many finite successes

Start from a positive triangle, or from the finite completion of any witnessed finite table. For each finite closed stage, add a probe hitting just one old item for each old item, plus one probe missing all old items. Take the finite completion of this enlarged table by §2. Repeat and take the union, keeping every previous comparison.

Every finite collection is contained in a later finite closed stage. Yet **no positive pair in the union has a joint question**. Given any candidate $z$ distinct from $x,y$, take a stage containing all three. In the next stage the new probe for $z$ and the probe missing everyone both answer zero at $x,y$ and disagree at $z$. Thus the two parent answers fail to determine $Z$. A parent cannot itself serve by essentiality. The failure persists forever. [Exact first stages starting from the triangle](primitive/evidence/completions.json) have sizes $3,7,22,45$ including the intervening probes.

There is an exact repair. Suppose for a fixed pair there is **one finite pool** of possible items such that every finite challenge of probes is matched by some member of the pool answering disagreement throughout the challenge. Then one member works globally. Otherwise choose a counterexample probe for each candidate. Their finite list defeats the pool. [Joint.pool](primitive/Joint.lean) verifies the finite elimination and the joint conclusion. Conversely a global disagreement representative is a one-element pool. No clock or uniform bound on the number of probes was assumed.

The distinction is between $\forall$ finite challenges $\exists$ a fitting item, and $\exists$ one item $\forall$ probes. A boundary predicate on probes exists before either existential claim. A world can contain a witness for every finite inspection and still lack an item representing that predicate.

## 6 · The same four items in all three constructions

[Try changing the model and the proposed answer](primitive/index.html). In the probe order $x,y,z,a$, the two inputs have rows $0110,1010$. The other two rows are $1101$ and $0010$. The first of these says “all except both” and the second says “both”. Both pass (J) for $x,y$ on these four probes. Neither permits recovery.

* In the smallest finite completion there are ten items. The new item $p$ has row $1100$ on the old four. At the probes $z$ and $p$ the parent readings are both $11$. Each old candidate changes its answer between those probes. The new item $p$ gives disagreement everywhere. Its row is forced in every finite closed extension.
* In the infinite disjointness model set $x=\{1\},y=\{2\},z=\{3\},a=\{1,2\}$. The old comparisons remain exact. Now $a$ continues to give the joint answer on every probe. Comparing probes $x,a$ shows failure of recovery. The new singleton $\{4\}$ and the old probe $z$ defeat the other candidate.
* Start instead with the ten items. For every candidate, including $p$, add a probe hitting just that candidate among the ten and another probe missing all ten. Each old candidate outside the parents now fails joint determination. Iterating §5 defeats all future candidates too. Only the two relevant extra probes are displayed for each trial.

Thus no finite starting table, with only its comparisons fixed, decides whether a single globally valid answer exists or recovers the inputs. A restriction on which extensions are allowed would change that question.
