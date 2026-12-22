# The Independent Translation Theorem

This is the operator reduction for [the replacement proof](README.md). We use the scalar-total and relative crossing results of [the overlap study](prior/README.md). The setup is a nonzero finite-dimensional solution after eliminating the two outside products, fixing heavy signs and taking the sectors used there. At each site i put

    P = product of all tags,    F = A+B+C,    X = F+C,    Y = F+B.

Subscripts denote sites. Plus denotes the product of commuting involutions at a single site. Across sites use ordinary word order. A,B,C are the three membership products, internally commuting in each family. Write d,e,z,h for the ab,ac,bc,abc tags. These high tags all commute with one another. The eight tags in membership order 0,a,b,ab,c,ac,bc,abc are

    P+F+d+e+z,   F+B+C+d+e+h,   B+d+z+h,   d,
    C+e+z+h,     e,             z,         h.

The P and F letters have signed exchanges with one another including within each family, and F has scalar total. At i the three neighboring P letters act by the same conjugation on all local letters. For neighboring i,j the earlier result gives scalar signs for Xᵢ against Yⱼ, and with [x,y]=xyx⁻¹y⁻¹ it gives

    [Bᵢ,Fⱼ] ≍ [Aᵢ,Cⱼ],     [Cᵢ,Fⱼ] ≍ [Aᵢ,Bⱼ].

Here ≍ means equality up to a scalar sign. The second formula follows by interchanging the names b,c. All conclusions below about centrality refer to the entire group of surviving letters.

First clear d when 0,a,b are all available by multiplying d into those three and setting d to I. Do the corresponding operations on e for 0,a,c and z for 0,b,c. Each moved factor commutes with its receiving rows, each original P,A,B,C is unchanged and no unavailable type is used. Keep h.

## 1. The Missing Tag Theorem

For a local letter w, say it is signed against F if each [w,Fⱼ] is scalar. We can pass to nonzero joint sectors so that

1. z and h are signed against F everywhere.
2. In the pair B,d either d or B+d is signed against F. In C,e either e or C+e is signed against F.
3. If tag b is absent at i then [Fᵢ,Cⱼ] is scalar for all j. The reflected statement holds for c. If 0 is absent at i, PᵢFᵢ is signed against every letter.

Here is a proof. Work at neighboring sites i,j and omit subscript i on the local letters. The following commutator identities follow by cancelling commuting tails and using the previous X,Y sign.

    [d,Fⱼ]=[d,Cⱼ],    [e,Fⱼ]=[e,Bⱼ],    [z,Fⱼ]=[z,Aⱼ],
    [B+d,Fⱼ] ≍ [A+d,Cⱼ].

For the last equality compare B+d with A+d by multiplying by X, then use Yⱼ=FⱼBⱼ=CⱼAⱼ. If a is absent A+d=e+h, so the last expression is trivial. If b is absent B+d=z+h and A+d=F+C+z+h, giving

    [z,Fⱼ] ≍ [F,Cⱼ].

The same argument reflected handles missing c.

We detail the centrality checks, which are important when no original exchange assumption is available. Any defect [wᵢ,Fⱼ] commutes with tags at a site k neighboring j other than i. Indeed replace Fⱼ using its scalar total. Within the commutator only the other neighbors of i remain, up to signs, since F exchanges internally by signs. Those two sites avoid k by girth five. Thus the defect can act only at i and its neighbors. The same fact with endpoints switched applies to [Fᵢ,wⱼ].

For b absent, the two expressions for the z defect therefore leave just i,j. At j it commutes with B,C,d,e,z,h from the first expression and with Pⱼ from the second. At i it commutes with F,P from the first and with z from the second. Commuting with z forces the defect to square to identity by inversion, hence it commutes with Fⱼ too. For each w=B,C,d,e,z,h at i, z commutes with w and [w,Fⱼ]. For B,C use the displayed alternate expressions with A and Cⱼ or Bⱼ, for d,e use their tails, for h use its trivial exchange. Thus z commutes with Fⱼ w Fⱼ, which implies [z,Fⱼ] commutes with w. This proves centrality and includes the reflected case.

