# Four distinguishable bits and three compatible modes

[Overview](Map.md) · [Explore the returns](index.html) · [Exact signed matrices](native/contacts.py) · [Exhaustion log](native/contacts.log) · [Native readout](native/window.log)

**Result.** In the single-word model below the maximum length of the contact window of [General](../fourth-moment-all-n/contact-return-generation/General.md) is **one on seven sites, two after adjoining the equal pair with real signs, and three with complex phase**. Even with complex phase, requiring the linear permutations to preserve the two named triples separately gives two. The length-three witness converts the fourth lagged comparison into the missing classical bit at exactly the lag where the quantum condition fails.

The earlier theorem gives sufficient tests for a matrix factor. The new bound concerns satisfying those tests with the declared supports. It does not bound every way of producing a matrix factor. In particular, each basic translation and all mixed diagonal signs together generate the full matrix algebra by linear combinations. The resource under investigation is two repeated contacts with a specified measurement.

## 1. Recover the carrier from the operations

Use the [frozen crossing](../../obelisk-v7/core/ObeliskV6/Bridges/FourStates.lean#L123) on a graph of named sites. One label has minority parity. On an edge incident to it, apply (i,j) ↦ (2i−j,i) mod 4 with the pivot first. Graph, pivot, permission and the ability to compose the crossings are input. A relabelling t ↦ ±t+c puts the minority at 1. The remaining common frame exchanges 0 and 2. Thus a majority configuration is a bit string up to simultaneous complement. On a bipartite graph with color-zero pivots, twice the parity of the majority high bits minus the color of the minority advances by one mod 4 for every crossing. Odd site count makes this frame independent. This is a function of the present state. The [cycle criterion](../context-1220/Cycle.md#L39) gives necessity for the stronger all-start phase requirement.

Fix vacancy 0 and even high-bit parity on seven sites. Then

    V = {x in F₂⁶ : Σxᵢ=0} / ⟨111111⟩,       ⟨x,y⟩ = Σ xᵢyᵢ.

Every nonzero class has a unique weight-two representative ij. The polar form is nondegenerate since orthogonality to all pairs requires constant coordinates. A site transposition acts as x ↦ x+⟨x,ij⟩ij. The pair action is faithful.

On K₂,₅ with hubs 0,1 as pivots, fixed legal words returning the vacancy and phase act exactly by x ↦ p x+u, p even in S₆ and u in V. A closed walk is even in length and therefore permutes the tokens evenly. Crossing adds only label-independent high-bit offsets in this sector. Four-edge circuits through the second hub give the three-cycles generating the alternating group. A double crossing toggles the minority and one token. Approach a token, double, and invert the approach by triple crossings to toggle that token. After canceling offsets the minority is restored too, since every crossing toggles one high bit. Even translations preserve the slice. [Lean local identity](proof/Probe.lean) · [Raw generators and proof](readers/sixcheck.md)

At nine sites use the section with the two last bits both x₁+x₂+x₃. The [section classification](readers/sixcheck.md) is worth stating independently. In the equal-last-pair subspace of V₈, linear sections of deletion are exactly

    s_D[x]=[(x,D·x,D·x)],    |D| odd modulo complement,
    q₈ s_D[x]=wt(x)/2+D·x  mod 2.

Even parity forces the two extra bits to agree. Complement covariance requires the linear functional to be one on the all-ones vector. This proves both directions. Half-weight on eight slots descends and pulls back to every one of the 16 quadratic refinements of the same polar form. The ten balanced partitions give six negative squares each. The six other partitions give ten. **Neither the split nor the signs are determined by the polar form.**

In the chosen section the only pair of coordinates with constant difference throughout the section is 78. For a spectator and a data bit the difference is an even functional of weight two or four, never zero identically. Thus even affine returns on eight slots preserving the section keep the spectator pair as a set. The offset is itself in the section by evaluating at zero. The induced data permutation preserves the unordered partition 123 | 456 by the formula for D. Conversely every such permutation lifts by swapping 78 exactly when odd, and every section translation is available by double crossings. This proves the exact enlargement of the linear part. The added labels are restored as encoded values. The token identities may exchange. The [explicit words](readers/sixcheck.log) check all fifteen double swaps. Eight sites fail the all-start phase condition and cannot interpolate in this family.

## 2. State the extra quantum contract

Use the complex span of V with its labels orthonormal. A fixed return support becomes a monomial unitary only by assuming coherence and permitting phases on each occupied column. Real signs means entries ±1. Complex permits arbitrary unit phases. No superposition of different words, adaptive branch or leaked state is implicit. Write a contact as Hermitian involutions A,R with RAR=−A, and the other as B,S with SBS=−B. Require R,S to have the permitted affine supports. Let B be a mixed diagonal character Z_b(x)=(−1)^⟨x,b⟩, up to an overall sign. Even allowing A to be an arbitrary Hermitian involution will not evade the upper bounds. The constructions use permitted monomial A as well.

This language comes from the [contact proof](../fourth-moment-all-n/contact-return-generation/Proof.md#L5). For N²=0, NL+LN=I, put M=LNL, P=NM, Q=MN, A=P−Q, R=N+M. Under M=N* these give the stated signs. Conversely P=(I+A)/2, Q=I−P, N=PRQ, M=QRP, L=M−N recover such a contact. The chosen Hilbert realization and the switch that uses both routes coherently cost additional assumptions.

In this file operator products act rightmost first. Set T=SR, Bⱼ=TʲBT⁻ʲ. The length-n window requires

    AB=−BA,   [A,Bⱼ]=[B,Bⱼ]=0   for 1≤j<n.

For clarity, the ordinary matrix commutator vanishes here. Word commutators elsewhere use group inverses. The lag is a composition index. These conditions yield the factor M_(2ⁿ) by the [matrix-unit induction](../fourth-moment-all-n/contact-return-generation/General.md). Resetting it requires the specified instrument and feedback.

## 3. Seven-site obstruction

A monomial S anticommuting with a diagonal sign has no fixed label. The involution condition means its linear part s is involutive and its translation lies in ker(1+s). For a double swap in S₆ the fixed space in V has dimension two. Indeed the two unexchanged coordinates rule out mapping a representative to its complement, the swapped bits must agree pairwise, and the two remaining bits then agree. Quotient by complement removes one dimension. For a triple swap a representative going to its complement would have odd weight three. The fixed space again has dimension two. Since (1+s)²=0, in both cases ker(1+s)=im(1+s). Every such affine involution therefore has a fixed point.

The only even involution left for s is identity. Then S is a translation with phases. The linear part of T has square one, so B₁=±B₋₁. But RBR=−B₋₁, RAR=−A and AB=−BA force A to anticommute with B₋₁. Length two is impossible. Length one is attained by A=X₁₂, R=Z₁₄, B=Z₁₄, S=X₁₂, with X_t the translation by t. A second distinct contact can instead take S=X₁₃. This upper bound allows every phase in the stated basis.

## 4. Nine-site attaining constructions

Use dᵢ=xᵢ+x₆. A phase below is evaluated on the input before the indicated permutation and translation. An entry ij in a translation is the two-bit mask.

| Window | Sign or return | Permutation | Translation | Phase |
|---|---|---|---|---|
| 2 | A | identity | 13 | 1 |
| 2 | R | (13) | 45 | (−1) to d₁ if d₄=0, to d₃ if d₄=1 |
| 2 | B | identity | zero | (−1) to d₁ |
| 2 | S | (23) | 14 | 1 |
| 3 | A | identity | 25 | i times (−1) to ℓ |
| 3 | R | r=(14)(25)(36) | zero | (−1) to ℓ(x)ℓ(rx) |
| 3 | B | identity | zero | (−1) to ℓ |
| 3 | S | (56) | 12 | 1 |

Here ℓ=x₂+x₄. In the real example R switches its selector while exchanging 1 and 3, so its sign cancels on repetition. A flips the selected bit. S reverses B. The first translated normal is 26, disjoint from 13. In the complex example translation 25 toggles both ℓ and ℓ∘r. Thus A²=I and the phase ratio under R gives RAR=−A. S reverses B. The successive normals are

    24, 16, 34, 15.      Pairing with 25 gives 1,0,0,1.

These four mixed directions are independent. Their graph is the two trees 2–4–3 and 6–1–5. Consequently a classical observer gets eight classes after three readings and sixteen after four. Given the first three, the only individual mixed replacements for the fourth are 14,15,26,36. [Obelisk receipt](native/window.receipt.json) · [Executable calculation](native/window.py). The last pairing is exactly the obstruction to using the fourth reading as another commuting lag. Classical distinguishability and the contact window diverge in one executed table.

## 5. Why these bounds are sharp

The [exhaustion](native/contacts.py) is over the six-slot permutation parts r,s, independent of phase and offset. The fixed-point proof eliminates double and triple s. Identity s already fails length two. Thus s is a single transposition fixing the label b. For any nonzero entry Aᵧₓ put a=x+y. The diagonal equations force

    ⟨a,b⟩=1,    ⟨a,(sr)ʲb⟩=0 for 1≤j<n.

Conjugating by R maps a nonzero entry to a nonzero entry of difference ra, so the same tests must hold for ra. These necessary conditions cover dense A. Loop over all involutions r including identity, 15 choices of s, nine b and 15 nonzero a. The [counts](native/contacts.log) give no length four. With named triples preserved separately none reach three. For every length-three candidate the only possible difference a is unique, ra=a, and r has two or three transpositions (432 triples of each type). Hence A is supported on one translation. RA has involutive affine support with linear part r, and so fixes some label. On a real fixed line its square is positive, contradicting (RA)²=−I. A complex phase is indispensable in this basis and support model. The script also tests a second length-three witness outside the fixed section. Only the table above is used for section preservation.

**What remains to supply.** The 3+3 split, the permitted ports, coherent switches and phase assignments are supplied. Four-state crossings give the permutation supports. Even an exact classical table leaves the column phases unmeasured. The test to pursue is whether the signed square or linked reference in the present boundary can produce and return the relative factor i while erasing the choice of route. Rephasing arbitrary basis vectors is a change of model unless all preparation, return and measurement conventions are transported along with them. The real obstruction concerns simultaneous real signed actions in the stated label basis.

## 6. Return the phase reference using the actual crossing

The order-four obstruction suggests a direct repair. The raw mixed pair has the Bq orbit

    (0,1) → (3,0) → (2,3) → (1,2) → (0,1).

Denote the orbit elements by pⱼ in that order. In a coherent lift, the normalized state χ=½ Σⱼ i⁻ʲ|pⱼ⟩ has eigenvalue i for the crossing. Replace a table entry iᵏ|y⟩ on |x⟩ by the permutation

    (x,p) ↦ (y,Bqᵏ p).

In the length-three table the exponents for A,R,B,S are 1+2ℓ, 2ℓ(x)ℓ(rx), 2ℓ and 0. The two required comparisons are mixed pairs 24 and 15. The product in R requires joint control. On each input the reference comes back exactly as χ. By linearity it decouples on every superposition. The [raw orbit checker](native/reference.py) verifies all four 64-entry permutations, including their squares and phase exponents. These unsigned permutations need satisfy the signed contact relations only on the chosen sector.

**Sharp resource statement.** If phases come exclusively from input-controlled permutations of a separate finite basis, returned on one fixed reference line, a required eigenvalue i needs a permutation cycle of length divisible by four. Restrict the eigenvector to any cycle with nonzero amplitude and iterate its length. Four reference labels are necessary and sufficient for this table under that contract. Equivalently this gives a 16×4 permutation realization. It is a different 64 from the Wilson extension. An unconstrained coherent ancilla has a different cost model.

The orbit uses a calibrated relative frame. Quotienting an isolated pair by all common label relabellings collapses this orbit. A real uniform reference gives eigenvalue one and erases the phase. A known input label moves and can leave a path record. A real initial vector with real permutations alone cannot prepare χ, whose coefficient ratios include i. Conjugating χ reverses the orientation and complex-conjugates the table. Thus the four-cycle supplies the carrier and the transfer rule, while preparation of the oriented coherent reference, coherent conditional control and cleanup of any comparison scratch space remain separate physical questions. The reference is private to the contact and need not count time elsewhere.
