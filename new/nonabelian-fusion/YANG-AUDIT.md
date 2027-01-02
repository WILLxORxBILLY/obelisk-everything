# Theorem S. The primary column and the moving-sphere test

This is a paper comparison, conditional on the compact polarized variation and the oriented four-point and trivalent conclusions in [O](THICKENING.md) and [Q](GLOBAL.md). It uses additional published Virasoro theory. It does not construct that polarization from Virasoro theory. The root calculation below gives a way to check a delicate specialization step using ordinary coherent sheaves on a singular coarse family.

**Independent construction at nine.** [Five comparisons](FORCE.md) and [Exchange](EXCHANGE.md) now supply a column with the required braid continuation, exponents and smooth and boundary ranks directly. In that route the signed moving-sphere argument below still identifies the highest line. The comparison with Virasoro primary vectors specifically uses the theory cited here.

**Theorem S.** Fix the output at infinity. In the convention of [Polar](POLAR.md), one constant diagonal change of comb coordinates identifies the column of chiral Yang–Lee sphere blocks evaluated on all primary vectors with a generator of the highest line at every smooth configuration, projectively. Its projective continuation extends over all the named fifth-root boundary charts. [R](PERIOD.md) therefore recovers the flag on the entire smooth configuration locus. This comparison uses no positivity inference from the conformal weights.

## A specialization test without choosing sections of gerbes

Let V denote the Fibonacci flat lift and L its highest line. Work with $D=\operatorname{Hom}(L,V)$ on the effective root stack. All marking scalars cancel. On a smooth forgetful fiber C, compactified with fifth roots at the remaining $n-1$ labels, we have
$$
 \deg(L^5|_C)=n-3,\qquad h^0(C,D)=1\quad\text{generically}.
$$
Here the degree uses the descended fifth power of the flat-lift subline, and is constant over smooth fibers. A change of flat scalar lift leaves the degree unchanged. For example, after passage to a common gerbe the fifth power of the ratio is flat and has zero degree. At every marked collision L has channel $\tau$. Indeed the trivalent all-$\tau$ computation applies at one refinement of each boundary divisor, and the inertia character is locally constant along that connected divisor.

To prove the formula, degenerate the fixed $n-1$ labels to a trivalent curve T. Its $n-3$ components give the moving four-point curves in the central fiber of the coarse universal curve. An inter-component seam is the curve obtained by inserting a tripod carrying the moving label into an edge of T. For $n=4$ use just the single four-point curve. By Q the descended $L^5$ has degree one on every such moving component. Add degrees in the flat proper coarse family. One can do this intrinsically using $(\det D)^5$. It descends since all root characters have fifth power one. On every moving component and on a smooth fiber its degree equals minus the block rank times the fifth degree of the corresponding highest subline, since the flat determinant contributes zero. The equality of degrees after specialization thus needs no linear lift on the entire coarse family.

The naive central fiber of the effective root stack over the coarse base can be nonreduced. Instead choose a disk with each base node coordinate $q_j=w^5$ and normalize the total pullback before specializing. Locally at a smooth point of a component each fixed equation $s_j^5=w^5$ separates into five branches permuted simply transitively by that root group. At the moving label's collisions with original marks one independent fifth root remains. At the seam over e the ordinary universal-curve equation is $xy=q_e$, with x and y the two smoothing parameters of the inserted tripod, up to units. Absorb units by local roots. With $x=u^5,y=v^5$, the normalized branches of $(uv)^5=w^5$ are $uv=\xi w$. The two rotations act transitively on the branches, with stabilizer
$$
             (u,v)\longmapsto (\zeta u,\zeta^{-1}v).
$$
The local quotient is thus the balanced stack $[uv=w\,/\,\mu_5]$, with coarse equation $xy=w^5$. These normalizations agree on overlaps by uniqueness. The special fiber is reduced and connected, and its component normalizations are precisely the three-root four-point spheres. In particular there is no implicit trivialization of a fixed-node gerbe on the original boundary stratum.

