# One comb forces the compact polarization

Here is an alternative existence proof for the individual noncompact Fibonacci block used in [O](THICKENING.md). The argument needs the ordinary compact Kähler harmonic metric theorem and the braid action. It bypasses an existence theorem for conformal blocks, any choice of vertex operator algebra and any prior compatibility of Hodge structures with fusion. It is a paper proof. Complex geometry and harmonic metrics enter only in the mathematical realization.

**Claim.** Take $n=k+1\ge4$ identical labels, with k finite inputs and output $\tau$ at infinity. Use the braid matrices of [Polar](POLAR.md), with the fifth-root orientation there. On the compact ordered stack with the independent boundary roots and output marking root this linear local system admits a polarized complex variation of Hodge structure. The construction respects permutations of the inputs. It pulls back to the stack with all markings rooted. A single comparison with the harmonic connection rotated by a primitive $(r+1)$-st root of unity suffices in rank r. For nine marks use order 22.

The decisive rigidity statement is about representations of the **full input braid group**. A representation on the same space is determined up to isomorphism by its simultaneous inertia at one specified comb, including the input exchange there. We give the exact record below. We do not infer rigidity of arbitrary pure group deformations from this assertion. The individual existence conclusion has prior art, discussed at the end.

## The compact realization

Work first with ordered inputs. Write X for the fifth roots of all boundary divisors of $\overline M_{0,n}$, with the extra gerbe of fifth roots of the tangent line at the output. Write $\mathcal B=[X/S_k]$. Use the input permutation action on that gerbe. For the ordered description compare [Godfard, Hodge structures v2](https://arxiv.org/pdf/2406.07459v2), Remarks 2.23, 2.27 and 2.32. The orbifold group of $\mathcal B$ is
$$
 \Gamma=B_k/\langle\!\langle T_C^5\rangle\!\rangle ,
$$
where $T_C$ runs over full twists in subdisks with at least two inputs, including the whole disk. Use all conjugates. In particular $\sigma_i^{10}=1$ in this quotient.

Here are details of the presentation. On the smooth part fix the output at infinity. A nonzero output tangent fixes the affine scale, leaving translations. The unordered configuration space modulo translations has group $B_k$. Taking the marking root replaces this framed space by its stack quotient by the scaling circle complexified, acting through the fifth-power map. The homotopy exact sequence quotients the group by the fifth power of the central full twist. Reversing the frame convention inverts that generator. Filling a boundary root kills the fifth power of its meridian. In the ordered case this follows in the normal coordinate $q=s^5$, by moving paths and homotopies transverse to the boundary, with homotopies missing the multiple intersections. In the unordered case the ordered stack is a principal $S_k$ cover of the stack quotient on both loci. The two exact sequences with quotient $S_k$ give the asserted presentation from the ordered result. The prescribed matrices factor through it. On a subdisk of j labels with resultant b, ribbon balancing gives the scalar $\theta_b/\theta_\tau^j$, with $\theta_1=1$ and $\theta_\tau=z^{-1}$ for $z=\exp(2\pi i/5)$. In particular all fifth powers are one.

There is a smooth compact Kähler cover with finite descent group. Inside the ordered subgroup take the kernel K of pairwise linking numbers modulo five. This map factors through the quotient, and its kernel is normal in $\Gamma$ since braids permute the pair indices. It has finite index. The ordered local inertia has generators at the nodes and output. In the frame fixed by two inputs on distinct branches of the top component, a node rotation gives the full twist on the descendants, and the output rotation gives the whole twist up to inversion. Indeed a positive scale loop rotates that cluster, with no winding in the difference of the two top anchors. This argument allows changing a local marking lift by powers of the output rotation, an invertible triangular change of generators.

The linking columns of these twists are the indicators of pairs contained in their clusters. Include the full cluster. For each cluster choose a pair in different immediate branches, counting uncovered leaves separately. Reading that pair sums the exponents on precisely that cluster and its ancestors. Subtract the parent reading to recover its exponent, retaining the top reading itself. This works even with no uncovered leaf. See [Cluster](Cluster.lean) and [the cover argument](VARIATION.md). Thus K misses all ordered stabilizers. It already lies in the ordered subgroup, so it also misses every unordered stabilizer, including extra symmetries of special curves.

The corresponding connected finite orbifold cover Y is a smooth compact complex manifold, with $\mathcal B=[Y/(\Gamma/K)]$. The finite group can act ineffectively on the base. Its action on the flat bundle is retained. To verify the Kähler hypothesis, the map from Y to the ordered projective coarse space is finite, locally a disjoint collection of root charts over a polydisk. Algebraize its finite analytic direct-image algebra by [Serre, GAGA, Theorems 2 and 3](https://doi.org/10.5802/aif.59), including multiplication and unit by full faithfulness. Relative spectrum recovers the finite cover, as is checked locally from the finite algebra. It is projective since finite pullback of an ample line is ample. The projectivity of the stable ordered sphere is the usual input of [Q](GLOBAL.md). This construction uses no faithfulness or contractibility claim of O.

## Exact recovery from one inertia representation

Let $T_j$ be the full twist on the first j inputs in order, with $T_1=1$. Take the left comb with nested clusters of sizes $2,\ldots,k-1$. The commuting list
$$
                \sigma_1,\ T_2,\ldots,T_{k-1},\ T_k
$$
is represented in one local stabilizer of $\mathcal B$. The proper twists are node rotations and the last one is the output rotation. The half-turn of the first cherry is present because input permutations are allowed. In the centered pair coordinates $p\pm q/2$, exchanging the two names sends $q$ to $-q$. The positive path lifts to multiplication by $\exp(\pi i/5)$ on a fifth root. Its square is the named pair rotation. One may take the midpoint as the center of every enclosing prefix and fix the outer affine scale with the last input. More explicitly put the first two points at $\pm x_2/2$ and the successive inputs at $x_3,\ldots,x_k$, with $x_k=1$ and $0<x_2\ll x_3\ll\cdots\ll1$. The ratios $x_j/x_{j+1}$ smooth the named splits. A loop of one ratio rotates precisely the corresponding prefix, and the half-loop of the first ratio implements the stated exchange. Transport the entire list to this corner by one common path. Use the same convention for deck action and word multiplication throughout.

Consider any two representations of $B_k$ with this joint record, one being the reference representation in Polar. Choose bases identifying the record. The joint spaces of the prefix twists are lines. In fact the kets are the possible internal labels $b_2,\ldots,b_{k-1}$ with $b_1=b_k=\tau$, and the vacuum positions form a separated subset. On a ket the eigenvalue of $T_j$ is $\theta_{b_j}/\theta_\tau^j$. At each internal position the two values differ. Write $g_i$ for the action of $\sigma_i$ in either representation. By conjugacy to $g_1$ it satisfies
$$
   (g_i-aI)(g_i-bI)=0,\qquad a=-z^3,\quad b=z.
$$
The scalars are nonzero and $a+b\ne0$. Put $J_i=T_i T_{i-1}^{-1}$ for $i\ge2$ and $J_1=1$. The braid identities are
$$
 g_i J_i g_i=J_{i+1},\qquad g_i T_j=T_j g_i\quad (j\ne i).
$$
Indeed the braid $J_i$ loops the last input of the prefix around its predecessors. Its word is $\sigma_{i-1}\cdots\sigma_2\sigma_1^2\sigma_2\cdots\sigma_{i-1}$, by moving that input across and back. Multiplying by the twist on the predecessors gives the full twist. The commutations follow by containment or disjointness.

For $i\ge2$ each generator therefore acts in blocks of size one or two, with only the label in position i allowed to change. On a ket A let x and y be the eigenvalues of $J_i$ and $J_{i+1}$. Taking the diagonal of $ab\,g_iJ_i=J_{i+1}((a+b)I-g_i)$ gives
$$
                (abx+y)(g_i)_{AA}=y(a+b).
$$
The right side is nonzero, so there is no exceptional denominator. This determines every diagonal. On a two-line block with other ket B the quadratic identity forces
$$
 (g_i)_{AB}(g_i)_{BA}=
 (a+b)(g_i)_{AA}-ab-(g_i)_{AA}^2 .
$$
The product is nonzero because the reference block is $F\operatorname{diag}(a,b)F$, with both off-diagonals nonzero. No assumption of irreducibility or semisimplicity of the second representation was used.

On an oriented admissible flip $A\to B$ divide the second representation's BA entry by the reference BA entry. The reverse ratio is the reciprocal. On the square formed by adding two vacua in either order the products agree. Indeed the two indices differ by at least two, hence their generators commute. The entry changing both labels has exactly one intervening ket for either order. Every ordering of the vacua of a separated set is admissible. Adjacent transpositions connect all orderings, so the product $d_A$ along an addition path from the empty set is unambiguous. Every ratio is now $d_B/d_A$. Conjugating by the diagonal with entries $d_A$ matches all generators. A commuting automorphism is scalar by the same connected flip graph. In fact a stable subspace splits into joint lines by the prefix projectors, then contains every line once it contains any one. This also proves the needed irreducibility directly.

There is a real distinction between signed and unsigned records. Tensoring by the sign of the input permutation fixes **all** pure motions, including the entire ordered inertia, and replaces $g_1$ by $-g_1$. The spectra are disjoint. Thus the unsigned record cannot recover this linear representation of the unordered group. In the two-case menu of these sign choices one binary answer suffices and is necessary. Their projective actions coincide. No claim of a universal one-bit bound over arbitrary lifts is needed.

### The exact repair count

At nine marks the comb has six internal positions. Consider the comparison before imposing distant commutation, retaining the admissible lines, all diagonal entries and each product of opposite off-diagonals. The cases at this step are arbitrary nonzero directed ratios with reciprocal reverses. These partial data need not be braids. There are 21 vertices and $6+2\cdot10+3\cdot4=38$ undirected edges. Independent basis scalings realize precisely the ratios with trivial product around every admissible square. In particular the record before this test cannot force coherence. Flip only one directed ratio and its reciprocal on a square and all the recorded products survive, while the square product changes sign.

There are 22 squares, counted by choosing two elements to remove from the largest set on the square. Exactly 18 conditions suffice. Keep as tree edges the additions of the largest element of the resulting set. For each remaining edge adding i to produce B, take the square in B on i and $\max B$. The other incoming edge at B is in the tree. The two opposite edges have smaller target size. Thus the selected square products and tree ratios prescribe all ratios inductively and independently. This proves both sufficiency and independence of the 18 selected conditions. Over signs the tree carries 20 free bits. In the menu of binary parity readings of the edge signs at least 18 readings are necessary even for the yes-or-no coherence test. Otherwise the kernel has dimension greater than 20 and collides with the coherent identity. This cost refers to the partial record before the full braid relations. It does not charge for acquisition of the matrices themselves.

### Infinitesimal check

The same argument gives rigidity over local Artin complex algebras for the linear representation of $\Gamma$. Indeed let a lift reduce to the reference representation modulo the maximal ideal. On the finite local stabilizer I average the identity intertwiner by taking the sum of $\rho'(g)\rho(g)^{-1}$ over I and dividing by $|I|$. This intertwines the restrictions and reduces to the identity, hence is invertible. Conjugate to match the entire record. Distinct reference characters differ somewhere by a nonzero complex number, a unit in the new algebra. Thus the same block restrictions hold. The diagonal denominator and each nonzero reference product are units. The ratio and square reconstruction works verbatim, with all gauge factors reducing to one. Consequently every such lift is conjugate to the constant lift by a matrix reducing to the identity. In particular taking dual numbers gives $H^1(\Gamma,\operatorname{End}V)=0$ for the conjugation action. This is a statement for the indicated group quotient. The averaging proof would not apply to the infinite subgroup of unquotiented prefix twists.

## Harmonic descent on the ordinary cover

Restriction of the flat system to K is semisimple. For example [R §4](PERIOD.md) implies irreducibility even at finite index, since a finite-index subgroup has the same connected Zariski closure component containing the special linear group. There is a shorter argument for the part needed here. Choose a minimal nonzero K-submodule of a fiber. Its translates are simple K-submodules by normality. Their sum is nonzero and $\Gamma$-stable and hence is the whole fiber. A maximal independent subcollection gives a direct sum.

Apply the compact Kähler harmonic metric theorem on Y. In the conventions of [Simpson, Higgs bundles and local systems](https://archive.numdam.org/item/PMIHES_1992__75__5_0.pdf), Theorem 1(1) and Lemma 1.1, this gives a positive metric h and
$$
 \nabla=D+\Psi,\qquad \Psi=\Theta+\Theta^{*h},
$$
where D is unitary, $\Psi$ is self-adjoint in real directions, $\Theta$ has type $(1,0)$, $D^{0,1}\Theta=0$ and $\Theta\wedge\Theta=0$. Here the derivative on forms is covariant exterior differentiation. The identities imply $D\Theta=D\Theta^{*h}=0$, since flatness also gives $D\Psi=0$. The remaining curvature equation is
$$
 F_D+\Theta\wedge\Theta^{*h}+\Theta^{*h}\wedge\Theta=0 .
$$
These are general analytic inputs, independent of the modular functor. The metric existence in Theorem 1(1) is [Corlette's theorem](https://doi.org/10.4310/jdg/1214442469).

We spell out why finite descent works even when the restriction has multiplicity. For a flat morphism A between any two such systems use the induced decomposition $D_H+\Psi_H$ on Hom. On a holomorphic coordinate disk,
$$
 \begin{aligned}
 D_{H,j} A&=-\Psi_{H,j}A\quad(j=x,y),\\
 D_{H,x}\Psi_{H,x}+D_{H,y}\Psi_{H,y}&=0,\\
 \Delta\|A\|^2&=4\big(\|\Psi_{H,x}A\|^2+\|\Psi_{H,y}A\|^2\big).
 \end{aligned}
$$
The second equality is the real divergence identity from holomorphicity of the Higgs field and its adjoint equation. The third follows by unitary differentiation twice, using self-adjointness. The squared norm is plurisubharmonic on compact connected Y and hence constant. A intertwines the unitary connections and the two Higgs parts separately. This is the degree-zero harmonic comparison, also underlying Simpson Lemma 1.2. In particular a deck translate of the metric gives exactly the same decomposition by applying the result to the identity. A holomorphic deck translate satisfies the same equations by pullback. The average of the metrics is now legitimate because D preserves them all and the same $\Psi$ is self-adjoint for each. With the average as h every equation persists, and the metric and decomposition descend to $\mathcal B$.

## One rotated connection and the graded polarization

Set $\lambda=\exp(2\pi i/(r+1))$. The connection
$$
            \nabla_\lambda=D+\lambda\Theta+\lambda^{-1}\Theta^{*h}
$$
is flat with the same harmonic metric by the displayed equations. It descends on the very same equivariant smooth bundle. Inertia at a point acts there by the original maps, independently of the connection. Taking the comb as base point thus preserves the complete record above. Equivalently, along a common path from a smooth point, the record changes only by one simultaneous conjugacy. This is why the proof can use a single finite-order rotation without any continuity argument in a character variety.

By the recovery calculation there is an invertible flat morphism $A:(E,\nabla)\to(E,\nabla_\lambda)$ over $\mathcal B$. Pull it back to Y. Harmonic comparison proves
$$
                DA=0,\qquad A\Theta=\lambda\Theta A,\qquad
                A\Theta^{*h}=\lambda^{-1}\Theta^{*h} A .
$$
Thus $A^{*h}A$ is parallel for $\nabla$, as follows by taking the adjoints of the two intertwining identities. It descends, hence is a positive scalar by irreducibility downstairs. Rescale A to be unitary. Its orthogonal eigenspaces are smooth D-parallel subbundles. The Higgs field multiplies their eigenvalues by $\lambda$ and the adjoint divides by $\lambda$. The sum over any one cyclic orbit is flat, so only one orbit occurs.

That orbit has $r+1$ possible slots and at most r occupied slots. Start after a missing slot and number the consecutive eigenspaces $E_0,E_1,\ldots$ in the direction of multiplication by $\lambda$. If there were two runs separated by gaps, each run would be flat, contradicting irreducibility. The missing slot prevents wraparound. Now $\Theta$ raises the index by one, and $\Theta^{*h}$ lowers it. Assign $E_j$ type $(-j,j)$ and set
$$
 H=\bigoplus_j(-1)^j h|_{E_j},\qquad
 F_j=\bigoplus_{i\le j} E_i .
$$
The partial sums are holomorphic for $\nabla^{0,1}$ and satisfy Griffiths transversality. The sign operator is D-parallel and anticommutes with $\Psi$, so H is flat. This gives a polarized variation through the root origins, with no assertion that h itself is flat. For general rank r the finite rotation needs a missing slot. A cyclic shift on r lines at order r obeys the algebraic intertwining law and has nonzero r-th power, so that law alone at order r cannot force a bounded raising operator.

Apply the oriented four-point argument of O or [Q](GLOBAL.md) to identify the upper label. Its input is now provided directly. At the comb the all-active line has grade zero, and [Polar](POLAR.md) identifies H after constant positive normalization. Pullback to the stack with all markings rooted retains these properties. A change of linear lift by a finite unitary character is a tensor factor of type $(0,0)$. The marking scalars disappear in the projective line and on the Hom bundles. No step assumes O's disk-bundle contraction or the monodromy conclusion of N.

## A second finite check via the Hecke algebra

Even the joint twist spectra can be dropped if more harmonic comparisons are available. Each unit phase rotation on the cover remains irreducible downstairs. To see this, its restriction upstairs is semisimple by the harmonic metric theorem. For a downstairs invariant subspace, an upstairs equivariant projection onto it can be averaged over the finite quotient to obtain a downstairs projection, still identity on that subspace. Every downstairs flat endomorphism of a rotation intertwines D and the two Higgs parts separately, hence is a flat endomorphism of the original system and is scalar. This excludes proper nontrivial projections.

Each rotation retains the quadratic relation by the single cherry inertia and conjugacy of all generators. The algebra on k strands with the braid and quadratic relations has dimension at most $k!$. For example take products of the preceding algebra with the empty tail or one descending consecutive tail ending in a generator of smaller index, starting with $\sigma_{k-1}$. Right multiplication by a generator below the tail by at least two commutes through, the adjacent lower one extends it, the final one uses the quadratic, and an interior index i slides to the left as $i-1$ by a braid relation. This inductively proves the spanning bound. Inverses are linear combinations of the generator and identity. See [Hecke](Hecke.lean) for the span argument.

At rank 21 and $k=8$ there are at most $\lfloor40320/441\rfloor=91$ inequivalent simple modules of that rank. Indeed the semisimple quotient of a finite-dimensional complex algebra has a full matrix summand for each simple module. No semisimplicity of the Hecke algebra itself is presumed. Choose 92 distinct powers of a primitive 97th root as phases. Two representations are isomorphic. Harmonic comparison between them gives the same intertwining identities with the quotient of the phases, of order 97. Thus the same missing-slot proof goes through. The 92 bound is sufficient and does not assert optimality.

[Corner](Corner.lean) proves the scalar recovery and square criterion, as well as the combinatorial unwrapping and sign steps. [Hecke](Hecke.lean) gives the 92-evaluation alternative under full matrix evaluation at each phase. In this application fullness follows from complex irreducibility by Burnside's theorem. See [Referee](REFEREE.md) for the geometric steps still outside the formalization.

## Scope and comparisons

* [Morton, §2, p. 6](https://arxiv.org/pdf/math/0102098v1) describes the commuting braid factors of the full twist. [Martirosyan and Wenzl, Definition 1.7 and Example 1.8(2–3)](https://arxiv.org/pdf/2001.11440v1) discuss braid rigidity by path data, including the restricted root-of-unity setting. The recovery proof above derives the blocks from a single joint inertia record in one fixed rank. Its diagonal calculation is a form of the Jucys–Murphy method.
* [Godfard, Rigidity v2, Theorems 3.3 and 1.3](https://arxiv.org/pdf/2303.15366v2) already treats level-five rigidity and the existence of complex variations for the projective systems. [Hodge structures v2, Theorem 3.19](https://arxiv.org/pdf/2406.07459v2) gives much stronger compatibility across a modular functor. This argument avoids using those conclusions. It only concerns the named individual linear block with equal inputs.
* Simpson §4, Lemmas 4.1 and 4.5 give the eigenvalue-string and rigidity principles. The finite missing-slot argument above replaces the use of an infinite-order rotation here. A different shortcut is available through [Simpson, Local systems on proper algebraic V-manifolds, §§8–9](https://arxiv.org/pdf/1010.3363). The proof here uses the ordinary compact manifold version only.
* The passage to a Kähler cover, harmonic metric existence, pluriharmonicity and bundle descent remain mathematical arguments outside Lean. The imposed analytic inputs include the stable compactification and the standard ribbon representation. This argument supplies no native primitive, physical realization, or comparison of computational cost.
