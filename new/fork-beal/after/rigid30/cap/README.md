# Two independent unreduced six-label blocks also force the full bill

[One-block theorem](../../fives26/zero/CAP.md) · [Mixed projection criterion](../../fives26/zero/MIXED.md) · [Inhabited slices](../../fives26/saturated/README.md) · [Switching representatives](../../shared28/PREFIX.md)

**Theorem.** Suppose a seven-product residual program on the two fives has one axis whose attained free-operand image includes a sum of a linear six-flat and two copies of the six labels in independent four-spaces, all through the chosen common anchor. Then that program is impossible. In fact it suffices to assume a corrected sign on the other axis vanishes at this mixed collision. There is no restriction on the decoder.

Choose coordinates on the quotient of the fourteen slots by that six-flat, writing the two four-spaces as E,F and the six labels in each as Γ={0,e₁,e₂,e₃,e₄,1111}. After any translation by an actual label to make that label zero, these six again have the stated form in suitable linear coordinates by the six-label relation. Let D be the sum of the six pair products on a four-space, B its alternating polar, with subscripts E,F as needed. Then D vanishes exactly on Γ and B is nonsingular.

By the [mixed collision argument](../../fives26/zero/MIXED.md) the other axis would give five independent choices of actual labels, with triples (xᵢ,yᵢ,fᵢ) in E × F × bits at site i. Each starts with (0,0,0). The x,y coordinates are free linear readings in local label coordinates. Each fᵢ is any odd-weight function. With capitals X,Y,H for their respective sums, one must have

    X ∈ Γ and Y ∈ Γ  ⇒  H = 0.                                      (1)

We prove this impossible. The proof also works whenever these hypotheses are supplied directly, including when the projected images span less than eight bits.

## 1. A projection must have deficient representatives

Let Vᵢ be the linear span of the actual pairs (xᵢ,yᵢ). On every subset I of sites the joint dimension is at least |I| by the occupied-slice theorem at (0,0), and the dimension of the second projections is at least |I|−2. Indeed if the latter bound fails, use those sites only with all others at zero. Modulo E the dimension is at most |I|−3, so in E plus their span the [one-block proof](../../fives26/zero/CAP.md) contradicts vanishing of H on Γ × {0}. The same holds exchanging projections.

Choose five generic representatives vᵢ ∈ Vᵢ over an infinite extension in characteristic two. They are independent and the two projections each have rank at least three. This uses the [linear representative criterion](../../force29/DEFECT.md), with two dummy dimensions for a projection, and simultaneous nonvanishing of minor polynomials. The two alternating forms B_E,B_F pull back to forms P,Q on the abstract five-dimensional space of combinations. We have

    P ∧ Q = 0.                                                       (2)

Indeed the mixed criterion with the product of the two eight-entry integer multisets on Γ × Γ has s=4 in dimension eight with five sites. Its top exterior tensor is the product of the two local polar bivectors. Pairing those bivectors against a pair of marks in each four-space by the volume gives B itself. In these coordinates the local bivector has all six off-diagonal coefficients one, since the six labels sum to zero and 1111 is the only one contributing both of any two coordinates. Taking complementary pairs preserves that matrix. Thus any nonzero coefficient of P ∧ Q on four distinct sites would provide the four required marks, contradicting 8<5+4. The identity is multilinear in representatives and therefore also holds over the extension.

Both projections cannot have rank four. In that case for a nonzero vector v in the line kernel of the first projection, contract (2) by v to obtain P ∧ ιᵥQ=0. Wedging with P is injective on one-forms, as is seen immediately in a basis with P=e₁e₂+e₃e₄. Hence v also lies in the radical of Q, precisely the kernel of the second projection by its surjectivity. This contradicts independence. Swap spaces so the second generic rank is three. The first projection may still have rank four.

## 2. The two residual sites

There is now a minimal set J of j sites whose second projections span U of dimension j−2, by the representative criterion with one dummy dimension. In particular 2≤j≤5. Choose any j−2 actual labels at distinct sites of J whose y coordinates form a basis of U. Such choices exist by the representative criterion with two dummy dimensions on J, then multilinear expansion in actual labels. Call the chosen sites pivots. For every u∈U write L(u), l(u) for the sum of the x and f values respectively at the basis labels representing u. Both maps are linear.

Keep sites outside J at zero. Use just the two remaining sites a,b of J freely. Switch each pivot between its selected label and zero to cancel their total y. The effective pairs at either remaining site are now

    zᵢ = xᵢ + L(yᵢ),   gᵢ = fᵢ + l(yᵢ).

Each gᵢ is odd with value zero at the starting label. **The spans of zₐ and zᵦ are mutually perpendicular for B_E.** To verify this for every pivot choice, first take generic representatives at all five sites and the same pivot indices. The y pivot columns span U. In the abstract space of combinations, the two residual representatives yield vectors v,w with y projection zero after pivot subtraction. The y rank is three, so Q is nonzero by nonsingularity on F (a totally isotropic space has dimension at most two). Evaluating (2) on v,w and any pair with Q value one yields P(v,w)=0. Clear the pivot determinant and specialize to any independent binary pivot choices and any residual labels. This argument does not require the chosen binary labels themselves to have y rank three.

By (1), gₐ and gᵦ sum to zero whenever D(zₐ)=D(zᵦ), using perpendicularity. At zero D each g vanishes by fixing the other label at zero. Both have at least one value one by oddness. Comparing these with every label of D value one gives

    gᵢ = D(zᵢ)  for i=a,b.

