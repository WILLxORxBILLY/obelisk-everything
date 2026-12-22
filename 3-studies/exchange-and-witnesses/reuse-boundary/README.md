# What forces reuse?

[Rotate the four implementations](atlas.html) · [Lean certificate](Boundary.lean) · [Finite checks](verify.py) · [Results](results.log)

The [preceding construction](../composition-plus-one/README.md) recovered a direction. Here we ask when an action is forced, and what it costs to forget its implementation.

Take a finite binary space W of dimension d ≥ 4 with nondegenerate alternating comparison B. Count inputs on all N = 2^d vectors. Every linear action fixes zero, so all moved counts also apply on the N−1 nonzero marks. Write T_a(x)=x+B(x,a)a. Additions of bits are modulo two.

For distinct nonzero orthogonal a,b let F=T_b T_a. Write s(x)=B(x,Fx). Expanding the two commuting flips gives s(x)=B(x,c), where c=a+b. This nonzero c is recovered uniquely by separation. Under the original basis restriction all available words preserve the quadratic form Q taking value one on the basis. If both input flips are available, Q(a)=Q(b)=1 and Q(c)=0. T_c changes Q on every x with s(x)=1. **Consequently identifying c does not supply an executable word.** F itself is a counterexample to unconditional reuse. The earlier [response algebra](../memory-from-composition/Identity.lean) explicitly includes a join. Availability of that join as a control operation is additional structure.

## The Fixed Witness Theorem

Demand that an output action G move x exactly when s(x)=1. Require only that every mark G leaves fixed retain its comparisons with all other marks. Then **G must equal T_c**. Even linearity, bijectivity and conservation between moving marks follow.

Indeed each t in H = ker s stays fixed. Hence B(t,Gx+x)=0 throughout H, so Gx+x belongs to the perpendicular line {0,c}. The prescribed change bit chooses between them. Conversely T_c meets both requirements. The Lean proof uses only the comparison laws and separation, without coordinates or counting.

Both requirements matter. The original F preserves every comparison but also moves some marks with s=0. Conversely any nonidentity permutation without fixed points on the moving half, extended by identity on H, has the prescribed change bit. A single long cycle there differs from T_c and violates the fixed comparisons.

## The One Fewer Theorem

Now require only a comparison-preserving action G with B(x,Gx)=s(x) for every x. Let m(G) count moved inputs. Then

    m(F) = 3N/4
    m(G) < 3N/4   if and only if   G = T_c
    m(T_c) = N/2.

Preserving comparisons implies injectivity by separation, hence surjectivity by finiteness. Comparing G(x+y) and Gx+Gy against every Gt proves linearity. Thus the fixed set is a subspace of H. For F it is the common kernel of two independent forms. Any strictly larger fixed count forces dimension d−1 and hence the entire H. Apply the Fixed Witness Theorem. This is a gap of N/4 inputs with no intermediate possibilities. There is no assumption that a system seeks fewer changes. If an implementation must achieve even a one-input improvement, the only solution lies outside the original words.

## The Hidden Register Theorem

Hold s fixed. Among all comparison-preserving implementations moving **at most** 3N/4 inputs, exactly 2^(d−2) choices remain. They have a natural description by the quotient H/⟨c⟩. For any v in H put

    G_v = T_(c+v) T_v,     with T_0 = identity.
    G_v(x) = x + B(x,c)c + B(x,c)v + B(x,v)c.

Replacing v by v+c gives the same action. Zero in the quotient gives the unique least-moving action. All other classes give commuting pairs of distinct nonzero directions. Fix z with B(z,c)=1 and choose v in P = ⟨c,z⟩ perpendicular, meaning the orthogonal complement of their plane. This selects exactly one representative per class and G_v(z)=z+c+v distinguishes them.

