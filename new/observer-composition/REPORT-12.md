# 12 · What forces recovery?

[Interactive example](primitive/index.html) · [Boundary before fusion](REPORT-11.md) · [Lean classification](primitive/Joint.lean) · [All labeled tables through seven items](primitive/evidence/tables.csv) · [Native failure](primitive/Local.obl) · [Native success](primitive/Closed.obl)

**Drop XOR, recovery, a common rule for all pairs, novelty at the parents, ownership and execution. Ask only that every positive pair admit a genuine joint question among the items already there. Then each connected component has just two possibilities.** In the first, the question detects disagreement and both recoveries hold. In the second, it detects simultaneous hits and both recoveries fail. The second possibility forces arbitrarily large sets of pairwise positive items. It is realized by disjointness on the nonempty finite subsets of an infinite set.

**The exact test is inclusion.** Among the nonempty sets of probes giving positive answers in a component, does even one have no strictly smaller such set? Under the joint question requirement, this is equivalent to recovery throughout the component. See §3.1. This makes recovery a theorem in *every finite table satisfying the joint question requirement*. It also holds in infinite tables with bounded sizes of pairwise positive families. A different, local condition suffices with no size bound. The answer need only hit one of its makers.

## 1 · The premise that remains

Use [F1–F3](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F2/text.md) and the logical preservation test [D4](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D4/text.md). For items $x,y,z$ use capitals for their rows. A **joint question** for a positive pair $x,y$ is any item $z$ satisfying

$$ (X,Y)\vdash Z,\qquad X\nvdash Z,\qquad Y\nvdash Z. \tag{J} $$

The first condition forbids distinctions beyond the pair of answers. The other two exclude answers that were already determined by either single answer. Equivalently $\partial Z$ is contained in $\partial X\cup\partial Y$ and contained in neither alone, where $\partial$ records the probe pairs separated. These conditions can be read off the original table. They specify no operation and privilege no answer label.

The substantive closure hypothesis is

$$ D(x,y)=1\quad\Longrightarrow\quad\exists z\ \text{satisfying (J)}.\tag{C} $$

We ask this on the whole domain, including pairs involving the witnesses themselves. No witness has to be selected. No assertion about when anything acts follows. This is an extra property, falsifiable on a table. The two-item positive world fails it. Requiring just one selected pair to have a joint question is insufficient, even on four items.

