# 14 · When removing probes reveals a missing expression

[General criterion in Lean](realize/closure/Criterion.lean) · [Change of cut in Lean](realize/closure/Switch.lean) · [28-item data](realize/closure/switch.json) · [Replay](realize/closure/replay.log)

**In a finite world, one nonnegative integer computed by deleting columns of the original comparison table vanishes exactly when every positive pair has a genuinely joint answer.** The test does not seek a product for any pair. For arbitrary worlds there is a second possibility detected by the order on actual neighborhoods. We also determine exactly when changing the choice of cut forgotten by [Report 11](REPORT-11.md) preserves recovering closure.

## 1 · What can be tested without specifying a constructor?

Use [F1](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F1/text.md), [F2](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F2/text.md), [F3](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F3/text.md) and the implication of [D4](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D4/text.md). Write $X=D(x,-)$ and $N_x=\{t:X(t)=1\}$. As in [12](REPORT-12.md), closure means that for each $D(x,y)=1$ some available row $Z$ satisfies

$$ (X,Y)\vdash Z,\qquad X\nvdash Z,\qquad Y\nvdash Z. $$

Logically no strictly weaker property implies closure on the very same class. An independent characterization can remove the production demand from the premises and split it into separately weaker tests. Here each test concerns the supplied table, regardless of whether any comparison or production is executed. Binary rank and addition below are arithmetic on observed arrays. They grant no corresponding operation on items.

For each active anchor $x$ delete every probe where $x$ gives one. The remaining columns form $H_x=U\setminus N_x$. Measure three numbers.

| Quantity | How to measure it |
|---|---|
| $a_x$ | Count distinct rows of neighbors of $x$ before deletion. |
| $b_x$ | Count their distinct restrictions to $H_x$. |
| $k_x$ | Subtract the binary rank after deletion from the original binary rank, keeping **all** rows for both ranks. |

**Theorem 14.1.** For finite tables the exact test is

$$\boxed{\quad \sum_{x\ \mathrm{active}}(2^{k_x}b_x-a_x)=0.\quad}$$

Each summand is nonnegative. It bounds from above the number of distinct neighbor rows $Y$ lacking an available disagreement response to $x,y$. If $k_x=1$ that bound is exact.

**Proof of sufficiency.** Restricting the binary row span to $H_x$ has kernel of dimension $k_x$. The row $X$ lies in that kernel and is nonzero. Each occupied restriction has room for precisely $2^{k_x}$ different vectors of the span, only some of which may occur as neighbor rows. This gives the inequality. In each fiber addition of $X$ pairs vectors with no fixed points. A missing partner uses one vacant place and two different missing partners use different places. When $k_x=1$, every occupied fiber has size one or two, proving exactness. If the total deficit vanishes, all those partners occur among actual rows. The three probes in [13 §1](REPORT-13.md) certify joint dependence. No hypothesis of closure or recovery entered this direction.

The converse follows from the finite recovery theorem of 12 and the next argument. In particular equality implies $k_x=1$ at every active anchor, even though this is absent from the scalar test.

## 2 · The arbitrary-world theorem

Test the following two alternatives separately at each anchor. A row means an actual profile, with repeated names for the same profile counted once.

**First alternative**

* **Rank.** Every finite linear combination of rows vanishing on $H_x$ is constant on $N_x$. At an active anchor the restriction kernel is then exactly one-dimensional. This formulation works at infinite rank.
* **Redundancy.** Removing any one distinct neighbor row leaves the set of restricted neighbor rows unchanged. Equivalently, no neighbor can be individually identified by all the silent probes.

**Second alternative**

Order the occurring nonempty neighborhoods by inclusion. A lower bound must itself occur and be nonempty.

* **Order.** For every neighbor $y$, the neighborhoods $N_x,N_y$ have a greatest common lower bound.
* **Triangles.** For every triangle $x,y,t$ of mutual hits, some common lower bound of $N_x,N_y$ contains $t$. Different triangles may use different lower bounds.

**Theorem 14.2.** Global joint closure holds iff at each anchor either the first two tests pass together or the second two pass together. On each component containing an edge the successful alternative is unique and constant. The first gives recovery. The second loses it. The disjunction introduces no prior assignment of component types.

**First alternative, sufficiency.** Take $y$ hitting $x$. Redundancy provides a different row $Z$ agreeing with $Y$ on $H_x$. (A row agreeing there necessarily hits $x$, since $x\in H_x$.) The vector $Y+Z$ vanishes there. Rank forces it to be constant across $N_x$ and the constant must be one since $Y\ne Z$. Thus $Z=X+Y$ on the entire domain. Conversely these partners give redundancy immediately.

