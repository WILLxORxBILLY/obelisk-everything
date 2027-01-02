# 34.4 · An explicit sender with neither local algebra

## What is forced

**Theorem 3.** At $Q=64$ all sharp old-only questions and all sharp front-only questions can disappear simultaneously with perfect recovery. The entire readable algebra is a joint matrix factor of order four. This is a constructive counterexample to inferring a readable local question from exact recovery, even for Clifford extraction. It also shows the rank test survives inside the subproblem with both local algebras trivial.

## What is supplied

Use the real product tape as an allowed installation. The calculation starts with the hyperbolic pairs of the [ten-case source](inputs/source.json), as reconstructed by [orbit.py](orbit.py). The Pauli coordinates below name positions in those pairs. The terminal isometry is a mathematical unitary, supplied as permitted in the recovery game. This does not infer a controlled quantum gate from a native bit comparison.

## Minimum repair and proof

An ordinary product of two single-slot quaternionic senders masks the real products but retains local algebras. Modify what the retained labels mean. For two-bit $u,v$ define the binary linear address
$$
 d(u,v)=u_1(X_1+Z_1)+u_2(X_1+X_2+Z_2)+v_1 Z_3+v_2 Z_4 .
$$
Read $+$ as other. The first two words have charge one, compare to one and are perpendicular to the last two. The last two span a singular plane. Consequently $q(d(u,v))=u_1+u_2+u_1u_2$, the indicator of nonzero $u$. Use the joint space
$$
                 W=\{(d(u,v),d(v,u)):u,v\in\mathbb F_2^2\}.
$$
Both projections are injective. Exactly six nonzero members have one skew factor and nine have two. The two local charge readings suffice to detect every nonidentity member, while either alone loses three. F9 change followed by other computes their union. This target has degree four on the raw bits, requiring at least three binary multiplications in a Boolean straight-line circuit with XOR free. With two multiplications every term has degree at most three, since the first product is idempotent if it occurs on both sides of the second. The two local tests and their union attain three. [Joint.obl](Joint.obl) checks the last step separately on the actual joint space.

The joint commutation form is a sum of the two symplectic plane forms. The sixteen Hermitian representatives therefore span $M_4$ with multiplicity 64. Diagonalize the two commuting logical $Z$ generators. Their common positive eigenspace has dimension 64 since all three nonidentity words have trace zero. Choose one orthonormal basis of it. The remaining bases are its images under the commuting $X$ flips. Use the inverse basis transform to send the multiplicity and retain the two logical qubits. This is one fixed unitary. The [matrix replay](price.py) constructs it explicitly with no arbitrariness in the seed basis. In its output ordering retained comes first. The columns of $W_{\mathrm{mat}}/2$ are the four bases, with integral real and imaginary parts before division by two. It checks the full Gram and all sixteen intertwining equations.

On every real product all nonidentity retained coefficients vanish because at least one slot is skew. This gives $I_4/4$, including all earlier real blanks and rotations. On a path the receiver has four orthogonal columns of equal length $1/2$ in the 64-space. Multiply by two to obtain a frame. A unitary sends its ordered columns to a fixed frame, with the actual path phase included. Controlled on the declared path register this restores the superposition with its reference and leaves fixed entanglement. The path is never given to the sender. There is no message identifying a chosen frame.

Since the transform is onto, every retained pullback lies in the span of precisely these sixteen Paulis. A local operator on one slot is a combination of words with the other address zero. Injectivity makes the intersection scalar on either side by trace orthogonality. This excludes *all* sharp local questions, including non-Pauli projections in unanticipated bases. Deleting the two radical terms in each slot preserves every product marginal but reinstates three nonidentity local words per slot. The double-skew lower bound applies to both designs.

## Next irreducible reduction

The construction gives exactly the six-qubit endpoint, with the known sharp price under three readable labels. Triviality of the local intersections cannot supply the missing converse at 32. One must study the entire joint channel and its rank. The following exclusion works without assuming a readable Pauli.
