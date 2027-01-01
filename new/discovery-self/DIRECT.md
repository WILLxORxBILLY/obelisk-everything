# Derive the optimum without searching for a circuit

[Constructor and cross-check](direct.py) · [Native circuit](direct/Direct.obl) · [Receipt](direct/Direct.receipt.json) · [Independent exhaustion](UPDATE.md) · [Transport proof](TRANSPORT.md)

For the same active interface, assign the four roles the four two-bit labels, in any order. Write p and q for the two coordinate masks. With A,B,C,D labelled 11,10,01,00, a minimum update is

    s′ = s + x_A + (x_A + x_B)(u_A + u_C).

Four binary XORs and one change, including the old bit. Initialize to zero at A,C and skip the marker. No stored lookup table, enumeration of products or optimization over orientations is needed to construct it. The role assignment is a choice. The **family** of updates is intrinsic to the problem with this interface. Here is why the two-bit labels themselves arise.

## Triangle constraint

Use the centre first, followed by the roles in an arbitrary order. Let F_ij be the increment on the edge from singleton i (centre and i) to the leaf pair ij, and also on the reverse move. Reversing a move restores every order, hence the increments coincide. Write g for the local change of reference order. Then

    F_ij = [i < j] + g_i + g_ij,
    F_ij + F_ji = 1 + g_i + g_j.

Thus the XOR of all six directed entries on any triangle is one. Conversely the triangle equations suffice. Fix one g_i and the second equation determines the others consistently. The first then determines g_ij. Only the global complement is free. An affine update on singleton inputs is a sum of a row and a column, impossible by this triangle test. This also rules out a free update for any number of roles at least three.

## Why the labels are forced

For a circuit with at most one change set the prior bit to zero. Its increment is affine plus one product of linear forms in x and u. Write L for its linear x coefficients after reducing squares, Q for its symmetric zero-diagonal matrix of mixed x_i x_j coefficients, and M for its x_i u_j coefficients. Terms in u alone and the constant give a free column H_j. Equality on the two directions of each edge gives

    L_j + Q_ij + M_jj = 0    for every i ≠ j.

Every off-diagonal column of Q is constant, so by symmetry all have the same value. The all-ones off-diagonal matrix has rank four over the binary field on four roles. But Q = acᵀ + caᵀ for the two x masks a,c of one product, of rank at most two. Therefore Q vanishes. The two x masks are dependent and M factors as pqᵀ. Consequently L_j = p_j q_j and

    F_ij = p_i (q_i + q_j) + H_j.

On a triangle the only surviving terms are the cross terms p_i q_j. Their sum is the binary determinant of the two differences between the three labels (p_i,q_i). This is one exactly when all three labels are distinct. Every triple must pass. Four roles force a bijection onto the binary plane. **Five or more roles cannot use one change** by the same argument on every four-role subset. The labels have emerged from the consistency equations for transportation and reversal.

Conversely any such bijection works. The lift on active moves is

    s′ = s + (p ⊙ q)ᵀ x + (pᵀ x)(qᵀ u) + Hᵀ u,

where the first mask is the entrywise product. Take g_i = p_i q_i + [label i is 00] + H_i and recover g_ij by the first equation above. For H=0 this gives the displayed circuit. For silent inputs u=0 the full polynomial has value L_i + L_j plus its constant on every leaf pair. L has weight one, so no constant can make every such input silent. This proves the sharp marker obstruction without a search. Two changes suffice by the [previous circuit](UPDATE.md).

## Exact number and price of choosing

In each column j, precisely one of the three off-diagonal entries differs from H_j. Its row is the unique i with p_i=1 and q_i unequal to q_j. Majority therefore recovers H. The exceptional rows recover the support of p. Their preimages recover the partition by q, up to complement. Conversely complementing q leaves the entire active table unchanged. Thus there are exactly

    (4! / 2) · 2^4 = 192

distinct tables or reference systems modulo a global complement. Under permutations of the four roles the 12 choices of (p, unordered q partition) are transitive. Any orbit of optimal tables therefore has at least 12 elements. H=0 attains 12. An equivariant instruction selecting one specific optimum from symmetric roles needs at least 12 distinguishable advice values, four fixed-width bits, attained by naming that pair of masks modulo complement. This is a bound on the size of the advice space for deterministic selection with transport under relabelling. A pre-existing order on input pins already supplies a frame. If the root or other structure is distinguished, the symmetry group may shrink. No advice is needed to specify the full family.

## Discovery ledger

Given a role ordering, the constructor takes its first three names, forms two two-element masks and wires the displayed expression. No candidate evaluations. Initial and terminal references coincide on returns. Different roots can require initialization and final conversion. For validation the script computes the ten reference values, checks both directions of all 12 edges and both prior bits in native force, then enumerates 384 labelled descriptions, compares all 192 distinct systems to the earlier search and tests 24 permutations on each. It finds orbit sizes 12 and 24. This is a human-designed derivation from the stated interface, with a separate verification bill. It does not imply that the original algebra discovers the theorem or pays for the ordering.

```bash
tmp=$(mktemp -d)
OUT="$tmp" python3 -B direct.py update/move.json
diff -r direct "$tmp"
```
