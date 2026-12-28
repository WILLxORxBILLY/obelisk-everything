# The One Unmarked Edge Theorem

The [covered-edge result](Propagation.md) still holds if one edge h has a variable appearing in neither a nor b nor c. This includes an arbitrary split of h, and unmarked weight-four variables.

Reduce masks as in that proof. At h place all non-c factors on the empty tag. Move ac or bc into the empty tag and the matching exterior product. Do the same for abc. This leaves at most a c-only tag G and its complementary empty tag. G is identity if unavailable. All other sites are active. Use the same notation P,A,B,C,W,V as before and put Cₕ=G. Fix marked heavy signs, retaining unmarked heavy operators.

## The Interior Cycle Theorem

Take h=01 by relabeling. The boundary is the three neighbors 23,24,34 of h. The interior is 02,03,04,12,13,14. Its induced Petersen graph is a six-cycle. Each interior site has two interior neighbors and one boundary neighbor. Each boundary site touches two interior sites and h. The product of two different boundary totals is a word in interior totals and heavies. Indeed use the core star at the common vertex of the two edges.

At every interior site i the odd neighborhood argument still works. Thus Aᵢ and Bᵢ commute under independent flips. On the cycle the D argument gives a common square. If any interior mask list lacks A, B or C, this square is identity. For absence of C use its conjugation on the next edge of the cycle.

We give the additional check needed for an interior i and its boundary neighbor j. We do **not** assume Aⱼ′ commutes with Bⱼ. The rearrangement of CᵢCⱼ gives
\[
 A_i B_j' A_i' B_j=-A_j' B_i A_j B_i'.
\]
Indeed write the two sides of the original crossing in orders Aᵢ′ Bⱼ Bᵢ′ Aⱼ and minus Bⱼ′ Aᵢ Aⱼ′ Bᵢ, and cancel. Flipping both endpoints shows
\[
 D_{ij}=A_i' B_j A_i B_j'=-A_j B_i' A_j' B_i.
\]
It commutes with both Aᵢ and Bᵢ and their flips by the two expressions and separation at i. It commutes with every remote A,B and their flips by triangle-freeness. Put
\[
 M_{ij}=C_j A_i C_j A_i=B_j D_{ij} B_j'.
\]
Use the same definition for an interior neighbor k of i. Then Mᵢⱼ and Mᵢₖ commute. Indeed Mᵢₖ consists of Dᵢₖ and the Bₖ flip pair, all commuting with Mᵢⱼ by the preceding checks. Conjugating Mᵢⱼ by Cₖ flips just its i letters, because the Aₖ,Bₖ factors commute with it. Likewise Cⱼ acts on Mᵢₖ by flipping just i. Commutation of Cⱼ and Cₖ consequently gives
\[
 M_{ij}^{P_j} M_{ik}=M_{ik}^{P_k} M_{ij}.
\]
If Bⱼ is absent then Mᵢⱼ=Uᵢ, which commutes with Aᵢ since Dᵢⱼ does, so Uᵢ is an involution and the first flip fixes Mᵢⱼ. This forces the cycle square to be identity by the interior formula Mᵢₖ=Dᵢₖ Lₖ⁻¹. Reflect for Aⱼ absent. The reflected argument uses that a non-c ab tag can be assigned to either side, since it commutes with everything in a and b and both exterior factors. If ab is the only non-c mask at j, one of the two displayed slots is already absent.

If the cycle square is not identity, all interior sites therefore have a,b,c and all boundary sites have a,b. Use the three-qubit core, putting 0x on c, 1x on a for x=2,3,4 and the boundary triangle on b. Put P₀₁ on the empty tag. The c product is ±P₀₁, commuting with all the a factors. Place it with the required sign on W and use V=I. Restore private signs.

Otherwise Mᵢₖ is fixed by the flip of i. The displayed equation then forces Mᵢⱼ to be fixed too. Cancelling the Bⱼ letters gives
\[
 A_i' B_j A_i=A_i B_j A_i',\qquad B_j U_i B_j=U_i^{-1}.
\]
Reflect for Lᵢ against Aⱼ, using the reflected rectangle. Thus every interior rotation obeys the entire conjugation table of the covered-edge proof. G and the empty tag at h commute with interior site words and their flips by independent flips. Remove all interior rotations as there. Their resulting involutions commute with all generators, including h and unmarked heavies, so fix their signs. At each interior site every A,B,C aggregate is now homogeneous.

