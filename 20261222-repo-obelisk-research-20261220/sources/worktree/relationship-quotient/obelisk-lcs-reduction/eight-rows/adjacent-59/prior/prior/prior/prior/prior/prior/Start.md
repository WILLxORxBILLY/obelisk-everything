# The First Ready Site Theorem

Use the notation and reductions of [Transport](Transport.md). The following argument obtains a ready site in the nontrivial component or constructs a three-qubit solution. All restrictions below are to simultaneous invariant nonzero spaces. The [finite check](verify.py) records the actual choices and also validates row products with phases.

## The Interior Start Theorem

Fix an interior i. Let Y be the product of the neighboring B's. The neighbors are mutually nonadjacent and all three totals implement the same flip. Expanding the three neighboring C's gives V Aᵢ V=Y Aᵢ′ Y. Hence Aᵢ′ commutes with Bᵢ. The reflected identity gives separation as well.

Write Mⱼ=Cⱼ Aᵢ Cⱼ Aᵢ for j neighboring i. For different j,k we have
\[
 M_j M_k=M_k M_j,\qquad
 (P_j M_j P_j)M_k=(P_k M_k P_k)M_j .
\]
Here neither neighbor has to be ready. For the first identity write Mⱼ=BⱼDᵢⱼBⱼ′ as in Transport. The rectangle Dᵢⱼ commutes with Aᵢ and its flip by separation at i, and with Bₖ,Bₖ′ by the remote test. Hence it commutes with Dᵢₖ, as do Bⱼ,Bⱼ′. For the second identity conjugate Aᵢ in either order by Cⱼ,Cₖ. Conjugation of Mⱼ by Cₖ reduces to Pₖ since the remote private letters commute with Mⱼ. It flips just i in this word, the same as Pⱼ does.

It follows that if one Mⱼ is unchanged by the flip of i then all are. The same condition holds simultaneously for the B version. Indeed the product of the A and B expressions equals Cⱼ Pᵢ Cⱼ Pᵢ since Cⱼ commutes with Cᵢ and its conjugate of Aᵢ commutes with Bᵢ by separation and the formula Bⱼ Aᵢ′ Bⱼ. This product is invariant under the flip of i. A missing Cⱼ gives Mⱼ=I. Missing Bⱼ gives Mⱼ=Aᵢ′Aᵢ, which commutes with Aᵢ by the rectangle, hence is involutory. Missing Aⱼ works by reflection. Therefore any neighbor lacking one of the three singleton masks starts the normalization.

Explicitly, invariance gives by cancellation Bⱼ U Bⱼ=U⁻¹ for U=Aᵢ′Aᵢ, and likewise for L=Bᵢ′Bᵢ and the neighboring A's. This is also immediate by comparing Bⱼ Aᵢ′ Bⱼ Aᵢ with Bⱼ Aᵢ Bⱼ Aᵢ′. The [rotation removal table](prior/Propagation.md) now applies. V fixes U by the Y identity since the three B's invert U. All holes are nonneighbors. Multiplying Aᵢ,Cᵢ,W by the paired square root described there normalizes U. Reflect for L. The other flip ratio is unchanged. The resulting involutions are central by the table. If there are two c tags at i, the only possible non-c tag is ab. Its flip equals its conjugate by any Cⱼ and therefore commutes with both c tags. The remaining high-tag tests away from i follow by ac against U and bc against L, recovering the other tag by its aggregate. This gives a ready site.

There are also starts when i itself lacks a singleton. If Aᵢ is absent the A version is identity at every neighbor, and likewise for Bᵢ. If Cᵢ is absent and both A,B occur then B=PᵢA. Separation makes U involutory, and U=−L commutes with all active private letters by using both expressions. The same table applies. Thus the only way to lack an interior start is for **every interior vertex and each of its neighbors to have all three singleton masks**.

## The Small List Theorem

Any active site i of positive degree with a singleton list of masks is ready. The same holds after restriction for the following lists, using an active neighbor j.

* If ab occurs, it is the only possible non-c tag. Its flip equals its conjugate by Cⱼ. Consequently the flip commutes with W,V and all local c tags, hence with the ab tag by Pᵢ. The ab flip ratio is an involution fixed by W,V, by each private letter at other sites, and by every G since the ratio is also −Cᵢ′Cᵢ. It commutes with all totals and all individual c tags. Fix its sign.
* If all masks contain c, the aggregate is already Pᵢ.
* For a and bc, Cᵢ′=Aⱼ Cᵢ Aⱼ since Bⱼ and Cⱼ commute with Cᵢ. Hence Cᵢ′ commutes with Aᵢ, so it commutes with Cᵢ=PᵢAᵢ. The ratio Cᵢ′Cᵢ is involutory and commutes with W by the displayed formula, with C* by the c tests, thus with V. Against remote A use −Aᵢ′Aᵢ and against B or c use the bc tag. It commutes with all totals. Fix its sign. Reflect for b and ac.

These cases cover every antichain with fewer than two singleton colors. At a leaf made ready by this argument first propagate to its parent, then throughout the regular component. One may revisit that leaf last to fix both reverse signs.

## The List Extension Theorem

For masks 7,21,28 assume neither start applies. Give each site at distance at most one from an interior site all three singleton choices. Elsewhere select any available singleton. For the three shapes, respectively, there are 27, 3 and 1 remaining lists of choices. All admit direct solutions, checked in verify.py. Each hole uses its empty tag only. The test puts each active total on one chosen mask, verifies that like colors never cross, and chooses a three-qubit W commuting with the a and c totals such that V=±WC* commutes with the b totals. This is a sufficient construction, with no assumption that an arbitrary input is of this kind.

For mask 19, the active graph is a six-cycle and the isolated 34. In the absence of the small-list start, choose two available singleton colors at each cycle site. Choose any one mask at 34. Of 7·3⁶=5,103 choices, 5,061 have direct solutions. The remaining 42 use the three different pairs ab, ac, bc of singleton colors in some permutation on the three repeated pairs (03,04), (13,14), (23,24). Here “ac” means the two choices a and c. If any site actually has all three choices, changing just its pair breaks the repetition and gives a direct solution. Otherwise an a,c site i neighbors a b,c site j. This is a further start. Indeed V fixes Pⱼ and hence Cᵢ′. Put U=−Cᵢ′Cᵢ=Aᵢ′Aᵢ. Each active neighboring B inverts U because the total inverts it and the A and C factors fix it. Each G commutes with it by the c tests. V fixes it, C* inverts it, hence W inverts it. The same rotation removal makes U involutory and central, with the high-tag tests as before. Restrict to obtain a ready cycle site.

All direct assignments take dimension eight. To handle any odd core sign pattern, negate edge representatives along paths pairing the changed vertices. Unmarked and marked heavies can be identities in these direct constructions. Define the sign on V by the c row and reset both private rows. This completes the start in every shape.
