# The Overlapping Products Theorem

For a binary linear constraint system with a five-row odd dependency and exterior types exactly ab and ac, the combined parity family F has signed internal exchanges and scalar total on a nonzero sector. This holds **without** assuming signed exchanges between the three original families. It restores one fixed family in the dimension argument.

There are two distinct conclusions.

* **Equality of minima** follows if no c-only tag is Petersen-adjacent to an a-only or ab tag, or if the symmetric condition with b and c interchanged holds. This includes the absence of either outer singleton type.
* **Faithful six-coordinate compression fails in general.** There is an eight-row example requiring seven bits for the specified local projective word record. Its minimum dimension is eight in both models. This is an obstruction to a proof technique. It does not rule out dimension-preserving replacement by a different solution.

[Interactive atlas](index.html) · [Witness](overlap.lcs) · [Lean](Probe.lean) · [Python](witness.py) · [SHA-256](SHA256SUMS)

## 1. What the record forced

### The Relative Crossing Theorem

Work on a nonzero finite-dimensional complex space with Hermitian involutions, commuting within each equation with its specified sign. Use the [pentagram normal form](../petersen/README.md) and the [exterior conventions](../outside/README.md). We recall the assumptions to make the scope explicit.

Merge identical columns. First solve the outside variables W on ab and V on ac from b and c. All operators now used are words of core factors, so the factors of core weight four, which meet every core factor, can be fixed on a common nonzero eigenspace. Absorb their signs into the row signs. At each of the ten sites e (edges of K₅) write Pₑ for the product of all factors and Aₑ,Bₑ,Cₑ for the subproducts with the corresponding membership. They commute at that site. Different sites commute factorwise unless neighbors in the Petersen graph, meaning disjoint edges. Each of A,B,C separately commutes internally. Stars below refer to totals over all sites, in a fixed order.

    A* = α W V,   B* = β W,   C* = γ V,    α,β,γ ∈ {+1,−1}.

W,V commute. W commutes with each a or b factor and V with each a or c factor. In particular A* B* C* = αβγ I. Set

    Xₑ = Aₑ Bₑ,   Yₑ = Aₑ Cₑ,   Fₑ = Aₑ Bₑ Cₑ.

For any two of the original families R,S and any site factor or local word T at e commuting with R*S*, conjugation of T by R* agrees with conjugation by S*. Each conjugation reduces to the product on N(e), because a single family commutes internally. Therefore T commutes with R_N S_N. The three sites of N(e) commute factorwise, so we can interleave these two products there. This never asserts that R*S* equals the ordered total of RᵢSᵢ. See localAction and pairedAction in Lean.

In particular Xₑ commutes with Y_N since A*C* is proportional to W. Likewise Yₑ commutes with X_N. Each A factor commutes with all three totals. A b factor commutes with B* and A*C*, and a c factor with C* and A*B*. Hence every nonzero tag commutes with F_N, and so does Fₑ.

Here is the two-sided bypass argument. Suppose Uₑ commutes with the product of the neighboring T's and the converse holds too. For f in N(e), write that product as T_f r. Then T_f Uₑ T_f = r Uₑ r⁻¹. Thus [Uₑ,T_f] = Uₑ(r Uₑ r⁻¹)⁻¹, where [x,y]=xyx⁻¹y⁻¹. Every tag at e commutes with the analogous expression obtained by interchanging endpoints and inverting. Indeed the other neighbors of f are nonneighbors of e. The same holds at f. A third site neighboring f and distinct from e commutes with the displayed expression by absence of triangles and four-cycles. Interchange the endpoints for a third site neighboring e. All other sites already commute. This proves centrality against **all** core tags, including the empty tag.

Apply the bypass to X,Y and to F,F. A central commutator of two involutions equals its inverse, since conjugation by either inverts it. Fix a joint nonzero sector and write

    Xᵢ Yⱼ = σᵢⱼ Yⱼ Xᵢ,    σᵢⱼ = ±1.

The F family now has signed internal exchanges as well.

### The Ordered Collection Theorem

One more step is essential. The product B₁⋯Bₖ A₁⋯Aₖ is generally different from X₁⋯Xₖ. We prove it exchanges with Yⱼ by the product of the corresponding σ signs for j outside the prefix.