For 0 absent, d+e+z=P+F and

    [d,Fⱼ]=[PF,Cⱼ],     [e,Fⱼ]=[PF,Bⱼ].

Consider the first defect. At i and its neighbors, all B and all high tags away from i commute with it using [d,Fⱼ] and the absence of triangles. For C at any neighbor, and for d and B at i, use d=(PF)(e z). More explicitly conjugation by Fⱼ maps d to a signed PF times the images of e and z. Consequently the defect d(FⱼdFⱼ) is, up to sign, (e z) Fⱼ(e z)Fⱼ. In this last expression one must check commutation with the *defects*, not with Fⱼ separately. The e defect [e,Bⱼ] commutes with d and B at i. The z defect commutes with d and B at i by the preceding z argument, which used no missing-tag hypothesis for this particular fact. Both defects commute with every neighboring C by their expressions with Fⱼ. Since e and z commute with one another's defects (use [e,Bⱼ] and the z argument), their product gives the displayed defect up to sign. At i the remaining e,z,h,C commute with [d,Cⱼ]. Pᵢ commutes with [d,Fⱼ], and all neighboring P commute with [PF,Cⱼ] because they meet j or equal it. Fᵢ commutes with [d,Fⱼ]. The defect commutes with d and so also with Fⱼ. At other neighbors the F letter is generated by A,B,C. For A there use [d,Cⱼ], since d contains a. This proves centrality. Reflect for e. The product d+e+z=P+F then gives signed z exchanges on the resulting sector. Also d,e,z now have signed exchanges with all B,C by the tail identities and commute with every high tag. Their product P+F has signed P exchanges by the fixed-letter relations. This last assertion concerns only the product. Hence PᵢFᵢ is signed against every letter.

All the central commutators above are involutions. Fix joint eigenvalues. The remaining z tags have either been cleared or handled. A remaining d is absent, cleared, or covered by missing a,b or 0. This proves all three claims.

## 2. Local coordinates

Take the formal global binary letter space on P,F and the local blocks Wᵢ with basis B,C,d,e,z,h. We keep even missing letters in the space. Relations will be imposed separately. Use a formal plane Rᵢ for the three neighboring F actions, with generators rⱼ (j neighboring i) modulo their sum. Nonneighbors mean zero. The product of the three neighbors acts trivially on Wᵢ because the total is scalar.

In span(B,d) choose a basis with at most one exceptional direction b lacking signed F exchanges, using part 1. Choose a basis of the full subspace signed against F within the pair and complete it if needed. If there is an exceptional direction one can always choose B itself. Make the analogous choice c in span(C,e). Use all other basis letters, including z,h, as H. These are signed against F. In the following construction the letters b,c in lower case are basis vectors and are distinct from the row names.

For b take the quotient U of Rᵢ by the subspace whose actions on b are signed. Similarly obtain V for c. Omit an absent direction. Record all known signs, including those on H, and extend the sign functionals linearly on Rᵢ for b,c. This specifies baseline exchanges between F and W. In particular all changes of signs that we use respect the zero sum of the three neighbors.

If some neighbor m lacks tag 0, conjugation by the common P flip agrees up to signs on Wᵢ with conjugation by Fₘ, by part 1. Use that direction in U,V for every neighboring P and take the baseline signs to be those for Fₘ times the actual signs against PₘFₘ. Any second such m gives identical projected actions and compatible signs, by the quotient just taken. There is no independent flip at i in this case.

Otherwise use one flip t. In H choose a basis adapted to the subspace signed against the common P flip. Put the actual signs there and extend linearly over Wᵢ. Leave t against b and c adjustable, even when the input happens to have further signs there. Nonneighbor P actions are zero. This choice is sufficient because no missing equation will require a sign on an active b or c against this independent flip.

The local binary space Qᵢ has the Wᵢ coordinates and action coordinates U,V and possibly t. Its **only adjustable positions** are

    b against U,   c against V,   t against the unsigned basis of H,
    t against b and c if t exists.

This is the graph of [the Three Matching Theorem](Matching.md). In particular b against c is fixed. The projection qᵢ of a global word uses its Wᵢ block and the following actions of letters at neighboring sites j. All other actions are zero.

