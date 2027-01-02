# A local nappe anomaly cannot remain hidden on the full bank

We work with **ordinary unitary group cohomology**, additive coefficients D = ℚ/ℤ with trivial action. The same positive-degree finite-group results hold for U(1) by the coefficient sequence with uniquely divisible quotient. Call a class *abelian blind* if it restricts to zero on **every** abelian subgroup. A single class on the whole group imposes more than a coherent family of measurements on selected marked pieces.

**Result.** Write G for the order-512 signed group of the original eight, z for its central sign. For every m ≥ 0,

> ker [H⁴(G × C₂ᵐ,D) → ∏_{A abelian} H⁴(A,D)] = 0.

In fact it suffices to test elementary abelian subgroups of rank at most two. Thus the nonzero v6 blind 4-class of Q₈ × C₂ cannot extend *abelian blindly* even from **one** sector to G. External independent binary factors of any finite rank do not fix this. The [global cubic](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a5647ae989323378bb669a388ffa630945ce1498/new/joint-acquisition-frontier/QUATERNIONIC-GLOBAL-ANOMALY-20270102.md) in degree three survives. Its product at the level of binary cocycles with an external nappe bit gives a nonzero 4-class **with a commuting witness**. Moreover even if commuting leakage is allowed, no single scalar 4-class on G implements the local nonzero slant on every internal nappe.

[archive.py](archive.py) uses [bank.py](bank.py) for the actual produced masks, signed multiplication and comparison. Run `python3 archive.py` with assertions enabled. It verifies the two rank certificates, 30,240 marked restrictions of the quartic test, local cycles, translated trivializations, sign transport and fusion matrices. The spectral sequence and categorical arguments below are written proofs.

## 1. From arbitrary classes to quartics

Set W = V ⊕ 𝔽₂ᵐ with V the bank's eight coordinates. G × C₂ᵐ is the extension of W by ⟨z⟩ classified by the quadratic polynomial Q of q, independent of the last m variables. All polynomials until evaluation belong to H*(W,𝔽₂) = 𝔽₂[X₁,…,X₈₊ₘ] with variables of degree one. The polar form on V has rank eight, so Q is irreducible, since a product of linear forms has polar rank at most two. Also Q does not divide Sq¹Q. Indeed writing Sq¹Q = QL, the coefficients of Xᵢ³ force L to vanish on the original eight coordinates as q(eᵢ)=1, and independence from extra variables kills the other coefficients. But Sq¹Q contains Xᵢ²Xⱼ with Bᵢⱼ = 1.

Use the cohomological Lyndon–Hochschild–Serre spectral sequence of this central extension. With D coefficients the positive fiber rows are zero in even degrees, and Hᵖ(W,𝔽₂) in odd degrees. The only terms contributing to H⁴ are (1,3), (3,1), (4,0).

* The edge (1,3) has no incoming differential at any stage. Restriction to the preimage of each singular line pulls its represented character back to that line. Such a preimage is C₂². A surviving nonzero evaluation remains nonzero there by naturality and absence of incoming differentials. The singular vectors span W, as follows from the hyperbolic basis on V and the singular radical. Thus blindness kills this edge.
* On (3,1) the d₂ differential sends a cubic R to QR/2 in H⁵(W,D). Indeed for binary coefficients the central character transgresses to Q, by taking the coboundary of the lift-coordinate bit. Multiply by R using the module rule, then map coefficients to D by 1 ↦ 1/2. On the fiber H¹ this coefficient map is an isomorphism. For a polynomial S, if S/2 vanishes then Sq¹S vanishes, by reducing its integral Bockstein. Thus d₂R=0 implies Q divides R by the product rule and the preceding coprimality. Writing R=QL now yields 0=Sq¹(Q²L)=Q²L², so R=0.
* The remaining (4,0) filtration subgroup consists of inflations from W. Positive-degree integral cohomology of an elementary abelian 2-group has exponent two by iterated split additive Künneth. Equivalently the positive-degree D cohomology has exponent two. Hence the coefficient sequence for doubling D expresses every remaining class as the inflation of P/2 for a homogeneous quartic P.

