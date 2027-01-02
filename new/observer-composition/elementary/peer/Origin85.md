# 85 · If the new relationship must answer, where can it go?

[Overview and premises](ONSET.md) · [Experiment](onset.html) · [86 · Removing the reply rule](REPORT-86.md) · [Graph audit](onset/rings.py)

**The distinction.** [82](REPORT-82.md) shows exactly which comparisons can be made live. [83](REPORT-83.md) and [84](REPORT-84.md) compute on them by offering a word. Remove the word. Does a newly positive comparison oblige its own use? First solve the conditional problem even if such a response were required. Then [86](REPORT-86.md) obtains a response without requiring it in advance.

## What an establishment writes

Use a fixed finite set of occupied roles. Write $G_{ij}=B(v_i,v_j)$ for the *current* active comparison table. In the first theorem below every ordered pair on this roster is permitted. A positive ordinary F18 turn $i\to j$ writes $v_j+v_i$ into j. For $k\ne i,j$,

$$G'_{jk}=G_{jk}\oplus G_{ik}.$$

The acting pair stays positive. A new edge jk requires $ij=ik=1,\ jk=0$ beforehand. It lies in a triangle afterward. Nothing in this calculation writes an age, grant, instruction or record of which edge came last.

**Minimal obstruction after an actual birth.** Take A positive to B and T with B,T silent. Call A into T. This is the first three roots of either [bank](REPORT-73.md). Now all three compare positively. End the trace. Or call B into T. Or call T into B. Or repeat A into T, restoring the original grades. With inverse commands one can restore the exact signed operands too. The extensions agree through the actual birth and can share all the same permissions. Two occupied roles cannot create a positive pair by a turn since the acting edge is invariant. Three are sufficient and necessary in this fixed-roster interface. A positive ordered opening that **adds** a child has a different arity convention.

Even knowing the signed final triangle does not in general identify the birth. For any desired newborn pair choose one end j as destination, and take the third role i as actor. Right-divide the current j by i in the signed lift. In that predecessor exactly the desired pair was silent. The forward hit restores the identical triangle. There are six choices of directed incoming hit. This concerns an unknown past. With a specified starting bank and specified prefix the birth can of course be computed.

The two original cold partners are distinct grades. If an observer can only compare inside this triple, they initially have identical answers. A fourth separating reader or a supplied role distinction changes observability. If one restricts permission to the original two spokes, the new positive edge cannot even be used directly. The latter countermodel does not need a scheduling argument.

**A tempting weaker test.** Require only that the next act establish some edge. If an act also destroys any edge, applying the same grade turn again establishes an edge. On a finite roster, a path on which there is always exactly one such productive directed choice either ends, or after a finite increasing prefix bounces forever. Indeed each step before the first loss strictly increases the edge count. At a loss the returning step is productive and must be the unique next one. At the old table the same choice is unique again. This argument concerns a menu determined by the table and fixed pair grants. A signed command can have period four above the bounce.

## The recurrent structure theorem

Consider instead the following strong reply experiment.

1. Every step is a positive turn making **exactly one** new unordered edge in the whole active table.
2. A following step, if taken, must use that newborn edge. Either direction is offered.

There is no bound on how many edges a step may destroy. No recurrence, persistent target, sign or orientation is part of this test. A state for analysis is the table and the pending directed hit. The latter is an offered choice, never inferred from a static table here.

**Theorem.** Every infinite such path eventually writes just one target x. Its recurrent actors form a simple chordless cycle of length $m\ge3$. They have no positive neighbors outside that cycle and x. Exactly two adjacent cycle vertices hit x. Each write extinguishes the previous hot contact and lights the next. The actors go round in a fixed direction. Conversely every such configuration admits both orientations at the initial cut. Spectators can compare arbitrarily to x and each other.

![Recurrent support and parity](evidence/on-ring.svg)

**Proof.** After $i\to j$ creates jk, the next operation either writes j by k or writes k by j. Both lose an edge to i in the triangle. Hence from the second step onward the total number of edges cannot increase. Each extra loss uses up one unit of that finite count. Eventually every hit creates one and destroys one. Its actor has exactly three neighbors since all neighbors other than the target are toggled. The actor keeps its degree. The target also keeps its degree. The previous actor loses one, the third member introduced by the birth gains one, and no one else changes degree.

