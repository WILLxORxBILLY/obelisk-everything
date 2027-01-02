# 195 · How many contacts determine the common star?

[Global anchor theorem 192](../jordan/README.md) · [Full contact and price theorem 188](../../frontier28/lorentz/README.md) · [Earlier differential 188](../../frontier28/lorentz/rank/README.md) · [Charged bank 175](../../coherence27/balanced/README.md) · [Exact panels](ledger.txt) · [Replay](verify.sh)

## 1. Three different certificate sizes

Use the trace-four representatives, signature $(2,2)$, distinct sites, W or D labels and equation
$$
 (X_iX_j-\lambda_{ij}I)^2=0,\qquad \lambda_{ij}=(\det X_i\det X_j)^{1/4}
 \tag{J}
$$
of 192. Each test is one **calibrated matrix** predicate on specified sites in one tuple. A label edge alone conveys no such result. Use W indices $0,\ldots,4$ for positive axes, $5,\ldots,9$ for their negatives. For D index by four bits in little-endian order, append parity as bit five and take signs $(-1)^{b_j}$. Edges have four-bit XOR of weight one or two.

The [ledger](ledger.txt) gives nested sets of distinct tests, all required affirmative. Read the first line of vertices as a complete five-clique, then three contacts per new site, then the listed edge additions.

| Panel | W | D | What follows |
|---|---:|---:|---|
| Triangle attachments | 25 | 43 | Local balance in one star without anchors, plus a distant exact split counterexample on each graph |
| Diamond attachments | 30 | 52 | Global balance in one star with the balanced seeds of 192 |
| Independent coordinates | 35 | 65 | Full local Lorentz classification and price without anchors |
| All contacts | 40 | 80 | Global classification and price under 192 |

Local means in a neighborhood of the full original labelled tuple, with arbitrary matrix variations, with no explicit radius. The first two panels admit genuine nearby deformations breaking unmeasured edges. The third panel size is optimal for infinitesimal rigidity, and deleting even one test of the displayed third panel loses the local contact conclusion. We do not claim arbitrary singular systems with fewer equations cannot be rigid. The second panel is optimal in the specific proof calculus of §5.

## 2. A tensor argument removes every split mode

Write the original matrices $I+\Gamma(v_i)$ for the five-generator Clifford star with spatial vectors of 188. At every site $|v_i|^2=1+s^2$, with $s=1$ or $\sqrt{3/2}$. Call $\Gamma(x)$ simply x in Clifford products. The normalized matrix $Z_i=X_i/(\det X_i)^{1/4}$ gives
$$
 P_i=(Z_i+Z_i^{-1})/2,\qquad Q_i=(Z_i-Z_i^{-1})/2.
$$
At the base $P_i=v_i/s,\ Q_i=I/s$. Multiplying (J) by invertible factors gives $Z_i Z_j+Z_j^{-1}Z_i^{-1}=2I$, equivalently
$$
 \{P_i,P_j\}+\{Q_i,Q_j\}=2I,\qquad
 [Q_i,P_j]-[Q_j,P_i]=0.
$$
These transformations preserve differential kernels at solutions.

Separate each traceless Hermitian variation into five vector and ten Hermitian bivector coordinates. Vector variations within the star always leave Q scalar, and contribute only scalar Hermitian equations. On a pure bivector variation B the determinant derivative vanishes by trace orthogonality. Thus
$$
 \dot Q_i=(B+Z_i^{-1} B Z_i^{-1})/(2s)
$$
is a bivector. Indeed decompose B into a bivector containing $v_i$ and its orthogonal complement in the bivector space. The first anticommutes with $v_i$ so the sandwich gives $-B$ there. The other commutes with $v_i$, and multiplication by $v_i$ gives an imaginary triple product, again a Hermitian bivector by five-dimensional Clifford duality. The same argument gives a bivector for $\dot P_i$.

Let $K_i$ be the skew map on spatial vectors defined by $[\dot Q_i,x]/(2\mathrm i)$, using the bivector part. This map from bivectors is faithful, as seen on each elementary coordinate pair. From $[P_i,Q_i]=0$ and the skew equations,
$$
 K_i v_i=0,\qquad K_i v_j=K_j v_i \quad (ij\text{ tested}).
$$
On the initial five-clique the tensor $T_{ijk}=\langle K_i v_j,v_k\rangle$ is symmetric in the first pair and antisymmetric in the last. Alternating those transpositions around the six permutations gives $T=-T$. The five vectors span, since their Gram matrix is $2I+(s^2-1)\mathbf1\mathbf1^t$. Thus each initial K vanishes. Each new vertex has three earlier neighbors forming a triangle **in the original graph**. Their mutual tests need not be retained here. The four original vectors are linearly independent by the same Gram formula. The new K kills all four, so it vanishes by skew symmetry.