The pullbacks are odd, so B_E is nonzero on both spans (otherwise D restricts linearly). By mutual perpendicularity they must be complementary nonsingular planes. Both planes are covered in full. If any position in a binary plane were missed, D on its remaining positions could be extended affinely, contradicting oddness on the six labels. Thus the corrected E sum ranges over every point of E and the corrected sign is exactly D of that sum.

## 3. No nonzero vector in U can have a fixed pivot lift

We claim that for every nonzero t∈U the pair (L(t),l(t)) varies with the pivot choices. Suppose instead it is constant. Subtract linear maps of y having those constant values on t from the x and f readings on J. This keeps all constraints on tuples in J with Y=0, preserves oddness, and leaves the corrected residual pairs of Section 2 unchanged. Now every pivot lift of t has zero x and f values.

Take one pivot basis and drop a member occurring in the representation of t. The other j−3 choices span a hyperplane U′ complementary to t. On the three remaining sites suppress components in U′ by switching these j−3 pivots, so the new y values are bt with b a single bit. Every label with b=1 has x=f=0 after suppression. Indeed it extends the j−3 pivots to a basis and the representation of t uses that label. At least one site has b=1 available. Call such a site active. Whenever an active site supplies the final pivot, the remaining two sites have precisely their now-suppressed x and f readings for the corrected pairs of Section 2, since that final pivot changes neither reading. These operations preserve the oddness of the individual signs by linearity of the switching maps in the free y coordinates.

If there is just one active site, the other two sites range over complementary planes with sign D on their sum. Any b=0 label at the active site adds a fixed (a,h) to that sum and sign. By (1) we must have D(z+a)=h for every z in Γ. The values there are D(a)+B_E(z,a). As Γ affinely spans E, this forces a=h=0. The active site's b=1 labels also have f=0, contradicting its oddness.

If at least two sites are active, use each of those two as final pivot in turn. The third site spans a nonsingular plane Q, so the two active sites both span the same complementary plane P. Each of the three sites ranges over its plane and has sign D. Each nonzero vector is attained at b=0 because all b=1 labels give x=0. Choose a,a′ in P with B_E(a,a′)=1, and c in Q with D(c)=D(a+a′), possible since D on Q is nonconstant and vanishes at zero. Use b=0 at all three. Their sum belongs to Γ, but their sign sum is one, violating (1). This proves the claim.

## 4. Apply the claim at every outside tuple

Fix any tuple outside J contributing (x,y,h). If y+t∈Γ for t∈U, switch the pivots to reach that total y+t while varying the residual sites freely. By Section 2, the resulting triples range over

    (x+L(t)+w, y+t, h+l(t)+D(w))   for every w∈E.

Once again constancy on Γ implies x=L(t) and h=l(t). This holds for every pivot choice, so by Section 3 necessarily t=0, and x=h=0. In particular using the outside zero tuple gives U∩Γ={0}. Thus dim U≤2 since a three-space cannot have D equal to the nonzero indicator of degree three.

* If dim U=2, Γ projects onto all of F/U. Each of the three nonzero differences in U occurs once among six labels. The four cosets cannot have fewer than four nonempty parts unless all three occupied parts have size two (count the pairs inside parts). That case is impossible since one part contains only zero. Thus the remaining single site's f is always zero.
* If dim U=1, write U=⟨v⟩ with D(v)=1. On the single test B_F(y,v)=0 exactly one of y and y+v lies in Γ, so the two remaining sites have sign sum zero there. This contradicts the occupied-slice bound.
* If dim U=0, the three remaining sites have sign sum zero whenever y∈Γ, contrary to the one-block proof in dimension four.

These exhaust the cases. The proof uses exact pairings and actual switches at chosen labels. The infinite extension supplies rank witnesses for multilinear identities only.

## 5. Overlap extension and replay

The [overlap theorem](Overlap.md) treats intersecting four-spaces when the chosen anchor has odd presentation count. It reduces the question to degree at most three on the residue. In particular for any singleton coarsening, a seventh-product extension at the unambiguous anchor requires at least three sites with both directions of their triple retained.

[Cap.lean](Cap.lean) checks the two residual sign equations, the switched affine factor, the final contradiction on complementary planes and the forbidden pair. [check.py](check.py) tests every pair of binary rank-four alternating forms on five slots, every line and plane identification between embedded four-spaces, and all shifts of the line quotients. [Log](check.log) · [Data](cases.json). The proofs over the extension field and the structural classifications are written. The native [Residue.obl](Residue.obl) control evaluates all 216 actual assignments to three sites in the residual model. The local values are supplied as corrected six-label images 0,0,0,a,b,a+b with their quadratic sign, for a,b spanning a nonsingular plane. Such columns are free in the six-cell quotient by their even parity. Their signs are odd and represent an allowed correction. Two independent sites on complementary planes answer by the sum grade. Repeating the first plane splits the formerly sufficient sum, with 18 actual violations on Γ. There are four original judgments and four opposite-polarity controls. This local check receives the corrected values, without treating them as free signs in the charged circuit.

Run in this folder with Lean 4.36 and the prior Rust evaluator.

    lean -DwarningAsError=true Cap.lean | diff -u lean.log -
    python3 -IB check.py "$BIN" | diff -u check.log -