For neighbors i,j put Kᵢ=[Aᵢ,Yⱼ]. Then

    Kᵢ = [Aᵢ,Cⱼ] = σᵢⱼ [Bᵢ,Fⱼ].

The first equality cancels Aⱼ at the end of Cⱼ Aⱼ. For the second use Bᵢ=Xᵢ Aᵢ, with Xᵢ commuting with Aᵢ and exchanging by σ with Yⱼ. Finally Yⱼ=Fⱼ Bⱼ and Bⱼ commutes with Bᵢ. For nonneighbors Kᵢ=I.

Kᵢ commutes with Aₖ and Bₖ for every k different from i. At neighbors of i use the first expression for Aₖ and the second for Bₖ, since k equals j or meets j. At neighbors of j different from i reroute Cⱼ via the other two neighbors of i, since Aᵢ commutes with C*. These two neighbors avoid k by girth five. Elsewhere the claim is immediate.

Induct on the prefix, temporarily modulo scalar signs. Insert the new Bᵢ on the left of the old B block and Aᵢ on the right of the old A block. When moving Yⱼ left across Aᵢ the defect Kᵢ passes the two old blocks unchanged. The old blocks contribute their inductive sign. Now Bᵢ Kᵢ Yⱼ = σᵢⱼ Yⱼ Bᵢ by the signed Xᵢ,Yⱼ exchange. This proves the prefix claim with the stated signs. The group identity nested checks the unsigned quotient step. In particular no swap of Kᵢ with its own Bᵢ was used.

Use Cⱼ=Fⱼ Bⱼ Aⱼ and the prefix claim at each step (the Lean identity collect). Then

    C* = (∏ᵢ<ⱼ σᵢⱼ) F* B* A*,
    F* = αβγ (∏ᵢ<ⱼ σᵢⱼ) I.

The argument uses signs only for the relative crossings. The [triangle-flip proof](../petersen/README.md) for a signed scalar-total family now gives signed exchanges of F with P after further restriction. This proves the unconditional conclusion.

### The Separated Tags Theorem

Write d,e′,z,h for the ab,ac,bc,abc tags, using the prime to distinguish a tag from a site. Call the last four types high. They commute pairwise everywhere. Impose the following support condition, or its b,c reflection.

> No site carrying a c-only tag is a Petersen neighbor of any site carrying a-only or d.

This is about possible columns, irrespective of the values assigned. It allows b-only and c-only tags on both sides of an edge. A c-only tag commutes with all A letters by this condition, so A* commutes with all c-only tags. Every high tag commutes with W and V, hence with A*. Conversely C* commutes with all A factors. The same two-sided bypass applies to A,C, giving signed exchanges on a sector. Consequently B has signed exchanges with F by the defect identity above.

Use P,F as fixed letters. Take Y,C,d,e′,z,h as candidate free letters. Here are all necessary checks.

* Y=A C has signed internal exchanges and signed exchanges with C. It exchanges by signs with F since Y=B F. C commutes with every high tag, using the separation for d against c-only. The d,h factors commute with all nonzero tags, including at other sites. Y commutes with d,e′,h by their memberships and separation.
* Y exchanges by signs with z. At a site without c-only, use z=C e′ h and the signed Y,C exchanges. At a site carrying c-only, z commutes with every A by separation and every C by membership. Also z commutes with B, hence has signed F exchanges. The d,h factors commute with F.
* Thus all candidate free letters have signed mutual exchanges. Only C,e′ can have unsigned exchanges with F. P acts by one common flip, and F by at most two directions since its three neighboring actions sum to zero projectively.

At one site write same-site products as sums. The tags empty,a,b,ab,c,ac,bc,abc are respectively

    P+F+d+e′+z,   Y+C+d+e′+h,   F+Y+d+z+h,   d,   C+e′+z+h,   e′,   z,   h.

Solve absent-tag equations by binary elimination, keeping consistency relations on P,F. We make the following simplifications on actual solutions before taking final sign sectors. A move j → (k,l,m) sets j to identity and multiplies its old value into each of the three indicated tags. Use only available targets. The digit 0 here denotes the empty membership. In the moves below the target masks have XOR equal to the source. Thus each P,A,B,C is preserved. The moved d,h commute with all nonzero factors, and the other sources are moved into subsets of their memberships. This proves commutation in the new rows. No new column type is introduced.

