# The Four-Edge Star Theorem

For the split exterior model specified below, with the four unmarked sites exactly a star, define the finite choices and costs in §§2–3. With the minimum of an empty set interpreted as infinity,
\[
 \boxed{d_{\rm unitary}=d_{\rm Pauli}
 =8\min_{L,U}2^{r(L,U)+\epsilon(L,U)}.}
\]
Every finite minimum is at most 64. The proof is a written deduction. No enumeration is needed for the theorem. The scripts cross-check the finite part.

## 1. The model

The eight binary equations have signs ±1. Variables are Hermitian involutions on a common nonzero finite-dimensional complex space. The members of each equation commute pairwise and their product is its sign. Equal values and identities are legal. A Pauli solution uses signed Hermitian tensor Pauli matrices.

Five core rows have even incidence in each column and odd total sign parity. Rows a,b each have a private variable, row c has none, and exterior variables of types ac and bc both occur. A site is one of the ten pairs of core rows, gathering all variables on exactly that pair. A hole is a site with a variable on no extra row. Precisely 01,02,03,04 are holes after relabeling. The six other sites are active. Allow all splittings and weight-four core columns.

Here are the reductions in [Transport](prior/Transport.md) and the [pentagram proof](prior/prior/prior/prior/README.md) in the form needed here.

* Retain private-row commutations and reset the private products at the end. Merge identical supports, discard exterior ab and merge exterior abc into ac. Write W,V for the ac,bc exterior factors. They commute, both fix every c factor by conjugation, W fixes all a factors and V all b factors. Up to sign their product is the aggregate C* of the core c factors.
* A weight-four core variable commutes with the whole core. If marked it also commutes with both exterior factors by the product equation and at least one direct test. Fix all such marked signs on a joint nonzero sector. Retain the unmarked weight-four variables, called heavies. Their joint sectors need not be invariant under W,V.
* A tag at a site has mask in the extra rows, coded a=1, b=2, c=4 by bit sums. Absorb a strict superset into a present submask. If c is lost, multiply the moved factor into W if it has a, otherwise V if it has b. All required tests hold because that factor was in c and the corresponding private row. Keep c alone above the empty mask. Thus the active masks form an antichain. At a hole g retain an optional c-only tag G_g (identity if absent) and the empty tag P_g G_g where P denotes the site total. Cleared variables can be identity on reconstruction.
* On joint heavy sectors absorb the heavy signs into the core equations. The star products of the totals have odd sign parity. Eliminate the edges to vertex 0 via the other four stars. In the remaining product
\[
 (12\ 13\ 14)(12\ 23\ 24)(13\ 23\ 34)(14\ 24\ 34)=-I
\]
cancel 12 and 34 by incident commutations. The 14,23 pair cancels in nested order leaving the square of the 13,24 product negative. Relabeling gives anticommutation for every disjoint pair. No site can be missing. Thus the active totals give three commuting pairs of anticommuting involutions, dividing off three qubits by successive eigenspace exchange. Hole totals are signed products of the three incident active totals at the nonzero vertex. These signs are fixed on the sector.
* Call disjoint edges neighbors. Every factor at a site commutes with its total and all incident totals. In the six-dimensional binary Pauli space the incident edges span the five-dimensional perpendicular of the site label. Indeed relabel so the site is 12 and use 12,13,14,23,24 from the six independent totals. Consequently a tag has only I and P_i components over the multiplicity space. Any neighboring total flips the latter component. Write a prime for that flip. Tested commutations at distinct sites persist under independent flips, by conjugating with a neighbor of one that is neither the other nor its neighbor. Such a choice exists since each site has three neighbors, adjacent sites have no common neighbor and nonadjacent ones have just one. These statements reassemble on the whole space.

Write C_i for the product of c tags at i, including G at holes. Products over empty lists are identity. Set D_i=P_i C_i at active sites. The active neighbor pairs are 12–34, 13–24 and 14–23.

## 2. The Forced Pair Theorem

Use a free pair whenever its two sites offer disjoint non-c masks. Orient it i,j with a at i, b at j. The record is (i,j,1,−1). All other pairs are forced.

In a forced pair all non-c tags on one side commute with those on the other since every cross pair of such masks intersects. Thus D_i and D_j commute. Move the totals to the left and cancel to get
\[
 C_i' C_j=-C_j' C_i,\qquad Q_i=-Q_j,\qquad Q_k=C_k'C_k.
\]
Conjugate by a total flipping just i. This inverts Q_i, so both ratios are involutions. They commute with all totals, heavies and aggregates C, using independent flips remotely and involutivity locally.

