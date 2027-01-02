# When the optimized sign has to travel

The [original-eight live addendum](https://github.com/WILLxORxBILLY/obelisk-everything/blob/bef1b7a27f7d4b98d89b624a8b63f7fe6eb1a231/new/joint-acquisition-frontier/MASTER-II-LIVE-ADDENDUM-20270102.md) prices a bank of character pairs with covariant relabelling. Its operator service tests translations alone. We extend it in two directions. We price sharp tests of **the transports themselves**, and we construct the actual reversible transport of the sign by logged F18 calls on a supplied binary encoding. A separate rank-four calculation prices the choice of an endpoint.

## 1. What is forced

### Deriving the counted geometry

For a panel containing wₐ copies of question B(a,x), the difference count at d is D(d)=Σ wₐ B(a,d). Keep zero comparisons separately, since they never affect a difference. Each nonzero functional takes both values equally often by pairing along any direction where it is one. Thus on a nondegenerate binary space of size N,

    wₐ = −(2/N) Σ_d D(d) (−1)^B(a,d)       (a≠0).

The formula follows by expanding the bit in two characters and summing. Conversely these coefficients determine all the nonconstant terms, and D(0)=0 fixes the constant term. Hence nonnegative integers are necessary and sufficient for a literal finite panel on a full difference domain. Pseudometric zeros are precisely the perpendicular of its span. Uniform use of all N−1 nonzero questions gives the flat N/2 distance away from zero. A set of nonzero differences required by a critical cover does not by itself impose uniform measurement multiplicities.

For the odd panel of a quadratic refinement q let σ√N be the sum of (−1)^q over the whole space. Squaring and substituting d=x+y proves that the square is N. Completing the shift by d shows that, for d≠0, the signed incidence sum on the odd panel is −σ(−1)^q(d)√N/2. Its weight W=(N−σ√N)/2 gives the two distances after subtracting the signed sum from W and dividing by two. The same expansion gives

    |{v : q(v)=q(v+d)=1}| = (N−2σ√N)/4.

**Additional inverse consequence.** As soon as this number is positive, a labelled distance table on just the **odd source bank** recovers the multiplicities of every nonzero candidate question, even for a panel with uneven counts and unavailable even preparations. Each nonzero d occurs in that many ordered pairs. On the historical 120 grades each occurs in exactly 28 unordered pairs. The [native production](LIFT.md) provided the comparisons. We experimentally reconstructed all 255 nonzero weights at each of four depths using only those 120 rows. Incomplete sampling of differences would require another identifiability test.

For the full set of N possible grades, the signed incidence matrix S has SᵀS=N I by the same pairing. Row normalization yields a tight frame of rank W. For the historical N=256, W=120, the off-diagonal normalized overlaps are −1/15 at distance 64 and +1/15 at distance 56. Any two unit vectors with overlap c under a chosen equal mixture have nonzero spectrum (1±|c|)/2 by the two-column Gram matrix. Both signs yield h₂(7/15) bits. A sign-blind read cannot determine charge. For example compare difference 1 to difference 6. Equality of the magnitudes survives while the distance changes. This independently confirms the [frame note](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0011d3801fab6c91d85d107c811e4ec06c065aa3/new/joint-acquisition-frontier/CHARGE-ENTROPY-TIGHT-FRAME-20270102.md). The N rows include even queries in the mathematical completion. Only 120 source grades were produced by the specified hot-pair rule. The representation of the counts alone grants neither interference nor a physical metric.

### Stabilizer signs and the price of the rank-four exception

Write characters as binary linear functionals in a fixed dual chart. In a projective binary action on K with commutator radical R and rank 2s, central character λ labels an irreducible of degree 2^s. Indeed a paired basis gives s matrix factors and a commuting radical. On L≤K let τ be a constituent of degree 2^t. For M=L∩R, projecting the space of maps onto intertwiners by group averaging gives

    multiplicity = 2^(s+t) |M|/|L|   if the central phases agree on M,
                   0                otherwise.

The character outside a commutator radical vanishes by conjugating to its negative. Thus the trace sum reduces to M, where the quotient of the two phases is an ordinary character. This proves precisely the [affine support rule](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c1f79b007a3fdfc59c0b58077915cd3bd9d7b841/new/joint-acquisition-frontier/STABILIZER-SIGN-DIFFERENCE-COVER-20270102.md) in a consistent central convention. A selected constituent contributes a coset of the annihilator of M. Additional support constraints must be imposed before minimizing a union.

When L is the kernel of a nonzero direction a and the multiplier is trivial, a source pair has support {v,v+a}. In a two-case basis the command k maps

    (a,t,e) ↦ (a,t+a·k,e+v(a)·k).

Here e is a comparison bit storing orientation. In its negative sector the two symmetric and antisymmetric combinations in t have characters v,v+a. The union of support is a difference cover S+S=K*. Conversely a cover supplies such pairs. Every unordered pair accounts for just one difference, so |S|(|S|−1)/2≥2^r−1. Complementary coordinate subspaces give a cover of size 2^floor(r/2)+2^ceil(r/2)−1. These are algebraic support counts.

At rank four the six unit-charge characters S={3,7,11,12,13,14} from q(x)=x₀x₁+x₂x₃ supply each difference exactly once, by the ordered count above. Transport preserves the unordered pair, without choosing an orientation. To prepare an **oriented endpoint column** v(a), with raw nonzero a supplied, the exact common XOR/AND product minimum is **four**. This holds when optimizing over all endpoint choices and even over all six-element covers.

**Lower bound.** For each nonzero linear functional b count k elements of S on which b is one. Exactly seven differences lie in its kernel. Therefore binom(k,2)+binom(6−k,2)=7, so k=2 or 4. On the seven nonzero directions of this kernel the value b(v(a)) is independent of endpoint convention and has weight 1 or 6. An affine function on that punctured three-cube has weight 0,3,4 or 7. Hence no nonzero combination of the four columns of v is affine. Each product contributes at most one dimension modulo affine functions, even with unlimited sharing.

**Attainment.** Take lower-numbered endpoints, a₀ the low bit, bᵢ=1+aᵢ. Four products suffice.

    k₁=b₃ b₂       k₂=k₁(a₀+a₁)       k₃=b₁ b₀      k₄=(b₃+k₁) k₃
    v=(1+k₂, 1+k₁, b₂+k₃+k₄, b₃+k₄).

[Native scalar program](generated/Select.obl) and [all 32,768 orientations](logs/discovery.log). The look-up price assumes a constant, free affine gates and output of the four coordinates. It is not a lower bound for a device storing an unordered pair or computing a single stabilized answer. A repeated sign program on prepared slots for a,v,t,e adds aⱼ to t and vⱼ to e for command j. Each addition has the [four-turn all-hit implementation](CLEAN.md). This uses ten resident bits and eight issued slots per generator. The coherent price of loading these ten bits is not included. A stabilizer-only question on k·a=0 is independent of exchanging the two endpoints. A hidden sign convention has no physical meaning until its reference is specified.
### Covariance changes the apparent optimum

On the historical rank-eight bank take all nonzero directions, and a nonempty relation of unordered endpoint pairs per direction. Require covariance under each of the eight original Tᵢ acting simultaneously on endpoints. A direction-independent affine offset cᵢ cannot save the single-pair case. On every nonzero direction a silent to i, the displacement of one endpoint lies in span(a), so cᵢ lies in span(a,i). Intersect over two independent choices modulo i and cᵢ is a multiple of i. Nondegeneracy gives a unique common translation u with cᵢ=B(i,u)i, removing all offsets. The rank-eight enumeration below forces the unique aligned choice after that translation.

Production also proves generation of all odd transvections. For a positive comparison T_(x+y)=TₓTᵧTₓ, so induct on the actual parent ledger. This generation argument requires no independent stock of 120 installed actors. On the linear covariance contract, the eight original grade permutations have exactly eight unordered pair orbits. An independent check [partitions all pairs](transport.py) by closure under simultaneous application, then verifies that difference charge, the unordered two endpoint charges and presence of zero classify the orbits. Four orbits cover the entire odd difference class each, four cover the entire nonzero even class each. The aligned options are the only ones with one pair per direction. Every feasible relation contains a choice of one orbit of each kind. Adding orbits can only enlarge the pair count and the supports for the actions specified below. Thus sixteen cases suffice for the efficient frontier.

**New service.** Consider the ordered endpoint basis |u,v⟩ of the retained pairs, two vectors per pair. Translation k acts by the sign (−1)^B(k,u). Each of the eight original transports acts as a permutation |u,v⟩ ↦ |Tᵢu,Tᵢv⟩. This fixes a particular lift, with no extra transport phases. In the two-case basis it is the canonical change of endpoint convention by an exchange sign. Require arbitrary inputs, exact one-terminal sharp spectral tests of translations and, in the last column, also of transports after arbitrary commands. All classical flags count. The attainable undominated triples are

| P retained pairs | raw dimension | translations only | with sharp transports |
|---:|---:|---:|---:|
| 255 | 510 | 256 | **425** |
| 3900 | 7800 | 121 | **7680** |
| 7140 | 14280 | 120 | **10920** |

Only the first row is undominated if comparing P and the last column alone. In particular the smallest translation carrier places a much larger demand on a common device that must expose the transport spectrum. This extends the [incoming pair frontier](https://github.com/WILLxORxBILLY/obelisk-everything/blob/382bcc30d4cfe39bc5a1f37ce9d47613b0e2170b/new/joint-acquisition-frontier/COVARIANT-RELATION-PARETO-20270102.md). It does not assert optimality over arbitrary alternative phases or source realizations.

**Proof and exact finite certificate.** Translation spectra resolve the first endpoint u by character separation. Let H be the permutation group of the eight transports. For each u-orbit, multiply its length by the sum of distinct irreducible degrees in the action of Hᵤ on the allowed partners v, by the [nonfree corner argument](LIFT.md). There are three first-endpoint orbits, represented by 0,1,6 and of lengths 1,120,135. The program derives permutations of Hᵤ by going out on a spanning tree, crossing one generator edge, then returning on the inverse tree path. These generate the stabilizer since the intermediate tree paths cancel around any loop.

For a selected pair of unordered orbits, the partner set at u has at most two components X,Y, one per selected orbit. The certificate verifies transitivity on each nonempty component and symmetry of every simultaneous-action orbit on its square. Matrices commuting with this permutation action are exactly the matrices constant on those simultaneous orbits. Symmetry makes all such matrices equal to their transpose. As their products are also symmetric they commute. Each component is therefore multiplicity-free by the finite-dimensional commutant decomposition. Only the dimension shared by X and Y needs subtracting.

For the cross orbits on X×Y, form the matrix M constant on orbit j with value 2ʲ, starting at j=0. There are t orbits. Evaluate the t matrices (MMᵀ)^i M, 0≤i<t, at one point in each orbit. The [nonzero integer determinants](logs/transport.log) show that they span the entire intertwiner space. Since they vanish on the kernel of M, every shared constituent must be active in M. Otherwise the intertwiner identifying that constituent would be missing. Its rational rank is thus the exact shared dimension. No numerical eigenspace threshold enters. The calculation gives

    aligned       135+120−85 + 255 = 425
    intermediate  120 + 120(1+63−1) = 7680
    all odd       120(63+56−28) = 10920.

[All sixteen values](generated/transport.json) include the alternatives rejected by dominance. Adding an invariant orbit adds an orthogonal subrepresentation, so cannot remove any constituent. ∎

## 2. What is supplied

The ordered endpoints and both orientation values must be admitted. Translation character tests with the endpoint basis and the case-swap picture are related by a mathematical two-point Fourier change. Physically supplying its coherent basis transformation is a separate task. The eight original grade transvections are used as actual comparison transformations, not as an assumption that an arbitrary phase transport is possible. The graph, role preparation, external instruction order and permission to use each fixed actor remain explicit resources.

## 3. Exact native realization cost under uniform hit records

**Theorem.** For each of the three rows, encode ordered endpoints u,v and an orientation bit e. A translation by a basis element t adds B(t,u) to e. A transport applies Tₜ to both endpoints and fixes e. Require a clean injective binary-slot code, a common affine read of e and a constant per-instruction transcript on the entire bank, including all orientation values. Use the binary residents of [the cleanup proof](CLEAN.md), with no other varying state at boundaries. The exact minimum is **17 binary residents**.

**Construction.** Store the two eight-bit endpoints and e. Each of the eight comparison rows has weight three, with no self-entry. Translation adds the three indicated bits of u to e. Transport adds the three neighbours of coordinate t into coordinate t of each endpoint, without touching those neighbours. Use the [native four-turn add](generated/Binary.obl) for each. The costs are 12 or 24 issued turns, all hits, including the restoration of the source in every sum. The code uses only odd profiles 1 and 7 and the generated actors 2 and 3. Every slot keeps its charge. A fresh tag of each elementary hit is harmless even to interference across different pairs at a fixed schedule. Inverse words and repeated commands remain in the code. The [binary replay](logs/discovery.log) and [transport replay](logs/transport.log) cover the ingredients on the full coordinate domains. This implements the ordered binary cover. Turning the difference of two orientations into a measured phase still requires a reference and an observable algebra.

**Lower bound.** Let L be the span of the constant and all m code-bit columns. With a uniform transcript, the invariant in [the cleanup proof](CLEAN.md) makes L stable under pullbacks. Since e∈L, subtracting its translation pullbacks yields every bit of u by nondegeneracy. These nine functions and the constant are independent. In each of the three rows the admitted u include every odd point, which affinely span by the full nonzero difference count. Let K be the quotient of L by the span of those ten functions. If m≤16 then dim K≤7.

In the aligned row, fix u=0,e=0. There are 255 different partners to distinguish and at most seven independent remaining bits, impossible. For the other two rows use the actual odd chains

    P=(1,2,7,39),       Q=(27,97,148,104).

The products g,h of their four transvections in written order generate a group of order 25 with g⁵=h⁵=1 and gh=hg. The product along P, then its length-three, length-two and length-one prefixes in order, conjugates g to its inverse and centralizes h. These identities are exhaustively checked on the 256 masks. All these actors are available as words in the original eight by production conjugation. They act on K. The order of GL(7,2) contains just one factor of five, since among 2ʲ−1 for j=1,…,7 only j=4 contributes, and just once. Smaller groups embed into it. Therefore the kernel on ⟨g,h⟩ contains a nonidentity gⁱhʲ. Conjugating by the independent inversion and multiplying or dividing shows that g or h itself acts trivially on K.

If g acts trivially, every code-bit change under g is a function of u,e. On a fixed u,e slice this is a constant, and iteration five times forces that constant to vanish. But in the intermediate row take u=0, v=1, and in the all-odd row take u=27, v=1. These u are fixed by g and v moves. If h acts trivially take v=27 and u=0 or 1 respectively. This violates injectivity. Hence m≥17. ∎

## 4. Next irreducible reduction

The seventeen-slot code charges a full pre-encoded bank. Can a smaller apparatus meet only **orbitwise** hit equality when it can carry a reversible record of the active source? The strong lower bound used a single common linear transformation on the whole bank. With protected components only, the transformation may depend on the component. Any claimed smaller apparatus needs to specify the component-selection mechanism and what happens to its own record.
