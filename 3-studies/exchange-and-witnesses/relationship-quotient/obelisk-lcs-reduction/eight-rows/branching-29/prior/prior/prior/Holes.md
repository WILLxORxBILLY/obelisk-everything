# The Ordinary Neighbor Theorem

Continue [Start](Start.md) and [Transport](Transport.md). At every regular site the flips of A,B,C are signed. At each leaf C is homogeneous and the two private flip ratios are signs times the same M fixed by V and W. An isolated site occurs only for mask 19. Every hole has an ordinary neighbor, which meets exactly one hole.

## The Edge Sign Theorem

For adjacent regular sites i,j the rectangle D is an involution invariant under every total. To see this, its flip at i is a scalar sign times D, and in fact D is a scalar sign times Aᵢ Bⱼ Aᵢ Bⱼ by homogeneity. It commutes with both letters by separation, so equals its inverse. The expressions through Cⱼ Aᵢ Cⱼ Aᵢ and Cᵢ Bⱼ Cᵢ Bⱼ differ from D by scalar signs. These show commutation with both W,V, every high tag (use the matching private letter), and every G (choose the private endpoint nonadjacent to it). The rectangle handles the other private letters. Restrict to fix these finitely many signs. For a leaf neighbor the action of its C on its parent's A,B was already fixed by the reverse projection. Hence at a regular site the neighboring active C factors all act by signs on its A,B.

## The Local Correction Theorem

Take an ordinary i touching hole g. Set
\[
 R_i=V P_i V P_i=V A_i V A_i=C^* A_i C^* A_i
     =\pm G_g A_i G_g A_i.
\]
It is inverted by V and Pᵢ and fixed by W. Most importantly, **every total neighboring g inverts Rᵢ, and every other total fixes it**. Indeed in the last expression any total acts on Aᵢ by a sign, twice, and acts on G_g by its common flip exactly at neighbors. This includes hole totals and requires no generation by core stars.

Every heavy fixes Rᵢ. So do the other G's by the last expression, since i sees only g. All b and c tags at active sites fix Rᵢ.

* At i or nonneighbors of i use the V Aᵢ expression, covering the isolated site too.
* At active neighbors use the V Pᵢ expression. The B and C flips commute with V by homogeneity or the leaf M rule. An individual ac tag commutes with Aᵢ and all C factors, so use the C* expression and recover a second bc tag by the aggregate. For an ab tag at the neighbor, use the same Aᵢ expression with C* reduced to its neighbors. All these C's commute with the ab tag by triangle-freeness.

In particular C* inverts Rᵢ, so G_g does. The flip G_g′=PᵢG_gPᵢ also inverts it. Conjugating yields
\[
 V G_g' V=R_i G_g' R_i^{-1}=R_i^2 G_g' .
\]
All ordinary ratios at g therefore have identical squares. If G is absent they are already involutions. Otherwise take F a unitary function of one ratio with F²=Rᵢ⁻¹ on its nonreal spectrum and F=1 on real eigenvalues, respecting inversion. Replace V,G_g by FV,FG_g and the complementary tag by P_g FG_g. The three changed tags are involutions, using that P_g fixes F. All c and b tests survive and WV and C* gain the same factor. At active sites not touching g, F commutes with P and all b,c tags and hence the remaining A by the site equation. At a nonneighbor hole the total and G both fix F. At a neighboring hole the only required test is with its c tag, already checked.

Each ordinary ratio at g becomes F²Rₖ and is involutory, since all those Pₖ invert F and the squares agree. At an ordinary site touching a different hole the ratio stays unchanged since its P fixes F. All leaf M's commute with F by the V Aᵢ expression. No active letters have changed. Reapply the identities above. The corrected involutions commute with every total, every G and both exterior products, and with all active b,c letters. Recover the remaining a letters by the site products. Thus the ratios are central, and we restrict to fix signs. Reflect for W and repeat at every hole. A change on one exterior factor does not change the other factor or any total. This proves signed action of both exterior factors on every ordinary total.

## The Flip Transfer Theorem

For each g choose an ordinary witness i. Conjugate by Pᵢ. The only hole flipped is g. All flipped active C's are homogeneous, since the isolated site is never flipped. Write Q_g=G_g′G_g. Thus
\[
 P_i C^* P_i=\pm Q_g C^*.
\]
The operators W,V fix G_g′ since each fixes G_g and exchanges by a sign with Pᵢ. Therefore G_g′ commutes with C*, and with all individual c factors away from g by independent flips. It commutes with G_g as well. Consequently Q_g is an involution invariant under all totals.

For **any** active A, let X=Pᵢ A Pᵢ. Conjugate C* A C*=V A V by Pᵢ. Since W fixes X and V still acts on X as C* does, we obtain
\[
 Q_g (C^* X C^*) Q_g=C^* X C^*.
\]
Therefore Q_g commutes with X and with A. Reflect for B. It now commutes with every generator, even at the isolated site. Fix the joint signs of the Q's. This derives homogeneity at all holes.

## The Remaining Ratios Theorem

For a nonisolated active site l, C* acts by a sign on Pₗ, including at leaves. The isolated C, when present, commutes with these totals. Put R=V Pₗ V Pₗ and S=W Pₗ W Pₗ. We have RS=±I since W fixes R and V fixes S by their private-letter expressions. Each ratio commutes with both exterior factors and is involutory. Against a nonneighbor or a local letter use V Aₗ V Aₗ for b,c and W Bₗ W Bₗ for a,c. Against a neighboring private letter use the corresponding C* expression reduced to neighbors, where all participating C's commute with the tested letter by girth and same-site commutation. The V Pₗ expression handles neighboring homogeneous C aggregates and G's. High factors are covered by their private tests or by the aggregate.

It follows that R commutes with all active totals. At a hole neighboring l, conjugation on C* Aₗ C* Aₗ is best read after cancellation down to the neighboring C's. Those are all homogeneous. Thus the conjugation has exactly the same effect as any neighboring active total, namely no change. At a nonneighbor hole use the same reduced expression. This includes mask 19 where the isolated C need not be homogeneous. Restrict to fix R and hence S for all nonisolated sites. Both exterior products now act by signs on all nonisolated active tags, by their individual tests and the site equations.

For masks 7,21,28 every active tag has a signed neighboring total implementing its flip, so V has the same sign on the tag and its flip. Every G and G′ commutes with V. The [character projection](prior/Fourier.md) finishes. Explicitly, project V successively to nonzero plus or minus components under the commuting conjugations by totals and heavies. Each conjugate still implements the same signed equations. The square of the resulting nonzero Hermitian intertwiner commutes with all core factors. Restrict to a positive eigenvalue sector and normalize. Rebuild W from the c product and reset the two private rows. This uses no assumption of flip compatibility.

For mask 19 the only remaining issue is [the isolated site](Triangle.md).
