## 28.21 · Which tests have to be purchased?

With $r$ the rank of prepared hidden rows, rows reachable through length $j$ span a nested chain. Equality at consecutive lengths gives invariance, so the span stabilizes by $k-r$. Compare these spanning rows with their one-step extensions. Identity agreement supplies $r\ge3$ by the homogeneous rank of the diamond. Hence length $k-2$ suffices, using $8(2^{k-1}-1)$ probabilities. This is the v6 four-state stabilization proof with the dimension retained. A compact existential test can instead guess the two mean columns, four probability rows, gates and an orthogonal projector onto the reachable span or any invariant overspace. Impose inclusion of the rows, invariance, the identity responses and annihilation of the two one-step errors by the projector. This has $O(k^2)$ real variables and polynomially many bounded-degree constraints, before encoding the algebraic angle constants. For fixed $k$ and variable angle this is an effective basis for 28.20. No hidden preparation clock or recourse to observations of the hidden span is needed.

Each individual reflection has a qubit implementation for all words. Encode the planar vector in two real Bloch coordinates. Conjugation by the Pauli matrix along the reflection axis reflects the plane, and mixing with an orthogonal-axis conjugation attenuates by $a$. A one-level device cannot distinguish the given preparations. A common **open** qubit thus has sharp dimension two. For BM-010 the sharp exact common classical dimension is four even on the short menu, by its positive distance and the signed-axis permutation construction with a random inversion. This compares an isolated response service. Tying it to the existing panel changes the answer.

At $\delta=\pi/6,k=4$ the old exact cutoff is $\sqrt{2/3}$. At $\delta=P$ one may have a $k$-cycle only with full use of the $k$ states at $a=1$. At $\delta=0$ the axes coincide and the rigidity assertion excludes that endpoint. We use no continuity inference across the unresolved interval.

<!-- page -->

## 28.22 · The asymmetric optimizer fails by two letters

Fix the algebraic BM-010 design. In the archived [certificate](source/bm7.json) use the stationary_design box and the unique stationary root described by BM-010 §2. Thus $ab=1/\sqrt3$, $\lambda=1/2$, $a\approx0.760309,b\approx0.759363$. Write $Z=\operatorname{diag}(1,-1)$, $X$ the coordinate swap. One of the two optimal three-state centers has signed contrast matrices
$$
 C=\begin{pmatrix}1+r&h\\-r&1+r\end{pmatrix},\qquad
 C_A=(a-r)Z-rX,\qquad C_B=-rZ+(b-r)X.
$$
The other transposes $C$. The coordinates $(r,h)$ are approximately $(0.0194351,0.0172513)$. We rely on the original computer-assisted isolation and classification. The new conclusion concerns **all continuations** of these data.

For any three-state model with invertible initial contrast, subtract the minus-prepared hidden rows from their positive counterparts to obtain $W$. Then $C= WQ$ for the two mean columns $Q$. The rows of $W$ span the whole zero-mass space. Hence
$$
 C_{uv}=C_u C^{-1} C_v
$$
by expressing $WT_u$ in that basis. No centering is necessary. A contrast discrepancy gives a probability error at least a quarter as large. The actual centers are centered about the common stationary law as checked by the [reconstruction](source/exact_intervals.py), so this is exact. The second center gives $C_{w^\mathrm{rev}}^\top$.

Already $AB$ for the first and $BA$ for its dual give errors above $0.01016$, more than twice the original $r/4$. Compactness and the BM-010 classification imply the minimum on the length-two menu is **strictly greater** than $r/4$. This conclusion concerns all three-state competitors, whereas $0.01016$ is only a witness against the two centers.

<!-- page -->

## 28.23 · The exact worst continuation and a strict improvement

The first center's maximum over **all** words occurs at $ABAB$, on the Z preparation and Z probe. Its exact value is
$$
  \frac14\left|\frac13+
          (C(C^{-1}C_A C^{-1}C_B)^2)_{22}\right|
        \ \in\ (0.0129003633303,0.0129003633305).
$$
The dual attains the same error at $BABA$. These centers are not optimal for the continuing problem. Keep the first center's preparations and gates. Multiply its second mean column by $1001/1000$. The archived slack exceeds $0.07$ throughout that column. The new all-word error is less than $0.012885$. In particular localization at a stationary one-letter optimum would eliminate better continuing models.