Pull D to this family and take its direct image to the coarse family. Locally this is a finite pushforward followed by finite-group invariants. Averaging gives a coherent direct summand commuting with specialization. Multiplication by w is injective before and after taking invariants, so the sheaf is flat over the disk. Fiberwise global sections compute the stack sections. The ordinary proper coherent semicontinuity theorem now applies. Over the entire connected smooth base the same argument works with just the marked fifth roots, whose covers are flat over the base. The jump locus is analytic by the proper cohomology theorem. Thus one good nearby fiber suffices for a dense open of good fibers.

Here is the central estimate. Split by the fixed channel projectors on one moving component. These are holomorphic projectors, since each fixed-node rotation is flat along the stratum and commutes with the Hodge splitting. Measure degrees by fifth powers. A rank-one block of V has degree zero, so after tensoring by $L^{-1}$ it gives degree $-1$. In a rank-two block, which requires four moving $\tau$ flags, the upper **subline** and lower **quotient** have degrees $1,-1$ by Q. After twisting the degrees are $0,-2$. These statements about twisted bundles descend even when the individual summands of V require a gerbe. Thus any section on a component takes values in upper lines only. Evaluation at any point is injective on sections, also after projecting onto any collection of fixed labels. This follows by taking fifth powers of line sections, without any holomorphic splitting of a rank-two block.

For any edge e of T and moving component at vertex a, label by e the fixed split with the mobile mark on a's side. If a touches e then every section has this label $\tau$ by the four-flag requirement. Otherwise follow the unique path from a toward e. At a seam crossed before reaching e, the e split is literally the same named split on both branches. Its projector on the common fiber is the same restriction in the original root chart, even though the two new seam rotations have opposite weights on the balanced chart. Induct back along the path using injectivity on the projection to the vacuum label. This forces all fixed labels $\tau$ on every component. At a seam over e itself one must distinguish the two different splits. The two incident components force their own respective fixed labels, so the shared value is in both $\tau$ sectors. No identification of those two projectors was used.

Only one upper line now remains per component. Evaluation on one component determines the whole section by connectedness and injectivity at the seams. The inclusion $L\hookrightarrow V$ gives a nowhere zero section. This proves the central estimate and the generic formula. Merely counting sections on the disjoint component normalizations would miss the matching condition.

## A second realization of the line

Use the simple Virasoro model $M(2,5)$ at $c=-22/5$. Its two simple modules have weights $h_1=0$ and $h_\tau=-1/5$. Use one fixed highest-weight vector per module, a highest covector at infinity, and a common choice of intertwining operator at each allowed vertex. Form the column f of all iterated matrix elements in a comb with $n-1$ finite inputs and output $\tau$. For example take one input at zero and the others in strictly increasing radial order, acting from inside out. The primary scaling law is common to the entries by telescoping the weights. Translation covariance follows by adjoining the vacuum at zero, using the creation formula at the innermost insertion, and commuting $L_{-1}$ through the product by the derivative identity. The outgoing highest covector kills $L_{-1}$. We can therefore use any finite input as origin, or fix two finite labels at zero and one.

The following checks pin the representation and the choice of dual.