**Sites with c-only available.** Use the following moves.

* With empty available, use e′ → (0,a,c) if a is available and z → (0,b,c) if b is available. If both are available also use d → (0,a,b) and h → (a,b,c). Otherwise use d → (0,c,h) when h is available.
* Without empty, use h → (a,b,c) when possible. Use d → (e′,b,c) when possible, or else d → (z,a,c) when possible.

If empty is missing, its equation makes e′ signed against F. If a is missing, its equation makes C+e′ signed against F. Otherwise e′ drops by the first move. At most one free direction can therefore remain unsigned against F.

**Sites without c-only.** Eliminate C=e′+z+h first. Here two further moves change both A and C by the same factor. When empty and b exist, absorb h into b by multiplying b by the old h and clearing h. If a exists too, move d → (a,b,0). If instead empty and a exist, b is missing and d,h both exist, move d into h,a,0. In this last operation the net changes in A and C are both d. In either change multiply the inferred V by the same source. These factors commute with all nonzero tags and W,V. All signs are maintained and Y,F stay unchanged. If empty is missing its equation makes e′ signed against F. Otherwise only e′ can be unsigned among the remaining letters.

**Finite audit.** [witness.py](witness.py) takes all 255 nonempty masks of the eight possible tags. For each it adds the cleared-tag and absent-tag equations over F₂, with fixed words omitted on the right. The free dimension is the nullity. To count potentially unsigned directions it adds equations setting the known signed letters to zero and takes nullity again. This is a bound on the dimension modulo the signed letters. Every mask has at most one potentially unsigned direction. When it exists, the total free dimension is at most three. There are 32 such masks without c-only and 80 with it. With no unsigned F exchange, the single-flip argument permits arbitrary free dimension. These ranks are formal upper bounds, before consistency checks. Inconsistent masks do not imply existence. Choose a basis of the signed span and complete it if needed. Changes of basis use same-site commuting words.

Apply the [Six-Coordinate Compression Theorem](../outside/Dimension.md) with the three possible free letters, the common flip and two F directions. In the all-signed-against-F case its single-flip argument works for any free dimension. Impose the site pair tests for all original commutations and the σ signs. Test the total B* against each a factor. These are the allowed total-versus-tag tests because B* uses one commuting aggregate per site. Preserve P star signs and the fixed F total sign. After reconstruction the same ordered collection gives A*B*C*=αβγ I. Put W=β B* and V=γ C*. Since W commutes with a, A*B* and B*A* agree, so the three totals commute and V also commutes with a. All b and c tests follow from their own rows. Restore the heavy scalars and split merged tags. This constructs a signed tensor Pauli solution in no greater dimension. The reverse minimum inequality is inclusion.

This result depends on the preceding written exterior theorem and its local rank check. It has not been independently refereed or fully formalized.

## 2. What it did NOT force

### The Seven-Coordinate Obstruction Theorem

[overlap.lcs](overlap.lcs) uses one-based variable numbers with trailing sign bits. [operators.json](operators.json) gives all 20 signed permutation matrices by columns (output index, minus bit). [witness.py](witness.py) checks all involutions, 140 within-row pair tests and eight products in each of two dimensions.

Start with the ordinary pentagram on three qubits, conjugated by a Hadamard on its first qubit so P₀₁ is diagonal. Add two two-bit registers. Let U on the first register and V₀ on the second transpose 0 with 1 in the positive sector of P₀₁, and 0 with 2 in the negative sector. Fix all other basis states. At 01 assign ac=U and ab=V₀. At neighbors 23,24,34 assign b-only on the first register and c-only on the second, using the three diagonal signs of masks 1,2,3 in that order. Their products are identity. Complete each core site by its empty tag. Put W=V₀,V=U. All three extra signs are positive. The two exterior operators are nontrivial.

