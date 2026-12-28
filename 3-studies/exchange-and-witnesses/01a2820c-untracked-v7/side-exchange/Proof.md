# What subdivision forces

## 1. Geometry and a classical result

The [pair theorem](../../../core/Obelisk/Pairs.lean) fixes the point given its ordered depths. The [swap](../../../core/Obelisk/Geometry.lean) interchanges the depths. With 0<a<b≤1 the strict exterior and interior representatives in [the introduction](README.md) exhaust the inverse image after forgetting the order. Their colors, exterior and interior, are canonically comparable between different gaps. The diagonal has one representative. [Cut.lean](Cut.lean) proves this two-lift assertion on rational depths.

For the construction mark n finite ordered depths on one meridian. Call the m=n−1 consecutive intervals gaps. A section chooses one of the two lifts on each. Use 0 for exterior and 1 for interior. Inserting one mark into a gap, with no new field change, copies its entry. This map from sections to sections is injective. Its image is precisely equality of the two new entries. Deleting a redundant cut is its inverse on that image. This is comparison of field membership. A lift of a large interval is a different physical point from either of its subinterval lifts.

Consider a nonempty set of allowed sections. Suppose a reversible move at each gap changes no other entry, and performing the two successive moves at adjoining gaps preserves equality there. For a finite set, preservation of the equality subset by a permutation also preserves its complement. Each local permutation is an involution since in a fixed outside context there are at most two possible sections.

For an individual section x write f_i(x)=1 if move i changes its side. With j=i+1 we have

    f_i(x) = f_j(move_i x).

Indeed the number of changes of the two affected sides is even. Since f_i is unchanged by move i and move i is onto, substitution gives f_i=f_j everywhere. The common function is invariant under every move. If it is one anywhere, all its single-bit neighbors occur there with the same value. Connectivity gives the entire cube, with every move the corresponding bit exchange. Otherwise every move fixes the record. Thus the active classical case forces all 2^m possible records. This proof does not posit independent controls for the different contexts.

## 2. The quantum version with arbitrary hidden multiplicity

Use a finite complex Hilbert space. Let Z_i be commuting Hermitian involutions reading the sides. No nonempty sector or multiplicity for a particular word is prescribed. The move S_i is a Hermitian involution commuting with all Z_j for j≠i. This is locality of its effect on the *side readings*. It may depend on every other side or act on hidden states. A unitary whose channel squares to the identity can always be phased to such a reflection. The sign fixes the naming of its two measurement outcomes.

For each j=i+1 the product S_j S_i preserves the +1 space of Z_i Z_j. In finite dimension this is equivalent to commuting with Z_i Z_j. It holds, for instance, if applying both moves to a copied section realizes one coarse move. The assumption is on the whole equal-side space, including its superpositions. No commutation of moves is assumed.

**Theorem.** If m≥2 there is a single Hermitian involution D central in the generated algebra with

    S_i Z_i = D Z_i S_i     for every i.

Thus both its eigenspaces are invariant for all operations. On D=+1 no side changes. On D=−1 each move always changes precisely its own side, even on entangled inputs in that sector.

**Proof.** Put D_i=S_i Z_i S_i Z_i. Conjugating the equality comparison by the two moves gives the same result. Moving the untouched readings through each move yields

    S_i (Z_i Z_j) S_i = S_j (Z_i Z_j) S_j,
    D_i = Z_j S_j Z_j S_j = D_j⁻¹.

The right side commutes with Z_i and the left with Z_j. But conjugation of D_i by its own Z_i inverts it. Hence D_i=D_i⁻¹=D_j. Conjugation by its own S_i also inverts D_i. Along the chain all are the same self-adjoint involution, commuting with every generator. Multiplying by Z_i S_i proves the formula. [The local ring proof](Cut.lean) works without any inner product. A connected graph of tested pairs would suffice for this step.