Call a site rigid if it has no a-only or b-only mask. Its total commutes with both W,V and hence C*. Conjugating C* by that total gives the product of the three neighboring Q's equal to identity. Factors at distinct sites commute even after flips. Each neighbor can be flipped alone among those three by either of its two other neighbors, by the absence of triangles and squares in the disjointness graph. This makes each such Q involutory with the same commutations as above.

Take joint sectors of the heavies and all ratios just proved involutory. This decomposition is used for dimension counting. No restriction of W,V to a proper sector is made. On each nonzero sector orient every forced pair i,j with Q_i positive and Q_j negative. Take U to be the holes with negative ratios among those proved involutory by rigidity. No sign is assigned to the unknown ratios.

Since P_i anticommutes with C_j, some non-c mask A at i is disjoint from a c-bearing mask H at j. Otherwise every factor in P_i commutes with C_j. Retain this H as a witness. Choose a non-c companion t at j if present, else t=0. The record (i,j,A,t) satisfies A in {1,2,3} and either t=0 or A and t intersect. In particular either singleton choice is allowed when both companions occur. L is the triple of free or forced records with their available masks.

Identify holes with their nonzero vertices. Let I(k) be the two vertices outside the active edge k and write q_k for the parity of I(k) intersected with U. The following are the complete admissibility tests in addition to mask availability and G availability on U.
\[
 A=3\Rightarrow q_i=1,\qquad
 t=3\Rightarrow q_j=0,\qquad
 t=0\Rightarrow I(j)\cap U=\varnothing.
\]
The first two follow from rigidity and the opposite endpoint signs. In the third case P_j=C_j commutes with every G. Dropping unknown hole signs cannot disturb a rigidity test since all holes it uses were included in the involution argument.

For each forced j form the binary row B_j supported on I(j) intersected with U. Columns are holes in U. Put r=rank B. Remove the core labels from the negative aggregates to obtain
\[
 X_j=P_j C_j,\qquad Z_g=P_g G_g\quad(g\in U).
\]
These commute with the three core qubits. Within each list they commute, since different selected j's are nonneighbors and the holes meet. Across lists the exchange sign is precisely B_jg since the c factors commute. Thus
\[
 \dim(\text{sector})\text{ is a multiple of }8\,2^r .
\]
Indeed simultaneous X eigencharacters are translated by the columns of B under Z, in orbits of size 2^r with equal multiplicities. At multiplicity dimension 2^r there is one orbit of one-dimensional eigenspaces, so the commutant of the X,Z on that space is scalar. This also covers r=0.

## 3. The Exterior Sign Theorem

Define the six-bit sign word w by
\[
 w_i=[A=2](1+q_i),\qquad w_j=[t\in\{-1,2\}]q_j .
\]
All sign arithmetic is binary. Let s_g be the sum of w on the three active edges incident to g, restricted to U. Let J denote the forced second endpoints. Define
\[
 \epsilon=0\quad\Longleftrightarrow\quad
 w_J\in\operatorname{col} B\quad\text{and}\quad s\in\operatorname{row} B,
\]
and set ε=1 otherwise.

Every admissible record yields a solution in the displayed cost. Take the standard three-qubit totals in [base.py](base.py), with canonical core signs ++++−. Factor B into a full-column-rank matrix times a full-row-rank matrix over the binary field. On r auxiliary qubits use the first matrix's rows for X words x_j and the second matrix's columns for Z words z_g. Each family spans its respective half. A zero row gives the identity.

* Give the free tags the two totals. At a forced pair give A the total P_i, give H the product P_j x_j, and give t the companion x_j if present. When t=0 the companion is identity. At selected holes put P_g z_g on c and z_g on the empty tag. At other holes put P_g on the empty tag. All unused factors are identity.
* The disjoint active crossing uses disjoint masks A,H. All other active tests hold by nonadjacency or commuting auxiliary X words. At a hole the auxiliary exchange cancels exactly the core exchange between selected c tags. At incident edges both exchanges vanish. All tests on a split high mask H are respected.
* The exchange of C* with P_i has bit 1+q_i in forced pairs and q_i in free pairs, and with P_j has bit q_j. Choose the unique core Pauli label for W with signs w against the six independent totals. At holes its signs are s. To commute with the selected c tags it must have auxiliary signs w_J against x and s against z. These can be realized independently by Z and X components exactly when ε=0. For ε=1 use one extra qubit, append its Z to x_j when w_j=1 and to z_g when s_g=1, and use its X in W with no other auxiliary component. This preserves every mutual exchange. A missing companion never needs a correction.
* Choose Hermitian phases. Set V to the signed product W C*. The w prescription makes W fix all a tags and V fix all b tags, including companions, since C* exchanges with x_j as it does with P_j. The ab tests are exactly the rigidity conditions. Both exterior factors fix every c tag. Put the heavies at identity. Any desired odd core sign pattern follows by flipping one factor on each edge of a pairing of the vertices where the signs differ. Recompute V with the desired c sign and reset both private products.