For directions D take the four diagonal bits at 23 and 24 followed by P₂₃. They commute. Write D(q) for their product and L(r)=Uʳ¹ V₀ʳ². The 128 ordered words L(r)D(q) have distinct projective values. In the exact exchange table, for every nonzero q the operator D(q) fails to exchange by a scalar with UV₀. Indeed P₂₃ switches the control when present. Otherwise any nontrivial diagonal changes the sign on a transposed pair in some control sector while leaving a fixed point unchanged. For nonzero r, L(r) fails to exchange by a scalar with F₂₃, the product of the first two register signs at 23 (one on each register). Also [U,B₂₃] fails to commute even projectively with P₂₃. This is genuine noncentrality.

Consequently no additive map from these seven binary word coordinates to six bits can preserve even the two projective commutation tests with UV₀ and F₂₃. A nonzero kernel vector would have to give both identity responses. For q nonzero the first test already fails because L commutes with UV₀. For q zero use the second test. This argument concerns additive encoding of the specified ordered words. It does not require those words to form a group.

The example allows a fixed/free split with the neighbor directions fixed and U,V₀ free. Its force is the number of independent directions acting on these two local letters together. The bound leaves open a proof using several smaller local records, or a proof that changes the observable family.

Replacing every nonzero tag and both exterior variables by identity and keeping each empty tag P gives a dimension-eight Pauli solution. The pentagram already forces eight. This explicitly refutes the inference from a seven-coordinate exchange obstruction to a minimum-dimension gap.

## 3. Exact minimum repair

### The Four-Bit Phase Repair Theorem

Inputs are the 128 displayed ordered words. The reading forgets all signs and retains just the permutation of the computational basis. The target is the projective signed operator, with no further observations. The permutation determines precisely the two L bits and the P₂₃ bit. The other four diagonal bits disappear. There are eight records of sixteen distinct targets each. Identity and B₂₃ already collide.

By Obelisk.recovery_iff_constant_on_fibres every valid refinement separates all sixteen targets in any one fibre. Hence even arbitrary auxiliary alphabets need at least sixteen symbols. Four binary probes reading the diagonal selection bits attain it, by forming L(r)D(q) from the recovered bits. The Lean statements use the resulting Fin 8 × Fin 16 chart. The identification of that chart with the operator table is an exact Python check. The native finite and recovery tools agree.

## 4. Next foundational reduction

For arbitrary finite-dimensional solutions with both singleton types present, must some Pauli replacement have dimension at most the original? The new scalar F law applies here. Any gap must contain a c-only tag opposite an a-only or ab tag and a b-only tag opposite an a-only or ac tag. For the 128-dimensional example both conditions hold. One approach must still account for both sets of unsigned directions, or eliminate them by changing solution. The 128-dimensional example shows why keeping every local test of the original representation may be unnecessarily restrictive. No eight-equation gap is proved here.

[Lean output](Probe.log) · [native checks](native.log) · [replay](replay.sh) · [checksums](SHA256SUMS)

### Reproduction and self-review

Run `bash replay.sh` in this directory using the existing shared read-only Lean cache and the two native engines. For the preceding controls use `bash replay.sh --prior` in the original directory structure. A scratch copy was checked against all 108 original checksums before accounting for its extra directory depth. The two changed path scripts are confined to that copy. [Earlier replay](prior.log) includes the previous six-coordinate proof's exact checks. The package excludes compiled scratch executables. The original studies have not been changed.

* The operator proof, sector arguments and application of the earlier dimension theorem are written mathematics. Lean checks local conjugation, the group bypass, the nested and ordered product steps, Petersen incidence, the reduced action tests and the finite chart bounds. It uses the guarded binary action and recovery theorems. It does not prove the entire operator theorem. The original two-input attempt at testing all diagonal signs missed simultaneous cancellations. directionTests now isolates each register with additional inputs.
* The exact witness uses signed permutations, with no floating arithmetic. The atlas represents the control and two registers. P₂₃ is the bit flip of that control in our basis, so the other two core bits may be suppressed. [crosscheck.py](crosscheck.py) re-evaluates the serialized matrices and checks the tag counts by direct assignment. These are self-checks, not independent external review.
* The atlas was tested via a simulated DOM. Its visible layout was not raster-inspected. [Atlas tests](atlas.log) compare all 128 local exchange classes with the full matrix calculation. The phase-repair chart and the dimension-minimization problem have different targets.