* The two weights follow from the Kac formula after identifying repeated labels. In a primary-primary product the coefficient at grade m of target b multiplies $x^{h_b-h_i-h_j+m}$. The first nonzero coefficient must be highest by the positive Virasoro commutator, hence has grade zero by irreducibility. If the primary-primary product vanishes, commuting Virasoro generators past the primary gives zero on the whole second module. The intertwiner Jacobi identity then gives zero on all descendants in the first. Thus the highest coefficient determines the intertwiner. Multiplicities are at most one. Rigidity gives the vacuum in $\tau^2$. If it were the only summand, $\tau$ would be invertible of order two. Its double braiding with itself would square to one by the hexagons, forcing $\theta_\tau^4=1$ by balancing, whereas $\theta_\tau=\exp(-2\pi i/5)$. Hence $\tau^2=1+\tau$. The product of the nonzero highest coefficients is a nonzero leading comb coefficient, so the column is not identically zero.
* In a pair-first basis the positive half-turn on the two identical primary inputs has phases $\exp(\pi i(h_b-2h_\tau))$, namely $(-\zeta^3,\zeta)$ in order $(\tau,1)$ for $\zeta=\exp(2\pi i/5)$. The scalar is determined by the nonzero leading coefficient. We use continuation of the **column of values**, so $f(\gamma x)=M_\gamma f(x)$ for the deck action. In taking rows of a basis-change formula for linear functionals one can encounter the transpose of the abstract operator. Inverting the phases would instead change the normal orientation.
* In the three-input output-$\tau$ block write P and Q for the vacuum projections on the first and second adjacent pairs. With categorical dimension $\delta$ of $\tau$, $\delta^2=1+\delta$ and $PQP=\delta^{-2}P$. For the latter identity, partially closing the pair projector over one strand yields $\delta^{-1}I$ since its trace is one. Thus the categorical trace of $PQ$ on the triple is $\delta^{-1}$ whereas that of P is $\delta$. Its image is one simple $\tau$. Similarly $QPQ=\delta^{-2}Q$. These equalities survive transposition. In particular $P\ne Q$. The braid relation with ratio $r=\exp(\pi i/5)$ gives $r+(r-1)^2\delta^{-2}=0$. Hence $\delta^{-2}=A^2$ with $A=(1+\sqrt5)/2$. In a P-diagonal basis the diagonal entries of Q in order $(\tau,1)$ are $1-A^2,A^2$, and the off-diagonal product is $A^2(1-A^2)\ne0$. One diagonal rescaling makes Q exactly $FPF$ of Polar. The same rescaling works in every local pair by multiplying each comb entry by a fixed constant to the number of its vacuum edges. All two-dimensional recouplings use the same intertwiner bases and the same local labels, and singleton channels read the forced fusion outcome. This identifies all adjacent disk exchanges. No conjugate powers or inverse-transpose convention are needed after matching the analytic half-turn.

## A direct rank theorem from the two null vectors

This part is independent of compact Hodge existence. It also rules out base points of the primary column without a divisor argument. At **every smooth configuration** the span $W_j$ of derivatives through order j has
$$
       \dim W_j/W_{j-1}=\binom{d+1-j}{j},\qquad d=n-3
$$
for $0\le j\le\lceil d/2\rceil$, and all higher quotients vanish. Take $W_{-1}=0$. Thus the analytic ranks in R hold on the whole interior. The proof does not deduce signs of Hermitian forms from dimension counts.

Allow all $N=n-1$ finite coordinates $z_i$ to vary locally. Translation and scaling change the column by a common scalar at most, so this gives exactly the same jet filtration as fixing two finite labels. In the irreducible module of highest vector v, weight $h=-1/5$ and central charge $c=-22/5$, one has
$$
       L_{-2}v=\tfrac52 L_{-1}^2v,\qquad
       L_{-2}L_{-1}v=\tfrac15 L_{-3}v .
$$
Indeed $L_1,L_2$ kill the first difference by the Virasoro bracket. On the second difference $L_1$ gives $-6/5$ times the first difference and $L_2$ gives $(4(h+1)+c/2-1)L_{-1}v=0$. The positive Virasoro modes are generated by these two. Each singular vector of higher weight vanishes in the irreducible quotient.

For clarity, the Ward identity used here is just the stress-tensor insertion at a variable t. At a primary site k the polar terms are
$$
             \frac{h}{(t-z_k)^2}+\frac{1}{t-z_k}\partial_{z_k}
$$
acting on the correlator. This follows from the Virasoro modes of the conformal vector and the $L_{-1}$ derivative property. With an arbitrary descendant at i one uses its own modes for the polar terms there. The insertion is single-valued meromorphic in t by locality with the conformal vector (the intertwiner Jacobi identity), and is $O(t^{-2})$ since the highest covector at infinity kills negative modes. Thus the regular Taylor coefficients at i come entirely from the other sites. In particular their constant and linear coefficients compute $L_{-2}$ and $L_{-3}$ at i. Put
$$
  B_i(t)=\sum_{k\ne i}\left(\frac{h}{(t-z_k)^2}
                   +\frac{1}{t-z_k}\partial_{z_k}\right).