**Why the rank test is necessary for recovery.** Use the previously proved dichotomy of 12. In a recovering component every positive pair has an available disagreement row. Any two neighbors $a,b$ of $x$ are adjacent or have a two-step path *inside* $N_x$. Indeed if they miss, the representative of $X+A$ hits $x,a,b$. For adjacent neighbors $a,b$, a representative $c$ of $A+B$ lies in $H_x$. Reciprocity gives $v(c)=v(a)+v(b)$ for every finite binary combination $v$ of rows. If $v$ vanishes on $H_x$, its values agree on the endpoints of each edge inside $N_x$. The two-step path makes them constant there. This is valid for arbitrarily large domains. It proves necessity in 14.1 as well, since fibers of size two with redundancy are full.

The rank and redundancy tests are independent. The two-item edge has rank loss one and no redundancy. On four mutually positive items, each neighbor collapses to the same restricted row at its anchor, while the rank drops from four to one.

**Second alternative.** The greatest lower bound contains each individual triangular witness by maximality in the strong sense of being greatest. Its neighborhood is therefore exactly $N_x\cap N_y$. This row is joint. Its own probe realizes $00$, the parent probes realize $01,10$, and a neighbor realizes $11$. Conversely in the simultaneous-hit component of 12 the joint neighborhood itself serves both tests. These implications and the earlier incompatibility theorem establish 14.2. [Criterion.criterion](realize/closure/Criterion.lean) checks both directions without finiteness.

### Each order test has independent content

In both examples items are nonempty sets and a comparison hits precisely for disjoint sets. Every singleton occurs, so neighborhood inclusion is exactly **reverse** set inclusion, witnessed on singletons. All items use only finitely many elements of an infinite reserve. Thus a fresh singleton exists for any two items.

1. **Greatest bounds without triangle refinement.** Use all nonempty finite subsets of a countably infinite set subject to the condition that containing both $a,b$ requires containing $c$, with $a,b,c$ distinct. The smallest allowed superset of two items is their union with $c$ added when necessary. It supplies a greatest lower bound. For the triangle of singletons $a,b,c$, every lower bound for the first two misses the third.
2. **Even directed bounds and arbitrary finite challenges without a greatest bound.** Use disjoint alphabets $\{a,b\}$, an infinite auxiliary set and the infinite reserve. An item containing both $a,b$ must contain cofinitely many auxiliary elements. Every other item must contain only finitely many. The reserve part is always finite. Intersections of any two allowed supersets of a fixed pair are still allowed supersets, so the nonempty lower bounds are directed upwards. For disjoint parents their union is allowed except when both letters are collected with only finitely many auxiliary elements. In that case extend the union by a cofinite auxiliary set avoiding every probe in any *finite* list disjoint from the union. This works since every such probe has only finitely many auxiliary elements. Probes already meeting the union continue to meet it. Thus every finite list can be answered exactly as simultaneous hits, including the triangle test. For the two singletons $a,b$ there is no smallest allowed superset. One can always remove another auxiliary element.

For the two marked singletons neither model has an item representing simultaneous hits, since singleton probes demand exactly the forbidden set $\{a,b\}$. Nor can an item represent disagreement, since that would require missing all reserve singletons. Hence neither is closed by 12. The second failure persists after requiring the finite witnesses to improve together in a directed order.

## 3 · All pair comparisons can agree while existence changes

Take the 28 two-element subsets of eight letters $0,\ldots,7$. Distinct items hit when they meet. Reverse exactly the comparisons crossing the division

$$\{01,23,45,67\}\ \big|\ \text{all other items}.$$

This is the triangular graph $T(8)$ and a switching construction of a Chang graph. The example uses only the explicit tables. [Exact construction](realize/closure/audit.py) · [Original native test](realize/closure/Original.obl) · [Switched native test](realize/closure/Switched.obl).

| Measurement | Original | Switched |
|---|---:|---:|
| Positive pairs | 168 | 168 |
| Neighbors per item | 12 | 12 |
| Common neighbors per positive pair | 6 | 6 |
| Common neighbors per distinct silent pair | 4 | 4 |
| Binary rank | 6 | 8 |
| Rank lost at each anchor | 1 | 1 |
| Distinct restricted neighbor rows per anchor | 6 | 12 |
| Total deficit | 0 | 336 |
| Positive pairs with any joint answer | 168 | 0 |