In the active sector the moves identify the joint spaces H_x and H_(x⊕e_i) unitarily. If that sector occurs, every word occurs at the same multiplicity k≥1. In particular the active dimension is 2^m k. In the inactive sector arbitrary hidden actions can still occur. A single observed side change certifies an active component. To conclude the entire device is active one must restrict to it, require certainty of a change, or assume a single sector. This distinction prevents an inference from a small active admixture.

## 3. The force of a small cut error

Here only assume one line per word, all words present, and exact locality and involutions. Let P=(I+Z_i Z_j)/2. Let t bound the worst probability of leaking out of the equal subspace after S_j S_i for each adjacent pair. The bound is uniform over normalized equal-side superpositions.

**If t<1/2, either every side-flip probability is at most t, or every one is at least 1−t.** There is no chain-length factor. The threshold is sharp.

Put U=S_j S_i. The two off-diagonal blocks of U across P have equal norm. Indeed their squared norms are the largest eigenvalues of I−A†A and I−AA† for the same square compression A=PUP on the range. Thus the norm of the commutator with P is at most √t. Equivalently

    ‖S_i Z_i Z_j S_i − S_j Z_i Z_j S_j‖ ≤ 2√t.

Apply this difference to a basis section x. Write p and q for its change probabilities under the two individual moves. The diagonal amplitudes of the conjugated signs, after removing their common input sign, are 1−2p and 1−2q. Their orthogonal remainders have lengths 2√(p(1−p)) and 2√(q(1−q)), in different output words. Squaring gives

    p + q − 2pq ≤ t.

Since 1−2(p+q−2pq)=(1−2p)(1−2q), both factors have the same sign and magnitude at least 1−2t. They select one side of the dichotomy at x. The change probability at gap i is the same at x and x⊕e_i by the two-dimensional unitary block. Connectivity transfers the choice to every word. The scalar step is also verified in Lean.

At equality take S₁=(Z₁+X₁)/√2 and S₂=(Z₂+Z₁X₂)/√2 on two ordinary binary factors. Then the two conjugated comparisons are X₁Z₂ and X₂, which anticommute. The difference has norm √2 and the leakage is 1/2. Both change probabilities are 1/2, so an unbiased intermediate move has become possible. With t>1/2 these same moves do not contradict the two overlapping bounds. The sharp claim concerns the strict separation into disjoint regimes. A mixture of active and inactive sectors shows why hidden multiplicity cannot be dropped from the qualifications of this robust statement.

## 4. What remains when a subdivision is invisible as a channel

Work in active sectors, with levels of resolution m=1,…,M. The following additional data express how different experiments are compared. Each resolution has m labeled gaps. Splitting the ith gap of resolution m−1 supplies an isometry V_i onto the equality subspace at i,i+1 of resolution m. The image of a word space is its word space with bit i repeated. Inserting the same cuts in either order gives the same isometry up to a scalar. Resolutions are indexed by ordered lists of gaps, independently of distances. In particular there is one system per size. Position-dependent devices without this identification are outside this result.

Write S for the fine moves and T for the coarse moves. We require the following equalities **up to a scalar of modulus one on the entire input space**, indicated by ∼.

    S_i S_(i+1) V_i  ∼  V_i T_i
    S_j V_i          ∼  V_i T_j          (j<i)
    S_j V_i          ∼  V_i T_(j−1)      (j>i+1).

These are equality of the corresponding isometric channels. If all pure input projectors have equal outputs, their images are parallel. Superposing any two independent inputs makes the proportionality constant common. This explains why agreement on basis probabilities would be weaker. Exact equality of signed moves is a stronger option. No far commutation, interchange law between two nontrivial moves, or choice of Pauli phases is included.

**Classification for M≥3.** Up to a change of basis inside each word space at each resolution, there are exactly two angles α,β modulo π determining all square commutators. In that basis, with z_j=(−1)^x_j,

    S_i |x,h⟩ = exp(i [α z_(i−1) z_i · 1_(i>1)
                       + β z_1 z_m · 1_(i=m and m>1)]) |x⊕e_i,h⟩.      (1)

