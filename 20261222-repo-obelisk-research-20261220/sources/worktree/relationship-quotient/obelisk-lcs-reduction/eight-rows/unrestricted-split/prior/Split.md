# The Two Exterior Factors Problem

After reserving private variables on a and b, discard exterior ab and absorb exterior abc into ac when ac,bc both exist. Write W for ac and V for bc. All tests below are for Hermitian involutions on a nonzero finite-dimensional space. Write C* for the product of c tags on the core. The surviving constraints are exactly
\[
 WV=\pm C^*,\quad [W,V]=1,\quad
 [W,a]=[W,c]=[V,b]=[V,c]=1 .
\]
Here brackets are group commutators and each letter in a test ranges over the individual factors of that row. The sign is free by changing W. A weight-four factor meeting any extra row commutes with both exterior factors. Indeed it commutes with one of them directly and with their product since it commutes with all core factors. Unmarked heavies need a separate argument because the two exterior factors can exchange their joint sectors.

## The Unsplit Intersection Theorem

Assume each of the ten edge classes has just one mask after merging equal columns. Absorb marked heavies by scalar restriction. For any remaining unmarked heavy, its projective label commutes with every core factor, but it may obstruct scalar restriction if W,V change heavy sectors. First assume no unmarked heavies, or that their signs have been fixed on a sector invariant under W,V.

Write A,B,C for the spans of the three lists of core labels in the six-dimensional symplectic space and h for the sum of the c labels. Check internal commutations first. Then there is a solution exactly when
\[
 h\perp (A+C)\cap(B+C).
\]
When feasible the minimum is eight. Indeed W commutes with every core word of label in A+C. It exchanges with a core word of label y in B+C by the sign ⟨h,y⟩, using V and C*. Two such words representing the same label differ by a scalar, proving necessity even with multiplicity. Conversely these prescriptions define a functional on the sum. Extend it and represent it by a Pauli label w. Take v=w+h. Since h lies in C, w commutes with v. Choose the exterior signs for c and reset both private rows.

The exact audit checks the 76 independent supports per row, including the empty one. Of 438,976 ordered triples, 114,040 are impossible, 263,616 permit a single exterior factor, and 61,320 require both. The count is over the specified core incidence triples without heavies. Row signs are handled separately. It counts systems of supports, without quotient by permutations.

### The Irreducible Split Theorem

Let c select edge 01, a select 23, and b select 24. Each row also includes its specified exterior variables. With the standard core, W=P₀₃ and V=P₀₁P₀₃ work. There are eight possible binary labels for W. If V were identity then W would have to equal ±P₀₁ and commute with P₂₃. If W were identity then V would have to commute with P₂₄. Both are impossible by core disjointness. The same full system has a three-qubit Pauli solution. A rule assigning the sole c tag entirely to one exterior product fails here.

## The Signed Exterior Factor Theorem

For arbitrary split sites it suffices that one of W,V exchanges by signs with all edge totals, on a common solution sector. Call that factor V by symmetry. Assume the heavy signs fixed as above. This condition includes solutions where the tags do not have signed exchanges. It does not require signed exchanges of W with the edge totals.

Use [the single-product proof](Single.md) with its letters X,C,Z and directions. V commutes with all C,Z and with the complementary non-c tag whenever that tag is a b tag. If X is present there cannot be a complementary empty mask after reduction. Thus V exchanges with every X by a sign by the equation for P. If X is ab its sign is positive. Since W commutes with X the product C* has precisely the same sign on X. This is all that is needed in the local translation proof.

In detail, include V as an additional formal generator and prescribe its actual exchanges as a separate baseline form. For each i where C* anticommutes with Xᵢ, select one incident neighbor j with Cⱼ present. Give the Xᵢ,Cⱼ entry a baseline minus sign. All remaining baseline entries are as before. Tensor with auxiliary Pauli representatives cancelling these baseline signs temporarily. P's direct swaps are cancelled too. In this convention V is central and each X commutes with C*. The rerouting calculation still holds. The flip at a site is conjugation by a neighboring total and hence changes only the original factor for X,C,Z. All arguments in the local proof use just these swaps, the isolated-flip identity and word collection. Only zero-parity words are evaluated with the auxiliary factor removed. Their baseline scalar is reinserted, so there is no auxiliary dimension charge.

Project V to zero in each local space. Test W as the word C*V against each a tag. The additional V contributes its baseline sign only. The zero-parity argument also preserves every signed exchange involving V. The final Paulis satisfy the exterior product equation by defining W=±C*V. Since V commutes with C and Z, W and V commute. The same rank bound applies.

### The Spanning Sites Corollary

If the sites where every tag contains b or c span the six core coordinates, V commutes with every total by generation. Exchange a and b for the other orientation. This is an incidence-only sufficient condition in the absence of unmarked heavies. More generally, the same conclusion holds if the available generators of each total include only heavy factors known to commute with V.

## The Heavy Sector Theorem

With unsplit sites, allow arbitrary weight-four columns, including ones not marked by any extra row. Fix marked heavies as above. Require internal commutations in the three lists. Let u be the ten-bit disjointness syndrome of the selected c edges, so uᵢ is the number modulo two of their neighbors at i. Find a ten-bit vector t with

* tᵢ=0 at any a or c edge,
* tᵢ=uᵢ at any b edge,
* the five-vertex incidence boundary ∂t in the binary span of the available unmarked weight-four supports.

If this fails the system is insoluble. If a zero-boundary t works the minimum is 8. Otherwise any feasible t gives minimum 16.