These deductions only use vanishing on elementary abelian groups of rank at most two. In particular the next computation is exhaustive for that kernel, even if other cohomology classes do not admit polynomial representatives.

## 2. Rank and kernel on the original eight

For nonzero singular r,a with B(r,a)=0, choose commuting order-two lifts. Pair with the integral cross product [a] × [r|r|r] using normalized bars. This gives

```
                 D_a P(r) / 2  mod 1,
  D_a P(r) = coefficient of h in P(r+h a) over 𝔽₂[h].
```

Indeed the four signed shuffles insert a in each slot, and signs have no effect on halves. Taking r=a is harmless in degree four. Use the *formal* derivative before Boolean simplification.

For reproducibility, order monomials by the nondecreasing tuple of variable indices. A row bit for monomial M is the XOR over indices i occurring an odd number of times of aᵢ times the product at r of the remaining factors after removing a single i. Enumerate all ordered pairs including equal pairs, pivot each row at its largest set bit, and XOR the old row at that pivot until a new pivot or zero. The rows span exactly the accumulated pivot rows by induction. The two outputs of `derivatives` are

| Degree | Monomials | Pairs | Rank | Nullity |
|---|---:|---:|---:|---:|
| 3 | 120 | 9,585 | 111 | 9 |
| 4 | 330 | 9,585 | 202 | 128 |

There is a geometric explanation for **every dimension** of the quartic kernel.

1. The 92-dimensional image Sq¹ of the cubics maps to zero under division by two. Indeed Sq¹ is reduction of the integral Bockstein, so its own integral Bockstein vanishes. The complex with differential Sq¹ on the polynomial ring is exact in positive degree by tensoring the one-variable complexes X²ʲ⁺¹ ↦ X²ʲ⁺². Thus the rank is 120−36+8.
2. The 36 quartics QL₂ with L₂ quadratic inflate to zero because Q inflates to zero already in binary cohomology. Their intersection with the preceding image has dimension one. If Sq¹(QL₂)=0 then Q divides L₂ by coprimality, and Q² is indeed closed.
3. The additional class is the Pontryagin square ℘(Q)/4, where ℘ maps H²(−,𝔽₂) to H⁴(−,ℤ/4). It has some quartic half representative by exponent two on W. It inflates to zero by naturality. To see independence take any nonzero singular r and any a with B(r,a)=1. This **test on the base** does not require the lifts to commute. In coordinates x,y dual to r,a, Q restricts to xy+q(a)y². The cross product [a] × [r|r|r] evaluates ℘(Q)/4 to 1/2. Here is the calculation. On C₂², ℘(x²)/4 and ℘(y²)/4 vanish by cyclic restriction from one variable. By symmetry ℘(xy)/4 is a multiple of (x³y+xy³)/2, as x²y² is Sq¹-exact and x⁴,y⁴ are too. Substituting x+y for x changes it by xy³/2 by the quadratic formula ℘(u+v)=℘(u)+℘(v)+2uv. The latter class is detected by the opposite cross product, forcing the multiple to be one. Adding q(a)y² cannot change the x³y coefficient. But the same test for QL₂/2 yields L₂(r)/2. Equality would require L₂(r)=1 on every nonzero singular vector. Sum on the totally singular space with basis masks **6,9,96**. Every polynomial of degree at most two sums to zero on three binary coordinates, whereas seven ones sum to one. This proves independence.

Together these give 92+36−1+1=128 independent null directions. They all inflate to zero, proving the assertion for G. The last step cannot be replaced by discarding all square-containing monomials.

## 3. Why independent nappe bits still leak

