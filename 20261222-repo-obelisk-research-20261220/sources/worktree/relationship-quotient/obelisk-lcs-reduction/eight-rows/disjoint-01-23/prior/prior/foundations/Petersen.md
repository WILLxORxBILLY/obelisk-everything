# The Closed Pentagram Theorem

Let a binary LCS have five rows forming an odd dependency and three more rows. Suppose **every variable occurs in the five rows**. Whenever there is a finite-dimensional operator solution there is a signed tensor Pauli solution in no larger dimension. In particular the two minima agree. There is no restriction on parallel classes, coincidences of operators, or prescribed signs. The proof below is a written research derivation. Lean checks selected group identities, and the finite calculations have separate replays.

The [Shared Product Theorem](Shared.md) extends the result to the case where every outside variable belongs to all three extra equations.

[Interactive geometry](index.html) · [Explicit system](order.lcs) · [Lean](Probe.lean) · [Exact test](audit.py)

## 1. What the record forced

A row means pairwise commuting Hermitian involutions multiplying to its specified scalar sign on a nonzero complex space. Use the five-row reduction of [Triangle](../../triangle/README.md) and the pentagram normal form in the [corrected seven-row study](/Users/will/Developer/obelisk-v7/research/v7/relationship-quotient/obelisk-lcs-reduction/seven-rows/README.md). Here are the inputs. Columns on the dependency have weight two or four. Every weight-four factor meets all others. Fix their joint values. The ten merged edge products P_e must form K5 and are three-qubit pentagram observables with multiplicity. Disjoint edges anticommute and incident ones commute. The binary kernel of their labels is the cut space. Every factor at e has core support contained in {I,P_e} because it commutes with both endpoint stars, whose labels span the perpendicular of P_e. All reductions to a nonzero sector preserve the original signs.

At each edge merge equal three-bit memberships in the extra rows. Call these eight possible commuting products tags. Missing tags mean I. Write G_ae for the product of all tags at edge e containing extra row a. Each of the three families G_a is commuting with scalar total. This uses the no-outside hypothesis. Operators at distinct sites can fail to commute only along the disjointness graph, the Petersen graph. Write N(e) for its three neighbors.

### The Petersen Commutator Theorem

For any two families and adjacent sites e,f, the group commutator K_ef=[G_ae,G_bf] commutes with **every original factor**. The result holds for any number of commuting families with scalar totals on this graph.

First let k differ from e,f. For a factor at k meeting both core edges there is nothing to move. Otherwise suppose k neighbors e. Because there are no triangles, k does not neighbor f. Solve G_ae using its family product. In the commutator with G_bf all replacements outside N(f) cancel, since they commute with G_bf and with the other replacements. The only replacements left are the other two neighbors of f. Neither can neighbor k, by absence of four-cycles. Thus the factor at k commutes with both remaining products. The case k neighboring f follows by inversion and symmetry.

Now slide G_ae across the product of family b on N(e). It commutes with this product by the scalar total and the commuting nonneighbors. For each neighbor j the slide introduces K_ej, which commutes with the b factors on the other two neighbors by the third-site conclusion. Hence the ordered product of the three K_ej is identity. Express K_ef using the other two. Both commute with every factor at f. Swapping the families proves the endpoint e case. This argument does not reorder the three commutators without justification. See the group calculation in [Probe.lean](Probe.lean).

Since conjugating a commutator of involutions by either generator inverts it, these central commutators are involutions. Fix joint eigenvalues. All aggregate exchanges are now signed.

For exchanges between P and G one may use the triangle flip in the seven-row study. Here is the argument. A triangle of K5 is a cycle and hence its sign flip on the core edges is implemented by a core Pauli. Let a prime denote reversing the P_e term at a site. In one family, multiplying the flipped total by the inverse total gives the product of G_ae' G_ae on that triangle equal to identity. Different members there still commute after flips, since independent flips on any two distinct core labels are possible. Triangle labels are independent, so each ratio, equal to the inverse product of the other two, has only identity core support. It is an involution since flipping inverts it. Each ratio commutes with all original factors. At its own edge use the other two ratios, at an incident edge use the original ratio, and at a disjoint edge use a triangle through one endpoint of the disjoint edge. Thus on a further joint sector each G has a single core label and all P,G exchanges are signed.

### The Tag Reduction Theorem

