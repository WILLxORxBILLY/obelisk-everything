# C76 after gauging a proper subgroup of Q₈ × C₂

**Yes. Every order-eight subgroup detects C76 by fusion of simple bimodule objects, for every boundary choice.** For the four quaternion subgroups, even the composition of 1-endomorphisms of a surviving object detects it. For the three abelian order-eight subgroups, the blockwise 1-morphism tables agree, but the group of invertible objects changes.

The other eleven proper subgroups give identical results on the diagonal tables tested here. Equality of those tables leaves higher coherence undecided. In particular, the trivial subgroup retains the original ambient twist even though its multiplication table is just the group law.

## Reproduce

Run in this directory with Python 3.9 or newer, with assertions enabled.

```sh
python3 -B verify.py
python3 -B verify.py --tables
```

The first command reproduces [verify.txt](verify.txt). The optional second command streams the individual cochains and multiplication tables to standard output and is much larger. [verify.py](verify.py) uses the standard library only and reads no files. All coefficients are exact. No Lean build is needed.

## Diagonal census

Numbers are ordered **zero twist → C76**. The column for ψ counts choices per subgroup per twist modulo 3-coboundaries, retaining the marking of each subgroup. All 18 proper subgroups are normal. For the Q₈ rows take the graphs of the four characters Q₈ → C₂. Write t for the generator of the extra C₂ and z for −1 in Q₈.

| H | Number | ψ | Blocks | Simple objects | Inv | Object fusion | 1-morphism composition |
|---|---:|---:|---:|---:|---|---|---|
| Trivial | 1 | 1 | 16 | 16 → 16 | Q₈ × C₂ both | unchanged | unchanged |
| ⟨z⟩ | 1 | 2 | 8 | 16 → 16 | C₂³ both | unchanged | unchanged |
| ⟨t⟩ or ⟨zt⟩ | 2 | 2 | 8 | 16 → 16 | Q₈ both | unchanged | unchanged |
| C₄ | 6 | 4 | 4 | 12 → 12 | C₂² both | unchanged | unchanged |
| ⟨z,t⟩ | 1 | 8 | 4 | 24 → 24 | C₂³ both | unchanged | unchanged |
| Q₈ | 4 | 8 | 2 | **12 → 11** | **C₂ → 1** | separates | separates |
| C₄ × C₂ | 3 | 16 | 2 | 20 → 20 | **C₂² → C₄** | separates | unchanged |

There are **119 ψ choices per twist**. The eleven unchanged rows by subgroup account for 39 choices, and the seven separating subgroups account for 80. For each C₄ × C₂ there are two labeled object tables on each side as ψ varies. The Inv distinction holds across any pairing of the two torsors. For Q₈ the common object products are identical, but one basis element is missing. The support multiplication of double cosets alone is always unchanged, since it is the quotient group law.

### What separates

* **Q₈.** The degree-one block has trivial class for both twists. In the other block the associator goes from 0 to 4 in H³(Q₈; ℚ/ℤ) ≅ C₈. It still trivializes on every proper stabilizer. The full stabilizer disappears, along with its invertible object. In the base copy Q₈ × 0 one can take the other representative to be t. Then the restriction of the paper's α to loops is exactly x²y/2. The same obstruction occurs for every graph and all eight ψ choices.
* **Surviving Q₈ objects.** For each of the three order-four stabilizers in the other block, the eight simple 1-endomorphisms are invertible under composition. Their group changes from the dihedral group of order eight to Q₈. The checked nonabelian tables have respectively six and two elements squaring to the identity, including the identity. See the two explicit `End 0145` tables in the receipt. For example, index 4 squares to 0 and then to 2. Each row is eight single-digit output indices, with unit 0. The full block goes from 2,889 to 1,872 composable pairs of simple 1-morphisms, counted over all ordered triples of simple objects.
* **C₄ × C₂.** Both block classes vanish. Each block has ten objects. Let Z denote the nonidentity element of the kernel H²(H; ℚ/ℤ) ≅ C₂. A full-stabilizer lift U of the nonidentity coset has U² = 1 for zero twist and U² = Z for C76. Changing the lift by Z leaves the square unchanged. This is the nontrivial extension class in the paper's `extension-factor`. It detects C76 even though both twists have four invertibles and the same blockwise 1-morphism composition.
* **Other H.** All block classes vanish. When H²(H) is zero, Inv is the quotient. For ⟨z,t⟩ the eight invertibles all square to the identity.

### Which cohomology classes are being compared?

The block carries a **3-cocycle** ξ. The stabilizer label φ is a **2-cochain** with dφ = ξ restricted to L. A bare class [φ] need not exist. The code records differences from a chosen trivialization in H²(L), including after transporting product summands. It also computes the actual **projective multiplier classes** on the pair orbits for module functors and the factor set for Inv via its lift products.