Omit absent terms. The hidden vector h is unchanged. The angles classify the side readings and labeled moves up to word-preserving unitary equivalence, with multiplicity fixed. No claim is made about equivalence of extra embedding maps. At two gaps only α+β is observable. With one gap its move can always be put in the plain flip basis on the active space.

**Proof of necessity.** For i<j define C_ij=S_i S_j S_i S_j. If λ_(m,i) is the scalar in the split equation, then on x_i=x_(i+1), C_(i,i+1) acts by λ_(m,i)². Conjugation by S_i exchanges equal and unequal and inverts C, so on unequal words the phase is the inverse, including on every hidden vector. Write w_(m,i)=λ_(m,i)².

Two overlapping splits of a single gap produce three copies. Compress the ordered product S_i S_(i+1) S_(i+2) along each of the two ways of copying. One way accumulates λ_(m,i) λ_(m−1,i), the other λ_(m,i+1) λ_(m−1,i), each times an untouched-move sign. The signs square to one because those moves are involutions. The final coarse move is the same, and any scalar between the copying maps cancels. Hence w_(m,i) is independent of i. Call it w_m.

For m≥4 keep the first two gaps and merge the last two. The first adjacent commutator restricts to its coarse version, as both untouched signs cancel. Thus w_m=w_(m−1). Write w₃=exp(2iα), w₂=exp(2i(α+β)).

For nonadjacent i<j merge i,i+1 and let P=S_i S_(i+1). On their equal subspace the group commutator P S_j P⁻¹ S_j equals the coarse C′_(i,j−1). All scalar choices cancel. In the full space its expansion is

    (S_i C_(i+1,j) S_i) C_ij .

Induct on separation. The closer commutator is scalar on each word space with value w^(z_(i+1) z_j), independent of x_i, so conjugation by S_i leaves it unchanged. The same argument with inversion extends the value of C_ij from the equal subspace to the unequal one. Thus the coefficient w for pair i,j is the coarse coefficient for i,j−1 divided by the fine coefficient for i+1,j. For distance two this gives w_(m−1)/w_m, equal to one except at m=3. For larger separation the denominator is one, since i+1 is never the first gap. The only exceptional nonadjacent pair is therefore (1,m), with coefficient w₂/w₃. This proves the asserted curvature for all pairs. Here curvature means the operator obtained by going around a square of two flips.

**Sufficiency and completeness.** Formula (1) defines involutions since flipping the target reverses its exponent. With ordinary copy embeddings an untouched move has exactly its old phase. In a split the right child contributes α because the children agree. The left child retains the original left interaction. If the final gap splits, the end interaction is passed to the right child. At m=2 the end interaction also becomes a constant β. This gives split scalars exp(iα) for m≥3 and exp(i(α+β)) for m=2. In particular one can vary the two angles independently.

Divide each edge map between word spaces by the phase in (1). Reverse traversal is still the inverse and every square is now the identity by the commutator calculation. Any two paths with the same endpoints differ by swaps of consecutive distinct flips and deletion or insertion of repeated flips. The corrected edge maps therefore identify every hidden fiber with the all-zero fiber independently of route. Use that identification as the basis. The corrected moves become ordinary flips. This also proves completeness for arbitrary hidden multiplicity. Changing an angle by π changes only edge signs removable by this argument.

## 5. Two repeat tests select the undressed Ising generators

Measure the sign of the first gap move, measure the second and forget its result, then reread the first. Use the sharp projectors (I±S_i)/2 with the usual projective update. Do this on the two-gap and the three-gap systems. Let p₂ and p₃ be the respective probabilities that the first answer changes.

For any two involutions A,B with these updates, the correlation of the two A outcomes is the expectation of

    I/2 + (ABAB+BABA)/4.

Indeed forgetting B replaces an observable Y by (Y+BYB)/2 and weighting the two initial A branches by their signs gives the anticommutator with A divided by two. In our model C+C† is scalar. Consequently, for every input including a mixed one,

    p₂ = sin²(α+β)/2,        p₃ = sin²(α)/2.

