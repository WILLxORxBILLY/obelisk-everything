# The Petersen Propagation Theorem

Suppose each site of the pentagram has a nonempty antichain of masks from the three colors a,b,c. A tag means a Hermitian involution bearing one of these masks. At each site the tags commute and multiply to its fixed core observable P. Tags on distinct nonadjacent sites commute. On a Petersen edge we require commutation whenever two masks intersect. Here adjacency means disjoint edges of K₅.

**On a nonzero subspace of the original multiplicity space we can replace all tags by homogeneous ones while keeping these rules.** Only the final dimension matters. Intermediate replacements can change joint statistics and the algebra being represented.

## The two components of a tag

Work on the three-qubit core tensored with the multiplicity space. Write
\[
 X=I\otimes X_0+P_i\otimes X_1,\qquad X'=I\otimes X_0-P_i\otimes X_1.
\]
The expansion follows from the two endpoint stars as in the main proof. The prime is conjugation by any neighboring total. Both coefficients are Hermitian, their squares sum to I, and they anticommute. A homogeneous tag has just one of the two terms. Its conjugation sends every adjacent total to its positive or negative.

If tags or subproducts at two different sites commute, flipping either or both preserves commutation. Indeed the four core words are linearly independent. Each coefficient pair commutes except that two coefficients of index one at adjacent sites anticommute. In particular both coefficient squares commute with every coefficient of the tested partner. This does **not** assert such independence between tags at the same site.

Throughout, a central Hermitian operator means one commuting with all current tags. It commutes with every total and so acts only on multiplicity. Choose one nonzero eigenspace when needed. A central square allows us to normalize any nonzero Hermitian summand with that square by a positive scalar. We repeat this operation sequentially on the updated representation.

## The Residual Pair Theorem

If a site has just two tags left to make homogeneous, call them X,Y. The product M of the other tags is homogeneous and commutes with X and X' since it is homogeneous and commutes with X. Thus
\[
 Y=P_i M X,\qquad Y'=\pm P_i M X'.
\]
Write Q for the lifted square of the odd component of X. Then
\[
 Q=I\otimes X_1^2=(2I-X'X-XX')/4 .
\]
It commutes with X and all the local tags, and with all tags at nonneighbors. At an adjacent site it commutes with every tag tested against X or Y by the displayed identities and independent flips. Any two incomparable masks have union of size at least two. Among the neighboring antichain at most one mask is disjoint from this union. Its tag is the product of the neighboring total and the other tags, so Q commutes with it too. On a nonzero sector select either nonzero component of X, normalize it, and recompute Y. Both are now homogeneous. Each new tag is a scalar linear combination of its own old value and flip, so every external test survives. The site product and internal commutation hold by construction.

This handles every pair site. A singleton equals its total. With three colors the only triples are S = {a,b,c} and T = {ab,ac,bc}, with concatenation denoting a single mask. A site with the empty mask has only that mask and costs no test.

## The Component Projection Theorem

For neighboring sites draw a bipartite graph joining masks that are **disjoint**, hence free of a test. Take any connected component, including an isolated vertex, and let X,Y be the products on its two shores, using identity on an empty shore. Write P,R for the two totals. Every cross pair between this component and its complement is tested. Consequently X commutes with RY and PX commutes with Y. Comparing coefficients, both X₁Y₀ and X₀Y₁ must each commute in the sense of equal forward and reverse products and also anticommute. They vanish. It follows that
\[
 X_1^2(1-Y_1^2)=(1-X_1^2)Y_1^2=0,
 \qquad X_1^2=Y_1^2=X_1^2Y_1^2 .
\]
Their common value Q is a projection. At the first endpoint each tag commutes with Y or RY, so it commutes with Q by independent flips, using the square or its complement. Use X or PX at the other endpoint. A third vertex is a nonneighbor of at least one endpoint by triangle-freeness. Its tags commute with that endpoint's expression for Q. Thus Q is central.

Whenever one shore has just one tag this pins it to a homogeneous value on a nonzero sector. Apply the residual pair theorem. For T every nonempty neighboring mask is disjoint from at most one of its three tags, so each T tag lies alone on its shore. For S a neighboring singleton site with nonempty mask isolates at least one S tag. A neighbor with only masks of size at least two joins at most one S tag per mask. The remaining mixed antichain has a singleton and its complementary double, which leaves a one-tag shore opposite the double. This accounts for every active neighbor except another S or a pair L of distinct single colors. A T with only empty-mask neighbors can simply put its total on one tag.

