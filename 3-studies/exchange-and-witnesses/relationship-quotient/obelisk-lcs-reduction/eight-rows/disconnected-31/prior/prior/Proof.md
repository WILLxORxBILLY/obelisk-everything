# The Five-Site Path Theorem

For the eight-row split exterior problem with holes 01,02,03,12, every finite-dimensional solution admits a tensor Pauli solution in no greater dimension. All 60 relabelings are included. The argument allows noncentral input commutators and all weight-four core columns. This is a written proof, using the earlier written transport results cited below. The universal dimension argument has not been formalized in Lean.

## 1. Inputs and reductions

The five core equations form an odd dependency. Each column occurs evenly on the five rows, whose signs multiply to −1. Of the three other rows a,b,c, the first two have private variables, c has none, and both types ac and bc occur outside the core. Each variable is a Hermitian involution on a common nonzero finite-dimensional complex space. Members of each row commute and multiply to its prescribed sign. Identity and repeated values are allowed. The ten sites are the two-element core supports. A hole means that a variable at the site occurs in none of a,b,c. Neighbors are disjoint edges of the complete graph on the five core rows.

Use the [pentagram and mask reductions](prior/Proof.md) §1 through the two-component assertion, before its star-specific notation. They use only the odd dependency and the split exterior hypotheses. Briefly, retain the tests in a,b and reset their private products last. Discard exterior ab, merge abc into ac and write W,V for ac,bc. The product C* of all core c tags is ±WV. Each of W,V commutes with every c tag, W with a tags, V with b tags. A marked weight-four column commutes with the entire core and at least one exterior factor, hence with both. Fix it on a sector. Retain all unmarked weight-four columns, called heavies. Do not assume W or V preserves their sectors.

At a site absorb strict supersets of available masks, with the c adjustment of [Transport](prior/prior/Transport.md) §1. Keep c alone over the empty mask. At an active site write P=ABC for the total with A the non-c a-bearing tag including ab, B the b-only tag, C the c aggregate. Use identity for absent tags. At a hole g the c tag is G_g and the empty tag is P_g G_g. Cleared variables can be identity. Two distinct surviving c tags at an active site must be ac and bc. Keep their individual tests.

On each core heavy sector the pentagram totals anticommute precisely at neighboring sites. They divide off three qubits. Every site tag has components only on I and its P over the multiplicity space. A neighboring total flips the P component. Write a prime for this common conjugation. At distinct sites all tested commutations persist under independent flips by girth five of the Petersen graph. These facts reassemble without restricting either exterior factor.

The path is
\[
 14\;—\;23\;—\;04\;—\;13\;—\;24
\]
and s=34 is isolated among active sites. Here is the full incidence with holes.

| Active | Neighboring holes |
|---|---|
| 14 | 02,03 |
| 23 | 01 |
| 04 | 12 |
| 13 | 02 |
| 24 | 01,03 |
| 34 | 01,02,12 |

The only adjacency between holes is 03–12. The path and isolated total alone have binary exchange rank four. They do not give the three independent crossing pairs of the star.

## 2. The Path Start Theorem

Either a direct three-qubit solution exists or one can start the [One Neighbor Transport Theorem](prior/prior/Transport.md) on the path. Use the [Small List Theorem](prior/prior/Start.md) at any path site with fewer than two available singleton colors. Its proof uses only the existence of an active neighbor. A tag list is the antichain of masks remaining at a site.

Otherwise restrict each path site to two singleton choices and pick any one available mask at s. The sufficient test places each total on one permitted tag, gives each hole its empty total, and selects a core Pauli W. Adjacent totals must have disjoint masks. W must commute with the a and c totals, and W C* with the b and c totals. The signed c equation determines V, and the private equations then determine their reserved factors.

The [finite certificate](choices.json) and [two](verify.py) [checks](independent.py) give 1,687 successes among 7·3⁵ lists. The remaining 14 are the path
\[
 (\{a,c\},\{b,c\},\{a,b\},\{a,c\},\{b,c\})
\]
and its color reversal, with any of the seven isolated masks. If a third singleton is available, changing the chosen pair breaks the pattern. Otherwise there is an adjacent a,c and b,c pair. The last start of [Start](prior/prior/Start.md) applies. Specifically, for i offering a,c and j offering b,c, V fixes P_j and C_i, hence C_i′. The ratio U=A_i′ A_i=−C_i′ C_i is fixed by V, all remote a and c tags and their independent flips. The local C_i and A_i invert it. Every neighboring total inverts U and every active neighboring b-only tag therefore inverts U. W inverts it via C*. If necessary use a unitary function F of U with F²=U off the real spectrum and F=1 on real eigenvalues, respecting inversion. Left multiply A_i,C_i,W by F. Local products and tests survive, and the ratio becomes F⁻²U. Repeating the identities now makes the ratio central, so fix its sign. Both local tags are then homogeneous, meaning their flips have scalar signs.

