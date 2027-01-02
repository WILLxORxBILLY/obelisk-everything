# Two overlapping blocks at an unambiguous anchor

[Independent blocks](README.md) · [Probe rank](../../price25/derivative/PROBES.md)

Keep the hypotheses of the [independent theorem](README.md), except that the two embedded four-spaces in the quotient by the six-flat now intersect in dimension δ=1 or 2. Assume the common anchor has an odd number of presentations as a sum of two labels in the quotient (one suffices). **Again seven products are impossible, even allowing any decoder of that layout.**

## 1. The test polynomial

The summed four-spaces form R=(E ⊕ F)/K inside the eight-dimensional quotient, with dim K=δ and both projections of K injective. Write C on R for the parity of the number of presentations by Γ × Γ. Equivalently sum the polynomial (1+D_E)(1+D_F) along the K cosets. Each successive sum over a kernel direction lowers degree by at least one, by taking a Boolean difference. Thus C has degree at most 4−δ. We have C(0)=1 by hypothesis, and C=1 implies actual attainment. The converse need not hold.

Suppress the ≤δ directions outside R by switching at δ sites of the opposite axis. Greedily take actual labels from distinct sites with independent outside projections until no more are available. All labels at every unused site project into their span. Set any further sites to zero to reserve exactly δ sites, then switch between the selected labels and zero to cancel the outside sum. This leaves n=5−δ independent sites of free images yᵢ in R. Their signs fᵢ are still odd since switching modifies them by free readings. All contributions vanish at the anchor. The [mixed collision argument](../../fives26/zero/MIXED.md) says

    H = Σ fᵢ = 0 whenever Y = Σ yᵢ is an actual sum of two labels.

In particular HC(Y)=0. We will use the following two consequences of this vanishing on the six labels at every site.

## 2. A polynomial supported on an answer

In products of local functions, give constants degree zero, four independent local free bits degree one and the corrected local sign degree two. At a single site these six functions form a basis by parity and independence. Their products across sites give the tensor basis. This filtration respects multiplication since any local function has degree at most two. In particular a polynomial of degree d in free readings has degree at most d here. In the highest permitted degree, multiplying by H sends a term to the sum of all terms obtained by replacing one of its constant positions with the local sign. Positions already bearing a free bit or sign cannot reach that degree.

For n=3, a function c of degree at most two with Hc=0 has the form c=λ(1+H), λ a scalar. Indeed any two-site free cross term must vanish by comparing the coefficient after inserting the sign at the remaining site. The three pure sign coefficients are equal by comparing the two-sign terms. Subtract their common contribution times 1+H, which H kills by idempotence. A residual term containing a single free bit is impossible by inserting a sign at another site, and no nonzero constant is killed by H.

For n=4, a function c of degree at most three with Hc=0 has the form c=g(1+H) with g free affine. A term bearing three free bits is killed by comparing the coefficient with the remaining position filled by a sign. For each free bit the coefficients pairing it with each possible sign must agree, by comparing that bit times two signs. Subtracting all those free bits with their coefficients times 1+H leaves degree at most two. Now use the previous argument, where any third position suffices.

## 3. Two shared directions

Here n=3, dim R=6. Section 2 and C(0)=1 give C(Y)=1+H. The probe rank bound requires the joint linear map of the three sites to have rank at least six. At equality every word of R occurs by [equality](../../price25/derivative/EQUALITY.md). Thus every actual sum of two labels must have C=1 by the original collision condition.

This is impossible. For each of the three nonzero kernel vectors, exactly four ordered pairs on Γ × Γ have that difference, since each nonzero local difference occurs for just one unordered pair. There are twelve ordered distinct collisions in total. Were all nonempty multiplicities odd, they would have to include exactly two triples, since each coset has size at most four. Yet a triple in one coset uses every nonzero kernel vector as an unordered difference. On either local side its three labels are fixed by those differences. The matching between the two triples of local labels is unique since each of the three edges specifies a matched edge on the other side, so their common endpoints specify the matched vertices. There is at most one triple. Thus an actual sum has even multiplicity.

