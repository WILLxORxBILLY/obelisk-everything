# An incoming actor, a relative rank and one return

[Local permutation theorem](Ports.lean) · [Lean log](lean.log) · [Exact autonomous replay](check.py) · [Counts and moments](check.log)

In the [reversible packet extension](../../execution/README.md#which-parts-come-from-obelisk), one can force the weights **without minimizing resources** and with no prescribed frequencies. There is a sharp distinction between how many bits of the accumulated displacement suffice for some implementation and how many force the result under every valid local implementation. The following test retains a previous command name in addition to those bits. It costs more memory than the [eight-bit optimum](../../execution/README.md#how-one-target-forces-512-different-answers).

## The relative rank

Take the [single-turn XOR implementation](../../sweep/rank/README.md#normal-form-when-all-completions-communicate) with record $i$, physical rank $u\in A=\mathbb F_2^9$ and a connected action on all $294\cdot512$ extended states. Every named actor is a flat-to-curve swap with a fixed XOR displacement on crossing and zero displacement elsewhere. Count every command including silent ones. Fix a quotient $\pi:A\to A/H$ retaining $d$ independent linear bits. Write $b=2^d$ and $h=|H|=512/b$.

A controller sees $i$, a relative rank $z\in A/H$, and one port $a$ named by an actor. In the implementation with only the incoming name as extra memory the controller runs this update.

1. At node $(i,z)$ apply a local permutation to the incoming name $a$, obtaining the next actor $a'$.
2. Execute $a'$, retain that name, and add to $z$ the projection of the successful displacement (zero for silence).

Thus $z$ accumulates changes from an arbitrary starting value. It never queries $u$. The input bank is the visible record and controller memory. As in [D7](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/text.md), a finite table with fixed naming can be implemented by XOR of disjoint row tests built using products and complements. A manual interruption acts only on the physical state, leaving both memories fixed. Every such resume state is permitted.

## No repetition before every other actor gets a turn

There is a weaker sufficient task with **no named target**. Keep only the relative-rank update. Allow arbitrary additional finite controller memory and a deterministic choice from the visible record, relative rank and that memory. Require, on each autonomous trajectory, that an actor used at a node $(i,z)$ cannot be used again in the **next $m-1$ visits to that node**, where $m$ is the number of actor names. Intervening visits elsewhere do not advance this local count. This is a local exclusion rule on a finite window. It uses no horizon on global visits, and it does not refer to any completed trajectory's histogram.

**Theorem.** With full relative rank this rule forces the raw weights on every recurrent orbit, hence in the limit from every start even without invertibility. The single-cycle port constructions below satisfy it from the first tick, including after arbitrary restarts. Their menu includes all idle commands. No minimum memory or prescribed tour length is required.

**Proof.** On a repeating orbit each node visited infinitely often shows all $m$ labels in every window of $m$ local visits. Sliding the window by one forces the replacement to equal the removed label. All actors therefore have the same count $c_x$ at node $x$ per return, taking $c_x=0$ on absent nodes. Each actor $a$ induces a bijection $T_a$ on nodes. Counting arrivals gives
$$
m c_x=\sum_a c_{T_a^{-1}x}.
$$
At a node maximizing $c_x$ every summand is maximal. Connectivity propagates this equality to every node. When $d=9$, actual and tracked ranks differ by one constant. Each raw signed word thus has $m c_x$ visits, while each flat has $512 m c_x$. With fewer tracked bits the same argument forces equal record weights, and the counterexamples below show exactly why signs can fail.

### One visit less already fails

Assume $m\ge2$ and choose two different aligned flats with one common idle actor $p$. This is possible on the ring. Use full relative ranks. Choose one node $x$ on the first flat and one $y$ on the second. Take an Euler circuit of the projected actor graph defined below and repeat it $m$ times. At each node its local word of length $m^2$ is a permutation of the names repeated $m$ times. Preserve all other nodes. Modify only the placements of $p$ at $x,y$.

* At $x$ remove a single $p$. Every gap between consecutive uses of a given actor, measured as the cyclic difference of local indices, remains at least $m-1$.
* At $y$ retain the cyclic subsequence of non-$p$ actors and insert $m+1$ copies of $p$ instead of $m$. Use gaps $m-1$ except for two gaps $m$. Their sum is $m^2+1$. The non-$p$ names are still spaced at least $m-1$ positions apart, since removing $p$ from the original permutation gave a permutation of $m-1$ names. All these insertions are legal because $p$ fixes $y$.

Construct a second closed walk with $x,y$ exchanged in this recipe. Between both walks each node and each outgoing actor there occur together exactly $2m$ times. At each node label occurrences with the same outgoing name by $1,\ldots,2m$ across both walks. Use the outgoing name and its occurrence index as additional controller memory, advancing to the next labeled state on the specified walk. This defines a permutation on the full product. It reads no true rank, and the physical lift remains reversible. Thus the weaker spacing rule holds from every start. Every command occurs at every node in each walk. The successful command histories have not changed.

Each signed word receives $m^2$ visits. The two exceptional flats have $512 m^2\pm1$, interchanged on the second walk. Their alignment makes the difference invisible to $d_{\mathrm{depth}},U,r^2$ and the full sign law. [Local edit check](gap.py) · [Exact counts](gap.log). The script checks the cyclic spacings and allocation, leaving the large global permutation to the construction proof.

## A smaller implementation by local permutations

Restrict the additional memory to the incoming port again. Require just **one specified controller address** $(i_*,z_*,a_*)$ to be eventually reached from every start, with no condition on the physical rank there. This is stronger than reaching a physical record, since the retained memory matters. It is a separate operational requirement. It does not follow from [F20](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F20/text.md) or from the ability to ask every future query under [F21](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F21/text.md).

## Exact thresholds for the local permutations

For $m$ actor names the projected dynamics on $(i,z,a)$ is a permutation. Undo the last actor using its name, then apply the inverse local permutation. The same proof works with the physical rank included. In this architecture the local permutation property is necessary for reversibility because two equal chosen outputs at one node would merge their two incoming states. Hitting one address from every start makes the projected permutation one cycle. Conversely such local choices exist. Give each node one outgoing edge per actor to the corresponding projected successor. This connected directed graph has matching in- and out-degrees $m$. An Euler circuit pairs each incoming name with its next outgoing name at that node, exactly once each.

Consequently every node sees each actor once per projected return. The physical displacement around that return is zero, since each actor moves both its endpoints $b$ times and adds the same displacement in either direction. This yields the following conclusions.

* **All policies force the exact raw weights iff $d=9$.** With the full relative rank, $u\oplus z$ is constant between manual interventions. Every physical rank at each record thus has exactly $m$ visits, from any seed. After erasure, each flat has $512m$ visits and each signed word has $m$. [Lean](Ports.lean) checks the general reversible step, common-target implication and resulting ratio. The constant offset is just a relabeling of the requested signed atom.
* **For the 572-actor ring, some exact policy exists at each $d=7,8,9$, and none below seven.** Each flat and each curved profile receives $mb$ visits. Each signed word would need $mb/512=m/h$ visits, requiring $h\mid m$. Since $572=4\cdot143$, this proves the lower bound. The construction below chooses which $d$ bits to retain. No sufficiency claim about every possible seven-bit projection is required.

**Proof of failure of universal forcing when $H\ne0$.** Connectivity on actual ranks gives a projected closed walk with nonzero actual displacement in $H$. Choose a shortest one over all nodes. A repeated interior node would split off a shorter nonzero closed walk. The cycle therefore has no repeated vertices, and it never uses both directions of a single labeled edge (a two-step reversal has zero displacement). Rotate it to a curved node where some actor is silent. Such a node exists because every moving edge touches a curve, and each other profile has an incident actor.

Delete the cycle arcs and one such silent self-loop. The remaining graph is balanced and connected in the undirected sense since every deleted moving edge retains its reverse. In a remaining Euler circuit at that node insert the deleted cycle and loop, in either order. The two resulting full Euler circuits correspond to valid local controllers. They have identical active histories from the same cut, but the silent tick counts one curved rank in one run and another rank in the other. The two ranks differ by the nonzero cycle displacement. At least one controller must fail. The argument requires neither a distribution nor an optimality criterion. The next construction also provides failures that still reach **every** signed word.

## The sharp construction on the 572 actors

Use the [same eight groups](../../execution/README.md#two-actors-per-flat-are-necessary-and-sufficient) and retain the low $d$ bits of rank. For each projected flat $(f,l)$, $0\le l<b$, select the single physical rank
$$
r=l+b\big((j+[g=7]l)\bmod h\big),
$$
where $g$ is the flat's group and $j$ its zero-based position in that group. Include both physical undirected edges incident to that selected flat state. Their other endpoints are the actual curved states under the given two turns. This selects exactly one lift of each moving projected edge.

The [integer check](check.py) constructs these finite graphs and walks every vertex. At $d=7,8,9$ they are connected, include all 4,096 signed words, and have respective maximum curved degrees 20, 40, 80. For clarity, the connectivity and degree facts here are finite computer checks. The tour proof uses them as follows.

Take an Euler circuit on both orientations of the selected edges. Insert all silent commands of each projected node as loops at any of its physical visits. At each flat use the selected rank. At each projected curve distribute its loops among the $h$ physical ranks to raise their individual counts from their degrees to $m/h$. This is possible since each degree is at most $m/h$ and their sum is precisely the active degree of the projected node. Thus every projected outgoing edge is used once. The resulting local permutations achieve exact frequencies. This allocation proves **existence** for the reduced registers. It is unnecessary in the nine-bit universal theorem.

In the seven-bit construction, each projected curve has four physical ranks. In fact every integer allocation over those four with total 572 and each count at least its moving degree can be implemented by the same insertion procedure. All four checked controllers have the same moving sequence and the same total return of 21,525,504 ticks. The positive one gives each flat 73,216 visits and each sign word 143. The other three give 142 visits to 2,048 signed words and 144 to the rest. Each still reaches every word, even from arbitrary seeds by cyclic rotation and a fixed rank XOR. Each violates the raw ratio, despite the same crossing and the same $Y$-frequency at each profile. The [one-bit test](../../sweep/README.md#one-recoverable-question-forces-the-ratio) can detect the failure. On the reference run move the excluded all-plus atom of count 144 to one of count 142 and gain two yes ticks.

## Exactly which correlations can miss the defect?

Write $b_0,\ldots,b_8,a_0,a_1,a_2$ for the [twelve packet minus bits](../../intrinsic/packet/README.md#what-the-sign-readings-preserve). A character is $(-1)$ raised to the sum of any subset of these bits. Order refers to the number of distinct signs multiplied. Use counts $143+\chi$ at the signed words, with $\chi$ one of the following characters. Each includes a free high bit ($a_1$ or $a_2$), so its sum over each projected curve is zero and the allocation above applies.

| Conditioning and comparison to fair signs | Least sufficient maximum order | Character hiding up to the preceding order |
|---|---|---|
| Entire early side, also given the fair total parity $Y$ in the aggregate | 11 | All bits except $a_2$ |
| Per profile $v$ | 6 | $b_0,b_1,b_2,a_0,a_1,a_2$ |
| Per pair $(v,Y)$ | 4 | $b_0,b_1,b_2,a_2$ |

The order in each row is sufficient **when every product through that order is tested**. Compare to the corresponding conditional law in the fair cube. Assume the conditioning cells themselves already have the required masses, as in all three examples. In the first row, the only character omitted at degree 11 is total parity, given separately. In a profile, each of the three measured triples has fixed parity. Replacing a subset by its complement inside a triple changes the character only by a fixed sign. One representative per triple and three unrestricted $a$ signs suffice for every character. Knowing $Y$ too fixes the $a$ triple's parity and reduces the bound from six to four. The characters span all functions, since a singleton indicator is a product of the individual sign indicators.

Conversely each listed perturbation is orthogonal to all lower products in the indicated conditioning. On a fixed-parity triple the restricted characters agree up to sign exactly for equal or complementary subsets. This follows by flipping two bits of the triple. Hence the displayed representatives have the claimed minimum degrees. Each has mean zero even at fixed $(v,Y)$, keeping $Y$ balanced at every profile. All three controllers preserve $U=4/147$, $d_{\mathrm{depth}}=6/7$ and $r^2=16/21$. The gate implementing the hidden comparison has the same derivative. The two numerical thresholds concern different questions. Nine relative bits force uniform counts for every controller in this family. A four-sign test at fixed $(v,Y)$ already detects any deviation of the remaining conditional distribution if all such products are measured.

## Replay

Use the [prepared Lean environment](../../Verification.md#reproduce), with the Mathlib path and work directory exported. Run with Bash and assertions enabled.

~~~bash
set -eo pipefail
bash replay.sh | diff -u lean.log -
python3 -I gap.py | diff -u gap.log -
python3 -I check.py | diff -u check.log -
~~~

The logs record local results. The Python replay uses integer graph traversal and exact fractions, compiles the four seven-bit permutations, applies one command per tick to the actual inputs, checks the first return, and computes all 4,096 Walsh sums under each conditioning by the butterfly transform. The permutation sizes include incoming names and relative bits. They do not count program-description cost.
