# One signed comparison certifies the exceptional echo

The main simplification is that **one does not have to certify a whole root channel to certify the use made of it**. The intervening operation can be a pair turn. Calibration can use individual pair measurements. The conclusion is conditional on the intervention and return contract below.

## The two common identities

Use the E,U row tables, eta convention, charge mark and orientations from [22](../22/Controller.md). In *both* charts
$$
J_5J_{64}=J_{69},\quad J_{69}J_{128}=J_{197},\quad
J_{128}J_{69}=-J_{197}.
$$
The addresses 5,64,69 have endpoint pairs 02,05,25. The two six-sets for 128 and 197 avoiding 9 are respectively 012378 and 013578. Their difference is exactly 25. All five commute with h. For $R_a=(I+J_a)/\sqrt2$ put $P=R_{69}$, $H=R_{128}$ and $D=R_{197}$. Conjugating a hot target by the turn produces the ordered product. Hence
$$
\boxed{P H P^\dagger=D=H^\dagger P H.}
$$
The left route uses **one** joint pulse, the minimum when calibrated H and pair rotations are the only coherent generators. The right route uses a forward and a reverse passage through the same source. Even the sign matters. $H P H^\dagger=D^\dagger$ has identical unsigned action. This is checked on the actual two tables in [compile23.py](compile23.py) and [Bridge.lean](Bridge.lean).

P is synthesized by $R_5 R_{64} R_5^\dagger$. In the 22 strip the 25 path has four links 21,10,04,45. Move one endpoint along the first three by three pair quarter turns, use the last edge and undo. With calibrated signed exchanges this uses seven nearest-link turns. Orient the middle edge from the product sign. The right route therefore costs two source calls and seven link turns, besides preparation, verification and addressing. On the original coherent roots, $J_4J_1=-J_5$ so $R_5=R_4^\dagger R_1 R_4$. Thus the right route is a nine-call signed root sequence if inverses are available. This alternative passes through h-changing roots. A negative quarter can be seven positive repeats in the exact representation, since $R^4=-I$. Repetition does **not** invert arbitrary physical phase drift. The first six roots include nonpair interactions. Root 128 itself has the same six-unit threshold as 197 when 9 is untouched. Assuming all original coherent pulses already pays for the capability.

**Phase price.** An unknown branch-dependent scalar on H enters the left implementation once. In the right implementation it cancels, even for a chart-correlated memory, whenever the same full inverse acts and the source carries the required observable as proved next. With an unknown relative scalar on one chart and a fixed straight-line sequence of forward and true inverse uses on that chart, exact phase independence for all scalar values forces zero net signed call count (a Laurent monomial in that scalar). Zero calls fail by [Threshold](Threshold.md). Two calls are sharp in this query model. This does not price a global scalar when no coherent reference exists. Nor does it rule out another architecture with dummy routed calls or a supplied phase reference.

## A one-question return theorem

Let W be the actual forward isometry on the legal input, including arbitrary memory initially in its declared state, and V the subsequent physical return isometry on that workspace. Let L embed the desired unchanged input with its promised returned resources. Include coherent chart registers in the input when they matter. Assume P is a calibrated physical pair turn acting on the workspace, and define the Hermitian involutions $A=-iJ_{69}$ there and $B=-iJ_{197}$ on input. Use the corresponding direct sums over charts. Require coherent linear maps for both choices of midpoint (idle or P), with the **same W and V**, independent of the test choice except through their actual input states. There is no assumption that W is H.

If $VW=L$, then
$$
VPW=LD\quad\Longleftrightarrow\quad AW=WB.
$$
Indeed subtract the idle contribution and use $V^\dagger V=I$. Equivalently W takes each B eigenspace to the corresponding A eigenspace, including all hidden records. In a unitary realization W may be H followed by *any* operation commuting with A. A nonlinear or irreversible hidden return cannot be silently replaced by an isometry on a smaller visible space.

Let d be the legal dimension, $\Pi_b$ the B eigenprojector, and $\Lambda_b$ the A eigenprojector. Prepare the maximally mixed input with its B eigenvalue b recorded, i.e. unnormalized branches $\Pi_b/d$. Measure A after W. Let δ be the probability of disagreement. No Bell pair is required. In each chart the commuting red factors 10,53,78 multiply to the 197 monomial up to a calibrated phase. Measure their Hermitian versions on maximally mixed data and combine their signs. This refinement gives exactly the two required mixtures when the fine records stay private and are averaged. In the ordered physical gauge $J_{197}=\gamma_0\gamma_1\gamma_3\gamma_5\gamma_7\gamma_8$, the ordered product of $-i\gamma_1\gamma_0,-i\gamma_5\gamma_3,-i\gamma_7\gamma_8$ is **−B**. A is measured on pair 25 with its calibrated orientation. Coherent chart tests require a common physical gauge or calibrated chart-specific factors. This tests a supplied interface, outside the arithmetic interpreter.

By summing the two orthogonal mismatch projections,
$$
\|AW-WB\|_F^2=4d\delta,\qquad
\frac{\|VPW-LD\|_F}{\sqrt d}=\sqrt{2\delta}\quad(VW=L).
$$
With idle defect $\epsilon=\|VW-L\|_F/\sqrt d$, the left side lies between $|\sqrt{2\delta}-\epsilon|$ and $\sqrt{2\delta}+\epsilon$. This follows by decomposing the difference into $V(PW-WD)+(VW-L)D$. Multiplying the upper bound by $\sqrt d$ suffices for an operator-norm bound including reference inputs. With exact idle and N independently repeated identical mismatch trials, zero failures have probability $(1-\delta)^N$. Thus the one-sided level α bound is $1-\alpha^{1/N}$. A finite clean run does not prove zero or future stationarity.