Use D_a for the double tag missing a and H for the triple tag, separately at each site. The D and H operators all commute globally since every two of their memberships intersect. Call them the high tags. The single tag at a equals G_a times H times the two doubles containing a. The zero tag equals P times the three G's times all three doubles. A missing single or zero therefore imposes a local equation on high tags with right side a product of P,G. Absent high tags are already I.

Drop any high tag appearing in no such equation by setting it to I and reconstructing the available singles and zero. For each retained D_a, pick a defining equation in which it occurs. All other high factors in that equation commute with every G_a at every site. Its right side has signed exchanges with all G. Thus D_a has signed exchange with the entire a family, and commutes with the other families. H commutes with all G. No assumption on the exchanges of the single tags outside their rows is needed.

Do ordinary binary elimination on these high-tag equations at each site. Retain free high tags as independent formal generators D (including H if free). Pivot tags are products of free tags and same-site P,G. A consistency equation involving only P,G is retained with its actual sign. The operators used in each local equation commute. Whenever the zero tag is missing at f, P_f equals the three G's times the three doubles. Consequently every free tag everywhere has signed exchange with this P_f. These conclusions refer to the actual retained factors before Pauli reconstruction.

The only remaining potentially unsigned exchanges are between a free tag at e and a disjoint P_f. Conjugation by any of the three such P_f has exactly the same action on tags at e, namely the core flip. The following argument handles these exchanges simultaneously, including sites with two free tags.

### The Local Flip Theorem

Here are details of the dimension bound so that choosing an exchange sign cannot silently increase the required dimension.

Use a formal binary letter space V on all P,G and the free high tags, before quotienting by any relations. For v in V write d_e(v) for the free tag bits at e and t_e(v) for the parity of P letters disjoint from e. If all tag–P exchanges at a site are scalar, keep them as given. Otherwise call e active. At an active site no disjoint edge can lack a zero tag. Start with an alternating form K₀ for the established signs, with zeros in active tag–P positions. The admissible changes we will use are

    K = K₀ + Σ_e (ℓ_e(d_e) ∧ t_e),

where ℓ_e is any binary linear functional on that site's free bits and α∧β(v,w)=α(v)β(w)+α(w)β(v). The sum is over active sites. We prove some such K has 2^(rank K / 2) no greater than the given dimension.

At each active site let L_e be the group generated by its commuting free involutions and one formal involution r. The only imposed relations are the elementary abelian relations on the free involutions and r²=1. It maps onto the binary space Q_e of pairs (d,t) by abelianization. Evaluate the kernel L_e' on the original space by using any disjoint P as r. Denote the resulting normal group by N_e. Concretely it is generated by conjugates of [D,r] within the site group. Evaluation on the kernel is independent of which disjoint P is used, since words with even r count involve only tags and their flips.

Every G centralizes N_e since its exchanges with all local generators are signed. Every free tag at another site f centralizes N_e too. Choose the disjoint P used for r to meet f or equal f. This is possible for any f different from e. The same argument shows different N_e commute, since the other group's r can be chosen to meet e. The P letters normalize N_e, acting by the local flip for disjoint P and trivially otherwise. Consequently the product N of the N_e is normal in the generated operator group. Modulo N and scalar phases that group is elementary abelian.

Choose one joint isotypic summand for the commuting groups N_e. In finite dimensions one can use their generated complex star algebras. The summand is a tensor product of irreducible spaces U_e and a multiplicity space M. The binary words permute the joint types, since N and scalars preserve each type. Let T ≤ V stabilize this type, with codimension c. There are 2^c orthogonal translates, so

    dimension ≥ 2^c dim(M) ∏ dim(U_e).