The degree-three row computation above is a **formal polynomial** fact. Its kernel consists exactly of QL₁ and Sq¹Q. These nine dimensions are independent by coprimality. They vanish on singular commuting pairs since Q does, identically on their span. The statement persists on adjoining any number of radical variables. For the induction write a cubic in the newest variable t as C₀+tC₂+t²C₁+t³c. The rows with a=t (the new unit vector) and r=t force c=0. With a=t and r any old singular vector, C₂ vanishes there. A quadratic vanishing on this cone is a multiple of Q. On V this follows by using a hyperbolic basis eᵢ,fᵢ, since all pure coefficients vanish and only eᵢ fᵢ terms remain, whose coefficients agree by testing eᵢ+fᵢ+eⱼ+fⱼ. Such a basis exists from the rank and 136 singular points including zero. Radical coordinates contribute nothing by testing each against the singular spanning set. With r=t the other derivatives kill C₁. This proves the induction.

Now induct on external dimension for quartics. The t-free part inflates to zero by the previous step of the quartic induction. Subtract it. The pure t⁴ term and Sq¹(tP₂) vanish after coefficient mapping. Replace t²P₂ by t Sq¹P₂, leaving

```
                      t C₃ + t³ L₁.
```

Rows r=t with old singular a force L₁=0. Rows r=r₀+t with old commuting singular r₀,a now give D_a C₃(r₀)=0. The cubic kernel just proved shows C₃ inflates to zero **in binary cohomology** by naturality of Sq¹ and vanishing of Q. Hence the quartic inflates to zero, as claimed.

An explicit positive control is the external phase t F_q/2 (cup order F_q then t), with F_q the pinned binary cubic. Its slant with t is β_q. Yet the abelian test at r=6+t, a=18 gives 1/2. Retaining a sign cocycle before multiplying by another bit matters. A D-valued coboundary on a commuting subgroup may have needed quarters in its primitive. Multiplication by a binary character is not a well-defined cup product D × 𝔽₂ → D preserving those halves.

## 4. A second obstruction independent of blindness

Fix P=⟨1,2⟩ and its quaternion lift. Masks r=6,s=9 commute with P and each other, are singular, and are independent. In the subgroup Q₈ × C₂² choose the third lift as the product of the first two radical lifts. The v6 cycle c is the integral 11-term `QuaternionClass.cyc`. For **any** scalar 4-class ξ, the function

```
             h ↦ ⟨ξ, c × [h]⟩
```

on the centralizer of Q₈ is additive through H₁, by the cross product and the multiplication homomorphism from the product of commuting groups. The z lift contributes zero since z is a commutator in the centralizer (the perpendicular rank-six complement is nondegenerate). Thus changing either radical lift by z does nothing. Three values on r,s,r+s cannot all be 1/2. This excludes a common slant even without the abelian condition. For any fixed plane this functional is a binary linear form on its six-dimensional complement. To have some nonzero response on every singular axis needs **at least four** scalar classes, even without blindness, since the joint kernel has to be anisotropic, hence of dimension at most two (three independent vectors and all their pairwise sums charged would force their triple sum singular). Four suffice for that fixed plane. Choose four linear forms vanishing on P whose common kernel in its complement is an anisotropic plane, and multiply each by x²y/2 in binary representatives with x,y dual to P, extended by zero on the complement. This is a per-plane bound, without any claim that four suffice simultaneously for the bank.

For a separate finite check, slanting any inflated quartic with r restricts to the cubic D_r P on the marked plane. Its β coefficient is D_r P(a)+D_r P(b)+D_r P(a+b) by the mixed-monomial identity of the global anomaly proof. Every such row for the **30,240** (plane,axis) incidences reduces to zero against our abelian rows. This numerical check only covers inflated representatives. Sections 1–3 justify completeness under blindness.

## 5. A global positive result one degree up

Changing the cohomological degree changes the answer. Adjoin an independent cyclic factor Cₙ and let eₙ be the **integral** 2-cocycle ⌊(i+j)/n⌋ using representatives 0,…,n−1. Associativity of addition with carry proves closure. Form

> Θₙ = β_q ⌣ eₙ ∈ H⁵(G × Cₙ,D).

