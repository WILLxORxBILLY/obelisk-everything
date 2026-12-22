# Acquisition without known pairs
## Continuation of the boundary-response investigation

**Status:** mathematical acquisition theorems under an explicit statistical model; no new law of Obelisk is adopted. This continues DISCOVERY.md. Pair identities, source labels, and event-to-event matching are never given to the experimenter.

The main advance is a realization and a classification. Independent local attenuators and a single pooled detector suffice to recover a hidden pairing matrix. **The detector can report only whether a window was empty.** Patterned no-detection probabilities recover both the mean coefficients and the excess-noise matrix, which often calibrate unknown efficiencies as well. When calibration is ambiguous, its exact ambiguity is a convex polytope, and the previous relational invariants remain identifiable.

The essential extra information is the joint response encoded in patterned no-detection probabilities; second-order count statistics are an alternative way to acquire it. Neither route needs knowledge of which arrivals form a pair. A paired-emission mechanism is required to interpret the result as a source-pair distribution and calibrate losses. Its applicability must be established separately.

## 1. Access contract

Choose n addressable boundary regions on the canonical cone. Their coordinates or actuator identities are known; which two regions are linked by a contribution is unknown. The full allowed pair set can be supplied by geometry, but the occupied support and its weights are inferred. Several geometrically unresolved cells may share a bin pair.

Cells stay fixed. Each sampled expression contribution produces two registration opportunities at its two cast landings. Counting one registered half as one click is a detector convention; multiplying by one half recovers the even-split expression units. No material particles or moving cells are introduced as the ontology of Obelisk.

For each repeated observation window:

- A source produces N contributions, where N is Poisson with an unknown fixed mean \(\lambda>0\).
- Their unordered landing pairs are iid with unknown distribution p, independent of N. Equivalently the source is a Poisson stream of marked expression samples.
- Each half at region i independently survives with probability \(\eta_i g_i\). The fixed efficiency \(0<\eta_i\le1\) is initially unknown. The relative attenuation \(0\le g_i\le1\) is chosen and known.
- The minimal observation is a **single bit: zero surviving halves, or at least one**. Count-resolving observations of C provide an alternative derivation. There are no endpoint-resolved output channels, pair labels, matched arrival times, source IDs, or source-event brackets.
- Windows are independent repetitions with stationary parameters. Both halves from a contribution are assigned to the same window; crossing delays must be negligible or corrected. For the binary route, saturation after the first registered half is harmless if it does not change whether an otherwise nonempty window is detected. Recovery across windows and false triggers still matter.

This uses ordinary independent attenuation of each outgoing half. It does **not** implement the earlier hypothetical joint acceptance gate.

The experimenter initially has an empty-window frequency at a baseline attenuation, and the addresses of the controllable regions. An intervention selects an attenuation vector and estimates another empty-window probability. Hidden correspondence never enters a control instruction. Repetition is required: a single binary sample does not determine its probability.

The primitive supplies the two-landings map only on its stated domain \(0<D\le r\le1\); no extension beyond that domain is assumed. A, L1, externally supplied L2, L3 and the State Law retain their meanings. This observation does not recover trace or the unknown state remainder.

## 2. Scalar counting law

As before, symmetrize the unknown pair distribution:

\[
J_{ij}=p_{\{i,j\}}/2\ (i\ne j),\qquad J_{ii}=p_{\{i,i\}},
\qquad q=J\mathbf1,\quad \mathbf1^TJ\mathbf1=1.
\]

J is entrywise nonnegative and symmetric, not necessarily positive semidefinite. Loops represent two landings in one resolution bin and are optional. Independent detection of two halves is still required for a loop.

Define two unknown objects:

\[
m=\lambda D_\eta J\mathbf1,\qquad
K=\lambda D_\eta J D_\eta.
\tag{1}
\]

**Theorem A — the full counting experiment.** At every attenuation g,

\[
\log\mathbb E[z^{C_g}]
=2(m^Tg)(z-1)+(g^TKg)(z-1)^2.
\tag{2}
\]

Consequently

\[
\mu(g)=\mathbb E C_g=2m^Tg,\qquad
F(g)=\operatorname{Var}(C_g)-\mathbb E C_g=2g^TKg.
\tag{3}
\]