Let T_e be the image of T in Q_e. It stabilizes the local irreducible type. Choose ordered representatives s_e(d,t)=D^d r^t in L_e, and on U_e choose unitary intertwiners J_e(q) implementing conjugation by s_e(q) on the kernel representation ρ_e, for q in T_e. Choose the identity for zero. By irreducibility,

    J_e(q)J_e(q') = ω_e(q,q') ρ_e(s_e(q)s_e(q')s_e(q+q')⁻¹) J_e(q+q').

The scalar ω_e is a cocycle by associativity and intertwining. Its commutator ratio is an alternating binary sign form B_e because T_e is elementary abelian. This is a projective obstruction on the stabilizer. The intertwiners themselves need not commute up to signs on all T_e. On S_e = T_e ∩ {t=0}, the section is a homomorphism. Thus B_e restricted to S_e has rank at most 2 log₂ dim(U_e) by the usual signed-exchange bound.

To track the other factor, order each global word with free tags first, then P and G. For v,w in T its multiplication defect relative to the word for v+w is a scalar sign from the ordered K₀ swaps times the product over sites of the kernel elements

    s_e(q)s_e(q')s_e(q+q')⁻¹,    q=(d_e(v),t_e(v)), q'=(d_e(w),t_e(w)).

Indeed moving the P part of v across the free tags of w flips exactly the indicated sites. The local defect is D^d (r^t D^d' r^t) D^(d+d'), which is the flipped product left over after collecting tags. Distinct site factors and their flips commute by the choice of r above. All other swaps already have scalar signs. The word restricted to the joint type equals the tensor of the J_e times a unitary on M by the commutant property. Cancelling the kernel factors in the two multiplication formulas shows that the M operators have projective commutator form

    B_M = K₀|T + Σ_e pullback(B_e).

In particular rank B_M ≤ 2 log₂ dim M. The signed-exchange bound here applies to projective unitary lifts as well, since their squares are scalar and may be rephased.

If T_e contains a vector q* with t=1, choose ℓ_e on S_e by ℓ_e(d)=B_e((d,0),q*) and extend linearly to the free bits. Otherwise use zero. This kills the mixed part of B_e, leaving rank equal to its restriction to S_e. By rank subadditivity and the cost of adding c rows and columns,

    rank K ≤ 2c + rank B_M + Σ_e rank(B_e|S_e) ≤ 2 log₂ dimension.

This proves the bound, without choosing signs for noncentral pairs in the original solution.

### The Sign Preservation Theorem

Realize K by Pauli words on rank(K)/2 qubits, sending the radical to zero in labels. All actual scalar relations among P,G can be matched simultaneously. Indeed their binary vectors pair trivially with every letter for K₀ and K. For an active e such a relation must have t_e=0, since otherwise conjugation by it would force the flip of **every** free tag there to be proportional to that tag. The already signed exchanges with G cannot cancel a nonscalar flip. Thus the adjustable part vanishes against every relation, as does the signed part. The ratio of the actual and reconstructed scalar phases on the relation space is a sign character, since both use identical P,G swaps and squares. Extend the character to all P,G bits and negate the corresponding generators. This also handles dependencies involving all three extra rows.

Reconstruct pivot tags by the same local equations. A pivot formula containing P_f can occur only where the zero tag was absent. All free-tag exchanges with those P_f are fixed. Hence exchanges among reconstructed high tags and between high tags and G are exactly as required, including after unused tags are set to identity. The singles in row a are products of G_a and high tags containing a, a commuting set. At incident sites all reconstructed factors commute, because the only adjustable signs concern disjoint sites. Reconstruct the zero tags last. The core products and extra products have their prescribed signs. Split merged types by putting the product on one representative and identity on the rest. This proves the theorem.

### The Three Outside Rows Theorem

If the variables already on a core have a fixed signed Pauli realization on the same space as a solution, any extension by at most three equations that uses arbitrary further observables also admits an extension by signed Paulis on that space. The hypothesis is about the **given** core operators. Equal core minima alone do not supply it.

Merge the outside variables by membership. The outside tags of weight at least two all commute with each other. Call a row required if it lacks an outside singleton. In each required row the product of high outside tags equals a fixed signed Pauli W from the core row factors. These W commute with each other. Drop outside high tags meeting no required row. If two have the same required support and one has smaller full support contained in the other, combine them on the smaller support. Both original factors commuted with all tested core terms there. Singletons will absorb the products on unrequired rows.

There is at most one free high variable after binary elimination. For zero required rows none remain. For one, either a single high variable suffices or the two different doubles containing that row remain and their product is prescribed. For two, the double on both required rows can absorb the triple when both exist. The distinct nonempty supports on those two rows have nullity at most one. For three, the three doubles span the even plane and the triple is independent of it. [audit.py](audit.py) checks all 128 outside masks. In 105 cases there is no free bit and in 23 there is one.

If a free involution F remains it commutes with each W. Each solved tag is a product of W's times I or F. Required commutation with an individual core Pauli either holds independently of F or prescribes a signed exchange for F. Expand F in the Pauli basis. Every nonzero coefficient is on a word satisfying all these signs and commuting with all W, since conjugation by each Pauli is diagonal in that basis. Use any such Hermitian word. The required products are unchanged and outside singleton variables can now be set to the signed product of the other factors in their row.

Two consequences follow. With a five-row odd dependency a solution of dimension eight has core multiplicity one. Every edge factor is a signed identity or core Pauli by the two-term involution equation. The heavy factors are scalar. Hence any gap in this regime requires dimension at least 16, by divisibility on the pentagram sectors, **and** an outside variable. With a six-row shortest odd dependency, dimension four is likewise excluded for a gap by the small sector and square arguments of the seven-row study. More generally the closed theorem also applies if each extra row's on-core product is already scalar in a solution. The outside products then form a separate at-most-three-row signed system, necessarily classically consistent by the small odd dependency exclusion.

## 2. What it did NOT force

### The Controlled Exchange Theorem

[order.lcs](order.lcs) gives eight actual equations with seventeen distinct columns, in one-based notation with a trailing sign bit. The first five rows are the pentagram with edge 01 split across all eight memberships. All other edges have tag 000. The last three rows select the individual membership bits at 01. The incidence rank is seven. The unique dependency is the odd pentagram.

Let P be the core word on edge 01 and B the word on 23. Write Π±=(I±P)/2. On the core times two ancilla qubits take

    A = Π+ ⊗ ZI + Π− ⊗ IZ
    C = Π+ ⊗ IZ + Π− ⊗ ZI
    D = I ⊗ diag(1,1,1,−1).

Extend core words by identity. Use P for tag zero. For nonzero bit pattern t use A^t₀ D^t₁ C^t₂. Each extra product is positive by parity. The ancilla factors cancel in the core product too. B swaps the two projectors, so AB=BC although A and B neither commute nor anticommute. These are variables 2, 15 and 5 respectively. The normalized Gram matrix of I,AB,BC,AC has rank three. Replacing AB by BA gives rank four. The first order and the second order use exactly the same masks. The [prior abstract example](../review24/Review.md) used an anticommuting A,C pair. Here they commute, so the specific common-kernel exclusions from that example do not transfer.

The noncentral solution has dimension 32. Sending all nonzero tags to identity gives a Pauli solution in dimension eight, already forced by the pentagram. Thus this exact ordering collision produces **no minimum dimension gap**. The test computes the two realizations and all pairwise row commutations using Gaussian dyadic entries, which are exactly representable at these sizes. No inference from numerical rank tolerance is used.

## 3. Exact minimum repair

On two inputs with the fixed eight unsigned supports in order.lcs take either all positive signs or the displayed signs. The targets are 1 and 8. By Obelisk.recovery_iff_constant_on_fibres the constant support reading cannot recover the dimension. The single supplied binary probe reading the fifth sign attains recovery, with decoder 0 ↦ 1 and 1 ↦ 8. This minimum is restricted to that pair with no further observations. The native finite and local recovery calls check it. On the separate two-label word problem AB and BC have identical evaluated operators, so the same theorem excludes decoding the label from that reading. One label bit suffices. Changing the order changes the observation.

## 4. Next foundational reduction

The unrestricted eight-equation question remains open here. For the pentagram branch with outside variables and multiplicity greater than one the products of the three on-core families may be nonscalar. The third-site rerouting proof then lacks its cancellation at an endpoint. One must handle those missing products or exploit them for a gap. A shortest odd dependency of length six, seven or eight is also possible and the Petersen reduction does not cover those regimes. The shared-only extension removes that particular outside pattern. A remaining pentagram gap must involve at least one outside variable occurring in just one or two extra rows. The earlier 18- and 19-row examples in [Free](../../free/README.md) use a different incidence geometry and their deletion certificates prohibit merely dropping rows to reach eight.

### Reproduction

Run `bash replay.sh` from this directory with the prior studies, shared Lean cache and native tools in place. [Probe.lean](Probe.lean) checks the abstract group rerouting and endpoint identities, the eight Pauli rows, the constant-reading collision and guarded action. See [axiom output](Probe.log). The local flip argument, sector bounds, outside extension and graph-to-group interpretation are written proofs outside Lean. [prior.sh](prior.sh) replays the previous ordering collision, 26 native controls and the patched Wave 8 bound, completion and witness. The updated code in the previous review comes from the v7 copy. [native.py](native.py) checks the comparison rank, eight row products and repair with the [checked digest](native/petersen.checked). The visualization is a draggable projection of the incidence graph. Its depth is a layout choice, with edges determined solely by disjointness.