Now $\dot Q_i=0$ for pure bivector motions. The identity $P_i^2-Q_i^2=I$ implies $\dot P_i$ anticommutes with $v_i$, hence is of the form $\mathrm i\,v_i\wedge a_i$ in Clifford notation. Differentiating the Hermitian equation gives
$$
 v_i\wedge v_j\wedge(a_i-a_j)=0
$$
because triple products are linearly independent. On the initial basis, coordinate k of $a_i$ agrees for all $i\ne k$. This furnishes a common a modulo each site's own vector. Two independent attachments forming a linearly independent triple with the new site extend it, by intersecting $\operatorname{span}(v_i,v_j)$ for the two neighbors j. These five parameters are exactly common unitary conjugations generated by $\mathrm i\Gamma(a)$, up to a fixed nonzero factor. There are no other bivector freedoms since $\dot Z_i=\dot P_i+\dot Q_i$.

## 3. From differentials to actual matrices

On the star, (J) reduces to $1+v_i\cdot v_j-s_i s_j=0$ where $s_i=\sqrt{|v_i|^2-1}$. Its derivative at the base on motions u is $-(v_i-v_j)\cdot(u_i-u_j)$. For each ledger prefix with m edges these m rows are independent by [integer elimination](panels.py) modulo 101, after scaling all vectors by $\sqrt2$. Thus the full differential rank is $10N-5+m$. The [independent matrix test](audit.py) computes the same six ranks directly modulo 41 with $\mathrm i\mapsto9,\sqrt2\mapsto17$, using traceless matrix units. As in 188, every entry before reduction belongs to the localized ring generated by these radicals with denominators supported on two and three. Products reduce before any 64-bit overflow, since multiplying two reduced four-square matrices costs at most $4\cdot40^2$ per entry and the displayed scalar factors and intermediate sums fit with ample room.

Take that many independent real scalar equations of (J), defining locally a smooth manifold of dimension $5N+5-m$. Inside it are the balanced star solutions of the m scalar equations, varying smoothly in $5N-m$ variables by the implicit function theorem, conjugated by the five extra unitary directions above. The derivative has full dimension, so these fill a relative neighborhood by the inverse function theorem. This proves exact local balance, including for the first panel.

At $m=5N-15$ the dimension is twenty. The twenty-dimensional orbit of 188 lies inside this manifold with full tangent dimension, hence fills a neighborhood. For any iid weights on the tuple the normalized price at $\kappa=7/172$ is at least $47/50$, with only the standard uniform frames up to unitary attaining equality by 188. Conversely any panel with fewer edges has insufficient infinitesimal rank since each tested edge imposes just one vector equation. For any proper subset of the displayed basis the independent scalar contact functions themselves admit arbitrary small prescribed values. Set one omitted value nonzero and the rest zero. This gives actual nearby star matrices breaking that contact.

## 4. An exact remote split completion

At the last site of either first panel only three anchors are tested. For W these are $I+G_j$ on three orthogonal spatial vectors of length $\sqrt2$. For D move the other fifteen vertices by one common Lorentz boost to obtain the same three-anchor geometry. Along the normalized sum of the three anchor spatial vectors their common component is $u=\sqrt{7/6}$ and their time is $t=\sqrt{3/2}$. Put $d=\sqrt{2/3}$, $g=3(t-du)$, $h=3(u-dt)$. Then $g^2-h^2=1,\ gt-hu=1$, and $0<h<1/4$. Change the longitudinal coordinate and time by the matrix with diagonal g and off-diagonal $-h$. Times stay positive since every spatial norm is $\sqrt{5/2}$. The three times are now one, hence the three spatial vectors orthogonal of length $\sqrt2$.

The three generators split into two two-dimensional irreducible blocks, by the two opposite eigenvalues of their normalized imaginary triple product. Set Q scalar $3+2\sqrt2$ on one block and $3-2\sqrt2$ on the other. Put
$$
 P=(I-Q)(G_1+G_2+G_3)/2,\qquad Z=P+Q.
$$
Then $P^2=I+Q^2$ since each scalar q solves $3(1-q)^2/2=1+q^2$. Each block of Z has determinant $-1$ and trace $2q$. Thus $X=Z/3$ is trace-four of signature $(2,2)$ with nonscalar Q, hence split. The three products satisfy (J) since $Q$ commutes with the anchors and $\{P,G_j\}=2(I-Q)$. The [exact check](audit.py) also squares the three matrix residuals directly. All other sites are balanced and distinct. This demonstrates a sharp local versus global distinction for triangle attachment, even with every other spectrum balanced.

