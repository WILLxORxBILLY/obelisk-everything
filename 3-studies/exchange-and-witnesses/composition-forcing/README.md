# What forces fewer moves?

[Interactive model](atlas.html) · [Lean](Forcing.lean) · [Checker](check.py) · [Results](results.log)

A composite can keep its full history and move three quarters of the inputs forever. So the unconditional claim fails. Two precise ways of getting the smaller action are available. The first derives it from compatibility of a response record with ordinary changes of context. The second constructs it by ordinary products when enough distinct implementations are present. Neither compares costs.

## The Context Consistency Theorem

Work over a finite binary vector space W of dimension d ≥ 4 with nondegenerate alternating comparison B. Take flips T_a x = x + B(x,a)a. Start with a basis whose graph of pairings equal to one is connected. Let D be all nonzero directions whose flips are executable by words in these basis flips. Choose distinct a,b in D with B(a,b)=0 and set F=T_b T_a. The present answer on each x is

    s_F(x)=B(x,Fx)=B(x,c),     c=a+b.

Suppose a record assigns a comparison-preserving action R(F) to each conjugate of F by an executable word, under three rules.

1. Equal present answer functions get the same action.
2. The action reproduces those present answers.
3. Surrounding a composite by a word h and its inverse is compatible with recording it, so R(h F h⁻¹)=h R(F) h⁻¹.

Then **R(F)=T_c**, uniquely. It moves exactly half of W, while F moves three quarters. Neither number occurs in the rules. The rule is consistent in the full comparison space since h T_c h⁻¹=T_(hc). If the record must itself be a word in the original basis, the rules are jointly impossible.

**Proof.** Put H=c perpendicular, the zero set of s_F. For z in D intersect H, conjugation by T_z preserves the entire answer function since T_z c=c. Rules 1 and 3 force R(F) to commute with T_z. Every comparison-preserving map G is linear and invertible by separation and finiteness. Conjugation sends T_z to T_(Gz), and the nonzero displacement of a flip identifies its direction. Therefore R(F) fixes z. The following span argument shows that these z span H.

Thus R(F) fixes H pointwise. For any x, preservation of comparisons with H puts R(F)x+x in the line spanned by c. Rule 2 decides which vector in that line it is. This yields T_c. The moved counts follow from the kernels of one and two independent linear forms. Zero stays fixed, so the counts on nonzero marks are unchanged.

**Why the basis cannot execute the result.** Let Q be the quadratic refinement with Q=1 on each basis mark, given on a sum of basis marks by their count plus all their mutual pairings modulo two. Every basis word preserves Q. Every available transvection therefore has Q(direction)=1, by evaluating on a vector pairing to one with it. Hence Q(c)=0 and T_c changes Q. This rules out an implementation within the original words. Storing F unchanged respects the second and third rules and gives a concrete countermodel when the first is dropped. Conjugation is a special context. Requiring exact answers under arbitrary appended words instead forces retention of the entire action, as in the [Full Record Theorem](../reuse-boundary/README.md).

## The Silent Control Theorem

D intersect H spans H. In fact closure under sums of interacting marks, starting from the connected basis, suffices for the argument when a,b belong to that closure.

D is closed under those sums by conjugation. Its pairing graph is connected because every nonzero mark pairs with some basis mark. Choose a shortest path from a to b. Its interior sum h belongs to D by consecutive addition along the chordless path, and pairs to one with both endpoints.

Call a direction odd if it pairs to one with c. Odd directions in D have types (1,0) and (0,1) according to their pairings with a,b. Two distinct odd directions x,y of the same type are adjacent or have a two-edge path via x+a for the first type and x+b for the second. Indeed, when B(x,y)=0, that intermediate direction pairs to one with each. To cross types, start at any odd direction, which exists by spanning. Add the corresponding endpoint if necessary to make its pairing with h one. Adding h now gives a neighbor of the other type. All these operations remain in D. Thus the odd subgraph is connected.

Each edge in that subgraph has endpoint sum in D intersect H. Every two odd directions therefore agree modulo its span. Since D spans W and the even members already lie in H, that span has codimension at most one. It is exactly H.

## The Exact Context Budget Theorem

Among available individual flips preserving the signature, **d−2 independent controls modulo c are necessary and sufficient** to force the answer against all comparison-preserving candidates. Require commutation with those controls, along with the original signature. The record rules above imply this local test.

