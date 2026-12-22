# The Finite Eight-Equation Gap Theorem

There is a binary linear constraint system with eight equations and 25 variables with

    d_unitary = 64,     d_central = d_Pauli = 128.

These are minima over nonzero finite-dimensional complex Hilbert spaces. All variables are Hermitian involutions. Factors in each row commute pairwise and the product is the specified sign times identity. Identity, repeated observables and arbitrary extra commutations are allowed. Central means all group commutators of variables belong to the center of the generated algebra. Pauli means signed Hermitian tensor Pauli words. No entries of the realizing matrices are prescribed.

The proof below uses small finite certificates. The 64 versus 128 strict inequality requires only §§1–3. Sections 4–6 give the matching unrestricted minimum and can be audited separately.

## 1. The system

Numbers here are **one-based**. A final sign bit in [gap.lcs](gap.lcs) is 1 for minus. The symbolic name of a variable is the edge of the first five rows containing it followed by its memberships in a,b,c. Zero means none. Letters u,v,w occur only on ab,ac,bc.

| Row | Variables | Sign |
|---|---|---|
| 0 | 1 2 3 4 5 6 7 8 | + |
| 1 | 1 9 10 11 12 13 14 15 | + |
| 2 | 2 3 4 9 10 16 17 18 19 20 | + |
| 3 | 5 6 11 12 16 17 18 21 22 | + |
| 4 | 7 8 13 14 15 19 20 21 22 | − |
| a | 2 4 5 6 12 14 16 23 24 | + |
| b | 3 10 15 17 20 21 23 25 | + |
| c | 4 6 8 18 19 20 22 24 25 | + |

Write gᵢ for an individual variable, Pᵢⱼ for the product on edge ij, P = g₁ and Q = P₂₃ = g₁₆g₁₇g₁₈. The ten edge products obey the pentagram law. Incident edges commute and disjoint edges anticommute. For completeness take the pair 01,23, put r,s,j,k = P₀₂,P₀₃,P₁₂,P₁₃ and solve the first four stars. Row 4 in order 04,24,14,34 becomes

    (P r s)(Q r j)(P j k)(Q s k) = −I.

Both P,Q commute with all four other letters. The residual word r s r j j k s k cancels using rs = sr and sk = ks. Hence PQPQ = −I. Relabel for any pair. The minus sign can always be moved to the remaining vertex by negating an edge in the five-star calculation alone. This sign change does not affect commutation.

For an individual factor g at edge ij, conjugation by every disjoint total has the same effect. The three disjoint edges form the triangle on the remaining vertices. The product of two sides is, up to sign, the product of the other two edges through their shared vertex by its star. These latter edges meet ij and hence commute with g. This proves the common conjugation identity directly.

## 2. The Six-Qubit Construction

Use qubits 1 to 6. Define J = Z₁Z₄, and D(B) = (I+J)/2 + (I−J)B/2 for the indicated X products commuting with J. Put

    d = D(X₆),   e = D(X₅),   u = D(X₁X₂X₃X₄).

The complete assignment is as follows. The last two entries use A and B defined immediately below the table.

| ID | Name | Operator | ID | Name | Operator |
|---:|---|---|---:|---|---|
|1|01.0|X₁|14|14.a|Z₅|
|2|02.a|I|15|14.b|Z₆|
|3|02.b|X₂|16|23.a|d|
|4|02.ac|I|17|23.b|e|
|5|03.a|X₃|18|23.c|Z₁ d e|
|6|03.ac|I|19|24.c|Z₁ X₂ Z₃|
|7|04.0|X₁ X₂ X₃ Z₄ Z₅ Z₆|20|24.bc|I|
|8|04.c|Z₄ Z₅ Z₆|21|34.b|I|
|9|12.0|Z₄|22|34.c|Z₁ Z₂ X₃|
|10|12.b|Z₃ Z₄|23|u|u|
|11|13.0|Z₄|24|v|u A|
|12|13.a|Z₂ Z₄|25|w|u B|
|13|14.0|X₁ Z₂ Z₃ Z₅ Z₆||||

Here A = X₃ Z₂ Z₄ Z₅ d and B = X₂ Z₃ Z₄ Z₆ e are the on-core products in a and b. For the six-qubit check, let C be the analogous product in c. Across A and B there are two fixed spectator sign reversals, and d Z₆ = J Z₆ d. Multiplication gives AB = C. More explicitly C = (Z₄Z₅Z₆)(Z₁de)(Z₁X₂Z₃)(Z₁Z₂X₃), in that order. The controlled flip u fixes every a and b factor. For c it acts as A by conjugation. On g₈ and g₁₈ both conjugations contribute J. On g₁₉ and g₂₂ both are trivial. These four c factors commute. Thus v,w have the required actions and vw = C. The core totals are the usual three-qubit pentagram after common factors cancel. All tests are also checked directly on signed basis states.

