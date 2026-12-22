# The Eight-Equation Noncentral Gap Theorem

There is a binary linear constraint system on 18 variables and eight equations for which the finite-dimensional solution dimensions are **exactly the positive multiples of 64**. No solution by tensor Pauli observables exists on any number of qubits. Even allowing arbitrary operators whose pair commutators are central in their generated algebra is insufficient.

The proof concerns commuting-row Hermitian involutions on a common nonzero complex Hilbert space. Identity and repeated operators are legal. Every pair in a row commutes and the ordered product equals the indicated sign times identity. Tensor Paulis here are signed Hermitian Pauli words. Arbitrary sums of such words are allowed in the general operator model only.

## 1. The eight rows

Use the following system. Two-digit names are individual observables, not integers to multiply.

| Row | Variables | Product |
|---|---|---|
| 0 | t x y z 02 03 04 | +I |
| 1 | t x y z 12 13 14 | +I |
| 2 | 02 12 d e f 24 | +I |
| 3 | 03 13 d e f 34 | +I |
| 4 | 04 14 24 34 | −I |
| a | x d u v | +I |
| b | y e u w | +I |
| c | z f v w | +I |

Set P = txyz, Q = def, F = xyz. These are commuting products internally. P and Q occupy the disjoint edges 01 and 23. The extra supports on 01 are empty,a,b,c. On 23 they are a,b,c. The unsplit edges have no extra memberships. The exterior supports of u,v,w are ab,ac,bc. There are no additional relations.

### The Disjoint Edge Lemma

After merging the two split products, incident edges commute and disjoint edges anticommute. Here is a direct proof even if the sign is moved. Negate edges along paths to move all minus signs to the fifth vertex, which does not alter commutation. To test any two disjoint edges relabel them 01 and 23 and use their remaining vertex as the fifth one. Write r = 02, s = 03, j = 12, k = 13. Solve the four positive rows for their edges to vertex 4. The last row can be multiplied in the order 04,24,14,34, giving

    (P r s)(Q r j)(P j k)(Q s k) = −I.

P,Q commute with each of r,s,j,k. The residual word r s r j j k s k is identity since r commutes with s and k commutes with s. Thus PQPQ = −I. This argument applies to all three pairs P,Q and r,k and s,j. Only the first pair is needed for the obstruction.

## 2. The Nested Commutator Theorem

For operators R,S use [R,S] = R S R⁻¹ S⁻¹. Put A = xd, B = ye, C = zf. The exterior equations give A = uv, B = uw, C = vw with u,v,w commuting involutions. Consequently AB = C and the other two cyclic identities hold. Define

    L = F Q.

The decisive identity is

    [y,d] = y d y d = y (x z f e) d = (x y z)(d e f) = L.

Indeed x d y e = z f gives d y = x z f e by multiplying on the left by x and on the right by e. The final collection only permutes the first triple within itself and the second triple within itself. No general exchange law was assumed.

Since P commutes with F and negates Q under conjugation, it negates L. Hence

    [P,[y,d]] = −I.

This single relation excludes every central-commutator solution, in particular every Pauli assignment in every dimension. It is stronger than an obstruction to preserving a chosen solution. It holds for any assignment satisfying the eight rows.

### The Two Sectors Theorem

Simultaneously permuting (x,y,z) and (d,e,f), using any two distinct exterior equations first, gives

    [Xᵢ,Yⱼ] = L    for i ≠ j,    X = (x,y,z), Y = (d,e,f).

For each i, choose j ≠ i. The letter Xᵢ commutes with both entries in [Xⱼ,Yᵢ]. Similarly Yᵢ commutes with both entries in [Xᵢ,Yⱼ]. Thus L commutes with all six letters. In particular it commutes with F, so F and Q commute. This makes L a Hermitian involution. On its positive sector every cross pair commutes. On its negative sector every unmatched pair anticommutes. Both sectors occur with equal dimension because P interchanges them. Since F commutes with L, the single letter t = PF already negates L.