## The Single Flip Theorem

At an S site i call the tags U,V,W and the total P. Suppose a homogeneous involution J at a neighbor j fixes U and sends V to ±V' by conjugation. Write superscripts for conjugation. Then
\[
 W=P U V,\quad W^J=\pm P U V'.
\]
In particular U commutes with V'. The real part of V'V commutes with P,U,V and therefore W. It commutes with every nonneighbor by independent flips. At j the tags commute with J, so each tested partner of V or W commutes with the corresponding conjugate too. At every other neighbor k the same is true since k and j are nonadjacent. Hence every partner of V commutes with the real part, and so does every partner of W by the formula for WᴶW, equal to ±V'V. At most one tag at each neighbor misses both colors. The real part has only identity core support, by the square formula above, so use the neighboring total for that last tag.

Now select and normalize a nonzero component of V on a central sector. Keep U fixed and recompute W. The new W is a linear combination of W and Wᴶ, so even its tests at j survive. The residual pair theorem finishes the site. For a homogeneous L neighbor with colors u,v, its u tag is such a J. It fixes U and its product with the v tag is the neighboring total, while the v tag fixes V.

## The Signed Projection Theorem

This is the step for propagation from a **homogeneous S** neighbor j to a possibly inhomogeneous S site i. Denote the tags by A,B,C at i and D,E,F at j in corresponding color order. Write P=ABC, R=DEF. The tested pairs are AD, BE, CF. Define
\[
 \widetilde A=A^E,\qquad \widetilde C=C^E=\pm P\widetilde A B.
\]
E fixes B and sends P to ±P. In particular B commutes with both A and Ã. Both transported tags stay in their site expansion because E is homogeneous. The two transported tags still commute with their partners D,F and with every required partner on the other neighbors of i. The latter sites do not neighbor j.

**The far side of j requires a separate check.** For any site k neighboring j other than i, every tag at k commutes with A,B,C,P and their flips. To commute with Ã and C̃, a tag meeting E can use their definitions. One meeting F uses
\[
 \widetilde A=(A')^F
\]
because FR=DE and D fixes A. It then uses the displayed expression for C̃. One meeting D uses C̃=(C')ᴰ because DR=EF and F fixes C, and recovers Ã using P and B. Empty-mask sites have only their total, which commutes with the transported tags by core support. All sites adjacent to neither i nor j commute directly. This proves the full external commutations needed later, including those involving newly conjugated operators.

Set H=ÃA+AÃ. It commutes with A, B and P, hence C. It commutes with D by the first color test, with F by H=±(C̃C+CC̃), and with E because E interchanges the two summands. Thus H commutes with R, so it has only identity core support. At every other neighbor of i the first and third color tests again give commutation with H. At most one tag is missed and its total commutes with H. The far-side check handles all remaining sites. H is central.

On an eigenspace H=hI choose a sign ε with 2+εh positive. This is possible since both candidate squares are positive semidefinite and sum to 4I. Replace
\[
 A\longmapsto (A+\varepsilon\widetilde A)/\sqrt{2+\varepsilon h},
 \qquad C\longmapsto P A_{\rm new} B .
\]
These are commuting involutions together with B. Each changed tag is a linear combination of its two tested versions. E now acts on the new A by the sign ε. D still fixes A. Since R=DEF, F sends the new A to ε times its flip and fixes the new C. The single flip theorem applies with U=C, V=A, J=F. This finishes i without modifying j except by restriction.

## Termination

Start with all singleton and pair sites. Use component projections for T and the indicated S sites, then the single flip theorem at L boundaries. Propagate the signed projection through each component of S sites with an active boundary. A remaining component touches only empty-mask sites outside itself. Use the following proper coloring of the Petersen graph restricted to that component. Put a on edges containing vertex 0 of K₅, b on the remaining edges containing 1, and c on the three remaining edges. Like-colored edges always intersect. Place P on the indicated tag and identity on the others. This completes all sites after finitely many steps. Every restriction preserved a nonzero multiplicity space.
