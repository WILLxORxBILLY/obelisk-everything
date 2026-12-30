# 08 · A necessary input can cancel completely

[Lean](boundary/Positive.lean) · [Native example](boundary/Twice.obl) · [Independent finite test](boundary/positive.py) · [Data](boundary/evidence/positive.json)

**An input can be required in every expression for a nonzero answer and occur evenly in every one of them. Six primitive items are necessary and sufficient for this phenomenon in the binary production dictionary. It is impossible for unrestricted XOR.** This difference comes from the operations themselves. It needs no decision about which pair fires.

## 1 · Start without a history

Take just [F1](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F1/text.md), [F2](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F2/text.md), [F4](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F4/text.md) and [F8](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F8/text.md). The inputs are items with reciprocal, self-silent comparison and at least one distinction. There is no specified internal representation. For a word let $w_i$ be how often input $i$ occurs modulo two, and $r_i$ its comparison row. The word has meaning $R(w)=\sum_i w_i r_i$. All sums of bits here are XOR. The tests remain the full original family throughout, including when one input is disallowed in a construction.

There are three different questions. Did a particular written term contain $i$? Could any term with this answer contain $i$? Must every such term contain $i$? Only the last two are questions about a class of terms. They use the logic of [F15](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F15/text.md) and [F16](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F16/text.md). An occurrence in a tree counts once per position, including repeated appearances of an identical subtree. This is not a count of events, launches, stored names or distinct nodes of a shared program.

For unrestricted F4 every term can be augmented by $i+i$. For a nonzero output $z$, **$i$ is necessary exactly when every solution of $R(w)=z$ has $w_i=1$**. A solution with even count gives a representation omitting $i$ simply by listing its odd coordinates. Equivalently $z$ lies outside the span of the other rows. It follows that a required input cannot cancel in this language.

In a finite table the inputs which can ever be necessary are precisely those with a test word distinguishing just them from all others. Indeed there is such a test if the row $r_i$ is outside the span of the others. Take a linear functional zero on that span with value one on $r_i$ and express it as a sum of coordinate evaluations. F8 turns these probes into one word. The converse follows by applying the distinguishing test. This word need not itself be obtainable by positive production.

## 2 · A different answer from an existing operation

