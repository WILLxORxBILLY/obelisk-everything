# The Five-Vertex Minimum and the Paley Direction Bit

[Interactive cycles](cycles.html) · [Single-file Lean proof](Reduction.lean) · [Axiom audit](axioms.log) · [Receipts](receipt.json) · [Census](census.py) · [Witness tables](witnesses.json)

**The answer depends on which symmetries the continuation must respect.** The exact `ThreeWitnesses.Law` has minimum 5. Requiring covariance under the entire graph automorphism group raises the minimum to 17 in the exhaustive search. The stronger minimum and uniqueness up to isomorphism follow from the census. The five-vertex minimum is a kernel theorem.

## The Five-Vertex Minimum Theorem

A legal ordered contact x,y receives the shared answer F(x,y) = F(y,x) adjacent to both endpoints. The graph is undirected and loopless. For each pair of ordered contacts some graph automorphism carrying one to the other must also carry the rule. Quantification over *all* automorphisms appears separately in `Paley17.anonymous`. The previous source has been preserved as a byte-exact prefix of Reduction.lean.

By `ThreeWitnesses.dichotomy`, failure of the return law supplies three distinct common neighbours on any active edge. Together with the endpoints these give five distinct vertices. On the complete graph modulo 5 use F(x,y) = 3(x+y) modulo 5. Every map t ↦ x+(y−x)t for x ≠ y is invertible and preserves the rule. These maps send (0,1) to every contact. At pivot zero the cycle is 1 → 3 → 4 → 2 → 1. There are exactly three common neighbours per edge. See `Minimum.check`, `Minimum.law` and `Minimum.absoluteMinimum`.

The affine choice is real extra structure on K₅. The graph alone permits any permutation of the other three vertices while fixing 0 and 1. In particular swapping 2 and 3 moves the prescribed answer 3. That distinction explains why 5 and 17 can both be meaningful minima.

## The Finite Cycle Census

Local period keeps the pivot y fixed and updates x to F(x,y). Moving period iterates (x,y) ↦ (y,F(x,y)). These are the possible non-returning **connected** cases through 17. Every row has exactly three common neighbours per edge. Labels in the interactive five-vertex example use the census coordinates, which differ from the modular chart in the proof.

| Connected vertices | Degree | Local cycle lengths at one pivot | Moving period | Graph symmetries | Rule-preserving symmetries |
|---:|---:|---|---:|---:|---:|
| 5 | 4 | 4 | 4 | 120 | 20 |
| 9 | 6 | 6 | 9 | 1296 | 54 |
| 15 | 8 | 4 + 4 | 12 | 720 | 120 |
| 17 | 8 | 8 | 8 | 136 | 136 |

In the returning branch every local cycle has length two and every moving cycle has length three. The table makes no classification claim above 17.

**Exact sizes 6–16.** With isolated vertices allowed, the five-vertex example occurs at every size by padding. For 6–8 the only period pair is (4,4). For 9–14 add (6,9). For 15–16 add (4,12). Every nontrivial component must have the same law up to relabelling by ordered-contact transport. With no isolated vertices one must take identical copies, so the component size must divide the total. With connectedness required only 9 and 15 survive in this interval.

### Why the search covers the space