## The Boundary Rotation Theorem

For a boundary i define Rᵢ=V Pᵢ V Pᵢ=V Aᵢ V Aᵢ=C* Aᵢ C* Aᵢ. It commutes with W and is inverted by V and Pᵢ. We prove that Rᵢ commutes with all interior totals, all heavy factors, every b tag and all c tags except possibly G.

At boundary sites use V Aᵢ V Aᵢ against b tags and c tags, since those sites are mutually nonadjacent. For a c tag at i use same-site commutation. At interior sites the V Pᵢ V Pᵢ expression works for B and C aggregates, by homogeneity. For A at an interior neighbor use the C* expression reduced to the neighboring C's. These three C's all commute with the neighbor's own factors and Aᵢ commutes with its A. At a nonneighbor l in the interior, conjugating Aₗ by those same C's leaves it unchanged up to factors commuting with Aᵢ. In detail, G commutes with Aₗ. At most one of the two interior neighbors j of i is adjacent to l. Such a j conjugates Aₗ to Dₗⱼ Lⱼ⁻¹ Aₗ. The extra factors commute with Aᵢ by the remote-site check and the fixed L sign. Thus Rᵢ commutes with Aₗ as well.

At an interior site with a split c list, a tag ac commutes with Aᵢ. It also commutes with all C's, so it commutes with Rᵢ by the C* expression. Recover bc by the aggregate. A non-c ab tag is counted in A. This gives the claimed individual tests. The C* expression also gives commutation with unmarked heavies.

Since every product PᵢPₖ of boundary totals is generated by interior totals and heavies, **every boundary Pₖ inverts every Rᵢ**. The R's commute pairwise, since both V and Pₖ invert Rᵢ. As W fixes Rᵢ and V inverts it, C* inverts Rᵢ. Therefore G inverts Rᵢ. The common flip G′=PᵢGPᵢ inverts it too. Conjugation gives
\[
 V G' V= R_i G' R_i^{-1}=R_i^2 G'.
\]
Thus all three Rᵢ have the same square.

When G is absent or identity all R's are already involutions. Otherwise choose one R₀ and a function F of it with conjugate values on conjugate eigenvalues, value 1 on real eigenvalues, and F²=R₀⁻¹ on the nonreal eigenvalues. Replace V and G by FV and FG. Their product is unchanged. They are involutions because both invert F. The empty tag becomes PₕFG. This is legal because F commutes with Pₕ. Indeed the star at vertex 0 expresses Pₕ using only interior totals and heavies. The altered G and empty tag commute with all nonneighbor core factors because F commutes with all interior aggregates and their individual tags. Every required c and b commutation survives. The new ratios are F²Rᵢ because each boundary total inverts F. All are involutions by the common square. The commutation proof above now applies to the changed realization. In particular the ratios commute with G and all P's. At boundary sites a-only tags follow by the complementary product with b and c factors, so the ratios commute with every tag. Fix their joint signs.

Apply the reflected boundary rotation as well, now changing W and G if necessary. This preserves the signed exchanges of V against boundary totals because neither changes. Both exterior factors now act by signs on every boundary P.

## The Two Neighbor Projection Theorem

For a boundary i and either interior neighbor j, put M=Cⱼ Aᵢ Cⱼ Aᵢ. Since Cⱼ exchanges by a sign with Pᵢ and commutes with Cᵢ, we have
\[
 M=\pm C_j B_i C_j B_i .
\]
Indeed multiply the two conjugated factors of AᵢBᵢ= PᵢCᵢ and cancel. Thus W and V both commute with M, and Aᵢ and Bᵢ both invert it. M commutes with all c tags at i. It commutes with every A,B at other sites. At j this follows from M=Bⱼ Dᵢⱼ Bⱼ′ and the fact that Dᵢⱼ commutes with both families at j by separation there, with Bⱼ′ a sign times Bⱼ. At a third site use the same formula, homogeneity of Bⱼ and the remote check. Any high tag there carrying a commutes with M by the A expression since it also carries c or is the non-c ab tag. For a high tag carrying b use the B expression. The non-c ab tag is already covered.