$$
The two relations above give the actual column equations
$$
     \tfrac52\partial_{z_i}^2 f=B_i(z_i) f,\qquad
     B_i(z_i)\partial_{z_i}f=\tfrac15 B'_i(z_i)f ,
$$
where the prime differentiates only t. Dropping the second equation loses the simple-pole constraints below.

At a fixed configuration let $\xi_i$ be symbols for $\partial_{z_i}$. Homogeneous polynomials of degree j map onto $W_j/W_{j-1}$ by evaluation of derivatives. The kernels contain the ideal generated by the principal parts of the displayed equations and the translation and scaling identities. Indeed any further derivatives landing on coefficients give only lower-order terms. In this symbol quotient
$$
 \sum_i\xi_i=\sum_i z_i\xi_i=0,\qquad
 \xi_i^2=0,\qquad
 \xi_i\sum_{k\ne i}\frac{\xi_k}{z_i-z_k}=0.
$$
The rational function $R(t)=\sum_i\xi_i/(t-z_i)$ therefore satisfies $R(t)^2=0$. Both double and simple poles cancel, and the square decays at infinity. Set $\Delta(t)=\prod_i(t-z_i)$. The first two constraints imply
$$
      q(t)=\Delta(t)R(t)=\sum_{i=0}^{d-1}a_i t^i ,
      \qquad q(t)^2=0 .
$$
Its coefficients generate the quotient since $\xi_i=q(z_i)/\Delta'(z_i)$. In an arbitrary monomial replace $a_i^2$ by the other terms from the coefficient of $t^{2i}$ in $q^2$, and replace $a_i a_{i+1}$ using the coefficient of $t^{2i+1}$ and division by two. In both cases every replacement pair has the same sum and strictly greater separation. The sum of squared indices strictly increases and is bounded at fixed degree. Hence separated squarefree monomials span. There are exactly $\binom{d+1-j}{j}$ of degree j, by subtracting $0,1,\ldots,j-1$ successively from the increasing indices.

For the polynomial calculation see [Ward](Ward.lean). In the possibly nonreduced symbol ring write $D_i=\Delta/(t-z_i)$ as the product omitting the i-th factor. The identity $(z_i-z_j)D_i D_j=(D_i-D_j)\Delta$ clears all denominators at once. Translation and scaling give $t^2q=\sum_i z_i^2\xi_i D_i$, proving the degree bound without division in that ring. The proof uses the ideal generated by these principal relations. It needs no assumption that arbitrary pointwise jet dependencies persist at neighboring points.

Finally the full Taylor span at **each** point is the entire block. Any linear functional annihilating every derivative annihilates the analytic germ, hence the continued column upstairs. Its values span a nonzero invariant space by the leading coefficient and equivariance. Irreducibility from [Polar](POLAR.md) applies since the named rotations and inner squares are pure disk motions. The sum of our grade bounds is precisely the block dimension by the comb count. Every bound is consequently sharp and the separated monomials give a basis in each associated grade. In particular $W_0$ has dimension one everywhere. At nine points this proves $1,6,10,4$ on every smooth chart from differential equations alone.

## The signed divisor at infinity

Fix the output and all but one finite label, moving z. On a dense open of fixed positions the radii about each finite collision center are distinct for the other fixed inputs. In a comb beginning at that center, the primary product yields convergent series with the following leading powers allowed, followed by nonnegative integral increments. At infinity put the moving intertwiner outermost with inner total b. A grade m state of that inner total gives $z^{h_{\rm out}-h_\tau-h_b-m}=z^{-h_b-m}$.

| Pair channel b | At finite $p_i$, in $z-p_i$ | At infinity, in $1/z$ |
|---|---:|---:|
| $\tau$ | $1/5$ | $-1/5$ |
| $1$ | $2/5$ | $0$ |

There are $n-2$ finite sites. Both local actions have fifth power one, so the column representation gives a linear flat lift W on the effective moving root sphere. The projective identification carries the Hodge line to a subline $L_W$ there. It has the same fifth degree as L by flat scalar comparison. The $\tau$ character is $\zeta$ at each finite site and $\zeta^{-1}$ at infinity. The vacuum-to-$\tau$ quotient is $\zeta$ at both kinds of sites.

