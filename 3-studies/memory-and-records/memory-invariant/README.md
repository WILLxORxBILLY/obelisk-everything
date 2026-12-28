# What survives a change of memory?

Obelisk · 12 December 2026 · [Interactive 3D proof](index.html) · [Replay](#replay) · [Earlier experiment](earlier/Menus.md)

The same physical question may be asked in many combinations. How small can the memory be if every required combination must give the same answers? Count the independent binary directions that must survive, then ask how many can share a qubit as anticommuting partners. The sharing must respect both the requested products and the signs around closed chains of products.

For six cells arranged as a path the cost is 64 dimensions per station. Rearrange the same five links as a star and it becomes 1,024. The graph here describes where a pair of coordinates is **allowed** to share a qubit. Every missing link carries a consistency demand specified below. The graph is an input to this experiment.

| Theorem | Conclusion | Scope |
|---|---|---|
| [The Doubling Gap Theorem](#the-doubling-gap-theorem) | The minimum common dimension is either 2ⁿ or at least 2ⁿ⁺¹. | All menus, arbitrary finite quantum devices |
| [The Signed Lift Theorem](#the-signed-lift-theorem) | Minimize the number of retained directions minus half the commutator rank. | Exact for Pauli encodings on Bell pairs. Decides the unrestricted 2ⁿ threshold. |
| [The Free Cell Theorem](#the-free-cell-theorem) | One and two extra cells both bring the Petersen cost to four qubits. | Exact unrestricted costs for every two-cell menu with any number of added unaudited cells |
| [The Copy Pairing Theorem](#the-copy-pairing-theorem) | Two or more copies can simultaneously reach the quantum floor. | Reuse within each copy only |
| [The Neighborhood Deficit Theorem](#the-neighborhood-deficit-theorem) | Minimum dimension equals 2 raised to the cell count plus the largest shortage of neighbors. | Exact unrestricted costs for every graph in the stated family |

These are mathematical results for a specified test. The names identify statements. Historical priority remains open.

## The contract

There are n ≥ 1 cells, q = 2ⁿ and V = F₂^(2n). A label gives two bits per cell. B(x,d) sums the two cross products in each cell modulo two. Let χₓ(d) = (−1)^B(x,d). The source supplies an arbitrary bipartite state ρ_d for each offset d before questions arrive. Both stations have fixed binary single-question detectors, no messages and no free shared randomness. Count every retained resource. For every x,y,d require

    Tr ρ_d (Aₓ ⊗ Cᵧ) = [x=y] χₓ(d),        A₀ = C₀ = I.

A menu selects triples {x,y,x+y} of nonzero distinct labels with B(x,y)=0. At d=0 the left station may be asked for two simultaneous signs. The right station can be asked to reproduce either sign or their product using the corresponding single question. All three challenges must succeed perfectly. D is the least common upper bound on the two local dimensions. No power-of-two restriction is imposed.

Here are details used in all five proofs. Initially the binary mean operators are Hermitian contractions. On each pure component ψ of ρ_d equality of the diagonal moment to a sign forces

    (Aₓ ⊗ I)ψ = χₓ(d)(I ⊗ Cₓ)ψ.

Indeed the two vectors have norms at most one and inner product ±1. Their norms are one, so the positive defects I−Aₓ² and I−Cₓ² vanish on the respective marginal supports. Partial trace shows conjugation by Aₓ preserves the left marginal, and likewise on the right. Thus each marginal support reduces the operators, which are involutions on the span of all used supports. The full table gives Tr σ_d AₓAᵧ = [x=y] for the left marginal σ_d by transferring Aᵧ to the right. The analogous orthogonality holds on the right.

At zero, the same norm argument identifies the two marginal signs and their parity in a joint test with the corresponding single observables on the marginal support. Compress the joint POVM to this support. Its marginals are projections. Each joint effect lies under both projections for its answers. Multiplying one marginal by the other therefore gives that joint effect in either order. Consequently each selected triple imposes

    Aₓ Aᵧ = Aᵧ Aₓ = A_{x+y}.

Conversely these equations suffice by joint measurement. Transferring products in reverse order gives the same equations on the right. Only the support at zero needs to satisfy them.

## The Doubling Gap Theorem

**If both stations fit in dimensions strictly below 2q, each has a q-dimensional block that works at every offset. These blocks alone realize the experiment.** In particular, no intermediate common dimension can be optimal.

Decompose each family of involutions on its total used space into irreducible orthogonal summands by repeatedly splitting invariant subspaces. Include repeated copies. Write their sizes aᵢ on the left and bⱼ on the right. For a pure component write its coefficients as a matrix S. On a nonzero block pair the transfer equation becomes

    Aₓ Sᵢⱼ = χₓ(d) Sᵢⱼ Cₓᵀ.

The two positive products of this matrix with its adjoint commute with the respective irreducible families. Their eigenspaces are invariant, so they are scalar. Thus aᵢ=bⱼ=a and the matrix is a scaled unitary. Call a pair active at d if some component has such a nonzero matrix.

**How many offsets can one pair cover?** The possible equivalences for a fixed pair, if nonempty, form a coset of the subgroup H of offsets whose signs can be implemented by conjugation on the left block. The active offsets are a subset. Put h=dim H. Implementers U_d are unique up to phase by irreducibility, so multiply projectively. Phase each to square to I. Pairwise commutators are scalar signs, bilinear under addition of offsets, and alternating. Every U_d with d≠0 has trace zero because some Aₓ changes its sign under conjugation.

There is a subspace of H of dimension at least ⌈h/2⌉ on which this commutator vanishes. Split off nonorthogonal pairs successively, retaining one vector per pair and all radical directions. For t independent commuting implementers from this space every nonempty product has trace zero. Expanding their joint sign projectors shows all 2ᵗ sectors have dimension a/2ᵗ. In particular

    2^⌈h/2⌉ divides a.      If a < q, the pair covers at most q²/4 offsets.

**Why small blocks cannot take turns.** At each offset the q² orthogonal observables restrict to an injective family of q² linearly independent matrices on the participating left blocks taken together. The direct sum of those matrix spaces has dimension Σ aᵢ². Counting a left summand again for each active right partner can only increase this sum. If all active pairs have size below q, sum over q² offsets to obtain

    q⁴ ≤ Σ_{i,j} (# active offsets for i,j) aᵢ bⱼ
       ≤ (q²/4)(Σ aᵢ)(Σ bⱼ) < q⁴.

Thus there is a pair of size at least q. It is unique because both budgets are below 2q. On either side the remaining sizes sum to less than q, so their squared sum cannot reach q² at any offset. The large pair must participate at every offset. Now h=2n, whence q divides a and a=q.

On this block the q² labels have distinct conjugation characters under the U_d. They are trace orthogonal because conjugation flips the sign of each cross product for some d. The block at zero inherits the menu equations by projecting the support identities onto the nonzero invertible coefficient block. For each d use the normalized unitary intertwiner as the coefficient matrix of a maximally entangled state. This recovers the whole table and proves the claim. This argument permits mixed sources and different support subspaces for different offsets.

## The Signed Lift Theorem

The next formula uses only binary linear algebra on a menu. Its scope is exact for signed tensor Pauli observables with transpose on the other side, a maximally entangled state at zero and Pauli shifts for other offsets. It also gives an upper bound for general devices.

Start with a binary symbol eₓ for each nonzero label. Impose eₓ+eᵧ+e_z=0 on each selected triple, obtaining a space W. The map π sending eₓ to x is onto V. An alternating form K on W is admissible if it passes both checks below.

1. On each selected triple K(eₓ,eᵧ)=0.
2. Take any set of selected triples using every label evenly. Concatenate their three-letter words. Sort the word by label, charging K(eₓ,eᵧ) for each swapped pair. The total must be zero modulo two. Testing a basis of binary row dependencies suffices.

Use any basis of W to stack the matrix of K over that of π. Define

    u(K) = rank [ K ; π ],      k(K) = u(K) − rank(K)/2,      κ = min K-admissible k(K).

**κ is exactly the number of qubits required by this encoding class. For unrestricted devices D=2ⁿ iff κ=n, and D=2ⁿ⁺¹ if κ=n+1.** The minimum is unchanged by basis changes or by renaming the labels with a linear bijection carrying the menu along. Every distinct label remains observable through π.

**Proof of necessity.** Forgetting Pauli phases gives a linear map F from W into the binary symplectic space of the register. Every relation in its kernel also vanishes under π, since the commutation signs with every shift give the characters χₓ. Pull back the register pairing to K. The kernel is contained in rad K ∩ ker π. Thus the image dimension is at least u. If rank K=2p then p anticommuting pairs occupy 2p symplectic coordinates. The remaining independent commuting directions need at least one qubit each in the orthogonal complement, since an isotropic space has dimension at most half its ambient symplectic dimension. This costs at least p+(u−2p). Sorting a closed product of triple words cancels every repeated involution. Its sign must be positive, proving the second check.

**Proof of attainment.** Quotient W by rad K ∩ ker π, of codimension u. Embed its p pairs as X,Z on p separate qubits and give each remaining radical basis vector its own X. The map π descends, so every shift functional B(π(·),d) extends to the ambient symplectic space and is represented by a Pauli shift. Distinct labels have distinct Pauli vectors. The maximally entangled trace identity gives the table, since unequal Pauli words are trace orthogonal.

Choose Hermitian Pauli representatives. Every selected triple multiplies to ±I by the first check and its vector relation. Flipping label signs solves a binary linear system with these triple sign bits as right hand side. Its only obstructions are sums over dependencies. Their signs are precisely the sorting charges by cancellation, proving sufficiency, linearity on dependencies and independence from sort conventions. A label outside the menu may be assigned any lift of its degree, so the computation can omit unused labels after adding a basis for the missing degrees.

At dimension q, the doubling proof gives a full matrix basis with one vector per conjugation character. Products must be proportional to the basis element of summed label. Commutator signs therefore define a bilinear alternating form on V. Its radical is zero because a central element of a full matrix algebra is scalar. Taking this form back along π passes both checks by the actual products and gives κ=n. The reverse direction follows by construction and the q² orthogonality bound. The doubling gap gives the assertion at n+1.

### The two-cell calculation

[Binary elimination](lift.py) gives the preceding costs without inputting a Petersen or grid cost. It fills the floor cases by ordinary signed Pauli assignments and solves the remaining 28 symmetry classes by the two tests. It then compares against the actual grid and eleven-line lower certificates for general devices.

| Two cells | Selections | κ | Minimum D |
|---|---:|---:|---:|
| Signed ordinary Pauli solution | 28,626 | 2 | 4 |
| Petersen | 6 | 3 | 8 |
| Grid or Petersen plus any further triple | 4,136 | 4 | 16 |

For a Petersen menu W has dimension six. Of 32 admissible forms, ten have rank six. They retain six directions in three pairs. On adding one missing triple only the zero form survives. Four independent commuting directions remain after the quotient and need four qubits. **Fewer directions can cost more memory when they lose their anticommuting partners.**

The unrestricted last row also uses the prior [two-cell proof](earlier/Menus.md). For a grid, the [operator certificate](Menus.lean) forces its four independent generators to commute. Their nine displayed nonzero products and identity occupy over half the label space. Hence every nontrivial product of generators is a difference of two displayed products and has zero expectation. Joint spectral expansion gives sixteen occupied sectors. For the eleven-line case the certificate forces all fifteen observables to commute, so orthogonality requires sixteen dimensions. The census verifies every menu in the last row contains one of these two witnesses up to symmetry. These arguments supply lower bounds independently of the Pauli restriction.

## The Free Cell Theorem

Add s cells, calibrate all labels and offsets on the larger space, and retain exactly the old reuse tests embedded with zero new coordinates. For any menu the new Pauli cost is

    κ_s = min_K max( k(K), ⌈(u(K)+2s)/2⌉ ).

Indeed restrict the new encoding to the old labels. The old image needs k(K) qubits and spans at least u(K) dimensions. Representatives of the new coordinate basis are independent modulo it by the shift characters. Conversely take the minimal old embedding, pad the register up to the displayed maximum and choose 2s additional vectors independent modulo the old span. Give them their new degrees and extend linearly on this span. All mixed labels can take any representatives of their degrees. The shift construction still applies.

For two original cells the following costs are exact even for arbitrary devices. Entries are log₂ D.

| Original menu | s = 0 | s = 1 | s = 2 | s ≥ 3 |
|---|---:|---:|---:|---:|
| Signed ordinary solution | 2 | 3 | 4 | 2+s |
| Petersen | 3 | 4 | 4 | 2+s |
| Forced commuting case | 4 | 4 | 4 | 2+s |

For a signed ordinary solution the original Pauli pairs and the new cells reach the floor. In each other case the representative obstruction has no admissible form descending to the four old bits except zero, by [the elimination](lift.log). A larger menu cannot restore one. Thus any floor encoding must have an isotropic four-dimensional subspace. Three qubits cannot contain one. At s=1 the doubling gap excludes all dimensions 8 through 15. Four qubits suffice by putting the old bits on four X coordinates and the two new bits on two of their Z partners. For s≥2 use all four partners and put any remaining new bits in pairs on fresh qubits. This attains the floor. The s=0 claims were proved above.

## The Copy Pairing Theorem

Take t≥2 copies of any n-cell system. Permit any compatible reuse tests within each copy, even the entire local menu. Keep the complete single-question table on all nt cells. With no additional cross-copy reuse requirements the exact common dimension is 2^(nt).

Put the first bit of every cell on X of its own qubit. Put the second bit on Z of the corresponding qubit in the next copy cyclically. Within one copy these are all on distinct qubits. The Pauli words for that copy multiply exactly with positive signs. Every original bit has a distinct binary coordinate, so all degrees and shifts survive. Orthogonality gives the matching lower bound.

For example, two fully audited two-cell memories would use eight qubits per station if the two four-qubit devices were kept separate. Joint design needs four. If all compatible cross-copy tests are also imposed the full four-cell cost goes back to eight. This comparison changes the allowed joint encoding or the test menu. No communication between stations is used.

## The Neighborhood Deficit Theorem

Take a simple undirected graph G on n≥2 cells. An edge permits sharing between coordinates of two cells. To specify the experiment without referring to any implementation, request reuse on a compatible pair x,y whenever **no edge** connects a cell in supp(x) to a cell in supp(y). A support consists of the cells where the label is nonzero. Overlap is allowed. Include the entire triple as soon as one such pair generates it. Other compatible triples need no joint test. All singles and offsets remain mandatory.

Let N(S) be the union of all neighbors of S. An independent set contains no linked pair. Allow the empty set and define

    δ = max over independent S of ( |S| − |N(S)| ).
    D = 2^(n+δ).

This is an exact minimum on **each** side even with arbitrary mixed sources. The graph is a rule for generating a menu. Other rules may have different costs for the same graph.

**Lower bound.** Choose a maximizing S. Write T=N(S), R the remaining cells, s=|S| and r=|R|. Within S all compatible joins are required. When s≥2 even the incompatible pairs commute on the zero support. To see this for B(u,v)=1 choose x,y of pairing one orthogonal to u,v inside S. This is possible because the plane of u,v is nondegenerate and its complement has dimension at least two. The pairs (x+u,y+v) and (x+v,y+u) are compatible and have the same sum. Expanding both products, moving y past u and v and cancelling the common prefix gives AᵤAᵥ=AᵥAᵤ. When δ=0 take S empty. If a maximizing singleton has positive deficit it is isolated. Use it together with any other cell to obtain the same commutation by the two-cell argument.

All S labels therefore have joint sign sectors of dimensions dⱼ. Each R label commutes with them, and every product AₓAᵧ for x on S and y on R is A_{x+y}. These 4^(s+r) products are linearly independent by orthogonality. On sector j every S label is a scalar. The products there span at most min(4ʳ,dⱼ²) dimensions. Consequently

    4^(s+r) ≤ Σⱼ min(4ʳ,dⱼ²) ≤ 2ʳ Σⱼ dⱼ ≤ 2ʳ D,
    D ≥ 2^(2s+r) = 2^(n+δ).

This argument does not require the joint sectors to have equal weight or each sector to preserve the full R table. Synchronization proves the same bound on the other side.

**Attainment.** Draw a left and right copy of each vertex, corresponding to its first and second bits. Allow an assignment from left i to right j exactly when ij is an edge. Let M be the maximum number of disjoint assignments. For any set U in the left column at least |U|−|N(U)| remain unmatched. Conversely, start at all unmatched left vertices of a maximum matching. Follow unused links to the right and matched links back. Every reached right vertex is matched or there is an augmenting path. The reached left vertices U have exactly the reached right vertices as their neighbors. Their difference in size equals the number of unmatched left vertices. Finally I=U∖N(U) is independent and N(I) lies in N(U)∖U by symmetry. Thus |I|−|N(I)|≥|U|−|N(U)|, giving M=n−δ.

Give each assignment one qubit, with its two coordinates X and Z. Give each unmatched bit its own X on a separate qubit. This costs 2n−M=n+δ qubits. Distinct coordinates preserve the shift table. For every requested pair, at each qubit either one letter is identity or the letters agree, since unequal nonidentity letters would put a graph edge across the two supports. The product is exactly the Hermitian representative of the sum with positive sign. Hence the construction passes every requested test. Since it attains the general lower bound, κ=n+δ here as well.

[View the path](plates/path.svg) · [Inspect the star](plates/star.svg) · [Inspect the paired coordinates](plates/matching.svg)

## Scope and precedents

The deficit and the matching argument use classical graph theory. See [the independent-set criterion for perfect 2-matchings](https://egres.elte.hu/tr/egres-18-11.pdf#page=3). Binary commutator rank as a Pauli resource has precedent in [Haah, Section III](https://arxiv.org/pdf/1101.1962#page=3) and [minimal qubit representations](https://journals.aps.org/pra/abstract/10.1103/PhysRevA.109.022618). The retained degree map and the positive signs around dependencies are essential additional constraints here. For the two-cell geometry see [the previous literature notes](earlier/Menus.md#exhaustion-and-scope).

The open question is whether an arbitrary menu with κ≥n+2 can be implemented below 2^κ by general devices. The doubling proof alone cannot rule that out. The graph proof needs complete cross products between S and R. A sparse selection of individual cell tests does not automatically give those products. This work establishes no universal physical cost or thermodynamic interpretation.

## Replay

Run **bash check.sh** with Python 3.9+ and Lean 4.36.0. The [binary computation](lift.py) and [graph computation](graphs.py) are standard-library only. [Lean](Bounds.lean) checks the finite arithmetic steps used after the dimensional estimates. [Menus.lean](Menus.lean) replays the previous grid and eleven-line operator certificates. The analytic arguments above are written proofs. The [graph log](graphs.log) lists all 33,866 graphs checked and the [binary log](lift.log) records the exact forms. The graph calculation checks every requested pair through four cells and the matching and lower certificates through six cells.

Open [index.html](index.html) offline. Run **node test.cjs** with PW_PATH pointing to Playwright and CHROMIUM pointing to a Chromium executable. Set EXPORT=1 to rebuild the scalable and 8,200 × 5,860 views. [Browser log](browser.log). The 3D positions are display coordinates. Neither graph lengths nor camera distances measure a physical distance.

The earlier experiment is bundled under **earlier/** with its offline explorer, written arguments, SVGs and replay inputs. Its workspace links refer to the original checkouts. The optional earlier replay uses NumPy and **bash earlier/check.sh --portable**. The two-cell census and the six-cell graph census both have 32,768 entries by coincidence. The former selects triples and the latter selects edges.