## 5. Sharp reuse in the anchor calculus

Use the following fixed proof rules from 192. Start by certifying one initial five-clique for W with four balanced anchors. For D certify both five-cliques $A=\{0,1,2,4,8\}$ and $B=\{0,1,3,5,9\}$ with $0,1,2,4,3,5$ balanced. Each remaining vertex requires four affirmative contacts to previously established anchors carrying at least five verified edges among them. Additional tests are allowed. Charge once per distinct J test, with all past results reusable. Balanced anchor certification and identification of the sites are separate premises. Rounds refer to dependencies between deductions, not parallel access to hardware.

W requires $10+4\cdot5=30$ tests and achieves it in one post-seed round. D starts with 19 tests. No outside vertex sees four known neighbors with five of those 19 tests. The only extra edges among the initial eight are $23,45,89$ in two-digit pair notation. Thus at least one additional test among the eight is needed even before the first new deduction. Four incoming tests per new vertex are all distinct, giving $19+1+4\cdot8=52$. Even testing all initial edges cannot certify vertices 14 or 15 immediately since each has only three known neighbors.

By symmetry choose the extra edge $(2,3)$. At the optimal budget the first post-seed round can use only sites $6,7,10,11$. Each such site i takes anchors $i\bmod 2,2,3$ and one other, $4+b_i$ for the first two or $8+b_i$ for the last two. Allow each site to defer. Then **a second round finishes exactly when some used even and used odd site choose opposite bits**. The finite proof in [panels.py](panels.py) tests all $3^4$ states. For each it builds just the tested edges and enumerates all four-subsets of currently known vertices for each remaining site. This suffices since incoming edge sets for simultaneous deductions are disjoint. Counts by first round size 2, 3, 4 are 8, 24, 14 respectively, with none smaller. The ledger uses $0001$. In particular if all four act, feasibility is just nonconstancy. This is an exact optimality statement for this inference system, not a minimum over all possible contact theorems.

## 6. What otherness can read

Apply [algorithm §4.1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1aa2273bc7935746ea3e607b9fda0ea186966dda/algorithm-20261223/ALGORITHM.md#41-the-protocol) to the retained cases of 175. [Readout.obl](Readout.obl) replays 112 charged productions on the eight supplied ports. Of 120 grades, 64 are sensitive to the selected difference. The first four edge readings $a,b,c,d$ on these live cases give every four-bit input four times. We use them as the schedule bits, or as a compressed XOR difference of two D labels. These are declared encodings. No physical calibration follows.

* For all-active scheduling three relative readings determine success. Even adaptive linear queries on the four-bit input require three in the worst case. A failure leaf of an affine decision tree must lie inside $\{0000,1111\}$, of dimension one.
* For D incidence the predicate is $f=e_1+e_2$ in the elementary symmetric polynomials over $\mathbb F_2$, by weights. Four fixed linear readings are necessary and sufficient. Its polar form has matrix $I+\mathbf1\mathbf1^t$, invertible in dimension four, so no nonzero translation preserves f. Three adaptive linear readings suffice. Read $x=a+b,\ y=c+d$ and then $(1+x)a+(1+y)c$ with coefficients chosen by those answers. XOR this last bit with $x\lor y$. The native file evaluates the conditional answer using change gates on the original bits, not physical adaptive acquisition. Three is sharp. There are six zeroes, and no affine plane of zeroes. If there were one, its direction would be a totally isotropic two-space equal to its polar perpendicular. On every other parallel plane the restriction would be nonconstant affine, adding two zeroes per plane to the initial four. This contradicts six. Thus any zero leaf has dimension at most one.

These query bounds are for linear readings of the declared compressed input. They make no restriction on the price of arbitrary nonlinear instruments. The [three-case model](Separations.obl) records realizable D rows from §§3–4, with thin for 43 tests and thick for 52. The distant split fails thick by 192 since all seed assumptions hold. A nearby star flex passes thick but fails full. Thus neither ordinary label comparisons nor all of the smaller paid observations recover the full contact predicate. The final force judgment is confined to those three cases.

[Replay](verify.sh) needs Python with NumPy and SymPy, the repository Lean/Mathlib environment and B pointing to the native interpreter. It checks the ledger, ranks, 32 dictionary tokens, all 23 native judgments with individual reversals, and [Lean controls](Panels.lean) on the tensor sign, split scalar root and Boolean predicates. The geometric and implicit function proofs are written. Discovery here uses cubic elimination on matrices of size proportional to the number of sites for the sparse panels and a constant 81-state search. The four stored binary readings or their affine summaries identify neither the grade nor any matrix. The independent-price problem away from contact neighborhoods still needs a bound on the cost of failing the tests.