Use only the [dictionary's row 14](../../1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md#L126), $F(x,y)=B(x,y)(x+y)$, called `produce`, with the same inputs. A silent pair gives zero. Feeding zero into either slot gives zero. Thus **every subtree of a nonzero result is nonzero and every internal comparison is positive**. This is forced by the total operation. No firing law, permission to schedule a pair, physical reuse or private port has entered. The converse also holds for any tree with at least one join, since a positive sum hits both parents.

Consider six inputs $c,a,b,d,u,v$. These five pairs give one. All other pairs give zero.

```text
u ── a ── c ── b ── v
          │
          d
```

Start with $c$, then append $a,b,d,c$ using $F$ at every step. The first three comparisons all see $c$. The last comparison sees three hits. The result is $z=a+b+d$ in comparison meaning. Its row in the displayed input order $c,a,b,d,u,v$ is $(1,0,0,0,1,1)$.

* $d$ tests exactly the parity of the number of copies of $c$. The result answers zero. So that number is even in **every** construction.
* Without $c$ there are three disconnected parts, $\{u,a\},\{b,v\},\{d\}$. One positive tree cannot cross between parts. At the first crossing the comparison would be zero. The required row hits both $u$ and $v$. Hence every construction must contain $c$.
* Two copies suffice. Tests $u,v$ force odd counts of $a,b$, and then the reading at $c$ forces odd count of $d$. The five-leaf witness is shortest.
* Remove the restriction to `produce` and $\operatorname{other}(\operatorname{other}(a,b),d)$ works immediately without $c$. This is a different expression with the identical comparison row.

So cancellation at the shared end and necessity in the making are logically compatible. The formula has no predicate for “I took part.” Necessity follows from the space of possible expressions. It does not assert that $c$ knows it was used.

### Why five cannot suffice

Let $W$ be the set of odd-count inputs of any positive tree for a nonzero answer. Count its vertices and the positive pairs among them. Their sum is odd. For a singleton it is one. For two sets added by symmetric difference the change from the sum of the two values is the parity of cross hits, exactly $B$ by F8. A positive join therefore preserves oddness. This is the [existing quadratic test](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ad2f7e33/new/open-exploration-20261228/generation/Actors.md) applied before quotienting by equal rows.

If $c$ occurs evenly and there are at most five inputs, $1≤|W|≤4$, with $c$ outside $W$. We show there is always some positive expression for the answer omitting $c$.

* One vertex suffices as it stands. Two must hit each other.
* Three have zero or two edges. Two edges give a path and its sum can be produced along that path. With no edges the three rows live on at most two outside coordinates. None is zero, since each occurred in a nonzero tree. Two identical rows cancel, leaving a singleton. Three distinct nonzero rows on two bits sum to zero, excluded.
* Four have one, three or five edges. The only outside coordinate is $c$. With one edge both isolated vertices must have the same nonzero row, so cancel. With three edges a connected graph is a tree. Add vertices in any order growing from one vertex, with each new vertex joined to the preceding connected set. Each has exactly one earlier neighbor. The disconnected possibility is a triangle and an isolated vertex. The triangle sums to a row supported only on $c$, and the isolated vertex has exactly that nonzero row. Their total is zero or the isolated row. With five edges let the missing pair be $p,q$ and the other two vertices $s,t$. Append in order $s,p,q,t$. The hits number one, one and three.

This proves the bound, including dependent rows and repeated names. [The exact test](boundary/evidence/positive.log) independently checked all 10,402 nonzero attainable table/row pairs on one through five labeled generators. It includes the all-silent tables as controls.

## 3 · Exact test for any proposed set of inputs

Start with any leaf at all in a positive tree. It is possible to reconstruct the result by appending one original leaf at a time, positively, **with exactly the original multiplicities**. To append a whole subtree $u+v$ to a current answer $x$, precisely one child hits $x$. If it is $u$, append $u$ first. The other child then hits $x+u$ since it missed $x$ and hit $u$. Recurse. Starting in the desired leaf, climb through its ancestors appending each sibling this way. [Lean](boundary/Positive.lean) proves this with list permutations for arbitrary input types, including the nonzero reduction and the reverse conversion. It asserts equality of answers and counts only. There is no equality of names, signs, depth or traces.

For a finite proposed set $S$, connect two input labels when they compare positively. Construct a second graph whose vertices are **answer rows**, starting at the row of any chosen member of $S$. If the current row $z$ answers one at $i∈S$, draw the edge

$$z \ \xleftrightarrow{\ i\ }\ z+r_i.$$

Keep all labels, even if they give the same neighbor. Reversal is valid by self-silence. This graph uses exactly the positive steps of [F18](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md). It can be generated as needed. Do not change the answer coordinates when changing $S$.

**Theorem.** A nonzero answer $z$ is obtainable using exactly the set $S$ of leaf labels if and only if $S$ is nonempty and connected in the first graph and $z$ is reachable in the second.

Necessity follows from positivity across each join and the preceding reconstruction. For sufficiency the walk gives a positive tree using a subset. Grow the used set by a neighbor $j$ of a used label $i$. Replace one occurrence of $i$ by $F(F(i,j),j)$. Both hits are positive. The old row returns, and the new label occurs twice. Repeat until the set is exact. Every possible starting label of a connected set leads to the same reachable rows, since a positive pair $i,j$ permits the path $r_i,r_i+r_j,r_j$.

**Deletion test.** To determine whether $c$ is necessary for an attainable $z$, remove $c$ from the allowed leaves and edge labels. Start walks at all remaining generators. Failure to reach $z$ is necessary and sufficient. It is important that $c$ still be a coordinate of the row being matched. Removing it from the probes would ask a different question. The same test works for a whole excluded family. The search terminates on finite tables and does not enumerate trees.

**Even an entire made expression can be included.** In one nontrivial connected component each exact positive term $Q$ can occur as a proper subterm of some expression for *every* attainable row $z$ in that component. One surrounding join suffices exactly when $B(Q,z)=1$. In that case choose the partner with meaning $Q+z$, itself produced by a hit. Otherwise two joins suffice. To see this, consider the positive comparison graph of the attainable rows. It is connected because every sum hits its parents. If $Q,z$ are distinct and silent, on a shortest path sum all interior vertices in order. No chords are possible. Each appended interior vertex hits the preceding one only, and each endpoint hits this sum. For equal rows use any neighbor. Go through that common neighbor by two applications of the one-join result. The two partners can have large independent constructions. This bounds only the number of joins **above** the chosen occurrence. It respects the [framework's depth and spread distinction, step 182](https://github.com/WILLxORxBILLY/obelisk-everything/blob/59c1bf59/framework-20261223/CHAIN.md#L1171).

The ability to include a term says very little about its necessity. The [participation study](https://github.com/WILLxORxBILLY/obelisk-everything/blob/03294f53/new/participation/README.md) eliminates a made row from later constructions with retained parents. Here the excluded input can be primitive, and the question is about all trees for one answer. The six-item example would be missed by a test looking only for surviving copies.

## 4 · Precisely what parity can remain hidden

For a connected set $S$ fix a starting label $s$, and take the reachable graph of rows in §3. Label an edge $i$ by the single-bit mask $e_i$. Let $H_S$ consist of the XOR sums of edge labels around closed walks at the starting row. Concatenation gives addition and the empty walk gives zero. Changing the base row along a path and back changes no mask. Thus this is one binary space for the entire connected orbit.

For each endpoint $z$ take any path from $r_s$ to $z$ and let $w_z$ be its edge mask plus $e_s$. Then

$$\boxed{\text{possible odd-count masks with exact leaf set }S\text{ and answer }z = w_z+H_S.}$$

Every tree can start at $s$ by the permutation theorem. Two walks to the same answer give a closed walk by reversal of one, and every closed walk can be prefixed to a chosen path. Completing a missing part of the support by the double insertions in §3 preserves the mask. This proves both directions. For computation select one path to each vertex by a spanning tree. The discrepancies $w_z+e_i+w_{z+r_i}$ across all edges generate $H_S$. Each is a closed walk mask and summing them along a loop cancels the vertex terms.

In particular, the ambiguity of **any** additive binary reading of the leaves is uniform across the entire orbit. It is determined at every answer precisely if it vanishes on $H_S$. Otherwise both values occur at every answer, even imposing the exact same set of leaves. A further end reading that adds by XOR is one such reading. This is an answer about what can be deduced at a given restriction, with no claim to enact a decoder.

Every closed walk mask is silent to all the original probes. The converse fails. On a path of seven generators a positive leaf mask must be a consecutive interval. Start at one vertex. Only adding just outside an interval or removing a nonsingleton endpoint gives a hit, so the assertion follows from §3. Every interval can be grown. The full kernel of the comparison matrix consists of zero and the mask of positions $1,3,5,7$, by the adjacent-coordinate recurrence. This latter mask even passes the quadratic test for a difference. It cannot be the symmetric difference of two intervals, which has at most two runs. Thus the positive mask has **no** ambiguity despite a nonzero kernel in F4. Some other information may be lost, such as how often a label was repeated twice.

## 5 · Scope and independent checks

[positive.py](boundary/positive.py) computes the least closure of pairs (exact leaf set, parity mask) under all positive binary joins. Separately it computes the row walks, the closed walk masks and their translates. Both methods give identical pairs on every labeled symmetric self-silent table through five inputs, along with the examples and paths through seven. The first calculation uses no proposed depth cutoff. [Twice.obl](boundary/Twice.obl) checks the common answer, all six readings, and the obstruction on the seven remaining positive rows after deleting $c$. [Lean](boundary/Positive.lean) checks the nonzero reduction, reassociation preserving multiplicities, and walk identities. The minimum, orbit and cycle arguments are written proofs.

The [framework's recent entry](https://github.com/WILLxORxBILLY/obelisk-everything/blob/59c1bf59/framework-20261223/CHAIN.md#L1296) discusses whether everything eligible occurs. Both possibilities leave all the proofs here unchanged. A construction is a mathematical term. Under an additional rule executing some terms, a necessary input remains necessary for any realized term in that class, but a witness of possibility may cease to be executable. If terms change language, even necessity may change, as in §2.