The entire scalar count distribution is determined by these two functions. Higher factorial cumulants vanish; higher ordinary cumulants need not vanish.

**Proof.** A contribution landing at i,j has count generating function
\((1+\eta_i g_i(z-1))(1+\eta_j g_j(z-1))\).
Average over p and apply the generating-function identity for a Poisson sum,
\(\log\mathbb E z^C=\lambda(\mathbb E z^{X}-1)\).
The linear coefficient is \(2\lambda q^TD_\eta g\), and the quadratic coefficient is \(\lambda g^TD_\eta J D_\eta g\). Differentiation at z=1 proves (3). ∎

A second derivation makes the operational content clear. Poisson marking splits the source into independent streams of contributions producing zero, one or two registered clicks. Thus
\(C=N_1+2N_2\), where independent Poisson variables have rates
\(2m^Tg-2g^TKg\) and \(g^TKg\). These are nonnegative in the model. No individual two-click event must be identified in the data.

**Minimal statistical order.** Mean data under every possible independent attenuation recover only m. With perfect efficiency this is only the marginal q times the source rate. Any distinct pair distributions with equal q have identical mean responses to every attenuation, including adaptive protocols based on those exact means. Section 7 gives such a family.

Order two suffices for K, and order one fails on that family. This is minimal *moment order*, not a claim that no finite-sample distributional procedure can use fluctuations indirectly.

## 3. Finite acquisition with no output labels

### Minimal detector: empty versus nonempty

Set \(v(g)=\log\Pr(C_g=0)\). Evaluating (2) at z=0 gives
\[
v(g)=-2m^Tg+g^TKg.
\tag{3a}
\]

**Theorem A2 — binary acquisition and sharp setting count.** Independent endpoint attenuation and pooled empty-window probabilities identify precisely the same (m,K) as full counting distributions. With all pairs including loops admitted, \(d=n(n+3)/2\) mask settings suffice and are necessary in the worst case for exact probability-oracle acquisition. If loops are known absent, \(d=n(n+1)/2\) suffice and are necessary. These statements count distinct probability measurements, not repeated windows needed to estimate them.

For the case allowing loops, measure \(v_i=v(e_i)\), \(w_i=v(e_i/2)\), and \(v_{ij}=v(e_i+e_j)\). Then
\[
m_i=(v_i-4w_i)/2,\qquad K_{ii}=2(v_i-2w_i),\qquad
K_{ij}=(v_{ij}-v_i-v_j)/2.
\tag{3b}
\]
These are 2n single-region settings and \(n(n-1)/2\) two-region settings. If loops are absent, \(K_{ii}=0\), so \(m_i=-v_i/2\) and the half-strength single-region settings can be omitted.

**Proof of minimality.** Every log-void datum is one linear equation in the d unknown entries of m and symmetric K (with zero diagonal when specified). There is a nonempty open set of physically realizable coefficients: take K entrywise positive on the allowed complete support and invertible, and choose m such that \(K^{-1}m>\mathbf1\); theorem B constructs its physical realization. Fewer than d equations have a nonzero joint null direction. Small perturbations along it remain in this open physical set and have identical data. For a deterministic adaptive strategy, follow its settings at an interior true point; the same perturbations preserve every preceding datum, hence preserve every chosen setting by induction. Thus adaptation cannot improve the worst-case bound. ∎

This sharp result is for pure pair emissions, full control, unknown fixed efficiencies and unknown source rate, with n≥2 in the loopless case. A known sparse support or additional calibration information can lower the count. It does not assert optimal sample complexity.

**Why this is not circular.** A mask opens regions i and j, but does not select a known source pair. Every hidden contribution is independently thinned by whichever regions it happens to reach. The detector gives one pooled bit. Cross-mask changes in the logarithm of the empty probability infer the unknown connection.

### Optional count-resolving acquisition

With complete control of the n regions, use masks \(e_i\) and \(e_i+e_j\). All entries are 0 or 1, so no amplification is needed.

\[
m_i=\mu(e_i)/2,\qquad K_{ii}=F(e_i)/2,
\]

\[
K_{ij}=\frac{F(e_i+e_j)-F(e_i)-F(e_j)}4,\quad i\ne j.
\tag{4}
\]