**Both vanish if and only if the given gap moves commute at every resolution.** Then they are jointly ordinary flips in one basis. Each experiment is necessary for this criterion. The choices (α,β)=(π/2,−π/2) and (0,π/2) give respectively (p₂,p₃)=(0,1/2) and (1/2,0). They preserve every classical side response and the channel version of subdivision. At three gaps one can equivalently replace the two-gap experiment by testing the outer pair, which has failure probability sin²(β)/2.

Two zero tests certify flatness within the hypotheses. Two probabilities alone do not reconstruct signed angles. A controlled comparison of the two orders on an equal-side input can measure the missing imaginary part of the square phase. The zero test does not require that extra control. If every signed split equation is exact, its square phase is already one. More weakly, it suffices that the two relevant split scalars are real.

There is a dimension-independent stability estimate under the exact channel subdivision law. Choose representatives with |α|=arcsin√(2p₃) and |β|≤arcsin√(2p₂)+|α|. In the basis of (1), using |exp(it)−1|≤|t|, every S_i is within

    2 arcsin√(2p₃) + arcsin√(2p₂)

in operator norm of its plain flip. This controls individual moves. It does not assume approximate channel consistency propagates exactly to arbitrarily fine subdivisions.

## 6. Recovering the fusion representation

Fix the same side at the two outer caps. Use exterior, labeled +1, at each. Put n=m+1, Z₀=Z_n=I. The observables for the cuts and for the gap moves alternate:

    B_(2j−1) = Z_(j−1) Z_j,      1≤j≤n,
    B_(2i)   = S_i,              1≤i≤m.

There are 2n−1 generators. The number of ports in the path convention is consequently 2n. The odd +1 spaces are precisely the places where a cut can be deleted, including comparison with the chosen caps. The odd product is I. Inverting the last cap gives product −I. With no caps, all internal comparisons miss simultaneous reversal. No vacuum sign has been extracted from unlabeled boundary points.

By the active-sector theorem adjacent B's anticommute. Far B's commute exactly when the gap moves commute. If the two repeat tests vanish, put P_j=(I+B_j)/2. For neighbors the anticommutation gives

    P_j P_k P_j = P_j/2.

For positive d, e_j=dP_j always satisfies e_j²=d e_j. The neighboring straightening law e_j e_k e_j=e_j now requires d²=2 since P_j is nonzero. Far commutation holds as well. Thus the full Temperley–Lieb representation with positive loop weight √2 is forced **if straightening is requested**. In particular the even generator becomes the sum over a forgotten side divided by √2. The odd generator becomes √2 times the filter for a removable cut. These are the [path operators already used in the repository](../cover-fusion/README.md), with an identity factor on the hidden fiber. A nonzero twist retains the neighboring half-return but violates a required distant commutation. This is an explicit obstruction to deriving all fusion relations from half-return alone.

**What is still present with either twist.** The comparison signs generate every Z_i by prefix multiplication. Formula (1) can therefore be corrected by a diagonal unitary in their algebra. Hence the algebra generated by all comparisons and moves always contains an ordinary Ising path representation with the very same comparisons. This is an algebraic existence statement. Performing the correction requires coherent control of these diagonal phases. A classical copy of the comparison outcomes need not furnish that control.

The branching graph can also be recovered directly. Generate prefix algebras on the full active space with the untwisted generators. After 2k generators the algebra is a matrix block of size 2^k on the first k bits, using the prefix products for the Z readings and the even moves for the flips. After 2k+1 generators with k<m the next bit becomes a classical sign, giving two such blocks. Each inclusion splits once or merges once with multiplicity one. At the last comparison no new block appears because the end sign was fixed. Running both cap choices supplies the two end labels. Ignoring extra copies, the alternating graph is the three-vertex path

    1 — σ — ψ .

It gives the usual fusion matrix for multiplication by σ. If these labels are all simples of a unital associative fusion rule with the first vertex the unit and with σ acting on both sides by that graph, then σ²=1+ψ, ψσ=σψ=σ, and ψ²=1 follows by associativity. This reconstructs the based ring under that interpretation. Matrix inclusion data alone are not the associator or a braiding.