The noncentrality is explicit. The commutator [g₁₅,g₁₆] equals J, which is negated by g₁. In contrast to the predecessor, this identity with that particular J is used for the exhibited assignment only.

## 3. The Seven Independent Signs Certificate

For a Pauli assignment let K denote its binary alternating exchange matrix. Each same-row pair has bit zero. Every row indicator is in the radical because its product is scalar. Finally K(P,Q) = 1 by §1. These are necessary linear constraints. There is no need to presume their sufficiency.

For a signed form of rank 2r the dimension is divisible by 2^r. Indeed symplectic elimination gives r independent anticommuting pairs of words, commuting across pairs. Rephase their products to be involutions. Joint eigenspaces for the first halves are exchanged transitively by the second halves. The conclusion also applies to an irreducible central-commutator solution, where every commutator is a scalar and hence a sign by involutivity.

Here is a direct lower certificate, in one-based variable indices. Multiply within each cell in the listed order. Products may be rephased to Hermitian involutions.

| i | Left word Lᵢ | Right word Rᵢ |
|---:|---|---|
|1|2|22|
|2|2 3|12|
|3|4|21|
|4|5|10|
|5|5 6|2 3 10 20|
|6|1 4 5 7|2 16 23|
|7|1 4 5 6|2 3 4 9 10 20|

The left words commute, K(Lᵢ,Rᵢ) = 1, and K(Lᵢ,Rⱼ) = 0 for i < j. These 49 parities follow by XOR of the stated linear constraints. [certificate.json](certificate.json) gives each derivation. Number the constraints 8(i−1)+r for variable i against row r in order 0,1,2,3,4,a,b,c starting at zero. Constraint 200 is K(P,Q) = 1. In each proof record the last integer is the bit mask of constraints to XOR. The first two indices identify the words in the left-then-right list, zero-based. The third entry is the required parity. [certificate.py](certificate.py) verifies them using 87 unordered pairs. Lean checks each XOR independently using a separate bit for every pair outside a row and a constant bit. These are identities of formal binary linear expressions before assigning any unknown signs.

The cross matrix is triangular with diagonal one. The right words therefore translate the seven joint signs through all 128 configurations. No assumption is needed on their mutual exchanges. This proves the 128 lower bound even for central solutions by restriction to an irreducible summand.

For attainment the [exact assignment](data.json) uses each pair (p,m) to mean i^p times X-before-Z on seven qubits, where bits 2j and 2j+1 of m give X and Z on qubit j+1 for j starting at zero. In order 1 through 25 the pairs are

    (2,1) (0,4) (2,16) (0,68) (0,256)
    (0,1280) (0,4421) (0,5396) (2,2112) (0,512)
    (0,8) (0,32) (0,6241) (0,0) (0,4616)
    (0,0) (0,0) (0,2) (0,0) (0,2578)
    (0,130) (0,1192) (0,8196) (0,9316) (0,14988).

Multiplication XORs the labels and adds phases with twice the parity of left Z against right X. All eight rows are kernel-checked. As a separate check, the affine system on the 87 pairs has rank 83. Its 16 forms split equally between ranks 14 and 16. [decompose.py](decompose.py) constructs a signed realization for each one.

## 4. The Retained Algebra Theorem

We now bound arbitrary operator solutions without assuming signed exchanges. Omit **only** g₁,g₇,g₁₃, the three empty tags on 01,04,14. Denote the algebra generated by the other 22 letters by W. No restriction of the whole problem to an invariant W sector is asserted. Decompose the original space as an orthogonal sum of irreducible W spaces. We show that on each such space the retained generators exchange by scalar signs.

Use the 22 letters, the seven edge totals involving only retained letters and the three on-core row products A,B,C. All 32 are involutions in W. The commuting contexts with scalar product used below are

* the five full retained rows 2,3,a,b,c,
* the seven definitions of retained edge totals, and the two stars 2 and 3 on totals,
* the three definitions of A,B,C and their three equalities with uv,uw,vw, plus ABC = I.

These 21 contexts follow from the original rows. For initial signed exchanges also use any same-row pair from a partially omitted row, the exchanges of retained totals, and each factor against totals at incident edges. All these relations hold on any chosen W summand.

### The Commutator Propagation Lemma

Call a pair signed when its exchange is a scalar sign on the chosen summand. For involutions define the defect of an ordered pair as [x,y] = xyxy. Reversing the order inverts the defect. The following deductions give a finite certificate of signedness.

