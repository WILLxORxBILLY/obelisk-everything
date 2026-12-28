# The Five-Circle Theorem

**Four midpoint velocities and five rest-plane scans suffice to test the full local Einstein equation under a single recovery postulate.** These counts are sharp for the stated class of measurements. All observers can stay below a fixed speed relative to the laboratory.

The exact result concerns ideal response functions over angles and events. It is conditional on smooth spacetime and an independently motivated relation between matter and geometry. There are two ways to avoid the earlier need for arbitrarily fast observers. A hard threshold needs access to arbitrarily large accumulated signals in general. A responsive binary detector instead uses the exact probability of a yes answer. A finite-sample falsification test is given at the end.

![Five unit spheres with the actual rest-plane projections](Five-circles.svg)

### One physical question

At an event, two observers measure energy density and the spatial volume deficit of a small ball in their respective rest spaces. Subtract the second observer's reading from the first. In units with light speed one, let
\[
 E(u)=T(u,u), \qquad
 D(u)=15\lim_{r\downarrow0}\frac{1-V_u(r)/(4\pi r^3/3)}{r^2}.
\]
The metric has signature \((-+++)\). The ball is the spacetime exponential of a radius-\(r\) ball in \(u^\perp\). Measure its induced three-volume. The central extrinsic curvature of this slice vanishes. Its volume divided by the Euclidean reference is \(1-{}^{(3)}R\,r^2/30+o(r^2)\). Contracting the Gauss equation gives \({}^{(3)}R=R+2\operatorname{Ric}(u,u)\), hence \(D(u)=G(u,u)\) for the Einstein tensor \(G\). This is a geometric identity. See [Jacobson, Appendix A](https://arxiv.org/pdf/1505.04753#page=5) for the small-ball calculation.

Write \(\Delta E,\Delta D\) for the signed differences. Choose a common scale \(\delta>0\) for the detector. In the probability version the geometric detector has a common response \(\rho(\Delta D/\delta)\). The entire physical comparison postulate is
\[
 \Delta E(P)=\Delta E(Q)
 \quad\Longrightarrow\quad
 \rho(\Delta D(P)/\delta)=\rho(\Delta D(Q)/\delta)
\]
for any two allowed trials, including trials at different events. The decoder only receives the energy gap. Equality on every fiber means there exists a single function from that gap to the yes-rate. Its form, linearity, and continuity are unrestricted. The regularity below applies to the instrument \(\rho\), not to that decoder.

Assume a connected smooth Lorentzian spacetime in four dimensions, its Levi-Civita connection, and a symmetric, covariantly conserved stress tensor. For any common detector continuous at zero with \(\rho(t)\ne\rho(-t)\) when \(t\ne0\), the comparison postulate on the five scans is equivalent to
\[
 \boxed{\exists\,\kappa,\Lambda\in\mathbb{R}\quad G+\Lambda g=\kappa T.}
\]
Neither constant is supplied by the proof. Zero and negative couplings require independent physical exclusion. An experiment giving incompatible rates at genuinely equal energy gaps falsifies this postulate under common calibration.

### Geometry of the five scans

In a laboratory tetrad use the future four-velocities
\[
 u_A=(2,1,1,1),\quad u_B=(2,1,-1,-1),\quad
 u_C=(2,-1,1,-1),\quad u_D=(2,-1,-1,1).
\]
The four **three-velocities** are the spatial triples divided by two, forming a regular tetrahedron at speed \(\sqrt3/2\). The four-velocity matrix has determinant of magnitude 32. The Gram matrix has entries \(-1\) on its diagonal and \(-5\) elsewhere.

The label \(ijk\) means that the midpoint observer is \(i\) and the two marked directions in that observer's rest space point toward \(j\) and \(k\). Set
\[
 v_{ij}=(u_j-5u_i)/\sqrt{24},\qquad
 w_{ijk}=(6v_{ik}-5v_{ij})/\sqrt{11}.
\]
The two marked directions have inner product \(5/6\). The orthonormal scan basis is \(v_{ij},w_{ijk}\). Rotate \(n=xv_{ij}+yw_{ijk}\) with \(x^2+y^2=1\). At each setting use the pair
\[
 u_\pm=C u_i\pm S n,\qquad C=5/4,\quad S=3/4.
\]
These are unit future velocities with fixed relative rapidity. Since \(|n^0|\le\sqrt3\), each laboratory Lorentz factor is at most \(5/2+3\sqrt3/4\), so the actual pair speeds are below \(0.965\,c\). The first four velocities are midpoints, not the set of all measured velocities.

Use exactly the circles **ABC, ABD, BAC, CAD, DAB**. For any symmetric form \(X\) write \(X_{ij}=X(u_i,u_j)\), \(L_{ij}=X_{ij}-5X_{ii}\). The measured difference is
\[
 \Delta X=\frac{4CS}{\sqrt{24}}
 \left(xL_{ij}+y\frac{6L_{ik}-5L_{ij}}{\sqrt{11}}\right).
\]
This is the expansion of \(4CS X(u_i,n)\). Thus one circle accesses exactly two linear coefficients. In the Lean statements \(H=4CS\,G/(\delta\sqrt{24})\) and \(T\) is the physical stress expressed in the tetrahedral basis. The energy difference has been divided by the fixed positive factor \(4CS/\sqrt{24}\), which preserves equality. If the normalized gain is \(k\), then \(\kappa=k\delta\sqrt{24}/(4CS)\).

### Why the counts are minimal

Four-dimensional symmetric forms have ten independent components. The metric is invisible to differences of unit-observer readings, leaving nine. Any four fixed circles provide at most eight independent linear coefficients even if every real answer before thresholding is supplied. This leaves a nonmetric ambiguity. In this argument a circle means a fixed midpoint, a fixed relative speed and a fixed two-plane in its rest space. Changing the plane is a new scan.

Fewer than four midpoint velocities span a proper subspace. Choose a nonzero covector \(\ell\) annihilating that span. The nonmetric perturbation \(\ell\otimes\ell\) vanishes on every measured pair difference at those midpoints, even for full spheres. These are pointwise lower bounds for arbitrary symmetric forms. They do not assume a particular matter family.

For sufficiency, take the residual \(X=H-kT\). Vanishing of the ten coefficients across the five circles makes the directed entries \(L_{ij}\) vanish for both orientations of \(AB,AC,AD\) and the single orientations \(BC,CD,DB\). One entry, \(AB\), occurs twice. Each doubled edge forces \(X_{ii}=X_{jj}\). Thus every diagonal entry is a common number \(c\), and every other entry is \(5c\). This is \(-cg\). See [`tetrahedron`](Five.lean#L126). After undoing the normalizations, the contracted Bianchi identity and stress conservation make the remaining metric coefficient constant on connected spacetime. Conversely the field equation cancels the metric term from each gap and gives a common decoder.

## The Local Sensitivity Theorem

**The detector curve may be unknown.** It suffices that it be common, continuous at zero, and able to distinguish every nonzero signal from its opposite. Neither strict monotonicity nor a nonzero derivative is required.

On one circle the premise is \(f(p\cdot z)=\rho(a\cdot z)\) for unit \(z\) in the plane. Here \(p,a\) are the two coefficient vectors of energy and geometry. Take opposite settings perpendicular to \(p\). Both inputs vanish. The opposite values of \(a\cdot z\) must give the same response, hence both are zero. Thus \(a=k_jp\) for each circle \(j\). If \(p=0\), the same argument gives \(a=0\).

For any two nonzero input circles, their input intervals overlap on a neighborhood of zero. If their gains are \(k,l\), then \(\rho(kt)=\rho(lt)\) on this neighborhood. If \(|l|<|k|\), iterate \(t\mapsto(l/k)t\). Continuity at zero gives \(\rho(kt)=\rho(0)\) throughout that neighborhood, contradicting the distinction of opposites. Equal magnitudes with opposite signs fail for the same reason. All gains agree across all events. This proves the premise used in the five-circle inversion. If no input circle is nonzero, every output coefficient is zero and gain zero suffices.

[Lean proof](Sensitivity.lean) · The theorem `localSensitivity` uses an arbitrary real response. A physical yes-rate has the additional range constraint \([0,1]\). A discontinuous sign detector illustrates why continuity matters. It hides arbitrary positive gains that vary between circles.

## The Bounded Detector Theorem

Draw an independent threshold uniformly on \([-1,1]\) for the normalized signal \(t=\Delta D/\delta\). Output one if the signal is at least the threshold. The yes-rate is
\[
 \rho(t)=\min(1,\max(0,(1+t)/2)).
\]
It meets the sensitivity conditions even though it saturates. Strong signals remain identifiable through their near-zero angular projections. The threshold range is bounded, the observer speeds are bounded, and a single trial yields one bit. Exact probabilities still require an ideal statistical limit.

An independent derivation uses \(1+n\le2n\rho(t)\iff nt\ge1\) for every positive integer \(n\). The rate therefore supplies every threshold decision in the next theorem. [Lean proof](Dither.lean) checks the clipped formula and this second route to the result.

## The Accumulation Theorem

A deterministic threshold is also sufficient if the instrument can accumulate ideal signed means **before** thresholding. For each integer \(n\ge1\) ask for the bit \([n\Delta D/\delta\ge1]\). For each given \(n\), equal energy gaps must give equal bits across circles and events. The decoder may change with \(n\). Supplying \(n\Delta E\) or \(\Delta E\) gives the same equality test at fixed \(n\).

On a circle with at least one yes, the arc determines its normal including magnitude. Reflection about the input axis fixes all input gaps and therefore the arc. The two coefficient vectors are parallel. On any two active circles the same decoder must switch at the same signed energy threshold. This forces one common gain. An inactive circle cannot include that switch input. Hence its bits agree with the common-gain prediction too. The normal of an inactive circle has norm less than one. Two agreeing circles therefore differ by at most two in each normalized coefficient.

An active circle remains active at every larger integer and fixes the same gain by its nonzero coefficients. The error bound becomes \(2/n\) on the original coefficients and tends to zero. If nothing ever activates, all geometry coefficients vanish. A fixed bounded set of counts, in contrast, can hide a uniformly small response. Adding bits after a threshold would not implement the protocol. [Lean proof](Five.lean#L33) · [Arc proof](Threshold.lean) · [Decoder proof](Decoder.lean)

## The Reciprocal Tree Theorem

For any subset of the twelve directed measurements let \(m\) count the undirected edges present, and \(b\) count the connected components of the graph of *doubled* edges including isolated vertices. The exact linear rank is
\[
 \operatorname{rank}=m+4-b.
\]
Each covered edge sets one distinct off-diagonal entry in the kernel. Its reverse equates two diagonal entries. The free quantities are precisely one diagonal per component and one off-diagonal per absent edge. The rank formula follows.

Rank nine requires all six edges and a connected doubled graph. A minimal set uses nine directions, with three reciprocal edges forming a spanning tree. There are four stars and twelve labeled paths. Orient the three remaining edges freely. This gives \(16\cdot 2^3=128\) minimal sets. [Exact enumeration](verify.py) checks every one of the 4,096 directed subsets, and all 792 selections of five among the twelve planes. Of these, 168 have rank nine. Removing one scan from the displayed design drops its rank to eight or seven. [Exact witnesses](verify.log) use coordinate order \(AA,BB,CC,DD,AB,AC,AD,BC,BD,CD\).

## The Discordance Theorem

**A finite falsification test for a specified alternative.** On one scan compare settings \(P=(3/5,4/5)\) and \(Q=(3/5,-4/5)\). Let the normalized energy gap be \(x/4\), and let the proposed geometric signal be \(x/4+y/8\). The energy gap is \(3/20\) for both. The two geometric signals are \(1/4\) and \(1/20\). At accumulation five their hard bits differ. A single uniform-threshold trial has yes probabilities \(5/8\) and \(21/40\) respectively. Removing the transverse term restores equality. These are constructed data for a local circle.

Take independent, identically distributed pairs with independent draws within a pair. Discard agreements. For any equal yes-rates strictly between zero and one, the direction of each disagreement is a fair bit. Under the specified alternative a pair disagrees with probability \(79/160\), and the conditional probability that only P says yes is \(95/158\).

Choose a fixed count of disagreements before sampling. For each possible count use the largest symmetric nonrandomized two-sided binomial rejection region with size at most 5%. The first count with at least 95% power here is **316 disagreements**. Reject equality if the number of P-only answers is at most 140 or at least 176. Exact integer arithmetic gives size 0.0487922638 and power 0.9515338215, rounded. The expected number of pairs under this alternative is 640. It is a random stopping time and has no deterministic upper bound. If the common yes-rate is zero or one, disagreements never occur and this test is inconclusive. The comparison presupposes equal energy gaps, independent draws, stable calibration, and a single preselected test. Finite radius and energy uncertainty could invalidate those premises.

[Exact calculation](discordance.py) · [Results](discordance.log). This is a power calculation for the specified test, not an observation of gravity or a minimum over all statistical designs.

## Scope and replay

The theorem conditional on the recovery postulate is a characterization of the field equation. The postulate remains independent physical input. The detector acts on geometry, not directly on the internal charge algebra. A model with arbitrary independent geometry and matter can violate the postulate. The comparisons cannot recover free Weyl curvature, the mass of a vacuum exterior, or an absolute cosmological constant. Initial or boundary data are still needed. The two new detector constructions replace the earlier unbounded-boost assumption with exact angular and response information. No claim of historical priority is made.

Lean verifies the detector arguments, the explicit tensor inversion and their composition. The small-ball geometry, conservation step and general lower bounds are written arguments. SymPy checks the tetrad, the orthonormal planes and the finite rank classification. The statistical calculation uses Python integer arithmetic. [Lean log](check.log) records the five-module replay with warnings as errors. `Threshold.lean` and `Decoder.lean` are unchanged from the preceding study.

Use a built Obelisk v6 checkout at `b52ee00427ee9f7ac1e694f1b616ac3aac4450c8` with Lean 4.36.0 and Python with SymPy 1.14.0. The external checkout supplies `Obelisk.Recovery` and Mathlib.

```sh
shasum -a 256 -c SHA256SUMS
./check.sh /path/to/obelisk-v6
python3 -B verify.py
python3 -B discordance.py
python3 -B plate.py
```
