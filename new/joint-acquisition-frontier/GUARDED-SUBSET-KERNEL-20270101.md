# All-size guarded grade and signed kernel reduction

Extends [Entropy 42 Hinge](https://github.com/WILLxORxBILLY/obelisk-everything/blob/347f9d2ee272213deb9ced37c97aefb6d76c49f2/new/entropy-geometric-frontier-20261228/centre/hinge/Hinge.md) beyond its four-actor example, independently of the fixed-quota controller. **Contract changes:** all n guarded calls are total on the target value (miss unchanged); no historical quota or E opportunity is imposed. Distinct actor comparisons equal one, each self-comparison vanishes, actors independent as profile vectors, and the relative signed cocycle is the published inversion rule. These are hypotheses; no new actuator, occurrence, probability or physical geometry.

## 1. Grade action is a subset action

Write N=n+1, star for extra index, initial positive guard set P of size p, 1≤p≤N−1. Let M be actors used oddly on hits. Current guard of j is 1_P(j) XOR (|M| mod 2) XOR 1_M(j). Define S=(M △ P), adding star iff |M| is odd. At the initial state S=P; a hit swaps membership of j and star, a miss leaves both unchanged. Consequently S always has p members. Conversely each p-subset determines M, including consistency of star. All total guarded calls act exactly as star transpositions on p-subsets, generating S_N. The action is faithful because a permutation fixing every p-subset fixes the intersection of all p-subsets containing each vertex. Hence the number of grade states is binom(N,p), while the number of possible grade transformations is N!.

Grade-only reusable partitions are just equality and the indiscrete partition, except when N=2p, where complement pairing is additionally possible. Proof: invariance under S_N means merging one pair at distance r=|A−B| merges all pairs at that distance. If they are not complementary, choose x∈A,y∉A that are both in B or both outside B, possible unless A=B or A,B complementary. Then A and A−x+y have the same distance from B. Their merger forces all adjacent pairs merged by symmetry; the subset exchange graph is connected. Complement pairs form an invariant partition when sizes permit. This is an explicit limitation on reusable coarsening, not a claim that the original primitives dictate the entire action menu.

## 2. General signed kernel

Let b be the paid inversion parity. Gauge it by adding Σ_{i∈M} |{j∈P:j>i}| mod 2. Take star last in the ordered vertices. On a hit, the increment of the gauged bit equals the orientation change of the ordered subset under swapping star and actor; on a miss with both in S, the orientation changes sign but the actual bit does not. On a miss with neither in S, neither changes. This follows directly from the count of occupied ordinary positions above the actor.

For a word whose permutation is identity, track the original tokens at the swapped positions. Let k_{uv} count direct swaps of original tokens u,v modulo two. Each token moves into or out of the star at every participation, so its total incidence is even. Total edge parity is even because the permutation is identity. Thus k belongs to the binary space K of even-edge, even-incidence subgraphs of K_N. On any initial p-subset S, its final signed change is Φ_p(k)(S)=Σ_{u<v∈S} k_{uv} mod 2, by cancelling the ordinary orientation transports around the loop.

Conversely the eight-letter loop ABACABAC (three distinct actors) is identity and its original-token swap support is the four-cycle {A-star,B-star,B-C,A-C}. Conjugating by a star word giving any desired permutation moves that four-cycle; the conjugation and its inverse cancel their own original-token swap parities. Every four-cycle is attainable. For N≥4 these span K: triangles through a fixed vertex span the cycle space (one per edge among other vertices), and its even-edge subspace consists of even sums of triangles. Pairs sharing an edge are four-cycles, and the graph of triangles through a fixed vertex with such adjacency is connected, so every even sum is generated. For N=3 the even-edge space is zero. Thus the exact signed kernel is im Φ_p, dimension r. The full signed transformation group has N!·2^r elements.

## 3. Closed rank for every N≥3

Set D=N(N−3)/2=dim K. For p=1 or N−1, r=0 (no internal edges, or complement: even degrees imply cut parity zero, and even total edge count identifies sums in complementary subsets).

For 2≤p≤N−2 the following table gives the nullity D−r:
| Conditions | D−r |
|---|---:|
| N odd, N=1 mod 4 and p=0 or 1 mod 4 | 1 |
| N odd, all other cases | 0 |
| N even, p even | 0 |
| N=2 mod 4, p=1 mod 4 | N−1 |
| N even, p odd, remaining cases | N−2 |

**Derivation.** Suppose Φ_p(k)=0. Compare subsets T∪{a} and T∪{b}, with T any (p−1)-subset outside a,b. Then Σ_{i∈T}(k_{ia}+k_{ib})=0. Since 1≤p−1≤N−3, exchanging one member of T proves k_{ia}+k_{ib} is constant in i outside a,b. For p even, p−1 odd forces that constant zero, so all edge coefficients are one common c. Such a constant nonzero graph belongs to K iff N=1 mod4; it vanishes on p-subsets iff p=0 mod4. For p odd, the constant condition implies k_{ab}=u_a+u_b+c: fix reference vertex r; on other vertices define u_a=k_{ra}; for a,b different from r, the quantity k_{ab}+u_a+u_b is constant using the constant-column-difference condition; adjust u_r=c. Representation has only the common shift of all u as redundancy. Degree equation is (N−2)u_a+Σu+(N−1)c=0. If N odd, all u equal, hence again a constant graph; it is in K iff N=1 mod4 and vanishes on p-subsets iff p=1 mod4. If N even, degree forces c=Σu. Total edge parity becomes (1+N/2)c=0 mod2. On odd p-subsets the cut part vanishes, leaving binom(p,2)c; this vanishes iff c=0 or p=1 mod4. Thus one parity constraint on u unless N=2 mod4 and p=1 mod4, after which quotienting by common shift gives the indicated N−2 or N−1 dimensions. Conversely every such graph satisfies all equations, proving exactness.

For the actual N=5,p=2, grade states=10, r=5, signed group=120·32=3,840, recovering Hinge exactly. For N=8,p=3 there are 56 grade states, r=14, group size 8!·2^14. No enumeration of the group is necessary to compute these numbers. For general inputs the closed formula depends only on two integers rather than factorially many transformations. This is a reduction for the declared algebraic class; not a claim of efficient exact synthesis for arbitrary words, physical availability or a new general theorem in permutation group theory.

## 4. Replay

[Exact JS replay](guarded-subset-kernel.cjs) constructs four-cycle images and computes their ranks by bit elimination over F2 for all 65 pairs N=3..12, 1≤p≤N−1. It independently checks the actual guard and gauged sign formula for all tested initial P, subsets and individual generators through N=8. [Output](guarded-subset-kernel-replay.json). Ran in V8 with a strict assertion shim; no new native .obl or Lean run. This is a distinct total-call result; do not replace the 60/85 fixed-quota prefix partition with the binomial grade count.

Next: use existing native `compile`, `reuse`, and signed comparison on the actual N=5 gate, then construct explicit all-size parameterized forms and use the rank formula alongside the shortest-relation theorem of Review Symmetry and Entropy Papers. For the fixed-quota exact two-sided contract, two equivalent nonempty fragments necessarily have identical total length because their histograms agree; shorter replacements require a differently declared observable/menu, or lowering the computation that tests/implements the same update rather than deleting paid actor occurrences.
