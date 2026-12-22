# The Triangle Completion Theorem

In mask 19 write s=34, with holes 01,02,12. The other six sites form the cycle. We continue after [Holes](Holes.md). The two exterior factors have signed exchanges with all cycle tags, and commute with every G. All G are homogeneous. No assumption on the tags at s is made.

## The Commuting Component Theorem

If a-only is available at s and W has a nonzero commuting component (W+PₛWPₛ)/2, keep that component, put Pₛ on a-only and clear the other tags there. Project this component as in the character argument to obtain a signed W. To justify the projection, discard the old tests at s. W has the same signs on every cycle tag and flip, and fixes all G and flips. The retained component commutes with Pₛ. These intertwining conditions survive every projection. Restrict and normalize, then rebuild V from the new c product. The removed Cₛ commuted with every cycle tag by nonadjacency, so the required b tests there hold. Every G is still centralized. Reflect for b-only and V.

If neither singleton private tag is available, both exterior factors commute with Pₛ. Use ab if present. The rebuilt V also commutes with Pₛ because the old c product commuted with it and so did Cₛ. Otherwise s is wholly in c. Put Pₛ on one of its c tags, which is legal since all G commute with the old Cₛ=Pₛ. If precisely one private singleton is available, the corresponding exterior factor already commutes with Pₛ since all other tags there meet its tests. These cases are therefore complete.

## The Heavy Doubling Theorem

In the remaining branch both private singletons occur and both W and V anticommute with Pₛ. Write X for the a-only letter at s. Then X commutes with Pₛ, all cycle tags and all heavies. It anticommutes with V by Pₛ=AₛBₛCₛ and with the product of G's by WV=C*, since W fixes X and the other c letters commute with it. The c tag at s may be absorbed into the b tag and removed from the c product by multiplying V by it, with all tests preserved. We only use the indicated signs.

Define a list K of all cycle tags, all G, Pₛ and the unmarked heavies. Its entries have pairwise scalar exchange signs.

* On the cycle the three aggregate families have signed pairings by the rectangle and the two signed C actions, using homogeneity. At a split c site ac commutes with all A and bc with all B, so the aggregate gives the remaining signs. They commute with every c tag.
* For a G and an incident cycle site i, G is the sole neighboring hole. Its action on Aᵢ,Bᵢ follows from the exterior signs and the other signed C actions. It commutes with all individual c tags. At nonneighbors use core commutation.
* Pₛ has the prescribed signs by homogeneity of G, and the heavies are central in this list.

Let L be the free binary vector space on K, b the alternating sign form, r its rank and Z its radical. A linear functional records signed commutations against K. We obtain three functionals as follows.

1. Let α come from P₀₁. Each cycle tag has a scalar flip, since its active neighboring total is a product of cycle tags. Each G is homogeneous.
2. Decompose X by commuting conjugations by the individual G's. Consider all nonzero components. For the moment choose one, with the selection rule below. It defines τ against K with τ zero on cycle tags, Pₛ and heavies, and odd on the G product. This step uses that K has pairwise scalar exchanges. No invertibility of the component is assumed.
3. Decompose V under the heavies and retain a nonzero component. It defines σ extending the known V signs on the list without heavies. Projection does not change the other intertwining equations. Both α and τ vanish on the heavies.

Write Z₀ for the radical without heavies. Then Z is Z₀ plus the formal heavy span. Let d be the dimension of the span of α,τ on Z₀ and e that of α,τ,σ on Z₀. If e=d, **replace the heavy entries of σ by zero**. This is a choice of signs for the replacement, not an assertion about V. To see it is legal, the star at 3 expresses the heavy product there as ±P₀₃ P₁₃ P₂₃ Pₛ. This word without heavies belongs to Z₀. Both α and τ vanish on it by the physical identity and their zero heavy entries. The same holds at 4. Therefore when e=d the new σ still kills the two star relations. When e=d+1 the original σ already kills them and we leave it unchanged. In both cases the span on all of Z has dimension e. In particular if V anticommutes with either heavy product then e=d+1. The argument also covers systems with no heavies.