## 4. The Two Obstructions Theorem

Here is the small geometric fact needed for the converse. For any admissible L,U of rank r, there is a choice on a subset of U of cost at most r auxiliary qubits, with the following possible exceptions. All three pairs are forced and the prescribed signs on the indicated rows violate a linear relation.

1. Two identical singletons have unequal signs.
2. Two distinct singletons and their union have signs of odd sum.

In either exception the singleton rows have q_j=1. In the second exception the union row has q_i=0, hence A cannot be ab on that pair. In particular both private singleton companions cannot be present there, since then the pair would be free unless A were ab.

To prove the fact, each matching partitions the four holes into I(i), I(j). A forced pair contributes one row, the restriction of I(j). A free pair contributes no row. In the hole word s the contribution from each forced pair is w_i B_j plus w_j times the complement of B_j in U. A free pair contributes only the latter term. Use these observations as follows.

* With zero holes both tests pass. With four, no A=3 is possible, so discard all holes. More generally discard all whenever there is no A=3.
* With one hole, some forced pair with A=3 has zero row. Every zero row requests sign zero. If r=0 the free contributions to s vanish too, since a nonzero q_j makes the complement empty. If r=1 the row space is full. The only possible conflict is two remaining singleton rows with different signs.
* With two holes, one matching groups them together, the other two separate them. Only a separating matching can have A=3, forcing a particular hole to be retained. On the grouping matching t=3 with full row can require the two bits equal. If just one distinct hole is forced and equality is absent, keep that one hole. All separating forced rows had q_j=1 so none had t=3, and t=0 constraints survive shrinking. Apply the one-hole case. A conflict after shrinking costs at most the original r if rank fell. If rank stayed one, the retained hole would need two singleton rows besides the pair forcing it. The grouping row would have to be full before shrinking, independent of the forcing pair's singleton, contradicting rank one. In every other case two distinct singleton rows or a singleton and the full row give rank two. Thus s is unrestricted. Zero rows request zero. A dependence among nonzero rows is exactly one of the two listed patterns and requires three forced pairs here.
* With three holes, each matching has a double side and its complementary singleton. At least one forced row is double because A=3. If only one is double, keep just its complementary singleton. All other forced rows are singletons inside the double, so now the rank is zero and all tests pass. With two doubles they span the even plane. A third singleton gives rank three. If the third matching is free its contribution to s is even, since w_j is nonzero only for a singleton and its complement has size two. With three doubles they span the even plane too. All doubles request zero and contribute only multiples of their rows to s. Thus both tests pass.

This also gives the uniform upper bound of three auxiliary qubits since the exceptional ranks are at most two.

## 5. The Saturation Theorem

Let r₀ be the minimum admissible rank. If there are no records §2 rules out a solution. Otherwise any solution has dimension a multiple of 8·2^r₀ by the sector bound. At twice that dimension or above §3 already provides a replacement. Suppose therefore that the dimension equals 8·2^r₀. All of §2's sectors must reduce to a single sector of rank r₀. In particular the heavies are scalar and the algebra of totals and selected c aggregates has scalar commutant.

All remaining holes now have signed flips. Indeed the even part (G+G′)/2 commutes with every total and every selected aggregate by independent flips at distinct sites. It is scalar. Write G=λI+T with T odd. The odd part of the equation G²=I is 2λT=0, proving the assertion. Enlarge U to include every negative G. This keeps the admissibility tests and cannot raise rank by the dimension bound. If any pair is free, §4 already solves the problem.

With every pair forced all active aggregates now have signs as well. Consider conjugation of W by the commuting X_j. Choose any nonzero simultaneous character component of W by averaging and differencing these conjugations. Its sign vector v belongs to the column space of B. Indeed every row relation gives a product of X's commuting with all X,Z and the core, hence scalar by saturation. Its conjugation fixes that component. This uses no assumption that W itself is signed.

At j with just one non-c companion, X_j is that companion. If it contains a, W fixes it. If it is b-only, V fixes it and C* acts on it with bit q_j because C_j commutes with C* and its mate has positive ratio. Thus v_j=w_j. With no companion both are zero. With both singleton companions present and q_j=1 choose t=a or b to match v_j. This is legal because A must be ab. With q_j=0 leave the choice arbitrary. Such a row cannot enter either conflict in §4. For the union row of a possible conflict, q_i=0 excludes this flexibility, as proved there.

Apply §4 with these choices. Either conflict would force a violation of a row relation by v, which is impossible. This gives a Pauli solution at the lower bound. Together with the larger-dimension case this proves the formula and equality of the two minima. In particular collective compatibility is derived to the extent necessary for replacement. No preservation of the input operators, their individual flip signs or their statistics is asserted.
