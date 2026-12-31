# 27 · A child certifies a pair. Can a neighborhood certify completion?

[Direct Lean bridge](silence/Bridge.lean) · [Original Lincoln 32](silence/upstream/Silence.lean) · [Star calculation](silence/star.py) · [Native corner](silence/Corner.obl)

**Even granting every comparison, no finite set of pointwise inspections can certify Lincoln's global completion in an active world.** This obstruction holds already around one fixed maker. Recovering the comparison table can nevertheless be strictly easier.

## What Lincoln actually proves

I used [455a8bb6](https://github.com/WILLxORxBILLY/obelisk-everything/blob/455a8bb6f24ed5fdbf2d72b9a00a79de0d7efbb6/framework-20261223/checks/Silence.lean) and checked the [later audit](https://github.com/WILLxORxBILLY/obelisk-everything/blob/23b5ffb7/framework-20261223/checks/Audit32.lean). `Past` is a function $p:W\to\mathrm{Option}(W\times W)$. Each child has at most one **ordered** parent pair. A pair may have many children. Write $H(u,v)$ for $\exists c,\ p(c)=(u,v)$.

* `Begins.Full` supplies self-silence, symmetry, addition of the two comparison rows, and `others`, the direction $H\Rightarrow B$.
* `EveryWorld.World` adds `all`, the direction $B\Rightarrow H$. `Silence.the_world_tells` puts them together. This is an extensional condition on a world. It contains no fairness or scheduling theorem.
* `Silence.its_makers_see` and `Audit32.told_from_nothing` already give the local test. Even **without** `others`, for an authenticated addition $c=[u,v]$ one has $B(c,u)=B(c,v)=B(u,v)$. If one maker can distinguish the new meaning from zero, the pair was positive. The general requirement that every actual production pass this test is exactly `others` under addition. It cannot be inferred from the bare existence of an addition.

A measured positive comparison at a child and its actual maker audits one relation. A generated sum in isolation cannot authenticate the incidence or the enactment. The zero comparison table in `silence_hides` would violate F2's witnessed positivity. None of the following active counterexamples needs that table.

## The local obstruction

Fix $a$ with one positive neighbor. For every neighbor $x$, completion requires a child for $(a,x)$ and a child for $(x,a)$. Each is again a neighbor of $a$ by addition. The two sets of children are disjoint, and children for different $x$ differ, by functionality of $p$ and self-silence. This doubles any finite list of distinct neighbors. No distinct-meaning assumption enters.

**Finite inspection theorem.** For a completed active world, any finite list of inspected parent cells, and any finite list of second arguments of inspected creation queries, there exists another `Full` structure on the very same $W,B$ agreeing on all those cells and all creation queries with those second arguments, yet failing completion at $a$.

*Proof.* At depth $n$ there are $2^n$ distinct neighbors, by the doubling argument. Choose $z$ outside the second arguments of both lists, including the answers of the parent queries. Delete exactly the assignments of $(a,z)$, replacing them by `none`. Every surviving production still satisfies all the laws. All inspected answers, including negative ones, agree. The missing ordered pair is positive. [Lean `level`, `outside`, `indistinguishable`](silence/Bridge.lean) prove this directly using the unmodified source types. Finite adaptive procedures are included by following their actual transcript on the completed input. The transcript is used in the proof, never supplied to the procedure.

The deletion argument allows extra starts. For the stronger fixed-start, unique-child, well-founded term model, take the free positive closed terms on one positive pair. Keep all subterms of the finitely inspected items and all witnesses of successful pair queries, with their subterms, plus both starts. This finite restriction has exactly the old starts and gives the same local answers, yet cannot be complete. If infinitude is also required, choose a missing production beyond the protected terms and remove its entire upward cone. Choose the missing node in one of the two disjoint chains obtained by always adjoining the same anchor on the left or on the right to the other start, beyond the protected depths. The other chain survives. This argument uses only inspection of actual available names and questions. A global quantifier, a trusted finite presentation entailing closure by construction, or an oracle that reports the whole neighborhood is a stronger interface.

Conversely any finite `Full` population can be extended to a completed world. At each mathematical stage attach one fresh child to each missing positive ordered pair of old items. Set its row on old items to the XOR of the parent rows, and compare two new items by the four cross terms. Symmetry and self-silence follow in binary arithmetic. All old equations extend by linearity and the new ones hold by definition. The union satisfies `all` since any two items appear by some finite stage. This is a model construction, with no assertion that stages run. Thus an incomplete finite positive **diagram of parent cells** generally cannot certify failure either. A genuine negative pair oracle together with a positive comparison can refute completion immediately.

## Sharp costs of literal inspection

These counts are for actual child identities. They do not lower-bound a quotient recording comparison meanings.

* A roster of $n>0$ neighbors offers $2n$ ordered obligations at the anchor. At most $n$ can have their witness inside that roster. For $n=1$ both are missing since a child differs from both makers. For $n\ge2$ the deficit $n$ is sharp. Use two neighbors with each made of the anchor and the other, then append a chain at an unused orientation. With acyclic parentage some neighbor lacks a predecessor inside the roster. The sharp deficit is $n+1$, attained by a chain from one start. All these models use just the three positive meanings of the alternating plane, the anchor 1 and alternating neighbors 2,3.
* For all orders through depth $h\ge1$ starting with one neighbor, the sharp minimum number of distinct neighbors in view is $3\cdot2^{h-1}$ with cycles, $2^{h+1}-1$ without. Choose one child per ordered pair. Each level doubles. Two adjacent levels are disjoint since equality would strip the common parent addresses back to a child equal to its own maker. Thus the last two levels alone give the first bound. A two-cycle through the seed and otherwise fresh choices attains it. Every earlier level reappears two levels later. Without cycles levels are pairwise disjoint, and fresh terms attain the second bound.
* Order is essential. If only one orientation of each unordered pair is required, the three-label complete graph with each vertex made of the other two already saturates. With two labels an active pair needs a third distinct child. This smallest cyclic example cannot satisfy Lincoln's ordered `all`.

[Finite audit](evidence/silence-star.txt) enumerates anchor predecessor assignments through six neighbors and constructs both depth bounds through depth twelve at the listed checkpoints. A predecessor edge must switch the comparison against any fixed neighbor of the anchor, so odd cycles are impossible. Every even-colorable map is realized by the plane example.

## The smallest ambiguity and the way out

Three identities $a,b,c$ suffice to distinguish the questions. In one world $B(a,b)=0$ and $B(a,c)=1$. In a second, take the positive triangle with no recorded child yet. In a third take the same triangle and $p(c)=(a,b)$, then hide this cell from the exterior. All three give an empty visible receipt for $(a,b)$. The first is silent, the second enabled and unexecuted, the third executed and erased. Direct comparison separates the first from the other two. Even every comparison leaves the last two identical. Three identities are minimal with a genuine positive child. The comparison-only silent/enabled ambiguity also needs three if F2 holds on the whole domain and the requested pair is distinct. A child cannot equal its own maker.

Here is the reason to pursue a different test. If actual positive children authenticate $(a,b),(b,c),([a,b],c)$, then

$$1=B([a,b],c)=B(a,c)\oplus B(b,c)=B(a,c)\oplus1.$$

Hence $B(a,c)=0$ without any attempt at that pair. [Lean `silentCorner`](silence/Bridge.lean) and [12 native controls](evidence/silence-star.txt) check the inference. Native `produce` evaluates the specified expressions. Only the mathematical premise ties them to actual parent cells. The next question is exactly how far such indirect certification reaches.

## Replay

[Six source hashes](silence/upstream.sha256) pin unchanged files from `framework-20261223/checks` at the commit above. Use Lean **4.15.0**, including for the importing bridge. From `silence` with a fresh temporary `LEAN_PATH` compile `OnlyThoseTwo Now OneStart Begins EveryWorld Silence` in that order via `lean -o "$LEAN_PATH/$m.olean" "upstream/$m.lean"`, then `lean -DwarningAsError=true Bridge.lean`. [Dependencies](evidence/silence-lean.txt) contain no placeholders. The two local lemmas need no axioms. The unbounded argument uses classical selection. Native tests use the same pinned interpreter as [24–26](JUNCTION.md).
