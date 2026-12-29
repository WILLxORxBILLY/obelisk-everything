# The table can be certified by one expression that only fires positively

Consider a finite list of roles, filled by expressions. Suppose its positive comparisons connect all positions and there is at least one positive pair.

**For each such labelled table there is a single fixed binary expression makeable exactly on that table.** Every leaf is an original position. Every internal node has to be made by a positive pair. The syntax is fixed before trying it. The expression has no turn that must proceed through silence, no negative gate, no extra probes and no intermediate record of Boolean answers.

[Positive.recognize](Positive.lean) proves the statement about trees. [Record.recognize](Record.lean) proves it for the actual `Makeable` predicate in the [Dec 29 framework](FIRING.md), even after any finite series of other acts. A different placement of the same inputs is tested in the same order of roles throughout a tree. A repeated leaf uses the same thing again.

## How a positive construction certifies a missing edge

Write $[p,q]$ for a positive product. A positive comparison needs just that one node. If $i,j$ miss each other, find a reached $d$ meeting both, using [the common-neighbour lemma](Collision.lean). Require these two constructions to exist:

$$[d,i]\qquad [[d,j],i].$$

Together they say that $B(d,i)$, $B(d,j)$ and $B(d+j,i)$ are all one. The last and first differ by $B(j,i)$, so $B(j,i)$ is zero. This proof uses no response from a silent pair. The same tree for $d$ is used in both places. A different input could give it a different value. The three positive replies still force the missing edge (`entry`).

To combine tests, keep an old tree $p$ inside a larger expression. Whenever its value meets a reached $v$, the tree $[p,[p,v]]$ has value $v$ and requires the original $p$ to be made. Walk along a positive path to any desired reached value (`route`). Route two tests to opposite ends of a witnessed edge and join them. The result succeeds on the intended table, and wherever it succeeds both tests have succeeded (`both`). Repeat for the finite list of entries. The [internal comparison theorem](LOCAL.md) gives the converse for every other realization of that same table. This also works across forms by putting them in separate summands.

### Why it is a statement about possible acts

A record here contains the operands of every construction it lists and those operands are positive. Every list of starts satisfies this condition and `Record.later` proves it persists. A listed tree therefore has all its required positive comparisons. Conversely, the four premises of [OnlyThoseTwo.nothing_withheld](OnlyThoseTwo.lean) imply inductively that every tree with all these comparisons can be made. This proves `exact_tree`. In particular a previously made node can be used again without making a second copy of that node. The syntax of the final tree in this proof is fixed even on the unsuccessful inputs. This strengthens the availability argument for [turn words](FIRING.md), where the tree may depend on skipped letters.

## What the result buys

* For any question determined by the table, make a family of such trees for the yes tables and a family for the no tables. On any connected input with an edge, some tree for the correct side is makeable and every tree for the wrong side is impossible. The two sides can both have **positive** evidence. No inference from a timeout is necessary. For an invariant question the families can be closed under all permutations.
* Apply this to [the intrinsic bit](RELATIONS.md) on connected global relations in a fixed geometry. [Five positions](native/FIRE.md) need just two shapes up to permutation. Apply it also to the whole finite start. The table determines whether an extra class exists and which subsets are relations, by computing the finite positive closure and the radical. Those questions on the entire connected start require no relation promise.
* On disconnected inputs a successful tree uses positions in just one component. Induct up the tree. Operands from different components always compare silently by bilinearity. No single successful tree can certify the whole disconnected table against arbitrary alternatives when there are multiple components. One can add a cross edge in a new formal table without affecting its used positions. Even with access to *all* the separate trees the [two-triangle example](native/RELATION.md) remains indistinguishable because the tables coincide.

The answer lives in **which constructions can be made**. A term with marked places is a way to exhibit the fact mathematically. Its success need not be recognizable from the resulting value alone. In particular `route` can send many different certificates to the very same value. No participant is given a list of templates, a name for either answer, a private reader of ancestry, a choice of next contact or a promise that a particular allowed tree eventually appears. The [port obstruction](PORT.md) still applies to its own interface.

[Source assumptions](FIRING.md) · [Proofs and replay](INDEX.md)
