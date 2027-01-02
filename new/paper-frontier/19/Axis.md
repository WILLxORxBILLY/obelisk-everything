# A · Exterior rigidity forces a complex structure up to sign

## 1. What is forced

**Theorem 19.1.** On the active charge-zero graph of [17](../17/Construction.md), any real orthogonal four-dimensional controller has an orthogonal complex structure $J_t$ at each vertex such that
$$M_{tu}J_t M_{tu}^{-1}=(-1)^{d_{tu}}J_u.$$
The signs form a flat character nonzero already on the 100-grade product. There can be no everywhere linear choice. Thus the existence problem here is exactly a two-complex-dimensional unitary or antiunitary problem, with the choice of type on edges a variable. In particular, a controller with dense holonomy in both rotation factors is impossible.

**Theorem 19.2.** In all 5,888 ordered product signatures with a rank-two factor, that factor can be replaced **on all 2,513 active edges** by lifts of fixed two-bit tags depending only on the actor, times independent edge signs. Every projected square sign is preserved in suitable lifts. The other quaternion factor is unchanged. No finite-image premise is used. The claim is conditional on a global solution, with no assertion that any of these signatures extends. The other 254 signatures also satisfy Theorem 19.1.

### Input and notation

The [orientation certificate](../18/Spin.md) allows oriented coordinates. A lift $(l,r)$ acts on a real quaternion by $v\mapsto lvr^{-1}$. In either factor the projection to $SO(3)$ by conjugation is flat around squares. Write $K$ for the diagonal four-group in three-space, lifted by $1,i,j,k$ with signs. A nonidentity element is a half turn specifying an axis line. Two independent such elements have common centralizer exactly $K$, since a commuting rotation preserves both lines and their perpendicular. The centralizer of one half turn preserves its unoriented axis.

Use the exact [product theorem](../18/Product.md). On the product of two five-letter pair spaces $Y_C,Y_H$ the two cross commutator matrices are $F$ and $F+L\otimes L$, where $L$ denotes length parity on the relevant side. The two surface signs in each projection are complementary to those in the other projection. The first rows and columns at the half-boundary cycles vanish. Both matrices have rank at most two. At rank two, both groups are $K$ in common coordinates. At rank one at least one side generates a two-element group. The character of that side is the corresponding factor of the rank-one tensor and its surface bit is zero. These last facts hold for the actual actions, before any replacement.

Gauge the product using a tree of its 600 pure edges. By the cross squares the two based families commute in projection. A triangle of three letters has the same binary period for all placements modulo the half boundary. The ten periods per side span six dimensions after that quotient. The [verifier](axis.py) computes the two classes per triangle, checks their difference against the half sum of oriented boundaries and checks the ranks. Length takes value one on every triangle. A character constant on all ten and vanishing on the half boundary is therefore zero or length.

### The 900 mixed bridges

Every additional edge within the 100 grades uses an actor $x=i+j+k$ with $i\in C$ and $j,k\in H$ distinct. In the core it complements an occupied pair within the other four letters. In the residual family it switches $j,k$ while retaining one spectator. On **each** such edge, the four core triangles on letters avoiding $i$ and the residual triangle avoiding $j,k$ slide across by three commissioned interchanges apiece. The endpoint triangles may invert. The central signs disappear under projection. This is checked on all 9,000 directed tests, with no silent-pair completion of the menu.

**No rank two.** At ranks zero and one the nonzero matrix is $L\otimes L$. At ranks one and one the two matrices must share the same factor $L$ on some side, since a sum of two rank-one matrices has rank one only if the first or second vectors agree. A two-element side must occur on that shared side in at least one projection. Otherwise the other side would have surface bit zero twice. Hence in all these cases one projection has a two-element side with character $L$. Every triangle on that side is the same half turn in the product gauge. Every mixed bridge must preserve its axis by the slide. The pure edges in the same gauge also preserve that axis.

**A rank two.** In that projection choose coordinates on $K$ so the two families have tags $(a,L)$ and $(L,b)$ with $a,b$ nonzero and different from length. Indeed the matrix is $a\otimes b+L\otimes L$, opposite the rank-one $a\otimes b$, and the commutator on $K$ is the nondegenerate alternating form. Its two spanning tag maps are unique up to simultaneous basis change. All characters kill the half boundary.