This product is defined on D cohomology, since its other argument is integral. For any abelian subgroup the projection to G is abelian, so the pulled-back β_q is exact there. Cupping a trivialization with eₙ still trivializes Θₙ. For **every** quaternionic plane the restricted Θₙ on Q₈ × Cₙ is nonzero **iff 8 divides n**. Indeed the connecting isomorphism to integral H⁶ sends it to (4u) × eₙ, with u a generator of H⁴(Q₈,ℤ)=ℤ/8 and eₙ generating H²(Cₙ,ℤ)=ℤ/n. The first identification follows also from the periodic quaternion resolution and the odd 11-term cycle pairing of the order-two class. The external tensor summand injects by Künneth, and 4 is nonzero modulo gcd(8,n) precisely as claimed. This tests all plane restrictions, without inferring global vanishing at the smaller n.

For n=8 the replay reads the 16 packed pieces of the archived [QuaternionFiveClass](../../2-core-and-proofs/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/QuaternionFiveClass.lean) literally, decodes all **480** signed 5-bars and cancels the full integral boundary. The local numerator is +1 over 2. Substituting the global representative F_q(g,h,k)=η(k,g AND h) after projection to masks gives an odd numerator on **all 1,120** planes. Thus the external cyclic extension supplies a genuine simultaneous blind family in degree five. An eight-step command, the signed order of a rotation and an independent external C₈ are different assumptions.

## 6. A relative attachment and its higher obstruction

Use a single marked sector E=Q₈ × C₂ with binary characters x,y of Q₈ and t of the independent factor. Write β=xxy/2 and ω=xxyt/2 for the ordered cup phases. The four graphs q ↦ (q,ℓ(q)) form a torsor over the character group of Q₈. Identify its dual mark space X=Q₈/Z=𝔽₂² by choosing axes. Graphs, coordinate marks and their Fourier character states are related by this choice. They are not interchangeable physical objects.

Let E act on X by shifting m by (x(g),y(g)), with t acting trivially. Write mₓ,mᵧ for coordinates. Use rightmost action first in the bar differential, so the last face of a 2-cochain at (g,h,k,m) is evaluated at (g,h,km). Define phases

```
φ(g,h;m)   = x(g)x(h)mᵧ /2
ψ(g,h,k;m) = x(g)x(h)t(k)(mᵧ + y(k)) /2 .
```

Substitution and cancellation give δφ=β, δψ=ω on the action groupoid. Slanting ψ with the t-generator gives φ, and slanting ω gives β. This is a compatible relative cochain pair, in mapping-cone convention (ω,ψ) with dψ equal to the pullback. The four graph subgroups, each crossed with the t-circle, all pair nontrivially with ω using the v6 11-term cycle. The z-circle instead gives zero. These are tests on the group before marking. The group cycles cannot lift to closed marked cycles with the same nonzero pairing, by exactness after marking.

**Independent mark covariance is obstructed.** Enlarge the acting group by a second X acting by translations, commuting with E. The stabilizer now contains q ↦ (q,0,πq), πq=(x(q),y(q)). Pulling β there gives the original nonzero class. Including the t factor likewise restores nonzero ω. Thus no alternative primitive can provide full independent covariance on the enlarged action groupoid.

The failure can be followed through each successive rephasing. Translate m by v. The difference of φ is δAᵥ for Aᵥ(g)=vᵧx(g)/4. Now Aᵥ+A𝓌−Aᵥ₊𝓌 is δLᵥ𝓌 for Lᵥ𝓌(m)=vᵧwᵧmₓ/2. The translation coboundary of L leaves the constant **vᵧwᵧuₓ/2**. On the diagonal vector (1,1) this pairs with the normalized triple bar to 1/2. Thus successful pairwise compensations can hide a nontrivial associator. These formulas use untwisted coefficients, especially the quarters. They do not implement physical conjugation or settle the oriented local-system problem.

## 7. Two harmonic recouplings and a complementary closure

