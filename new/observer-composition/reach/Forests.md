# All reversible anonymous services with a recoverable past

[Enumeration](shapes.py) · [Counts and constructions](forest.py) · [Exact determinants](det.cpp) · [Results](evidence/forest.log) · [Integers and witnesses](evidence/forest.json)

## The problem with taking all the safe possibilities

Read the current comparison matrix up to relabelling. A reader can identify a resident relative to the drawing, with no external names. We require that relabelling the drawing relabel all answers. A hit is directed, writes only its recipient and is its own algebraic inverse. For this theorem only, the following are operational requirements.

* The available **positive** moves are a function of the present drawing, equivariant under every isomorphism. Only reached cuts count. Possibility means an actual possible next transition and is closed under continuation from any history giving that drawing.
* Every admitted hit permits its own inverse. Stationary attempts, if any, are outside the record.
* The current drawing identifies the launch type and the directed sequence remaining after erasing adjacent identical hits until reduced. This is a demand on the reader. It does not provide any preselected word or grant.

A law may permit no hits. Erasure is unambiguous by the stack algorithm. The empty trace has empty stack. On each hit pop a matching top or push the offer. A cancellation does not affect later stack evaluation from any initial stack. Thus this computes a unique reduced word. A current graph can determine this stack even when it cannot determine the number of physical changes.

At U the two possible orders `01 07` and `07 01` lead to identical grades. Each path separately admits exact recovery from comparisons. Their union fails. There need not be a greatest safe law.

## The forest theorem

A vertex is an unmarked isomorphism class of comparison tables, called a shape. A marked edge class consists of a shape and an ordered positive proposal up to simultaneous isomorphism. Different ordered proposals at a representative can belong to the same class by symmetry. The raw update transports each class to a **reverse class** at the new shape, bearing the same physical directed mark. Reversing twice gives the original class.

Make a candidate arc from u to v for each class with source u, different destination v, and **singleton reverse mark** at a representative of v. Equivalently every symmetry at the destination fixes both ends of the incoming proposal individually. Distinct arcs may join the same two shapes.

**Theorem.** The admissible services above are exactly the directed forests chosen from those arcs, rooted at the specified launches and oriented away from them. A forest can use any subset of reachable vertices containing the roots. Every chosen arc contributes all its source marks as outward moves and its unique destination mark as return.

**Necessity.** At a given shape the length of the recovered stack is fixed. Every hit changes the length by one, so a loop at one shape is impossible. A nonroot stack has a unique last hit. The return is available since undoing the reduced prefix retraces actual edges. Equivalently, delete each adjacent cancellation in a reaching history. The drawing returns exactly, so the remaining suffix stays possible. At the destination, every automorphism must preserve this last directed mark. It determines the preceding drawing by the same update. Thus each nonroot has exactly one incoming class. Depth falls by one at each parent lookup. This is a forest.

**Sufficiency.** At a reached nonroot drawing take the singleton reverse mark and apply its inverse. Repeat to the root. Read the recovered moves backward. This commutes with every relabelling and is unambiguous even when the source has many equivalent marks. A permitted outward hit pushes its actual mark, since the new table has that one inverse. A return pops it. Different children of one source cannot use the same proposal, and a parent mark cannot also lead to a child. This proves the invariant on every finite continuation without an execution clock.

**Symmetry accounting.** In common coordinates, for a qualifying edge on contact a from M to N,

$$\operatorname{Aut}(N)=\{g\in\operatorname{Aut}(M):g a=a\}.$$

Inclusion from left to right follows by undoing the fixed mark. Inclusion in the other direction follows by applying it. Therefore a shape v in a tree rooted at r contributes exactly $|\operatorname{Aut}(r)|/|\operatorname{Aut}(v)|$ distinct ordered histories from one fixed installation. Indeed all choices along the path are one orbit under the launch group, by these successive stabilizers. Different choices remain distinct in the current table because the reader recovers the full stack. The argument concerns histories labelled for analysis. It installs no physical addresses.

## Exactly how much is forced?

Order services by inclusion of reached positive transitions. A maximal service spans every vertex reachable along candidate arcs from the root set with arcs into roots deleted. Otherwise take the first missing edge on a path to an omitted vertex and attach its new endpoint. Conversely no arc can be added to a spanning forest without giving an extra parent or a cycle.

