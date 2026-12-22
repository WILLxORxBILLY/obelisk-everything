# What a boundary hides, its response can reveal

Independent investigation, 14 November 2026. **Status: conditional mathematical results with proofs; not an adopted law of Obelisk.** The contribution is a correspondence and an instrument design within the two-arm cast. The tools have substantial precedents in statistics and tomography. Publication-level novelty is not established.

The question developed here is:

> **Are the patterns a boundary cannot see the same mathematical objects as the relationships that no separate adjustment of its local gains can change—and can boundary response measure those relationships?**

For the calibrated instrument below, the answer is yes, with a precise distinction between linear patterns and logarithmic invariants. The same incidence kernel that describes passive blindness indexes a complete family of invariants under boundary gains. A first-order response recovers every one of them.

This suggests a concrete detector: compare relational invariants over moments, rather than interpreting every change in local intensity as a change in organization. A change in an invariant cannot be explained by the declared class of separate endpoint gains. It does not, by itself, identify a collective cause, an interior field, or a predictive state.

The central formulas are

\[
\boxed{J=\chi-\operatorname{diag}(q)+2qq^{\mathsf T}},
\qquad
\boxed{\kappa_c(p)=\sum_e c_e\log p_e,\quad Bc=0.}
\]

Here q is the ordinary boundary profile, chi its response to a specified pre-aggregation gain protocol, J the hidden joint distribution of the two landings, and B the actual cast-incidence map. The first formula makes the second family measurable.

## 1. What is preserved, and what is added

The operative axiom A remains fixed, at the apex of the unit-height, unit-radius, 45-degree reference cone. A cell is a fixed exterior place. No cell travels. No weight is asserted to be material content filling a place; weights describe contributions to a declared measurement of expression.

L2 remains externally supplied. L3 retains its approved definition as normalized change in residual volume. The live conflict about L3 is not resolved. Neither q, chi, nor kappa is L2, L3, or V. In particular, an unchanged q does **not** imply an unchanged residual volume. The state can include trace and an unknown remainder that this instrument does not recover.

The cast and its even, adding split are used as the conditional instrument distinguished in the canonical text. They are not promoted to a universal law of the two fields or their quasi boundary. This paper uses the cone's reference surface as the landing surface; identifying it with an empirically formed quasi boundary would require an application mapping.

The added assumptions are:

1. A declared observation assigns finite, nonnegative contribution weights to fixed cells. Their positive total is known or separately measured; normalization gives p.
2. Each contribution has two known landing locations and is divided equally between them. The detector adds arrivals.
3. A controllable acquisition operation can multiply a contribution **before its two landings are aggregated**, by the product of a gain assigned to each landing. The weights are stable over a probe sequence, or repeated preparations supply the same distribution.
4. To use fluctuations instead of active probes, replace assumption 3 with the paired-emission sampling model in section 8.

Assumption 3 is an access assumption, not a law obtained from the cone. Gains applied to already merged boundary totals do not satisfy it. A physical susceptibility can replace this acquisition response only after establishing the corresponding response law in that application.

## 2. The object comes from the cone

Write D=1−h. In the region where both arms land,

\[
0<D\le r\le1,
\]

a fixed cell \((r,\theta,1-D)\) casts to

\[
(r\cos\theta,r\sin\theta,1-r),\qquad
(D\cos\theta,D\sin\theta,1-D).
\]

Both surface points have the same azimuth. Their unordered pair identifies the cell: the larger radius is r and the smaller is D. The apex is excluded. Nothing is claimed for exterior cells whose arms do not both land.

At finite resolution, label boundary bins \(1,\ldots,n\). Let E be the supported unordered landing pairs, and \(p_e\ge0\), \(\sum_ep_e=1\), their contribution shares. Several cells indistinguishable at this resolution contribute to the same \(p_e\); recovering that share does not separate them.

For \(e=\{i,j\}\), define

\[
b_e=e_i+e_j,\qquad B=(b_e)_{e\in E}.
\]

