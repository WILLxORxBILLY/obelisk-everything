# When does a relationship become readable from inside?
### Causal Boundary Rigidity · The first common observation

Two partners can share a matching that neither can identify locally. In the six-occurrence conflict model, three alternating moves make it recoverable by both from their own endpoints alone. Four expose a binary geometric distinction even when names and the order of local snapshots are removed. These are statements of availability. They do not make an observer execute a decoder.

[Interactive experiment](index.html) · [Exact checks](verified.txt) · [Lean](First.lean)

## 1. The Six-Cycle Normal Form Theorem

**What is stipulated.** Take six occurrences and all fifteen perfect matchings. Superimpose two matchings, keeping doubled edges, and pair antipodes in each alternating cycle. This is a comparison rule on combinations. In the labeling tab of swap.py the result for distinct matchings is XOR and for equal ones it is the same matching. The checker verifies all 225 cases by following the cycles. Zero is only an auxiliary coordinate.

Adopt the earlier boundary experiment. Each party holds an unordered triple x of distinct matchings. Its public line D(x) is the set of three pairwise comparisons, the nonzero elements of a binary plane. Require the two planes to intersect only at zero. A compares all its entries with the unique element of x ∩ D(y), holding if absent. B uses the mirror rule. A conflict means applying both actions simultaneously with the old lines would violate disjointness. These register, admissibility and move rules add structure to the existence of perfect matchings.

**Claim.** The conflicts correspond bijectively to the ordered bases (a,b,c,d) of the four-dimensional binary vector space. Put p=a+b. Then

    x = {a,p,a+c}          y = {b,p,b+d}.

**Proof.** The planes L and M are complementary. A triple with public line L is a translate of its three nonzero points by the XOR of its entries, so its intersection with the complementary plane has at most one element. If x hits M at a, write x={a,a+u,a+v} with u,v independent in L. After A it becomes {a,u,v}, with line {a+u,a+v,u+v} missing M. The hit is still a, so A is an involution. Similarly for B. A conflict requires both hits. Write y={b,b+w,b+z} with w,z independent in M. The two updated lines can meet only at a+b, by uniqueness of the decomposition in L and M. They meet exactly when b is one of u,v and a is one of w,z. Rename the remaining two elements c,d. The converse follows by substitution. This gives 15·14·12·8 = 20,160 conflicts, all used below.

Define

    X₀={a,p,a+c}     X₁={a,b,c}     X₂={p,b,b+c}
    Y₀={b,p,b+d}     Y₁={p,a,a+d}   Y₂={a,b,d}.

Starting with A and alternating, direct substitution gives

| Vertex | Left | Right | Unique shared matching |
|---|---|---|---|
| h₀ | X₀ | Y₀ | p |
| h₁ | X₁ | Y₀ | b |
| h₂ | X₁ | Y₁ | a |
| h₃ | X₂ | Y₁ | p |
| h₄ | X₂ | Y₂ | b |
| h₅ | X₀ | Y₂ | a |

The next step returns to h₀. Starting with B reverses the walk. Every vertex remains a conflict. This gives an undirected hexagon before any trajectory is selected. The opposite vertex is intrinsically defined by the comparison graph. Choosing to visit it is extra.

## 2. The First Common Observation Theorem

The input ranges over all 20,160 conflicts. A local history contains only that party's successive triples, including holds. The word of moves is fixed independently of the input. No pivot signal, partner line, original basis, outside reference or chosen answer is given to the decoders. Endpoints are identified consistently through the run. A common fact is a deterministic function of the initial pair equal to a function of each local history separately, with certainty on every input. A decoder may use knowledge of the fixed experiment.

| Alternating moves from the initial configuration | Number of distinguishable common classes | Complete common record |
|---:|---:|---|
| 0, 1 or 2 | 1 | Constant |
| 3 | 15 | p |
| 4 or more | 210 | (a,b), for A first |

**Construction.** At three steps the two local intersections X₀ ∩ X₂ and Y₀ ∩ Y₁ are both {p}. This is also the original x ∩ y. At four moves the left reads a from X₀ ∩ X₁ and b from X₁ ∩ X₂. The right reads p from Y₀ ∩ Y₁ and a from Y₁ ∩ Y₂, whence b=p+a. All these intersections are singletons.

**Completeness.** Apply **Obelisk.recovery_iff_constant_on_fibres** to each local view separately. On the input set join states with equal left views or equal right views. A target is common exactly when constant on the connected components, by transitivity and the converse fibre test. Equivalently make a bipartite graph with the two types of view as vertices and one edge per input. Edge components give the same equivalence. First.lean proves the abstract criterion and the connected obstruction.