An arc $u\to v$ occurs in at least one maximal forest iff u is reachable without passing through v. Use a simple path to u, append the arc and extend. It occurs in all maximal forests iff it is the only such incoming choice for v. This is a criterion for a *particular* forward motion, allowing other internal assignments. For an undirected grant with both orientations possible, neither orientation can be individually forced. In fact the grant itself is optional. The two paths to its respective endpoints avoiding the other endpoint do not use that grant. After deleting both orientations, both endpoints remain accessible, hence so does every old vertex by following a suffix after the last use of the grant.

The [checker](forest.py) deletes each destination in turn and runs the reachability test. The larger initial graph of 1,242 shapes merely lists possible algebraic successors. Its 25,203 marked classes give 18,160 qualifying arcs before restriction to specific root sets. For these launches there are no candidate arcs from the reached set into a root.

| Launch set | Shapes per maximal law | Possible outward classes across laws | Reversible edge classes across laws | Unavoidable outward classes |
|---|---:|---:|---:|---|
| E | 502 | 8,817 | 4,410 | E opening |
| U | 781 | 13,311 | 7,371 | U matched opening |
| Both | 783 | 13,314 | 7,374 | Those two openings |

Thus **every other grant class can be omitted**, even under maximality. U's 32 ordinary opening hits are optional as a class. The eight directions of its four matching edges are forced under maximality. Maximality itself is an extra requirement of maximal opportunity consistent with recovery. Nothing in this inference makes one hit happen.

## Exact capacity trade

The two single-launch reachable sets intersect on exactly the 500 asymmetric shapes. E alone has the launch and one more nonrigid shape with symmetry orders 48 and 2. U alone has 281 further shapes with orders 128, 16, 4 and 2, occurring 1, 1, 9 and 270 times respectively. Along a path the symmetry group can only decrease. Once a rigid shape is reached, a nonrigid one cannot follow outward. The exclusive parts therefore have fixed owners.

For a joint maximal law let k be the number of asymmetric shapes assigned to E. The exact numbers of ordered reduced histories, one fixed installation per bank, are

$$N_E=25+48k,\qquad N_U=17\,577+128(500-k),\qquad 0\le k\le500.$$

Every integer split occurs. The `order` array in [the witness file](evidence/forest.json) gives a nested construction. Start with E's two private shapes. Take the first k entries for E. Each new shape has an incoming arc from the E region, and after each deletion U reaches its entire remaining region by breadth-first traversal within that region. The checker verifies these conditions at every index. Independent spanning trees in the two regions finish the construction. The extremes separately achieve 24,025 E and 81,577 U histories. One common decoder cannot simultaneously claim both maxima.

## Counting laws and pricing an unknown convention

For every nonroot use a row consisting of its candidate indegree on the diagonal and minus the number of arcs from each other nonroot predecessor in the corresponding column. Only the root-reachable graph enters. Its determinant counts spanning forests. To see this, expand each row as the sum of a unit vector minus its parent's unit vector, omitting a root parent vector. Multilinearity chooses one parent per row. A directed cycle gives zero by row dependence. In every other case, ordering from the roots gives diagonal entries one with all other entries strictly below the diagonal.

Order by decreasing stabilizer size. The diagonal blocks split further into connected components of arcs with equal stabilizer size. Such arcs go both ways by symmetry accounting. Each block is a symmetric graph Laplacian with positive extra diagonal terms at the entrances. It is positive definite because its quadratic form adds squared edge differences to weighted squares at entrances, at least one in every block. The product of block determinants is the answer.

[Exact code](det.cpp) uses symmetric elimination modulo independent primes below $2^{31}$, skipping a prime on any zero pivot. All intermediate products plus one residue fit in 64 bits. [Reconstruction](forest.py) verifies primality by trial division, combines residues until the modulus exceeds the product of the diagonal entries, a bound also given by counting all parent choices, and checks extra residues. The full integers are stored as decimal strings under `domains` in the data.

| Launch scope | Number of maximal laws, rounded | Bits to specify one |
|---|---:|---:|
| E | $9.86109649\times10^{602}$ | 2,004 |
| U | $4.49356954\times10^{917}$ | 3,049 |
| Joint | $5.05702813\times10^{917}$ | 3,049 |

The bits are exact for a fixed-length description selecting an arbitrary maximal law in that row before any launch in scope, so a common mathematical decoder can answer all future proposal tests. Two different forests differ at a first proposal along some path from one root, after a common history. Therefore no description can serve both. Index the finite family to attain the bound. This charges neither the implementation of the index decoder nor access to real operands. It is not a storage bound on the residents running a single fixed law.