Thus \(n(n+1)/2\) settings suffice, estimating a mean and excess variance at each. This is a sufficient finite design, not a claim of optimal setting count for joint unknown gains.

If masks cannot completely block a region, measurements on any full-dimensional open box inside \((0,1)^n\) also determine the same linear and quadratic polynomials. Finite polynomial interpolation replaces (4).

The labels here name controllable boundary regions. They are not hidden pair labels. A single pooled detector can remain spatially unlabeled throughout.

The previous first-response correspondence survives in a more demanding form:
\[
\nabla F(g)=4Kg.
\]
First responses of excess noise at a spanning set of biases recover K. A first response at only one bias need not do so. The acquisition cost has moved from hypothetical joint gating to measuring fluctuations and changing the known bias.

For the binary route, \(\nabla v(g)=-2m+2Kg\) and \(\nabla^2v=2K\). Differences of first responses at spanning biases also recover K. The quadratic information is acquired by interference between *mask effects* in a probability, not by wave interference or pair-matching hardware.

## 4. Exact classification with unknown efficiencies

The excess-noise data alone recover K. Therefore they recover pair support and every endpoint-gain invariant of J. For example,
\[
\frac{K_{13}K_{24}}{K_{14}K_{23}}
=\frac{J_{13}J_{24}}{J_{14}J_{23}}.
\]
A positive diagonal ambiguity cannot change this ratio.

The means contain additional information.

**Theorem B — complete calibration fiber.** Remove unoccupied bins, so every row of K is nonzero. Given full-control data (m,K), define
\[
\mathcal T(m,K)=\{t\in\mathbb R^n:Kt=m,\ t_i\ge1\}.
\tag{5}
\]
The physical parameters compatible with the entire experiment are exactly
\[
\eta_i=1/t_i,\qquad
\lambda=t^TKt=m^Tt,\qquad
J=\frac{D_tKD_t}{t^TKt},
\quad t\in\mathcal T(m,K).
\tag{6}
\]
For data generated by the model, \(\mathcal T\) is nonempty and compact. The source rate lambda has the **same value for every t in this fiber**.

**Proof.** A physical realization has \(t=D_\eta^{-1}\mathbf1\), hence \(Kt=m\); normalization gives (6). Conversely any such t produces positive efficiencies at most one and a normalized nonnegative symmetric J. Substitution into (1) recovers exactly m and K, hence by theorem A every count distribution.