A coincident landing, if included, has \(b_{ii}=2e_i\). The principal example uses strictly exterior cells and requires no surface-cell convention.

Define the symmetric joint table obtained by randomly labelling the two landings:

\[
J_{ij}=p_{\{i,j\}}/2\quad(i\ne j),\qquad J_{ii}=p_{\{i,i\}}.
\]

Then the ordinary half-cast reading is

\[
q=J\mathbf1=\frac12Bp,\qquad \mathbf1^{\mathsf T}q=1.
\]

J is an ordinary joint probability table, **not** a quantum density matrix; it need not be positive semidefinite. The pair-incidence graph used below records these geometric landings. It does not replace the primitive or supply dynamics.

## 3. First response completes the pair measurement

Give bin i a positive gain \(g_i=e^{u_i}\). The declared operation is

\[
p_e(u)=\frac{p_e e^{b_e^{\mathsf T}u}}{Z(u)},\qquad
Z(u)=\sum_ep_e e^{b_e^{\mathsf T}u}.
\]

Equivalently,

\[
J(u)=\frac{D_gJD_g}{g^{\mathsf T}Jg},\qquad
q(u)=J(u)\mathbf1=\frac12\nabla\log Z(u).
\]

The exponential is the logarithmic parametrization of multiplicative gains. It asserts no Boltzmann energy or equilibrium law.

**Theorem 1.** For every distribution on the allowed pair set, including distributions with zeros, the first normalized response

\[
\chi_{ij}=\left.\frac{\partial q_i(u)}{\partial u_j}\right|_{u=0}
\]

satisfies

\[
\chi=\frac12\operatorname{Cov}_p(b)
=\operatorname{diag}(q)+J-2qq^{\mathsf T}.
\tag{1}
\]

Consequently \((q,\chi)\) determines every pair weight. Also chi is symmetric, positive semidefinite, and \(\chi\mathbf1=0\).

**Proof.** Differentiation gives

\[
\partial_jq_i=\tfrac12\bigl(\mathbb E[b_ib_j]-\mathbb E[b_i]\mathbb E[b_j]\bigr).
\]

For \(i\ne j\), \(\mathbb E[b_ib_j]=2J_{ij}\). For \(i=j\), \(\mathbb E[b_i^2]=2q_i+2J_{ii}\). Since \(\mathbb E[b]=2q\), equation (1) follows and can be inverted. Covariance gives positivity; \(\mathbf1^{\mathsf T}b=2\) gives the null direction. ∎

For two distributions with the same q,

\[
\chi(p')-\chi(p)=J(p')-J(p).
\tag{2}
\]

Thus the full first response loses no further hidden pair structure. In Frobenius norm the differences in J and chi have exactly the same size. This is an algebraic statement, not a bound on the cost of measuring derivatives.

**Finite probes.** If the relative transmitted total \(Z_j\) is also recorded, a finite gain \(a\ne1\) on bin j yields

\[
J_{ij}=
\frac{Z_jq_i(\log a\,e_j)a^{-\mathbf1\{i=j\}}-q_i(0)}
{a-1}.
\tag{3}
\]

The first term in the numerator is \((Jg)_i=q_i+(a-1)J_{ij}\). A baseline and one setting per bin therefore recover J from ideal data. Attenuation \(0<a<1\) suffices. The relative-total and stability assumptions are essential.

## 4. The passive blind space indexes complete relational invariants

Fix E and assume \(p_e>0\) there. The passive map misses differences \(c\in\ker B\). Every such c sums to zero, because \(\mathbf1^{\mathsf T}B=2\mathbf1^{\mathsf T}\). Define

\[
\kappa_c(p)=c^{\mathsf T}\log p.
\]

**Theorem 2.** These log-contrasts completely classify positive distributions up to endpoint gains:

\[
\kappa_c(p')=\kappa_c(p)\ \text{for every }c\in\ker B
\quad\Longleftrightarrow\quad
p'_e=\frac{p_e e^{b_e^{\mathsf T}u}}{Z(u)}
\ \text{for some }u.
\tag{4}
\]

**Proof.** Gains add \(B^{\mathsf T}u-\log Z\,\mathbf1\) to \(\log p\), which every c annihilates. Conversely equality of all contrasts says

\[
\log p'-\log p\in(\ker B)^\perp=\operatorname{im}B^{\mathsf T}.
\]

Exponentiation gives the gain representation. Its normalization can be absorbed into a uniform gain since every column of B sums to two. ∎

There are \(|E|-\operatorname{rank}B\) independent contrasts. If every pair and diagonal is admitted, this is \(n(n-1)/2\), the passive blind dimension. The correspondence uses the **same vectors** in two spaces: additive changes of weights the sensor misses, and functionals of log weights endpoint gains preserve. It does not identify additive and multiplicative changes themselves.

For a four-cell rectangle the contrast is the familiar log odds ratio

\[
\kappa=\log\frac{p_{13}p_{24}}{p_{14}p_{23}}.
\tag{5}
\]

Every endpoint gain cancels. Four-cell rectangles need not span all invariants of a general merged-arm support; use the actual kernel of B.

**Unknown visibility.** If unknown positive endpoint gains act first and calibrated relative probes act afterward, both before aggregation, the probes reconstruct the gain-adjusted J. Its contrasts equal the original ones. Changes in those contrasts cannot be attributed to this factorized visibility class. Arbitrary cell-specific visibility is not removed and can imitate any positive change.

### Marginals and invariants together determine the distribution

If p and p' have the same q and the same contrasts, their log ratio is a boundary field, so

\[
D(p'\Vert p)+D(p\Vert p')
=(p'-p)^{\mathsf T}\log(p'/p)
=u^{\mathsf T}B(p'-p)=0.
\]

Thus \(p=p'\).

In fact, each positive gain orbit meets every feasible strictly positive marginal fiber once. Minimize \(D(z\Vert p)\) over \(Bz=2q_*\). The feasible set is compact. If it contains a positive point, the minimizer cannot have a zero coordinate: moving toward that point decreases the objective with a negative infinite one-sided derivative at the zero. Lagrange multipliers give \(\log(z/p)\in\operatorname{im}B^{\mathsf T}\), since the constant vector is in that image. Strict convexity gives uniqueness.

This is a specialization of the established exponential-family/Birch intersection theorem. Here it characterizes what the passive reading omits, what local gain adjustments preserve, and how response joins the two descriptions.

## 5. Four strictly exterior cells: an exact detector

Take surface radii

\[
(s_1,s_2,s_3,s_4)=(0.2,0.4,0.6,0.8)
\]

at a fixed azimuth. Use four fixed cells with (depth, radius) pairs

\[
(s_1,s_3),\ (s_1,s_4),\ (s_2,s_3),\ (s_2,s_4).
\]

All have positive departure and height below A. Give them weights

\[
p_{13}=p_{24}=\frac{1+\vartheta}{4},\qquad
p_{14}=p_{23}=\frac{1-\vartheta}{4},
\qquad -1<\vartheta<1.
\tag{6}
\]

Every passive profile is identical: \(q=(1/4,1/4,1/4,1/4)\). But

\[
\chi=\frac18
\begin{pmatrix}
1&-1&\vartheta&-\vartheta\\
-1&1&-\vartheta&\vartheta\\
\vartheta&-\vartheta&1&-1\\
-\vartheta&\vartheta&-1&1
\end{pmatrix},
\qquad
\kappa=2\log\frac{1+\vartheta}{1-\vartheta}.
\tag{7}
\]

Apply log gain t at bin 1. Direct substitution gives

\[
q_3(te_1)-q_4(te_1)
=\frac{\vartheta}{2}\tanh(t/2).
\tag{8}
\]

One controlled contrast identifies theta in this one-parameter family, while every passive profile remains the same. For a factor-two attenuation, \(t=-\log2\), the contrast is \(-\vartheta/6\). At \(\vartheta=\pm1/2\) it is \(\mp1/12\); the invariant odds ratios are 9 and 1/9.

The nonzero response eigenvalues are \((1+\vartheta)/4\) and \((1-\vartheta)/4\). At the limiting perfect pairings \(\vartheta=\pm1\), one vanishes. The log odds diverge there, so support information or response eigenvalues are preferable near such limits.

This is an association between two geometric landings. It establishes a measurable relational difference with a precise nuisance class, not causation or goal-directedness.

## 6. A collective pairing constraint appears as response symmetry

**Theorem 3.**

\[
a^{\mathsf T}\chi a=0
\quad\Longleftrightarrow\quad
a_i+a_j=c\ \text{on every supported pair}.
\tag{9}
\]

Such a direction leaves the entire normalized distribution unchanged under every finite gain \(ta\), not just to first order.

**Proof.** The response energy is \(\tfrac12\operatorname{Var}(a^{\mathsf T}b)\). It vanishes exactly when that variable is constant on the positive support. Its exponential then multiplies every contribution by the same factor. ∎

For connected support, subtract \(c/2\) from every \(a_i\). The remaining values alternate in sign along each edge. An odd cycle, including a loop, forces them all to zero. A bipartite support permits one extra direction: +1 on one class and −1 on the other.

After removing unoccupied bins, if the support has b bipartite connected components,

\[
\dim\ker\chi=1+b,\qquad \operatorname{rank}\chi=n-1-b.
\tag{10}
\]

The uniform gain is always invisible. Each extra null direction expresses a pairing constraint. In (6), every contribution crosses from \(\{1,2\}\) to \(\{3,4\}\), so opposing gains cancel. A perfect matching splits the support and creates another symmetry.

For any \(s_i\in\{-1,1\}\), there is also an exact quantitative identity:

\[
s^{\mathsf T}\chi s
=2\Pr(\text{both landings in the same sign class})
-2(q^{\mathsf T}s)^2.
\tag{11}
\]

When each class has half the passive share, the final term vanishes. The response is exactly twice the fraction violating the cross-class constraint.

The graph ingredient is the standard signless-incidence/bipartiteness relation. The interpretation is a constraint detected through an accessible gain symmetry.

## 7. Continuum geometry and resolution

The reconstruction does not depend on a lattice. Let Gamma be the cone's landing surface with its Borel sets, and J a symmetric probability measure on \(\Gamma\times\Gamma\), supported on actual cast pairs. Let q be its marginal. For bounded u define

\[
dJ_u(x,y)=Z(u)^{-1}e^{u(x)+u(y)}dJ(x,y).
\]

For bounded f,g, set

\[
\chi(f,g)=
\left.\frac{d}{d\epsilon}\int f\,dq_{\epsilon g}\right|_{\epsilon=0}.
\]

Differentiation is justified by boundedness. Symmetry gives

\[
\boxed{\int f(x)g(y)\,dJ
=\chi(f,g)-\int fg\,dq
+2\int f\,dq\int g\,dq.}
\tag{12}
\]

Indicator functions determine J on every measurable rectangle, hence as a finite measure. The cast-pair map on the stated cone domain is injective, so fully resolved response determines its contribution measure. This is ideal functional access, not a finite-data result.

If P merges disjoint bins,

\[
q_{\rm coarse}=Pq,\quad J_{\rm coarse}=PJP^{\mathsf T},
\quad\chi_{\rm coarse}=P\chi P^{\mathsf T}.
\]

Reconstruction commutes with merging because
\(\operatorname{diag}(Pq)=P\operatorname{diag}(q)P^{\mathsf T}\).
Log odds generally **do not** commute with merging; invariant comparisons require common resolution.

Ring-integrated measurements recover ring-pair weights and lose unresolved azimuth. Angularly resolved measurements retain it. Known area or detector weights enter the contribution measure or are calibrated out; no uniform-volume or uniform-surface-density assumption is made.

## 8. Active response, paired fluctuations, and the access obstruction

### Active acquisition

The device must implement gain products on each contribution before aggregation. A known two-port source coupling, a pair-sensitive acquisition gate, or a justified natural response law could provide this. The theorem specifies what that access buys; it does not establish that a given natural system supplies it.

A baseline plus probes and relative totals reconstructs J by (3). Selected contrasts then compare relational structure across stable windows. The source distribution must not drift materially during a probe sequence.

Reweighting an already aggregated record instead gives

\[
\widetilde q_i(u)=\frac{e^{u_i}q_i}{\sum_j e^{u_j}q_j},
\qquad D\widetilde q(0)=\operatorname{diag}(q)-qq^{\mathsf T}.
\tag{13}
\]

It depends only on q and reveals no pairing. Multiplying the outgoing halves separately and then adding them has the same limitation. It is not joint pre-aggregation gating.

### Paired sampling

Suppose each registered event contributes \(b_e/2\), with pair e independently drawn from p. For a batch of N events,

\[
S_N=\tfrac12\sum_{a=1}^N b_{e_a},\quad
\mathbb E[S_N]=Nq,\quad
\operatorname{Cov}(S_N)=\frac N2\chi.
\tag{14}
\]

Repeated batch totals reveal chi without retaining individual pair identities. No temporal memory between events is required: the association is within an event's two landings.

For a random N independent of the iid pair sequence, with mean \(\lambda>0\) and variance v, total covariance gives

\[
\operatorname{Cov}(S_N)=\frac\lambda2\chi+vqq^{\mathsf T}.
\tag{15}
\]

The sum of a batch's boundary contributions is N, so its count moments are observable in this ideal model. For a Poisson count, \(v=\lambda\), hence

\[
J=\frac2\lambda\operatorname{Cov}(S_N)-\operatorname{diag}(q).
\tag{16}
\]

These are measurement fluctuation identities, not a general thermodynamic fluctuation-dissipation theorem. Cross-event correlations, source drift, detector cross-talk, or unequal unknown splitting add terms and invalidate direct inversion. Recording only one randomly selected half of each event yields a categorical covariance depending solely on q, and fails to recover J.

This is a precise candidate for a counter of otherwise hidden pairing structure, not a universal counter for emergence.

## 9. Information and operational sufficiency

### Geometry itself can contribute to mutual information

From q and chi one can calculate

\[
I(J)=\sum_{ij}J_{ij}\log\frac{J_{ij}}{q_iq_j}.
\]

It vanishes iff \(J=qq^{\mathsf T}\), or equivalently
\(\chi=\operatorname{diag}(q)-qq^{\mathsf T}\).
This is standard mutual information for the specified random labelling. It does not resolve the archive's unsettled identification of every “hidden information” definition.

Allowed support can force I to be positive. In (6),

\[
I=\log2+\frac{1+\vartheta}{2}\log(1+\vartheta)
+\frac{1-\vartheta}{2}\log(1-\vartheta).
\]

The first log 2 is present even at zero association because every pair crosses the two groups. Treating that as evidence of newly emerged organization would be incorrect.

For a support-aware comparison, declare a positive reference w on E. Let \(p_*\) be its unique gain transform with \(Bp_*=Bp\). Then

\[
D(p\Vert w)=D(p\Vert p_*)+D(p_*\Vert w).
\tag{17}
\]

Substitute \(\log(p_*/w)=B^{\mathsf T}u-\log Z\) and use equal means to prove the identity. The excess \(D(p\Vert p_*)\) vanishes exactly when p differs from w only by endpoint gains. Its **value is not gain-invariant**, though its zero condition is. The contrasts \(\kappa_c(p)-\kappa_c(w)\) are the actual invariants. The reference is a modeling declaration, not an independence law selected by geometry.

### Sufficiency depends on allowed operations

Let T be any statistic from which all probe profiles \(q_p(u)\), near zero, can be determined. If \(T(p)=T(p')\), the profiles and their derivatives agree; theorem 1 implies \(p=p'\). Thus T is injective.

On the positive simplex over E, a continuous statistic into \(\mathbb R^d\) therefore requires

\[
d\ge |E|-1.
\tag{18}
\]

If d were smaller, composing T with inclusion into \(\mathbb R^{|E|-1}\) would continuously inject an open subset of that dimension into a lower-dimensional plane. Invariance of domain says the image is open, a contradiction.

This does not contradict passive closure or approximate prediction. Exact sufficiency under this rich protocol family retains the entire pair distribution. It need not be the full Obelisk state, and a reconstructed distribution need not evolve autonomously.

## 10. Why two landings suffice: a sharp response-order bound

Consider a separate generalization with k unordered landings per contribution. Its incidence vector \(b\in\mathbb N^n\) has \(\sum_i b_i=k\). Use product gains and observe \(q=\mathbb E[b]/k\).

**Theorem 4.** The baseline q and its derivatives through order \(k-1\) determine the full distribution on incidence vectors. For \(k\ge2\) this response order is necessary in general.

**Proof of sufficiency.** Since \(q=\nabla\log Z/k\), those derivatives give cumulants through order k, hence raw moments through that order. For \(|\alpha|=k\),

\[
\Pr(b=\alpha)=
\frac{\mathbb E\prod_i(b_i)_{\alpha_i}}{\prod_i\alpha_i!}.
\tag{19}
\]

The falling-factorial product vanishes unless \(b_i\ge\alpha_i\) for every i, which at equal total forces \(b=\alpha\); there it equals \(\prod_i\alpha_i!\). The integrand has total degree k. ∎

**Sharpness.** Divide \(2k\) boundary labels into k pairs and select one from each. Write the choices as \(s_a\in\{-1,1\}\), with

\[
p_\vartheta(s)=2^{-k}\left(1+\vartheta\prod_{a=1}^k s_a\right),
\qquad |\vartheta|<1.
\]

All incidence moments of degree below k are independent of theta: a product of fewer than k indicators misses at least one choice. The degree-k parity moment differs. Thus responses through \(k-2\) cannot distinguish the family, while order \(k-1\) can. ∎

This counts landing multiplicity, not general many-body interaction order. The actual two-arm instrument has k=2; no higher-arm structure is attributed to Obelisk.

## 11. Accuracy and the physical bridge

Identifiability is not uniform finite-data recoverability. If estimated and true q are probability vectors with entrywise error at most \(\epsilon_q\), and chi has entrywise error at most \(\epsilon_\chi\),

\[
\|\widehat J-J\|_{\max}\le\epsilon_\chi+5\epsilon_q.
\tag{20}
\]

Use \(|\widehat q_i\widehat q_j-q_iq_j|\le2\epsilon_q\) in (1). A four-term log contrast has error at most \(4\epsilon_J/a\) when all four true and estimated entries are at least \(a>0\). Rare pairings make log invariants expensive to measure.

A response is compatible with this model only if reconstructed J is symmetric and entrywise nonnegative, has total one and row sums q, and obeys the declared support. Symmetry and positive semidefiniteness of chi alone are insufficient. These conditions concern this acquisition model, not the entire Obelisk framework.

The remaining bridge is precise:

> Can a natural or engineered boundary provide calibrated multiplicative access to its two landings, or sufficiently controlled paired fluctuations, without already recording the hidden pairs?

An affirmative construction would turn the theorem into an instrument. Failure would delimit its access class. Neither follows just from the cone.

## 12. Archive comparison and prior art

Reading sequence: canonical world and mission first; three independent directions recorded in the initial note; landscape and selected original records next; committed calculations in the working note; sealed synthesis body afterward. Its headings were inspected just before the working note. No source file was edited.

| Earlier result | What was already established | Present contribution |
|---|---|---|
| C-069 | Passive cast kernels, blind squares and rank counts | The same kernel indexes complete gain-invariant log-contrasts, measurable by response |
| C-074, especially item 4 | Zero log-square contrasts of product patterns; product fitting with separated arms | Nonzero contrasts and gain-orbit classification for merged arms, with response access |
| C-075 | Arrival timing under a specified walk recovers contributions | Gain response or paired fluctuations without a selected transport law |
| C-087 | Blind spaces depend on the landing | The response theorem is specific to the declared two-point instrument, not a flat shadow |
| C-088, especially item 1 | A round trip through passive totals cannot recover hidden differences | Equation (13) preserves that obstruction; successful access acts before factorization |
| Cards 225-14, 226-15, F5–F17; Investigations V–XI | Closure, memory, covariance and prediction under specified dynamics | Exact sufficiency under a rich probe family; no autonomous evolution is asserted |
| Sealed order-kernel synthesis | Finite-resolution stochastic prediction for order-preserving transport | No use of its particle construction, order, negative dependence or predictive-width result |

The original C-074 and C-075 records are important: it would be false to claim the archive had never recognized log-square structure or reconstruction through richer observation. The candidate advance is the particular correspondence **passive kernel → gain invariants → first response**, with its nuisance-gain interpretation, continuum form and response symmetries. It was not found in the result cards or the selected original records consulted. That is a bounded comparison, not proof of absence from all 307 sources.

External primary sources checked:

1. **Wainwright and Jordan, _Graphical Models, Exponential Families, and Variational Inference_, proposition 3.1.** Log-partition derivatives give means and covariance, the identity behind theorem 1. [Author monograph](https://www.cs.columbia.edu/~blei/fogm/2023F/readings/WainwrightJordan2008.pdf).
2. **Améndola, Kohn, Reichenbach and Seigal, _Toric invariant theory for maximum likelihood estimation in log-linear models_.** Torus actions, moment constraints, scaling and Birch's theorem give the general setting for section 4. [Research paper](https://arxiv.org/abs/2012.07793).
3. **Chen, Cao and Bu, _Network Tomography: Identifiability and Fourier Domain Estimation_.** Theorem 2 uses routing-matrix rows and pairwise row products to identify latent distributions under independence assumptions. Close precedent for completing a deficient linear observation with higher statistics. [Research paper](https://arxiv.org/abs/0712.3618).
4. **Lev-Ari, Ephraim and Mark, _Traffic Rate Network Tomography with Higher-Order Cumulants_.** Cumulant matching and Khatri–Rao powers improve identifiability. Close precedent for section 10, with a different stochastic model. [Research paper](https://arxiv.org/abs/2012.07224).
5. **Mercado, Tudisco and Hein, _Clustering Signed Networks with the Geometric Mean of Laplacians_.** Its signless-Laplacian discussion states the bipartite-component zero-eigenvalue relation behind section 6. [Research paper](https://arxiv.org/abs/1701.00757).

The general machinery is known. The search was focused, not exhaustive, and does not certify priority for the combination. The result is a candidate theoretical discovery within the Obelisk investigation, with the physical access assumption visible.

## 13. Verification

The proofs are by hand. The primary verification passed 100 exact reconstruction and finite-probe cases; all 1,023 nonempty supports on four bins for the rank formula; 60 exact gain-invariance cases; 126 partition identities; 54 coarsening cases; and 1,199 lower-moment equalities in the parity examples. Numerical derivatives agreed within 1.38 × 10⁻¹¹.

A fixed-seed simulation used 80,000 independent batches of 32 paired events. From aggregate batch totals, the true shares (0.4, 0.1, 0.1, 0.4) were estimated as (0.39993, 0.10006, 0.09977, 0.40024). This is a check of the stated sampling model, not empirical evidence about a natural system or an optimal sample-cost result.

One independent reviewer read the full manuscript and reported no decisive mathematical error in an interim message. It correctly singled out pre-aggregation access as essential. The reviewer produced a separate exact-check script, but its session ended at a usage limit before a final review report. The primary investigator ran that script separately; see REVIEW-STATUS.md for the final execution status. This is a preliminary independent review, not completed certification. No Lean proof or empirical validation is claimed.

