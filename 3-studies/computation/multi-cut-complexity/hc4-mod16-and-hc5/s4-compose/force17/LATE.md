# At least 29 ANDs for the nonpivotal promise

**Theorem.** Take the complete S₄ sign template in centered coordinates z (one means absence of the clause). Remove coordinate 24. On the other 31 coordinates write F₀ and F₁ for the two restrictions. Any total Boolean g agreeing with F₀ wherever F₀=F₁ needs at least 29 two-input ANDs with arbitrary affine operations, constants, fan-out and cancellation. Its minimum possible degree is exactly 28, as checked in pivot.py. The cost bound is a written proof with a finite coefficient calculation. Attainment at cost 29 is open.

The argument uses two independent triples, not three-bit approximations to the rest of the input. The triple projections below are actual coordinates. Every other bit remains available at every gate.

## 1. Nine forced rows

The two surviving-witness terms that involve z₂₄ have other coordinates I=(0,8,16) and J=(1,9,17). Set one bit from each triple to zero. On every such face F₀=F₁. Put Pᵢ=1+z_{Iᵢ} and Qⱼ=1+z_{Jⱼ}. Here E is the GF(2) sum over the whole 31-cube, not normalized expectation. Direct expansion gives E gPᵢQⱼ=0 on all nine faces. The 31-vector E gPᵢQⱼ z is the following matrix of supports.

| I / J | 1 | 9 | 17 |
|---|---|---|---|
| 0 | 28 | 16,17,31 | 8,9,31 |
| 8 | 16,17,31 | 26 | 0,1,31 |
| 16 | 8,9,31 | 0,1,31 | 25 |

To reproduce the calculation, expand the OR of the 14 remaining four-variable terms as 1 + ∏(1+term) over the Boolean ring. On each face take the full coefficient of the 29 free variables (zero). For each free k take that coefficient plus the one omitting k. This gives the displayed vector by summing monomials. restriction.py performs these lookups. An independent check in verifyfaces.py uses inclusion-exclusion directly on the surviving witnesses of each face.

For p,q in GF(2)³ take the linear combinations P(p), Q(q). Write B(p,q)=E gP(p)Q(q) z. The six distinct vectors in the table are independent by inspection. In their ordered basis B has coordinates

    (p₁q₁,p₂q₂,p₃q₃, p₂q₃+p₃q₂,p₁q₃+p₃q₁,p₁q₂+p₂q₁).

These are exactly the coefficients of the product of two linear forms in the ordinary polynomial ring, without imposing idempotence. Nonzero inputs give a nonzero B and fixing either nonzero argument gives an injective linear map. The I and J projections of every B are equal, both the last three entries of the display. In particular B(p,p) is nonzero for nonzero p and has zero projection.

For two two-dimensional spaces of p and q, the span of all B(p,q) has dimension at least three. For equal spaces use the three products of two basis forms including their squares. For distinct spaces choose basis forms a,b,c with spaces spanned by a,b and a,c. The four products a²,ab,ac,bc are independent. Equivalently, restrictions.py checks all 49 plane pairs.

## 2. The common kernel of the circuit readings

Suppose 28 gates suffice, padding with unused gates if necessary. Introduce a formal variable yᵢ for each gate. Its operands Lᵢ,Rᵢ and the output readout G are affine in the 59 variables (z,y), with operands using only earlier gates. Over GF(2) we have the exact graph identity

    E g(z) h(z) = Σ_{z,y} G(z,y) h(z) ∏ᵢ (1+yᵢ+LᵢRᵢ).

For each z exactly one y survives, by forward evaluation. No bound on reuse has entered.

The 57 linear parts of Lᵢ,Rᵢ,G have a common kernel W of dimension at least two. Let U be any two-plane in W. Denote its projections onto the raw 31 coordinates by π and onto I,J by α,β respectively. All ranks in what follows are on the indicated space.

**Plane constraint.** If p annihilates α(U) and q annihilates β(U), then B(p,q) belongs to π(U).