## 7. The acquisition law needs less than flat fusion

In binary notation y_j=x_(j−1)⊕x_j for the charge comparisons with x₀=x_n=0. Their sum is even. Conversely prefix addition recovers all x from any even y. A gap move flips its own x_i, hence changes just y_i and y_(i+1). If the operational meaning of a larger cell is to execute its successive pieces, the change is precisely the two endpoints, in any order. The interior changes cancel in pairs. This conclusion about the underlying permutation holds without any phase assumptions and without a bound on hidden multiplicity.

There is a genuine choice in extending a coarse experiment to a fine state containing internal walls. The split channel equations test only copied sections. On other states one can define a direct coarse-interval command that acts as the two-gap flip on 00,11 and as identity on 01,10. It is a reversible reflection with the same restriction to the copied space. This differs from executing both pieces, which exchanges 01 and 10. Thus either define the interval by composition, or require its action on every fine state. If a command must toggle the entire region on every state, preserve all internal comparisons, and fix every outside bit, then composition on the underlying permutation follows without being assumed. In fact preserved comparisons force all individual flip indicators inside the interval to coincide, and nontrivial movement forces their common value to be one.

**Exact acquisition.** Suppose every charge comparison and some composed interval operations are available. With one line per section any phases are allowed. With hidden multiplicity assume the classification above so the moves act trivially on that factor in one common basis. For c connected components of the installed graph on n depths, including isolated vertices, the generated complex operator algebra, ignoring multiplicities, is

    2^(c−1) copies of M_(2^(n−c)).

Tree paths generate all even changes within each component, leaving its total parity as the orbit label. There is one relation on all these parities. Point projections are in the comparison algebra. Sandwiching any path operator between its endpoint projections isolates a matrix unit times a nonzero scalar on the visible factor. This removes all phases from the algebra calculation. A loop phase can matter for a specified sequence even though this block size ignores it.

Thus at the minimum coherent register, a sharp-reading problem for the whole algebra uses c−1 classical bits and n−c qubits. The [exact compression argument](../../codex-studies/theorem-audit-2026-12-12/Composition.md#3-why-a-classical-bit-can-turn-into-a-qubit) applies to arbitrary input states. Acquiring a connecting interval converts one bit into one qubit. A redundant interval can still affect approximate visibility. The rule compares memory designs before encoding. The observation that an interval exists does not say when anyone installs it.

For the interval visibility problem choose Hermitian swaps with conjugate phases on paired entries. An ordered product of twisted moves need not itself be Hermitian. Reading its sign without specifying a phase convention is then ill-defined. The matching bounds in [the optimum study](../record-optimum/Proof.md) hold for the Hermitian versions. The inferred algebra does not supply an external noise law or a decoder.

### If hidden states persist without refinement consistency

For any active system use the same matrix-unit argument along a spanning tree in each orbit to identify the hidden fibers there. The full algebra on an orbit O now has the exact form

    M_|O| ⊗ algebra of closed-path unitaries on a root fiber.

Indeed tree transports become identity on the hidden indices. Each extra edge becomes one root loop up to these tree identifications. Matrix units move every such operator to the root corner and back. The reverse inclusion holds by construction. This proves that scalar loop operators are precisely the condition for the orbit to contribute only one visible matrix block with unused multiplicity. Noncommuting hidden loops can demand strictly more quantum memory.

For example, take two gaps with a two-dimensional hidden space. Let S₁ flip the first bit, and S₂ flip the second while applying a hidden Z whenever the first bit is one. Every cut test and classical transition passes, but the square acts as hidden Z. There are two sectors where the scalar case had one. Add a third gap, with S₃ similarly controlled by the first bit and applying a hidden X. The two independent root loops now generate the full hidden matrix algebra. This costs one further coherent qubit. It violates projective consistency on the whole copied space, identifying the precise step that excluded this possibility.