**Certificate.** The [integer audit](bounds.py) encloses the four root parameters in cells of width $10^{-19}=\eta$. It forms the rational inverse products at the left endpoints with one downward rounding per entry. Both $C$ inverses have infinity norm less than two by the determinant. Both one-letter numerator errors have row norm at most $3\eta$ and the initial error at most $2\eta$. By the inverse difference identity, including rounding, each transition error is below $30\eta$. The grid transition norms are below $0.759$, so the exact ones are below $0.76$. Both initial norms are below $1.05$. Through length thirteen each rounded multiplication adds at most $2\eta$ in row norm, and the norm of every propagated matrix stays below two. Thus the probability error of the computation, even with the read change and target rounding, is below $10^{-14}$. The winning gap exceeds this allowance twice.

Enumerate the 16,383 words through length thirteen. From fourteen on, even with the change, the sum of the separate norm bounds divided by four is at most
$$
 (.761^{14}+1.05\cdot1.001\cdot .76^{14})/4<.01284 .
$$
This closes the infinite tail. The exact continuing optimum is still unknown.

<!-- page -->

## 28.24 · An arithmetic obstruction for finite phase memory

Return to the separate Fibonacci height problem of [27.4–11](../27/CONTACT.md). Keep that notation for $F_i,N_i,\xi,\phi,B,d,m,z$. Here $m$ denotes the transcendental ceiling. Let the two rational affine updates have linear parts $r_l Q_l$, where $Q_A,Q_B$ commute and generate a finite group of rational matrices, $r_l$ are nonzero signed rationals with $d>0$. Translations and the final affine read with row $\ell$ are rational. Absorb a fixed outside prefix (such as the initial A of $L$) in the read.

**Theorem.** The height cannot equal $m$ when
$$
 B\le R=\xi\phi^j\le\phi^2d-B
$$
for some integer $j$, provided $\ell Q_{F_i}=\pm\ell$ for infinitely many $i$. The condition is decidable on the finite group pair by Fibonacci iteration. In particular **any** common rational finite-order phase per letter, of any size, satisfies this last condition. The Fibonacci lengths hit zero modulo the order infinitely often by invertibility of the pair recurrence. This allows vector rotations with no rational scalar mode. No maximum or stochastic realization is assumed.

**Proof.** Write the composed map at $F_i$ as $a_i+V_i x$, $V_i=u_i Q_{F_i}$, and its fixed point as $s_i$. The scalar products $|u_i|$ decay exponentially by balance. The phases stay bounded. Thus $s_i$ tend to the infinite evaluation. Set
$$
 b_i=(I-V_i)a_{i+1}-(I-V_{i+1})a_i .
$$
Commutation gives $b_i=-V_i b_{i-1}$, so $b_i$ is a sign times $V_{i+2}$ applied to a fixed rational vector, by telescoping the Fibonacci product. And
$$
 s_{i+1}-s_i=(I-V_i)^{-1}(I-V_{i+1})^{-1}b_i .
$$

<!-- page -->

## 28.25 · Cancellations and the unpriced phase trap

On the specified subsequence, the affine read of $s_i$ has denominator cleared by $K H_i(1\mp u_i)$ with $H_i$ the prime product of 27.9. Indeed $\ell(I-V_i)^{-1}=\ell/(1\mp u_i)$. The finite group contributes only fixed denominators to translated terms. This distinction matters. Clearing the full matrix determinant would charge the scalar exponent once for each coordinate.

Pass to a subsequence fixing the phases and signs. Telescope the displayed differences to infinity. When the projected leading coefficient survives it is a nonzero rational multiple of $|u_{i+2}|$, with relative error $O(e^{-dN_i})$. The later terms have the additional factor $O(|u_{i+1}|)$ and the two inverse corrections are $O(|u_i|)$. Thus 27.6–7 exclude equality, including endpoints, at $D=\phi^2d$ with the same exponential regularity as 27.9.

If the coefficient vanishes the absolute error is $O(e^{-(D+d)N_i})$. In the integer comparison of 27.6 the first term is now negligible even relative to the contact term because $2R\le2(D-B)<D+d$ using $B\ge d$. At $R=B$ the limit remains transcendental. At $R>B$ we obtain a strictly positive integer tending to zero. This deals also with a vanishing read.

For example a common order-three rotation on a rational plane with discounts $1/2,1/3$ is excluded. Independent order-three rotations on separate blocks need not have simultaneous phase return since consecutive Fibonacci counts are coprime. Interleaved affine offsets alone do not justify scalarizing such a device. And the exponent interval can be empty, as for equal $2/3$ discounts. No claim of general rational impossibility follows. This calculation addresses the original equality question independently of the controlled reflections and charged tape.
