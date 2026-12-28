# What three observers can jointly know

[Overview](Synthesis.md) · [Interactive table](index.html) · [Finite replay](join.log) · [Independent proof review](lanes/Review.md)

## The Three Records Theorem

Let V be a finite nondegenerate alternating space over the binary field. Allow every nonzero direction, repetitions and the empty word. For a scheduled list of actors w, apply the native turn x ↦ x+B(x,a)a in chronological order. Ask three observers for the action g on every input, the first-firing function m on every input, and the parity ℓ of the number of active turns on every input. The last observer reads the literal schedule before any quotient that identifies crossings. A crossing is equality of endpoints and need not preserve this observer.

Set S equal to the span of the scheduled directions. The exact feasible region is

    g symplectic,  im(g−I) ⊆ S,  m(x) = 1[x ∉ S⊥].
    When B vanishes on S × S, ℓ(x) = B(x,gx).
    Otherwise ℓ(x) = B(x,b) for an arbitrary b ∈ S.

These conditions are necessary and sufficient. In particular, given g and m, the missing parity function needs zero extra bits in the first case and exactly dim S bits in the second. The jump includes the radical of S, even if the restricted alternating form has rank only two. The cost concerns a reusable record supplied before x is chosen. One observed execution returns one parity bit.

### Proof of the endpoint condition

Every increment lies in S and all turns preserve B. Conversely put R=im(g−I)=Fix(g)⊥ by invariance and rank-nullity. If some x has B(x,gx)=1, left-compose g with the turn along a=gx+x. This fixes x while retaining all old fixed vectors and thus reduces the moved rank. If B(x,gx) is identically zero, polarizing gives g equal to its symplectic adjoint g⁻¹. Therefore g fixes R pointwise. If R is nonzero, select a nonzero a in R. Then h=T_a g retains the old fixed vectors and B(x,hx)=B(x,a) for every x. Nondegeneracy permits the preceding reduction for h. This decreases rank below the initial rank while using only directions in R. Induction, reversing the factors, constructs g. Consecutive doubled basis directions of S enlarge the scheduled span to exactly S without changing g or ℓ.

### Proof of the two other records

Until the first firing the input is unchanged. Hence m(x) is the OR of the original pairings with all actors, as in [First Mark](../port-holonomy-3e80/Proof.md). Its zero set recovers S by taking the perpendicular again. The zero input may be omitted because its answer is known.

Each individual firing bit is B(x,g_prefix⁻¹ a). Prefixes and inverses preserve S. Summation gives a linear functional represented in S. If S is totally isotropic, every firing is evaluated on the original input and

    B(x,gx) = Σ B(x,aᵢ)² = ℓ(x).

Otherwise choose b in S outside the radical and a in S with B(a,b)=1. The chronological loop [b,a,a+b,a] is an identity by F19. Its four input-direction readings are b,a+b,b,a pulled back to the original coordinates, so its active parity is B(x,b). For a radical vector b, take a nonradical c and concatenate the loops for c and c+b. They realize b. Prepend any such loop to a baseline word of exact span S. The endpoint and every first mark are unchanged. The 2^dim S resulting functions are distinct by nondegeneracy. Apply Obelisk.recovery_iff_constant_on_fibres to a representative for each function. An auxiliary label must be injective on this fibre. Coordinates of b in a basis of S attain the lower bound.

### How composition works

For u followed by v, the joined record updates by

    (gᵤ,Sᵤ,bᵤ) ⋆ (gᵥ,Sᵥ,bᵥ) = (gᵥgᵤ, Sᵤ+Sᵥ, bᵤ+gᵤ⁻¹ bᵥ).

This supplies an actual summary algebra for arbitrary continuation. Under all F19 replacements, g and S are invariant. b need not be. In the old eleven-actor clock menu each active turn flips the old clock C, so ℓ(x)=C(x)+C(gx) even for a nonisotropic S. That restricted menu is a counterexample to silently dropping full availability from the theorem. The earlier [crossing theorem](../clock-standing-3e80/Proof.md) and [port theorem](../port-holonomy-3e80/Proof.md) are compatible under their respective observation rules.

## The Two Parities Theorem

The [fixed-cut construction](../joint-29199/Result.md) supplies unordered contacts. Now allow ordered swaps along a connected simple graph on k≥2 positions, starting with a distinct token at each position. Edges may repeat. P is the partition into components of used edges. We require the used support to connect the block. This can always be arranged by appending twice each edge of a spanning tree. Fix an arbitrary endpoint permutation σ sending initial tokens to positions.

T is the XOR of the pairs of fixed positions used. L is the XOR of the pairs of moving tokens exchanged. Both are even subsets. For a binary assignment x, the fixed-cut parity is x·T, and the parity of actual binary changes under the swaps is x·L. The first positive test agrees in both models, since before it the binary assignment has not moved. The retained span of the edge vectors is precisely the direct sum over blocks of the even-weight subspaces. A tree produces every endpoint pair by summing the intervening path. This identifies the span with P for this domain. The binary pairing is the ambient dot product on even edge directions. For even k its restriction can be degenerate, so the following argument uses permutations directly.

* On a bipartite block with coloring c, Lᵢ=c(i)+c(σ(i)). T ranges over exactly the even subsets satisfying c·T=parity(σ). There are 2^(k−2) possibilities.
* On a nonbipartite block T and L independently range over **all** even subsets. There are 2^(2k−2) possibilities.