1. Restrict to a connected component with edges. Transport makes its degree k uniform. The three-witness result and the cap give exactly three common neighbours. Every neighbour graph is therefore cubic, so k is even and at least four. The union of the endpoint neighbourhoods has size 2k−3, bounded by n. For n ≤ 16 this gives k ≤ 8. For 17 the additional possibility k = 10 would give equality. Then no third vertex can miss both endpoints of an edge. Nonadjacency including equality is transitive, giving a complete multipartite graph with parts of size 7, impossible on 17 vertices.
2. At a pivot the response is a permutation. Its image is nonempty and invariant under the stabilizer transitive on neighbours. All cycles have a common length at least three. Of the three edges incident to a vertex in the neighbour graph, two are its forward and backward cycle edges. The third is a perfect matching. Indeed every triangle is selected by exactly one of its edges. Two sides choosing it would force a return. The number of triangles equals the number of edges by triple incidence. The matching pairs u,v precisely when F(u,v) is the pivot.
3. Canonically number the cycles, enumerate every disjoint matching, and quotient by the permutations commuting with the cycles. Reject nontransitive local symmetry groups. A disconnected cubic link on at most eight vertices must be two K₄s. In that case each vertex lies in exactly two maximal K₅s and each edge in exactly one. Join two cliques when they share a vertex. This simple graph is 5-regular and triangle-free, since a triangle would give three pairwise adjacent shared vertices in different cliques, contradicting the link split. It needs at least 10 nodes by disjoint neighbourhoods of adjacent nodes, hence at least 25 edges, one per original vertex.
4. For a connected link a symmetry preserving its directed cycles and matching and fixing a single neighbour fixes the entire link by propagation. Its order is therefore at most k. The pivot stabilizer induces a transitive subgroup, so it induces the entire group of order k. Vertices outside the closed root neighbourhood have incidence subsets on the link. Their multiset must be a union of full subset orbits with multiplicities. Each link vertex needs k−4 external incidences. `multis` fills this budget and allows empty subsets for more distant vertices.
5. `graphs` completes the external rows in all ways consistent with degree k, three common neighbours at settled edges, and connectedness. Any previously placed neighbour already has a complete row. For each completed graph `laws` transports the local pattern to every neighbourhood in every distinct way. At a shared edge the two local triples (successor, matching partner, predecessor) must have equal first entries and exchanged last entries. This follows from the unique selector of each triangle. Thus the constraint removes no admissible law.
6. A proposed transport of one ordered edge determines the map everywhere via reversal, successor, predecessor and matching. `transport` tests this for every destination. [A separate audit](audit.py) enumerates plain graph automorphisms by adjacency-preserving bijections and filters them by the answer table. It checks every survivor, every cycle and all ordered contacts. The nine-vertex case has two surviving labelled presentations. They contribute the same period pair. Only one 17-vertex presentation survived the canonical search. [The audit log](audit.log) supplies the explicit relabelling to the Paley midpoint table.

For every smaller survivor the ordered-edge stabilizer of the **whole graph** fixes no common neighbour, ruling out any fully anonymous selection on that graph. At 17 the survivor is isomorphic to Paley-17 and its rule is fully covariant. Hence full anonymity together with the original hypotheses gives a unique minimal active graph and rule up to relabelling. Minimal size by itself would not imply uniqueness. This conclusion uses the exhaustive Python proof and the kernel-checked Paley construction.

## The Stripped-Hypothesis Theorem

| Hypothesis removed | Retained conditions and outcome |
|---|---|
| Ordered-contact transitivity | Even full anonymity fails to force return. In triangles 012, 013 and 245 choose 2 on edge 01, and use the unique answer elsewhere. At pivot 0, 3 → 1 → 2. Every edge has at most two witnesses. See `Rival`. |
| Equality of the two ordered answers | On K₄ an oriented tetrahedron gives a transitive, legal rule. The answer completes (x,y) to an even permutation (x,y,z,w). Reversing the edge exchanges z and w. At pivot 0, 1 → 3 → 2. See `Stripped.tetra` and `tetraTransport`. |
| Symmetry of adjacency | If the output still belongs to the incoming neighbours of the pivot, the legal outgoing edge and its reverse transport to every edge. Symmetry follows in `Stripped.reverseEdge`. If only the literal remaining fields of Law are kept, the directed four-cycle with F(i,i+1)=F(i+1,i)=i+2 has zero common outgoing neighbours. It breaks the equation but leaves the arrival domain. See `Directed`. |
| Full graph covariance | Retaining the law-preserving transitive subgroup gives K₅. The original Law already uses this weaker condition. |

## The Direction Repair Theorem

On Paley-17 the graph chooses the forward value by the unique two-square candidate. At a visible pair the inverse at the same pivot is 2x−y modulo 17. It is covariant too, but asymmetric in the participants. Reversing a fixed-pivot step and walking the moving orbit are different tasks.

