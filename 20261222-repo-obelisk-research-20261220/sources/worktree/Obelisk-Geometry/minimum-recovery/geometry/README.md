# How far can the geometry be removed?

[Order comparison](Order.lean) · [Incidence](Incidence.lean) · [Clocks](Clocks.lean) · [Reversal](Reversal.lean) · [Exact controls](checks.txt) · [Replay](replay.log)

The earlier [focusing calculation](../focusing/README.md) treated multiplication as spacetime displacement. We can reproduce its area factor inside the algebra without that interpretation. Two independent reconstruction arguments show what it takes to interpret the result geometrically.

## 1. Resolve the order before forgetting it

Let X exchange two positions, Z put opposite signs on them, Y = iXZ, and P = (I+Z)/2. Admit a phase z with |z|=1 on the marked position, so G = (I−P)+zP. This is an extension from signed words to a complex two-port algebra. The discrete endpoint z=−1 already gives G=−Z.

For a word A compare GA with AG. Suppose the rule for merging two amplitudes is additive on pairs, insensitive to order and returns a when both inputs are a. These conditions force the average. Indeed, merge(a,b) + merge(b,a) = merge(a+b,a+b) = a+b. [Lean proof](Order.lean).

    C₊ = (GA+AG)/2        C₋ = (GA−AG)/2

For every A = xX + yY with real x,y, direct multiplication gives

    C₊ = ((1+z)/2) A
    C₊† C₊ = K(z) (x²+y²) I
    K(z) = |(1+z)/2|² = (1+Re z)/2.

This coefficient can be read off from a matrix product. It also measures a two-dimensional area ratio. Multiplying C₊ on the left by G† brings the output back to the same X,Y plane. The real determinant of that map on the plane is K. The complementary order component carries 1−K in squared norm. Nothing is dissipated when both components are kept.

| z | G | K | Squared norm left in the odd component for A=X |
|---|---|---:|---:|
| 1 | I | 1 | 0 |
| −i | quarter phase | 1/2 | 1/2 |
| −1 | −Z | 0 | 1 |

At the last step both words are unitary. Randomly choosing one keeps squared norm one. They cancel only when their amplitudes are added before the norm is taken. This difference rules out interpreting ordinary ignorance of order as coherent addition.

**Why this is the same transverse experiment.** Insert a small change E before and after G in equal halves. Differentiating exp(sE/2) G exp(sE/2) at s=0 gives C₊ for A=E. For E in the span of −iX/2, −iY/2 the two output columns, translated back by G†, have determinant K. For G(t)=diag(exp(−iωt),1) this is exactly cos²(ωt/2). Thus the earlier Jacobi width calculation has an explicit finite matrix realization. No equation of geodesic deviation enters this computation.

### What entropy sees

Conjugating X by G gives (Re z)X − (Im z)Y. Use the bias triple (Re z,−Im z,0) in the [pooled charge experiment](../otherness/Pooled.lean). The two mismatch rates satisfy

    1−2qₓ = Re z / 3                  1−2qᵧ = −Im z / 3
    K = (1+3(1−2qₓ))/2               4K(1−K) = 9(1−2qᵧ)².

Taking only the entropy of the second bit loses the branch. At both endpoints it is one bit. If z=exp(−iωt) and H denotes the entropy in bits of that second comparison,

    K″(0) = −ω²/2 = (9 ln 2 / 2) H″(0).

The derivative needs a continuous phase and a clock. The three finite rows do not. For the [particular homogeneous model](../focusing/Focus.lean), −K″(0) also equals Ric(k,k) at the matched rate. This is an equality between specified constructions. It does not imply that a laboratory beam must follow K.

## 2. Recover the metric from a shared answer and clocks

Take smooth two-by-two unitary transformations as the **candidate event space**. Regard two transformations as incident when some nonzero input has exactly the same output under both. Equality here includes phase. Define

    D(U,V) = |det(U−V)|².

