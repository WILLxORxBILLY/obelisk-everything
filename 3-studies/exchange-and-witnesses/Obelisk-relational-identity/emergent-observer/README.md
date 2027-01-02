# Who can tell what happened?

[Rotate the experiments](Index.html) · [Exact checks](check.py) · [Results](results.log) · [Source classes](frames.json)

We remove the supplied visible readout, the hidden register and the initial designation of any participant as observer. We retain a population of continuing participants and a rule for which ordered encounters can occur. A minimal internal record here means that an encounter leaves a difference in the subsequent actions available inside a group that excludes the actor. This is a proposed operational criterion. It concerns causal consequences, not awareness.

## The Internal Possibilities Theorem

Start with an undirected simple graph. A line means either endpoint can act on the other. A legal directed action a on b toggles b's links to every other neighbor of a and leaves the rest unchanged. There are no vertex colors, designated measuring devices or output functions. The rule is a specific interaction law. It does not follow from having a graph alone.

This rule follows from the earlier binary turn model. Let participant i carry a nonzero vector v_i and set $G_{ij}=B(v_i,v_j)$ for an alternating binary comparison B. A legal contact replaces $v_b$ by $v_b+v_a$ while leaving a unchanged. Thus for k different from a,b,

$$G'_{bk}=G_{bk}+G_{ak}.$$

The a,b edge survives. Only the target's row and column change. This is a reversible simultaneous row and column addition, hence preserves binary rank. It preserves connected components individually. Every lost edge b,k has the surviving alternate path b,a,k and every added edge was already within that component. In particular the law cannot split a connected world into autonomous pieces.

For **every** candidate group S, consider just the possible finite sequences of actions whose two ends are in S, in the absence of external intervention. Its induced graph determines this entire collection by the update rule. Conversely every edge is detected by the possibility of a one-step sequence. Thus the internal possibilities are exactly the induced graph for addressable positions. No final readout is required. This is a counterfactual criterion. Knowing that an action is impossible need not be experimentally decidable by waiting. Scheduling, access to positions and protection against outside actions are separate issues, as in the [shared probe study](../shared-probe/README.md).

A singleton has no internal action. A pair has two possible behaviors, permanent silence or the ability to keep acting in either direction. Every internal action of the pair preserves which case holds. The resulting bit describes an ability of the pair. No individual charge has to store a separate flag.

## The First Record Theorem

For any actual action a on b, the inclusion-minimal groups excluding a whose internal possibilities changed are exactly

$$\{b,k\}\quad\text{for } k\in N(a)\setminus\{b\}.$$

Indeed these are precisely the changed edges. Every larger changed group contains one and no singleton changes its internal possibilities. There are exactly degree(a)−1 minimal records. They share b and need not be independent copies.

Among graphs with a legal move, some move leaves a record exactly when some vertex has degree at least two. **Every** legal move leaves one exactly when there are no degree-one vertices. Isolated vertices are harmless. A matching leaves no such record. In a three-vertex path, repeatedly choosing an endpoint to act on the middle leaves the graph unchanged indefinitely.

The smallest graph forcing a record is the triangle. Before contact every permutation is a symmetry. No specific pair is distinguished. After any of the six directed contacts, the graph is a path. Its unique nonedge picks out the two participants other than the actor, even without names. Either choice of target yields the same path for a given actor. The endpoints cannot tell which endpoint was targeted from the final graph. [Figure](triangle.svg)

This is a change of internal capability. A triangle always losing a link does not by itself encode a variable source message. It distinguishes idle from contact given the initial triangle. Its endpoints remain silent during isolation. The law does not isolate them. Repeating the outside action restores the starting triangle. On bare graph data a path also admits other histories.

## The Same World Theorem

Two alternative **legal** contacts with the same starting pair can leave it with opposite internal capabilities even when the final collection of all charges is identical. In four binary dimensions label vectors by integers and pair adjacent bits. Start the continuing pair at (1,2). Let an incoming source act on 1.

| Source | Resulting pair | Internal behavior | Sorted global charges |
|---:|---|---|---|
| 6 | (7,2) | Can act forever | 2,6,7 |
| 7 | (6,2) | Silent | 2,6,7 |

Both sources pair positively with 1. The resulting set of charges and the entire graph on charge values are the same. Only the assignment to continuing participants differs. The two histories are indistinguishable to any function of the final multiset alone. This is exactly where tracking the participants matters. The example uses the same ordered pair in both branches and does not derive such tracking from a snapshot. [Figure](paths.svg)