For zero through five moves, verify.py exhausts all ordered bases, constructs the two views, and traverses the components. It checks that each proposed label is consistent at every view vertex and that each label has precisely one component. The component sizes are respectively 20,160 before the third move, 1,344 at three, and 96 thereafter. It also verifies the three-step result with only the initial and final snapshots. This is a finite computer-assisted proof of maximality. No numerical search is used. From four moves onward each party has seen all three of its possible triples, so nothing later refines either view.

There is an independent argument for saturation. With a,b fixed, the two complete views are equivalent to c on one side and d on the other. Modulo span(a,b) there are three nonzero cosets. c,d may be any lifts of two different cosets. This is a six-cycle of cosets with each vertex replaced by four copies, still connected. Hence c,d supply no further common fact.

**Quantum reading.** In the coherent history encoding, each legal input is encoded as the product of its two orthogonal local history basis labels. The pair of histories includes the start and therefore distinguishes inputs. An observable recoverable on either side separately must be diagonal in the input basis. For any two different inputs at least one local history differs, so a matrix element of an operator on the opposite side vanishes. Diagonal entries must be constant on both view fibres. Conversely each component function has a diagonal representative on both sides. Thus the complete doubly accessible observable algebra is classical, of dimensions 1, 15 and 210 respectively. This assertion concerns coherent storage of basis histories, not a rule allowing arbitrary unknown quantum states to be cloned.

## 3. The Fourth-Move Bit Theorem

A shared matching is a relational object. Its name changes under endpoint relabeling. If a reported scalar itself must be invariant under simultaneous permutations of all six occurrences, no nonconstant common scalar exists through move three. The endpoint group acts transitively on matchings.

At four moves the two orbits of ordered distinct pairs are determined by whether a and b share an edge. The union of the matchings consists either of one doubled edge and a four-cycle, or one six-cycle. Within either class the alternating cycles can be matched by an endpoint permutation preserving the ordered colors. There are 90 ordered pairs of the first kind and 120 of the second. Therefore there is exactly one nonconstant common binary question up to complement, and every invariant common scalar factors through it.

Even move names and time order can now be dropped from the stored triples. On each side intersect the three distinct local triples in pairs. Both sides obtain the unordered set {a,b,p}. All three matchings share one edge in the first case, while in the second they are pairwise edge-disjoint. This follows by taking antipodes of the four- or six-cycle, or by the exact check. Each party can therefore answer using the unordered local collection. This bit contains no arrow of time.

**A necessary qualification.** Keeping only the abstract comparison table enlarges the symmetry group to include every invertible binary linear map, transitive on ordered distinct nonzero pairs. Then even this bit disappears. It uses the actual constituent pairs of the perfect matchings. It needs neither a physical embedding nor a metric.

## 4. The Excursion Theorem

For any predetermined word in A,B, let w be the number of distinct vertices visited on the six-cycle, including the start. The maximum common class count is 1 for w≤3, 15 for w=4, and 210 for w≥5. The walk visits a connected arc until it covers the cycle. Repeated visits at known positions add no information. Reordering the snapshots by position along this arc preserves their fibres. Changing the anchor to the first endpoint of the arc permutes the full input set because the moves are bijections. Interchange roles if needed. The alternating table now applies. Infinite walks have the same classification by their finite set of visited vertices.

For w=4 the revealed matching belongs to the endpoints of the explored arc. Only when an endpoint is the initial vertex does this automatically identify the original shared matching. The word ABA or BAB achieves that case. The four-move invariant bit is the same anywhere on the hexagon.

The schedule A,A,B,B repeated forever moves both partners infinitely often, yet visits only h₀,h₁,h₅. The checker also verifies this connected obstruction directly. In contrast, forbidding immediate reversal on this degree-two graph forces traversal and thus joint readability. Non-reversal is a sufficient added rule. It is not implied by pairing. Input-dependent schedules could themselves disclose information and are excluded here.

## 5. The Four-State Trace Theorem

For a three-move crossing retain a local summary of the initial triple alone and the full final triple. Intermediate snapshots are unavailable. Both partners can recover p with a four-symbol summary each. Fewer cannot suffice, including pure or mixed quantum messages with no prior side resources and exact readout.

The final triple t is C_p(x), comparing every initial entry with p. It can have three possible predecessor triples C_q(t), one for each q in t. Each alternative requires a different answer. By **Obelisk.recovery_iff_constant_on_fibres**, a valid summary must separate such predecessors, and separating them suffices. The exact checker finds that the 420 possible local triples split into 105 disjoint four-cliques of conflicting predecessors. Within each clique every vertex can follow the other three. First.four checks the reduced lower and upper bound on one such clique. A local enumeration inside each clique attains four. For a quantum summary, any two adjacent inputs must permit opposite certain answers to a binary test grouping the possible results at a common final triple. Their supports must therefore be orthogonal. Four orthogonal supports suffice.

