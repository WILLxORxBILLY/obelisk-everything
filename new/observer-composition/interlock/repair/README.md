# How much can a later encounter repair?

[First-activation service](../../encounter/First.md) · [Checker](check.py) · [Counts](checks.log)

Allow an actual first hit from the launch menu, then at most one more raw turn, even one that the service would deny. An exact return to launch clears the opening. In every other case require recovery of the directed first hit. This test gives the decoder the full ordered grades in known initial coordinates. It allows arbitrarily much terminal computation. No observer certifies the previous step.

## A sharp one-hit tolerance theorem

Let G be the initial positive comparison graph of any linearly independent grades for a binary alternating form. For a nonempty interaction graph, **the largest menu of directed first hits admitting recovery after one more raw turn has size exactly the clique number of G**. Every noninitial result has at most two possible first hits. Two occur precisely for the following pairs of distinct opening arrows.

1. The arrows have distinct recipients, neither of them an actor of the other arrow.
2. The arrows have the same recipient, and the two actors compare silently with each other.

Both orders then consist of positive commuting writes. This is a complete, coordinate-independent list.

**Proof.** Expand every final grade in the independent launch grades. One write into j by i produces the two-term sum with support i,j at position j. A miss leaves that evidence unchanged. A second hit into j either undoes the first or leaves a three-term sum at j. In the latter case the two actors have not moved. If they both hit j initially then they must miss each other for the second hit to succeed, and both orders work. If just one initially hits j, it identifies the first actor.

Two distinct recipients leave two changed positions. If the second actor is the first recipient, its write produces a three-term sum at the second position, or a single different grade there if the first actor is the second recipient. The first position is identified by its two-term sum. Otherwise each position is a two-term sum specifying its own actor. If one of the actors is the other recipient, its write came first. If neither is, both orders work. This proves the list and the multiplicity bound.

In any recoverable menu all actors are distinct, since two arrows from one actor commute. If all recipients are distinct, every pair must form a directed chain or a two-cycle. Any one arrow can meet at most one predecessor and one successor, so there are at most three arrows. Three require a directed triangle. If two arrows share a recipient j, all actors into j form a clique together with j. Any arrow ending elsewhere must start at j, since its recipient cannot equal both of those actors. At most one such extra arrow is possible. These bounds give at most the clique number. To attain it, take a maximum clique, direct every other vertex in it into j and add one outgoing arrow from j into that clique. The explicit ambiguity list excludes every pair of these arrows.

This capacity allows an arbitrary labelled choice of menu. E has capacity two and U four. At anonymous launch **no nonempty equivariant menu can guarantee even unordered opening-pair recovery** after one additional potentially unauthorized hit in either installation. E and the ordinary U orbit each contain two arrows from the same actor. The special U orbit contains disjoint arrows 07 and 16. The [orbit calculation](check.py) verifies transitivity within each type. Every nonempty union therefore contains a commuting pair with distinct underlying pairs. The two orders have identical ordered terminals. In each ordering the first hit is lawful. If the second is denied, it consumes the single allowed fault. If both are lawful, the underlying service already loses order. A redesign that promises to tolerate just one unauthorized hit cannot rely on either grant outcome to resolve the collision.

## The price of the missing record

A supplemental bit chosen with knowledge of the actual two hits suffices, by ordering the at most two first-hit explanations of the endpoint. One bit is necessary at the exhibited collisions. The choice of this record requires access to the history. Computing it from the endpoint alone is impossible.

Suppose a named encoder must finish its supplemental record from the first hit alone, before the second proposal is known. Include every positive opening in the menu. Equal symbols must form recoverable menus, and any partition into such menus provides a decoder. E needs exactly **12** symbols. There are 24 openings, the bound per symbol is two, and the 12 reversal pairs attain it.

U needs exactly **11**. Size four menus require three incoming arrows at a common vertex from a triangle. Each such menu contains a special arrow with four common neighbours. Indeed U is the join of two disjoint two-edge matchings on vertex sets 0347 and 1256. A four-clique uses an edge from each matching, and the incoming star contains the matching edge at its centre. There are just eight directed matching edges. Ten symbols would require ten disjoint size-four menus, which is impossible. An attaining partition in the printed U coordinates is

~~~text
01 10 70 60     02 20 72 52     75 25 50 05
16 76 61 06     07 17 67 71     31 63 13 43
64 41 34 14     23 53 36        24 46 54
42 32 27        45 57 35
~~~

These are conditional information costs. An anonymous invariant scalar of the first hit cannot do this at any width, since it is constant on each orbit. No capacity result supplies a route, recorder, installation or proof of occurrence.

## Exhausting the reversible first-activation service

A second experiment starts at an unknown lawful cut of the 73-pair rule with the original fixed chart for each bank. Compare zero faults with one unapproved **positive** hit immediately after such a cut. Require a decoder either to certify that no fault happened, to report ambiguity, or to identify a unique directed inverse that restores the precise pre-fault grades. It must never claim recovery on an ambiguous input. Counts are incidences of a legal cut and a forbidden edge, without probability weights.

| Access | Launch | Unique repair | Detected, ambiguous inverse | Indistinguishable from clean |
|---|---|---:|---:|---:|
| Ordered grades | E | 13,608 | 960 | 0 |
| Ordered grades | U | 67,912 | 9,872 | 384 |
| Ordered comparisons | E | 11,112 | 3,168 | 288 |
| Ordered comparisons | U | 47,808 | 27,600 | 2,760 |
| Anonymous comparisons | E | 960 | 11,712 | 1,896 |
| Anonymous comparisons | U | 6,016 | 61,168 | 10,984 |

Ordered access supplies the bank and its fixed launch chart. Anonymous access must work jointly across both unknown banks and all permutations. It uses only the current comparison graph and must pick the actual inverse equivariantly. The E/U rows then report the true bank for analysis only.

**Exact classifier.** For a terminal observation collect the possible last faulty arrows and the no-fault symbol from its preimage. In anonymous mode transport every arrow through every comparison isomorphism onto the observed vertices, including the graph's own automorphisms. A mixture with the no-fault symbol prevents certain detection. A pure fault class admits an exact repair iff all candidate arrows agree. One common arrow works by involution. Different arrows require different grade restorations, since each writes its own nonzero actor into one recipient and the current grades are independent. Even a common sequence of later graph-controlled turns cannot repair this discrepancy. In common terminal basis coordinates each required correction is a distinct elementary matrix, while any common graph-only continuation induces the same coefficient matrix across the indistinguishable alternatives. The bound concerns guaranteed restoration, independent of further storage available to a decoder after the cut.

The checker traverses all 553 E and 2,793 U ordered legal cuts and all 92,736 unapproved positive hit incidences. It checks exact graph isomorphism after walk-count bucketing. The transported-arrow search may stop once two distinct fault labels have been found, since further labels cannot restore uniqueness. Clean membership is still checked. Run from this directory with `python3 -B check.py | cmp - checks.log`.

**Two short reversals.** In either bank take lawful 01 then forbidden 02, or lawful 02 then forbidden 01. Ordered grades agree, the necessary inverses differ, and both histories have the same number of hits. In U, lawful 34 01 followed by forbidden 34 gives exactly the same ordered grades as lawful 01. Even the recipient path corrections agree, because the independent 34 pair cancels. Here the error changes whether the first resident pair was served with no terminal evidence of the breach. Both examples refute automatic recovery. The second also refutes automatic detection.
