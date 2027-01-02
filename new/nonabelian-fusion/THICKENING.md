# A complete negative disk bundle for seven, eight and nine Fibonacci labels

This note supplies the geometric step of [Theorem N](NINE.md). The central difficulty at nine labels is that the highest period line has a six-dimensional derivative, while the polarization has negative index ten. The four additional directions come from the lowest Hodge piece. They can be added as a **smooth** disk bundle. Its differential has strictly negative image in every real direction. This requires a sharp norm estimate on the last Higgs map.

**Theorem O.** Let $6≤n≤9$. Use the vacuum sphere block with n Fibonacci labels τ, in the noncompact embedding below. On the connected cover $Y_n$ of projective frames of the ordered fifth-root compactification $X_n$, every finite subgroup of the projective deck group has a nonempty contractible fixed locus. In particular $Y_n$ itself is contractible and pure projective monodromy on $X_n$ is faithful. The case six is included to compare directly with Ng. N uses the assertion at nine and the negative immersion constructed here. Its index proof works directly on the three-pair fixed locus.

## 1. Inputs and a local reconstruction of the grading

Let $M=\overline M_{0,n}$ be the ordered stable sphere. Give each boundary divisor its independent fifth root to form $X_n$. Near a k-node curve, the k corresponding coordinates satisfy $t_i=s_i^5$. The effective local group acts by independent fifth-root rotations. All components are stable and all marks ordered, so there are no further coarse stabilizers. Work on the marking-root gerbe when using a linear block. Its marking rotations act by scalars of modulus one. They disappear on projectivizations, quotients of characters and the Hom bundles used below. A power of a line descends when its isotropy characters are killed, and rational degrees refer to this coarse normalization. A fifth-root zero of order k contributes $k/5$ to the degree. See [Keel](https://doi.org/10.1090/S0002-9947-1992-1034665-0) and [Ng §§4–5](https://hexagonmath.org/pdf/2612.12609v1).

**Alternative construction.** [One comb](HARMONIC.md) now gives a second proof of the individual variation required here, using the ordinary compact Kähler harmonic metric theorem on a finite smooth cover. It applies to the same projective block. The following original route is independent of that argument.

**Precise external input.** For the Fibonacci ribbon data send $ζ=e^{2πi/5}$ to $ζ^3$ or $ζ^2$ before forming the analytic system. We use existence of a polarizable complex variation of Hodge structure on the resulting individual flat block on the compact root charts. See [Godfard, Hodge structures on conformal blocks v2](https://arxiv.org/pdf/2406.07459v2), Theorems 2.34, 3.19, 5.9 and Definition 3.1, applied at level five. The block is the vacuum sphere block by vacuum propagation. The positive boundary loops act projectively by the two channel twists (or the uniform inverse convention). For the topological gluing and its realization see also [Godfard, Semisimplicity, Definitions 2.8–2.10](https://arxiv.org/pdf/2507.06318v2). We use the usual flat fusion-basis identification of the ribbon category on disks. No theorem of faithfulness, uniformization, or preservation of a particular Hodge grading by sewing is assumed.

The convention issue matters here. In Hodge structures v2, Definition 2.30 and the next paragraph have a missing two-point dual and interchanged names in the genus-zero specialization, as Ng explains in §4.2. We avoid extracting types from that formula. The proof below only uses the individual variation and the explicit braid data. It also works with a constant shift of all types. For an alternative source of polarizability in the level-five even sector see [Godfard, Construction, Corollary 1.4 and Theorem 3.12](https://arxiv.org/pdf/2402.16804v1). Here are two ways to isolate the exact input. Either one suffices.

**Which stack and which variation.** More explicitly, transport the algebraic ribbon structure constants first. Their relations persist and the two self-dual colors have twists of order dividing five. In Godfard v2 use Theorem 5.9 for the genus-zero functor, Definition 2.18 and Proposition 2.20 with the genus-zero version immediately following for the level, and Theorem 2.34 with the following sentence for geometric realization. Remarks 2.8–2.9 and Proposition 5.4 identify the capped disk action. Remarks 2.23 and 2.27 distinguish the independent roots of boundary divisors from the gerbe of roots of the marking tangent lines. Genus zero permits the canonical anomaly splitting of Remark 2.39. The base of the linear system is the latter marking gerbe over the former compact stack. Use Theorem 3.19 with weight zero and Definitions 3.15 and 3.1, or take the individual complex component of Corollary 3.20 at the chosen embedding. The proof of that corollary explicitly includes genus zero. This supplies a smooth decomposition on uniformizing charts **through their origins**, with a flat polarizing Hermitian form. A variation only on the smooth-curve locus, without extension to those charts, would be insufficient. Rational type origins are harmless since the connection shifts the first index by at most one integral step. The comb argument below relates every index to the same origin.

### Two checks on the compact variation

**Use only the braided case.** Take $n-1$ inputs of color τ on a punctured disk with outgoing τ. Theorem 5.9 for braided functors and Proposition 5.4 give the action on $\operatorname{Hom}(τ,τ^{⊗(n-1)})$. Balancing makes every full subdisk twist have fifth power one, including the outer twist. The compact stack of Notation 2.31 and Remark 2.32 has the output marking gerbe over $X_n$. Its fundamental group is the pure disk group modulo the normal closure of the fifth powers of twists. Apply the sentence after Theorem 2.34 and the braided case of Theorem 3.19, also explicit in its proof §8.1. See Definitions 2.14–15 and 2.18, and compare [Semisimplicity v2, Definition 2.12 and Theorem 2.17](https://arxiv.org/pdf/2507.06318v2). This route avoids the genus-zero duality convention altogether.

Rigidity identifies the displayed space with $\operatorname{Hom}(1,τ^{⊗n})$ by adding the dual output. This intertwines braids on the inputs by naturality. Capping the boundary maps the pure disk group onto the pure sphere group, killing the full central twist, which already acts by a scalar. Equivalently, fix the last mark at infinity and quotient planar configurations by translations and nonzero dilations. Boundary relations take a further quotient. This comparison concerns the pure projective system after naming the splits. It puts no restriction on the original sorting permutations.

Pull both systems to the gerbe with every marking rooted. In a common fiber identification, two linear actions giving the same projective action differ by a unique scalar on each group element. The scalars multiply by uniqueness. Use the positive pure pair twists with blackboard framing and the marking rotations as generators. Each is a product of a boundary twist and commuting marking corrections, or a marking rotation, hence has order dividing five on the root quotient. The scalars are therefore fifth roots. Tensoring by this unitary flat line of type $(0,0)$ preserves polarization and the connection grading laws. Locally use a parallel unit section, whose changes are constant phases, even at the stack points. The comparison uses no general assertion about arbitrary systems on gerbes. [Hodge](Hodge.lean) proves the character and the resulting equivariance identities.

**Direct even-sector alternative.** In [Construction v1](https://arxiv.org/pdf/2402.16804v1) take $r=5$, output and all $n-1$ inputs equal to 2. The auxiliary point count is $m=(2(n-1)-2)/2=n-2$. Use Corollary 1.4, especially the final extension in §6.2, and Definition 3.10 and Theorem 3.12 for the polarization. The framed compact stack is specified in §2.3.2, Definition 2.41 and Remark 2.43. The full label set has level ten. Proposition 2.19 closes the even colors under fusion with $2⊗2=0⊕2$. With $q^{1/2}=-ζ_r$ in Definition 4.7 the twist from Theorem 2.17 is $ω=q^4=ζ_r^3$. Choose $ζ_r=ζ^2$ or $ζ^3$ for $ω=ζ$ or $ζ^{-1}$ respectively. Reversing the convention exchanges these choices.

For clarity, verify the projective identification on generators. The closed two-strand idempotent has value
$$δ=[2]^2-1=[3]=q^2+1+q^{-2}=1+ω^2+ω^3=-1/φ.$$
Indeed the identity smoothing closes to two loops and the cup-cap correction to one loop divided by its value. See Definitions 4.1 and 4.5, Notation 4.4 and Propositions 4.13–14. In the output-2 space of three 2s let u,v insert a cup on the left or right, and c,e the corresponding caps. Reflection fixes the two-strand projector. Straightening its bent double strands gives $cv=eu=I$, while $cu=ev=δI$. Thus $P=uc/δ$ and $Q=ve/δ$ are rank-one idempotents and
$$PQP=tP,\qquad QPQ=tQ,\qquad t=δ^{-2}.$$
They differ since $δ^2=δ+1$ and $δ\ne0$. In a P-diagonal basis Q has diagonal $t,1-t$ and off-diagonal product $t(1-t)\ne0$. These data agree with $F'\operatorname{diag}(1,0)F'$ below. Rescaling one basis vector matches both off-diagonal entries. This is a single change of the $22$ to 0 vertex in the left comb with the unit constraints fixed. In every mixing block the prefix and outgoing labels are 2, so the same change works throughout. On one-dimensional blocks the fusion labels force the channel.

Divide the exchange by its charge-2 eigenvalue. It becomes $I+(z-1)P$ or $I+(z-1)Q$. Balancing gives $z^2ω=1$, so $z\ne1$. Subtracting the two sides of the braid relation gives the factor $(z-1)(P-Q)$ times $z+(z-1)^2t$. The unique compatible root is $z=-ω^2$, the same as for the conjugate Fibonacci data. [Skein](Skein.lean) and Hodge verify this calculation from the loop, snake, distinctness, braid and balancing hypotheses. Thus the disk actions agree projectively. The preceding capping and scalar argument again applies. This second route still invokes an external geometric existence theorem. The two routes need no agreement of Hodge filtrations, only existence of one on the specified system.

**Reduction to open data.** [The extension proof](VARIATION.md) reduces the even-sector input further to Construction v1 Theorem 3.3 on a dense open, classical projective Hodge theory and explicit root-chart extension. It also repairs the outermost-cluster step in the proof of that paper's Theorem 6.2. The circle-average argument checks the last local removal step in Lean. The analytic estimates preceding it remain paper mathematics.

### What a single four-point curve forces

On a trivalent boundary tree, the commuting node rotations split the fiber into one-dimensional simultaneous eigenspaces indexed by the allowed internal labels. This follows by resolving the topological cuts on a nearby smooth fiber and continuing in a flat root chart. The eigenvalues distinguish the two labels, and each trivalent fusion space has multiplicity one. Each line has a single type because isotropy preserves the Hodge pieces.

**Fixed-node descent lemma.** Allow one edge to vary with all other branches trivalent. Use the **reduced** preimage of this closed coarse four-point curve, also retaining the marking gerbes. In local coordinates, a node fixed along the curve sets its root coordinate $s_e$ to zero. This removes the nilpotent thickening that would arise from imposing only $s_e^5=0$. Normal roots restrict to gerbes of fifth roots of the respective normal lines. These gerbes may be nontrivial. Their bands are canonically indexed by the named splits. At each of the three degenerations there is one further varying coordinate $s$ with coarse parameter a unit times $s^5$. This follows from independent plumbing on the moving component, or by iterating the gluing of Proposition 2.28 with rigid tails. The latter map has degree one on the coarse four-point curve. The moving coordinate has no additional power since the family is unchanged near that new node.

Here is the descent calculation on that reduced stack. On a flat root chart the distinguished rotation of a fixed normal is parallel, since it acts over the identity on the restricted chart and preserves the flat connection. Root coordinates change by units, so the rotation of one root fixing the others agrees on overlaps. Any ambiguity of lift from the effective stack to the marking gerbe acts by a common scalar. For a linear representative g and its two distinct eigenvalues a and b the channel projector is
$$P_a=(a-b)^{-1}(g-bI).$$
If an overlap T satisfies $fT=cTg$, the new eigenvalues are $ca,cb$ and $P_{ca}(f)T=TP_a(g)$. The ratio distinguishes the ordered labels. The parallel projectors commute since the local fixed rotations lift to independent factors in a trivialization of the marking gerbes. Their product therefore cuts out a global flat summand on the restricted gerbe. It commutes pointwise with the Hodge projections because finite isotropy preserves the Hodge pieces. The ranks on the pieces are locally constant by idempotence. Transversality restricts since the summand is parallel, and distinct character spaces are orthogonal by unitarity for the polarization. Hence this is a polarizable subvariation.

Fixed normal and marking inertia act by scalars on the **whole** chosen summand. Its determinant has degree zero by flatness, including when the summand itself has no descent to the coarse curve. Equivalently take a power of the determinant killing inertia and descend its flat local frames. On maps between two pieces of this summand the fixed scalars cancel. Thus the differential used below lives on the four-point curve with the three varying fifth roots, with no additional degree terms from fixed gerbes. We never need to choose separate global flat tail lines. See [the linear descent proofs](Root.lean).

The resulting rank is one or two on nonempty summands. It is two precisely when all four incident labels are τ. These statements and the rank-two monodromy can be read on the nearby smooth sphere. Keep four small disks with the fixed branch configurations and move the centers. The invariant fusion factors inside the disks have dimension one. By braiding naturality the motion on the chosen channels is the four-label motion up to scalars. Changes in the four disk framings act by the twists of the chosen labels. The three local boundary loops in the moving sphere can equivalently be computed by fusing each of the three possible pairings. This uses only the flat ribbon action. A rank-one summand has constant type and degree zero by flatness.

In the rank-two case, two elementary degenerations act up to scalars by a diagonal matrix with distinct unit eigenvalues and its conjugate by
$$F'=\begin{pmatrix}-φ&b\\ b&φ\end{pmatrix},\qquad b=\pm i\sqrt{φ}.$$
Choose the real chamber of the four moving points to compare consecutive pairings. There is no invariant line since every entry of the change matrix is nonzero. Nor can there be a definite invariant form. A positive form diagonal in the first basis with entries c,d would pair the columns of $F'$ by $-φ b(c+d)≠0$. Thus there must be two types, and they must be adjacent by transversality and irreducibility. The upper line has nonzero differential somewhere, since otherwise it is parallel. Give it positive sign. In a flat disk coordinate its local norm squared on a holomorphic frame is $1-|z|^2$ up to a nonvanishing holomorphic factor squared. Its Chern degree $l$ is strictly positive from $-\partial\bar\partial\log(1-|z|^2)$. The lower degree is $-l$.

The differential from the upper line to the lower one has zero divisor of degree $2/5-2l<2/5$ since the triangle root curve has canonical degree $-2+3(4/5)=2/5$. Here the differential is a section of the cotangent line tensored with the line of maps. Fixed gerbes act trivially on this bundle. The ratio of the vacuum to τ character at every new node is the same primitive fifth root or its inverse relative to the normal rotation. In fact $θ_τ=ζ^2$ goes to $ζ^{\pm1}$, common scalars cancel, and the loop orientation is uniform. Choose the embedding or conjugate the variation with reversed grading so that this ratio equals the source tangent character $ω=e^{2πi/5}$.

If the upper line at a node were vacuum, an equivariant local period coordinate centered there would have leading power $s^k$ with $k≡-1\pmod5$. Its derivative would vanish to order at least three, already too much. Hence the upper line is τ at each node, and $k≡1\pmod5$. Any zero there now costs at least one in coarse degree, as does an ordinary zero. There are none. This proves $l=1/5$ and the everywhere nonzero derivative, without assuming that the variation is invariant under permuting the marks. It is a local variant of Ng Proposition 4.1.

### Propagation from a comb

Put $d=n-3$. At a comb each internal edge may be vacuum provided no two successive edges are. Starting from all τ, change the chosen isolated edges one at a time. At each step all four branches at that edge still have label τ. By the preceding argument this decreases the type by one. Thus all τ gives the unique highest type and the piece $E_j$ at j steps below it has
$$\operatorname{rk}E_j=\binom{d+1-j}{j}$$
by counting separated positions. Write $L=E_0$, and use the holomorphic structure on the associated graded and its smooth Hodge representative. Orient the polarization positive on L.

At any trivalent tree, j is half the number of vertices which fail to be all τ. To see the propagation, flip an edge by moving on the four-point curve. If all four incident labels are τ the upper and lower lines contribute zero and two failed vertices respectively in either pairing. Otherwise the block is a line whenever nonempty. With zero, two or three τ branches it contributes respectively two, two or one failed vertices for every pairing. Type is constant there. For each fixed outside labeling the ranks and types therefore propagate. Flips connect all labeled trees. For instance, after rooting at one leaf, successive binary rotations turn any tree into a comb and adjacent leaves can be exchanged in the order by bringing them to one cherry. This proves the rule without inferring a global grading from a single chart.

| n | $E_0$ | $E_1$ | $E_2$ | $E_3$ | signature, top positive |
|---|---:|---:|---:|---:|---:|
| 6 | 1 | 3 | 1 | 0 | (2,3) |
| 7 | 1 | 4 | 3 | 0 | (4,4) |
| 8 | 1 | 5 | 6 | 1 | (7,6) |
| 9 | 1 | 6 | 10 | 4 | (11,10) |

In particular $E_4=0$ throughout. This cutoff is substantive. At ten points the same disk calculation would have another neighboring piece.

## 2. The top differential is an isomorphism

[Theorem Q](GLOBAL.md) now gives a second proof for every n at least four under the same geometric inputs. It uses fifth powers on the moving spheres, propagation through named trees and a local maximum principle on higher strata. We retain the intersection calculation below for independent comparison.

The first Higgs field gives a holomorphic map
$$TX_n\longrightarrow L^*⊗ E_1.$$
At a trivalent comb smooth one edge at a time. Keeping the other labels τ, each smoothing gives the derivative of the rank-two subvariation just constructed, nonzero even at the root origin. Its target is the line with just that edge vacuum. The d independent root parameters thus give d independent images. The determinant is a nonzero section of a line with class
$$D=K_{X_n}+c_1(E_1)-d\,c_1(L).$$

Test on a moving four-point curve with four fixed trivalent branches of sizes $s_1,\dots,s_4$ summing to n, where a singleton branch means a marking. Write r for the number of nonsingleton branches. The total coarse boundary has degree $3-r$ by the three degenerations and the r attached normals of degree −1. The canonical degree on M is $-2+r$ by adjunction, since the remaining fixed normals have degree zero. Hence $K_{X_n}$ has degree $(2+r)/5$. The top has degree $1/5$.

To count $E_1$, specialize the moving component once more to a trivalent tree. On **any** trivalent tree, loss of exactly two all-τ vertices means exactly one vacuum edge. Indeed each connected component of the vacuum edges is a tree, with at least two ends, and each vertex incident to any vacuum edge has lost its all-τ type. With two vertices there is only one edge. This yields the following decomposition over the moving curve.

* With every fixed edge τ, the lower line of the moving four-point block contributes $-1/5$.
* For any of the r incident edges changed to vacuum, the moving block has three τ's and a vacuum. It has degree zero by propagation.
* Each of the $d-1-r$ remaining fixed edges changed to vacuum retains the top of a four-τ block, contributing $1/5$.

These are degrees inside the individual joint summands of the descent lemma. Thus $\deg E_1=(d-2-r)/5$ and $D$ has degree zero on all these curves.

For explicit sufficiency, first raise the determinant line and its section to a power divisible by every local isotropy order and descend to the smooth coarse projective M. Locally a trivial fiber character gives an invariant nonvanishing frame by averaging a frame at the center, and invariant functions descend. The descended holomorphic line and section are algebraic by projective GAGA. The zero set is empty exactly when the original one is empty, and every test degree remains zero. Average this effective coarse divisor over all permutations. Each test just computed gives zero also on every permutation of that test. Permutation invariance of the average and $\operatorname{Pic}(M_{0,n})=0$ put the averaged class in the rational span of the boundary sums $δ_j$ for smaller side j, $2≤j≤\lfloor n/2\rfloor$. Indeed fixing three marks gives a localization of a polynomial ring, and one averages the boundary expression. For the tests $(1,1,j,n-2-j)$ with $1≤j≤\lfloor n/2\rfloor-1$ the pairing matrices in increasing column order are
$$
\begin{array}{c|c|c}
 n&\text{pairing}&\det\\\hline
6&\left(\begin{smallmatrix}3&-1\\-1&2\end{smallmatrix}\right)&5\\
7&\left(\begin{smallmatrix}3&-1\\0&1\end{smallmatrix}\right)&3\\
8&\left(\begin{smallmatrix}3&-1&0\\0&2&-1\\1&-2&2\end{smallmatrix}\right)&7\\
9&\left(\begin{smallmatrix}3&-1&0\\0&2&-1\\1&-1&1\end{smallmatrix}\right)&4
\end{array}
$$
They count the three new splits minus the incident nonsingleton branches. Thus the averaged class is rationally zero. A nonempty effective divisor would give a nonempty average pairing positively with an ample class to power $d-1$. Consequently the map is invertible everywhere.

## 3. Curvature estimate on the last Higgs arrow

Use positive Hodge norms on the pieces, reversing the sign of the polarization on odd pieces. Write $A_j(u):E_{j-1}→E_j$ for the Higgs arrows evaluated on a tangent vector u of type $(1,0)$. Give the tangent bundle the norm from §2, so $u↦A_1(u)l$ is an isometry onto $E_1$ for any unit top vector l. The same notation for a real tangent vector uses its $(1,0)$ component.

**Lemma.** If $E_3$ is present, then $\|A_3(u)\|_{op}≤\|u\|$ pointwise.

Here are details of the sign and extremum argument. Write the flat connection in the smooth splitting as $D+ A + A^*$, with D the direct sum of the graded Chern connections. The type-preserving part is the graded Chern connection because it is metric and induces the graded holomorphic structure. The terms of flatness lowering type by one and two respectively give holomorphicity of the graded arrows and $A\wedge A=0$. The plus sign comes from the alternating polarization, and $A^*$ is the $(0,1)$ adjoint for the positive norms. The diagonal flatness equations in direction u give
$$R_j(u)=A_{j+1}(u)^*A_{j+1}(u)-A_j(u)A_j(u)^*,$$
where missing arrows vanish and the curvature convention is $[D_u,D_{\bar u}]$ in a commuting chart. Thus $R_0(u)=1$ for unit u. The isometric holomorphic identification $T=L^*⊗E_1$ gives
$$\langle R_T(u)u,u\rangle=\|A_2(u)A_1(u)l\|^2-2.$$

Maximize $\|A_3(u)b\|^2/(\|u\|^2\|b\|^2)$ over the compact base and nonzero directions in T and $E_2$. If its maximum λ is nonzero choose unit maximizers u,b and set $c=A_3(u)b/√λ$. Write $v=A_1(u)l$, $D_2=A_2(u)$ and $D_3=A_3(u)$ at this point. Singular vector equality gives $D_3^*c=√λ\,b$.

On a uniformizing chart extend u and b as local holomorphic sections with zero covariant derivative at the point. The logarithm of the ratio has nonpositive Levi derivative in the direction u. For a nonzero holomorphic section s the Levi derivative of its log squared norm is minus its normalized curvature plus the nonnegative squared perpendicular derivative divided by the squared norm. The denominator extensions have no derivative contribution. Hence
$$
0≥-\langle R_3(u)c,c\rangle+\langle R_T(u)u,u\rangle+\langle R_2(u)b,b\rangle
=2λ-2+\|D_2v\|^2-\|D_2^*b\|^2.
$$

The last subtraction is essential. For every unit tangent w, Higgs integrability gives
$$D_3 D_2 A_1(w)l = D_3 A_2(w)v = A_3(w)D_2 v.$$
Pair with c. The singular-vector identity and the definition of λ give
$$√λ\,|\langle b,D_2 A_1(w)l\rangle|≤√λ\,\|D_2 v\|.$$
As w varies, $A_1(w)l$ fills the unit sphere of $E_1$. It follows that $\|D_2^*b\|≤\|D_2v\|$. Therefore $λ≤1$. No strict bound at the maximum is needed.

## 4. Adding the missing negative directions

Let $Y=Y_n$ be the regular orbifold cover associated to the kernel of projective holonomy, as in Ng §6. We use the covering topology of continued germs, without assuming discreteness in the ambient matrix group. Locally the sheets are indexed by cosets of the image of inertia, with each sheet the uniformizing chart modulo the local kernel. That kernel is trivial. Indeed refine the point's tree to a trivalent tree. For each old edge e, compare the all-τ line with the admissible line changing only e to vacuum. For a rotation vector m the eigenvalue ratio on these two lines is $ω^{m_e}$ with ω primitive of order five, up to the common inversion convention. The comparisons hold on a nearby smoothing of the extra edges by local continuation. Every scalar action has every ratio one, so all $m_e=0$. Marking scalars cancel. Thus Y is a manifold even independently of §2. Alternatively the invertible top differential detects every effective stabilizer. The metric of §2 is complete by compactness of the base and lifting orbifold charts. In the flat frame the polarization is a fixed form h on W, with positive index p and negative index $m=d+\operatorname{rk}E_3$. Scalar frame ambiguities are unitary.

Take the open unit disk bundle $\mathcal D$ of $\operatorname{Hom}(L,E_3)$ over Y. This construction is insensitive to scalar markings. For a unit top vector l and a fiber coordinate Z put $z=Zl$, $r=\|z\|<1$. Define
$$ F(y,Z)=[l+z]\in\mathbb P_+(W),\qquad h(l+z,l+z)=1-r^2.$$
No holomorphicity of F is assumed. Use D-horizontal transport of Z, taking l parallel at the point. In a real base direction u the flat derivative of $l+z$ is
$$ A_1(u)l + A_3(u)^* z\in E_1⊕E_2.$$
There is no lower arrow from $E_3$. This vector is h-orthogonal to $l+z$. The negative projective metric on its image is
$$\frac{\|u\|^2-\|A_3(u)^*z\|^2}{1-r^2}≥\|u\|^2.$$
Here and below the metric on a tangent vector means minus h on its derivative at a unit representative, after projection off the line. A vertical derivative $w∈E_3$ has squared length
$$\frac{\|w\|^2}{1-r^2}+\frac{|\langle z,w\rangle|^2}{(1-r^2)^2}.$$
The two types of derivatives are orthogonal. Thus the real induced metric is positive definite, dominating the base metric horizontally and $d(\operatorname{artanh} r)^2$ radially. It is complete. Indeed a metric ball projects into a compact closed ball on Y and stays in a closed fiber subdisk of radius strictly less than one. The resulting closed disk bundle over that compact set is compact, and the smooth positive metric induces its usual local topology. The real dimension of $\mathcal D$ is exactly $2m$.

## 5. Equivariant contraction

We give the real-variable version of Ng Proposition 3.1 to specify the equivariance needed for simultaneous descent. Let H be any finite subgroup of the projective deck group. Choose an H-invariant positive p-plane Q. For example average a positive definite auxiliary form over unitary lifts of the projective transformations preserving h (phase choices cancel), then take the positive spectral subspace for h relative to it. Put $B=Q^\perp$, with norm from $-h$. The disk construction is H-equivariant because monodromy transports the Hodge data on the frame cover.

On the circle bundle of h-unit representatives t of F project to $a(t)=\operatorname{pr}_B t$. Use the horizontal distribution $h(t,\dot t)=0$ on this circle bundle, distinct from the disk connection in §4. The derivative on a horizontal lift of a real vector ξ satisfies
$$\|da(\dot t)\|_B^2=\|ξ\|_{\mathcal D}^2+\|\operatorname{pr}_Q\dot t\|_Q^2.$$
It is a real isomorphism by dimension. Lift the segment $(1-s)a(t_0)$ by this inverse on horizontals. The projected speed is at most $\|a(t_0)\|_B$, so completeness, compactness of the circle fibers and the smooth ODE give existence to time one with continuous dependence. Both phase multiplication and the chosen lifts of H preserve this construction. Downstairs this is an equivariant deformation retraction to $F^{-1}\mathbb P(Q)$, fixed pointwise throughout. This set is discrete because at a zero the vertical phase derivative of a is zero and the horizontal derivative is invertible. Since $\mathcal D$ is connected it consists of one point.

**Continuation with all parameters.** Let C be the circle bundle, and work on $C\times B$. At $(t,b)$ set the velocity to the horizontal inverse applied to b and set the B-velocity to zero. This field is smooth by smooth inversion on the locus of real isomorphisms. Along a solution in time u we have $b'=0$, $a'=b$ and projected speed at most $\|b\|$. Up to time one the state stays over the closed ball of radius $\|b\|$ around its projected start with the parameter fixed. This set is compact by properness and compact fibers in local bundle charts. It suffices that every trajectory has its own compact trap.

Local existence and continuous dependence in a chart give a common positive time on a neighborhood of each point in this trap. Take a finite subcover, then use steps at most half the minimum time, gluing on open overlaps by uniqueness. For continuity about a given starting point compose the finitely many local endpoint maps along this trajectory, shrinking the starting neighborhood at each step. This proves existence, uniqueness and continuity of the time-one map. [Flow](Flow.lean) checks this continuation for a continuously differentiable field on a boundaryless Banach manifold. [Transport](Transport.lean) obtains the trap by integration of the speed and the two derivative equations.

For the deformation at parameter $s\in[0,1]$ use the time-one map at initial state $(t,-s a(t))$. Its final projection to B is $(1-s)a(t)$. A change of phase rotates both entries, and any chosen lift of a symmetry acts on both. These transformations preserve solutions because they preserve horizontality and intertwine the horizontal inverse. Uniqueness gives equivariance. The projected continuous map factors through the open surjection $[0,1]\times C\to[0,1]\times\mathcal D$. This proves joint continuity without choosing a global phase. The case $b=0$ is stationary. In N §2 the same construction preserves $h(a,e)=0$ since $e\in B$. This is the precise cone condition needed for the row coefficient.

Restrict to H-fixed points, include the zero section of Y and project back to Y at each time. The result contracts $Y^H$ to a point in $Y^H$, including nonemptiness since the endpoint of the disk contraction is H-fixed. For trivial H this gives contractibility and hence faithfulness of the orbifold holonomy as in Ng §6. This proves O.

**Boundary of the proof.** Adding a negative fiber without the norm bound could give a degenerate horizontal metric. Treating the six-dimensional top derivative alone as surjective onto ten negative directions would invalidate the contraction. At greater Hodge depth a new term appears in the flat derivative of z, so this proof stops at nine. The conclusion concerns the projective representation and its frame cover, not a physical preparation mechanism.

## 6. Analytic audit and a stronger fixed-point description

We spell out the sign and smoothness issues in §§3–5. None of the following uses a holomorphic extension of the last disk map.

**An independent curvature check by local jets.** Trivialize a holomorphic bundle near the point, restrict to a holomorphic disk tangent to u and choose the frame so that its metric has constant term I and no first derivatives. Along that disk the mixed coefficient of the metric is $-R$ since the curvature is $-\partial_{\bar t}(h^{-1}\partial_t h)$ at zero. Terms in $t^2$ alone or $\bar t^2$ alone do not affect the mixed coefficient. For a holomorphic section with jet $s_0+t s_1$, $\|s_0\|=1$, the mixed coefficient of the log squared norm is
$$-\langle R s_0,s_0\rangle+\|s_1\|^2-|\langle s_0,s_1\rangle|^2.$$
This follows by expanding the logarithm including the product of its linear terms. Use normal frames for T and $E_2$ separately and constant coordinates in them for the two inputs. They need not define invariant sections on the quotient. The global maximum on all projective fiber directions bounds their ratio on a whole smooth uniformizing chart. This also avoids any assumption that an optimizing singular vector varies smoothly.

For the numerator divide the section by the constant $\sqrt{λ}$ to normalize its initial value to c. Its perpendicular jet contributes $J≥0$. Flatness in the same convention gives $0=R+[A(u),A(u)^*]$. In particular the mixed coefficient of the log ratio at its maximum is exactly
$$2λ-2+\|D_2v\|^2-\|D_2^*b\|^2+J.$$
A second check on the last comparison is to take the unique tangent w satisfying $A_1(w)l=D_2^*b$, with no unit normalization. Integrability and $D_3^*c=\sqrt{λ}b$ give
$$\sqrt{λ}\,\|D_2^*b\|^2
=|\langle c,A_3(w)D_2v\rangle|
≤\sqrt{λ}\,\|D_2^*b\|\,\|D_2v\|.$$
If $D_2^*b=0$ the conclusion is immediate. Otherwise divide. The mixed coefficient is nonpositive, forcing $λ≤1$. This is a bound on the last arrow only. Replacing the maximum over all tangent directions by the norm along u alone in the w step would be invalid.

**A check without metric Taylor expansions.** On the disk write $X=D_x$, $Y=D_y$ and $R=(i/2)[X,Y]$. For a holomorphic section s, $Ys=iXs$ as sections. Thus $(X^2+Y^2)s=-2Rs$. Differentiate its squared norm f twice along each real axis using metric compatibility. At zero, with $d=Xs(0)$ and $v=s(0)$, one obtains
$$f_{xx}+f_{yy}=4\|d\|^2-4\operatorname{Re}\langle v,Rv\rangle.$$
To prescribe any d, first take a holomorphic lift of v, then add the coordinate times a holomorphic lift of the desired slope correction. For both denominator sections prescribe zero. For the numerator take their image under the last arrow divided by $\sqrt{λ}$. Holomorphicity follows from the degree-one component of flatness. The normalized numerator squared norm minus the product of denominator squared norms has a local maximum zero. Apply the ordinary second derivative test on both axes. The first derivatives of the product vanish and the trace inequality gives the same bound as above, even with the full nonnegative squared slope of the numerator. [Chern](Chern.lean) proves this via genuine scalar derivatives of pairings. Its hypotheses include the local metric product rule, holomorphic sections spanning each fiber, the coordinate multiplication rule, and the curvature commutator convention. It needs no invariant frame at a ramified point.

**Completeness at both ends.** On a relatively compact orbifold chart the continued frame cover pulls back to copies of the chart since projective holonomy detects the local group. A Cauchy sequence upstairs has a limit downstairs by compactness. Use a smaller neighborhood of the limit compactly inside a chart. Points over the smaller neighborhood in different chart components have a uniform positive separation, because a joining path has to project outside the larger chart. A tail therefore has compact closure in one component. This proves completeness of the base metric upstairs, without presupposing that the cover is universal.

For the disk metric write $s=1-r^2$. Along a smooth path let w be the D-covariant vertical velocity in the frame with l parallel. Then $r'=\operatorname{Re}\langle z,w\rangle/r$ wherever $r>0$. The exact excess of the vertical squared length over $(r'/s)^2$ is
$$\frac{\|w\|^2-(r')^2}{s}
+\frac{(\operatorname{Im}\langle z,w\rangle)^2}{s^2}≥0.$$
At zeros of z its norm is locally absolutely continuous with speed at most $\|w\|$ almost everywhere. The integrated bound thus includes paths crossing the zero section. Even at equality in the Higgs bound the horizontal estimate is $s\|u\|^2/s$. The unbounded radial coordinate and the nonshrinking base bound apply simultaneously, including paths with nonzero motion in both factors. A closed metric ball stays in the compact disk bundle described in §4 and is closed there. The pointwise inequality alone without these two escape estimates would not prove completeness.

**Equivariant linearization.** In §5 the radial lift is a smooth ordinary differential equation with the initial projection held as a parameter. Over a compact base ball the circle bundle is compact, and the horizontal inverse is smooth there. For the stronger conclusion here use the classical smooth local flow theorem in coordinates. A fixed finite subdivision for the reference lift still works on a neighborhood of its start by continuity. The endpoint there is a composition of finitely many smooth local endpoints. The smoothEndpoint theorem in Flow checks this local-to-global implication. This also allows lifting a segment from zero to any $b∈B$ with speed bounded by $\|b\|$. Let $x_0$ be the unique zero downstairs and choose a representative $t_0$ over it. Project the endpoint of this outward lift to get a smooth map
$$B\longrightarrow\mathcal D.$$
It is a diffeomorphism. To invert it, use any representative of a point, lift radially inward, and rotate the entire lift by the phase that sends its endpoint to $t_0$. Take the initial B-projection after this rotation. It is independent of the representative. Uniqueness of the two reversed ODEs proves the inverse identities. A local smooth choice of initial representative proves smoothness also at the zero.

The unitary lifts of H need not initially be a group. Each fixes $[t_0]$ and has a unique scalar normalization fixing $t_0$ itself. Those normalized lifts do form a group by uniqueness. The displayed diffeomorphism intertwines the resulting linear action on B. In particular the fixed locus in the disk is diffeomorphic to a real vector space. Its projection and the zero section give the retraction and contraction in §5. This stronger description is useful for detecting a possible phase error in a projective fixed-point argument. It does not assert that the disk center lies in the zero section of the Hodge bundle.