**Ordinary spin fusion.** Put I₁=diag(i,−i), J=[[0,1],[−1,0]], and Uₐ in (I,I₁,J,I₁J), indexed by X in binary order. These are the two-dimensional complex matrices of the quaternionic plane in the ordered signed basis 1,i,j,ij, with z acting as −I. The four two-leg states Wₐ=UₐJ/√2, viewed as matrices of coefficients, are orthonormal and transform by χₐ(g)=(−1)^{aₓy(g)+aᵧx(g)}. This resolves ρ⊗ρ into four one-dimensional channels. On three legs the left and right embeddings of ρ are

```
Lₐ(ijk,p)=Wₐ(ij) Uₐ(kp)       Rᵦ(ijk,p)=Uᵦ(ip) Wᵦ(jk).
```

Direct contraction gives Lₐ* Rᵦ = Fₐᵦ I, with

```
         -1 -1 -1 -1
  2F =    1  1 -1 -1
          1 -1  1 -1
          1 -1 -1  1 .
```

Thus F is a row-rephased harmonic transform with vacuum coefficient −1/2 in this unit convention. The replay uses small Gaussian integers and removes the common normalization. There is an actual coherent extension to all parenthesizations in this model. At each binary node take the above channel embeddings, Uₐ for either character–spin order, and the identity for character multiplication. These are complete isometries onto orthogonal summands by the character identities and dimensions. Composing through a tree T gives a unitary C_T from its labeled multiplicity decomposition to the common tensor product. The change from T to S is C_S* C_T. Inserting the resolution C_S C_S*=I proves every pentagon, including multiplicity spaces. This constructs the ordinary representation associator. It does not adjoin a separately specified higher twist.

**Super seam.** Independently take A=Cl₁ over ℂ with odd γ²=1, α(γ)=−γ. Use the regular (ℂ,A) module D and its (A,ℂ) opposite D∨ with balanced composition, an explicitly chosen model. Multiplication gives D ⊗_A D∨ ≅ ℂ ⊕ Πℂ. In the reverse composition A ⊗ A the even involution a⊗b ↦ aγ⊗γb has eigengenerators e±=(1⊗1 ± γ⊗γ)/√2. Since γ e±=± e± γ, its eigenspaces are the regular bimodule and the right-parity-twisted one. In the triple composition each total parity r has ordered basis (1⊗γʳ, γ⊗γ¹⁻ʳ). The change to the two eigenchannels is exactly

```
                  ( 1  1 )
          1/√2    ( 1 −1 ).
```

Balanced associators agree on elementary tensors, hence on the quotient, proving their pentagon. The evaluation A⊗A→ℂ given by the even coefficient of ab has inverse pairing tensor 1⊗1+γ⊗γ. Together with multiplication over A and the regular unit these give the two adjunctions. Explicitly the two coevaluations are 1↦1 in A≅D⊗_A D∨ and a↦a⊗1+aγ⊗γ in A⊗A, the latter bimodule-linear since γ swaps the two terms across the tensor. The evaluations are multiplication to A and even coefficient to ℂ respectively. Each triangle reduces to a=θ₀(a)1+θ₀(γa)γ. No graded braiding was used to commute odd factors. The channel recoupling here has size two. The ordinary spin recoupling has size four.

**Closure distinguishes defects.** Write θ₀(a+bγ)=a and θ₁(a+bγ)=b. The first is half the regular trace and positive on X*X with γ*=γ. The second is odd, supercyclic and changes sign under α. In particular it vanishes on the identity. A single fixed odd mark cannot admit an even multiplicative square root of α, since the automorphism must send γ to ±γ. The super anti-automorphism γ↦±iγ can square to α, while its conjugate-linear version squares to the identity.

For four marks, choose section s(m)=i^{mₓ}j^{mᵧ}. Let g s(m)=z^{d(g,m)}s(gm). Associativity makes d a binary transport cocycle. Act on the even state by permutation and on the odd state with the additional sign (−1)^d. At a fixed marking the stabilizer is the center and the odd line detects z. Conversely any noncentral stabilizer element would square to z, impossible for a sign character seeing z. Thus four marks are necessary and sufficient under these hypotheses. The noncentral transfer permutes all four marks without fixed points, so its unmarked linear trace, also with parity inserted, vanishes. Its square is parity and cannot be evenly conjugated to the identity. For antiunitary elements only the real transport matrices are being traced, without an assertion of basis-independent complex antiunitary trace.