|Letter at j|U|V|flip|
|---|---|---|---|
|F|rⱼ|rⱼ|0|
|B|0|rⱼ|0|
|C|rⱼ|0|0|
|d,e,z,h|0|0|0|
|P|0|0|t if independent, otherwise use the chosen Fₘ row|

Plane entries mean their quotient images. In particular A=F+B+C has zero action.

## 3. The two-site swap

Complete the baseline form K₀. Use actual signed P,F exchanges and same-site commutation. Take B–B, C–C and high–high exchanges to be zero. The only high versus B,C exchanges requiring a baseline choice are dᵢ against Cⱼ and eᵢ against Bⱼ. Use their Fⱼ baselines by the tail identities. For every Bᵢ,Cⱼ choose the unique bit giving the original signed exchange of Yᵢ=FᵢBᵢ with Xⱼ=FⱼCⱼ. Nonneighbor entries are zero. These prescriptions are compatible since each last equation uses only its own Bᵢ,Cⱼ bit and previously assigned entries.

Temporarily tensor the original letters with auxiliary Pauli words of form K₀, so every prescribed baseline sign is cancelled. We use this convention only to prove multiplication identities. On words of even global parity the auxiliary value is a scalar, so no auxiliary dimension is counted. Write w[s] for conjugation by a fixed P,F word with action s at its site. A translated elementary letter in the B,d block uses only U and the common flip, one in C,e uses only V and the flip, and H uses only the flip. These definitions use actual fixed translations, choosing a preimage on the relevant block.

In the cancelled convention Fᵢ,Fⱼ commute and Yᵢ,Xⱼ commute. Expanding and conjugating gives

    Cⱼ Bᵢ = Bᵢ[Fⱼ] Cⱼ[Fᵢ].

For dᵢ against Cⱼ the same rule holds without the shift of Cⱼ, since dᵢ commutes with Xⱼ=AⱼBⱼ=FⱼCⱼ after cancellation. Reflect for e. The other pairs of elementary letters commute and the action table gives zero effective shifts. Thus swapping an earlier-site letter w with a different-site letter v replaces each by its translate under the other's projected action.

This rule remains true when w,v start with arbitrary translations. Indeed fixed conjugations can realize arbitrary independent R and P actions on **two** sites. At least two neighbors of either site avoid the other by the Petersen girth, and they span its R. Either avoiding P implements the common flip. For the dependent flip case choose a representative in R. Conjugate the unshifted identity simultaneously, using that fixed conjugations commute. For an H combination in a block the rule follows by moving its two constituent letters in succession. In particular any incoming F shift acts trivially on that combination after cancellation.

At one site translations of B,d by F commute with C,e,z,h left unshifted. For B use [B,Fⱼ] ≍ [A,Cⱼ], for d use [d,Cⱼ]. Each right hand side commutes with C,e,z,h there. Any F action is represented by one neighbor or zero. Interchanging the two blocks and conjugating by common fixed actions proves commutation for independent U,V translations with the same flip. Within a block one translates all its letters together, since the remaining H letters are F-invariant. Hence at each fixed action coordinate the translated W letters commute. This verifies every local relation needed below, even though different flips need not commute with each other on the free letters.

## 4. Multiplication defects

Define Gᵢ by the local involutions and all commutations except the adjustable positions. Its binary abelianization is Qᵢ. Write W for the elementary abelian block of local letters and S for the elementary abelian action block. The kernel of projection to S has a presentation by copies W[s], s∈S. Impose the group laws of W in each copy, and identify copies of each basis letter along the directions required to commute with it. Indeed S acts by index translation on that presentation. Its semidirect product with S maps to Gᵢ by sending a copy to the indicated conjugate, and the inverse sends W to copy zero and S to itself. This proves the presentation in both directions.