By [11 §4](REPORT-11.md) every comparison between pairs agrees exactly across the two tables. Even all these rectangles together with the local degree and common-neighbor statistics and the lost dimension fail to settle representability. For each edge the four cells $00,01,10,11$ have sizes $10,6,6,6$. A determined row of weight 12 must take two of the three six-item cells. Two choices are projections. The last is disagreement. Thus the 336 missing oriented answers in the second table defeat every possible joint question.

For a direct witness, $02,04,24$ remain a positive triangle. On probes $13,01$ the switched readings at $02,04$ are both $00$, yet $24$ gives zero then one. The original $24$ was their disagreement on every probe.

## 4 · Which switches preserve recovery?

Here is a complete answer, including infinite tables. Suppose $D$ already has a disagreement row for every positive pair. Write $E(x,y)=D(x,y)+f(x)+f(y)$, with sums of bits. Assume both tables have a positive witness. A switch can be oriented by $g=f$ or $g=1+f$.

**Theorem 14.3.** The switched table has a disagreement row for each positive pair if and only if some orientation satisfies both tests.

1. Every old row identity $Z=X+Y$ obeys $g(z)=g(x)+g(y)$.
2. The old rows of items with $g(x)=0$ are invariant under translation by the function $g$. In other words each such $x$ has some $w$ with $g(w)=0$ and $W=X+g$.

In test 1 one may equivalently require $g$ to lie in the old finite binary row span **in conjunction with test 2**. The span is sufficient for test 1 and is necessary for success of the two tests together. There is at most one successful orientation, since on any old positive triple flipping all three bits changes the parity.

**Proof.** If the new table recovers, take any new disagreement triple $u,v,w$. Expanding its equation gives $g=U+V+W$ equal to $f$ up to a constant. Reciprocity gives test 1. Expanding any old disagreement triple now expresses $g$ as the sum of its three **new** rows. Hence $g$ respects new triples too. Consequently on a new triple the old rows satisfy $Z=X+Y+g$.

For $g(x)=0$ choose any $y$ with $g(y)=1$, unless $g$ vanishes identically and translation is trivial. If $x,y$ hit in the old table, use the old row $Z=X+Y$. Then $g(z)=1$ and $y,z$ hit in both tables. Their new answer has old row $Y+Z+g=X+g$ and label zero. If $x,y$ miss in the old table they hit in the new one. Their new answer has old row $Z=X+Y+g$ and label one. Now $y,z$ hit in the old table, supplying $Y+Z=X+g$ with label zero.

Conversely take a new positive pair $x,y$. If its labels agree, it was positive before. The old sum has label zero so translate it. For different labels order them $0,1$. Translate the label-zero item first. It now hits the label-one item in the old table, so take their old sum. In both cases the old result row is $X+Y+g$ with the required label $g(x)+g(y)$, hence supplies the new disagreement answer. [Switch.criterion](realize/closure/Switch.lean) checks the argument.

Thus if neither the label nor its complement lies in the old row span, even **one** new disagreement triple is impossible. The 28-item switch has this property. The stronger conclusion excluding every joint candidate there additionally uses the cell counts from §3.

## 5 · The quantifier barrier is sharp, even on finite tables

Fix ordinary first-order logic with equality and the **single** binary relation “hits”. There is no supplied order, counting operator, second-order quantification, term constructor or distinguished element. All statements here are relative to witnessed F2 tables. These limitations matter for interpreting the rank calculation in §1.

Two extreme strategies already fail.

* Every witnessed table contains an induced positive edge on two items, which lacks a joint answer. Thus no nonempty class hereditary under induced witnessed subtables can guarantee closure.
* Every table has an induced extension defeating **every** candidate on **every** positive pair. Adjoin for each old name a fresh probe hitting only that name among old items, and one missing all old items. Repeat countably many times and take the union, as in [13 §5](REPORT-13.md) but without any intervening completion. The construction works for arbitrary starting cardinality. Each pair and candidate occurs together at some stage, then loses joint determination unless the candidate was a parent, already excluded by essentiality. For finite inputs even one enlargement suffices to break closure, since each new leaf edge has no common neighbor. Thus no nonempty upward-closed class guarantees closure either. Purely universal or purely existential sufficient axioms alone would be vacuous.

**Theorem 14.4.** Closure is expressible with the prefix $\forall^*\exists^*\forall^*$. No Boolean combination of first-order sentences with at most two quantifier blocks defines it, even on finite witnessed tables.

