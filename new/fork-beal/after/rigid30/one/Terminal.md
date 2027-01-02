# Four terminal gates and the opposite answer

[The collision on all lines](../../dual27/FULL.md) · [The first independent opposite coefficient](../../shared28/PREFIX.md) · [Projection and spectra](README.md) · [Five-product rigidity](../../price25/derivative/EQUALITY.md)

**Claim.** Under the 4,453 hypothesis there is no active line with rank eleven, one coupled pair and an error-free h=0 section in the normalized coordinates of [the one-pair analysis](README.md). The proof allows arbitrary earlier masks. It never requires a decoder on unoccupied words to be correct.

## 1. The eight terminal slots

By [the one-pair analysis](README.md) only the pair varies h. Write T=(Z,h), and S for the three independent singleton pairs of bits. All occupied T occur with every S. The six products decode Q(S)+F(Z) up to an affine correction on that support. By [Report 29](../../force29/Eleven.md#3-separate-the-variables-before-toggling-the-extra-bit) there are two internal gates i,j depending only on T and four terminals. Indeed the proof there of purity of i,j uses only the h=0 equality through the comparison of mixed cubics. It uses an active singleton only afterwards. All four terminals occur in the answer. The terminal operands are affine in S,T,i,j. Constants, factor swaps and XORing two factors modify an output by at most an available affine term and transport to the opposite line with the same masks.

Take the eight terminal operands as coordinates of W with the alternating polar B of the sum of its four pair products. Their S-linear image V is a nonsingular six-space, by restriction at any T. Write D=V⊥, a nonsingular plane. The operands have the form

    v(S) + d(T),       v an isomorphism onto V,   d(T) in D,

after translating by a fixed constant. Indeed, comparing answers at two occupied T shows the cross linear form on V is zero. Constants only add affine terms in the formal wires. Moreover if i,j are unnested their two coefficient vectors in these eight slots span D. To see this, on h=0 the functions i,j are independent modulo affine since otherwise the answer has degree at most three. Thus their coefficient vectors lie in D. For unnested i,j they must pair nontrivially, because the quartic requires the term ij. In the nested case write j=Y(i+L), with Y,L affine. In principle j times a raw form can supply the quartic even without ij. We treat that possibility below.

More precisely, the **variation** of d(T) spans D, even in the nested case. If it lay in a line, the terminal sum at S=0 would be affine in a single Boolean reading of T,i,j and hence of degree at most three on h=0, impossible. The rank-two conclusion about the two coefficient vectors individually is needed below only when i,j are unnested, where it holds by the preceding quartic argument. No conclusion about their independence as vectors in the nested case is used.

## 2. The seventh gate as an equation

Choose the first column with a nonzero independent opposite coefficient on anchors with the three singleton values unambiguous and the paired labels unrestricted, as in [PREFIX](../../shared28/PREFIX.md). Such a column exists by the full bank. Fix one such anchor. After subtracting previous masks and free terms we have

    U L = C

on the active line. Here U,L are the last two operands, and C is an affine combination of the six gates and free forms. The corrected expression UL+C gives the hard sign modulo free on the opposite line. All masks are the same on both lines. XORing the two operands into one another changes the product by one operand, absorbed into C. Adding a constant works the same way.

At each singleton choose the affine rule for the two extra raw slots matching the three unambiguous values. If the triple differences there have rank at most one, this selection is legal for all four words by the six-label parity. If they have rank two the three triple values omit precisely this affine selection. Only one singleton can have rank two. Indeed a second nonzero variation at a different singleton would give a mixed difference one in UL at four actual inputs, while C has zero mixed difference, since the prefix is fixed. Use the individual paired labels freely throughout. On the selected affine section U,L,C are sums of terminal subsets, affine functions of S, and functions of the paired labels. Their masks will be denoted by a,b,c, respectively, in binary four-space. For a mask a, let Pₐ be the polar on V of the corresponding terminal sum. Its support means the image in V* of its alternating matrix.

We prove that a,b,c together touch at most two terminal gates. One elementary fact will be useful. If every mask in their linear span has polar rank at most two, then every such mask has weight at most two. Indeed its complement must supply at least rank four. A binary subspace of four-bit masks with maximum weight two either uses at most two positions or consists of the three pair masks on three positions and zero. To see this, two pairs must intersect, a singleton outside a pair is impossible and the third pair is their XOR.

## 3. An exceptional triple

When one triple omits the section value, vary its three legal values at the fixed singleton word. For each fixed setting of the others UL+C, as a polynomial in the two varying raw bits, has top term their product. Absorb a linear correction in these bits into shifts of the two factors. This is legitimate since the variation has rank two, and the free correction is affine in the raw slots on the active line by the attained-differences argument of PREFIX. The function vanishes on all three legal values and hence equals one at the missing point. Therefore at the section value on that triple U,L,C are constants, independent of the other two singleton words and paired labels.

Let X be the four-space in V of variations of those two other singleton pairs. It is nonsingular. Every selected mask has zero polar restricted to X and zero mixed pairing of X with D by the spanning property of d. Hence every mask in their span has weight at most two, since its complement supplies rank four on X. In the three-pair exception the three individual pair polars on X would coincide. They have to be nonzero of rank two since their sum together with the fourth supplies rank four. Thus the X projection to each of the three coordinate planes is onto, with the same kernel. Their joint image is the graph of three isomorphisms from a plane, and the projection to the fourth plane is independent and onto by dimension. The mixed equality with D makes the three projections of any vector of D obey the same graph relations, by nonsingularity on each coordinate plane. Their sum pairing against X is three times one common pairing. The fourth plane is independent on X, so orthogonality to X forces all four projections of D to vanish. This is impossible.

## 4. Ordinary sections

Now all chosen singleton sections are legal. For every ordered pair of coupled labels the identity UL=C holds on the six-space V. Its quartic coefficient gives Pₐ ∧ Pᵦ=0.

In fact the two polars must be dependent. Let A and B′ be their **unrestricted** alternating forms on the eight terminal slots, the sums of the coordinate plane volumes selected by the masks a,b. Put Ω=A ∧ B′. Compare the cubic identity on V at any two choices of the paired labels. The affine S-linear coefficients of the free readings are unchanged, and the common change d in terminal offsets gives the following equation by subtracting the two products.

    (ι_d Ω)|V = (ι_d A)|V ∧ Pᵦ + Pₐ ∧ (ι_d B′)|V = 0.

This holds for all d in D since the differences span D. The quartic equation already gives Ω|V=0. In a basis adapted to V ⊕ D this says every monomial of Ω contains both D dual directions. Hence **every form annihilating V wedges to zero with Ω**.

But Ω is a sum of products of two distinct coordinate plane volumes, with an edge between positions r,s whenever the two columns (aᵣ,bᵣ) and (aₛ,bₛ) are independent. A one-form wedging to zero with this sum has support only on positions belonging to **every** edge. Indeed each surviving degree-five monomial uniquely specifies its two complete coordinate planes and its remaining individual bit. With no edges the masks are dependent already. With a unique common vertex, the two-dimensional annihilator of V is exactly its coordinate plane, and restriction leaves no edges, hence dependent forms. With just one edge the two forms are supported on its two planes, and V projects to a two-space there because its annihilator lies in those four coordinates. On a two-space all alternating forms are dependent. No other edge pattern admits the required two-dimensional annihilator.

Arrange Pᵦ=0 by a factor change. Then L is affine in S at each paired input. If Pₐ=0 then P𝚌 has rank at most two immediately. Otherwise, wherever L has a nonzero linear part the cubic identity forces Pₐ divisible by that linear form, hence rank two. On that slice P𝚌 and P𝚌+Pₐ are divisible by the same form. This follows by writing U as its product term involving the form plus an affine summand. All these supports lie in a common space of dimension at most three.

If instead L is constant in S at every paired input, with Pₐ nonzero, that constant cannot vary since P𝚌=L Pₐ with both polars fixed. Say it is t. Then L+t and C+tU vanish on the whole chosen section. Their gate masks must be zero. Indeed the gate values only depend on the singleton quotient and the paired labels, and the free contributions on the affine singleton sections extend to free forms on the full active line. Thus a nonzero mask would violate independence of the six gates modulo free there. On the opposite line L+t is now free and zero at the common anchor, and C+tU is free. The inhabited test L+t=0 makes the hard answer free, impossible by [the slice theorem](../../fives26/saturated/README.md).

In the dependent case with Pₐ=Pᵦ=0 use the space supporting P𝚌 alone. In all cases left, every mask in the span has polar supported on a common space of dimension at most three. In the three-pair exception the three individual polar maps coincide on its annihilator. If the common map there is zero the total rank is at most three plus two. If nonzero the three individual rank-two supports share a nonzero one-form, so their sum is divisible by that form and has rank at most two. Adding the fourth cannot supply rank six. This finishes the two-terminal bound.

## 5. Using the two-terminal bound

The opposite answer now uses only i,j, at most two terminals and the seventh product. Fewer than five gates are impossible. With exactly five every earlier-product mask in this computation must vanish by [rigidity](../../price25/derivative/EQUALITY.md). Consequently i,j are unnested, the selected two terminals have no i,j coefficients, and U,L are free. In particular the two terminals must both occur in C.

By §1 the four slots of these two terminals vanish on the entire plane D when viewed as coordinate forms. Their projections on V are therefore independent, so P𝚌 has rank four. This is impossible when U,L are free on an ordinary section. In the exceptional-triple case the section equation is UL+C equal to the indicator that the exceptional singleton has its triple value, by §3. On the section U,L are affine in S at each fixed paired input and constant on that triple. Their S linear parts thus lie in the plane of the exceptional singleton. The same plane supports the polar of its triple indicator, again giving rank at most two for P𝚌.


## 6. Scope and replay

Unlike the moving-anchor reduction in [the main rank-eleven proof](../Eleven.md), this exclusion needs just **one fixed crossing** on which the opposite answer is attained and the three singleton anchors are unambiguous. It also requires the error-free h=0 hypothesis. The second decoder in [Pair.obl](Pair.obl) is a positive control for the latter condition. The first shows why this particular hypothesis must be declared.

The alternating-form argument is written. [Hyper.lean](Hyper.lean) checks the three-residual-value identity in §3. [phase.py](phase.py) audits the coordinate volume calculation via a finite expansion at four terminal pairs, including the reversal where one ignores the change of cubic coefficient.