**Proof.** Every edge toggles the color of both participating tokens in the bipartite case. Each step also contributes one to the static shore sum, whose parity is determined by the sign of σ. For either graph, two incident edges a,b yield a six-step loop (a,b)³. It returns every token, changes T by a+b and leaves L unchanged since each of three tokens moves four times. Connectivity of the line graph generates all even-cardinality edge subsets this way. Their boundaries are exactly the allowed changes of T. To see this, any even vertex subset is the boundary of some edge subset by path pairing. In a bipartite graph its edge-count parity is prescribed by the shore sum. In a nonbipartite graph adding an odd cycle can switch that parity at fixed boundary.

In the nonbipartite case compare one edge of an odd cycle with the same transposition implemented by swapping along the complementary path and back, omitting the last edge on the return. The path has even length. The two endpoint tokens travel that even distance, every other moved token moves twice. Appending the direct edge therefore gives a loop toggling L on exactly the two endpoint tokens. Conjugation by graph swaps transports that pair to any token pair, since connected graph swaps generate every permutation. Correct the static mask independently using the six-step loops. Prepend these loops to any baseline word and add doubled edges for connectivity. The argument factors over components, with isolated positions contributing one option.

### Smallest separation

With three positions, let a=AB, b=BC, c=AC. The word b,a,c,a fixes all tokens. Its fixed parity is a and moving parity is b. All 16 combinations occur at the identity endpoint with the same connected support partition. Keeping either mask loses exactly two bits of the joint target. Keeping neither loses four. On the path AB,BC only, the identity endpoint permits two static masks and one moving mask. The [interactive replay](index.html) shows all 16 triangle histories. The [integration note](lanes/Graphic.md) relates them to earlier return models.

## Evidence levels

[Bridge.lean](Bridge.lean) checks the chronological triangle truth table, agreement on first activity, the discrepancy calculation and injectivity criterion against Obelisk.Recovery. [Join.obl](Join.obl) checks 60 endpoint equalities on ten basis directions. [Triangle.obl](Triangle.obl) checks cross-mask failure and the even-mask decoders. [Core](receipts/triangle.out.json) checks exact repair minima. [join.py](join.py) enumerates all reachable triples in dimensions 2 and 4 and tests constructive identity fibres through dimension 10. Dimension 4 has 67 spans, 720 endpoint maps, 1,711 attainable pairs and 17,911 triples. The rank-ten witness list has 1,024 distinct corrections checked on the ten input basis vectors. Core checks ranks through nine within its 512-row limit. [graphic.py](graphic.py) exhausts 43 connected simple labelled graphs on two through four vertices, plus the five- and six-cycle controls, including each reachable permutation and both masks. The two general proofs above are written mathematics. No claim of external priority is made.

## The Permission Theorem

Keep the binary alternating model above, allow arbitrary repetitions from a fixed menu M, and condition on an attainable scheduled span S. Restrict the menu to M ∩ S. Let K consist of the parity vectors b of all identity words in that restricted menu, including the empty word. For every attainable endpoint g at S, the possible b form a single translate of K. The exact supplementary memory for parity is dim K bits, independent of g.

**Proof.** Identity words add their vectors by the composition rule, so K is a binary subspace. Take a reference word v with the required endpoint and exact span. For any competing u, follow u by the reversal of v. It undoes the endpoint and contributes the same ticks as v on each original input, since each reversed turn has the same activity at either end. Thus bᵤ+bᵥ belongs to K. Conversely any identity word can precede v without changing its span or endpoint. By Obelisk.recovery_iff_constant_on_fibres distinct vectors in this translate need distinct supplementary records. Coordinates of the difference from the reference attain the bound. If S varies, use the largest such dimension with the known S as side information. This is a terminal decoding cost. It does not by itself bound the work space of a streaming implementation.

A finite computation needs only one reference word per reachable endpoint. From each g append each admitted actor and compare the resulting parity vector with the reference vector for the resulting endpoint. Those differences lie in K. Along an identity word the differences telescope because appending an actor contributes a bit function determined entirely by the previous endpoint. With the empty reference at identity their sum is exactly the word's vector. Thus these differences span K.

### Equal endpoint groups can have arbitrarily different history costs

Take n mutually orthogonal symplectic planes with bases pᵢ,qᵢ. Admit both basis actors in each plane and also pᵢ+qᵢ in exactly r selected planes. Condition on full scheduled span, obtainable by doubling all basis actors. Every menu realizes the same 6ⁿ endpoints. On each plane the two basis turns generate all permutations of the three nonzero vectors, and the third is already a conjugate. Every menu also gives precisely the same first-mark function at full span.

In an unselected plane a linear functional taking value one on both basis actors counts active turns by endpoint difference. In each selected plane the four-turn loops from the Three Records Theorem independently realize every parity vector there. Orthogonality prevents interference. Hence **exactly 2r bits** are needed for every endpoint. At fixed endpoint group and full first-mark record, the gap between the two extreme menus grows as 2n bits, or a factor of 4ⁿ in exact auxiliary alphabet size. No quantum dimension claim is involved.

[Finite check](menus.py) uses path-adjacency masks (1,2) and (5,8) for the planes. [Exhaustive closure](menus.log) gives 36 identical endpoint maps across all three menus, with 1, 4 and 16 parity profiles per map. [Core](receipts/menus.out.json) verifies the minimum number of coordinate probes on the identity fibres. Full span can always be padded as above. These profiles refer to literal turns, before enforcing any crossing equivalence.
