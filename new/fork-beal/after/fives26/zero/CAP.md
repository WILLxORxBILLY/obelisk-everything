# One unreduced six-cell block still forces the diagonal bill

[Mixed criterion](MIXED.md) · [Inhabited slices](../saturated/README.md) · [Failure beyond the support hypothesis](../probes/README.md)

## Theorem

Take the free parts of the operands of **any** n-gate residual program. Let d be their joint rank, equivalently the dimension of the sum of the images of the two class axes in the $2n$ operand slots. Let the larger axis have k sites and the other ℓ. If the attained image of the larger axis contains
$$T+\Gamma,\qquad \dim T=2k-2,$$
with T linear and $\Gamma$ the six actual labels embedded by an injective linear map of four-space **independently of T**, then $2n\ge d\ge 2k+\ell$. The same conclusion holds for a linear flat of dimension $2k$. In the latter case just pull the flat back to the other axis and use the inhabited-slice theorem. In particular the larger axis at minimum probe rank forces the diagonal bill by the [equality classification](../../price25/derivative/EQUALITY.md). This condition concerns **probe** rank and differs from the rank of the paid wires.

## Proof with the extra block

Call the smaller axis A and use its separate answer. Modulo T the other image contains the six labels in a four-space E. Subtract the globally extended free correction of the other side as in [the collision argument](MIXED.md). Thus the corrected A sign is zero whenever its projected input hits these six labels. No decoder cost is used here.

Suppose $d<2k+\ell$. After quotient by T the ambient dimension is at most $\ell+1$. Denote the A site images in this quotient by $V_i$. Every index set I satisfies $\dim\sum_{i\in I}V_i\ge |I|$, since otherwise after fixing all other sites to zero the preimage of zero is cut out by fewer than $|I|$ free tests and the corrected answer vanishes there.

Write $r(I)$ for the dimension of the sum after further projection modulo E. The full set satisfies $r(I)\le |I|-3$. Choose a minimal such set J of size j. Removing one index shows $r(J)=j-3$. Use just these A sites and the ambient $E+\sum_{i\in J}V_i$ of dimension $j+1$. We claim that $j-1$ distinct sites can supply vectors with nonzero wedge against the polar bivector $\Omega$ of the six labels in E.

First work over an infinite extension in characteristic two. Generic representatives $v_i\in V_i$ for the j sites are independent by the linear transversal inequalities above. Their projections modulo E simultaneously have rank $j-3$. Indeed adjoining three shared dummy dimensions to the projected choices satisfies the transversal inequalities by minimality of J. Use the [representative argument](README.md), or take vectors of the enlarged spaces and project away the dummy dimensions. Each rank is witnessed by a nonzero minor polynomial, so both are possible together.

Their span meets E in dimension three. On E, the alternating pairing $(v,w)\mapsto\Omega\wedge v\wedge w$ with values in the volume line is nonsingular. This follows in a symplectic basis from $\Omega=e_1e_2+e_3e_4$ in exterior notation. A three-space cannot be isotropic. Take two vectors there pairing nontrivially, and $j-3$ more representatives spanning the outer projection. Their wedge with $\Omega$ is nonzero. Expanding in the j chosen representatives gives a nonzero term with $j-1$ distinct sites. Multilinearity in these last vectors gives a nonzero choice from their **binary** bases.

Apply the [mixed criterion](MIXED.md) with j A sites, dimension $j+1$, and the single eight-entry integer weight on the six labels, so $s=2$. Its only required functional identity is the vanishing just proved on their preimage. The wedge just constructed supplies $j-1$ marks, forcing $j+1\ge j+2$. This proves the theorem, including vanishing or concentrated outer projections.

For two fives a saving would therefore preclude **on either axis** both a ten-dimensional linear flat and a sum of an eight-dimensional linear flat with one independent four-bit copy of the six labels. The two [counterexamples](../probes/README.md) explain why support hypotheses matter. The new implication uses no synthesized gate, no restriction on dependencies and no assumption about simultaneous realization of nonbinary points. Only the determinant argument used the infinite extension.