The direction under investigation is the reverse of the first test in (J). Can one recover $Y$ from $(X,Z)$ and $X$ from $(Y,Z)$? [10](REPORT-10.md) used both as premises. Here neither is assumed. Even the common Boolean rule and the one fresh product used by the [framework at step 184](https://github.com/WILLxORxBILLY/obelisk-everything/blob/110f3c12/framework-20261223/CHAIN.md#L1189) are absent. This also differs from [the shared-variable theorem, row 63](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c899ae9f/algorithm-20261223/ALGORITHM.md) which supplies independent variation of private inputs and asks for a nonconstant result invariant under a shared change. Here there are no private coordinates.

## 2 · The local possibilities

Since $(X,Y)$ determines $Z$, some Boolean table $g$ computes it on the **actual** answers at probes. Values on vacant cells can be filled arbitrarily. This table is allowed to be different for each candidate. Write its four entries in order $00,01,10,11$ as $i,b,c,d$.

Both $01$ and $10$ occur at the parent probes. By reciprocity $X(z)=b$ and $Y(z)=c$. Hence self-silence says $g(b,c)=0$.

**If a diagonal cell is missing, the output must be disagreement.** With just the two off-diagonal cells either parent determines the pair, violating (J). With three cells, the output on the occupied diagonal must differ from each off-diagonal value, otherwise one parent alone determines it. The off-diagonal values agree. If both were zero the product probe would be at $00$ and answer zero there, impossible since the occupied diagonal must then give one. Thus both are one. The product probe is at $11$, which proves in particular that every positive pair under (C) has a common positive neighbor.

When all four cells occur, applying $g(b,c)=0$ and excluding all tables determined by one argument leaves exactly seven possibilities.

| Values on 00,01,10,11 | Reading | Fate |
|---|---|---|
| 0110 | Exactly one | Can survive |
| 0001 | Both | Can survive |
| 0010 or 0100 | Just one prescribed corner | A required common neighbor is missing |
| 1110 | All except both | Fails the test at another pair |
| 1011 or 1101 | All except one mixed corner | Would imply the preceding failure |

For example 0010 hits $y$ but is never positive together with $Y$. Thus $y,z$ have no common neighbor. The swapped case has the same contradiction.

### The difficult exclusion

Suppose even an undesignated row $Z$ were 1110 on $X,Y$, and let $a$ be a probe in cell 00. Both $x,z$ and $y,z$ hit and lack a 00 cell. Therefore (C) and the preceding argument supply rows

$$ W=X\oplus Z,\qquad V=Y\oplus Z. $$

Here the operator records disagreement as proved on three cells. We have introduced no primitive sum. Since $a$ hits $v$, (C) must supply a joint question $U$ on $A,V$. Its four table entries can be read directly.

| Probe | $A$ | $V$ | $U$ |
|---|---:|---:|---:|
| $x$ | 0 | 0 | $i$ |
| $y$ | 0 | 1 | $b$ |
| $v$ | 1 | 0 | $c$ |
| $z$ | 1 | 1 | $d$ |
| $w$ | 1 | 1 | $d$ |

By reciprocity, applying the equations for $Z,W,V$ at $u$ respectively gives

$$ d=\neg(i\land b),\qquad d=i\oplus d,\qquad c=b\oplus d. $$

So $i=0,d=1,c=\neg b$. The two possibilities are exactly the two projections. Both contradict (J). The argument needs only (C) at the indicated pairs.

For 1011 the proposed row is $Z=X\lor\neg Y$. It hits $y$ and never misses together with it. Thus $Y\oplus Z$ must be a row. Its table on $X,Y$ is 1110, already ruled out. Interchange the makers to exclude 1101.

This proves the classification in [Joint.kinds](primitive/Joint.lean). Every joint answer is now either exactly-one or both. In the former case either parent answer and the result recover the other by the two-value argument of 11. In the latter case all four cells occur. At $00,01$ the first parent and the result agree while the second differs. At $00,10$ the other recovery fails.

## 3 · Why different rules cannot coexist locally

Suppose $D(x,y)=D(x,u)=1$ and two items have rows

$$ Z=X\land Y,\qquad V=X\oplus U. $$

Evaluate their mutual comparison both ways. At $v$, $X(v)=1$ and $Y(v)=1\oplus Y(u)$, so $Z(v)=1\oplus Y(u)$. At $z$, $X(z)=0$ and $U(z)=Y(u)$, so $V(z)=Y(u)$. The answers disagree. This violates reciprocity even for $u=y$.

It follows along every finite positive path that the type is uniform on each connected component. **No uniformity was put into the closure test.** The row of a joint answer is unique there, even if several items have it. Each such row belongs to the same component. In the simultaneous-hit case it has some hit by (J), and that hit connects it to both parents.

There is now a local test under (C) with no finiteness requirement. A joint answer hits one parent if and only if it hits both, if and only if either recovery works, if and only if both work. In the alternative case neither parent can give a further positive comparison with the answer. Starting from that pair alone, the joint answer is isolated from the two makers.

### 3.1 · An exact test on the original comparisons

Write $N(x)=\{t:D(x,t)=1\}$. Call an item active if this set is nonempty. A minimal nonempty neighborhood means one that contains no strictly smaller **nonempty neighborhood of an item**. Subsets that occur nowhere as a neighborhood do not enter this test.

**Theorem.** Assume (C). In each component with a positive pair, the following are equivalent.

1. Both recoveries hold for one joint answer.
2. Both recoveries hold for every joint answer.
3. At least one active item has a minimal nonempty neighborhood.
4. All active items have minimal nonempty neighborhoods.

In particular, the exact criterion mentions neither products nor arithmetic. It can be applied without designating any result. Equal neighborhoods are allowed. This order concerns positive sets, which are oriented by self-silence. The unordered binary partitions alone cannot be strictly refined by other nontrivial binary partitions.

**Failure rules out every minimal nonempty neighborhood.** By §§2–3, at each edge $xy$ there is an item $z$ with $N(z)=N(x)\cap N(y)$. This set is nonempty by (J). It omits $y$, which belongs to $N(x)$. Thus each active neighborhood has a strictly smaller active neighborhood. Continuing gives arbitrary strict descent.

**Recovery excludes even one strict inclusion.** Suppose $\varnothing\ne N(v)\subsetneq N(x)$. Choose $a\in N(v)$ and $t\in N(x)\setminus N(v)$. Since $x$ misses itself, it misses $v$ as well. Now $a$ hits both $v$ and $x$. We can find an item $b$ hitting all three of $v,x,t$.

* If $a$ hits $t$, take $b=a$.
* Otherwise use the disagreement answer to $a,x$. At $v$ and $x$, only $a$ hits. At $t$, only $x$ hits.

Finally the disagreement answer to $b,t$ hits $v$ and misses $x$. Reciprocity contradicts the inclusion. Every step used a positive pair in the same component. [Joint.recovery_iff](primitive/Joint.lean) proves the pointwise equivalence and [Joint.across](primitive/Joint.lean) propagates minimality across an edge.

So **one finite nonempty neighborhood anywhere suffices**, even if the rest of the component is infinite. Select an inclusion-minimal active neighborhood inside it. In the other direction, the existence of an infinite increasing or decreasing sequence of arbitrary subsets of the probe space says nothing unless those sets actually occur as neighborhoods.

**Why (C) still matters.** Take two triangles $xyz$ and $zab$ sharing just $z$. Every nonempty neighborhood is minimal. The center sees all four outer items and each outer item sees the center and its partner. Yet on the pair $x,y$ the center answers “all except both” and loses both recoveries. No joint answer exists on $x,z$. The probes $x,a,b$ have the same $X,Z$ readings, while each of $Y,A,B$ varies among them. Through four items the [audit](primitive/evidence/tables.csv) finds no such failure under minimality. On five it finds exactly 15 labeled tables, accounted for by the five choices of center and the three pairings of the remaining four items.

## 4 · Why losing recovery takes so much room

Consider a component of simultaneous hits. For any finite nonempty set $L$ of pairwise positive items there is an item whose neighborhood is the intersection of all their neighborhoods. Start with one member. The partial intersection hits the next member, which hits every previous one. Use (C) at each step. The resulting intersection has a neighbor, since its construction was essential to both answers. For a singleton use connectedness within the nontrivial component. The neighbor hits every member of $L$, and is distinct from all of them by self-silence. Thus **every finite positive clique extends**.

In fact every clique of size $m$ forces at least $2^m-1$ distinct comparison meanings. For each nonempty subset $S$ take the intersection just constructed. On the original clique its row misses exactly $S$. Two such representatives compare positively precisely when their subsets are disjoint, by evaluating the intersection formulas in both slots. With $2^m-1$ meanings thus forced, this is much stronger than a lower bound of $m+1$.

A component with a single finite maximal clique must therefore use disagreement. Here maximal means that no vertex can be added to that clique. A global finite bound is more than needed. A second consequence is that any component generated from finitely many items by repeatedly taking joint answers must also use disagreement. Under simultaneous hits one would get at most the nonempty intersections of finitely many starting neighborhoods.

### A sharp infinite counterexample

Take as items all nonempty finite subsets of the natural numbers. Compare positively precisely when disjoint. This is a reciprocal self-silent comparison with witnesses. For disjoint $P,Q$, the item $P\cup Q$ hits $T$ precisely when both $P$ and $Q$ hit $T$. At probes $P,Q,P\cup Q$ and a singleton outside their union the parent answers realize the four cells. This proves (J) and (C) directly. Neither parent is recoverable from the other and this result. Distinct inputs, real joint dependence and indefinitely many possible further positive comparisons all coexist with failure of recovery.

**What this takes away.** Finiteness of each written item and finiteness of the total comparison universe are different. Even every item in this counterexample has a finite description. One cannot appeal to finite terms to dismiss it.

## 5 · Where the premise breaks

On four items take the positive triangle $x,y,z$ and one additional edge $z,a$. The three questions at the probes $x,y,z,a$ are

| | x | y | z | a |
|---|---:|---:|---:|---:|
| $X$ | 0 | 1 | 1 | 0 |
| $Y$ | 1 | 0 | 1 | 0 |
| $Z$ | 1 | 1 | 0 | 1 |

$Z$ meets (J), even hitting both parents. Compare $x$ with $a$, and $y$ with $a$, to refute the two recoveries. The pair $z,a$ has no common positive neighbor, so (C) fails. [Local.obl](primitive/Local.obl) checks the actual rows. Removing $a$ gives the closed [three-item table](primitive/Closed.obl). The same original triangle then passes both recovery tests. No product operator is used by either file.

If the output is allowed to be a projection, returning the first argument always obeys the joint sufficiency direction but need not recover the second. If one allows arbitrary extra information beyond the pair, (J) loses its first condition. For example on four mutually positive items choose any third distinct item for each pair. Its comparison distinguishes itself from the remaining item, which the two parents cannot do. Both essentiality tests hold but the recovery tests fail. Thus even finite existence everywhere would be insufficient with either weakening.

## 6 · Proof and checks

[Joint.lean](primitive/Joint.lean) verifies the table reduction, all exclusions, uniformity along adjacent edges, arbitrary growth, and the recovery theorem for a bound on pairwise-positive list length. Its premises are equality implications and their counterexamples. Only conclusions mention a sum or intersection law. The same file checks the order criterion, propagation across an edge and the infinite disjointness model, including failure of recovery. The count of subset meanings and finite generation corollary are written arguments.

[Independent enumeration](primitive/audit.cpp) uses only sets of separated probe pairs to test (J) and recovery. It visits all 2,131,012 labeled tables with witnessed positivity on two through seven items, including repeated and silent rows. Of these 2,417 pass (C). All 33,621 joint candidates in those tables recover both answers and equal disagreement. On 1,450,905 other tables some local candidate fails. [Exact counts](primitive/evidence/tables.csv) · [Lean dependencies](primitive/evidence/joint.log) · [Native reversals](primitive/evidence/native.log).

[13 · Can the starting table decide?](REPORT-13.md) tests changing the probe universe while preserving every old comparison.