If \(t'=t+\delta\) and \(K\delta=0\), then \(t'^TKt'=t^TKt\) and \(m^T\delta=t^TK\delta=0\). This proves rate invariance. To see compactness, for every coordinate j there is an i with \(K_{ij}>0\); nonnegativity and \(Kt=m\) bound \(t_j\le m_i/K_{ij}\). The feasible set is closed and bounded. ∎

**Consequences.**

- If K is invertible, \(t=K^{-1}m\): source rate, all efficiencies and the full pair distribution are identifiable, despite no paired or spatially resolved output records.
- If K is singular and one feasible realization has every \(t_i>1\), small perturbations along \(\ker K\) remain feasible. The indistinguishable family has dimension \(\dim\ker K\).
- At the boundary \(t_i=1\), singular K can still have a singleton feasible fiber. The exact criterion is that (5) is a singleton, not merely a rank test.
- Every remaining J ambiguity is diagonal congruence. All previous kernel log-contrasts, on positive support, are therefore identifiable even when individual efficiencies are not.
- Zero efficiency is excluded for a reason: entirely invisible regions destroy support identifiability.

This is a sharper result than saying “unknown gains leave only gain invariants.” Under this acquisition model, the first moment can remove much or all of that ambiguity.

It also gives a model-consistency criterion: a measured (m,K) must have K symmetric and entrywise nonnegative, geometric support, and a nonempty feasible set (5). These conditions are sufficient for a realization within this model; they do not establish that the actual data-generating mechanism is unique outside it.

### Example of genuine residual ambiguity

Take the four-cell family in section 7 at theta=0, lambda=1, and every efficiency equal to 1/2. Then \(m_i=1/8\), each supported off-diagonal \(K_{ij}=1/32\), and
\[
t=(2+d,2-d,2,2),\qquad |d|\le1
\]
all satisfy \(Kt=m\).

The resulting pair shares are
\[
p_{13}=p_{14}=(2+d)/8,\qquad
p_{23}=p_{24}=(2-d)/8.
\]
They differ, yet produce the same complete scalar count law under every mask. Their odds ratio remains one. This is an exact indistinguishability construction, not a failure of a particular reconstruction algorithm.

## 5. Partial control: an exact equivalence theorem

Let available attenuations have the form
\[
g=g_0+Uz
\]
for z in an open neighborhood of zero, with all gains between zero and one. Columns of U are specified physical control patterns; they need not address regions individually.

**Theorem C.** Two objects (m,K) and (m',K') give identical count laws for all these controls iff, writing differences as \(\Delta m,\Delta K\),
\[
g_0^T\Delta m=0,\quad U^T\Delta m=0,
\]
\[
g_0^T\Delta K g_0=0,\quad U^T\Delta K g_0=0,\quad
U^T\Delta K U=0.
\tag{7}
\]

**Proof.** The full laws are equal iff both polynomial coefficients in (2) agree. Expand the linear and quadratic polynomials in z; equality on an open set is equality of coefficients. ∎

These are all the information in the experiment. Arbitrarily many samples, higher count moments, or adaptive choices within the same control family cannot distinguish parameters satisfying (7): every conditional count law remains equal at every step.

When \(S=\operatorname{span}\{g_0,\operatorname{im}U\}\), the recoverable data are precisely \(m|_S\) and the bilinear restriction \(K|_{S\times S}\). If admissible matrices are constrained by known geometric support E, identifiability is the injectivity of this restriction on that supported matrix space, together with the mean channel and physical feasibility.

This is a finite linear-algebra criterion that can be checked **before collecting data**, without knowing pair weights.

### Sharp control dimension with known unit efficiency

Set \(H=\lambda J\). Suppose \(\mathbf1\in S\) and the available controls explore a relatively open subset of S. Then \(m=H\mathbf1\), so the mean restriction is already determined by the quadratic restriction.

If every unordered pair including loops is allowed, H ranges over symmetric matrices. Recovery of all H requires and is guaranteed by
\[
\dim S=n.
\]
For \(S\ne\mathbb R^n\), a nonzero v perpendicular to S gives the invisible difference \(vv^T\). Small positive and negative multiples around a strictly positive H give valid distinct patterns; because \(\mathbf1\in S\), their total rate agrees.

If same-bin pairs are known absent, H has zero diagonal. Then a sharper result holds.

**Theorem D — one missing control direction is tolerable.** For all strictly positive off-diagonal patterns on n bins, at least \(r=n-1\) control-span dimensions are necessary. At \(r=n-1\), writing \(S=h^\perp\), recovery is possible iff **every coordinate of h is nonzero**.

**Proof.** There are \(n(n-1)/2\) unknown off-diagonal weights. A quadratic form on an r-dimensional space has at most \(r(r+1)/2\) coefficients. If \(r\le n-2\), the linear measurement map cannot be injective.

For \(r=n-1\), a symmetric matrix whose restriction to \(h^\perp\) vanishes has exactly the form
\[
\Delta H=ha^T+ah^T
\]
for some a (use a basis with h as its last direction). Its zero diagonal says \(2h_i a_i=0\) for every i. If every h_i is nonzero, a=0. If some h_i=0, choose nonzero a supported on those zero coordinates, obtaining a nonzero invisible zero-diagonal matrix. Small perturbations around positive off-diagonal weights prove actual nonidentifiability. ∎

The assumption \(\mathbf1\in S\) requires \(h^T\mathbf1=0\), compatible with every h_i nonzero for n≥2. A small open neighborhood of \(c\mathbf1\), 0<c<1, supplies physically valid attenuations.

This is a sharp worst-case control-span result. Sparse known supports can require less. It assumes known unit efficiencies; unknown efficiencies return to the broader classification (7), and can require additional calibration access.

## 6. What “unlabeled” does and does not permit

Spatially unlabeled **outputs** pose no problem for the preceding theorems. Controls provide the experimental coordinates.

If actuator addresses are known only up to a fixed permutation relative to the geometric regions, the reconstruction is up to that simultaneous permutation. Attachments to actual cone coordinates cannot be inferred without an address map or additional geometric evidence. If geometry restricts allowable permutations, only those remain.

If only a global attenuation \(g=c\mathbf1\) is available with perfect efficiency,
\[
\mu=2\lambda c,\qquad F=2\lambda c^2.
\]
Every normalized pairing distribution yields the same entire count law. No hidden pattern is identifiable—not even up to a permutation. Labels erased from both control and observation are a much stronger loss than pooled observation alone.

Unknown mixing of control patterns is not merely a label symmetry. A known control matrix U is essential to (7). Uncalibrated arbitrary mixing leaves further ambiguities; no blind recovery from arbitrary unknown mixing is claimed.

## 7. The original blind rectangle, now with an implementable access description

Use the original four strictly exterior cone cells with depth/radius pairs
\((s_1,s_3),(s_1,s_4),(s_2,s_3),(s_2,s_4)\), where
\(0<s_1<s_2<s_3<s_4<1\).

Let
\[
p_{13}=p_{24}=(1+\theta)/4,\qquad
p_{14}=p_{23}=(1-\theta)/4.
\]
Every passive marginal remains 1/4.

With perfect efficiencies, use independently set region attenuations
\[
g=(c+a,c-a,c+b,c-b),
\qquad 0<c<1,\quad |a|,|b|<\min(c,1-c).
\]
The hardware has two independent control patterns; it does not know any pair identity. Its control span, including baseline, has dimension three, with missing direction \(h=(1,1,-1,-1)\). Theorem D applies.

A direct calculation gives
\[
\mu=2\lambda c,\qquad F=2\lambda(c^2+\theta ab).
\tag{8}
\]
Hence
\[
F(a,b)-F(a,-b)=4\lambda\theta ab.
\tag{9}
\]

The mean never changes with theta. Neither control alone exposes theta when the other is zero. Their mixed effect on excess noise does. At c=1/2 and a=b=1/4, all attenuations are between 1/4 and 3/4, and the difference is \(\lambda\theta/4\).

This is a minimal nontrivial access mechanism for this family: **two locally imposed attenuation patterns, no source pairing labels, and one total counter with variance information.** Within this two-pattern design, one first response at a nonzero bias b also suffices:
\(\partial_aF=2\lambda\theta b\).
The order of response needed depends on bias and access, not only on the two-arm geometry.

For this support J is invertible exactly when theta≠0. Thus full control of the pooled-count experiment calibrates all positive efficiencies whenever theta≠0. At theta=0, interior efficiencies have the ambiguity in section 4. Near zero, calibration is ill-conditioned even though the relational odds can still be studied. An identifiable hidden association can itself make calibration possible; more symmetry can remove that capability.

## 8. Sharp limits of the acquisition assumptions

### What is identifiable without any source-pair hypothesis

There is a more general, law-independent acquisition statement. Let Y be any finite random vector of nonnegative integer endpoint counts after fixed detector losses but before controllable attenuation. Its distribution may have arbitrary dependence. Independent thinning with known survival probabilities g gives
\[
\Pr(\text{empty}\mid g)=\mathbb E\prod_i(1-g_i)^{Y_i}=G_Y(\mathbf1-g).
\tag{10}
\]
Thus full patterned no-detection access determines the entire joint count law of Y: it gives its multivariate probability generating function on an open box, and analytic uniqueness on the unit polydisc fixes every coefficient. No Poisson assumption or known matching is used in this statement. Unknown fixed efficiencies remain absorbed into Y.

However, the law of Y does not say which underlying events should be paired. The pure paired-Poisson hypothesis makes the logarithm quadratic and supplies the particular interpretation and calibration equations above. Without that hypothesis, one can reconstruct an acquisition distribution but cannot promote it to a unique latent causal pairing. This separates information available in the apparatus from information supplied by the source model.

### Unrestricted emission correlations: impossibility

The source mechanism cannot be inferred from these data alone. Example: the four-bin theta=0 pair law can be realized either by paired emissions or by bursts producing two independent endpoints from appropriate groups. Those descriptions have the same endpoint-pair law and cannot be distinguished as causal mechanisms. More generally, unrestricted correlated unpaired emissions can be chosen to reproduce exactly the same window-level joint counts before every mask; independent attenuation then preserves equality of all observations.

Thus the recovered object is a joint acquisition statistic under a declared cluster model, not proof of an intrinsic causal pair, goal-directed agent, or interior field.

### Unknown single-event background

Independent singleton emissions of rate beta_i at region i contribute \(\eta_i\beta_i g_i\) to the mean but nothing to F. Therefore K, its support and its gain-invariant contrasts survive such Poisson background. However the observed half-mean becomes
\[
m_{\rm obs}=Kt+\tfrac12D_\eta\beta.
\]
The self-calibration equation \(Kt=m_{\rm obs}\) is then invalid. Background must be measured or modeled for theorem B.

In particular even invertible K does not calibrate efficiencies with an unrestricted unknown singleton background. The feasible condition becomes \(Kt\le m_{\rm obs}\), t≥1, with the residual supplied by beta. This can have many solutions. The source-pair rate need no longer be common across those solutions.

### Count noise and stability

Independent detector read noise or dead time does not automatically cancel in Var−mean. Drift in lambda between windows adds covariance terms. Unequal delays across window boundaries suppress joint counts. These are experimental limitations, not mathematical repairs obtained from the cone.

With estimated (m,K) and invertible K, if
\(\|K^{-1}\|\,\|\Delta K\|<1\), then the standard resolvent identity gives
\[
\|\widehat t-t\|
\le
\frac{\|K^{-1}\|}
{1-\|K^{-1}\|\|\Delta K\|}
\bigl(\|\Delta m\|+\|\Delta K\|\|t\|\bigr).
\]
Thus exact identifiability does not imply stable recovery near singularity. Variance estimates also require repeated observations; no universal optimal sample count is claimed.

## 9. Mathematical significance and known precedents

The old result assumed an effective gain product on hidden contributions. This continuation derives such a product in the **second factorial cumulant of a pooled count**, using only independently specified local thinning. The experimenter need not know, match, or label the hidden pairs.

Its strongest classification is (5)–(6): means and excess noise recover all physical realizations as a compact calibration polytope. The result includes complete identification, exact remaining ambiguity, and gain-invariant relational recovery in one description. The sharp partial-control boundary (theorem D) distinguishes the zero-diagonal geometric class from one allowing unresolved coincident landings.

These are candidate consequences within the Obelisk program. The ingredients are not claimed to be new in general statistics or optical calibration. Relevant primary precedents checked in this continuation:

- D. N. Klyshko, “Use of two-photon light for absolute calibration of photoelectric detectors” (1980): correlated-pair detector calibration. [Original publication record](https://www.mathnet.ru/eng/qe10660).
- “Absolute calibration of single-photon and multiplexed photon-number-resolving detectors”: calibration from source statistics without an external reference detector. [Primary article](https://harvest.aps.org/v2/journals/articles/10.1103/PhysRevA.98.013811/fulltext).
- Lev-Ari, Ephraim and Mark, “Traffic rate network tomography with higher-order cumulants”: increasing inverse-problem rank through cumulant matching. [Primary article](https://onlinelibrary.wiley.com/doi/10.1002/net.22127).
- “Measuring the photon distribution by ON/OFF photodetectors”: reconstruction by variable efficiency and binary detection. This is direct precedent for the no-detection generating-function access, which is not claimed as a new general technique. [Primary preprint](https://arxiv.org/abs/quant-ph/0601175).

No claim is made that this is a first-ever use of paired statistics, detector self-calibration, polarization identities, or cumulant tomography. The specific finite-dimensional identifiability and access classification is derived here, with proofs and exact computational checks, rather than assigned novelty by absence from a quick search.

## 10. Verification scope

The accompanying check_acquisition.py passed 14 exact model checks, including binary-mask reconstruction and full-rank minimal designs, and 168 exact generating-function identities. It verified partial-control ranks for n=2 through 9 and five points of an exact singular calibration fiber. A fixed-seed synthetic experiment used 400,000 windows per mask, independently thinned the hidden halves, and retained pooled counts and their empty/nonempty reductions. Full results are in acquisition-results.json. These are finite checks and synthetic illustrations, not empirical validation. Proofs are by hand. No independent review or formal proof-assistant certification is claimed for this continuation.