Consider any closed walk of these states. All steps on it are balanced by the count argument. Suppose at least one target changes. On this cyclic word every participant then acts somewhere. Indeed, whenever a target ceases to be target, it becomes the next actor. For each actor its three neighbors at the act are the preceding actor, the target and the one entering by the new edge. All participate. Edges to nonparticipants never change, so the participating subgraph has no external edges.

At the cut just before a hit, the preceding actor, current actor and current target are distinct, each of degree three. The target retains its degree until it becomes actor. Every other participant has degree two. To see this, follow a role from its last act before the cut in the periodic word. It remains at degree three through its act, then loses one in the immediately following hit. It cannot be a target or actor of that following hit. Until introduced by a birth its degree stays two. Once introduced it is immediately an endpoint of the next hit and stays in the active triple through its next act and the ensuing loss. This accounts for every cut, including a role that returns at its first opportunity. The degree sum would be $2|S|+3$ on the isolated participating set S, impossible.

Thus a closed walk never changes target. A finite directed graph has only finitely many edges that can be traversed without ever belonging to a closed walk along a path. More explicitly, each edge that occurs twice lies on a closed walk. Discard the finite prefix through the last change of target and through the last appearance of every transient actor.

Now all actor-to-actor comparisons are fixed. Every recurrent actor's two non-target neighbors are precisely the preceding and following actors, distinct because one is lost and the other gained. They form a connected simple cycle. Each act advances to the neighbor it just made hot and extinguishes the preceding neighbor. No early reversal is possible. After a lap each vertex has been set hot and subsequently extinguished apart from the adjacent hot pair. The converse follows by toggling the two indicated neighbors. This also proves the classification for recurrent states with distinguished pending hit. ∎

**Count.** For n labeled positions, the number of recurrent states is

$$\sum_{m=3}^{n-1} n {n-1\choose m} m!\,2^{\binom{n-m}{2}}.$$

Choose x, the actors and their cyclic order starting at the pending actor with the next one specified. The last is the other hot one. The remaining free comparisons are exactly among the nonactors, including x. Deleting x recovers the actor component of the pending actor, so there is no overcount. Divide each summand by m for the number of directed recurrent components. These are abstract alternating tables, realizable in a sufficiently large space by adjoining duals. A specified rank or projection may exclude some.

| Roles | Tables | One-rise directed hits | Recurrent states | Components by period |
|---:|---:|---:|---:|---|
| 3 | 8 | 6 | 0 | — |
| 4 | 64 | 144 | 24 | 8 of 3 |
| 5 | 1,024 | 4,320 | 360 | 80 of 3, 30 of 4 |
| 6 | 32,768 | 207,360 | 5,040 | 960 of 3, 360 of 4, 144 of 5 |

[Independent SCC check](evidence/on-rings.txt) enumerates the whole graph including unbalanced steps and compares the recurrent set to a separate construction, state by state. No hard-coded preference for keeping the same target is used.

## What survives a lap

Use the signed convention of [84](REPORT-84.md), with central signs, $uv=(-1)^{B(u,v)}vu$ and a hit writing $ya$ on y by a. Restrict to the actual forward operand. A lap appends $P=a_1\cdots a_m$ to x. A different start in the same direction does not change P since each actor passes exactly two neighbors. Reversing the order swaps every positive pair once. Thus

$$P_{\rm reverse}=(-1)^m P.$$

The grade returns precisely when the actors sum to zero in the **full** grade space. Comparison return within this roster proves only orthogonality. With a two-sign fibre over zero, vanishing sum makes P a scalar. Exactly one direction restores x for odd m. For even m either both or neither restore it. A nonzero sum gives neither. These tests require no choice of a first vertex on an unmarked cycle. They also do not give the permission or means to test P.

With negative actor squares, a working realization exists for each m. Take binary generators with cycle pairing and square −1. Their total sum is radical and the ordered product squares to $(-1)^{m+m}=1$. Impose the single relation that their ordered product equal either central sign. The two-hot pairing with x respects that relation because it has even weight. Equivalently construct the triangular bilinear word cocycle before quotienting by this central involution. The quotient keeps the two signs since the relation had nonzero grade before quotienting. Adjoin x independently and extend a degenerate grade form by duals if needed. This establishes algebraic realizability alone. [The finite check](onset/rings.py) tests both signs and all starting cuts through length 40.

**What remains open in this experiment.** A requirement to use the newborn pair already carries information about the preceding transition. The comparison table on a marked ring cut by itself allows both directions under reflection. The conditional theorem next removes the newborn-pair rule entirely and explains why a particular new pair can nevertheless be selected.