| Canonical diagonal block | Nonzero projective classes / pair orbits | Nonzero on End(X) | Effect of C76 |
|---|---:|---:|---|
| Cyclic or trivial | 0 | 0 | unchanged |
| C₂² | 2 / 48 | 0 | unchanged |
| C₄ × C₂ | 10 / 170 | 0 | unchanged |
| Q₈ with trivial block class | 0 / 67 | 0 | identity block retained |
| Q₈ with class 4 | 0 / 56 | 0 | replaces the other block |

The nonzero classes are differences of inequivalent decorations. Zero multiplier class on each End orbit does **not** force unchanged composition. The transported traces between orbit points are relevant. The dihedral-to-quaternion calculation exhibits this distinction.

## Mixed boundaries

There is a typing issue with a literal tensor product of two algebra objects over the ambient fusion 2-category. The paper treats A = Vect_H^ψ as an **algebra object** in 2Vect_G^π. It defines the product of bimodules over a middle algebra. Writing A ⊠_{2Vect_G^π} B by itself does not specify a pair of module 2-categories. Here the boundary-to-boundary sector is Bimod_{2Vect_G^π}(A,B), corresponding to using the boundary module 2-categories with the appropriate orientation. We compute this sector, both return products AB × BA → AA and BA × AB → BB, and all four left and right actions. Products are balanced over the matching middle algebra. This is an explicit interpretation of the request.

Every generating pair has AB = G at the subgroup level, so A ∖ G / B has one representative, the identity. The stabilizer is K = A ∩ B and the loop class [α] is [ψ_B − ψ_A] on K. We tested **57 unordered pairs, 4,224 pairs of ψ choices per twist, both directions**. The receipt has a row per pair.

| Test in fixed coordinates | Unchanged | Different |
|---|---:|---:|
| Overlap H³ class | 3,072 | 1,152 |
| Number of mixed simple objects | 3,648 | 576 |
| Mixed 1-morphism composition tables | 3,648 | 576 |
| Either return table, including changes of domain | 3,584 | 640 |
| Either return table on common inputs only | 4,160 | 64 |
| Any of four actions, including changes of domain | 1,440 | 2,784 |
| Any action on common inputs only | 4,128 | 96 |
| Histogram of overlap H³ classes across all ψ choices, per subgroup pair | 57 | 0 |

These are fixed-coordinate comparisons. They use the origins specified below. The 1,152 overlap changes occur on cyclic order-four intersections. Switching 0 ↔ 2 changes the rank, while 1 ↔ 3 leaves only the trivial stabilizer. The latter two have the same 1-composition table. The return example in the receipt uses A = ⟨i,t⟩ and B = ⟨k,t⟩ with zero coordinates. Multiplying the zero-labeled full-intersection objects gives two summands with stabilizer ⟨z,t⟩. The nonidentity-degree summand's H² label switches from 0 to 1. Such coordinate changes alone do not rule out relabeling. Pooling ψ on **each individual pair** gives identical overlap class histograms.

### A joint test independent of origins

Take any three distinct quaternion graphs A,B,C. Each pair generates G. Each intersection has order four. A mixed sector admits a full-intersection object exactly when its overlap class is zero.

| Per triple, out of 8³ choices | Zero twist | C76 |
|---|---:|---:|
| AB and BC both admit full stabilizers | 32 | 32 |
| All three admit full stabilizers | **32** | **0** |
| AC class given full AB and BC | 0 in C₄ | 2 in C₄ |
| Product of those full AB and BC objects | one ⟨z⟩ summand | one ⟨z⟩ summand |

All four triples and all six orders were checked. The joint compatibility count survives any independent permutation of the eight choices at each boundary. The product itself has the same stabilizer and multiplicity. The difference is which other simple objects are available in its output sector. This is a statement about the marked family of boundaries.

## How the computation works

### Input and completeness

The element code is `8a + 4s + u` with u = 0,1,2,3 for 1,i,j,k, sign bit s, and extra bit a. Subgroup names concatenate the hexadecimal element digits in increasing order. Thus `04` is ⟨z⟩ and `048c` is the centre. The bits x,y are the low and high bits of u. C76 is the local `om/2`, namely x(g)x(h)y(k)a(l)/2 modulo one. The verifier checks the 4-cocycle identity on all 16⁵ inputs and pairs it with the signed shuffle of the local Q₈ 3-cycle and [t]. The integral boundary vanishes and the result is 1/2. Adjoining every possible cyclic subgroup iteratively from the identity exhausts the subgroup lattice. Closure and normality are checked.