There is a stronger obstruction than failure of the midpoint. For **any** static shared legal rule with local involutions the ordered contacts form cycles of length three under the moving step. The 136 ordered Paley contacts cannot partition into triples. `EdgeCount.impossible` proves this even if every vertex can be named and covariance is discarded.

An involutive extension is possible when the state includes a mode. It advances by the midpoint in forward mode, uses the inverse in reverse mode, and flips the mode after each operation. The state transition squares to the identity. For any implementation with a chosen forward start state at every arrival, the landing from its predecessor and the forward start at that same visible arrival must differ. Otherwise the next step would be both forward and backward. `Direction.liftLower` and `liftUpper` prove sharpness at every arrival.

## Verification boundary

The [Lean file](Reduction.lean) contains the original 35 proofs and 22 new theorems. The 57 axiom audits plus Recovery permit only propext, Classical.choice and Quot.sound. The minimum under Law, stripped examples, Paley construction, counting obstruction and exact bit result are kernel checked. The connected census, its stronger anonymity minimum and uniqueness are computer-assisted with the argument above. The [copied prior study](prior/) replayed against its checksums. No Lake build was used.

The local finite_model operation enumerates bounded expressions, with at most 4096 assignments and 512 admitted rows. The graph enumeration is performed by the symmetry-reduced Python search. The 23 finite_model checks separately test every ordered pair on the padded five-vertex family at each size 5–16 and each allowable component/copy count for 6–16. They are checks on the specified domains, not an independent all-graphs solver. The latter pass finds that local period four alone first fails to determine the moving period at size 15.

The local recovery, composition and memory results and the native comparison, finite and group_curvature inputs and responses are in [runs](runs/). Each of 13 native calls was rerun with its returned SHA-256 as expected. Native comparison reproduced all adjacency rows. The cyclic period groups C₄, C₆ and C₈ all reported flat_possible false. These are supplied cyclic composition tables, so that curvature result does not certify a graph minimum. The composition test supplies unsigned distance on C₈ and shift by one. Five initial observation classes refine to eight, as distances of +1 and −1 cease to agree after a forward shift. Memory distinguishes all 16 lifted states when arrivals are visible and only one class when every observation is constant.

Run `shasum -a 256 -c SHA256SUMS` for the frozen package or `sh verify.sh` for full reproduction in the study directory with the shared cache and read-only engines. The [interactive comparison](cycles.html) uses actual link edges with schematic layer positions. Node checked transitions, cycle lengths and lifted returns, without a browser rendering test.

## 1. What the record forced

With a visible pivot and a shared covariant rule transitive on ordered contacts, at most two common neighbours force local involutions. Three permit failure on five vertices. At Paley-17 the visible graph already forces the forward answer under full covariance and sharedness.

## 2. What it did NOT force

The record does not select the affine law on K₅. On the six-mark rival the two arrivals 3 and 2 at pivot 0 both give 1. On Paley-17 the same visible pair (9,0) gives 13 under the forward request and 1 under the inverse request. Any static degree, triangle, radius-two or even entire graph profile is identical on these two inputs. The model supplies the demand, the graph and the allowed symmetries. No static shared involution exists on this graph.

## 3. Exact minimum repair

Directly by `Obelisk.recovery_iff_constant_on_fibres`, with the pair visible a forward-only query needs zero extra bits. For either-direction requests the record must distinguish two modes, and the mode itself attains one bit. The lifted dynamics retain exactly that distinction. They change the state and relax sharedness in the inverse branch. With only the pivot visible and a forward mark demanded, all eight arrivals must instead be separated, costing three bits in a supplied local code. The rival's ambiguous arrivals require two labels to recover which of the two arrived. For the size-15 period collision, connected K₅ copies and the 15-vertex component have local period four and moving periods four and twelve. One binary component-type label suffices and is necessary on that fibre.

## 4. Next foundational reduction

Classify which graphs admit a shared local involution after full anonymity is dropped. This is exactly the existence of an edge partition into triangles, by assigning each edge the third vertex of its triangle in the converse direction. Then ask which such partitions are fixed by the graph symmetries. This separates the combinatorial obstruction from the information needed to choose a partition.