The [finite incidence proof](Incidence.lean) shows that incidence is precisely D=0. The determinant product rule gives D(LUR,LVR)=D(U,V) for unitaries L,R. Thus no extra left/right symmetry axiom is needed for this comparison. The connection between the unitary chart and compactified Minkowski space is classical. See [Jadczyk on the Cayley transform](https://arxiv.org/abs/1008.4703).

At U write the tangent as U S(v) with S(v)=−i(tI+xX+yY+zZ)/2. For a smooth path with that derivative,

    lim D(U,U(s))/s⁴ = |det(U S(v))|² = (−t²+x²+y²+z²)² / 16.

This follows by taking the limit of det((U(s)−U)/s). Singular tangent directions are realized by the curves U exp(sS(v)) because S(v) then has a nonzero kernel. Conversely a curve incident with U has singular tangent. The local cone therefore follows from incidence alone. The sign convention designates the central direction as timelike.

If the **full magnitude** D is part of the calibrated record, its quartic coefficient fixes the quadratic form up to the sign convention and choice of units. With only the binary incidence bit, any smooth Lorentz metric with these null directions has the form ĝ=exp(2f)g, where g is the translated determinant form. [The algebraic step](Incidence.lean) reuses the repo's nine-direction result. The unknown f can vary with position.

### Two marked phase clocks suffice, and a single one can fail

Take the two one-parameter operations from the positive projectors of X and Z. The corresponding generators in the real coordinates of S are kX=e₀+e₁ and kZ=e₀+e₃. Require at **each starting point** that repeating equal phases gives equal affine steps on those two null curves. Units may differ between curves. This is a clock assumption about two families, not two isolated samples.

For g, bi-invariance gives the geodesics U exp(sS(k)). For ĝ the acceleration of such a curve changes by

    2 df(k) k − g(k,k) grad f.

This is the conformal connection formula, obtained by substituting exp(2f)g into the Koszul formula. See also [the conformal affine parameter relation](https://arxiv.org/pdf/1912.04988#page=17). Thus the two null clock hypotheses say kX(f)=kZ(f)=0 everywhere in the left-invariant frame. Differentiating identically zero functions gives

    [kZ,kX](f)=e₂(f)=0
    [kX,e₂](f)=e₃(f)=0.

Now e₀(f)=e₁(f)=0 too. Hence df=0, so the factor is constant on each connected component. The metric is bi-invariant up to this overall unit, and its Levi-Civita connection is fixed. One initial unit comparison fixes the remaining constant. If a **timelike** central phase is available as a freely falling affine clock at every point, the same acceleration formula forces df=0 from this one family alone.

**Deletion witness.** Keep just the Z projector. Right multiplication by diag(exp(−is),1) leaves the second column unchanged. Therefore f(U)=c(1−Re U₂₂) leaves every such phase curve affine, even though f varies elsewhere. Along the opposite projector at identity, f(0)=f′(0)=0 and f″(0)=c. The four-dimensional conformal Ricci change on this null ray is −2f″+2(f′)², so the original 1/2 becomes 1/2−2c. Taking c=1/4 makes it zero. Conjugation gives the same obstruction for any single rank-one phase family. Thus two is minimal within this class of clocks. [Clocks.lean](Clocks.lean) verifies the covector calculation, bracket closure, exact invariance and second derivative. The smooth manifold steps and Ricci transformation are written arguments.

The clock premise is stronger than checking any fixed finite number of binary subdivisions. For example a conformal scale periodic in arg det U with period π/8 has the same integral over every step of length π/8 along either projector. It can still vary inside a step.

## 3. A separate route to curvature without choosing a metric

Every group already supplies point reversal

    sₓ(y) = x y⁻¹ x.

It fixes x, undoes itself, and conjugates other point reversals to the reversals at the transformed points. Each identity is checked in [Reversal.lean](Reversal.lean). These maps make sense even on a finite group. A differential curvature tensor requires the smooth extension.

Consider a left-invariant affine connection specified in the left frame by a bilinear map A(u,v). A parallel vector has body derivative v′=−A(u,v). At identity inversion sends the velocities to −u and −v. Along a path U, the inverted vector's body coordinates are −U v U⁻¹. Differentiating at identity gives A(u,v)−[u,v]. If inversion carries parallel vectors to parallel vectors, this must equal −A(−u,−v). Bilinearity now forces

    A(u,v) = [u,v]/2,          R(u,v)w = −[[u,v],w]/4.

Conversely this A satisfies the identity. Left invariance gives the same argument about every basepoint when the point reversals are required to preserve the connection. Equivalently each point reversal is a left translation composed with inversion and the inverse left translation. No choice of metric enters this selection of a connection. The premise is covariance under reversal of the **whole comparison**, stronger than the mere ability to invert a matrix or retrace a single path.

Why keep that premise explicit? For any real c take A_c(u,v)=c[u,v]. All these connections preserve the determinant metric. They give identical acceleration terms A_c(v,v)=0 in the left frame, identical geodesics and the same algebraic readings. But

    R_c(u,v)w = c(c−1)[[u,v],w].

For the fixed null direction kZ and screen vector e₁, g(R_c(e₁,kZ)kZ,e₁) is c(1−c). It changes from 0 to 1/4 between c=0 and c=1/2. The [Cohen recovery criterion](../../forcing/Cohen.lean#L174) checks failure of recovery on this record. The chosen witness does not posit two different Levi-Civita connections for one metric. The alternatives have different torsion, and metric geodesic focusing cannot be read from a torsionful curvature by the torsion-free Jacobi formula.

## 4. Scope and replay

The matrix experiment recovers an area factor without any spacetime construction. The other two routes answer different questions. The clock route reconstructs a metric, up to one global unit, among smooth Lorentz metrics compatible with the specified incidence. The reversal route picks a canonical affine connection from group operations and covariance. They agree on the determinant geometry.

What remains is the physical identification of events, clocks and freely falling probes with these matrix operations. None of these calculations singles out that identification from the two finite relations X²=Z²=I and XZ=−ZX, or specifies independent matter dynamics.

[Clean replay](replay.log) rebuilt 25 Lean modules including four new files against the compiled v6 checkout at b52ee00427ee9f7ac1e694f1b616ac3aac4450c8, then ran the exact [SymPy checks](verify.py). The coordinate identities, directional derivative implications, matrix relations and recovery counterexample are checked in Lean. The manifold interpretation, differentiation of reversal and conformal metric arguments are presented here. SymPy separately checks the inversion derivative and the real determinant of the two output columns.

Run from this folder with Lean 4.36.0, Python 3 and SymPy 1.14.

    bash replay.sh /absolute/path/to/obelisk-v6

The archive includes local dependencies. The built v6 checkout remains external.