Indeed W exchanges with every marked edge product by the indicated sign, since V centralizes the b row. Between simultaneous eigenvalue sectors of all unmarked heavies choose a nonzero block of W. In the two sectors the Pᵢ are the same standard three-qubit words up to independent signs and multiplicity. Their sign differences d satisfy ∂d equal to the sum of supports of the heavies whose eigenvalues changed. Expand the block in the core Pauli basis, allowing rectangular multiplicity matrices. Any nonzero coefficient has a Pauli syndrome s against the ten core labels. These syndromes are precisely the cycles, since the label kernel is the cut space. Then t=d+s satisfies the tests. If no cycle works the block connects distinct sectors, each of dimension at least eight.

For attainment at zero boundary use the intersection theorem. Otherwise use an extra qubit. On each heavy in a decomposition of ∂t put Z and set the others to identity. Append Z to every edge selected by t. The auxiliary contributions cancel in each core star. Set W=X on the auxiliary qubit. It commutes with c because t vanishes there, and V is the signed product WC*. Its b commutations follow from tᵢ=uᵢ. The private decoder finishes. This argument handles arbitrarily many equal columns by merging.

For a concrete example take a on 01, b on 02 and c on 03,04,34. Vertex 0 would have odd boundary since t₀₂=1 and t₀₁=t₀₃=t₀₄=0. One unmarked heavy on 0234 allows t supported on 02,13,14. Thus 16 is attained and no eight-dimensional solution exists. Fixing the heavy to a scalar would destroy feasibility.

## The Signed Factor Extension with Heavies

The signed-factor proof also allows unmarked heavies when V has signed exchanges with every P. Merge equal heavy supports. Their products in the five core stars are signed against V because all P's are. The distinct weight-four incidence vectors have only one possible nontrivial dependence, the sum of all five. When all five occur, multiply every heavy by the last heavy. These factors commute with one another and with all core tags, their star products stay unchanged, and the last becomes identity. Thus the remaining heavy factors are words of star products and signs by binary independence. Introduce them as additional global commuting letters signed against V, projecting to zero locally. The five star equations now include their heavy factors. Their parity vectors are radical, since they are scalar initially, V signs are retained, and neighboring flips occur evenly. The common flip identities used in the proof hold on each heavy sector separately and hence as operator identities. In reconstruction the ordinary P signs at the stars may now be accompanied by heavy labels. Their products with the heavy corrections are scalar. The product of the five resulting star signs is negative by the original P exchange pattern, because all heavy labels cancel in even commuting powers. Edge negations therefore match the original star signs. Reset all extra signs by the exterior product and the private variables.

## The Opposite Neighbors Theorem

Here is a further incidence-only sufficient condition for the difficult split case. Assume every tag has a nonempty mask after elimination and all heavy signs have been fixed. At each site that mixes c and non-c membership, require two properties.

1. There are exactly two tags there after merging, one in c and one outside c.
2. Among the three neighboring sites, one has every tag in a or c, and one has every tag in b or c. These two witnesses may coincide.

No exterior exchange sign is assumed. Let Cᵢ be the local c product. At a mixed site its flip Cᵢ′ is conjugation by either witnessing total. The first witness shows it commutes with W, the second with V. Thus Cᵢ′ commutes with C*. It commutes with every other Cⱼ by independent flips, so it commutes with Cᵢ. The involution T=Cᵢ′Cᵢ is invariant under all core flips and commutes with both local tags. Every neighboring tag tested against either local tag commutes with T, using the flipped pair of that same test. At a neighboring site the untested tags all have masks contained in the unused colors. If the two local masks together use at least two colors, at most one such nonempty mask remains and its tag follows from the total. This union condition holds since the non-c mask is nonempty. Hence T is central, including against both exterior products. Restrict successively to make every Cᵢ homogeneous. Pure sites already have Cᵢ equal to I or Pᵢ.

In fact **as soon as each Cᵢ is homogeneous** the following argument works for any number of tags per site with nonempty masks. At i let A,B be the a-only and b-only tags, using identity for absences. All remaining factors commute with both W,V because they belong to c or to both a and b. Define
\[
 R=V P_i V P_i=V A V A=C^* A C^* A,\qquad
 S=W P_i W P_i=W B W B=C^* B C^* B.
\]
R commutes with W, B and all remaining local factors. The reflected facts hold for S. Conjugating Pᵢ by WV shows RS=±I since C* is signed against Pᵢ. Thus R commutes with A and V as well, is an involution, and commutes with both exterior factors. At a nonneighbor k use **V A V A** for b or c factors at k and **W B W B** for a or c factors. At a neighbor k instead use the C* expressions reduced to the three neighboring C's. Those three commute individually with every tag at k by same-site commutation and triangle-freeness. Use A for tags in a and B for tags in b. The aggregate Cₖ commutes with R by the V Pᵢ V Pᵢ expression since that aggregate is homogeneous and commutes with V. Any remaining c-only tag is the aggregate times the other c tags, already covered by a or b. Hence R is central. Taking sectors for all i gives the signed-factor hypothesis.

## An exact negative control

The signed-factor input is a genuine hypothesis for a specified representation. In [stress.py](stress.py), at neighboring i,j take core totals p,q and two auxiliary qubits. Put
\[
 W=(3X_1+4pZ_1)/5,\qquad V=(5X_2+12qX_1Z_2)/13.
\]
They commute because the only mixed double crossing contributes two minus signs. At i use a and c tags pW,W, at j use b and c tags qV,V. Other neighbors of j carry a, other neighbors of i carry b, and the remaining sites have empty masks. Use W,V as the exterior factors. Neither W against q nor V against p exchanges by a sign. The c total also has unsigned exchanges with both displayed private-row tags. This is an admissible noncentral solution. Setting W,V and the c tags to identity produces another solution in dimension eight. Thus the example refutes an implication about input representations, without exhibiting a gap between minima.