## 3. The Sixty-Four Dimension Theorem

The four operators L,Q,x,y commute. First work on the negative sector of L.

* Conjugation by d reverses y while fixing x and Q. Conjugation by e reverses x while fixing y and Q. Both preserve L.
* The exterior u fixes x,y,d,e. Since v fixes f, conjugation of f by u agrees with conjugation by uv = xd. That sends f to Lf. Thus u sends Q to LQ. It also preserves L using L = [y,d]. On the negative sector u reverses Q.

Consequently the eight joint eigenspaces of Q,x,y there have equal positive dimension. P interchanges sectors, reverses Q and fixes x,y. This gives 16 joint blocks of equal dimension for L,Q,x,y over the whole space.

Each block is preserved by 02,13,03,12, since these four edges meet both split sites. These form two mutually commuting anticommuting pairs by the disjoint edge lemma. The joint eigenspaces of 02 and 03 within each block have equal dimension by the flips 13 and 12. Thus every block has dimension divisible by four. We did not assume u commutes with 02 or 03. The first step counts whole blocks and the second counts inside them.

It follows that 64 divides the dimension. Equivalently the six commuting signs L,Q,x,y,02,03 occur in all 64 possible configurations with equal multiplicity.

## 4. The Controlled Pauli Construction

Use six qubits, with Xᵢ and Zᵢ denoting single-qubit Pauli matrices (the indexed letters in this section denote Pauli axes). Use the first three for the core.

| 01 total | 02 | 03 | 04 | 12 | 13 | 14 | 23 total | 24 | 34 |
|---|---|---|---|---|---|---|---|---|---|
| X₁ | X₂ | X₃ | X₁X₂X₃ | Z₃ | Z₂ | X₁Z₂Z₃ | Z₁ | Z₁X₂Z₃ | Z₁Z₂X₃ |

The first four stars multiply to I. The last has a minus from the second qubit in the indicated edge order. All incident pairs commute. Define

    L = Z₁ Z₄,      Π± = (I ± L)/2,       D(G) = Π+ + Π− G.

Use D only for involutions commuting with L. The remaining letters are

    t = X₁ Z₄,        x = Z₅,       y = Z₆,       z = Z₄ Z₅ Z₆,
    d = D(X₆),        e = D(X₅),    f = Z₁ d e,
    u = D(X₁ X₄),     v = u x d,    w = u y e.

The first split is commuting, with F = Z₄ and P = X₁. Its individual letters commute with every incident unsplit edge. The second split is commuting with Q = Z₁, and its individual letters commute with its incident edges. In particular those edges touch the first qubit only via Z₁ or identity.

For the last three equations work separately on L = +1 and L = −1. The letters x,y,z,d,e,f,u,v,w preserve these sectors. On the first, d,e,u are identity, f = Z₁ = Z₄ and zf = xy. On the second, d = X₆, e = X₅ and u = X₁X₄. The matched pairs commute, including z,f by two sign reversals. In both sectors dy = Lyd, so

    (xd)(ye) = L xy de = zf.

The product on the right is an involution, hence xd and ye commute. The operator u fixes x,y,d,e, so the first two extra rows are commuting products with the right values. Conjugation by u multiplies both z and f by L. Conjugation by xd does the same, as does conjugation by ye. Therefore v and w fix z,f and commute with each other, with vw = zf. This verifies the last row. The assignment uses real signed permutation matrices. Direct sums attain every positive multiple of 64.

### The Sign Classification Theorem

The only nonzero binary row dependency is the sum of rows 0 through 4. The column t forces equal coefficients on 0,1 and then x,y,z force a,b,c to have zero coefficient. The unsplit edges connect all five core vertices, forcing their coefficients equal. Thus variable sign changes act on all row signs by the seven-dimensional subspace with even parity on the core. Every sign pattern with odd core parity is equivalent to the displayed system. Every even pattern has a scalar solution. This gives exactly 128 of each. No classification of unrelated eight-row incidences is asserted.