A relative test supplies an outgoing transport g at m and complementary h at gm returning to m. The product of odd signs is (−1)^{d(hg,m)}, independent of all local changes of section. Choosing h=g⁻¹ gives +1 and h=zg⁻¹ gives −1. The base path, even closure and endpoint coincide in these controls. Changing local odd conventions at vertices adds a graph coboundary to edge signs. On a connected component one can eliminate signs along a spanning tree, leaving one bit per independent cycle, |edges|−|vertices|+#components. This is precisely what a graph can retain with the stated marked transports. The degree-three residual in §6 requires higher composition data. Indeed restriction to a one-dimensional graph kills every degree-three class. These algebraic closures do not specify a spin-bordism sum or a laboratory readout.

## 8. Positive rays, the Pin correction, and the order-64 extension

Here the historical group E₀=⟨F,C | F⁴=C⁴=1, CFC⁻¹=F⁻¹⟩ replaces the group E of §6. It has order 16 with independent central R=F² and S=C². Quotient by RS gives Q₈, quotient by S gives the dihedral normal lift, and quotient by R gives C₂ × C₄. These maps keep the two signs separate until one chooses a quotient.

At the real diagonal of the ordered two-root domain the mean/difference coordinates transform with characters 0,b,a,a+b, for exchange a and conjugation b. Thus the full tangent w₁ vanishes, and multiplying the four line classes gives w₂=a²+ab+b². The spin lifts e₃e₄ and e₂e₄ in Cl(0,4) share one axis, anticommute, and both square to −1. Mapping those blades to J₁,J₂ gives a group isomorphism onto the first native plane lift. The even volume element squares to +1, commutes with both and conjugates vectors to their negatives. It can map independently to J₆. The isomorphism on generators follows from the relations and injectivity of the mask coordinates. It does not send a physical root pair or its history to a specific resident.

The normal characters a,a+b give w₁=b, w₂=a²+ab for Pin⁺ and w₂+w₁²=a²+ab+b² for Pin⁻. Subtracting the **Pin⁺** extension by a common-center sum leaves b², exactly the lift taking C to order four with exchange an independent involution. Pin⁻ instead gives zero in that sum. For E₀ the coordinates of Fⁱ Cʲ have a=i mod 2, b=j mod 2. The high bit r of i has δr=a²+ba, so δ(r+ab)=a²+ab where the ab inside the coboundary is the pointwise product. The high bit of j trivializes b². These identities justify the simultaneous extension and locate where choosing a physical parity interpretation enters. For the ordered complex root model the quotient conic in ℂP² has self-intersection four since its degree is two, giving the oriented L(4,1) normal link up to orientation. This geometric linking calculation alone supplies no choice of physical inversion on coefficients.

**Compute on the specified ray pair.** For the normal representation with coordinates (δ₁,δ₂), F acts by minus identity and C by conjugation. On positive rays the stabilizers of the real and imaginary axes are H={i even} and J={i≡j mod 2}. On projective lines both stabilizers are E₀. In particular projectivization loses the nappe motion on this base. This distinction is separate from the full tangent action on mean coordinates.

For either pair define P as the homotopy mapping cone pair for BH ⊔ BJ → BE₀, replacing both groups by E₀ for the projective case. With D_b coefficients twisted by conjugation, [archive_relative.py](archive_relative.py) computes

| Pair tested | H²(P,D_b) | H³(P,D_b) | H³(S¹ × P,D_b) |
|---|---|---|---|
| Positive rays | C₂² | C₄² | C₄² ⊕ C₂² |
| Projective axes | C₄ | C₄ ⊕ C₂ | C₄² ⊕ C₂ |

This settles the extension type for the positive-ray **pair and circle model**. Taking the pair to model all relative geometric data requires the excision and product hypotheses in v6 WilsonLift. For instance a whole normal circle has generic arcs with stabilizer ⟨R,S⟩ as well as the two special orbits. A construction keeping those arcs must supply its own reduction. The projective control changes the stabilizers in this same pair model. Neither calculation asserts a global topological equivalence to an unstated ambient space.