Write $D_i,D_\infty$ for the reduced root points. The source line
$$
                 S=\mathcal O\left(\sum_i D_i-D_\infty\right)
$$
has the same characters as $L_W$ and fifth degree $n-3$. The quotient descends to the ordinary sphere and is trivial by degree zero. The column gives a holomorphic map $S\to W$ by sending the canonical meromorphic section 1 to f. In an ordinary root coordinate s the local generator at a finite site maps to $f/s$, while at infinity it maps to $sf$. This sign change matters. On a generic moving sphere the map is nonzero, and by the specialization test it is the highest inclusion up to a nonzero constant after identifying $S\simeq L_W$. In particular it has no zeros there. Treating infinity as just another finite puncture would give the wrong degree by two.

As an independent check of interior nonvanishing, fix coordinates $0,1,\infty$. The inclusion of the column in the highest line propagates from the generic fibers by holomorphic continuation. If there were a common zero at an interior configuration, a local scalar representing f in this line would have a zero divisor. At a smooth point of the reduced divisor some free-coordinate direction is transverse. Forgetting that coordinate maps the divisor onto an open subset of the fixed configurations by the inverse function theorem. That open subset meets the dense good set for this choice of moving label, a contradiction. The fibers on which f vanishes identically contain no open family by analytic continuation. This proves interior nonvanishing. Over nested boundary charts the projective extension is the already existing Hodge line by equality on the dense interior. No assertion that the unscaled scalar column is a nowhere zero holomorphic section on the compactification is intended.

## Exact boundary jets and the unmarked-component obstruction

There is also a direct projective extension of the primary expression that needs no compact Hodge input. Let T be a stable tree, rooted toward the output. For a subset S of its internal edges, place vacuum on precisely S and $\tau$ on all other edges and original marks. Let $m_v$ be the number of $\tau$ flags at v. Omit sectors with any $m_v=1$. Write
$$
 H_0(t)=H_2(t)=1,\qquad
 H_m(t)=\sum_{j\ge 0}\binom{m-2-j}{j}t^j\quad(m\ge3)
$$
with zero terms after the separated subsets run out. Let $k_0(S)$ count vertices with $m_v=0$. At a point of this stratum one has

$$
\begin{aligned}
 \sum_j \dim(W_j/W_{j-1})t^j
   &=\sum_S t^{|S|}\prod_v H_{m_v}(t),\\
 \sum_j \dim(F_j/F_{j-1})t^j
   &=\sum_S t^{|S|-k_0(S)}\prod_v H_{m_v}(t).
\end{aligned}
$$

Here $F_j$ is the increasing Hodge filtration of R. Only the second formula and comparison with that filtration invoke the Hodge input. Even at nine points the first filtration may require more than three derivative orders.

**Local extension.** Choose the outgoing flag on each component at infinity and two other flags at zero and one. Take nested affine screens, inserting a child by $x=p_e+q_e x'$ at its parent's flag $p_e$, with $q_e=s_e^5$. These are the usual plumbing coordinates with child coordinate $1/x'$ at the node. The zero anchor follows actual leaves along successive zero anchors. Let $k_e$ be the number of original inputs below e. In a continued comb frame put
$$
                    g=\prod_e s_e^{-(k_e-1)}f.
$$
On the punctured chart this is single-valued since the full cluster twists have fifth power one. In a basis splitting off e first, the cluster of $k_e$ primary inputs contributes
$$
              q_e^{h_b-k_e h_\tau+\ell}\qquad(\ell\ge0)