We claim
\[
 \dim\mathcal H\ \ge\ 2^{r/2+e}.
\]
Phase the products for a basis of Z₀ to Hermitian involutions. Each simultaneous eigenspace carries r/2 independent anticommuting qubit pairs by alternating elimination of b. Thus its dimension is at least 2^(r/2). The nonzero component defining τ maps some attained character to another differing by τ, possibly the same. Applying P₀₁ to both supplies the full translate by α. Applying the **original unitary V** to all these spaces supplies their translate by σ on Z₀. The resulting characters form a full affine space of size 2^e. This argument needs neither commutation between the three translating operators nor invertibility of the projected component. It avoids assuming that an arbitrary nonzero Fourier coefficient is a unitary.

## The Radical Extension Theorem

Choose a nondegenerate complement of Z in L. Realize its alternating form on r/2 qubits. Choose a basis of the restricted functional span on Z. On e extra qubits assign to each radical word the Z-type label of its evaluations on that basis. This gives labels for K with exactly the prescribed form b. Each of α,τ,σ is realized by a Pauli label using its symplectic representative on the complement and the corresponding X coordinates on the e extra qubits. Pairings involving α with either new label are free. The pairing of τ with σ **must be one**. Any word in the radical annihilated by all three acquires label zero. In particular both star relations at 3 and 4 have zero label.

## The Last Anticommutation Theorem

If σ or τ is nonzero on Z₀, adjust the other label by a Z coordinate on one of the e extra qubits where the first label has an X coordinate. This can toggle their pairing without changing any pairing with K. Prefer a nonzero X component for which this works. Otherwise σ and every occurring τ vanish on Z₀. Prefer any component whose two representatives on the nondegenerate complement already have pairing one.

If neither option works, a further factor of two is necessary and sufficient for this construction. Indeed the original V and all nonzero components of X preserve every Z₀ character. On any occupied character space V anticommutes with each component because it commutes with the G's. Some component is nonzero there since X is unitary. In a representation of multiplicity one for the r/2 qubit pairs, an operator with prescribed exchange signs is a scalar multiple of the unique Pauli word with those signs. This follows by expanding in the tensor Pauli basis. V and that nonzero component would then commute by the assumed zero pairing, impossible. Every occupied space therefore has multiplicity at least two. This doubles the preceding lower bound. Add one fresh qubit with complementary X and Z on the two new labels only. Denote by δ the indicator of this last case. This proves the required pairing at total cost r/2+e+δ qubits.

Use α for P₀₁, τ for the a tag X at s, σ for V. Put PₛX on b and identity on any remaining tag at s. Then V fixes this b tag since it anticommutes with both Pₛ and X. Rebuild W as the signed product of V with all G and cycle c tags. It fixes X since τ is odd on the G product and X anticommutes with V. All cycle tests hold by the retained signs, including the W tests since the old Cₛ commuted with every cycle tag. V commutes with every new c tag.

Solve for the two other missing totals P₀₂,P₁₂ by the stars at 0 and 1, including heavies, using the retained P₀₁. The remaining star label vanishes since every column occurs evenly in the core. All required core exchanges involving the reconstructed totals, their own G, or the other G's hold by bilinearity. Indeed the original two totals were precisely these words up to signs, and their constituents' mutual pairings with K and P₀₁ are preserved. At s, the reconstructed hole totals need no prescribed exchanges with X because every hole is disjoint from s. The holes have no core tests against s at all. Each empty tag is its total times its G. Set marked heavies to identity, with signs restored at the end.

All five core star words are scalar. Their product is negative since the total exchange pattern is the pentagram pattern and all heavies cancel. Equivalently collect the words in the same order as the input, using the same pairwise exchanges. Edge sign changes realize every target of odd parity. Set the c sign by W and repair the private products. This constructs a Pauli solution on precisely r/2+e+δ qubits, within the bound, completing the third-hole argument.