All bar complexes use normalized inhomogeneous cochains and trivial coefficients. The stored scalar r represents r/4096 modulo 1. The normalized differential is the alternating sum of the first deletion, adjacent multiplications and last deletion. `Bar` eliminates its matrix modulo 2²⁰ by odd unit row operations, using increasing pivot valuations. Each pivot row is q times one new coordinate with leading coefficient 1. This triangular change of coordinates is invertible. The computed number of pivots equals the rational rank in each degree, recursively dim Cᵏ − rank dₖ₋₁ by rational averaging. No further nonzero invariant factors can be hidden by the modulus.

For clarity, the reason this computes ℚ/ℤ cohomology is that a finite 2-group's positive-degree cohomology is killed by its order (sum the cocycle identity over the first argument). Hence only the 2-primary part matters. In Smith coordinates of dₖ, each nonzero pivot q contributes its kernel C_q on the divisible 2-primary group. The zero-coordinate directions are precisely the divisible image of dₖ₋₁ by rational exactness and divisibility. Equivalently, these are the connected directions using circle coefficients. Thus only nonunit pivots contribute classes. All q divide 8. The extra eight bits allow division of a pivot row by q without losing any coordinate modulo 4096. Every constructed representative and successful nonzero solve is checked by the original differential. A pivot division failure would stop the computation. In degree two the code also checks admissibility against the restricted H³ key. This avoids treating arbitrary finite-ring cocycles as distinct ℚ/ℤ classes.

For π = 0 the origin is zero. For C76 use the deterministic back-substitution solution of dψ = π restricted to H, setting free coordinates to zero. On subgroups of ⟨k,t⟩ use the local explicit s(g)x(h)a(k)/2 instead. Add every representative of H³(H) to each origin. The comparison pairs identical coordinates. No ambient automorphism quotient is imposed. The output gives all gauge classes, including any that may become equivalent after forgetting the subgroup marking.

### Exact object formula and scope of the source

The local Lin–Wang–Zheng paper, *Fusion rules for group-theoretical fusion 2-categories*, arXiv:2611.40806, Theorem 3.1, computes **simple-object multiplication**. It describes components by module 2-categories. It does not give a separate theorem for the fusion of arbitrary 1-morphisms or a formula for two different boundary algebras. We keep those computations separate.

In additive notation the exact theorem implemented in `summand` is

```
x in (g⁻¹ L g) \ H / L'       u = g x f
J = L ∩ gx L' (gx)⁻¹          m = Ad_(gx)⁻¹ on J
Φ = φ|J + m*φ' + θ_u|J − θ_g|J − m*θ_f − t_x − β_x
j*Φ_v = Φ + j*θ_v − T_e − θ_u  modulo B²,  e=(p,q), v=puq⁻¹, j=Ad_p
```

The script transcribes `stabilizer-cocycle`, `alphaexpanded`, `theta-values`, `prism-transport`, `thetaexplicit`, `betaexplicit`, and `transport-cochain`. In particular t_x is the prism along (x,1) on the second input. All six β factors and the output transport are used. Here normality reduces J to L ∩ L′ and the middle representatives to cosets modulo LL′. There is one summand per representative, with coincident labels added.

In `Block`, α on loops is the decoration differential. The code checks ξ = dθ − α, solves db = α on each stabilizer and uses φ = θ − b. It adds all H² labels and checks every possible nontrivial base-point action via `direct-transport`. The actions fix these classes in this census. The diagonal run checks dΦ = ξ_u before transport and verifies the output label modulo a 1-cochain coboundary afterwards. It checks the dimension sum, unit, associativity of every distinct labeled table and the multiplication of all full-stabilizer objects. The receipt's `alpha` is [α] = −[ξ]. The sign is immaterial for the diagonal classes 0 and 4, and is retained for mixed comparisons.

For the mixed calculation, keep the left and right subgroup entries in the paper's decorated sets distinct. In `alphaexpanded` the last ratio becomes ψ_right(b₃,b₂,b₁)/ψ_left(a₃,a₂,a₁). The two differentials still cancel the ambient faces. The right cancellation θ uses ψ_right. The middle comparisons in `direct-product` use the same middle algebra on both sides, so the two middle ψ terms cancel. The six ambient factors, the prism and outer transport are unchanged. The middle action is still free by the degree argument. This explains the extension used here and the distinction from a theorem stated for a single algebra. When H²(J) vanishes the mixed run uses the unique admissible output label after checking admissibility, as in the paper's proper-intersection shortcut. The joint triple checks additionally evaluate the full formula.

### Actual 1-morphisms inside each block

This is a direct calculation with the module-functor definition in the paper's block decomposition. It is separate from Theorem 3.1. Morphisms between different blocks vanish. For a common loop class the code subtracts a common 2-cochain from every decoration to pass to the same canonical α and matches the stabilizer torsors. Thus a single calculation covers every copy of that block.

