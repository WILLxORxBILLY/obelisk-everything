# Gravity from a comparison of differences

**Conditional reconstruction of Einstein's field equation in four dimensions**

> Equal differences in measured energy density must give the same yes-or-no answer about a difference in spatial volume deficit.

This single recovery condition is equivalent to the Einstein equation with some constant coupling and cosmological constant, under the assumptions below. There is no given function relating energy to geometry. Even a discontinuous decoder is allowed. A nonzero gravitational response and the attractive sign require evidence. The condition itself is a physical postulate open to falsification.

[One-page summary](output/pdf/Gravity-identity.pdf) · [Lean theorem](Decoder.lean#L206) · [Profile theorem](Threshold.lean#L265) · [Lean replay](check.log) · [Independent metric checks](verify.py)

## The observable

Use signature \((-+++)\) and units with light speed one. Work on a connected smooth four-dimensional Lorentzian spacetime with its Levi-Civita connection, time orientation and a symmetric, covariantly conserved stress tensor \(T\). Comparisons use a common calibration of length and of energy density.

For an observer with unit future velocity \(u\), form the small spatial ball by exponentiating the radius-\(r\) ball in \(u^\perp\) at that event. Measure its induced three-volume \(V_u(r)\). Define
\[
 E(u)=T(u,u),\qquad
 D(u)=15\lim_{r\downarrow0}\frac{1-V_u(r)/(4\pi r^3/3)}{r^2}.
\]
This specifies the geometry experiment without using a field equation. The observer's spatial exponential slice has vanishing second fundamental form at its center. In spatial normal coordinates the volume density is \(1-{}^{(3)}R_{ij}x^ix^j/6+O(|x|^3)\). Averaging \(x^ix^j\) over the three-ball gives \(r^2\delta^{ij}/5\). Thus \(D={}^{(3)}R/2\). The contracted Gauss equation gives \({}^{(3)}R=R+2\operatorname{Ric}(u,u)\). In particular
\[
 D(u)=G(u,u), \qquad G=\operatorname{Ric}-\tfrac12 Rg.
\]
This kinematic calculation is standard. See [Jacobson, Appendix A](https://arxiv.org/pdf/1505.04753#page=5). No entropy balance or field equation enters it. Even the choice of scalar has little freedom if the instrument reads a differentiable, rotation-invariant function only of intrinsic spatial curvature, homogeneous of degree one and differentiable at zero. Scaling down to zero equates it to its differential there. In three dimensions the spatial Ricci tensor determines curvature, and the only rotation-invariant linear functional on a symmetric three-matrix is a multiple of trace, by rotations and permutations of principal axes. This last observation has those additional hypotheses.

## One bit per setting

A trial \(P\) is an ordered pair \(u_+,u_-\) at one event. The two observers have one fixed, nonzero relative rapidity, shared by all trials. Their common motion can vary without bound. For \(F=E,D\) put \(\Delta F(P)=F(u_+)-F(u_-)\). Choose a fixed \(\delta>0\) in units of curvature. The only geometry answer retained is
\[
 B(P)=[\Delta D(P)\ge\delta].
\]

**Theorem.** For the family of trials below, allowing comparisons between events,
\[
\boxed{
 \forall P,Q,\quad \Delta E(P)=\Delta E(Q)\ \Longrightarrow\ B(P)=B(Q)
 \quad\Longleftrightarrow\quad
 \exists\,\kappa,\Lambda\in\mathbb R,\quad G+\Lambda g=\kappa T .
}
\]
The universal quantifier on the left applies to the whole implication. The same result holds with all ordered pairs of the given relative rapidity. This includes anisotropic stress, general smooth metrics and vacuum. No spacetime symmetry is required.

One geometric yes at a positive energy difference implies \(\kappa>0\). In a nontrivial example the positive onset \(q\) of the yes answer then determines \(\kappa=\delta/q\). Taking \(\kappa=8\pi G_N\) is the usual Newtonian normalization. No numerical value is predicted. If every geometric bit is zero then \(G\) is a multiple of the metric and the theorem allows \(\kappa=0\). If \(T\) itself is a multiple of the metric the coupling is unidentifiable.

**Why this is a restriction.** Knowing whether two energy differences are equal usually does not determine whether two geometric outcomes agree. The condition forbids a second independent influence on this bit at fixed gap. Instrument settings, spacetime position and preparation labels are withheld from the decoder. Giving the decoder the event as a separate input would permit a different gain at each event at the algebraic step. Restricting comparisons to a finite or bounded set of trials also changes the result.

## Proof

### 1. A three-plane experiment

Fix any orthonormal tetrad at each event. Use the ordered spatial axes \((i,j)=(1,2),(2,3),(3,1)\), and allow either sign on axis \(i\). Write \(k=e_0\pm e_i,\ l=e_0\mp e_i\). For \(s\ge1\) put
\[
 u=(s k+s^{-1}l)/2,\qquad w=(s k-s^{-1}l)/2,\qquad n=xw+ye_j,\qquad x^2+y^2=1.
\]
Choose positive \(C,S\) with \(C^2-S^2=1\), for example \(5/4,3/4\). Set \(u_\pm=Cu\pm Sn\). They are future unit vectors and \(-g(u_+,u_-)=C^2+S^2\) is fixed. Only the midpoint boost \(s\), signs and circle setting vary. The following formula holds for any symmetric bilinear form \(A\).
\[
 \frac{\Delta A}{CS}=a x+b y,\quad
 a=s^2 A(k,k)-s^{-2}A(l,l),\quad
 b=2s A(k,e_j)+2s^{-1} A(l,e_j).
\]
Here \(\Delta A=A(u_+,u_+)-A(u_-,u_-)\). This follows by expanding \(4CS A(u,n)\). See `physical` and `unit` in [Threshold.lean](Threshold.lean).

Use normalized forms \(H=(CS/\delta)G\) and \(T\) unchanged. Then the scan of \(H\) is \(\Delta D/\delta\), and that of \(T\) is \(\Delta E/(CS)\). Equality of physical energy gaps is exactly equality of these normalized inputs.

### 2. Any common decoder becomes a threshold

The left side of the theorem, by the [Obelisk recovery criterion](references/Recovery.lean), gives an arbitrary Boolean decoder \(F\) on attained gaps. Extend it arbitrarily elsewhere. On each circle there are vectors \(p,a\in\mathbb R^2\) such that
\[
 F(p\cdot z)=[a\cdot z\ge1]\quad (\|z\|=1).
\]
A circle is active when it has at least one yes. An active answer set determines \(a\) exactly. For \(\|a\|>1\) its two boundary points determine their line, whose normal with offset one is unique. A singleton fixes a unit normal. Lean proves the same result by averaging the two ends of the threshold chord, including the tangent case.

On an active circle \(p\ne0\), since opposite settings cannot both answer yes. Reflection about \(p\) keeps the input fixed and therefore preserves the cap. Its unique normal is fixed, so \(a=h p\) for some nonzero real \(h\). Thus the decoder on this input interval is \([h t\ge1]\). Its interval includes \([-1/|h|,1/|h|]\). Two active circles must agree on the smaller such interval. At the signed threshold of the larger-magnitude gain, equality of the answers forces the other gain to be identical. This holds even for tangent circles.

An inactive circle cannot have an input with \(h t\ge1\). Its input interval is symmetric and connected, and would contain \(1/h\), already assigned yes. If no circle anywhere is active take \(h=0\). Hence on **every** circle the bit of \(H\) is the bit of \(hT\). No monotonicity, continuity, additivity or linear decoder was assumed. See [Decoder.lean](Decoder.lean), especially `parallel`, `findGain`, `uniqueGain` and `induced`.

### 3. Bounded differences eliminate all but the metric

Circles with identical bits either have identical active normals or have both norms below one. Thus each component of their difference has magnitude at most two. Apply this to \(A=H-hT\). Letting \(s\) grow first forces \(A(k,k)=0\) and \(A(k,e_j)=0\). Reversing the axis gives \(A(l,l)=A(l,e_j)=0\). The Lean proof uses an explicit sufficiently large finite boost for any proposed discrepancy.

For each axis this gives \(A_{0i}=0,\ A_{ii}=-A_{00}\) and \(A_{ij}=0\). The three planes exhaust the nine independent constraints. Consequently \(H=hT+c(p)g\) at every event \(p\). Conversely adding any metric multiple leaves all gaps unchanged. This proves the algebraic equivalence [`GravityIdentity.field`](Decoder.lean#L206) for arbitrary families of symmetric forms. Three fixed spatial planes are necessary within this choice of experiments. With two planes the cross term between their two normal covectors vanishes on both planes and can be hidden. In the specified cyclic family, removing the \(ij\) plane hides \(A_{ij}\).

### 4. One constant remains

Undo normalization to obtain \(G=\kappa T+\lambda(p)g\), with the single number \(\kappa=h\delta/(CS)\). The contracted Bianchi identity, metric compatibility and \(\nabla^\mu T_{\mu\nu}=0\) give \(\partial_\nu\lambda=0\). Thus \(\lambda=-\Lambda\) on the connected spacetime. See [Tong on the Bianchi identity and the Einstein equations](https://www.damtp.cam.ac.uk/user/tong/gr/grhtml/S4.html). The converse follows immediately because both observers have norm squared \(-1\), so \(\Delta D=\kappa\Delta E\).

The geometric and differential arguments are written proofs. Lean checks the full algebraic decoder theorem, its exact boost expansion, and the profile and bound results below.

## Pure otherness after calibration

Suppose both instruments now have positive calibrated thresholds \(q,\delta\). On each circle compare each answer to its own answer at \((1,0)\). Keep **only whether they differ**. Equal patterns for the two instruments imply equal bits or global complementation on that circle. Complementation is impossible. The first instrument has two antipodal no answers perpendicular to its coefficient vector. The second instrument cannot have two antipodal yes answers. Thus even with no common answer names, agreement of these comparison patterns is equivalent to the field equation with \(\kappa=\delta/q\), given the geometric hypotheses above. See [`names` and `compact`](Threshold.lean#L224).

The ordering of the observers still matters. If one keeps only disagreements between a setting and its antipode, the signal is \([|\Delta D|\ge\delta]\), invariant under reversing the response. A bare bit has two names. This construction removes their names without erasing which experiment is which.

## A sharp cost of restricting boosts

Fix a common maximum boost factor \(s=L>1\) and compare normalized threshold patterns as in the preceding section. Let \(A=CS(G/\delta-T/q)\). Even if every circle agrees through \(L\), exact recovery can fail. For each cyclic pair
\[
 |A_{00}+A_{ii}|\le\frac{2}{L^2-L^{-2}},\quad
 |A_{0i}|\le\frac{1}{L^2-L^{-2}},\quad
 |A_{ij}|\le\frac{1}{L-L^{-1}}.
\]
Indeed the two radial discrepancies at \(L\) give \(|L^2P-L^{-2}M|,|L^2M-L^{-2}P|\le2\) for \(P=A(k,k),M=A(l,l)\). Inverting gives \(|P|,|M|\le2/(L^2-L^{-2})\). The side terms use the same inversion with the sign of the second variable reversed. See [`finiteRange`](Threshold.lean#L272).

The first and third bounds are individually sharp as suprema for general forms. Choose the two normalized forms opposite with only \(xx\) entries of magnitude \((1-\epsilon)/(L^2-L^{-2})\), or only symmetric \(xy\) entries of magnitude \((1-\epsilon)/(2(L-L^{-1}))\). Every bit stays zero. Here \(0<\epsilon<1\). The bounds concern continuous angular scans at finite boost, not sampling noise. The one-bit statement is about each answer. It is not a claim that a finite number of bits encodes a real tensor exactly.

## Recovering a gravitational field and its missing data

In a static spherical patch with \(f>0\), use areal radius \(r\) and two free functions,
\[
 ds^2=-e^{2a(r)} f(r)dt^2+dr^2/f(r)+r^2d\Omega^2 .
\]
Add the separately specified stress of a radial electric field in units where the mixed tensor is \(Q^2\,\mathrm{diag}(-1,-1,1,1)/(2r^4)\). Direct differentiation gives
\[
 G^t{}_t=\frac{rf'+f-1}{r^2},\qquad
 G^r{}_r-G^t{}_t=\frac{2fa'}r .
\]
The comparison theorem forces \(a'=0\). Rescale time. Integrating \((rf)'=1-\Lambda r^2-\kappa Q^2/(2r^2)\) gives
\[
 \boxed{f=1-\frac{2\mu}{r}+\frac{\kappa Q^2}{2r^2}-\frac{\Lambda r^2}{3}.}
\]
[The symbolic check](verify.py) differentiates the two-function metric before inserting this answer, verifies every mixed component, and checks the angular sectional curvature. This is the [standard charged spherical solution](https://arxiv.org/pdf/1112.3629#page=9) with the indicated normalization. Reversing charge preserves the geometry. Removing it generally changes the geometry. The stress law and spherical symmetry were supplied separately.

For \(Q=\Lambda=0\) even an unbounded collection of bits cannot tell \(\mu=0\) from \(\mu>0\) in the vacuum exterior. Both have \(G=0\). Yet the angular sectional curvature is \(2\mu/r^3\). At a known areal radius this single extra reading fixes \(\mu\) in this family. In the weak static limit \(g_{tt}=-(1+2\Phi)\) gives \(\Phi=-\mu/r\) and radial acceleration \(-\mu/r^2\) to leading order. This displays what local source information leaves to the boundary. More general vacuum geometries have independent tidal radiation data.

## Why charge alone cannot supply the law

Take the same intrinsic qubit experiment in every local frame, with the same two reference states, gates, and outcomes. Independently choose flat spacetime or the product of time and a round three-sphere of radius \(2/b\). Both can carry the same conserved test dust \(\rho\,dt^2\), \(\rho>0\), with the same local energy profiles. The latter geometry has the local curvature of the [timelike bracket model](references/Bracket.md). In a comoving orthonormal frame its mixed Einstein tensor is \(b^2\,\mathrm{diag}(-3,-1,-1,-1)/4\). The dust relation works there for \(\kappa\rho=b^2/2,\ \Lambda=b^2/4\). Flat space has zero geometric response for the same test matter, so it fails that positive calibration. Combining the two experiments with one decoder also violates sufficiency. The control imposes no gravitational field equation beforehand.

The comparison postulate therefore adds substantive physics. Matching bare internal charge records cannot decide it. A counterexample to the postulate consists of two trials with equal energy gaps and different geometric bits. To see an explicit algebraic collision, take energy and geometry coefficient pairs \(((2,0),(1,0))\) and \(((4,0),(8,0))\). At \(x=1/2\) and \(x=1/4\) the normalized energy gaps both equal one but the geometric bits are zero and one. The exact criterion concerns ideal values. A laboratory test needs calibrated error intervals and controls on finite radius and observer speed.

## Replay and provenance

Run in this directory with a built v6 checkout at `b52ee00427ee9f7ac1e694f1b616ac3aac4450c8`, Lean 4.36.0 and SymPy 1.14. The checkout provides Mathlib and `Obelisk.Recovery`. The Lean script compiles into a fresh temporary directory. The three reference texts are snapshots of prior work. Their internal links use their original locations. The optional PDF build uses ReportLab 4 and macOS Georgia and Arial fonts.

```sh
shasum -a 256 -c SHA256SUMS
./check.sh /absolute/path/to/obelisk-v6
python3 -B verify.py
```

[Lean output](check.log) · [Symbolic output](verify.log) · [Original calibration context](references/OneCharge.md). The 36 analog checks in the script verify the expansion and rank independently. They do not prove the continuum bit theorem. The theorem does not prove the existence of smooth spacetime, covariant stress conservation, the comparison postulate, a value of either constant, or a unique solution without initial or boundary conditions. No experimental confirmation or priority claim is made.