1. For a test letter x against a scalar context, if only one exchange is unknown it is signed by solving for that letter. With two unknowns y and z, x exchanges by a sign with yz, so yxy = ±zxz. Their two defects agree up to sign and reversal. Also group together the defects of a site letter against the neighboring totals by common conjugation in §1. Groups joined by these rules represent the same defect up to sign and inversion.
2. A letter signed against x and y fixes [x,y] by conjugation. There is a stronger test. Replace y by the product of the remaining letters of one of its contexts, up to sign. In yxy the replacements signed against x cancel up to a sign since the context commutes. A letter signed against x and all uncancelled replacements therefore fixes the defect. These fixing tests transfer throughout each group.
3. Each endpoint of any pair in the group inverts the common defect by conjugation. This is the identity x(xyxy)x = (xyxy)⁻¹ and its counterpart at y. Suppose the defect differs from its inverse. Then fixing and inverting have distinct bits 0 and 1. Within any scalar context whose actions are known except one, the remaining action is determined by even parity, since the full conjugation is trivial. A conflict proves that the defect equals its inverse. All propagated actions then fix it, since every formula establishing an action is valid irrespective of the assumption that the two actions differ.
4. Once involutivity is proved, extend the fixing set by the same context rule. If it contains the 32 letters, the defect is scalar by irreducibility of the W summand. Therefore the entire group is signed. Repeat.

The [finite replay](closurecheck.py) uses only these rules on unordered pairs. The numbers of pairs still unsigned after each round are

    173 → 154 → 147 → 143 → 140 → 136 → 134 → 132 → 130 → 129 → 34 → 6 → 0.

The [ledger](closure.json) specifies the contexts, removed pairs and final defect groups. A second implementation in [central.py](central.py) uses disjoint-set union and propagates sets of fixing and inverting letters instead of a partially defined bit assignment. Both start from the retained problem. This is a finite combinatorial step, not a bound based on a sample of representations.

## 5. The Four Sector Tables Theorem

On each irreducible W summand record the sign table of the 22 letters. There are 56 pairs outside the same-row zeros. Impose the five retained scalar rows as radical relations, the signed exchanges between the seven retained totals, and equality of the common-flip bits for any retained letter against all retained neighboring totals. The latter comparisons apply even at sites missing an empty tag. These are necessary conditions.

The 56-bit linear system has rank 54. Gaussian elimination gives four tables. The [sector calculation](sectors.py) and [independent elimination](independent.py) agree, the latter starting from all 231 pairs. The results below use original indices with omitted rows and columns padded with zero. The ranks and the rank-10 radical identity have separate Lean checks on the supplied matrices.

| Binary rank | Minimum size of one summand | Is g₉Q central there? |
|---:|---:|---|
| 4 | 4 | yes |
| 10 | 32 | yes |
| 12 | 64 | no |
| 16 | 256 | no |

There is exactly one table of each rank. These are candidate tables. The proof only uses necessity. The size of an irreducible summand equals the bound since the radical is scalar and the symplectic pairs generate the full matrix algebra on their qubits.

If a rank-12 or rank-16 summand occurs, the lower bound 64 is immediate. Suppose a rank-10 summand occurs. On it g₉Q is a scalar sign since its label is radical. On the entire space g₉Q is a Hermitian involution since g₉ commutes with Q. The operator P fixes g₉ and negates Q, so it reverses this sign. The summand and its image under P are orthogonal, each of dimension at least 32. This costs at least 64 without assuming P preserves any W summand or takes it to a single summand.

## 6. The Rank-Four Exclusion Theorem

It remains to exclude a decomposition consisting exclusively of rank-four summands. In this case the sign table on W is the same everywhere by uniqueness. Thus all 22 retained generators have signed mutual exchanges on the entire space.

Write T = P₀₄ = P P₀₂ P₀₃ and B₁₄ = P₁₄ = P P₁₂ P₁₃ by the first two core equations. Then

    g₇ = T g₈,       g₁₃ = B₁₄ g₁₄ g₁₅.

The conjugation of P against each retained variable other than 16,17,18,23,24,25 is signed. Indeed all but 19,20,21,22 share row 0 or 1 with P. For those four use P = T P₀₂ P₀₃. They commute with T by row 4 and have signed exchanges with P₀₂ and P₀₃. Also P anticommutes with the word Q.

Conjugations by the 22 retained letters are commuting linear involutions on the full matrix space. Project P to any nonzero joint eigencomponent by averaging and differencing. Its eigenvalues define a binary functional on the formal retained letters. Every retained word with which P already exchanges by a sign still has that sign on the component, including Q and every scalar word. No invertibility of the component is required. Use the functional as a new exchange row for P, keeping the rank-four retained form. This increases rank by at most two.