Part 3 therefore defines an evaluation of this kernel by actual translated local operators in the cancelled convention. Restrict to Gᵢ′, the kernel of projection to all of Qᵢ. Its image Nᵢ acts on the original space tensored with identity, since every W letter occurs evenly and translating fixed words occur twice. The translation rule respects the copies including negative signs because the prescribed baseline signs were cancelled first. To be precise about the change of basis, a vector of H can be a product of signed directions from different blocks. Translate that product using a common P representative when needed. F translations then have no effect on it. A translate of an exceptional basis letter can be chosen within just its original block. During a two-site swap, one can expand a translated word back into its six original letters, using a common representative for each constituent combination. Any H product created by this expansion remains unchanged by the incoming F shifts. The only shifts from other W sites are F shifts. This is why independent F representatives in the two blocks present no problem.

Here is a direct way to verify that no defect from reordering is lost. In a global word first push fixed letters right by conjugation. This translates the letters they cross. Next sort the site blocks, keeping the order within each site. The two-site rule translates each constituent by the action of the other when they interchange. In the local projection to Gᵢ an occurrence at i is a W letter, and every other occurrence is pure action. Moving the latter to the right gives exactly the same list of translated letters at i when the total global parity is zero. Indeed earlier occurrences from a site ordered after i cross from the left. Later occurrences from a site ordered before i cross from the right. For any such earlier-ordered site the sum of its later actions equals the sum of its earlier actions by even parity. Fixed letters contribute their earlier actions directly. This argument can use the original B,C,d,e,z,h individually. Their translates depend only on the indicated quotient directions, as just proved.

Thus every zero-parity word in the cancelled convention evaluates to the product of the images of its projected kernel words. The Nᵢ commute pairwise, also seen by swapping two even lists of translated letters. Conjugation on Nᵢ is the local projected conjugation. For a remote letter move it through an even list. Its own accumulated shift is zero and it shifts the entire list by its action. For a local or fixed letter this is the definition. These statements hold on the original factor as well. In particular the product of the Nᵢ is normal.

## 5. Stabilizer accounting

Let D be the original dimension on the chosen sector. Pick a joint isotypic summand of the commuting Nᵢ. It has form (⊗ Uᵢ) ⊗ M, with irreducible Uᵢ and multiplicity M. This is the finite-dimensional star algebra decomposition, obtained by decomposing each algebra and restricting the others to its commutant. Global words permute these types through the binary label space because words of zero parity act by kernel factors and scalars. Let T stabilize the chosen type and k be its codimension. Orthogonal translates give

    D ≥ 2^k dim M ∏ dim Uᵢ.

For Tᵢ=qᵢ(T), the preimage of Tᵢ in Gᵢ preserves the equivalence class of the kernel representation on Uᵢ. Choose a section s of Qᵢ, and for each point x in Tᵢ a unitary intertwiner J(x) implementing its conjugation. The lift n s(x) ↦ ρ(n)J(x) is well defined. By Schur's lemma its multiplication has scalar multiplier depending only on x,y, since the kernel defect s(x)s(y)s(x+y)⁻¹ is implemented by ρ. Associativity gives a cocycle. Its commutator form Bᵢ on Tᵢ is alternating and binary because commutators in a central extension of an abelian group are bilinear and these labels have exponent two.

For each global label in T choose one word. On the summand its operator is the tensor product of the local lifts of the projected words times a unitary on M, by the commutant property. Comparing the product for two labels with the word for their sum leaves a zero-parity word. The local kernel factors cancel by part 4. Undoing the auxiliary Paulis contributes their scalar multiplier with commutator K₀. Hence the multiplicity unitaries form a projective representation of T with commutator form

    B_M = K₀|T + Σ qᵢ* Bᵢ.

Its rank is at most 2 log₂ dim M by the signed symplectic bound. By [subspace transfer](Matching.md), choose allowed changes Cᵢ with rank(Bᵢ+Cᵢ|Tᵢ) ≤ 2 log₂ dim Uᵢ. Set

    K = K₀ + Σ qᵢ* Cᵢ.

Rank subadditivity on T and at most 2k extra rank outside T give

    rank K ≤ 2k + rank B_M + Σ rank(Bᵢ+Cᵢ|Tᵢ) ≤ 2 log₂ D.

This bound uses the actual local kernels. It does not require the input to have all exchange signs.
