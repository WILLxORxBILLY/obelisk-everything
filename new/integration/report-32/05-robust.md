# 32.5 · The actual two-write cutoff is four localized labels

## What is forced

The six-label proof in §32.2 admits a sharper, stable version. Say a binary space of logical Pauli labels is **localized** on the sender remainder if each of its observables can be read there after the terminal split. More precisely for each Hermitian representative $P$ there must be a Hermitian contraction $H_P$ on the retained space with
$$
             \|P-V^*(I\otimes H_P)V\|_{\infty}\le\eta .
$$
Here $V$ is the sender isometry of an otherwise arbitrary perfect protocol, in the fixed decomposition of §32.1. The bound is on the full logical space. There need be no common measurement of the different $H_P$.

**Theorem 5.** For two writes any such binary space has dimension **at most four** when $\eta<1/(6\sqrt3)$. The exact dimension four is attained by the two quaternionic maps. In particular a five-qubit implementation by a Clifford circuit and arbitrary individual Pauli rotations must use at least two rotations. The bound is independent of all earlier twists. It is a necessary test for non-Clifford protocols as well.

## What is supplied

Use any fixed old Pauli basis as before. A dimension counts independent binary labels, not the number of mutually commuting observables. The error parameter here measures localization by the retained system. All service and recovery obligations are still exact. The statement does not replace an arbitrary terminal algebra by a Pauli algebra.

## Minimum repair and proof

Take five independent labels and let $f=q\circ p$ on their span. We claim that some singular plane for $f$ has **commuting** old observables. If not, their binary alternating form $g$ would equal one on the two generators of every singular plane.

If a singular three-space exists, take $u,v,w$ independent there. Then $g(u,v+w)=1+1=0$ is a contradiction. The remaining cases are as follows, by the binary Witt decomposition.

* If the polar radical has dimension three or five, the singular subspace has dimension at least three. For a nonzero linear restriction to the radical, take its zero subspace there and lift a Lagrangian of the nondegenerate part using a radical correction. For a zero restriction the radical suffices.
* For radical dimension one with singular generator $r$, only the minus four-dimensional quotient remains. The five nonzero singular quotient points sum to zero. Pairing their lifts with $r$ gives the impossible odd sum.
* For radical dimension one with nonsingular generator $r$, every nonzero singular $u$ has three incident singular planes. In $u^\perp/\langle u\rangle$ the induced form is a hyperbolic pair with one nonsingular radical. The three nonzero singular points sum to that radical (coordinates $10,01,11$ with final bit their product). Thus $g(u,r)=1$ for every nonzero singular $u$. On any singular plane the three nonzero points sum to zero, a final contradiction.

[Elimination on every quadratic table](five.py) checks all 32,768 possibilities independently. In dimension four, 903 of the 1,024 refinements pass this particular necessary test.

Choose the commuting plane and a last line $y$ with the corresponding front stabilizer support. Its three old observables act, up to signs and a common conjugation, as $A,B,AB$ with $A,B$ commuting Hermitian involutions. They need not be independent on the old factor. Write $D_j$ for those three involutions. The real parts obey
$$
                 \sum_j\|\Re D_j\|_F^2\ge16 .
$$
Indeed decompose into joint spectral projections $P_s$ indexed by the four binary characters. Then
$$
 \sum_j\operatorname{Tr}(\bar D_j D_j)
   =4\sum_s \operatorname{Tr}(\bar P_s P_s)-16\ge-16.
$$
Use $\|\Re D_j\|_F^2=(16+\operatorname{Tr}(\bar D_j D_j))/2$. This estimate includes zero spectral projections.

The actual 4,320 rays obey the second moment identity
$$
 E_x (x^t H x)^2 =
 \frac{(\operatorname{Tr}H)^2+2\|H\|_F^2}{16\cdot18}
$$
for real symmetric $H$. This follows directly by expanding in the signed symmetric words. Their line coefficients have second moments 1 on the identity, $1/9$ on each of the other 135 and zero cross terms, by [integer enumeration](orbit.py). Therefore one of the three logical Pauli tests on some admissible two-write history has expectation of magnitude at least $\sqrt{1/27}$. Indeed the sum of the three squared means averaged over the first inputs is at least $1/9$.

Perfect recovery makes all retained expectations constant. For each such test that constant has magnitude at most $\eta$, since the logical Pauli averages to zero over the coordinate histories. Its logical expectation can thus never exceed $2\eta$ in magnitude. This proves the bound. For exact attainment, the two one-slot Clifford extractions each retain one qubit. Pulling back the two retained Pauli pairs gives four independent labels. This also shows why strengthening the odd-plane argument to force a still smaller localized space would be false.

Finally start with the full sixteen independent label coordinates. Through a Clifford gate all the surviving labels remain Paulis. At each additional arbitrary Pauli rotation, restricting to the commuting subspace loses at most one binary dimension. Dropping the coordinates of five sent qubits loses at most ten. Hence fewer than two such rotations would retain five independent labels. The same obstruction excludes an isometry within operator norm $1/(12\sqrt3)$ (strict inequality) of that circuit, by expanding the difference of the two compressions and using the two unit norms. This precision estimate concerns the installed sender, with a common dilation.

## Next irreducible reduction

A generic nonlinear change of basis need not localize even a single Pauli in the prescribed coordinates. To exclude all quantum dimensions below 64 using this result one would need a theorem forcing localization from the other constraints. No such implication is assumed here.