Extend the form to g₇ and g₁₃ by the displayed binary sums. We detail why this gives a forbidden table, since the gap depends on exactly which tests were omitted.

* The five retained row parities remain radical, including against P, because their products are scalar on the full space. The row sums of 0 and 1 vanish by construction. In row 4 the two occurrences of P cancel. The remaining parity is the sum of the retained core rows 2 and 3.
* All same-row zeros for rows 0,1,4 persist. Their factors are words in P and retained letters whose P exchanges have been preserved. The six retained letters with possibly new P signs occur in none of 0,1,4. All remaining row commutations are retained outright.
* The prescribed exchange of P with Q remains negative.

This would be a solution of the **necessary linear constraints** in §3 of rank at most six. The triangular certificate forces rank at least 14. This contradiction excludes the last case. Together with the construction it proves the exact unrestricted minimum of 64.

## 7. The Forced Sign Reversal Theorem

Every 64-dimensional solution has

    J = [g₁₅,g₁₆] = ±g₉Q,     P J P = −J,     dim ker(J−I) = dim ker(J+I) = 32.

The overall sign is allowed to depend on the realization. This concerns the same named variables in every optimum, even though the matrices themselves may vary.

**Proof.** A single rank-16 summand is too large. If all summands have rank 10, the argument of §6 applies with 10 in place of 4. The retained form is uniform by uniqueness. Adding the character of P raises its rank to at most 12, contradicting §3.

If a rank-12 summand occurs, it occupies the entire space of dimension 64. In this case the character of §6 raises the rank by **zero**. To see this, every binary vector in the radical of the retained table represents a word commuting with W. By irreducibility it is scalar. Its conjugation fixes P and every nonzero projected component, so the character vanishes on the radical. The annihilator of the radical is the row space of the form by rank-nullity. Thus the new exchange row is already represented by a retained word. Subtracting its label from the added generator gives a radical vector. Extending to the two dependent letters also leaves the rank unchanged. This again contradicts §3.

By §6 the all-rank-four case is impossible too. There must therefore be at least one rank-10 summand and one rank-four summand. The only possible dimensions are

    64 = 1 × 32 + 8 × 4.

On the 32-dimensional summand the rank-10 table gives exchange bit 1 for variables 15 and 16. On every 4-dimensional summand the rank-four table gives bit 0. Hence J is −I on the former and +I on the latter. Meanwhile H = g₉Q is scalar on each summand of either type, by the two radical identities. P negates H, so its two eigenspaces have equal dimension. The unique 32-dimensional summand fills one of them and all eight smaller summands fill the other. Consequently J equals H or −H on the whole space. This proves the claim.

In particular P transports an irreducible summand for the retained algebra onto a sum of eight smaller ones. Requiring P to permute the individual irreducible summands would rule out every optimal solution. The proof uses no such requirement.

## 8. The Single Commutation Theorem

Keep exactly the original eight rows. Among arbitrary operator solutions impose just

    g₁ [g₁₅,g₁₆] = [g₁₅,g₁₆] g₁.

Then the minimum dimension is **128**. In particular this one extra commutation costs the entire qubit. This is a restriction on solutions of the eight equations. It is a derived-word condition, outside the list of LCS rows.

**Proof.** Define M = [g₂,g₁₁] and J = [g₁₅,g₁₆]. By §4 both are signs on every irreducible W summand, so they are commuting Hermitian involutions central in W. The four tables give distinct pairs.

| M | J | Rank |
|---|---|---:|
| + | + | 4 |
| + | − | 10 |
| − | + | 12 |
| − | − | 16 |

P commutes with g₂ by row 0 and with g₁₁ by row 1, so P always commutes with M. The added requirement says it also commutes with J. The whole algebra is generated by W and P using §6. Thus every nonzero joint eigenspace of M,J carries a solution of the original system with a **uniform** retained sign table.

Choose one such space. Uniform ranks 4 and 10 are impossible by §§6–7, regardless of multiplicity. Rank 16 costs at least 256. At rank 12 its dimension must be a positive multiple of 64 and the single-copy case is impossible by §7. This proves the lower bound. The 128-dimensional assignment of §3 satisfies the requirement because its commutator is scalar. This proves attainment.

Even without the extra relation, the negative M space is invariant for the full algebra. If it is nonzero it costs at least 128 by the same rank-12 and rank-16 argument. Consequently **every** realization below 128 has M = I and both signs of J. At the minimum P reverses J exactly. No general claim that P reverses J in every larger representation is needed.