Cⱼ inverts M by definition. Thus Pⱼ inverts M, and so does Pₕ or the other neighboring P since M is a word supported at i after conjugation by homogeneous Cⱼ. Equivalently M is in the span of I and the core label at i on each heavy sector. The two interior neighboring C's invert M because their A,B letters commute with it. Every other active C fixes it by nonadjacency or by the test at i. Hence G fixes M since C* does. 

If M is not an involution, Aᵢ and Bᵢ must both be present and have singleton masks. Multiply both on the left by the same function of M as in rotation removal in the covered-edge proof, taking its square to be M off the real spectrum. The product AᵢBᵢ is unchanged. Internal commutations, the private tests, all c factors and both exterior products survive. Nonneighbor core tags commute with the multiplier by the two-component support. The new M is an involution. The new M commutes with all generators by the checks above, so fix its sign.

This proves Aᵢ′ commutes with Bᵢ since Aᵢ′=±Bⱼ Aᵢ Bⱼ and Bⱼ commutes with Bᵢ. Thus separation now holds at i. The relation with the second interior neighbor k is already signed on a further sector. Indeed Dᵢⱼ is signed since M and Lⱼ are. Comparing j and k by the common-square calculation at i gives Dᵢₖ²=I. This D commutes with both endpoints and remote A,B, and flips invert it. Equivalently Mᵢₖ is an involution, so the preceding sector argument applies. Do this at all three boundary sites. Earlier signs remain valid since only letters of the site under treatment are changed.

## The Last Flip Theorem

Now G exchanges by signs with every boundary Aᵢ and Bᵢ. Indeed C* acts by a sign on Aᵢ since V is signed against Pᵢ and fixes Bᵢ,Cᵢ, and the two interior contributions to its action are signed by the preceding projection. Reflect for Bᵢ. Thus G commutes with Uᵢ and Lᵢ, since either interior P implements the flip and commutes with G. V fixes Uᵢ since V acts by a sign on Aᵢ and Aᵢ′=±Bⱼ Aᵢ Bⱼ. Likewise W fixes Lᵢ. For each boundary Uᵢ, Cᵢ inverts it and both neighboring interior C's fix it by their signs on Aᵢ and the fact that Pⱼ commutes with Cⱼ. Thus W inverts Uᵢ. The reflected statement holds for Lᵢ. Remove these rotations as before. The only additional core tag to consider is the empty tag PₕG, which need not commute with a change at its neighbor. The change to W commutes with every boundary P, so all signed boundary exchanges persist. The new letters retain the signs against both neighboring C's and G. Fix the resulting central flip signs. All active sites now have homogeneous aggregates.

At every interior site the two-expression centrality argument at the end of the covered-edge proof applies. Its neighbors are all active. Against G and the empty tag use the C* expression reduced to the three neighbors. G commutes with each C factor and with the interior A. The empty tag contains Pₕ, which may flip the boundary C among these three, but only by a sign, twice. Thus on a nonzero joint sector V is signed against every active P.

Finally J=V Pₕ V Pₕ commutes with all active tags. Indeed V is signed against each active tag by the site product and the V tests. Pₕ is signed against their aggregates and commutes with tags at interior sites. At the boundary, for a split c list, the individual high tags need not be homogeneous. For such a tag T, its flip is also conjugation by an interior neighboring total Pⱼ. This Pⱼ is signed against V, so V exchanges with T and its flip by the same sign, proving commutation with J. Also J commutes with G. Hence it commutes with C* and is inverted by W as well as V. Choose the unitary function F of J with F²=J⁻¹ off the real spectrum and value 1 on the real spectrum. Multiply both W and V on the left by F. Their product and all required tests remain unchanged, and the new J is an involution. The new J commutes with Pₕ, hence also with the empty tag. As in the [heavy extension](prior/Split.md), eliminate a possible dependence of the unmarked heavy columns by multiplying all five by the last when all five occur. The remaining unmarked heavies are star words up to signs. Therefore J commutes with them as well. Fix its sign. This establishes the signed-factor hypothesis and proves replacement.
