# 06 · What the boundary keeps

[Interactive atlas](atlas/Boundary.html) · [Reproduction](Replay.md) · [Verifier log](verification.log) · [Previous synthesis](../descent/README.md) · [Starting commit](https://github.com/WILLxORxBILLY/obelisk-everything/commit/65e2b04c3937ac10de4fda04eb1291b3686505fe)

**The crossing is proved for the entire balanced band.** At $\kappa=7/172$ allow arbitrary dependence between orientation, squared radius $2\le a\le5/2$, trace and weight. Only W or D attains the minimum $47/2752$ of $S+\kappa T$, up to common unitary conjugacy. There is a quantitative penalty for mixing their radii. Split spectra obey two new global lower bounds. Neither yet decides the unrestricted sign. **No strictly cheaper admissible law was found.**

**A present configuration can carry an orientation sign.** Exactly which plane configurations do so has a complete criterion. Six factors always suffice, and some configurations need six. For the native coordinate ports one can decide the availability of such a sign with unsigned operations. The actual sign requires a signed input and a corresponding test.

## 1. Why the proof needs a shared context

Use [the original admissibility and cost](../residual/README.md). Write $L=64(S+\kappa T)/(1+4\kappa)$ so the crossing price is $47/50$. Trace-one balanced matrices have form $(I+\sqrt a\,H(X))/4$ for a unit oriented simple bivector X. The two product angles use $m\pm d$ where m is the bivector cosine and d the wedge norm.

[Report 33](radial/README.md) makes the three-draw constraint work when the radius chosen at a plane depends on that plane. Each neighbor of a root receives a weight that is a ratio of functions of their marks. A cubic root weight makes it possible to exchange the roles of two draws in the resulting sum. This first gives the full band for any two Clifford stars, or under a more general five-dimensional Gram condition.

[Report 36](lift/README.md) removes the orientation restriction. Use a single unit spinor $\psi$ for the complete configuration and turn each plane into the real unit vector $H(X)\psi$. The three-point inequality now applies in eight real dimensions. For every pair the resulting cosine has mean m and variance $d^2/5$. The [positive harmonic kernels](../support/codes/README.md#3-harmonic-lift-in-every-degree) use a different average with variance $d^2/3$. The proof accounts for both the mismatch and the variance of each row, using the actual clipped pair cost and a [projection eliminating the alternating four-form component](lift/Bootstrap.md). An independent integer reader verified all 5,203 closed cells. This spinor is an integration variable. No execution, new rule or physical choice of a common observer is needed.

![Balanced band and two angular averages](atlas/31-spinor.png)

**Why the interval cannot just be enlarged by adding harmonics.** On a single star, any continuous positive semidefinite correction to the specified rooted affine comparison would have to support both contacts from both sides. [Report 36b](lift/Barrier.md) reduces the remaining freedom to harmonic degree seven at D. [Report 36c](lift/Seventh.md) defeats even that term with two mixed-angle tests. This is an impossibility theorem for the stated proof form. It gives no cheaper measure. The unexpanded rooted constraint still contains additional information.

## 2. What a cheaper law would need

For arbitrary mean-one trace, keep positive traces, weight by squared trace and renormalize. Use trace-four shapes with ordered positive and negative groups $1+R\pm p,1-R\pm q$, padded with zeros. Every expectation in this section uses this probability law. All the conclusions permit continuous measures.

* **Leaving the balanced band costs a definite amount of spectral displacement if the projected radii mix.** In [Report 37](margin/README.md) put $r=\operatorname{clamp}(R,\sqrt2,\sqrt{5/2})$, $A=\mathbb E r^2$ and $h=\min(1/16,|R-r|+\max(p,q))$. Then
$$
 L\ge47/50+(A-2)(5-2A)/2500-384\,\mathbb E h .
$$
The positive term follows by changing the target inside the proof and verifying 5,239 boxes. For the split transfer a Hermitian combination of a balanced product and its inverse controls the paired root sums through eigenvalue collisions. For example, at $A=9/4$ an improving law needs $\mathbb E h>1/7680000$. This test allows rare arbitrarily large outliers.
* **An entire frame can be removed even in the presence of arbitrary splits.** [Report 34](probe/README.md) proves for every normalized probe Y against either complete frame F that the average cost is at least $47/50+\min_{X\in F}\operatorname{tr}((Y-X)^2)/800$. The proof shares ten splitting coordinates across all frame points. This establishes strict weak local stability for D and excludes any complete W or D from a cheaper stationary support. [Report 34B](probe/plus/README.md) gives the sharp W insertion slope, with equality also at 32 nonminimizing outer probes. It excludes arbitrary mixtures of the small-cap class and populations at the W and D radii containing respectively fractions $94/115$ and $47/51$ of complete uniform frames, allowing arbitrary orientations of the remaining points at those radii.
* **Interleaving cannot dominate the residual arbitrarily.** [Report 35](coupling/README.md) allocates a single pair excess simultaneously to the symmetric square and cube. Put $G=\mathbb E\sqrt{\det X}$ and $j=\min(1,(p+q)^2/4)$. The all-law bound is
$$
 L>19/50+(G-2)^2/40+(2/3)\mathbb E j+\mathbb E[j(1-j)]/8 .
$$
Interleaving is exactly $j=1$. Hence its mass must be below $21/25$ in every contender and every residual after removing complete frames. More than $41/400$ of the mass has a relative ordered cap gap above $1/100$. Combined with the [index and cap bounds](../joint/cutoff/README.md) this gives order-$4/3$ Rényi entropy below 56 bits for the shape probabilities of a positive definite witness. The [cross term](coupling/README.md#7-stronger-cross-terms) is substantially stronger after large removals. For example, with 90% complete W the remaining 10% must have interleaved fraction below $84/667$, regardless of the residual determinant mean.

![Projected mean and split exclusion](atlas/37-split-gap.png)

A strict failure must still have a finite positive definite witness with at least eleven positive directions by [Reports 19](../support/rank/README.md) and [23](../joint/rank/README.md). The new bounds apply simultaneously to that same law. The unresolved cases include balanced correlated radii leaving the band and split supports outside both tests, without enough complete populations to remove. None of the finite ledgers claims coverage of that residual problem.

## 3. Which signed information belongs to the present?

[Report 32](ports/README.md) starts from a finite ordered tuple of oriented two-planes. Connect planes that are nonperpendicular as subspaces. The orthogonal configuration has two distinct unitary lifts exactly when it spans six dimensions and every connected component spans even dimension. An improper stabilizer otherwise erases the distinction. When two lifts exist a signed polynomial of degree at most six separates them. The bound is sharp even for four mutually orthogonal **bivectors**. Their underlying two-planes need not be perpendicular. In a full star the first degree is five, recovering the [two observer families](../descent/observer/README.md) that covariance and even all mutual cosines cannot distinguish.

For the coordinate graph with m edges and c components on all six vertices, an all-odd edge subset exists exactly when all components have even order. The shortest witnesses have degree three, four or five. At fixed labels, admitting all trace words, the number of additional independent sign bits is
$$
 m-6+c+\mathbf1_{\{\text{all component orders even}\}} .
$$
Cycle bits and the possible orientation bit have different meanings. The quarter-turn example uses a cycle bit on three coordinates. The four distinct signed futures give the [December 21 predictor](../../beal/predictive/README.md) under the specified signed conjugation and readout. The native involution alone has two phases. There is no proper signed lift preserving all the unsigned permutation relations.

![Orientation and quarter turn](atlas/27-lift.png)

A proposed current record is sufficient precisely when equal records give equal present answers, legal input menus and next records for each admitted input. For a supplied stochastic update require equality of the joint answer and next-record law. The unitary configuration passes this test for equivariant updates and invariant answers. An erased sign cannot be recovered by iterating the quotient. This distinguishes the data needed for a sovereign Markov boundary from a claim that the boundary must act.

| Quantity | What implements it |
|---|---|
| Profile, incidence, unsigned transport, zero sum and all-odd eligibility | Native F18 operations and the finite tests in [Ports.obl](ports/Ports.obl) |
| Cycle signs, signed determinant, phase of a lifted word | Signed current slots and a declared Clifford product or equivalent oriented test |
| Continuous pair cosines, wedge, absolute product spectrum and contacts | The supplied matrix embedding, spectra and spectral readout |
| Action and budget | The supplied cost and two independent draws from one probability measure |
| Time, actor requests, changed states, recorded answers | A declared script and its observation protocol. Shape occupation alone fixes none of these clocks. |

## 4. Beal with five labeled spokes

The [two-pair exact law](../../beal/Experiment.md) fixes two selector moments. Start one port at each of five distinct spokes and ask whether their transported product can carry an orientation sign. Alongside the earlier [two-axis collision](../descent/mark/README.md), both tests separate the three specified sharing protocols, even when they choose different exact count laws.

| Shared quantity | Two-axis collision | All-odd five-spoke event, rounded |
|---|---|---|
| None | $(17/245,67/845]$ | $(.03053592,.03229714]$ |
| Count only | $(13/160,5879/71680]$ | $[.05909972,.08802183)$ |
| Transported frame | $1/5$ | $1$ |

The [exact endpoints](ports/support.csv) and [dual proof](ports/README.md#why-the-shared-minimum-is-attained-at-43) show that the shared-count minimum is attained uniquely on counts $\{0,2,43\}$. The limiting candidate with 43 replaced by infinity loses by between $8.8$ and $9.0$ times $10^{-22}$. This optimizes a new joint test over almost surely finite counts, with **no count cap**. It does not change the [original capped result](../../beal/Budget.md) or imply that 43 requests change 43 states. The frame test is an unsigned question about available signs. It does not measure their values.

![Five-spoke selector](atlas/29-spokes.png)

## 5. Preserved results

[The repaired global proof](../residual/README.md) still gives $S+T/8\ge17/640$ with unique W at the original budget $T\le9/80$. The [lower-budget frontier](../range/README.md) and [corrected harmonics](../support/triples/README.md) are unchanged. W has $(S,T)=(1/80,9/80)$ and D has $(5/512,23/128)$, so D is infeasible at that budget. For unrestricted laws the known W multiplier interval contains $[1/8-2^{-39},1/8+2^{-39}]$ and is contained in $[7/172,1/6]$. For the new balanced band W is optimal throughout $[7/172,1/6]$. The earlier [Beal attainment proof](../../beal/Proof.md) is independent of this supplied objective.

The arguments combine mathematical proofs, computer-assisted inequalities, finite native judgments and selected Lean proofs. See [the verification map](Replay.md) for exactly which claims were checked in which way.