Every candidate G fixes c because s_G(Gx)=s_G(x) by comparison preservation. Thus spanning H modulo c suffices. If the controls fail to span H modulo c, take v in H outside the line of c orthogonal to them all. This is possible because H modulo c is nondegenerate of dimension d−2. The alternative G_v=T_(c+v) T_v has the same signature, fixes each tested direction and so commutes with the tested flips. It differs from T_c. The span theorem supplies a choice of d−2 executable controls.

Connectedness matters. Take two perpendicular paired planes with a basis split between them and choose a,b from different planes. Every word acts separately on the planes. Those fixing c fix both a and b, hence commute with F. On the conjugacy orbit the two projections of c recover the two factors. Keeping F therefore satisfies all three rules without reducing movement.

## The Three Product Theorem

There is also a construction without a recording rule. Fix c nonzero. Put V=H/⟨c⟩ with induced nondegenerate alternating form, dimension k=d−2. A bar is suppressed on vectors representing classes. For v in V define

    G_v(x)=x+B(x,c)c+B(x,c)v+B(x,v)c.

This depends only on the class. For v nonzero it is the genuine two-flip product T_(c+v) T_v. G_0=T_c. All G_v commute and are involutions. Expanding gives, for distinct nonzero v,w,

    G_v G_w G_(v+w) = T_c   when B(v,w)=0,
                      I     when B(v,w)=1.

Thus in dimension at least six, **three suitably related two-flip actions with the same present answers compose to the smaller flip**. No test for moved counts and no conversion of a profile to a new action occurs. The three are necessary for this shortest construction from nonzero classes. One fails and two can cancel their class only if identical. In dimension four every distinct pair in V interacts, and the three nonzero actions generate only themselves and identity.

There is a choice-free version. Compose every distinct two-flip action of this signature once. For d ≥ 6 the product is T_c. For d=4 it is identity. The next proof gives the calculation. This assumes access to those actions. The restricted basis cannot supply the successful triple, since its products preserve Q.

## The Quadratic Obstruction Theorem

For an arbitrary set A of nonzero classes in V the following are equivalent.

* Ordinary products of the G_v with v in A contain T_c.
* No quadratic refinement q of the induced B on V has q(v)=1 throughout A.

To see this, put K(v,t)x=x+tB(x,c)c+B(x,c)v+B(x,v)c for a bit t. This parameterization is injective since evaluating at any mark pairing to one with c recovers v modulo c, and then t. Multiplication adds v and adds the bits with correction B(v,w). Fix any quadratic refinement q₀, which exists by paired coordinates. The coordinates (v,t+q₀(v)) now add exactly. Our generators are (v,1+q₀(v)), and the target is (0,1). If the target is outside their span, a linear functional vanishing on that span and equal to one on the target exists by basis extension. It must have the form (v,u) ↦ ℓ(v)+u. Equivalently q₀+ℓ equals one on A. The converse follows from the same functional.

For the product of all nonzero classes, their vector sum vanishes. In paired coordinates q₀ is a sum of products of paired bits, each one on 2^(k−2) vectors. Thus the sum of the final coordinates is one for k ≥ 4 and zero for k=2.

## The Sharp Abundance Theorem

At most **2^(k−1)+2^(k/2−1)** distinct nonzero two-flip implementations of a fixed signature can coexist without generating T_c. This bound is attained. For d=4 it is three out of three, for d=6 ten out of fifteen, and for d=8 thirty-six out of sixty-three.

Indeed the preceding obstruction reduces the maximum to the largest set where a refinement equals one. For S=Σ_x (−1)^q(x), write the second summation variable in S² as x+h. The inner sum over x of (−1)^B(x,h) vanishes unless h=0, giving S²=2^k. The negative sign is attained by using paired products and adding both linear bits of the first pair. Its first pair contributes −2 and every other pair contributes 2. The number of ones is then (2^k−S)/2 as claimed.

## Evidence and scope

Run `lean Forcing.lean` and `python3 check.py` here. The checker imports the adjacent composition-plus-one/verify.py for graph closure. Lean checks the implication from commuting with active spanning controls, linearity, comparison preservation and signature equality to the forced action. It includes the earlier fixed-witness lemma. The span, context, product and counting proofs are handwritten.

The checker uses the interaction closure, possibly smaller than the available group directions. It tests every commuting pair in that closure in all connected labelled nonsingular alternating basis tables through dimensions four and six, caching identical span questions. It checks product identities through d=8 and enumerates all class subsets for d=4,6. No priority claim is made.
