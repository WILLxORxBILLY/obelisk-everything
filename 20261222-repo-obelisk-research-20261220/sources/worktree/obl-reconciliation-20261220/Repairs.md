# Eight historical claims revisited

[99-row register](Residuals.tsv) · [Finite programs](proof/repairs) · [Lean tables](proof/RepairedTables.lean) · [Parametric results](proof/Repairs.lean) · [Calculations](proof/repair.json)

The numbers here are zero-based registry positions. The register preserves original claim, source address, old verdict, interpretation and obligation, followed by the new evidence and its limits. These eight entries received new work. The other 91 retain the previous individual decisions. All 407 case texts were checked against their original captured UID, version digest and exact character range. The TSV flattens white space for display.

## 63 · Indirect comparison

The [underlying construction](../invariant-crosscheck/Outside.lean) uses D(B)(x,y) to denote inequality of the two entire comparison rows. For a complete finite enumeration of row coordinates, XOR the two readings at each coordinate and OR the resulting bits. The reduction is true exactly when the profiles differ. K is that result AND the complement of direct comparison B(x,y). The [four D,B cases](proof/repairs/Row63.obl) check the external interface. The [16 tables](proof/repairs/Row63b.obl) actually derive the difference on two-coordinate profiles, including unconstrained asymmetric tables. `Repairs.different` discharges the row argument for any complete list. An incomplete list can miss a distinction. The stronger K(K(B)) claim still requires its own symmetry, diagonal and third-witness hypotheses.

## 69 · An actual controlled join

Take arbitrary types U,V with silent elements 0_U,0_V, a pairing B with both zeros annihilating, and a,b with B(a,b)=1. Select a or 0_U by x and b or 0_V by y. The four cases prove B(xa,yb)=xy, hence x XOR y XOR B(xa,yb)=x OR y. `Repairs.join` checks the typed implication without presupposing linearity. [Row69](proof/repairs/Row69.obl) implements the two controlled placements as (x,0) and (0,y) in the binary exchange plane. Its cross term is calculated from the four coordinates. A supplied product column would miss this part. The cited historical edge (4,39) and its physical availability would need separate binding for an execution claim.

## 70 · NAND and reuse

Here xz denotes multiplication of independently supplied bits. The outputs in order 00,01,10,11 are 1110. [Row70](proof/repairs/Row70.obl) computes them and `Repairs.nand` checks the identity for arbitrary bits. A machine that exposes a NAND readout once need not permit that output to control another placement. A feedback or recursive construction claim needs the latter capability.

## 72 · Relational composition

Enumerate z. For each candidate compute p(z)=A(x,z) AND B(z,y). From false fold `(a XOR b) XOR (a AND b)`. The operator is OR by four cases. Induction gives the existential judgment over the supplied list. The empty list gives false. `Repairs.exists_iff` and `Repairs.found` check the existential and first-hit availability. [Row72](proof/repairs/Row72.obl) uses all 16 assignments for two witnesses, including both absent and both present. It returns the first hit by ordered priority. The finite fold generalizes to a carrier when the list covers it. Equality of that result to a particular direct relation is a separate [factorization theorem](../minimum-recovery/factorization/Probe.lean). The resulting bit does not remember which representation supplied it.

## 117 · From a silent edge set to actual trails

Let n be odd. Mark any even number of vertices of Kₙ by a bit vector b. Use precisely the edges ij for which bᵢ XOR bⱼ is one. On every closed walk the vertex bits occur an even number of times, so the edge parity vanishes. At vertex i the edge parity is (n mod 2)bᵢ XOR parity(b), hence bᵢ. The self-term is zero. `Repairs.cut_degree`, `Repairs.odd_even` and `Repairs.triangle` check the list and local identities.

**Explicit traversal.** Pair the marked vertices in any prescribed matching. List the unmarked vertices c₁,…,cₘ. There are an odd number of them. For each matched pair u,v, start at u. Traverse to c₁ and then v, to c₂ and then u, and continue alternating. The final vertex is v. Each c contributes both its incident edges to that pair exactly once. Different pairs use disjoint edges. Their union is the whole cut and contains no extra edge. When no vertex is marked the empty family works.

Thus any even boundary has a silent realization by a family of trails, one for each prescribed pair. For two endpoints this is one trail, possibly repeating a vertex. A single walk cannot have four odd endpoints, since all its internal visits contribute two incidences. A simple path constraint also changes the claim. This clarifies the word “allowed” in the [older argument](../invariant-crosscheck/two_histories/Synthesis.md). The [five-site program](proof/repairs/Row117.obl) checks all 16 even patterns, five endpoint equations and ten triangles. The [constructor](proof/repair.py) also verifies every even subset for odd sizes 1 through 15, 21,845 patterns, using the increasing-order pairing. The arbitrary matching argument is a written proof.

## 151–153 · Why two counts agree and a natural identification fails

The [two original counts](../house-29203/network/meaning/maxwords/Read.md) have different carriers.

**151.** With three binary settings and independent repetitions on one fixed source, length three gives 6³=216 words. Products depend on the multiplicities of six letters, giving at most C(8,5)=56 types. The likelihood weights (5,7,11,19,17,13)/24 pair to one and yield squared Bloch norm 25/48. Unique factorization separates all the products by their prime exponents. The functions are polynomials of degree at most three in the three positive-setting probabilities. Every lower degree monomial can be padded with factors p+(1−p). The domain has interior so the resulting span has dimension C(6,3)=20. This distinguishes the ordered count, the number of functions, the linear rank and the three free coordinates. At length four there are already 126 types.

**152.** Under the [comparison symmetry reduction](../forcing/extension-test/roles/persistence/source/origin/synthesis/encounter/gate/README.md), the zero pair is fixed. Left zero, right zero and equal nonzero pairs each have two possibilities. The silent and positive independent pair orbits each allow 0,x,y,x+y. There are 2³·4²=128 choices. Without a novel nonzero output both independent orbits lose the sum, leaving 2³·3²=72. Thus 56 are productive. Cyclic cancellation is another restriction, and the orbit reduction is a premise of this enumeration.

**153.** Word reversal fixes every one of the 56 likelihood types, because multiplication commutes. Reverse the operation arguments on the other side. The left-zero and right-zero slots must now agree, giving two choices together. The diagonal still gives two. A fixed operation on each independent orbit can select only zero or the sum. At least one orbit must select the sum, giving three joint choices. Thus exactly 2·2·3=12 productive operations are fixed. An equivariant bijection would biject the fixed sets, impossible since 56≠12. The enumeration records a moved pair and all these counts. This rules out that particular natural correspondence. Cardinality alone permits arbitrary bijections, and a proposed different symmetry must be specified and tested independently.