Proof of the replay. In degree n take normalized integral twisted bar chains on E₀ plus degree n−1 chains on the two subgroups. The differential is (∂c+i₁h+i₂j,−∂h,−∂j), where the first face of a bar is weighted by (−1)ᵇ and degenerate terms are discarded. The cochains in question are the D dual of these integral chains. D is divisible, so the homology invariant factors give the cohomology factors. All three groups are finite 2-groups with b nontrivial. After inverting 2, averaging contracts positive degrees and even coinvariants vanish. Thus the mapping cone is rationally acyclic and has only 2-primary torsion. The torsion of coker ∂ₙ₊₁ equals that of Hₙ since im ∂ₙ is free. The rational rank of ∂ₙ₊₁ equals the chain rank minus the rank of ∂ₙ, starting at zero. Work modulo 8. Pivot on odd entries, normalize by their inverse and clear that coordinate. Each retained pivot is zero at all earlier pivots, so cleaning in insertion order terminates. Clear remaining even columns against the completed pivot list, divide the residual by two and repeat modulo 4 then 2. This is Smith elimination over the successive 2-power rings. For n=0,1,2,3 the resulting counts of factors (unit,2,4) are

```
positive    (1,0,0) (15,0,1) (221,2,0) (3248,0,2)
projective  (1,0,0) (15,1,0) (238,0,1) (3584,1,1)
```

Each triple sums to the independently computed rational rank. Thus there are no uncounted factors divisible by 8. The product with the untwisted circle splits the complex into two adjacent copies.

**Relative detector.** Use the v6 Klein chains K_H=[R|C]+[RC|R], K_J=[R|FC]+[F³C|R]. In the twisted bar complex they are cycles with

```
∂(−[F|F|C]+[F|F|FC]+[F|F²C|F²]) = K_H − K_J.
```

The replay checks the integral equality and the odd value of b∪r on each separate cap. No closed full-group twisted phase can separate these cycles. The *relative* prescription (b r_H/2,0) separates them. For a Wilson doublet with conjugation exchanging e,m and invariant f=e+m, the f-coordinate of a proposed lift of ε must have coboundary b∪ε. Hence the circle marking ε₃=ℓ∂(r_H,0) fails by the displayed witness crossed with the circle. On a family Γ×S¹×[0,1] using the central R along a graph class θ and the two ends in H,J, relative integration of ε₃ over the cylinder gives θ. Indeed ℓ integrates to one and the boundary difference is r_H(R)−0=1. The graph sees the sign and loses the higher test. In v6's two-sign convention the labels modulo simultaneous vertex changes are ([z₀],d=z₀+z₁). Reversal takes these to ([z₀+d],d), so compensation is possible precisely when [d]=0. The cylinder family gives z₀=z₁=θ. It does not trivialize the separate relative obstruction.

## 9. Source and prior-art ledger