## The Observer Capacity Theorem

Now quantify what an addressable group can distinguish immediately after a single legal contact on its first member. Fix its initial list y, z₂, …, z_k and let their span have rank r inside a d-dimensional nondegenerate alternating binary space. The unknown source x obeys B(x,y)=1. There are exactly

$$2^{r-1}\text{ different internal graphs, each shared by }2^{d-r}\text{ possible sources.}$$

The changed row reports the readings B(x,z_i) up to the fixed initial row. Along with B(x,y)=1 these specify a linear functional on the span. Nondegeneracy realizes every such functional by exactly $2^{d-r}$ vectors. Half the functionals take value one on y. All sources are nonzero by eligibility. The remaining rows among the companions do not depend on x.

In dimension four with initial charges 1,2,4,8 the eight legal sources separate into 1,2,4,8 classes as each participant is included. The full group distinguishes the source relative to a known frame. This is a count of distinct behaviors across preparations. It does not assume a participant can interrogate every edge without disturbance. Simultaneously relabeling the whole experiment remains invisible, consistent with the [internal observer result](../charge-observer/README.md). [Cube](cube.svg)

## The Anonymous Record Theorem

Remove knowledge of participant names and intervening internal actions. Two graphs now count as indistinguishable when some sequences of internal moves and renamings can make them coincide. Because each move is involutive, these classes are exactly orbits under moves and permutations. This tests which information survives *arbitrary unknown* internal evolution, assuming access to the resulting graph up to relabeling.

Start from a paired basis in dimension d=2m. Initially the graph contains m disjoint edges. A legal outside source acts on vertex 1. **The $2^{d-1}$ eligible sources leave exactly d anonymous classes.** This statement concerns this preparation and contact model. It is not a classification of arbitrary graphs by rank.

Write b for whether vertex 1 is still linked to its old mate 2. Let h count the other original pairs with at least one endpoint now linked to 1. Each other pair has four possible patterns of attachment, three of them nonempty. All patterns and both b values occur independently by the preceding theorem. The class (b,h) contains

$$\binom{m-1}{h}3^h$$

sources. Its binary rank and number of connected components are respectively

$$d-2+2b,\qquad m+1-h-b.$$

For rank, each of the m−1 intact pairs gives an invertible two-by-two block. Eliminate its links to vertex 1 by adding suitable rows and matching columns. This leaves the alternating diagonal zero and the 1,2 block unchanged. The component count follows by counting untouched pairs, the component of 1 and a possible isolated vertex 2. These invariants recover b and h.

For sufficiency, if a pair is attached to 1 by both ends, let one end act on 1. Its only other neighbor is its mate, so exactly one attachment disappears. A single attachment is thereby a common form for every nonempty pattern, up to swapping endpoints. Relabel the attached pairs and the untouched pairs to match. This proves that b and h exhaust the surviving distinctions.

| Sources in dimension four | Rank | Components | Labeled graphs in orbit |
|---|---:|---:|---:|
| 2 | 4 | 2 | 3 |
| 3 | 2 | 3 | 6 |
| 6, 10, 14 | 4 | 1 | 25 |
| 7, 11, 15 | 2 | 2 | 16 |

[Anonymous classes](archive.svg) · [16K export](archive.png)

## What remains assumed

The graph rule supplies distinguishable participants through an encounter and a directed action. A graph symmetry cannot select a unique observer in a fully symmetric preparation. The actual event can select a relation. A persistent record requires the relevant group to avoid further outside interference or have some other protection. Neither a clock, an internal graph-reading algorithm, a self-maintaining individual nor consciousness is derived. The [previous transport study](../transport-cost/README.md) asks how much it costs to continue all operations. Here only actions internal to a candidate group are compared.

## Reproduction

Run `python3 check.py` and compare with [results.log](results.log). This tests all simple labeled graphs on two through six vertices, all 502,170 legal directed steps across those graphs, 1,800 legal ordered charge triples allowing repeated labels, and all 20,160 ordered binary bases in dimension four. It enumerates the four graph orbits directly and checks the rank, component and multiplicity formulas through dimension 14. The proof for arbitrary even dimension is above.

Run `node browser.cjs` with Chrome and Playwright for all 20 slider positions at desktop and phone widths and the vector and 16,000 × 12,160 PNG exports. Network positions are illustrative. Cube coordinates are the actual eligibility bits. No priority or formal machine-proof claim is made.
