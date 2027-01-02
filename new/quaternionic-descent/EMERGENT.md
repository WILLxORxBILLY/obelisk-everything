# Can one unknown interaction become the independent anchor?

**Yes, relative to the original handle.** There are three distinct operational answers below. Two forward calls can certify a full exchange and its inverse without touching any hidden register. [One call](RESET.md) already suffices for a sharp guarantee of storage. For a general interaction, the exact obstruction to using it as a universal reference is one nontrivial invariant hidden projection. With only forward access, even the absence of such a projection can be witnessed, under a size cap. At hidden dimension 16 the first possible conclusive event with exactly zero false probability needs **30 calls**.

[Native coefficient test](emergent.obl) · [Exact finite checks](emergent.py) · [Erasing two handles](ERASE.md) · [Signed word obstruction](WORDS-ANCHOR.md)

## 1. Make the anchor with two forward calls

Use [the algorithm](../../algorithm-20261223/ALGORITHM.md#41-the-protocol) at enactment. The cases are fixed unitaries T on S⊗E, dim S=d=16. We have one installed bank A on S and an initially uncharacterized coupling T. E need not be readable, writable, independently refreshable or in a known state. Include **all** unobserved through-call memory in E. The target here is whether a second bank D=T A T† made from the first one acts on the full complementary matrix algebra. We are **not** given a second independent operation. In this section charge two calls to the same T and supply a trusted bound dim E≤16. No inverse service is assumed.

Prepare a fresh private Bell pair RS, replacing the old S while leaving an arbitrary E state σ. Apply T. Issue one uniform A grade privately, using the [actual charged synthesis](ERASE.md#2-execute-the-erasures-on-the-original-bank). Apply **T again** and project RS onto the original Bell pair. Write g for the true return probability. This requires no control of T by an ancillary qubit. It does require an isolated reference, an actual local input and readout, and a stationary specimen. For the alternative protocol with a promised inverse, apply T† second.

**Exact calibration.** With m=dim E, g≤m²/d² by the one-erasure factorization and cyclic trace of [Erase §3](ERASE.md#3-a-sharp-bound-from-one-binary-population-statistic). At m=d, writing D_L=L† A L for the algebra pulled back through the second call L,

    Tr(P_{D_L} P_{A′})/d² ≥ g².

For two forward calls D_L=T† A T. In the inverse variant D_L=D. At perfect return either conclusion gives D=A′.

Here P denotes the operator-space orthogonal projection and A′ the full commutant of A. In particular a perfect return under the cap forces m=d and D=A′. The same physical interaction now supplies a complete independently acting bank. To apply a word on that bank, conjugate the corresponding original word. For a controlled word, put the original control between two forward T calls. As proved below these calls cancel up to a *common* phase on the inactive branch. In the promised inverse version put the original control between T† and T.

**Proof.** Denote the second call by L, either T or T†. Write D_L=L† A L. Let P=(I_R⊗L†)(Φ_RS⊗I_E)(I_R⊗L), with Φ the normalized Bell projector. The return effect at the erasure is P. Let ρ be the state of RE just after the first T. Averaging A makes the input to the return test I_S/d tensored with ρ. Thus

    g = tr(ρ Q),         Q=tr_S(P)/d.

At m=d, Q is exactly the normalized Choi state for the transfer of S into E through L† with *hypothetical* tracial initial E. The actual preparation can use any σ. Cauchy gives g²≤tr Q² since tr ρ²≤1. Expanding in the two orthonormal grade bases identifies tr Q² with the projection overlap displayed above, just as in [Handles §4](HANDLES.md#4-a-sharp-joint-test-for-approximate-signs-and-approximate-common-support). Thus perfect return forces L† A L=A′. The commutant argument there gives T=(U⊗V)SWAP. With an inverse this is sufficient for every σ. With the **same forward call** second, the output is UV applied to the initial S, regardless of the mask or σ. Hence g=|tr(UV)/d|². It equals one exactly for UV scalar. Then VU is the same scalar, T² is scalar, and both forward calls suffice for conjugation. This derives the inverse as a channel. The phase of a controlled T has not been identified.

If the second box could be a different stationary L, even T=(J₁⊗I)SWAP followed by its inverse passes perfectly, while using this T twice gives zero because J₁ is traceless. This is why perfect transmission by a pair of services cannot by itself grant a reusable self-inverse implementation.

The same experiment with a private B grade instead gives g_B²≤Tr(P_{D_L} P_{B′})/d². The chord distance of equal-rank projections and the commutant identity in Erase imply

    √(1−p(A,B)) ≤ √(1−g_A²) + √(1−g_B²).

Both can be tested without assuming the two initial E states agree. The interaction and the handles must stay fixed. With perfect calibration this constructs the hardware premise of [Mixer](MIXER.md) from one bank and reversible time evolution. It also supplies a way to randomize all accessible degrees with independent A and D masks.

**Sharp missing dimension.** Even 17 hidden levels can defeat the full-algebra inference. Make T exchange S with the first 16-dimensional summand of E, acting as identity on the last summand. Initialize E in the first. Then g=1, but on the last summand D=A and a hot pair fails to commute. This example distinguishes independent use on an occupied block from an assertion about the rest of the specimen.

### A sharp experimental threshold for the independence premise

Even well below perfect calibration the same protocol establishes a strong fact. Call the interaction reducible when some nontrivial projection P on E commutes with T as I⊗P. **If m≤16 and either m<16 or T is reducible, then g≤211/256. This number is sharp.** Above it the interaction necessarily generates the whole matrix algebra with A. This is a concrete way of deriving the independence premise of §2, even though neither T nor E is characterized in advance.

For a reducing projection, A, T, T† and the readout preserve the two summands. Off-diagonal initial coherences drop out on tracing E. It is enough to bound the return on each summand of dimension at most 15. The dimension bound g≤m²/256 handles m≤14. The key is the remaining size m=15. In the following argument set d=16.

Let ρ be as above and let ω be the state constructed using L† on a fresh Bell input with tracial initial E. It can differ from the state prepared with the first T even at tracial input. Then Q=(m/d)ω and

    g=(m/d) tr(ρω),    ρ_R=ω_R=I/d,    ω_E=I/m.

Both largest eigenvalues are at most m/d. Indeed a pure vector has Schmidt rank ≤m and its projection is bounded by m times its R marginal tensored with I_E. Sum over pure components. Write λ₁≥λ₂ for the first eigenvalues of ω, λ₁=m/d−δ. Then

    tr(ρω) ≤ (m/d)λ₁ + (1/d)λ₂.

Choose an m-dimensional R subspace containing the support on R of a first eigenvector. Its contribution λ₁ times that vector's projector uses at most I/d on this subspace, leaving total marginal slack δ there. The E marginal of the first contribution has the same m eigenvalues including any zeros. Hence it is at least (1/d−δ)I_E. The second eigenvector's weighted mass over the chosen R subspace is at most δ. Its remaining part lies over a **one-dimensional** R space. That part contributes a rank-at-most-one operator to the E marginal, bounded by (1/m−1/d+δ)I_E. Its trace is at most that number. Therefore λ₂≤1/(md)+2δ. Substitution gives

    g ≤ (m³+1)/d³ − m(m−2)δ/d² ≤ 3376/4096 = 211/256.

**Attainment.** Exchange the first 15 S levels with a 15-level E by SWAP on that summand, acting identically on the last S level. Initialize E at a basis state. The encoder transfers the 15-dimensional input subspace perfectly, replacing the last level by the prepared state. On return, the tracial S control routes the 15-dimensional channel with probability 15/16 and supplies constant output on the last level otherwise. Its Bell pass is (15/16)(225/256)+(1/16)(1/256)=211/256. An inert extra hidden level gives the reducible example at m=16. The signed simulation below checks the result on the entire hidden space including possible superpositions.

At zero allowance and a preselected all-pass rule, 16 out of 16 passes exclude this ceiling at level 1/20. Fifteen do not. This is conditional on fresh isolated Bell inputs, uniform masks, the same T twice (or its exact inverse second) and the size bound. The initial hidden state may vary arbitrarily, because the bound holds conditional on each earlier history. Independent variation of the interaction itself changes which persistence claim can be made. These are prospective thresholds.

## 2. One blind interaction, with no swap or reversal promise

Allow m finite and T arbitrary. Supply coherent applications of A words, and a choice to use one specified B_y before or after T in two coherent branches, with a common signed lift at the two times. One realization uses two controlled B slots and a single unconditional T. No controlled T or inverse T is required. The two slots need the same physical action in a stationary frame. The identity path cannot be inferred from uncontrolled channel labels. We ask when the new interaction suffices to screen **all** B for B=A without knowing a basis for E.

**Exact criterion.** The answer is yes if and only if

    {F on E : [I⊗F,T]=0} = ℂ I.

This is a universal separation statement. In the good case a finite experiment has zero rejection on equality and positive rejection on every unequal factor, from every initial state. The positivity need not be uniform in T. In the bad case, for some unequal B and an allowed initial state, even unlimited interaction cannot distinguish the pair from equality with unknown orientation.

To prove necessity, a nonscalar commutant of a unitary closed under adjoint contains a nontrivial projection P. Set B_y=J_y⊗(I−2P)^b(t,y) for a nonzero t. These are bona fide conjugates of the bank as in [Handles](HANDLES.md), outside A for every hit. T, A and B preserve both blocks, and in each block the B family is a local change of basis. Initialize inside one. Every word, including all supplied coherent controls and back action, agrees with an honest deployment forever. The same obstruction works for a whole alphabet of interactions if a common invariant projection survives.

### The actual coefficient acquisition

For any inserted operation W write W=Σ_z J_z⊗F_z. The following isometry acts on **unknown data**, with an eight-bit auxiliary register initially zero.

1. Form the uniform superposition of native grades a. Conjugate W by the controlled J_a and its inverse.
2. Apply the binary Walsh transform and decode the comparison profile. The component at z is J_z⊗F_z, since the Rust comparison row is precisely its conjugation character.
3. Apply the inverse J_z under that address. The result is

       V_W ψ = Σ_z |z⟩ (I⊗F_z) ψ.

The controls are on A only. In particular this implements coherent access to the *coefficients* without naming or touching E. The input is norm preserved. A scalar common to W is harmless. The executable [comparison panel](emergent.obl) checks the eight address bits and every deletion, and supplies all 65,536 signs. Tracing out the record applies the channel Σ F_z (·) F_z† on E.

Set W=B_y. Interfere V_W before T against the same V_W after T. Keep the address registers coherent through this comparison. For input ψ the minus probability is

    (1/4) Σ_z ‖ [I⊗F_z,T] ψ ‖².

For a common handle all F_z are scalars. Conversely zero on a full-support input forces every commutator to vanish, hence all F_z scalar under the criterion. Testing the eight original y axes is enough because they generate the whole algebra. The proof only uses binary character comparison and the indicated adjacent physical controls. A positive outcome itself certifies a noncommuting action outside the first handle, even when universal coverage is not established.

### No hidden reset is needed, and the worst case takes exactly m−1 uses

For m=1 there is no unequal factor. For m≥2 randomize S by A, then use a private random number of steps j in 0,…,m−2, each consisting of T and another uniform A randomization. Give each depth positive probability. In S matrix blocks T_ab the hidden update is the trace-preserving, unital channel

    Ψ(σ) = (1/d) Σ_ab T_ab σ T_ab†.

Let H_j be the span of the supports of σ,Ψσ,…,Ψ^j σ. It starts nonempty and grows strictly until full. Otherwise all blocks preserve H_j and T preserves S⊗H_j, hence reduces it by finite-dimensional unitarity. This contradicts the criterion. The pretest hidden state therefore has support of codimension at most one.

Each F_z of B_y is Hermitian up to a fixed phase since J_z†=(−1)^q(z)J_z and similarly for B_y. Make it Hermitian. If rejection vanishes, T†(I⊗F_z)T−I⊗F_z kills S tensored with that support. Its normalized partial trace on S is Ψ*(F_z)−F_z, Hermitian and traceless, supported in at most one dimension. It is zero. Then the full commutator has squared normalized trace norm in the Hilbert–Schmidt sense equal to 2τ(F_z²)−2τ(F_z Ψ*(F_z))=0. All coefficients are scalar. This proves the m−1 upper bound including the final interfering use.

For the converse take E levels 0,…,m−1. Exchange the disjoint pairs (0,j) and (1,j+1) in S,E for 0≤j<m−1, fixing the rest. The off-diagonal blocks are the truncated shift and its adjoint. They generate every matrix unit by shifting the initial endpoint projector I−shift·shift†. The criterion holds. Let the hidden twist of §2 act only at level m−1 and start at zero. All available A and B operations preserve the level, and each T advances by at most one. Fewer than m−1 calls give no distinction from the honest B=A, even with coherent interleaving. This lower bound concerns arbitrary initial states and universal nonzero detection, with no constant-power guarantee.

## 3. Can the criterion itself be witnessed using just A and T?

Here **remove B entirely**. Assume at most m hidden levels including every memory that can affect T, m≥2. Each call uses the same unknown unitary T on S⊗E. No direct access to E. Permit arbitrary external operations and probes on S, a single specimen, forward calls only, no fresh copy of E, and an outcome readable outside E. We want a conclusive outcome which has zero probability on *every* reducible realization and every smaller dimension. Its occurrence certifies that A and T together generate the entire specimen algebra. Supplying a fixed Hilbert dimension in advance is unnecessary for the lower-dimensional exclusion alone.

**The exact first possible length is 2m−2 at m=16** (also for 2≤m≤16 with a suitable example). Every good T in dimension m admits a positive-probability conclusive test by length (2m−2)(m²−1) on some setting in a fixed finite menu, from any current state. Both bounds use the classical Amitsur–Levitzki identity. The distinction between first possible success on a special interaction and a test applicable to every good interaction matters.

### The witness

Expand T=Σ_z J_z⊗T_z. Repeating the coefficient acquisition of §2 stores an ordered word of labels with hidden amplitude the ordered product of T_z. Order the stored symbols in operator-product order. To implement a sum of products of a fixed total length, project the registers onto the conjugate of its coefficient list, normalized. Identical concatenations must be combined before normalization. A zero list can be omitted. This uses no coherent choice between different call counts.

Write s_k(X₁,…,X_k) for the alternating sum over all k! orders of their product. For k=2m−2 this matrix polynomial vanishes in dimension m−1 and below. Take each X_i to be a word in the T_z. Every permutation then has the same total length. A reducing projection for A and T splits E into blocks of size at most m−1. Every T_z respects these blocks, so the outcome is impossible. Conversely, without such a projection the unital algebra of the T_z is the full matrix algebra. Indeed a common invariant subspace would reduce T by unitarity as above. Apply Burnside's theorem. Equivalently the inverse of T is a polynomial in T, so the block algebra is closed under adjoints and the finite-dimensional bicommutant theorem applies.

By increasing the allowed word length from zero, the span grows by at least one at each stage before stabilization. Thus words through length m²−1 span all matrices. Multilinearity now suffices. In hidden matrix units take the ordered list

    E₁₁,E₁₂,E₂₂,E₂₃,…,E_(m−1,m−1),E_(m−1,m).

Its only nonzero product ordering is the one printed. The answer is E₁ₘ. Choose a mathematical basis with nonzero initial population at the last coordinate. At least one substitution by actual spanning words gives a nonzero amplitude there on the initial support. The basis is used only to prove existence. Drawing word tuples from a full-support distribution implements the test without knowing it. This is a finite, potentially very expensive, existence construction.

For m=d=16 take T=SWAP. Its coefficients are J_zᵀ/16 by the original signed real basis. A unitary change of the external record basis gives all matrix units divided by √16. The displayed list then gives a nonzero event in exactly 30 calls. On the specified basis input its probability for that single normalized alternating projection is 1/(30!·16³⁰). This example is **not a practical shot forecast**. For m<16 use a unitary that exchanges an m-level subspace with E and fixes the orthogonal remainder. Restricting to that subspace gives the same witness with m in place of 16.

### Why 29 forward calls can never suffice at hidden dimension 16

Purify intermediate operations and resolve externally read outcomes into individual amplitudes. A postselected external branch with N calls is a matrix polynomial in the d² unknown m-dimensional blocks of T. Its coefficients are scalars from the S and lab paths, independent of the hidden size. It acts on the hidden initial vector. If the outcome is impossible at all smaller dimensions, each such polynomial must vanish for every unitary on S times an (m−1)-level system, on every input there. The same argument works just from reducibility, by adjoining an untouched last hidden level.

This is a **holomorphic** polynomial in the entries of T because no inverse calls are available. Vanishing on every unitary forces vanishing on every complex matrix. For example continue each variable in the product of exponentials of a real basis of skew-Hermitian matrices from real parameters to complex ones. The complexified differential spans the full matrix space at identity. Thus the polynomial is an identity of arbitrary (m−1)-square matrix substitutions. The minimum degree of a nonzero identity is 2m−2. Below that every branch is formally zero and cannot succeed at any dimension.

For completeness, the degree lower bound follows by taking a nonzero multihomogeneous component and polarizing to a multilinear identity in characteristic zero. Put the variables of a nonzero monomial, in that order, on the first N entries of the list of loops and forward arcs on m−1 vertices, ending with the last loop when N=2m−3. Only that order survives in the designated matrix entry, a contradiction. The vanishing at degree 2m−2 follows by taking a matrix X with odd exterior-algebra entries Σ_i e_i X_i. Traces of every positive even power vanish by cyclically moving one odd factor. X² has commuting entries, so Newton identities and Cayley–Hamilton force (X²)^(m−1)=0. The coefficient of the full exterior monomial gives the alternating identity.

This is a single-specimen theorem with no free independent resets, classical side channels from the unknown device or prior tester access to a second hidden specimen. Testing a mean with finite tolerated false positives, or introducing an inverse of T, changes the inference.

## 4. An observed margin controls the quality of the anchor

Take any N-call conclusive experiment of §3 having probability a on T. For every nontrivial hidden projection P let u=‖[T,I⊗P]‖_op. Dropping the off-diagonal blocks costs u in operator norm. The diagonal blocks have least singular value at least √(1−u²), so polar completion gives a block diagonal unitary within u+1−√(1−u²)≤2u of T. Telescoping purified calls bounds the norm difference of the accepting amplitudes by 2Nu. Since one is zero, u≥√a/(2N).

There is a more usable replacement for this small margin. At m=16, if the return test in §1 has probability g>211/256, comparing it to the same block approximation costs at most 4u in probability by telescoping the two unitary calls, whether the second is forward or inverse. Thus u≥(g−211/256)/4, without any rare alternating outcome.

For a Hermitian F on E write v=τ(F²)−τ(F)². The spectral diameter is ≥2√v by the variance bound. Some neighboring eigenvalue gap is ≥2√v/(m−1). Cut there to get P. In the eigenbasis the entries across the cut in the commutator with F are weighted by at least that gap. Consequently, for the normalized Hilbert–Schmidt norm on S⊗E,

    ‖[T,I⊗F]‖² ≥ a v / (dm N² (m−1)²).

In the §2 order experiment with a tracial specimen and uniform y, summing these variances over z and averaging y gives exactly 1−p(A,B) by projection onto A. Thus

    mean rejection ≥ a (1−p(A,B)) / [4dm N² (m−1)²].

For the reversible calibration margin instead, replace a/N² in both bounds by (g−211/256)²/4 when g>211/256.

The tracial assumption here is separate from the arbitrary-state zero test. For irreducible T, repeated A randomization and T with a uniform random prefix length approaching infinity converge to tracial preparation in mean. The fixed matrices of the unital hidden channel are scalars by the commutator identity, so the Cesàro average has that limit. No uniform finite mixing time is asserted.

## 5. Replay and attribution

Run `python3 -B emergent.py "$OBELISK_LANG"`. [Native code](emergent.obl) supplies the eight probes, deletion verdicts and actual polar characters. The replay checks all character inner products, the four full Bell return effects at active and total dimensions (15,15), (15,16), (16,16) and (16,17), the entire signed SWAP expansion, the matrix-unit change, the unique surviving order and the path obstruction through m=32. The alternating sum uses the exact unique-path reduction. No 30! array was constructed. [Lean](Emergent.lean) checks the scaled spectral arithmetic including equality conditions, the smaller sizes, the all-pass counts and the support growth implication. The operator and matrix polynomial proofs are mathematical.

Matrix identities are established machinery. See [Amitsur and Levitzki](https://doi.org/10.1090/S0002-9939-1950-0036751-9), [bond dimension witnesses for homogeneous matrix product states](https://arxiv.org/abs/1509.04507) and [environment dimension from temporal correlations](https://arxiv.org/abs/2305.19175). Here they are applied to a native conjugation interface, with a forward-only converse, a separate test of handle equality, and a calibrated coupling margin. An arbitrarily enlarged invisible sector, or movement of every control with the candidate, remains beyond such a test.
