# From exchange to single-qubit dynamics

12 December 2026 · Obelisk

**A whole exchange tells us where we arrive. It leaves open how we got there.** Three preserved products determine the form of a differentiable motion. One reproducible half-step of a signed exchange makes the available rotations dense, given the two signed controls below. A sign test on successive halves selects one interpolation of that exchange.

[Main Lean theorem](Derivation.lean#L43) · [Half-step theorem](Roots.lean#L69) · [Clock theorem](Clock.lean#L41) · [Verification log](check.txt)

## Inputs and conclusion

| Input | What follows |
|---|---|
| The [earlier comparison construction](../second/README.md), with its endpoint rule | Four charges, their sum and the overlap pairing |
| A signed lift with equal square sign on the active charges | Three anticommuting units, each squaring to minus identity |
| A real linear span and a differentiable action of additive time preserving the unit and three cyclic products | A unique pure quaternion generator and the Hamiltonian form of evolution |
| Two signed controls on three real responses, plus a repeatable square root of one control | Arbitrarily accurate approximation of every proper rotation |
| A signed quarter turn with successive coherent, orientation-preserving halves retaining positive transverse contrast | A unique evolution on dyadic fractions of the exchange and a unique continuous extension |

The last three rows answer different questions. A control set need not be an autonomous trajectory. Time, a physical control, an absolute rate and the interpretation of the responses as probabilities are inputs where used.

## 1. Three exchange identities force the generator

Use the [previous sign convention](../second/Pauli.lean) and write

$$
 A=i\sigma_x,\qquad B=i\sigma_z,\qquad C=i\sigma_y.
$$

The order is $X,Z,Y$. The signed product gives $AB=C$, $BC=A$, $CA=B$. Reversal changes the sign. Each active unit squares to $-1$. [Lifted.lean](Lifted.lean#L18) imports the actual sign function and checks this multiplication on the quaternion basis. The finite signed set alone contains no square root of an active unit. Taking real linear combinations of the four basis elements is the step into the quaternion algebra $\mathbb H$.

Consider real-linear maps $T_t$ on that algebra with $T_0$ the identity, $T_{s+t}=T_s T_t$ and $T_t(1)=1$. Assume differentiability at zero. Require only the three cyclic products to hold for the transported frame. For example, $(T_t A)(T_t B)=T_t C$.

Let $D$ be the derivative at zero and put $u=DA$, $v=DB$, $w=DC$. Differentiation gives

$$
 uB+Av=w,\qquad vC+Bw=u,\qquad wA+Cu=v.
$$

Here is a direct way to solve them. Denote the scalar component by a subscript $0$ and the other components by $A,B,C$. The first scalar equation gives $w_0=-u_B-v_A$. The $B$ component of the second equation gives $u_B=w_0-v_A$. Together they force $w_0=0$ and $u_B=-v_A$. Cycling gives the other two scalar zeros and antisymmetries. The diagonal equations read $w_C=u_A+v_B$ and its cyclic variants, so all three diagonal entries vanish.

The remaining three coefficients determine

$$
 K=\tfrac12(v_C A-u_C B+u_B C),\qquad D x=Kx-xK .
$$

Substitution verifies the equation on the three generators, and both sides vanish on $1$. The scalar part of $K$ is fixed to zero because it would commute with everything. [Tangent.lean](Tangent.lean#L48) proves the equivalence and uniqueness. [Exact elimination](verify.py) gives ranks 4, 7 and 9 for one, two and three cyclic tests on the twelve real coefficients. Each test matters in this family.

### From the derivative to the evolution

Time composition gives $\partial_t T_t x=[K,T_t x]$. Differentiate $e^{-tK}(T_t x)e^{tK}$. Its derivative vanishes, so the value is its initial value $x$. Therefore

$$
 T_t x=U(t)xU(-t),\qquad U(t)=e^{tK}.
$$

The lift has unit norm because $K$ is pure. [Flow.lean](Flow.lean#L32) proves the exponential law, norm, derivative and uniqueness. [Derivation.lean](Derivation.lean#L43) connects the assumptions directly to this solution. Length preservation and a Hamiltonian were not hypotheses.

As a complex matrix $K$ is traceless and anti-Hermitian. With the active convention and $H=i\hbar K$, the state-vector and density-matrix forms are

$$
 i\hbar\,\dot\psi=H\psi,\qquad i\hbar\,\dot\rho=[H,\rho].
$$

Indeed, apply $U(t)$ to a column, or extend conjugation complex-linearly to the full matrix algebra and apply it to $\rho$. The traceless Hamiltonian is unique. Adding a real multiple of the identity changes the column's global phase and leaves conjugation unchanged. The probability interpretation of $\rho$ is separate. Compare the [standard time evolution equations in MIT's notes](https://ocw.mit.edu/courses/22-02-introduction-to-applied-nuclear-physics-spring-2012/b5106a499ae03e36b5a2e002355668f9_MIT22_02S12_lec_ch6.pdf#page=3).

**Continuity suffices in the written argument.** In finite dimension a continuous action has $M_h=\int_0^h T_s\,ds$ invertible for sufficiently small positive $h$, since $M_h/h$ tends to the identity. Then $T_t M_h=\int_t^{t+h} T_s\,ds$ is differentiable. The Lean proof takes differentiability at zero directly.

**A symmetry limit.** If one fixed motion commutes with all signed charge conjugations, $T_t A$ must commute with $A$ and similarly for $B$. The same holds for their initial velocities. [Lean proves](Lifted.lean#L31) that these conditions force $K=0$. A nontrivial motion needs a choice of control or preparation that distinguishes a direction. A family of possible motions can still transform symmetrically.

## 2. A finite test for dense control

In the response coordinates for $A,B,C$, make two reversible operations available,

$$
 F(x,y,z)=(x,-z,y),\qquad G(x,y,z)=(-y,x,z).
$$

They preserve the three products. They are signed automorphisms of the frame, distinct from the individual quaternion units. If these operations preserve a candidate signed multiplication, they also preserve its square signs. Since they move any active label to either of the others up to sign, all three square signs must agree. In the [previous refinement calculation](../second/Changes.lean#L134) this selects exactly `qCone`. This replaces the equal-sign requirement by a test of which exchanges can actually be implemented. The generated group has 24 elements. [The finite check](verify.py) exhausts them and finds no square root of $F$. This supplies a model in which the current algebra and exchanges hold but no arbitrary rotations are attainable.

**Additional operational test.** Can one repeat a single real-linear control $R$ twice and obtain $F$ on all three basis responses?

Every such $R$ commutes with $F$. It preserves the fixed axis and the other two-dimensional subspace, on which commuting with a quarter turn gives complex scalar multiplication. Squaring determines every possibility,

$$
 R(x,y,z)=(e x,c(y-z),c(y+z)),\qquad e^2=1,\quad c^2=1/2.
$$

[Roots.lean](Roots.lean#L20) proves this for an arbitrary real-linear square root. Preserving the signed cyclic product additionally forces $e=+1$, since the product of the transported $B,C$ equals $A$. The dense-control argument even tolerates $e=-1$.

Put $S=GRG^{-1}$ and $W=R^3S$. Conjugating the **same** root coordinates the two sign choices. For $h=ec$ the action is

$$
 W=\begin{pmatrix}
 h&0&h\\
 1/2&-h&-1/2\\
 1/2&h&-1/2
 \end{pmatrix},\qquad h^2=1/2 .
$$

This is a proper rotation with trace $-1/2$. Its planar trace is $2\cos\theta=-3/2$. Put $p_n=2^n(2\cos n\theta)$. Then $p_0=2$, $p_1=-3$ and

$$
 p_{n+2}=-3p_{n+1}-4p_n .
$$

Every positive-index term is odd. A return would give $p_n=2^{n+1}$, impossible. [Trace.lean](Trace.lean) checks the recurrence obstruction. [Subdivision.lean](Subdivision.lean#L77) also proves nonreturn directly by following a vector in the invariant plane. [The combined theorem](Roots.lean#L69) covers every branch of the square root.

**Why the closure contains all rotations.** Powers of an infinite-order rotation are dense in its axis circle. The closure also contains every conjugate circle by $F,G$. The span of the orbit of any nonzero axis contains a coordinate axis by adding a vector to its half-turn about a coordinate with nonzero component. Signed exchanges carry that coordinate to all three. Thus three conjugate axes are linearly independent. Multiplying their three circle motions has an invertible derivative at the identity. The inverse function theorem gives a neighborhood of the identity. A subgroup containing such a neighborhood contains all of connected $SO(3)$. This last passage is a written proof.

Finite words can approximate all single-qubit rotations. Exact physical availability of every limit is an additional closure assumption. This is the familiar single-qubit mechanism of Clifford plus a half-quarter turn. See [Boykin and colleagues on irrational rotations](https://arxiv.org/pdf/quant-ph/9906054#page=4). The claim concerns one qubit.

### Recovering the state space under an operational interpretation

Suppose the three readings are expectation values in $[-1,1]$ with a closed convex attainable set preserved by the controls. Assume at least one reading can attain $+1$. Closedness gives invariance under every limiting rotation. Any vector longer than one could then be rotated to exceed a reading bound. A certain answer gives a vector of length at least one. Its orbit and mixtures fill exactly the unit ball. A binary probability affine under mixtures with attainable extrema zero and one has the form $(1+n\cdot r)/2$ for a unit direction $n$, by taking the extrema of its affine expression on the ball. This argument requires the stated interpretation, closure, calibration and mixing.

## 3. Which clock implements a given exchange?

Call one implementation of $F$ one tick. The two lifted paths

$$
 U_0(t)=e^{\pi t A/4},\qquad U_1(t)=e^{5\pi t A/4}
$$

give identical conjugations at every integer tick. Their lifts differ by $(-1)^n$ at integer $n$. Start with a certain positive $B$ response. In the bias interpretation the probability of the same answer at half a tick is

$$
 P_0=\frac{2+\sqrt2}{4},\qquad P_1=\frac{2-\sqrt2}{4}.
$$

These are conditional predictions of the two possible clocks, approximately 85.36% and 14.64%. No measurement has been made. One half-step distinguishes these two candidates but cannot exclude all faster windings.

**A sufficient sign rule.** Suppose the exchange admits successive identical orientation-preserving halves, $R_0=F$ and $R_{n+1}^2=R_n$. Require the initial transverse contrast to remain positive after each single fractional step $R_n$ for $n\ge1$. For a binary reading this means the original answer is more likely to survive than to flip.

Every $R_n$ commutes with its power $F$, so it preserves the axis and acts by complex multiplication on the $B,C$ plane. Its finite order forces unit modulus there and the axial sign is positive by orientation. Write the plane multiplier as $c_n+i s_n$. Here $c_0=0$, $s_0=1$. The two square roots are opposites. The sign rule selects one by $c_{n+1}>0$. Equivalently

$$
 c_n=2c_{n+1}^2-1,\qquad s_n=2s_{n+1}c_{n+1}.
$$

[Clock.lean](Clock.lean) proves existence and uniqueness of this sequence,

$$
 (c_n,s_n)=\left(\cos\frac{\pi}{2^{n+1}},\sin\frac{\pi}{2^{n+1}}\right).
$$

Powers determine the motion on all dyadic fractions of a tick. The displayed trigonometric function extends it continuously, and density makes that extension unique. For a physical tick duration $\tau$, the resulting lift and Hamiltonian are

$$
 U(t)=\exp\left(\frac{\pi t}{4\tau} A\right),\qquad
 H=-\frac{\pi\hbar}{4\tau}\sigma_x
$$

up to an added scalar in $H$. The duration $\tau$ still needs calibration. No finite number $N$ of bisections fixes every winding. Adding $2\pi\,2^N$ to the rotation rate per tick leaves all tested dyadic rotations through depth $N$ unchanged.

## Verification and boundaries

The [proof log](check.txt) covers eight dynamics modules and three prior modules. The Lean result is a theorem on real quaternion actions. The complex interpretation, continuity reduction, density argument, convex-state argument and extension from dyadic times are written above. The [exact Python checks](verify.py) verify ranks, branches, the finite group, axis spans and the two clock predictions. The proof covers autonomous reversible dynamics. It supplies no interaction between separate qubits, measured energy scale or selection of an external clock by bare otherness.

Reproduce from this directory with Python 3 and SymPy (tested with 1.14.0). A full replay needs the prebuilt Obelisk v6 checkout at the commit in the log, including its Mathlib dependency. It uses Lean 4.36.0 with warnings as errors and compiles the included sources into a temporary directory.

    python3 verify.py
    bash check.sh /path/to/obelisk-v6
    shasum -a 256 -c SHA256SUMS
