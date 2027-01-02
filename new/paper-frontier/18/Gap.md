# C · A uniform gap from local commutation

## Theorem 5

For any real orthogonal four-dimensional solution, there must be a grade of charge zero and two based triangle loops there for which **one of the two projected commutators has rotation angle greater than 55 degrees**. Each loop participates in some linked comparison. The two cannot be linked to each other, since linked loops commute after projection.

Use the two $SO(3)$ projections from [Part B](Spin.md). Their unordered pair of angles is independent of frame, signs, and exchange of quaternion factors. Use shortest rotation angle for the bi-invariant distance on $SO(3)$. We prove the assertion by assuming every such angle is at most $55^\circ$. There is no restriction on the size of individual transport rotations.

### A frame on each incidence

For every ordinary edge, [Theorem 1](Local.md) forces at least one carried linked pair to anticommute in each quaternion factor. Otherwise the opposite factor gives a three-dimensional perpendicular-line representation of the whole carried graph. In each factor choose such a pair. Its two pure imaginary lines are perpendicular. Their ordered unit representatives and cross product form a frame at that endpoint. Transport it along the edge to the other endpoint. Both lines there still come from the corresponding based triangles, since sliding, inversion and central signs preserve their axes. Thus we may use distinct frames at different incidences of the same vertex. The actual edge transport in incidence frames projects to identity, so it is just a scalar sign.

### Bounding a change of frame at a vertex

Relative to one incidence frame, the first two axes of every other such frame are axes of half turns. For two half turns whose unoriented axes make acute or right angle $a$, the commutator is a rotation by $4a$ modulo a full turn, up to direction. Thus each of the four cross angles between chosen axes is within $\alpha=55^\circ/4$ of either zero or a right angle.

We claim the intervening rotation lies within $20.8^\circ$ of a proper signed axis permutation. Here are details to avoid compounding two unrelated worst-case errors. Put $s=\sin\alpha$. Each new unit axis has its first two coordinates either small in magnitude, at most $s$, or large, at least $\cos\alpha$. If neither of the two new axes has a large entry, both have third coordinate squared at least $1-2s^2>1/2$, impossible for perpendicular vectors. After signed permutations let $u$ be a new axis with $u_1\ge\cos\alpha$. The other, $v$, has $|v_1|\le s$.

Let $Q$ be the shortest rotation sending $e_1$ to $u$. For $j=2,3$, the plane rotation formula and $u\cdot v=0$ give
$$(Q^{-1}v)_j=v_j-u_jv_1/(1+u_1).$$
If $|v_2|\le s$, this entry is at most $s+1-\cos\alpha$ in absolute value. If $|v_2|\ge\cos\alpha$, then $|v_3|\le s$ and use the other entry. In either case $Q^{-1}v$ in the last two coordinates is within $\beta=\arcsin(s+1-\cos\alpha)$ of a signed coordinate axis. Complete a proper signed permutation using the chosen axes. The remaining error is a product of rotations by at most $\alpha,\beta$ about perpendicular axes, since the second correction fixes $e_1$ and the first rotation axis is perpendicular to it. The half-angle formula bounds the error by
$$2\arccos\!\big(\cos(\alpha/2)\cos(\beta/2)\big)<20.8^\circ.$$
For a rational check, $\alpha<0.2401$ and $\beta<0.27$ radians using alternating series. The two lower cosine estimates multiply to more than the fourth-order upper bound at $10.4^\circ$. [Exact inequalities](angles.py) use $3.14<\pi<22/7$.

### Rounding at corners, including the sign

At each vertex the exact rotations between incidence frames satisfy the composition law. Round each to the nearest proper signed axis permutation. The least nonzero rotation angle in that group is $90^\circ$, so the nearest element is unique. Use the nearer unit quaternion lift, preserving the original lift choice. In the unit three-sphere the error is less than $10.4^\circ$. The shortest distance of a nonidentity element of the lifted group from identity is $45^\circ$, including the central sign in the comparison.

A triangle of frame changes at a vertex thus remains exactly consistent, since $3\cdot10.4<45$. This is why rounded changes between every pair of incidences come from one system of vertex coordinates. More explicitly, pick an actual pair of unit quaternion lifts of each incidence frame. Round the **relative** changes of those lifts. Choose a reference incidence and use its rounded relative changes for the new frames. The exact edge pairs in the original incidence coordinates project to identities and so lie in the lifted group. Keep those pairs and use the new changes between successive incidences. This defines genuine inverse edge actions in a single coordinate system at each vertex.

Around a square there are exactly four corner changes. The exact lifted product is a lift of $-I$, and the accumulated error is less than $41.6^\circ$ on each unit sphere. The rounded product must equal the very same lift. This proves sign preservation. The strict $22.5^\circ$ per-corner threshold for this isolated rounding argument is sharp. Four same-axis errors of $22.5^\circ$ compose to a quarter turn. It does not follow that such errors can coexist on this network.

For a kept triangle start in the frame of its first edge. The exact projected return moves each of the first two unoriented lines through at most $27.5^\circ$. Indeed conjugating the half turn around one of those axes by the loop gives the half turn around the moved axis. Their distance, twice the line angle, is bounded by the commutator hypothesis. The rounded triangle is within $3\cdot20.8^\circ$ of the exact return. The sum is $89.9^\circ$. A signed axis permutation moving either line to a different coordinate line would require $90^\circ$. Therefore the rounded return fixes both lines and belongs to $K$ in each factor. Changing to the rounded vertex coordinates preserves $K$ by normality in $O$.

This gives precisely the forbidden controller of Theorem 4. It proves the claimed gap without requiring the initial actions to be signed permutations or to generate a finite group.

## What remains undecided

The gap excludes any approach that keeps all the projected commutators small, including exact local projective commutation. It is a necessary condition. No upper bound of 55 degrees on those commutators follows here from the square tests alone. The outstanding existence question is whether strongly noncommuting triangle records can pass the extension test of Theorem 2 and whether charge one can be realized at the same dimension. Neither the five-label construction nor the rounding example settles it.
