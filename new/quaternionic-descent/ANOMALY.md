# All third classes, including twisted coefficients

Start with the [global sign formula](../joint-acquisition-frontier/QUATERNIONIC-GLOBAL-ANOMALY-20270102.md). Write G for its order-512 group, z for its central sign, V for G/⟨z⟩, and M for Q/Z with g acting by the sign of t(g). Every binary t factors through V, since z is a commutator. Use ordinary group cohomology. The kernel of simultaneous restriction to **all abelian subgroups** in degree three is

* exactly ⟨β⟩ ≅ C₂ for t=0,
* zero for every nonzero t.

Thus no nonzero local anomaly can be globally abelian blind with coefficients twisted by a nonzero **internal** character here. This leaves external symmetries and relative classes open. The result for t=0 dispenses with both the inflation hypothesis and the requirement to prescribe all 1,120 plane values. One nonzero plane suffices after imposing blindness. The proof combines standard spectral sequence arguments with binary certificates.

## Why no noninflated class escapes

Use the Lyndon–Hochschild–Serre filtration for ⟨z⟩ → G → V. Write Q for the homogeneous quadratic extension class in the polynomial ring H*(V;F₂). In total degree three, restriction to the centre removes the (0,3) edge for any blind class. The (1,2) piece vanishes since H²(C₂;M)=M/2M=0 for the trivial central action. The only obstruction to inflation left is (2,1). On the second page this is the space of quadratics P, with outgoing differential

    d₂ P = [PQ/2] in H⁴(V;M).

Indeed for mod-two coefficients the central character transgresses to Q by the central-coordinate coboundary. Multiply by P and use naturality under 1 ↦ 1/2, an isomorphism in fibre degree one even with t. There is no incoming differential at (2,1).

The twisted integral Bockstein reduced mod two on a polynomial U is DₜU = Sq¹U + tU. Lift a binary cochain to integers. Twisting changes its first coboundary term by −2t times that cochain on the tail. Division by two and reduction gives the formula. Sq¹ is the derivation taking X to X². The connecting map for M from rational coefficients on [U/2] gives this integral Bockstein before reduction. So d₂P=0 implies

    Q(Sq¹P + tP) = P Sq¹Q.

Q is irreducible since a product of linear forms has polar rank at most two. It cannot divide Sq¹Q. In hyperbolic coordinates Q=Σ xᵢyᵢ the only terms in Sq¹Q are xᵢ²yᵢ and xᵢyᵢ², while multiplying by a nonzero linear form creates a three-variable term with a unique complete pair from another index. Hence P=0 or Q. For t≠0, Dₜ(Q²)=tQ² excludes the latter. For t=0 restrict to the cyclic lift C₄ of any charged axis. There Q becomes X² on the quotient C₂ and gives a nonzero (2,1) class through infinity, since H⁴(C₂;Q/Z)=0 and no later differential can reach or leave this spot. Naturality contradicts blindness. This proves inflation without assuming a splitting of the filtration.

## The remaining 120 columns

In positive degree the twisted integral cohomology of V is killed by two. Choose coordinates where at most one factor acts by a sign and apply the split additive Künneth sequence to the tensor of cyclic integral cochain complexes (finite free in each degree). Each factor contributes only free degree zero or groups killed by two. Thus every degree-three M-class on V comes from a homogeneous binary cubic by taking halves, and the kernel there is the image of Dₜ on quadratics, by the coefficient exact sequence and surjectivity of the preceding half map. After inflation Q times every linear form also dies.

[anomaly.py](anomaly.py) constructs all 120 monomials with repetition. On a singular line in ker t it tests the pure coefficient. A totally singular plane splits in G and supplies an actual abelian subgroup. For t=0 on that plane the two mixed coefficients must agree, modulo D₀(xy). Otherwise take x=t on that plane and y complementary. The image of Dₓ on quadratics is spanned by x³ and xy². Thus x²y must vanish, and the y³ test was already included. The code enumerates 1,575 planes and pairs every test with every proposed relation. It checks transitivity on each nonzero type by closure under the original eight transvections, so only three representatives are needed.

| t=B(mask,–) | known zero columns, rank | necessary tests, rank | upper bound in bits |
|---|---:|---:|---:|
| 0 | 36 | 83 | 1 |
| 6 (singular) | 37 | 83 | 0 |
| 1 (charged) | 37 | 83 | 0 |

The ordinary β attains the one remaining bit by the published abelian restriction argument and eleven-term cycle, replayed in [pinned.log](pinned.log) and checked further in [archive.py](archive.py). In particular the ordinary sign cochain remains a cocycle with twisted coefficients but loses blindness. The x²y coefficient is one on ordered commuting singular masks (33,9) for t=B(6,–), and (24,33) for t=B(1,–). These are concrete counterexamples to carrying over the untwisted interpretation.

On any Q₈ where t is nonzero, take x=t and complete to x,y. The same Dₓ image together with (x²+xy+y²) times x,y spans **all** cubics. In particular the half cubic dies there. On Q₈ planes inside ker t its original cycle still detects it. No computation here identifies a physical time reversal with t, or an arithmetic or spin-bordism invariant with ordinary group cohomology.
