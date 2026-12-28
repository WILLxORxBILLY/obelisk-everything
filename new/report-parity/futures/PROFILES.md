# What information about the products survives in the future classes?

Fix any view $v$ of the thirty readings, with outputs in any set. Use all thirty signed turns with silent inputs fixed. For every minimum table the **same** partition describes equality of future rows.

| Current view | Number of future classes | Which readings have equal futures |
|---|---:|---|
| Constant | 1 | All |
| Nonconstant, agrees on both signs at every gap | 15 | Same unsigned gap |
| Separates the two readings at even one gap | 30 | Identical reading |

Only the partition is independent of the multiplication table. The values in corresponding columns can change. This result holds for arbitrary table bits even without the order constraint.

## Two turns suffice

[Depth.trichotomy](Depth.lean) proves the table. [Depth.two_iff](Depth.lean) proves that agreement through depth two already implies agreement forever, with the empty continuation included. This is about a family of possible comparisons. The [single-run sign experiment](native/FUTURES.md) has a different cost.

Here is the proof. Suppose two different readings agree through depth two.

1. **They lie over the same gap.** They are opposite. Every turn commutes with changing the input sign. Any desired signed target is reachable in two steps through a common neighbour. Hence the view agrees on opposite signs everywhere.
2. **They lie over different gaps.** For any desired target gap $z$, there is an actor label moving one candidate and fixing the other, whose moved output either lies over $z$ or meets $z$. Use both signs of this actor. They give opposite outputs on the moving side and the same output on the fixed side. Agreement on the two experiments makes the opposite outputs agree in view, even after one further common turn. One such turn suffices to reach $z$. Thus here too the view ignores sign.
3. In the second case use the remaining unsigned gap tests. If two gaps $g,h$ agree now and after each single turn, their current views agree with every gap obtainable by moving one while fixing the other. Call this set together with $g,h$ their cluster. For any $z$, one common turn takes $g,h$ to a pair whose cluster contains $z$ and intersects the first cluster. Applying the depth-two agreement makes $z$ agree with $g$. Hence the entire view is constant.

The two geometric existence assertions in steps 2 and 3 are [Reach.separate_near and Reach.bridge](Reach.lean), checked by the Lean kernel on all triples of nonzero masks. The converse follows by projecting the turns to F18. If the view distinguishes both signs at **every** gap, depth one suffices by the two opposite actor tests. Depth two is sharp in general. For the singleton observation of $+IZ$, the two signs of $ZI$ agree now and after every single turn. They differ by depth two.

## Stronger readings of preservation

**Same test, unchanged.** Suppose each particular distinguishing continuation must still distinguish after every common prefix. [Single](Single.lean) proves this holds exactly when the current observation alone already determines the entire future class. Apply the requirement to the empty test after a word and then its inverse. Conversely if the present view determines the class, a collision after a prefix and a test could be undone and the old test repeated. The only possible view partitions are the three in the table, now required of the current view itself. This criterion also selects no multiplication table.

**A single renaming of the action alphabet.** Allow one permutation $F$ of states, a separate permutation $H$ of actors, and a common relabeling $\rho$ of outputs. Compare the actual rows with their arguments, requiring

$$Q_{F(x)}(H(a_1)\cdots H(a_n))=\rho(Q_x(a_1\cdots a_n)).$$

If the target rows distinguish all states, testing the words $aw$ from $x$ and $w$ from $R_a x$ gives $F R_a x=R_{H(a)}F x$. [Conjugacy](Conjugacy.lean) proves a rigidity result even between two different order-separating tables. The actor bijection $H$ must respect all products. The state map $F$ is $H$ or one global sign flip after $H$.

Fixed points first recover incidence between a state and an actor. Computing its change after an active turn recovers incidence between actors. Hence $F$ and $H$ agree on gaps. If just one endpoint of an active pair changed its sign relative to the other map, the two distinct orders would have equal images under $F$. This is impossible. Connectedness therefore makes the sign difference global. For the converse one also needs the stated matching of the current output. A particular view can break a symmetry of the table.

On the unsigned side, permutations of gap labels preserving activity are site permutations. The six maximal cliques of size five in the edge graph are the stars. Indeed three mutually meeting edges without a common endpoint form a triangle and admit no fourth. Each edge lies in its two endpoint stars. This last identification is by hand. Consequently an edge-transitive family of **uniformly renamed row matches** with a separating view forces the [oriented product theorem](../makers/SYMMETRY.md). Ordinary preservation never promised such matches.

**Forgetting the names or replacing a letter by a word.** The [second counterexample](ANONYMOUS.md) has cyclic return on all triangles, order four for every actor, and zero successful transports. All site permutations match anonymous continuation trees. Even a transitive family of common substitutions by longer words exists. Its six-valued view identifies the state after one adaptive turn. Six output symbols are minimal for two observations since $5^2<30$. These properties still leave two distinct gap orbits for product symmetries.

**Testing the existing crossing.** For one actor $a$, compare the two orders of rewriting from [F19](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F19/text.md) on the readings. The labels on the two sides agree automatically. [Cross.criterion](Cross.lean) shows that their futures agree for every start and partner exactly when the view ignores both signs everywhere or this actor carries the products. Any failure produces opposite readings of one gap. A view sensitive to sign somewhere separates them by the trichotomy. The signed comparison is a test of a proposed lift. F19 itself is stated on the unsigned profiles.