The local links refer to the collection at [8617441](https://github.com/WILLxORxBILLY/obelisk-everything/tree/8617441ddff49afae8bb94cacc7b855b59668194). This ledger records source inspection and independent finite checks above. The [handoff](HANDOFF.md) distinguishes the historical core targets freshly rebuilt from the Analysis modules inspected as sources.

* [Foundations, §1](../joint-acquisition-frontier/QUATERNIONIC-FOUNDATIONS-20270102.md) records the earlier ChatGPT message links. Those message descriptions are secondary evidence here. The original private conversation was not independently recovered. The [v6 open register](../../2-core-and-proofs/20261222-repo-obelisk-v6/OPEN.md) explicitly treats the winding claim on positive rays as superseded and records the seam closure questions.
* In the [v6 bridges](../../2-core-and-proofs/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges), ConeSign, NappeChoice and NappeSpinLift give the tangent, linking and volume-element choices. BranchCharacters builds the map λ_C↦2ξ+γ_C, λ_F↦0 **as an input**. WilsonLift, WilsonChoice, LiftVariation, KleinBackgrounds and SeamClasses provide the relative chains, branch obstruction and edge gauge laws. In particular a fourth-order lift j→j+2λ changes the branch carry response by aλ² up to coboundary. On a closed three-manifold with w₁=b the Wu identity on aλ gives ∫aλ²=∫(a²+ab)λ. No equality with a physical fermion response follows without the lift and orientation data.
* In that same directory QuaternionClass and QuaternionFourClass supply the local cycles and nonzero blind laws. QuaternionResolution, QuaternionShaThree and QuaternionShaExact distinguish degree four on Q₈×C₂ from the three independent degree-three blind classes there. QuaternionBoundaries, QuaternionDomainWall, QuaternionSETBoundaries, QuaternionSandwich and OmegaExtension use additional boundary or swap constructions. QuaternionPartitionFunction and QuaternionStateSpace compute the example 40 versus 16 on S¹×S³/Q₈ under their stated dictionary. QuaternionFiveClass supplies the Tor chain rechecked here. QuaternionFieldAnomaly concerns finite group cohomology, with no deduction here of nonzero arithmetic inflation. [QuaternionSplit](../../2-core-and-proofs/20261222-repo-obelisk-v6/core/ObeliskV6/Forms/QuaternionSplit.lean) and LocalTomography distinguish field splitting from a specified real composite.
* [Analysis/Junction](../../2-core-and-proofs/20261222-repo-obelisk-v6/ObeliskV6/Analysis/Junction) includes Compensator (Kramers pair transfer), GateCochain (rank-two squares), CentralRank (marked covariance), SuperBimodule and QuaternionMarks. The seam group of order 32 contains Q₈ with centralizer C₄ and no embedding of Q₈×C₂. Its orientation character is y. Thus adding the independent t in §6 changes the model. [NonInvertibleCharge](../../2-core-and-proofs/20261222-repo-obelisk-v6/ObeliskV6/Analysis/Memory/NonInvertibleCharge.lean) and [CliffordQ8FusionJoin](../../2-core-and-proofs/20261222-repo-obelisk-v6/ObeliskV6/Analysis/Substrate/CliffordQ8FusionJoin.lean) give the ordinary spin and doubled-channel decompositions. [OperationalTransgression](../../2-core-and-proofs/20261222-repo-obelisk-v6/ObeliskV6/Analysis/Games/OperationalTransgression.lean) uses elementary abelian doubles, a different setting from E₀ and the relative cylinder.
* [Master III](https://github.com/WILLxORxBILLY/obelisk-everything/tree/f4b5190780121b9514441a9930b518e94a4ac40c/new/master-unification/recorder) supplies the conditional switch, [protected reference theorem](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f4b5190780121b9514441a9930b518e94a4ac40c/new/master-unification/recorder/PROTECTED.md) and [public return test](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f4b5190780121b9514441a9930b518e94a4ac40c/new/master-unification/recorder/return/RETURN.md). On the quartet 1,7,8,14 the minimum tagged reference flips every command. A return flag alone cannot recover the phase of the loop i²=z if two i commands are issued with that toggle rule. More generally a binary character on Q₈ kills z. Supplying a marked path and its complementary return gives the extra datum in §7. This comparison of algebraic information does not equate the switch's grade alphabet with the seam representation.
* Standard inputs include Brown, *Cohomology of Groups*, chs. III, VI–VII (bar resolutions, periodicity, subgroup filtrations), the Cartan and Bockstein formulas (Mosher–Tangora, *Cohomology Operations and Applications in Homotopy Theory*) and the standard quadratic identity for the Pontryagin square. For the broader context see Quillen, *The mod 2 cohomology rings of extra-special 2-groups and the spinor groups*, Math. Ann. 194 (1971), and Aasen–Lake–Walker, [Fermion condensation and super pivotal categories](https://arxiv.org/abs/1709.01941). The argument above uses explicit low-degree calculations, without a priority or exhaustive literature claim.