**Exact vector covariance.** With a single honest unitary endpoint representation R and c(gx)=R(g)c(x) on unit vectors, the minimum becomes 9. Requiring an invariant pure ready vector inside that same carrier raises the minimum to 10. These statements do not cover covariance only up to phases. A fixed ready vector need not be orthogonal to written states.

Here are the character certificates. A four-clique needs four orthonormal vectors. For its stabilizer H their span is the permutation representation on the clique. Conversely an embedding for one representative per orbit transports to all cliques by R, independently of transport choice. There are two orbits. For the 90 cliques the order-eight stabilizer swaps two pairs independently. Its required module is two trivial copies and the two independent swap signs α,β. For the 15 cliques the order-48 stabilizer acts as all of S₄, requiring a trivial copy and the three-dimensional standard representation.

    S₆ degrees        1 5 5 9 10 1 5 5 9 10 16
    H₈ trivial        1 1 2 3  0 0 1 0 0  1  2
    H₈ α              0 1 0 1  2 0 0 1 1  0  2
    H₈ β              0 0 1 1  1 0 1 0 1  2  2
    H₄₈ trivial       1 0 1 1  0 0 0 0 0  0  0
    H₄₈ standard      0 0 1 1  0 0 1 0 0  1  1

For verification, reprs.py uses 1, the standard character a, the matching character minus 1+d, d=Sym²(a)−1−a, and ∧²(a), followed by their sign twists and the product of the second and third minus the sign twist of d. The checker verifies orthonormality and positive degrees with squared sum 720. These virtual characters are therefore the full irreducible list by character orthogonality. The table is obtained by averaging restrictions against the specified H characters. No combination of dimension below nine contains both swap signs. The first degree-nine module suffices on both orbits, with a trivial summand needed for readiness. A controlled covariant write from an invariant ready vector exists by extending the isometry on the ready subspace to the complement, whose representation is unchanged up to equivalence.

## 6. The Order-Blindness Theorem

This finding does not decode who moved first. Return to the earlier promise of the 10,080 marked states on the cycles with two antipodal anonymous blanks. A blank is fixed by some role exchange combined with an endpoint permutation. The earlier order label is the side of the edge from the unique adjacent blank. Use complete local histories of a fixed alternating walk. The checker obtains 180 common components of size 32 with 16 of each order, and 120 of size 36 with 18 of each order. By **Obelisk.recovery_iff_constant_on_fibres** no common decoder recovers order. With uniform marked inputs every common record is statistically independent of that order. Individual local guesses need not be equally bad. The previous clean observation theorem prices a different demand.

## 7. The Silent Realization Theorem

There are three logical levels. A common matching exists at the start. The antipodal comparison makes it a function of either local endpoint history. Writing the result into a pointer is a further operation. No first write follows from existence.

Indeed a stationary configuration preserves every pairing and permits a constant blank register. Even if the two moves are made available and both must occur repeatedly, the backtracking schedule above prevents any nonconstant common history value. Even if traversal is required, retaining only the instantaneous triples leaves the original connected obstruction at every tick since the fixed word permutes the conflict set. For a positive implementation after traversal, keep the four-state trace and reversibly control a blank pointer by the unique compatible matching. One may instead keep the three distinct local triples and evaluate the invariant edge test. These are finite local mechanisms once the required histories and operations are present. Neither is forced by the comparison rule.

### Verification

Run sh replay.sh inside First in the extracted directory. Python uses exact finite enumeration and the standard library. Lean 4.36.0 checks the common-fibre characterization, the connected obstruction, the intersection decoder lemma and reduced four-state price. The basis normal form, orbit arguments, quantum statements and reduction of arbitrary walks are written proofs with supporting finite checks. No claim of historical priority.

## 8. The Public-Line Theorem

The name “public line” in the move definition refers to the interface used by the gate. Giving the observers those lines as visible records is a different boundary. Count candidates for the specific original shared matching p from the public transcript alone. Initially there are nine candidates a+b, since a and b range independently over the three nonzero points of the two complementary planes. After A, the new left line is {a+b,a+c,b+c}. Projection along the old left plane onto the old right plane identifies a. The other components identify the unordered pair {b,c}, leaving two possibilities for p. After B, the new right line {b,b+d,d} intersects the initial left line only at b. This fixes p and also d by projection. Thus two moves identify the entire ordered basis. The enumeration confirms 560, 5,040 and 20,160 public transcripts at the three horizons. By **Obelisk.recovery_iff_constant_on_fibres** the exact extra classical alphabet for recovering p from each of these public records has size 9, 2 and 1 respectively, indexing candidates within each fibre. If local histories are also supplied they cannot reduce the two-move common threshold for p. With public lines and the left triple, interchanging b and c preserves all left readings through the first A move while changing p. The public lines themselves are already nonconstant shared facts at step zero.