**Exhaustion.** Put L=G+I. Polarizing the linear signature gives B(x,Gy)=B(Gx,y). Thus G is self-adjoint and, since it preserves B, G²=I. Therefore L²=0 and its image U is totally isotropic. Its dimension is at most two by the fixed count. Since ker L lies in H and U=(ker L) perpendicular, c belongs to U. Rank one was settled above. At rank two take a basis c,w of U. Write p=B(x,c), q=B(x,w). Since ker L is the common kernel, Lx=(A p+D q)c+(E p+K q)w. The equation B(x,Lx)=p for all four pairs of bits yields A=1, K=0 and D=E. Rank two forces D=E=1. Thus G=G_w as claimed.

This family is in the full comparison space. A particular restricted basis group need not implement every member. The count for strictly two distinct commuting flips alone is 2^(d−2)−1.

## The Single Extension Theorem

At fixed s the complete implementation above can be recovered with **one common appended basis flip and exactly d−2 binary answers**, with no reuse of the missing direction. Choose any basis control z with s(z)=1. It exists since the basis spans. Choose a basis p_i of P. Query the extended self-comparison at x_i=c+p_i. Then

    B(x_i, T_z G_v(x_i)) = 1 + B(p_i,v).

Indeed G_v(x_i)=x_i+B(p_i,v)c and B(x_i,z)=1. Nondegeneracy on P makes these d−2 bits invertible coordinates. This is the minimum even for adaptive binary questions by counting the possible implementations. Inputs here may be arbitrary test marks, as in the previous reduction. Availability of z as a control suffices. The same lower bound in whole bits holds with zero class excluded for d ≥ 4.

Therefore identical present answers can require d−2 extra bits of exact memory under a single allowed extension. Compressing F to the unique least-moving action preserves its present signature and necessarily changes a contextual answer.

## The Full Record Theorem

The distinction extends beyond the low-rank family. For any set of comparison-preserving words, exact summaries sufficient for their signatures and all one-basis-flip extensions must distinguish **every distinct transformation**.

For each basis mark z compare the old and new signatures. Their difference is B(Gx,z)B(x,z). This reads the linear form B(Gx,z) on the affine half B(x,z)=1. That half spans W since sums of its members give its complementary kernel. Hence the whole form is determined. The basis of z values separates every Gx. Keeping the transformation itself suffices. For an allowed group of size M the minimum record count is exactly M. This result only asks for one extension per test, with the basis choice allowed to vary.

## The Last Control Theorem

For the full comparison-preserving group, a fixed list of one-flip extensions together with the original signature identifies every map **if and only if the controls span at least d−1 dimensions**.

Suppose G and J agree on all those answers. The preceding affine-half argument puts the image of D=G+J in the perpendicular of the controls. If this has dimension at most one, a nonzero D must be of the form Dx=f(x)u for a nonzero linear form f and a nonzero u. Equality of signatures requires f(x)B(x,u)=0 everywhere. Two nonzero binary linear forms are simultaneously one somewhere, a contradiction.

Conversely choose any plane in the perpendicular when its dimension is at least two. If its basis u,v is orthogonal, use identity and the map x ↦ x+B(x,u)v+B(x,v)u. This latter map is the product T_u T_v T_(u+v) by expansion. Both signatures vanish. If the plane is nondegenerate, take the two opposite three-cycles of its three nonzero marks, acting identically outside on the orthogonal summand. Both are linear and preserve comparison because every two different nonzero marks of the plane pair to one. Their signatures agree because they are inverses. In either case the maps differ only by vectors in the chosen plane, so the appended answers agree too. This lower bound is for the full group. Smaller allowed sets may need fewer controls.

In dimension four the checker tests all 105 independent two-control sets and all 420 independent three-control sets using the actual appended signatures.

## Verification boundary

Run `lean Boundary.lean` and `python3 verify.py` here. Lean verifies the Fixed Witness implication and the single appended flip identity. The dimension, classification and memory proofs are handwritten. The checker enumerates all 720 comparison-preserving linear maps in dimension four. It constructs and checks every listed family member across all nonzero c in dimensions four, six and eight. It does not enumerate the entire larger groups. No literature priority is asserted.