Every bridge centralizes its four core tags by the slide. If the values of $a$ among those four triangles are not constant, the bridge belongs to $K$. If they are constant, it preserves the axis of their common nonzero tag. Any two exceptional four-letter sets meet in a triple, so all exceptional tags agree. Thus in this case too, all interior edges preserve a common unoriented line. With no exceptional set choose any coordinate line.

### Closing on the other 35 grades

Extend the vertex gauge by a forest with 35 edges, one new vertex at a time. Assign these edges identity. Whenever three sides of a square preserve the chosen line, the fourth must do so by flatness. The exact simultaneous closure counts are **323, 467, 182, 6**. This reaches every active edge. See [the reconstruction](axis.py) and [counts](axis.log). The seven unused edges are unconstrained and can be set to identity for existence.

In the chosen factor a unit axial imaginary quaternion gives $J$ by left or right multiplication. The induced orientation bit on its line is flat. It cannot vanish as a character on the product, since the whole projected product group would then consist of rotations around one oriented axis, and their quaternion lifts would commute, contrary to the nonzero cross matrix there. In fact **no** globally linear complex structure exists. At any ordinary edge it would commute with all carried triangle returns, contrary to the [scalar commutant theorem](../18/Local.md). This proves Theorem 19.1.

### Removing the real parameters of the rank-two projection

For an exceptional core letter $i$, the four tags being equal at $i$ does not by itself imply uniqueness of $i$. We need a stronger fact. If the common value is $(c,1)$, replace $a$ temporarily by $a+cL$. Any nonzero pattern of triangle bits coming from binary edge sums on five letters vanishes on all triangles avoiding **at most two** letters. Two exceptions can occur for the pattern supported on the triples containing a fixed pair. We handle multiple exceptions below.

The ten triangle bits sum to zero on each tetrahedron. Indeed this follows from the period check. If three exceptions occurred, the only possible nonzero bit of $a+cL$ would be the triple consisting of those three letters, impossible by the tetrahedron sum. In the two-exception case that sum forces all three triples through the exceptional pair to have bit one after subtraction. If $c=0$ the residual tag $(1,b)$ is always independent of $(0,1)$ and all bridges already belong to $K$. Thus the hard case is $c=1$. Write $I$ for the one or two exceptional letters, and omit for now the actors
$$D=\{i+j+k:i\in I,\ j,k\in H,\ j\ne k\}.$$
This $D$ denotes an actor set, unrelated to the orientation column of 18.

Without these actors the same gauge extension and three-side closure reaches all remaining active edges, now inside $K$. For one omission there are 2,153 edges and 8,620 squares, for two there are 1,793 and 5,890. Each system has respectively 52 and 42 flat binary periods. Actor functions span them, by the rank of the concatenated actor and vertex incidence matrix. This also holds with no omissions and 62 periods. All 16 cases are in [the log](axis.log).

Choose the common axis as the quaternion $i$ axis, relabeling the other two if needed. Write a lift in path order as
$$e^{i\theta_e} j^{d_e},\qquad d_e\in\{0,1\}.$$
Use inverses of column actions for path-order products. This convention keeps the square signs. Under multiplication the next angle enters with sign $(-1)^{d_{\rm prefix}}$, with an additional $\pi$ for each $j^2$. The inverse angle is $-(-1)^d\theta$ modulo $\pi$. On the nonomitted graph use $K$ vertex gauges to make both projected bits actor functions. Make the axis character $d$ an actor function on the entire graph as well. Indeed its full actor representative and the restricted one differ on nonomitted actors by a vertex coboundary. That difference must be a linear grade functional there, since the eight independent grade functionals are coboundaries, these actors span the grades, and the rank calculation gives kernel dimension eight. Adjust the full representative by that functional. Its discrepancy now vanishes on a connected spanning graph, so the remaining vertex potential is constant.

For each omitted actor $x$ consider its 36 occurrences with the forward direction given by increasing grade. Two occurrences are joined across a square with a nonomitted actor $y$. The [slide calculation](ties.py) verifies connectivity. Lifts of opposite $y$ edges differ, after using common direction, at most by sign, since the projected tag depends only on $y$. Sliding conjugates the $x$ lift by that quaternion unit, up to sign and possible inversion. Thus
$$\theta_{x,e}=(-1)^{P_e(d)}\theta_x\pmod\pi,$$
where $\theta_x$ is the first occurrence's angle. The bit $P$ starts at zero and changes by $d_y+[s=t] (1+d_x)$ between the two $x$ sides traversed with numerical directions $s,t$. This follows also by expanding the four factors. Any inconsistency around a slide cycle forces $2\theta_x=0\bmod\pi$, already a quaternion unit. Otherwise the vector $d$ satisfies all the resulting affine cycle equations $R_x$.