Propagate along the connected path, processing its internal vertices first once reached and finally both ends. The earlier [transport proof](prior/prior/Transport.md) only needs an active neighbor for each step and at most one hole at each internal vertex. Its local tests include nonneighbor active tags and all G's, so the isolated site is allowed. We obtain the following facts.

* Every path C is homogeneous. At internal vertices A,B are homogeneous too.
* At an end i the flips of A,B are signs times M_i times the respective letters. M_i is an involution commuting with W,V, the totals and every active tag. It may fail to commute with the two neighboring G's individually.
* Every active neighboring C acts by a sign on each internal A,B, by the reverse projection and the [Edge Sign Theorem](prior/prior/Holes.md).

These are conclusions about an available replacement. No normalization at s was used.

## 3. The Last Hole Theorem

First use the [Local Correction and Flip Transfer proofs](prior/prior/Holes.md) just at the internal vertices 23,04,13. Their respective unique holes are 01,12,02. The argument there for a particular ordinary vertex requires only its own unique hole, signed active C actions at that vertex, and the stated endpoint flip rule. The other holes need not have witnesses for this part. In particular the correction multiplier commutes with every other G and every active b,c tag for the V correction, with a,c interchanged for W. It preserves the endpoint flip rules. In the transfer by an internal P, only its single hole is flipped among holes, and s is fixed. Consequently both exterior products are signed on those three totals and the three indicated G's are homogeneous.

Now let g=03 and i be either endpoint. Let h be its already treated hole, so h=02 or 01. Let j be the active parent. Write
\[
 R_i=V P_i V P_i=V A_i V A_i=C^* A_i C^* A_i
     =D A_i D A_i,\qquad D=C_j G_h G_g.
\]
The last equality cancels all nonneighbor factors. No scalar action of G_h or C_j on A_i is required. W fixes R_i and V and P_i invert it. Every total neighboring g inverts R_i and every other total fixes it. Indeed conjugation changes C_j and G_h only by signs. A flip of A_i adds the same ±M_i twice. These cancel since M_i commutes with A_i and D. The latter follows from commutation with C* and every omitted factor. Thus the only relevant change is G_g becoming G_g′, which has the effect computed by P_i itself.

The ratio commutes with all heavies, every G except possibly G_g, and every active b,c tag. For G_h use V P_i V P_i and homogeneity of G_h. For other remote b,c tags and holes use V A_i V A_i at nonneighbors. At j use V P_i V P_i for B and the aggregate C since their flips have signs. For a high ac tag or ab tag use D A_i D A_i since it commutes with A_i and every factor of D by the neighbor geometry. Recover a second bc tag by the aggregate. This also covers absences. As C* inverts R_i, G_g must invert it. So does G_g′.

Consequently V G_g′ V=R_i² G_g′. Both ends give exactly the same square. If G_g is absent the ratios are already involutions. Otherwise select a unitary function F of the first ratio with F²=R_i⁻¹ off the real spectrum and value 1 on real eigenvalues, respecting inversion. Change V,G_g to FV,FG_g, changing the complementary empty tag accordingly. V and G_g invert F, W fixes F, and P_g fixes F. The preceding commutations preserve all c and b tests. At nonneighbor sites F also commutes with every other tag by the site product. At the two ends the empty tag at g has no core tests with the endpoint tags. All M's commute with F by the V A_i expression. The internal totals fix F, so their signed actions are unchanged.

Both new ratios are involutions since each becomes F²R_k and the squares agree. Reapply the preceding identities. They now commute with all totals, both exterior factors, every G and all active b,c tags. Recover the remaining a tags by multiplication. Restrict to fix the signs. Repeat for W, interchanging a,b. The second correction leaves V and the totals unchanged.

Finally flip by P₁₄. It acts on C* by a scalar sign times Q=G_g′G_g since the other affected factors are homogeneous. W and V fix G_g′ by their signed actions on P₁₄. Thus G_g′ commutes with C* and every other c tag, so Q is involutory. It commutes with every total. For an a tag T conjugate the identity C* T C*=V T V by P₁₄. W still fixes the conjugated T. Cancelling the two expressions gives Q commuting with the conjugated T and hence T itself. Reflect for b. Q is central and can be fixed. This proves homogeneity at the last hole.

We now have signed W,V on every path total and every path tag, with the same signs on their flips because an active neighbor implements each flip. No assumption has been made about signs at 34 or under a heavy.

## 4. The Isolated Pair Theorem

If a-only is available at s and W has a nonzero even component under P_s, put P_s on that tag and clear the other tags at s. Keep this component of W. It has the old W signs against every path tag and commutes with every G. Those signs persist under conjugation by any total or heavy since the path flips have the same signs and G is homogeneous. Project successively to nonzero Hermitian character components under their commuting conjugations. The result T has signed exchanges with all totals and heavies and retains the required tests. On a positive eigenspace of T² normalize T to an involution. This eigenspace is invariant under the retained generators including the complementary empty tags. Rebuild V from W and the new C*. The removed C_s commuted with every path tag. Hence all b tests remain true. Reflect for b-only and V.