**Upper bound.** For every pair $x,y$ ask for a candidate $z$ and two pairs of probes witnessing the two essentialities. Require for every further pair of probes that agreement at $x,y$ implies agreement at $z$. Guard the whole matrix by $D(x,y)=1$. This gives the asserted prefix directly.

**Lower bound.** Fix any total quantified-variable budget $m\ge3$ per sentence. Construct two finite tables $A,B$ that agree on every $\forall^*\exists^*$ sentence of that budget. Negation includes the other prefix and Boolean combinations preserve agreement.

1. Let $F$ be a finite recovering completion of the disjoint union of one copy of each graph on at most $m$ vertices. [13 §2](REPORT-13.md) supplies it and preserves all those induced patterns. Take $A$ to be $m+1$ disjoint copies of $F$. It is closed since a disagreement row for a hit within one copy extends by zeros on all the others.
2. Let $R$ be a finite graph in which every adjacency pattern on at most $m$ specified vertices is realized by a fresh vertex. Such graphs exist by counting. Among all labeled $n$-vertex graphs the fraction violating any one prescription on $k$ vertices is $(1-2^{-k})^{n-k}$, since each outside vertex has a disjoint block of $k$ incidence bits. The fraction violating at least one prescription is at most

   $$\sum_{k=0}^{m}\binom nk 2^k(1-2^{-k})^{n-k},$$

   which tends to zero for fixed $m$. This count assigns no occurrence law to the comparison universe.
3. Put $B=A\sqcup R$. On any edge of $R$ a proposed third item there is defeated by two fresh probes agreeing at the parents and differing at the candidate. A proposed item from $A$ also fails. Its row on $R$ is zero, and on $A$ it either varies within parent cell $00$ or is constantly zero. Thus $B$ fails closure.
4. If the sentence holds on $A$, take a universal tuple in $B$. Copy its $R$ part into one copy of $F$ untouched by the tuple, preserving all induced incidences and equalities. Obtain existential witnesses in $A$. Transfer the witnesses from that copy back into $R$ one fresh vertex at a time by the extension property. Repeated names use the same image. Keep all other witnesses fixed. All cross comparisons between separate components are zero, so the quantifier-free matrix is preserved.
5. Conversely, given a universal tuple in $A$, obtain witnesses in $B$. Place the witnesses from $R$ into a copy of $F$ avoiding the entire tuple and all other witnesses. There is room because at most $m$ names are used. This proves the reverse implication.

The result also rules out a characterization by **any family** of $\forall^*\exists^*$ sentences on arbitrary tables. Build a countable graph meeting every finite adjacency prescription by adjoining its witnesses at successive stages. Each finite tuple has a finite recovering completion of its induced table, adjoining a positive pair first if necessary. Any witnesses obtained in that completion embed back over the given tuple. So the countable graph satisfies every two-block universal-then-existential sentence valid on finite closed tables. Yet it fails closure by the argument for $R$.

These are limits on expressing the test in an unexpanded relational language. The arithmetic test in 14.1 and the order and rank tests in 14.2 provide different resources. The barrier explains why a local supply of arbitrarily many finite witnesses cannot replace the uniform requirement on a representative.

## 6 · Scope and reproducibility

Run `bash realize/closure/verify.sh` from this research directory with the same B and Lean as [the parent verification notes](CHECKS.md). [Replay script](realize/closure/verify.sh) · [Output](realize/closure/replay.log). Exit 0. The two Lean files import the freshly replayed [Joint.lean](primitive/Joint.lean). Sixteen new dependencies were printed with at most propext, Classical.choice and Quot.sound, with no added axioms or proof placeholders. The scalar finite count, order countermodels, span reformulation, quantifier barrier and numerical graph analysis are written proofs or exact calculations.

The independent audit checks 33,861 witnessed tables through six named items, including repeated rows, and 12,644 cuts up to complement on their closed members. It compares all 142,884 unordered-pair rectangles across the two 28-item tables. The two native files test the same fixed edge against every nonparent candidate and both single-input failures for the distinguished triangle. All 56 judgments passed, and each reversed alone failed at exactly its own index. Native replay uses the repository replacement core documented in the parent notes.

All results here concern an available row on a fixed comparison domain. No choice of a particular name, persistence under extension, permission to act, firing law, or cost follows from them. In particular [F22](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F22/text.md) requires a separate argument about continuations and law.