Round the root angle to the nearest multiple of $\pi/2$. Propagate the **change** by the displayed signs, leaving the lift signs intact. All single-omission-actor squares keep their exact product, because the two changes cancel. There are no squares between actors of a single omitted family, so one omission is finished.

### The tie problem with two families

By core permutation take omitted letters 96,132. The verifier checks all 120 core permutations preserve the menu. Write $v=96+132$ in grade addition. With common axis tag $(1,1)$, its orientation character on the core is $a+L$. Thus its ten triangle periods are exactly incidence of the pair actor $v$. Use these ten constraints in addition to the $R_x$.

For a square between omitted actors $x,y$, enumerate its four directed sides starting with either actor. Let $u_m$ equal the occurrence sign bit $P$ plus the prefix parity of $d$, adding $1+d$ on a reversed side. The change of its product angle is the sum of the changes on the two root angles with coefficients
$$(-1)^{u_0}+(-1)^{u_2},\qquad (-1)^{u_1}+(-1)^{u_3}.$$
The unrounded linear combination with those coefficients was zero modulo $\pi$, by centrality. If one coefficient is zero, both changes cancel or the constrained angle is already on the grid. If both coefficients are nonzero, the two root angles are equal up to sign modulo $\pi/2$. Thus ordinary nearest rounding respects the equation exactly away from ties. If one ties, both tie. Write the two changes as $(-1)^{f_x}\pi/4,(-1)^{f_y}\pi/4$. They cancel exactly if
$$f_x+f_y=1+u_0+u_1.$$
For example two positive coefficients and root angles $\pi/4,-\pi/4$ allow equal upward changes to flip a sign. This isolated example is not claimed to extend globally.

**Joint repair.** Use the 20 affine functions in [ties.json](ties.json), indexed by omitted actor. Each list gives the $d$ bits to XOR, with 0 reserved for a constant. There are 57 terms in total. For each of 600 squares, the required identity is tested modulo the span of $R_x,R_y$, the core constraints and $u_0=u_2,u_1=u_3$. Thus it holds whenever needed, without any assumption that the same branch is active on parallel faces. To find the functions, put 71 formal coefficients at each actor. Reduce each affine identity by those local rows and set every remaining coefficient to zero. This gives rank 805 with no contradiction. A second membership test uses the opposite pivot order. The all-zero rule proves only 200 of these 600 local implications. A failed implication in that relaxation need not have a global extension.

All projected square lift signs are now unchanged. The rounded projection belongs to $K$, so the two flat tag bits can again be put in actor form by vertex gauges. Gauge changes preserve the central products. This proves Theorem 19.2.

## 2. What is supplied

Only the mathematical controller contract of 17 is used with arbitrary real orthogonal actions. In particular, equality is on every input and inverse edges have inverse maps. The two spin projections are bookkeeping for these actions. Neither is an installed physical reference. Products on a single initial vector, a chart selector, additional compatible pairs or an action table for a separate grade algebra would change the question.

## 3. Minimum repair

Once a solution and its transported complex line have been fixed, one bit of history is necessary and sufficient to keep its orientation in addition to the endpoint. A nonzero period gives two histories with the same endpoint and opposite orientations. The update is XOR with the edge bit. No observation of the endpoint can supply the missing bit. This does not assert that the controller itself needs a separate orientation register to implement its real maps. See [the measurement model](Price.md).

## 4. Remaining reduction

In tree gauge a returned orientation bit that is linear in the **actor grade** would telescope to zero. Therefore this character is not the pullback of any of the 256 grade characters. An arbitrary Boolean table on the 70 actors is a different resource. This distinction also prevents using the untwisted global anomaly as a substitute for the signed square test. A frame on the full signed bank has a different domain.

Theorem 19.1 rules out general holonomy as an escape, but a line in one projection does not reduce the other projection to a line. Even in the rank-two branch a free unit quaternion still lives on each independent transition of the second factor. The finite tests in 17 require both factors to act by the specified discrete maps. The [remaining feasibility test](Price.md) retains that missing quantifier.