$$
on its output b of grade $\ell$. To see this, take the cluster anchor as origin, put its finite inputs innermost in a radial product, and group by the intermediate grade. The powers telescope by homogeneity. Grade zero is the tensor product of the primary evaluations in the cluster and the remaining sphere with b at the anchor. All rebracketings and continuation matrices here are constant on a branch. Absolute convergence in radial order justifies regrouping. Distinct spectator radii and strict radial order within the cluster hold on open subsets. For fixed choices of the other nonzero scales the single-node result thus holds first for generic tangential coordinates. Negative Laurent coefficients in $s_e$ are holomorphic in the remaining variables on each punctured chart, and vanish identically by continuation. This extends g at all single nodes. Hartogs extends it across the multiple intersections. Equivalently one can apply the no-negative-powers test in every variable on product annuli.

After this normalization, sector S has only powers
$$
                 \prod_e s_e^{\,\mathbf 1_{e\in S}+5a_e},
                 \qquad a_e\ge0.
$$
This follows by the same expansion for each e and the simultaneous named projectors. Its lowest coefficient, taken with all $a_e=0$, is the tensor of the primary columns on the components in that sector, up to fixed fusion bases and nonzero scalar normalizations. Extract the outermost cluster first and repeat in the resulting factors. Each cluster at the time of extraction still contains all its original inputs. Thus its exponent is computed with $k_e$ unchanged, even when the output of its parent is vacuum. Reordering the spectator inputs between extractions uses the constant fusion and braid maps in their respective factors. Equivalently, take the successive limits on an open set of distinct radial orders and continue the coefficient holomorphically. No interchange of unrelated asymptotic series is required.

Vacuum primary flags can be deleted by the unit identity. If the output itself is vacuum, the m active primaries are all finite. In this case the preceding rank proof has the additional principal constraint $\sum_i z_i^2\xi_i=0$ from $L_1$ invariance of the vacuum covector. The interpolation polynomial now has degree at most $m-4$ with m finite sites, so the same count holds. Equivalently transfer an active point to infinity by primary covariance. The disk action on the vacuum output is irreducible by capping one input as in O. For $m=0,2,3$ the nonzero constant, two-point and three-point expressions give rank one. Forgetting vacuum flags is locally submersive on the smooth component moduli when $m\ge3$, by fixing any three active flags. In particular the all-$\tau$ coefficient is nonzero at every point and g generates a projective extension. The extensions on overlapping charts agree by equality on the dense smooth locus.

**Jet count.** Differentiating once in each root of S and in no others isolates precisely its lowest tensor coefficient at the stratum. Tangential derivatives give the tensor-product filtration with the sum of the orders, since the vertex coordinates vary independently. Through order four these are the only possible contributions. To handle arbitrary order we need the following cost bound.

For a multi-index a write $A=\sum_e a_e$. The higher coefficient of the displayed powers is a sum of component tensors with total Virasoro descendant grade at most $2A$. Indeed in the same outermost-first extraction, use the resolution of the identity on grade $a_e$ of the intermediate module. It supplies a grade-$a_e$ state on the parent and a dual grade-$a_e$ state on the child. These graded pieces are finite dimensional. The remaining unextracted clusters still have primary leaves. An earlier extraction may have left descendant spectators or a descendant at the output. Radial expansion still applies to arbitrary states. To center an extraction translate by the cluster anchor, fixed independently of the remaining scales. Translation preserves the states at finite sites in translated affine coordinates. On the output a translation exponential acts by $L_{-1}$ on the right of a finite-grade covector and thus only lowers the grade. This is the derivative identity with the vacuum at the origin, just as for primaries. Fusing and braiding changes are independent of the inserted states. Iterating proves the bound first on radial opens, then by continuation. In particular neither a descendant on one side alone nor an independent sum of two unrelated levels at one edge describes a sewing coefficient.

On each component a matrix element with total descendant grade b lies in the span of derivatives of the primary column of order at most b. This is a vector statement in its fusion basis. First remove outgoing descendants by commuting the corresponding positive mode $L_k$ across the finite insertions. Its commutator with a field at x is the sum of fields with states
$$
          \binom{k+1}{j+1}x^{k-j}L_j u,\qquad -1\le j\le k.