If only one private singleton is available there, its corresponding exterior factor already fixes P_s. If neither is available both fix P_s. Place P_s on ab if available, otherwise on one c tag since the old C_s then equaled P_s. Both factors still fix P_s, and any change of the c product by C_s is harmless on path tags. In these cases the isolated tags are now background words.

The remaining case has both singletons and W,V both anticommute with P_s. Let X be the a tag. Absorb any c tag at s into the b tag and multiply V by that c tag. This preserves its tests because that tag commutes with every path tag, both exterior factors, the other G's and the tags at s. We have
\[
 s:\quad X,\ P_s X;\qquad VX=-XV,\qquad C^*X=-XC^* .
\]
Here and below C* uses the updated tags. In particular one does not have to make V signed against every heavy or X signed against its flip. They will form a single block of two distinguished operators.

## 5. The Separated Translates Theorem

Let D be the binary vector space of words modulo scalar phases on the following background list. Take all ten totals, all retained heavies, all G and all path c aggregates, and any remaining isolated c total. They have pairwise signed exchanges by homogeneity and the c tests. Their conjugations commute. Write d·u for conjugation of u by any representative of d in D. The scalar quotient retains every background word relation as a zero label.

Each path site needs **at most one** further involution U_i. If both private singletons occur use the a tag, with b equal to P_i C_i U_i. If two high c tags occur use the ac tag, with bc equal to C_i U_i. Any remaining non-c tag there is necessarily ab, hence P_i C_i. In all other cases the masks are determined by P_i and C_i. Thus each free U_i carries a. Take one further block consisting of V and, in the double negative case, X. These two have prescribed mutual exchange. W is determined by V and C*.

All translates of letters in different blocks commute up to their original scalar sign. Here are the details.

1. For two different sites, including s when X occurs, the total actions are independent choices of a common flip. A G or path C acts only at a neighboring site on the free letter and only the neighboring c product matters for rerouting. This product acts by a sign because C* does, from the exterior signs, also at s. This remains true on flipped letters since all c aggregates are homogeneous. Thus in evaluating a translate one may replace a subset of neighboring c actions by its complement up to sign. For adjacent sites avoid the other endpoint in each choice. For nonadjacent sites avoid their unique possible common neighbor in both choices. Remaining actions commute with the opposite letter and with each other. The two initial letters and their independent flips commute by the a and core tests.
2. For V and a path letter, V has the same signed action on the letter and its flip, and V fixes every c aggregate. It commutes or anticommutes with every translate with the same sign. Conjugating back gives the two-translate assertion even when V itself is translated by a heavy.

It remains to check that preserving background signs, interblock signs and individual signed actions of background words suffices for the row tests. Restrict to an irreducible summand of the generated algebra. For a tested exchange involving distinct path letters u,v at sites i,j, the actual tags are d u and e v with d,e local background products. If both are free, the test, after moving the background to the left, equates
\[
 (e\cdot u)v=\pm(d\cdot v)u .
\]
Here u,v commute as both carry a. Therefore (e·u)u=±(d·v)v. The common defect commutes with every translated letter by using the expression from the opposite block. It commutes with all of D as well. For nonneighbors the two actions are trivial. For neighbors any background action on u can be realized up to sign while fixing v up to sign. Use a different neighbor for a flip and the two other neighbors' c actions in place of the j action, by the c product sign. None touches j, by girth five. Since D acts by commuting conjugations this reproduces its action on (e·u)u and fixes the opposite expression. Thus the defect is scalar by irreducibility. It is a sign since the two letters in its product are involutions.

Tests involving only one free letter use its individual signed action directly. The two tags at s use P_s and X. No neighboring path site touches s in the disjointness graph, so intersite tests there reduce to the individual signs. At s the b test uses V against both P_s and X. The exterior W tests use the signs of V and C* separately, known on every path tag and X, and their product. The c tests on high tags are retained individually. All site relations are built into the words. This exhausts the tests.

Apply the [Block Saturation Theorem](Rank.md) with one one-letter block for each free path site and the final block of size at most two. It supplies a simultaneous alternating completion in no more than the input dimension. This is where separate choices at two incident crossings are replaced by one common choice for their shared site.

## 6. Reconstruction

Use Hermitian Pauli representatives on the nondegenerate quotient of the completed form. Assign the background words by their labels, the free tags by the completed letters and their complements by multiplication. Same-site products commute. All empty tags, heavy exchanges and site products therefore have the required labels. All core stars have zero label by construction of D. The five scalar signs multiply to minus one, since collecting the paired totals and heavies uses the same exchanges as in the input. Pair the vertices at which the desired signs differ and negate one tag on each corresponding edge. Set W to the required signed product of V and the reconstructed c product. Reconstruct the reserved private tags last. The resulting signed Pauli assignment solves the original equations in no greater dimension.

The proof only addresses this placement and its relabelings. It does not identify the given representation with its replacement.
