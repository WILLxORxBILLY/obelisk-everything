# Which constraint selects the ten words?

> **Subsequent result.** The global comparison assumed or left open below has been [certified and replayed](../residual/README.md). This report preserves the argument at its original stage.

Use the normalization of [FOUR, setup and §2](https://github.com/WILLxORxBILLY/obelisk-everything/blob/af428fa80610b086ee44f6834c107fb2fcb6ddfc/finster-20261230/FOUR.md). Multiply physical operators by 4, so only **mean** trace 4 is required. For the four absolute eigenvalues of the product, counted with multiplicity, use
\[
 t(x,y)=(\sum r_i)^2,\qquad s(x,y)=\sum r_i^2-t(x,y)/4.
\]
Use the same lower-case letters for their double integrals, so \(s=256S,t=256T\). Write \(a_\kappa=s+\kappa t\), with \(\kappa\ge0\). The budget \(B\) is in physical units, \(T\le B\).

These are paper proofs with [exact finite checks](check.py). Only the statements explicitly invoking the audited supporting theorem depend on its certification.

* The ten words \(W\) are optimal under the inequality constraint **exactly at \(B=9/80\)**, assuming the supporting theorem there. The exclusion of every larger budget is unconditional. It includes arbitrarily small relaxations.
* A necessary global multiplier interval is \([1/36,1/6]\). The lower obstruction is a 32-point sign cube. The upper one is the rank-two projection family. Both bounds are sharp against the specific families below. The full global endpoints require additional arguments.
* Among Dirac probes the exact first-variation interval is \([1/36,3/8]\). This extends the lower end of the test on this subclass beyond [FOUR, §3](https://github.com/WILLxORxBILLY/obelisk-everything/blob/af428fa80610b086ee44f6834c107fb2fcb6ddfc/finster-20261230/FOUR.md). Passing that test can coexist with a strict global loss.
* For **all measures** there is a second exactly solvable range. No budget below \(1/15\) is feasible. For \(1/15\le B\le 3/40\), the minimum is \(9/80-5B/4\). The 30 signed traceless Pauli directions and the ten signed generators, both at radius 1, interpolate this entire range.
* The radius-one competitor is globally optimal at least from the explicit root near 0.39816836 through \(5/4\). With the support theorem, the sufficient left endpoint falls to about 0.20218644. The 30-point law wins for every \(\kappa\ge5/4\).

These additions address the numerical window in [FORCED, question 4](https://github.com/WILLxORxBILLY/obelisk-everything/blob/af428fa80610b086ee44f6834c107fb2fcb6ddfc/finster-20261230/FORCED.md#L106-L113). [SIX, §3](https://github.com/WILLxORxBILLY/obelisk-everything/blob/af428fa80610b086ee44f6834c107fb2fcb6ddfc/finster-20261230/SIX.md#L43-L56) treats the broader class of variable radii with two double eigenvalues in a different interval.

## A pair computation

Let \(\Gamma_1,\ldots,\Gamma_5\) be the traceless Hermitian anticommuting involutions from [FORCED](https://github.com/WILLxORxBILLY/obelisk-everything/blob/af428fa80610b086ee44f6834c107fb2fcb6ddfc/finster-20261230/FORCED.md). For real \(v\in\mathbb R^5\), write \(X(v)=I+v\cdot\Gamma\) and require \(a=|v|^2\ge1\). Then the two eigenvalues \(1\pm\sqrt a\) each have multiplicity two. For a second vector \(u\) of squared norm \(b\), put
\[
 D=(a-1)(b-1),\qquad h=1+v\cdot u .
\]
The product has characteristic polynomial \((z^2-2hz+D)^2\). In fact choose the first two orthonormal directions spanning the vectors, extending a line if needed. The second involution interchanges the eigenspaces of the first, so taking an orthonormal basis of the plus space and its images gives two identical two-dimensional blocks. Each product block has trace \(2h\) and determinant \(D\). For nonreal roots their moduli are equal. Real roots have the same weak sign. In either case, including double and zero roots,
\[
  s(x,y)=4(h^2-D)_+,\quad t(x,y)=16D+4s(x,y).
\]
The diagonal gives \(s=16a\). This normalization is used throughout.

## A vanishing mass improves the action

Take \(W\) uniform on the ten vectors \(\pm\sqrt2 e_i\), and \(C\) uniform on all 32 vectors \(\sqrt2(\pm1,\ldots,\pm1)\). Distinct pairs within either set have zero \(s\). For the cube this follows from \(-9\le h\le7\), \(D=81\). Across the two sets \(h\) is 3 or −1, \(D=9\), hence \((s,t)=(0,144)\). The individual laws give \((16/5,144/5)\) and \((5,1316)\). Thus \((1-q)W+qC\) has
\[
 s(q)=(16-32q+41q^2)/5,\qquad
 t(q)=16(1+8q)^2+4s(q)=(144+1152q+5284q^2)/5.
\]
The first derivative of \(s\) at zero is negative while \(t\) increases continuously. This proves the budget exclusion above. Below \(9/80\) the words are infeasible. At \(9/80\), \(S+T/8\ge17/640\) gives the claimed minimum, and any equality characterization for that theorem applies.

For arbitrary weights on these 42 atoms, the only contributions to \(s\) are the squared masses times their respective diagonal costs. Uniform conditional weights minimize both \(s\) and \(t\) at each fixed total cube mass. The multiplier optimum on this union occurs at
\[
 q_\kappa=\max\{0,(16-576\kappa)/(41+5284\kappa)\}.
\]
For a budget above the word value choose the smaller of \(16/41\) and the nonnegative root of \(t(q)=256B\). This gives the exact restricted minimum. The right-hand slope of this feasible curve is \(-1/36\).

## Competing smaller radii

Keep the same ten directions and a common squared radius \(a\). Summing the diagonal, opposite and eight transverse costs in each row gives
\[
 s=8a/5+(16/5)(1-(a-1)^2)_+,\qquad t=16(a-1)^2+4s.
\]
For \(a\ge2\) both increase. On \([1,2]\) the objective is \(8a+(16/5)(\kappa-1)a^2+16\kappa\). It is concave for \(\kappa\le1\) and increasing for \(\kappa\ge1\). Thus the endpoint \(P\) at \(a=1\), with \((s,t)=(24/5,96/5)\), takes over from \(W\) at \(\kappa=1/6\). This remains true with arbitrary weights at common radius. For fixed axis masses, balancing signs minimizes the diagonal cost. The coefficient of the sum of squared axis masses after balancing in \(s\) is \(8a-4(1-(a-1)^2)_+>0\), so the axis masses must be equal too.

For a continuous path below the word budget, mix \(P\) into \(W\) with weight \(q\). Their cross pair average is \((28/5,112/5)\), yielding
\[
 s=(16+24q-16q^2)/5,\qquad t=(144-64q+16q^2)/5 .
\]
The slope at the word is \(-3/8\). Neither this slope nor the opposite one proves global differentiability or a global one-sided slope. The set of globally optimal multipliers for the words is closed and convex within the positive half-line, by intersection of affine inequalities against competitors of finite cost. These competitors already confine it to \([1/36,1/6]\).

## Exact test against every single Dirac probe

For the first variation along \((1-q)W+q\nu\), compare the average cross cost with the word cost. The derivative is twice the difference. For \(\nu=\delta_{X(v)}\) put \(w=\sqrt{a-1}\), \(x_i=2v_i^2\), \(\sum x_i=2(w^2+1)\),
\[
 g(x)=((1+\sqrt x)^2-w^2)_+ + ((1-\sqrt x)^2-w^2)_+,\qquad
 F=\sum_{i=1}^5g(x_i).
\]
The cross costs are \(s=2F/5\), \(t=16w^2+8F/5\).

At \(\kappa=1/36\) the required inequality is \(F+w^2\ge9\). For \(0\le w<1\), removing clipping gives \(F\ge14-6w^2>9-w^2\). For \(1\le w\le3\),
\[
 g(x)\ge(1+1/w)(x-(w-1)^2).
\]
Below \((w-1)^2\) the right side is nonpositive. Between \((w-1)^2\) and \((w+1)^2\) it is the chord of the concave function \(x+2\sqrt x+1-w^2\). Above the latter endpoint the slope of \(g\) is 2. Summation gives
\[
 F+w^2-9\ge(w-1)(3-w)(2w+1)/w .
\]
For \(w>3\) the assertion is strict. At \(w=1\) equality requires each \(x_i\) to be 0 or at least 4. The sum is 4, forcing a word. At \(w=3\) equality requires each \(x_i\le4\) and their sum is 20, forcing a cube vertex.

At \(\kappa=3/8\) the assertion reduces to \(F+6w^2\ge14\), again from removing clipping. Equality holds precisely if all \(|1\pm\sqrt{x_i}|\ge w\), in particular for every radius-one probe. Interpolation gives strictness in the open interval except at the ten words. Outside the interval the cube and projection probes respectively disprove the test. Integrating proves the first variation assertion for any finite-cost mixture of these probes. The example \(1/6<\kappa<3/8\) shows why a first variation cannot settle global optimality.

## Two sharp unrestricted bounds and a second optimal range

For every admissible law with average trace 4,
\[
 \boxed{t\ge256/15},\qquad \boxed{s+5t/4\ge144/5}.
\]
This extends the use of the \(5/4\) endpoint in [FOUR, §2](https://github.com/WILLxORxBILLY/obelisk-everything/blob/af428fa80610b086ee44f6834c107fb2fcb6ddfc/finster-20261230/FOUR.md) to a sharp budget statement with equality.

Put \(U=\int(\operatorname{tr}x)^2\) and \(p=\int\operatorname{tr}(x^2)\). Jensen gives \(U\ge16\). At most two eigenvalues contribute to either the positive or negative part of the trace. Its absolute value is at most the larger of the two parts, whence \(p\ge U/2\). In the proof first restrict to a bounded ball, using the original measure without renormalizing. The inequalities involving \(p,U\) other than Jensen hold on each ball. Apply Jensen to the full law after taking increasing limits.

On the real 16-dimensional Hilbert space of Hermitian matrices, with trace inner product, put \(M=\int|x\rangle\langle x|\) and \(e=I/2\). Then \(\langle e,Me\rangle=U/4\) and the compression to the orthogonal complement has trace \(p-U/4\). Dropping the off-diagonal blocks and applying Cauchy to the traceless block gives
\[
 t\ge\iint(\operatorname{tr}xy)^2=\operatorname{tr}M^2
 \ge (U/4)^2+(p-U/4)^2/15\ge U^2/15.
\]
Here the first inequality is the triangle inequality for the eigenvalues, even for defective products. On passage to the limit finite \(t\) forces both moments finite. Equality at the final bound \(256/15\) requires \(U=16,p=8\), hence trace 4 almost surely and two positive eigenvalues 2 with no negative ones. For these \(x=2Q\), with \(Q\) a rank-two orthogonal projection, the product spectrum is nonnegative since the nonzero spectrum comes from a compression. Thus the equality criterion for minimum \(t\) is exactly such a law with
\[
 M=4|e\rangle\langle e|+(4/15)(I-|e\rangle\langle e|).
\]

On the complex symmetric square of dimension 10 define \(N=\int\operatorname{Sym}^2 x\) with \(\operatorname{Sym}^2 x\) the restriction of \(x\otimes x\). The identity \(2\operatorname{tr}\operatorname{Sym}^2 z=(\operatorname{tr}z)^2+\operatorname{tr}(z^2)\) follows by projecting with half the sum of the identity and swap. Since \(\operatorname{tr}(xyxy)\) is real by cyclicity, bounding the squared eigenvalues by squared moduli gives
\[
 s+5t/4\ge\iint\big(\operatorname{tr}(xyxy)+(\operatorname{tr}xy)^2\big)
 =2\operatorname{tr}(N^2)\ge (U+p)^2/20\ge144/5 .
\]
The same truncation applies. Equality holds exactly for \(x=2Q\) almost surely and \(N=(6/5)I\). Indeed the moment equalities force these projections, and their pair inequalities are exact. Minimum \(t\) also forces this condition since \(M\) determines \(\int x\otimes x\) by reindexing its coefficients, and the example below saturates both bounds.

### Finite witnesses and optimality

Take \(H\) uniform on \(I\pm A\) for all 15 nonidentity two-qubit tensor Pauli matrices \(A\). This includes the five-generator subset used for \(P\) in a Pauli basis. The matrices \(A/2\) form an orthonormal basis of traceless Hermitians and signs balance, so \(M\) has the required form. For each signed direction the row of the 30-point calculation is

| relation | count | \(s\) | \(t\) |
|---|---:|---:|---:|
| identical | 1 | 16 | 64 |
| opposite | 1 | 0 | 0 |
| anticommuting | 16 | 4 | 16 |
| commuting on different axes | 12 | 12 | 16 |

The third row follows from the two-generator calculation. In the fourth row the two projections commute and their product has trace 1 by orthogonality of the two axes, hence rank one. [The enumeration](check.py) checks every row by factor parity. Consequently \((s,t)_H=(112/15,256/15)\). Both \(H,P\) attain the symmetric-square bound, hence have identical \(N\). For \((1-q)H+qP\) we obtain
\[
 t=256/15+(32/15)q^2,\qquad s=144/5-5t/4.
\]
Indeed the mixed \(t\) term equals \(256/15\) by the same row counts, and \(N\) is linear in the law. Thus at physical budget \(1/15\le B\le3/40\), set \(q=\sqrt{120B-8}\). This attains the lower bound \(S=9/80-5B/4\). **All** optimizers there have \(T=B\), consist of the specified projections in trace-four units and have scalar \(N\). These conditions suffice.

For \(\kappa>5/4\) the global minimizers are precisely the minimum-\(t\) laws. At \(5/4\) they are precisely the laws saturating the symmetric-square bound. No such law has \(t>96/5\) since for projections at most two eigenvalues of the product are nonzero, giving \(s\ge t/4\). Within the class \(x=2Q\) the minimum for \(0\le\kappa<5/4\) occurs at \((s,t)=(24/5,96/5)\), by combining the two lower bounds \(s\ge t/4\) and \(s\ge144/5-5t/4\). It is attained by \(P\).

There are many competitors at that last point. For any law of unit vectors in the five-generator subspace, let \(m\) be its mean and \(R\) its second moment matrix. The pair formula gives \(t=16(1+2|m|^2+\operatorname{tr}R^2)\), \(s=t/4\). Precisely the centered isotropic laws, \(m=0,R=I/5\), attain the projection minimum for \(\kappa<5/4\), including spherical measure and the ten axes. This characterization also exhausts the projection optimizers up to choice of Clifford generators. To see it, equality in \(s\ge t/4\) forces the two squared principal cosines of any two support planes to coincide. The pair discrepancy is continuous and vanishes almost everywhere, hence everywhere on the support. In a basis of principal vectors, the projections have blocks
\[
 Q=\begin{pmatrix}1&0\\0&0\end{pmatrix},\quad
 Q'=\begin{pmatrix}c^2&cd\\cd&d^2\end{pmatrix},\quad c^2+d^2=1,
\]
with the same \(c\) in both blocks. Thus the anticommutator of \(2Q-I\) and \(2Q'-I\) is scalar. Bilinearity and the normalized trace inner product turn any orthonormal basis of their real span into anticommuting Hermitian involutions. Six are impossible since their 64 ordered subset products would be trace-orthogonal in dimension 16. Indeed every nonempty product anticommutes with some generator, inside its subset for even cardinality and outside for odd. Thus the span has dimension at most five, and \(\operatorname{tr}R^2\ge1/\dim\) forces dimension five and the moments just stated.

## The rank-two competitor wins globally on a larger interval

The following extension uses the [pair bound](../geometry/README.md) and works for arbitrary admissible laws. Define \(k_0\) as the positive root of \(1904k^2+5272k-2401\), about 0.39816836, and \(k_1\) as the positive root of \(44144k^2+10072k-3841\), about 0.20218644.

* Without the cell comparison, \(P\) is globally optimal on \([k_0,5/4]\).
* With the supporting inequality at \(1/8\), the interval extends to \([k_1,5/4]\).

These are sufficient intervals. No lower endpoint is asserted sharp. On the respective open intervals only the centered isotropic Clifford projection laws described above can minimize.

**Proof.** Put \(d=p-8\ge0\). The two products of ordered positive and negative magnitudes are \(m_i=a_i b_i\). Then
\[
 \operatorname{tr}(x^2)-(\operatorname{tr}x)^2/2-2(m_1+m_2)
 =((a_1-b_1)-(a_2-b_2))^2/2,
\]
hence \(\int(m_1+m_2)\le d/2\). The pair inequality bounds both \(r_1r_4,r_2r_3\) between \(m_2 m'_2\) and \(m_1 m'_1\), with their product equal to that of the endpoints. Their sum is at most the sum of the endpoints by convexity, also when the lower endpoint vanishes. Using
\[
 t(x,y)/4-s(x,y)
 =2(r_1r_4+r_2r_3)-(r_1+r_4-r_2-r_3)^2/2
\]
we have \(s-t/4\ge-d^2/2\). Finite action at positive multiplier suffices for all the moments by the first bound above.

At either proposed left endpoint \(k\), write \(\alpha=(1+4k)/6\), \(V=(24+96k)/5\). Combine the symmetric-square estimate with weight \(\alpha\) and the last bound with weight \(1-\alpha\) to get
\[
 s+kt-V\ \ge\ \frac{d}{20}\left(48\alpha-(10-11\alpha)d\right).
\]
Therefore \(d\le R=48(1+4k)/(49-44k)\) suffices. If \(s+kt\le V\), then \(t\le L_0=V/k\) by nonnegativity, and under the supporting theorem also \(t\le L_1=(V-34/5)/(k-1/8)\). For \(j=0,1\) respectively the expression
\[
 (24+R)^2-20[V+(5/4-k)L_j]
\]
equals
\[
 \frac{24(5-4k)(1904k^2+5272k-2401)}{k(49-44k)^2}
 \quad\text{or}\quad
 \frac{16(5-4k)(44144k^2+10072k-3841)}{(8k-1)(49-44k)^2}.
\]
It vanishes at the corresponding root. Thus \((24+d)^2\le20(s+5t/4)\le(24+R)^2\), proving \(d\le R\) as required. Interpolate to the symmetric-square endpoint \(5/4\). Equality at an interior multiplier requires equality at both ends, hence the projection characterization already proved. The upper bound \(1/6\) on the words' global interval remains distinct from \(k_1\).

### Limits

The restricted curves need not be the true constrained frontier between the projection segment and the word budget or above it. The projection phase and cube obstruction alone do not settle the global multiplier endpoints for the ten words. No step makes the Finster budget or its action a consequence of the word relation. The same signed axes change variational role when one changes the supplied radius or objective.

## Replay

From this directory run `python3 check.py` and `lean Range.lean` with Lean 4.36.0 and its standard library. [The finite checks](check.log) cover the complete discrete rows, mixture formulas, polynomial identities and root brackets. [The Lean proofs](Range.lean) verify the cube cost and strict descent for small positive mass, the scalar secant inequalities and both projection phase bounds from the displayed scalar hypotheses. See [axiom output](lean.log). The spectral reduction, moment estimates, measure arguments and equality classifications above are paper proofs.