$$
The $j=-1$ term is an ordinary derivative of the field with state u. Remaining terms never increase grade and the positive mode kills the vacuum on the right. Once the outgoing covector is highest, remove a finite $L_{-k}$ for $k\ge2$ by taking the regular Taylor coefficient of degree $k-2$ of the stress tensor at that site. As before, only poles at the other finite sites contribute. Their modes again have $j\ge-1$, with the $-1$ term treated as one derivative. A finite $L_{-1}$ is itself just one derivative. Induction on b, differentiating scalar coefficients by the product rule, gives the bound. After removal of descendants, the primary covariance and deletion of vacuum flags reduce these derivatives to tangential derivatives of active configurations, without increasing order.

Consequently, after l further tangential derivatives the coefficient lies in the tensor filtration of order at most $2A+l$. The same subspace is already attained by lowest normal derivatives and tangential derivatives through total order $|S|+2A+l$. The actual higher normal derivative costs $|S|+5A+l$. Therefore the additional normal powers never enlarge the predicted span. This proves the first formula in every degree.

For the second formula refine each vertex of valence r to trivalent vertices and use O's failed-vertex rule. With $m\ge2$ active flags, insert each of the $r-m$ vacuum flags on an active arm of an m-flag tree. Each insertion adds exactly one failed vertex. For $m=2$ start with the active line. The active tree gives $H_m$ by the comb calculation. With no active flags all $r-2$ vertices fail. Thus summing the extra failures gives $2|S|-2k_0(S)$. The joint grades of the old fixed-edge projectors are constant under smoothing the added edges, since they commute with the Hodge decomposition. This proves the second identity sector by sector.

**Sharp criterion.** Under the comparison with L, $W_j=F_j$ for every j at a point if and only if every component carries an original mark. In the marked case $k_0(S)=0$ throughout, so the cumulative jet dimensions exhaust the Hodge dimensions by transversality. If an unmarked component has valence r, take S to be its r incident edges. Each neighbor retains at least two active flags, so the sector exists and $k_0=1$. Its first Hodge line occurs in grade $r-1$ but the entire sector needs at least r derivatives by inertia. This obstructs equality even if $r-1\ge5$. For example the six-point tripod of cherries gives $1+3t+t^3$ for the jets and $1+3t+t^2$ for Hodge grades. At nine points an unmarked trivalent center with three three-leaf tails gives $1+6t+10t^2+4t^3$ for the Hodge grades and $1+6t+9t^2+5t^3$ for the jets. Thus an everywhere immersive highest line can lose an osculating dimension in order two.

## Source ledger

* [Huang, q-alg/9505020v1](https://arxiv.org/pdf/q-alg/9505020v1), Theorem 2.1 for the minimal-model list and weights, Theorems 3.8–3.10 for the tensor structure. The argument above avoids using a fusion parity test with redundant Kac labels.
* [Huang, math/0206206v3](https://arxiv.org/pdf/math/0206206v3), Theorems 3.5, 3.7 and 3.9 for absolute convergence of many ordered products, continuation away from collisions and vertex tensor structure.
* [Huang, math/0502533v2](https://arxiv.org/pdf/math/0502533v2), §1 pp. 4–5 for the hypotheses in the Virasoro case, §2 pp. 13–14 for the matrix-element convention and continuation, Theorems 3.8 and 4.1 for rigidity and ribbon twist.
* [Feigin and Stoyanovsky, hep-th/9308079v1](https://arxiv.org/pdf/hep-th/9308079v1), Remark 2.2.4 and Proposition 2.6.1 for the square-zero current and difference-two bases in the level-one principal space. These algebraic patterns have prior art. The argument here obtains the finite polynomial from the two Yang–Lee differential symbols and proves saturation by analytic continuation.
* [Gui, 2011.07450v6](https://arxiv.org/pdf/2011.07450v6), Theorem 13.1 for simultaneous sewing convergence under its hypotheses. The moving-sphere argument bypasses any inference from that convergence to a polarized global extension.
* The extra geometric ingredients are the ordinary universal stable curve, its plumbing equation, normalization in finite quotient charts, the proper coherent semicontinuity theorem and the sphere line classification. The specialization and primary comparison arguments here are mathematical proofs outside Lean. They do not remove O's external compact Hodge existence input or supply native evaluation of a complex period.