## How far can one verify the idle promise?

For a *visible* channel with isometric dilation Y from the same legal space to data and garbage, choose Hermitian versions of logical monomials $M_x$. They are an orthonormal operator basis for normalized trace. Expand $Y=\sum_x M_x\otimes e_x$, with $\sum_x\|e_x\|^2=1$. A randomized-eigenvalue return check for $M_a$ has error
$$
\delta_a=\sum_{x:B(a,x)=1}\|e_x\|^2.
$$
This is the same mismatch identity, using trace orthogonality. It turns the F16 fibre test into a noise bound. For a sampling law p the worst detection factor on nonidentity components is $\min_{x\ne0}\sum_a p_a B(a,x)$, attained by a single monomial error. With seven links this is zero. The invisible space is exactly I and h. Adding 92 leaves it unchanged. Adding 67 instead gives a basis. Sampling its eight independent checks uniformly yields the sharp **1/8** factor since the syndrome map is bijective and a unit syndrome can target the least sampled check. Thus the visible entanglement infidelity is at most eight times mean mismatch. Add X and Z on a coherent chart qubit to certify the combined return, giving **1/10**. Without chart X a stored chart bit can pass the classical checks.

With zero full-basis mismatch, $Y=I\otimes e_0$. The same operational conclusion then holds with L using that fixed garbage vector. At nonzero total error weight w the nearest such product isometry has normalized Frobenius distance $\sqrt{2-2\sqrt{1-w}}$, by aligning with $e_0$. If only the seven checks are available, identity and an unwanted h operation remain indistinguishable even on a perfect run. The bare 197 mismatch test alone could also pass if the source destructively measured B and prepared the corresponding A label. The idle test is indispensable.

**Source boundary.** A verified identity channel plus the same-process assumption proves operational restoration, including external entanglement. It leaves the physical provenance question undecided. Compare a compliant machine with a second that swaps the state into an identical hidden register, applies the same intervenable maps there, then swaps back. All visible histories, including coherent interventions, agree if the hidden relabeling is extended through the controlled ports. The two implementations differ about which resident carried the state. Even a private memory increment independent of input can spoil literal source reset while all data tests pass. Equal visible histories give a single F16 fibre for incompatible identity claims. No reader of those histories can force the claim. A physical witness distinguishing the carriers, or a trusted constraint excluding substitution and hidden records, is an additional resource. The theorem does not assume either.

## Parallel readout reduces the idle test to two settings

Take the augmented path 2–1–0–4–5–3–6–7–8 including 67. Color its eight edges alternately. Each color consists of four disjoint pairs. Their product eigenbasis can be prepared by Gaussian pair occupations with the spectator pair fixed by total parity. One uniformly random setting means a uniformly random color followed by a uniformly random joint eigenlabel, the idle circuit, then a joint read of that color. Fail if **any** sign changes. Include a chart X check on the first color and Z on the second when testing coherent routing. This requires chart superposition access for the X test.

For either color the failure probability is exactly the sum of weights whose syndrome has a one in that color. Indeed a monomial sends the entire joint eigenspace to the eigenspace with its shifted label. Different shifts are orthogonal and averaging the input eigenspaces removes cross terms of distinct monomials with the same shift by trace orthogonality. Every nonidentity syndrome is seen by at least one color and some are seen by just one. Thus with mean failure p one has
$$ w/2le ple w. $$
The factor 1/2 is sharp. One commuting setting cannot distinguish a nontrivial measured generator from idle. For any two commuting monomial settings with arbitrary probabilities an error from the heavier setting is missed there, so the worst detection factor cannot exceed 1/2. This proves optimality in the two-setting class. Slot count, simultaneous measurement capability and repeated shots are separate costs.

**Operational resource witness.** Under the same W,V hypothesis the actual echo on the logical maximally entangled probe differs in vector norm from the ideal with a fixed returned environment by at most
$$
r=sqrt{2delta}+sqrt{2-2sqrt{max(0,1-2p)}}.
$$
Its logical entanglement fidelity is at least $max(0,1-r^2/2)^2$. Thus **$r<sqrt{2-sqrt2}$ excludes every subthreshold implementation** for the six-unit missing-9 model. This uses the data-only version, with no free external chart machine acting on data. Opening 67 for calibration must not incidentally grant 9 access during execution. Without a common dilation of the idle and pulse branches the inference is invalid. For example a device told the choice can implement identity on idle and a different channel on use. Neither full process identity nor the missing-contact premise can be established by an endpoint truth table. The strict four-unit open-interface lower bound in [Threshold](Threshold.md) uses a particular Gaussian input, not this Choi bound.

At p and δ bounded by the same x, the sufficient inequality holds at x=0.071 and fails at x=0.072. With independent stationary trials and zero failures, 51 idle shots with fresh uniform colors plus 51 mismatch shots give simultaneous upper bounds below 0.071 by a union bound at 95% confidence ($1-0.025^{1/51}$ each). These are design calculations only. This witness assumes the preparation, randomization, measurement, intervention independence and contact model. No measurements have been made.