1. On K/L choose the least representative s at each point. For the arrow c let u represent cs and for the next arrow a let v represent au. Set j = u⁻¹cs and i = v⁻¹au. The paper's prism gives the decoration B(s;a,c) = b(i,j) + α(a,u,j) − α(a,c,s) − α(v,i,j). `Fiber` checks its groupoid differential on all normalized triples.
2. A functor is a matrix of vector spaces indexed by source and target points. Its equivariance maps transport entries along simultaneous arrows. Comparing two successive transports with their composite cancels the common α and gives multiplier F = B_target − B_source for maps from the translated entry to the entry at the translated pair. A simple matrix is supported on one pair orbit. Choosing the entry at (1,t) identifies the remaining data with an irreducible projective representation of W = L ∩ L′. All other entries are transported from it. This follows by choosing one arrow to every orbit point, since two choices differ by a stabilizer arrow.
3. A coboundary multiplier is removed by a solved 1-cochain. Ordinary characters are the linear characters plus, for Q₈, the two-dimensional trace supported on 1 and −1. For a nonzero multiplier here W is abelian. Its commutator radical R has index four. In the twisted group algebra the basis elements over R span the centre, since conjugation scales each basis element by its commutator character. After trivializing on R each central character gives a simple algebra of dimension four (one basis vector per coset), hence a two-dimensional irrep. Traces vanish off R by conjugation and equal twice the projective central character on R. The code checks the sum of squared dimensions.
4. For a transporter e, the trace at a is the original trace at h = e⁻¹ae times the phase F(a,e) − F(e,h), by composing the two arrows in either order. Matrix composition sums tensor products over the middle point. Only fixed middle points contribute to a trace. `compose` takes the inner product against every target character and checks nonnegative integral multiplicities. Arithmetic uses the exact relation X²⁰⁴⁸ = −1 for a primitive 4096th root and checks that every nonconstant coefficient cancels.

This computes composition of simple 1-morphisms, including fusion in each End(X). It does not reconstruct the external tensorator on arbitrary 1-morphisms, the pentagonator, or a classification of monoidal equivalences.

## Reading the receipt and detailed output

* Each diagonal line gives H, cyclic factor orders of H² and H³, number of choices, double-coset representatives, the two ranks, sorted element orders of Inv, the two lists of α keys, table equalities and the number of changed object products on shared inputs. A dash denotes the zero group or empty key. Concatenated digits are separate factors, coordinates or element orders.
* `g/L/z` is a degree, stabilizer and H² coordinate. `L/z` omits the degree inside a canonical block. The detailed dump gives ψ values in lexicographic order on nonidentity triples, the diagonal object-to-block gauge matching, and multiplicities as `n*label`. Flags 0 and 1 mean zero twist and C76.
* A mixed line counts once per pair of ψ choices if either direction changes. The last four columns compare whole return tables, returns on shared inputs, whole action tables and actions on shared inputs. The detailed tags ABA, BAB, AAB, ABB, BBA and BAA specify successive boundaries.
* A detailed `compose X i Y j Z` entry lists (output index, multiplicity) for composing local indices i and j. Indices start at zero within each Hom, ordered by orbit representative, then the characters constructed in `characters`. `H2` lines give the orbit multiplier key. The canonical-block summary counts each K and α once.
* A full export was tested with 66,592 diagonal product rows, 1,081,216 mixed product/action rows and 51,657 canonical composition rows.

## Local provenance

Read-only sources used for the calculation follow. The SHA-256 values identify the local versions. No external source is required to rerun it.

| File | Relevant source | SHA-256 |
|---|---|---|
| `fusion-rules.tex` | §§2–4 and comparison appendix, especially lines 151–166, 417–466, 470–525 and 734–778 | `c789084e4096de40c77b774c76f4e88248ca8d8c4a29d306acaf925152588806` |
| `research/abelian-blind-twist/q8xz2.py` | multiplication, ordered cup representative, shuffle and explicit k-axis trivialization | `e19e0eacf601b93738e22e1896efe73897598670015fca6642bd12aecc48a634` |
| `core/ObeliskV6/Bridges/ComparisonTheorem.lean` | comparisonH4, spanned_by_three, only_blind, forced_twist and boundary_two_category | `5366df56a8e760c6c4836037b36e36c3ebf5d89bf0be75f59ea4ec41a6866172` |

The TeX was read from the requested `a65eb859-5c74-404d-b267-f29538b8ef87/scratch/arxiv_2611_40806` directory. The other sources were read in obelisk-v7. The six sibling scripts reviewed were `boundaries.py`, `partition.py`, `set_boundaries.py`, `state_space.py`, `swap_coset.py` and `swap_partition.py`. Their slant, partition and extension tests are distinct from fusion. The Lean comparison identifies the blind-class setting. Its final boundary statement retains additional hypotheses. The present verifier independently checks the input cycle and restrictions and does not treat that statement as a fusion calculation.
