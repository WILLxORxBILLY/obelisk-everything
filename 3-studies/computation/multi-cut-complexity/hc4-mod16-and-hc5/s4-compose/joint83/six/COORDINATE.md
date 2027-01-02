# Six independent coordinate forms

The inputs are the 6,742 rank-six rows of ../pass83.txt and the projections ../pro.out. These are labelled assignments of six coordinate forms and the directed table, reduced by witness symmetry. The ten patterns can also take arbitrary independent linear forms. Excluding these assignments leaves those general embeddings open.

The conditional identities in RESULT.md reject all 6,742. With exact conditional mass and first moments, 4,212 fail before second moments, 2,486 fail with quadratic tests on second moments and 44 with higher tests. These counts alone do not bound the raw degree used.

## Restrict the source information

Let Rᵢ denote the span of degree at most i in the six raw directions, viewed as functions of the centered operands w. The change of variables is a permutation. Its centering only needs moments through degree three. Through degree d = 4 or 5, p is known modulo R₅₋d and each S column modulo R₆₋d. Indeed the orthogonal complement of Rᵢ is R₅₋ᵢ by degree and dimension. Test Q only on m in R_{d−2} annihilating Y. A degree-four raw parity query is accessible from Walsh/2 modulo 32 by a fourth finite difference with coefficient 16 over the integers.

For d=4, use the following safe relaxation before enumerating unknowns. Every ambiguity in p lies in V plus the three centered pair products, since every raw direction in this chart is an affine combination of the six operands and earlier products. For fixed a the ambiguity in p therefore has the form Σ λᵢ aᵢ + v for v in V. Transport every mass solution by adding constants λᵢ to the complementary B readings and v to T. Each Cᵢ then changes only by a constant. In the first equation, take the original Y columns and allow independent slack R₂ + R₁V. Further require m orthogonal to R₁VV. This ensures that changing p and the corresponding first-column slack does not change the m-contracted second discrepancy, since R₂V might not be silent but the R₂ component is the uncertainty in S itself. More explicitly the true S is YH plus a term in R₁V plus constants times V, so every pairing with mV equals the pairing of YH with mV. R₂ is used only when comparing that true S against the observed S. This justifies substituting YH for S in the contracted Gram computation. All columns H use one set of pair and triple parameters. The Gram obstruction is the one in RESULT.md.

For rows surviving this relaxation, tight6.py enumerates all 128 (respectively two) candidate p words at d=4 (respectively 5), solves the mass system for each, allows the exact slack R₆₋d in the first readings, and substitutes each lifted YH for the exact S in the contracted Gram test. This proves sufficient orders for rejection. It does not establish that every degree-four argument fails on the 134 rows where this calculation uses degree five.

| Pattern | Through degree four | At degree five | Total |
|---|---:|---:|---:|
| 50 | 1008 | 0 | 1008 |
| 51 | 684 | 0 | 684 |
| 52 | 684 | 0 | 684 |
| 53 | 680 | 24 | 704 |
| 54 | 592 | 16 | 608 |
| 104 | 684 | 0 | 684 |
| 105 | 456 | 20 | 476 |
| 106 | 568 | 32 | 600 |
| 107 | 696 | 10 | 706 |
| 108 | 556 | 32 | 588 |
| Total | 6608 | 134 | 6742 |

## Last two directed assignments

The two rows with pattern 105 and codes 4030 and 4075 merely exchange gates two and three. The sorted raw labels are (2,3,5,11,12,16). In the first order the actual gates use (11,3), (2+y,16), (5+y,12), where y=z₁₁z₃ and numbers denote raw z coordinates. E y=1. Center both uses of y. With V denoting the six centered operand masks and one, take a,b,c from alphas with zero constant offsets. Write G=(bc,ca,ab). In the expansion of the true mass, absorbing the three constant offsets into pair and triple coefficients gives

    p + abc = Σ aᵢ Hᵢ + L + Σ κᵢ Gᵢ,    Hᵢ,L in V.

The 31 columns Z are aV,bV,cV,V,G. The first profile must belong to

    pV + aV + bV + cV + V + Σ (Gᵢ + Hᵢ)V.

Indeed restoring the constant offsets changes Hᵢ only by constants and changes Gᵢ by affine combinations of a,b,c and one, already represented. Define

    m = z₅ (1+z₃) [1+(z₁₁+z₁₂)(1+z₁₆)+z₂z₁₆].

The 64-cell words in sorted raw order are m=0x1010101030000030, p=0x62a0a0204c000000 and S₂₅=0xc240800020600000. Last.lean checks m kills the first five spaces and m·S₂₅=1. It also checks 21 dual masks dᵢⱼ. Each dᵢⱼ applied to Z selects precisely the coefficient functional (m Vⱼ)·Hᵢ and applied to p+abc equals (m Vⱼ)·Gᵢ. Therefore m kills all three remaining spaces too, an impossibility. Each d has even weight and m kills V, so complementing all 64 cells of p preserves the certificate. Only fifth raw moments are required. The 16-witness projection is separately recomputed in certify105.py. The deduction from the circuit model and the aggregate counts are outside Lean.

## Counterfactual and exact cost of recovering this test

Flip the target on the affine five-flat defined by

    z₂ + z₃ = 1,   z₂ + z₅ + z₁₁ + z₁₆ = 1,

with z₂₅ free and all coordinates outside {2,3,5,11,12,16,25} fixed to one. The target is one on the whole flat, checked at all 32 points. The difference in Walsh/2 is a signed sum of characters on this flat, hence 0 or ±32 at every frequency. This leaves the full mod-32 record unchanged. Both first profiles are repaired. In fact p stays fixed, only S₂₅ changes, and it changes by 0x4224422424422442. Now m·S₂₅=0. The altered target still fails the higher Gram test with rank two, so it is not a circuit witness.

On these two targets the predicate E[m z₂₅] has exact repair cost one bit. Last.lean checks their different values, uses Obelisk recovery to prove impossibility for any record identifying them and checks the attaining decoder after adjoining the predicate. The collision of Walsh records follows from the flat sum above. This rules out recovering this particular predicate from mod-32 data.

## Replay

Use PYTHONDONTWRITEBYTECODE=1 and python3.12 on batch6.py, fast6.py, tight6.py and counter105.py in that order, redirecting their outputs to all6.log, fast6.log, tight6.log and counter105.log respectively. Then run bash ../../check.sh Last last.log. Only the stated finite identities and collision theorem in Last.lean are kernel checked.