## 4. One shared direction

Here n=4, dim R=7. Section 2 gives C(Y)=g(1+H), g free affine with g(0)=1. If g is constant then H is recovered with only seven readings, contradicting the bound eight. Take a site and two actual labels on it where g changes. Their images differ by d ∈ R. Their local signs differ by a constant bit. Subtract the two equations for C. On the remaining three sites, the difference of C at those two input words equals the three-site sign plus a free correction. Indeed with the first value of g denoted by b and the two local signs by p,q, their sum of expressions is

    b(1+H_rest+p) + (b+1)(1+H_rest+q) = 1+H_rest+q+b(p+q).

This difference of C factors through R/⟨d⟩. Also d is nonzero since the three-site sign cannot be free. The quotient has dimension six, so equality in the probe bound requires **all** its words to be attained by these three sites, even after translation by the fixed first label. In every d-pair at least one C value must be zero since one choice of g is zero.

In fact the odd support of C meets its translate by every d. Rebase each local set to put an endpoint of the shared difference at the origin, making the shared vector e₁. The resulting translation on R preserves the claim. Project Γ along e₁. There is a doubled zero and four simple points forming an affine plane in binary three-space not through zero. Call their common nonzero linear colour one. The other three points have colour zero and are absent. A sum of two projected labels retains one common height bit, the XOR of chosen lifts. At two simple points exactly one height has C=1. At one simple point and the doubled zero both heights have C=1. Consider the colours of the two projected parts of d.

* For two ones, use a simple point on the first side and doubled zero on the second, translating to doubled zero and a simple point. Both height choices work.
* For two zeroes, use a simple point on each side, staying among simple points. The lift on each plane is a nonaffine function on two bits, since the four lifted labels have XOR e₁. A nonzero shift within either plane therefore gives a balanced height difference. One can arrange any required total height change if at least one projected shift is nonzero. For zero projected shift use a simple point and doubled zero.
* For a single one, use doubled zero on that side and any simple point on the other. The translate gives two simple points, so choose the initial height to meet the required final one.

This contradicts the quotient conclusion and finishes both overlaps. These arguments concern images of actual summands, not recovery from a formal ambient cube with unoccupied words filled by a postulate.

## 5. A consequence for selected singleton layouts

Suppose the entire fourteen-slot map on the fixed axis contains a linear coarsening to five independent optimal singleton pairs. On the triple fibre of each pair let rᵢ be the rank of the differences of the remaining readings. Each unambiguous pair has an actual label giving it. Choose an anchor with all five pairs unambiguous.

When rᵢ≤1, an affine section of the local plane through that anchor is available. Indeed match the three unambiguous values. The forced value at the triple is the XOR of its three actual vectors, by the six-label relation. It belongs to the triple because the latter lies on at most an affine line. When rᵢ=2 the entire six-label block embeds injectively in its four-space, and the two-dimensional kernel of its pair projection is its triple-difference plane.

If at most two sites have rᵢ=2, **no saving program exists at this anchor**. Zero such sites give the ten-flat test. One gives [one block plus an eight-flat](../../fives26/zero/CAP.md). For two, take the six-flat from the other three sections. Each of the two four-spaces stays injective in the quotient by that flat, because the five pair projections are independent. Any overlap is confined to their two triple-difference planes. Each nonzero triple difference has its unique pair of labels inside the triple. Since the chosen anchor uses only unambiguous labels it has just one presentation. Thus the independent theorem or the overlap theorem applies.

For a fixed active line of the full bank having a singleton coarsening of its six-gate prefix, the seventh raw pair may come from the first later product supplying the opposite answer at that particular anchor, as in the [moving-anchor proof](../../shared28/PREFIX.md). The coarsening is retained when those two raw slots are appended. Consequently that extension must involve **at least three full sites**. The assertion is about the actual fourteen readings at that anchor. It does not assign a common seventh gate to different anchors.
