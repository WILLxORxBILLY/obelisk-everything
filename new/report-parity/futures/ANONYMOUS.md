# Which future comparisons see the difference?

The [bank example](../makers/SYMMETRY.md) with $p=0,q=1$ has **no carrying turn**. Its product symmetries have two edge orbits. Yet its anonymous continuation trees admit every site permutation, and every even site permutation is itself an available word action. A six-valued observation already separates all thirty readings.

The following arguments are by hand. The [independent finite checks](Anonymous.py) and [recorded output](logs/anonymous.txt) are described below. We test the menu of all thirty right turns, with silent pairs fixed, and choose an observation for this test. These assumptions specify possible experiments. They impose no execution or selection rule.

## The table and the obstruction

Split the sites into $012$ and $345$. Use ordered edges, writing reversal as a minus. For distinct sites set

$$
(i,j)*(j,k)=(-1)^{d(i,j,k)}(i,k),\qquad
d(i,j,k)=1\ \text{exactly when all three sites belong to one block}.
$$

Reverse the answer for each input reversal. The same triangle sign occurs twice in a cyclic return, so it cancels. Reversing the order reverses the answer. Twice using one actor reverses every active input, and reversing the actor gives the inverse turn.

On a simple path through four sites, the two bracketings disagree exactly when the sum of the four face bits is odd. This means a $3+1$ split. Any lifted product symmetry preserves disagreement, including when it renames signs independently on each edge. A given internal edge lies in three such four-sets and a crossing edge in two. Hence these types cannot mix. All 72 permutations preserving or exchanging the two triples do lift by applying the permutation to each endpoint.

A crossing turn exchanges sites across the blocks, so it cannot carry products. An internal turn also fails. For example, let $R$ turn by $(1,2)$, with $x=(3,0)$ and $y=(0,1)$. Then $R(x*y)=(3,2)$ and $R(x)*R(y)=(2,3)$. Block symmetries carry this witness to every internal actor.

## What survives forgetting the actor names?

At any reading $x$, fourteen actors are silent. The sixteen others reach the sixteen signed neighbours once each. The required unsigned actor joins the two unshared endpoints, and its orientation picks the answer. This argument works for every minimum table of [this form](Turns.lean).

Thus any permutation of sites, even with independent reversals of the fibres, matches the **multiset of children** at every state. Match children by their resulting states and pair the fourteen self-loops arbitrarily. Iterating this prescription gives an isomorphism of the rooted continuation trees of any depth, consistent under truncation. It can use a different matching of actors at every node. This compares trees with their actor names erased. It supplies no procedure for choosing an actor from an unknown reading.

For the rest of the example use the first endpoint $V(i,j)=i$. Pure site permutations act on the observations by that same permutation. From $(i,j)$, the next observation over all thirty actors has counts

| Value | Count |
|---|---:|
| $i$ | 18 |
| $j$ | 4 |
| Each remaining site | 2 |

Indeed the neighbours have underlying edges $ik,jk$ for the four other sites $k$, each with both orientations. The two largest counts recover the ordered state. Consequently the response rows to the named one-letter tests are distinct.

There is even a joint identification procedure on a single changing state if the current observation is available. After reading $i$, take $b=i+3\pmod 6$ and turn by $(b,i)$. If $j=b$, the answer stays at $i$. Otherwise the result is $(j,b)$ and the answer is $j$. This identifies every start. A single actor chosen in advance fails since for a first endpoint outside that actor there are several possible second endpoints leaving the turn silent. Any known preceding word can first be undone by reversing its order and reversing each actor.

## A common actor matching changes the answer

Suppose there are permutations $F$ of readings, $G$ of actors and $\pi$ of the six outputs such that

$$
V(R_{G(c)}F(x))=\pi V(R_c x)
\quad\text{for every }x,c.
$$

The counts force $F(i,j)=(\pi i,\pi j)$. Apply the equation to both orientations of $x$. Turning commutes with reversal, so these two answers determine the whole resulting directed edge. Thus $R_{G(c)}F=F R_c$. On labels, $G(c)$ must exchange the two sites of $F(c)$, since distinct site transpositions act differently on edges.

Write $G(c)=(-1)^{s_c}F(c)$. For every triangle containing the actor edge, $s_c$ is the difference between its face bit and the face bit of its image. Hence the three edges agree in sign correction, and connectedness makes the correction global. It cannot be one, as only two of twenty faces carry a one. Thus $G=F$ and the common matching is exactly a product symmetry. This uses only the one-letter columns and one common output permutation.

## The group of all word actions

In the [untwisted formula](../makers/Oriented.lean), the turn by $(i,j)$ swaps the two sites and reverses inputs incident with $j$. A vertex switch at a set of sites reverses edges with just one endpoint in that set. The square of the turn switches the two endpoints together.

Crossing turns are untwisted. Their transpositions generate $S_6$, because the crossing graph is connected. Their squares generate every even vertex switch by adding endpoint pairs along paths. Consequently **every pure even site permutation is a word**. Write it as an even number of crossing transpositions. Their turns leave an even vertex switch to cancel by squares. The same argument with odd parity realizes each untwisted internal turn. There are $2^4$ distinct even vertex switches, since complementary sets give the same switch. At each site permutation the crossing subgroup realizes exactly one coset of those switches, giving order $720\cdot 2^4$.

Describe any word action by a site permutation $\pi$ and the set $M$ of input edges reversed relative to directly applying $\pi$ to both endpoints. For every generator

$$
|M|\equiv \operatorname{parity}(\pi)\pmod 2.
$$

The ordinary turn has five reversed edges. The internal twist toggles two adjacent edges. Composition adds parities because the site permutation only reindexes masks.

Following a twisted internal turn by the inverse untwisted turn gives a pure mask on two adjacent edges. Conjugation by pure even site permutations supplies every adjacent pair, since parity can be corrected on unused sites. Adding along a chain of adjacent edges gives a flip on any two edges, hence every even mask. Together with the full site projection this proves the parity equation describes the entire group. Its order is **$720\cdot2^{14}=11,796,480$**.

All pure site permutations normalize this group, since conjugation preserves both parities. For a pure even relabeling $F$ implemented by a word $w$, one common substitution simulates relabeling every actor. Execute $w^{-1}$, then that actor, then $w$. This carries all continuations with the corresponding output relabeling and works independently of the starting state. It can replace one actor by several. The one-letter comparison above explains exactly where it ceases to give interchangeability of lifted products.

## Replay

From this directory run `python3 -IB Anonymous.py` with standard Python 3. The recorded run used CPython 3.12.14 and exited 0. The script constructs products directly, tests all 480 ordered active pairs against every turn, and checks 360 paths and all 720 site permutations. It verifies the child counts, adaptive transcripts and common column matches. It enumerates the crossing subgroup, checks parity on generators and spans the even masks from the conjugated two-edge flips. The group order follows from these finite checks and the projection argument above. The script does not enumerate the full group or infinite trees.
