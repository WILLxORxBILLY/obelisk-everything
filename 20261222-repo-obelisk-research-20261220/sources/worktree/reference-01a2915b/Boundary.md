# The seed and the missing comparison are different parts of the same fusion boundary

[Full derivation](Proof.md) · [Mixed ports in .obl](Fusion.obl) · [Exact enumeration](native/fusion.py) · [Results](native/fusion.log) · [Verification](Evidence.md)

In the [six-occurrence filter](../lifecycle-01a2915b/Filter.md), the three demands already generate a reference plane and the direction that exchanges the survivors. They cannot tell which survivor is present. Both facts follow from one degeneracy of the restricted comparison.

## Derive the split

Use the even subsets of six occurrences modulo simultaneous complement, with B the parity of overlap. Addition is symmetric difference. This four-dimensional space V is nondegenerate. An even subset pairing to zero with all pairs has equal bits in every position, hence is zero in the quotient.

Take the star of mixed demands m=14, n=15, p=16. On their span W the comparison has zeros on the diagonal and ones everywhere else. The three demands are independent in V. Form

    a = m+n = 45       b = m+p = 46       c = n+p = 56
    r = m+n+p = 23.

The even sums form the plane P={0,a,b,c}. Each pair of distinct nonzero members compares positively. The odd sum r spans the radical of W, meaning the members of W invisible to every comparison in W. Indeed, B(r,m)=B(r,n)=B(r,p)=0 and the restriction to P is nondegenerate. Thus

    W = P ⊕ ⟨r⟩                V = P ⊕ P⊥
    P⊥ = {0,13,12,23}.

All three demands are of the form r plus a different nonzero member of P. In the quadratic vocabulary of the balanced split the nine mixed labels have square zero and the six within-side labels have square one. The two planes above are exactly the two triples of within-side labels together with zero. This is how the opposite-side triple emerges from the mixed bosonic demands in this model. There is no particle-statistics claim in the calculation.

Demanding B(x,m)=B(x,n)=B(x,p)=1 is equivalent to x in P⊥ and B(x,r)=1. Hence the survivors are t=13 and s=12 and s=t+r. The same three ports supply two complementary resources.

- Their pairwise disagreements generate the full reference triple (a,b,c) of [section I](Proof.md). The plane is unchanged if the demand names are permuted. An ordered choice gives the initial replies 00 for every such naming. A specific ordered raw triple still requires slot incidence.
- Their total disagreement gives the exchange r. Translation by r interchanges t and s. Permission to enact that translation is supplied by the [vacancy return construction](../lifecycle-01a2915b/Contact.md). Merely forming a profile does not move a body.

There is a precise loss if the input is only the three-by-three comparison table. The profile of r on those ports is zero. Retaining the ambient occurrences or an additional detecting port is essential to realize that exchange as a distinct profile. The reference plane survives this loss.

## Why exactly one transverse comparison is needed

For any probe y in W, B(t,y)=B(s,y). More strongly the turn Tᵣ fixes every initial demand and interchanges t and s. All comparison, otherness and turn expressions are equivariant under this symmetry. An induction on expressions and then on repeated present-state updates shows that every scalar comparison transcript is identical in the two executions, even when the unknown participant is used inside the expressions. An equivariant update can still exchange the two. It cannot choose opposite rotations on the fixed plane P according to which one was present.

For the specified opposite-rotation task, a probe w works exactly when B(w,r)=1. Of the nine mixed ports the six answers are 24,25,26,34,35,36. Both native engines return **minimum one with six optima**. A probe here means permission to compare. Applying a fourth destructive filter would lose one of the two inputs. Coherent use requires the comparison to control the action without an exported record of the route.

With w=24 its component in P is c. Consequently t=w+c, s=t+r, and the four actual ports m,n,p,w generate all sixteen profiles. [Fusion.obl](Fusion.obl) computes these expressions, the positive edge and the selector ℓ on both survivors. [Coupled.obl](Coupled.obl) uses that encoding. [The audit](audit.py) checks their agreement across every row. These are separately compiled finite programs.

All six choices have the same physical implication for the isolated exchange channel in [section IV](Proof.md). Their selector rows are either (0,1) or (1,0). Complementing the selector shifts both exponents by two modulo four. On the minus space that multiplies both amplitudes by the same −1. The relative sign survives, so no preferred mixed port has to be chosen for its phase. Any one fixed permitted wiring suffices. Changing the wiring halfway through a raw restoration, or superposing distinct choices with a separately calibrated bypass, is a different contract.

This establishes the precise obstruction in the boundary. The radical that makes the two inputs invisible is also their exchange. The nondegenerate plane that survives this blindness supplies the reference. Crossing the boundary once with a permitted comparison connects them. The remaining physical resource is a way to realize the negative correlation as coherent subtraction, as distinguished from an evaluated score in [section VI](Proof.md).