Indeed, let r be any linear form killing π(U). In the graph identity with h=P(p)Q(q)r, change coordinates to put U in the first two directions. Every factor except the yᵢ terms is constant in those directions. To survive parity summation both directions must occur. At least two distinct gate factors must supply linear yᵢ terms. The resulting total degree is at most 2·28+4−2=58, too small to contribute on 59 variables. Hence r kills B(p,q). Double annihilation proves the constraint.

## 3. No plane can have a deficient projection

Both α(U) and β(U) have dimension at most two. If either has dimension below two, its annihilator contains a plane. Fix any nonzero element from the other annihilator. The plane constraint and injectivity force two independent B vectors into π(U), hence they span π(U). Since all B vectors have equal I and J projections, α and β agree on U. Thus both projections are deficient. Their two annihilators now force at least three independent B vectors into π(U), impossible.

It follows that α and β are both injective on every two-plane in W.

## 4. Neither possible dimension works

If dim W=2, the 57 readings are independent. Choose p,q whose restricted linear parts P(p),Q(q) are independent on W. This is possible by the two injective projections. Then the 57 readings together with these two are an invertible affine coordinate system. The graph identity for h=P(p)Q(q) has just its full-product term contributing to parity, since choosing any constant or yᵢ term gives degree below 59. The product of the 59 affine coordinates has odd parity. This contradicts E gP(p)Q(q)=0.

If dim W≥3, take any three-space S in W. The maps α and β are injective on S since every nonzero vector is contained in a two-plane. Both are isomorphisms onto GF(2)³. For any two-plane U in S take nonzero normals p,q of α(U),β(U). The plane constraint puts B(p,q)≠0 in π(U). Its two equal projections give a nonzero vector of S killed by α+β. Hence there is a nonzero covector t killing the image of α+β on S. The common nonzero form tα=tβ has a two-dimensional kernel U′ in S. Now B(t,t) must belong to π(U′), yet is nonzero with zero I projection, contradicting injectivity of α. This completes the proof.

As a cross-check restrictions.py enumerates 4,096 pairs of projected generators. Only 504 pass its necessary tests and all have two injective projections. It independently rejects all 168 invertible three-dimensional maps by exhibiting a failed plane. Plane.lean checks the six-coordinate product identities and the degree arithmetic in the Lean kernel. The graph argument, the plane proof and the coefficient expansion remain separate from those Lean checks.

## 5. Consequence for arbitrary gate sharing with a late clause input

In a 31-AND DAG suppose the first 30 products are independent of one original activation coordinate, equivalently its complement zᵢ. This includes a raw input first used at the sink. Use the other coordinates as source. If a prefix product is independent as a function, the prefix can simply be evaluated at zᵢ=0. The result still computes the original prefix. In the last AND a change of basis of its operands and a free output adjustment put the full function in the form

    F = (zᵢ+L) A + Q,

where A,L,Q are affine readouts of the 30 products and source inputs. At least one operand uses zᵢ since the actual derivative is nonconstant. A free direct output zᵢ term is absorbed into A and Q. Thus A=F₀+F₁ has full degree 31 (the original top coefficient is odd). It must use gate 30, since s products give degree ≤s+1 by the same graph degree count. On A=0 eliminate gate 30 from Q using its coefficient in A. The resulting readout Q′ of gates 1–29 extends the nonpivotal promise. It must use gate 29, and **every one of gates 1–29 must belong to its dependency cone**. Losing even one would leave a 28-gate computation. Equivalently the two rows of output coefficients A,Q on gates 29 and 30 must be independent. Symmetry transports this result to every clause coordinate.

In the affine-output translated model (2) of REPORT.md, g itself must similarly use all 29 after eliminating the final source gate. This strengthens the degree-only bound there. It leaves open a 29-gate promise decoder realized jointly with the degree-31 derivative, and circuits where every clause input affects earlier products.
