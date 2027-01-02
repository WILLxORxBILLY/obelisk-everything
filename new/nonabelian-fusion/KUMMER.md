# Lifting changes of boundary equations

[Kummer.lean](Kummer.lean) proves the local analytic transition step for the root atlas. Work in coarse coordinates on an overlap and pull all target functions back along the coarse coordinate change. Name persistent nodes by their actual splits. For each such node take coarse equations $t_i,t'_i$ related by $t'_i=u_i t_i$ with $u_i$ analytic and nonzero at the chosen point $x$. This equality is an identity of germs, including points where both equations vanish.

## Local choices and coherence

Choose any $r_i$ with $r_i^5=u_i(x)$. The formula
$$
a_i(z)=r_i\exp\left(\tfrac15\log(u_i(z)/u_i(x))\right)
$$
is analytic near $x$ since the logarithm is centered at one. This also works when $u_i(x)$ lies on the negative real axis. Theorems liftAt and overlapAt construct these branches simultaneously for any finite set of named nodes on one open neighborhood.

If two branches of a given unit agree at $x$, their divided difference factor $a^4+a^3b+a^2b^2+ab^3+b^4$ is nonzero there. Factoring $a^5-b^5$ gives equality nearby. Consequently Branch.torsor identifies all choices by a unique constant fifth root of unity as germs. On a triple overlap whose coarse units compose, triangle proves
$$
a_{ij}a_{jk}=d_{ijk}a_{ik},\qquad d_{ijk}^5=1.
$$
The pullback of a branch along an analytic change is checked by Branch.pull. On a common domain tetrahedron proves $d_{ijk}d_{ikl}=d_{jkl}d_{ijl}$. This permits arbitrary branch choices and retains their rotation defects. For instance taking two consecutive identity branches and a primitive fifth root as the direct branch gives a nonidentity defect even for coarse units all equal to one.

## Actual maps of root spaces

The simultaneous root graph over $U$ consists of $(s,z)$ with $s_i^5=t_i(z)$ for all $i$. Sheet.homeo constructs a homeomorphism to the target graph by multiplying each $s_i$ by $a_i(z)$. The inverse uses reciprocal units. The maps extend analytically to ambient neighborhoods. Sheet.mul and compose verify composition, and equivariant checks independent named rotations. Inactive.localProduct proves that adjoining roots of extra equations nonzero at $x$ gives locally the old graph times independent copies of $\mu_5$. These free factors account for labels appearing in only one chart.

For the ordinary coordinate equations, Coordinates.uniform identifies the graph with the domain of the [earlier uniformizer](Charts.lean) by eliminating redundant coarse entries. Given a coarse homeomorphism between open domains, Coordinates.transition constructs a homeomorphism of these uniformizers. Coordinates.downstairs verifies the commuting square. For coarse projection $\pi(s,y)=(s^5,y)$ and ordinary target component $f$, its formula is
$$
(s,y)\longmapsto ((a_i(\pi(s,y))s_i)_i, f(\pi(s,y))).
$$
Coordinates.realizes, analytic and rotates check the formula, its analyticity when the ordinary part is analytic, and rotation equivariance. Coordinates.normal computes the Fréchet derivative of each normal entry along $s_i=0$ as $a_i(\pi(s,y))\,ds_i$. Differentiating the coarse equation alone would give zero in the normal direction there.

## Scope

This construction requires local coarse coordinate maps and the analytic units relating their named divisor equations. Coarse transition germs must be compared on a common domain. Disconnected overlaps can carry different defects. The module does not assert one global choice of branches, build the category of stacks in Lean, or produce Hodge flags from a flat representation.
