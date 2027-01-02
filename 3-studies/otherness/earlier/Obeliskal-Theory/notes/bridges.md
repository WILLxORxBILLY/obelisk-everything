# The price of carrying a distinction across a boundary

*Obelisk v6 · Four calculations from the December 11–12 record*

Two experiments start with the same four depths. In the first, depths 1 and 3 go together, as do 2 and 4. In the second the pairings are 14 and 23. Each depth occurs once. Erase the exterior of the system. Can anything inside still tell which pairing was there?

A detail in the saved experiment is easy to overlook. The answer depends on whether both members of a pairing were written as one amplitude or whether each trial selected just one of them. It even depends on what the experimenter divides the final power by. This gives a concrete way to read the ambitious language of two fields. We can specify the contact, calculate what crosses it, and ask what sort of instrument would make the surviving distinction useful.

## 1. Two contacts with exactly the same endpoints

Use the positive meridional sector $0<x,y\le1$, with $x=1-h$ and $y=r$. A strict exterior cell has $x<y$. Its mirror lies on the interior side. The two boundary projections give $(x,x)$ and $(y,y)$. For $a<b$, a proposed interaction exchanges partners,

$$
\{(a,a),(b,b)\}\ \longleftrightarrow\ \{(a,b),(b,a)\}.
$$

It preserves the first and second endpoint lists separately. The two configurations differ by two in the number of diagonal records. That difference is invisible to every later observation of the lists if all intervening steps preserve them.

The [interaction study, §§2–4](/Users/will/.codex/visualizations/2026/12/11/01a266ca-f048-7343-bc42-1cba1c37cadf/native-interactions.md) asks for a deterministic bijection of anonymous multisets at each finite resolution, commuting with every monotone merger of depth bins. Under those hypotheses the genuine two-record choices are partner exchange and its simultaneous mirror. Restrict both sides of every update to the closed exterior and only identity survives. A tempting rule would allow exchange just when the depth intervals overlap. Compare $ab,cd$ with $ac,bd$ for $a<b<c<d$. Merging $b,c$ into $s$ makes both inputs $as,sd$. Updating first gives $as,sd$ in the first case and $ad,ss$ in the second. The rule has used information that the coarse system cannot possess. Selecting two participants out of a larger population also adds information. The classification concerns one anonymous update of the whole population.

The [v6 engine](/Users/will/Developer/obelisk-v6/engine/arena/write_reset/README.md) studies a different contact. Write $e_{ij}$ for an exterior basis amplitude and let $B e_{ij}=e_i+e_j$ on four interior pads. Then

$$
B(e_{13}+e_{24}-e_{14}-e_{23})=0.
$$

For instantaneous coherent writes, a common linear exterior update preserving $\ker B$ can keep the distinction inaccessible indefinitely. The difference starts in the kernel. The interior receives zero difference and feeds identical signals back. Induction keeps the interiors equal until a complete exterior reset leaves the entire states equal. [SetpointSignal.lean](/Users/will/Developer/obelisk-v6/core/Obelisk/Readings/SetpointSignal.lean) gives the conditional result.

Now use an equal mixture of the two cells in each pairing. The pad second moments differ. For example, in the bare incidence map the mean product at pads 1 and 3 is $1/2$ for the first mixture and zero for the second. Propagation can turn this difference into power on a single receiver.

The archived four-depth, four-azimuth cone run kept **16.39%** of launch energy for the first mixture and **26.62%** for the second after reset. At the first subsequent tick, unwritten receiver 12 favored the second mixture and receiver 34 the first. As fractions of each surviving energy, receiver 12 gave 0.351% versus 0.304%, and receiver 34 gave 2.928% versus 1.612%. Now both favor the first mixture. Both responded on the same tick, contrary to the timing forecast. A folded weighted table reproduced the original signs. These [engine results](/Users/will/Developer/obelisk-v6/engine/arena/write_reset/propagation.json) predate this synthesis. The recent sessions revisited the [declared clock and destructive reset](/Users/will/Developer/obelisk-v6/engine/arena/write_reset/contract.md). The reset discards amplitude energy by definition. The run assigns it no thermal work budget.

## 2. What the v6 sandwich does with a sign

The signed algebra offers a second answer to the opening question. Suppose the allowed record can compare two orders of composition. Use $a=(a_1,a_2)\in\mathbb F_2^2$ and lift a projective exchange to $W(a)=X^{a_2}Z^{a_1}$, with $X^2=Z^2=I$ and $ZX=-XZ$. Moving one factor past the next gives

$$
W(a)W(b)=(-1)^{\omega(a,b)}W(a+b),\qquad \omega(a,b)=a_1b_2.
$$

Bilinearity gives the cocycle identity. Changing phases on the four lifts adds a symmetric coboundary because $a+b=b+a$. The asymmetry of $\omega/2$ modulo one survives. Conjugation by either product alone forgets the sign. A control with coherent access to both products can retain it. When $U,V$ anticommute,

$$
\frac{|0\rangle UV|\psi\rangle+|1\rangle VU|\psi\rangle}{\sqrt2}
=|-\rangle UV|\psi\rangle.
$$

Commuting products leave the control in $|+\rangle$. Preparing a common phase reference and implementing the controlled products are extra operations.

In [OneFormSandwich.lean](/Users/will/Developer/obelisk-v6/core/ObeliskV6/Bridges/OneFormSandwich.lean), v6 chooses to read these labels as the surface operators of a symmetry topological field theory. The electric and magnetic labels are $X,Z$. Write the linking exponent and square exponent in bits,

$$
\chi(a,b)=\omega(a,b)+\omega(b,a),\qquad q(a)=a_1a_2,\qquad
q(a+b)+q(a)+q(b)=\chi(a,b).
$$

Each of the three nonzero labels generates a maximal subgroup on which $\chi$ vanishes. Only two of these subgroups also have $q=0$. The remaining label $XZ$ satisfies $(XZ)^2=-I$. It has no real eigenline. The two other generators each have two. [SpinBoundary.lean](/Users/will/Developer/obelisk-v6/core/ObeliskV6/Bridges/SpinBoundary.lean) identifies this split with the spin and ordinary boundary choices in that interpretation. Keeping the linking form alone would lose the split. One must specify the refinement, here supplied by the signed lifts.

The degrees matter. [SignedWords.lean](/Users/will/Developer/obelisk-v6/core/ObeliskV6/Bridges/SignedWords.lean) writes the degree-four cocycle as $\pi(a,b,c,d)=a_1 b_2 c_2 d_2/2$ modulo one, using a second sign $\sigma(c,d)=c_2d_2$. The original multiplication sign has degree two. The [v6 account, C25–C28](/Users/will/Developer/obelisk-v6/THEORY.md#L571) distinguishes the finite identities from the additional classification inputs. The fields' proposed physical coupling is still open.

## 3. A bit may be present yet expensive to read safely

Take a finite-dimensional inclusion of observable algebras $\mathcal B\subseteq\mathcal R$ with faithful trace, trace-preserving conditional expectation $E$, and Hamiltonian in $\mathcal B$. For a labelled ensemble $(p_x,\rho_x)$ with mean $\bar\rho$, let $L$ be the mean decrease in free energy on physical reduction $\rho_x\mapsto E\rho_x$, divided by $k_BT$. Let $G$ be the increase in Holevo information about the label when access expands from $\mathcal B$ to $\mathcal R$. With natural logarithms,

$$
L=\sum_x p_x D(\rho_x\Vert E\rho_x)
=G+D(\bar\rho\Vert E\bar\rho).
$$

Indeed the logarithm of the reduced density on its support is retained, so each relative entropy equals $S(E\rho_x)-S(\rho_x)$. Subtract the corresponding expression for the mean state. What remains is the difference of the two Holevo quantities. A single fixed pure preparation can have positive loss and no label information. Even with labels, a single measurement need not attain the Holevo quantity.

The [acquisition paper, §§3 and 7](/Users/will/.codex/visualizations/2026/12/11/01a2673d-bbc7-7640-b742-a53d189e8783/overlap/BoundaryEnergy.md) gives an example where the two maxima differ. In its four-column fixed-vacuum Fibonacci cable, one row is shared by all four columns and each has a private row. Four orthogonal Fourier messages occupy the shared row. A fifth mixes the private rows uniformly. All five have the same restriction. Put total prior mass $x$ uniformly on the first four. The physical trace returns a fraction $2/3$ to the shared row. Writing $h$ for binary entropy in nats,

$$
G(x)=h(x)+x\ln4,\qquad L(x)=x\ln6+(1-x)\ln3.
$$

Their gap is the Bernoulli divergence from $x$ to $2/3$. Maximum gain is $\ln5$ at $x=4/5$, while maximum loss is $\ln6$ at $x=1$. Here the five labels are actually readable by a projective measurement. The larger loss includes a cost independent of the label. Interpreting the chosen trace in joules requires a physical representation of its weights.

### A controlled write

In a separate two-level example the old algebra retains $Z$. Switch on $JX$, $J>0$, for two equiprobable inputs $(I\pm Z)/2$. Let $Y_*=-iXZ$ in the state-evolution convention. Then

$$
Z\longmapsto Z\cos(2Jt/\hbar)+Y_*\sin(2Jt/\hbar).
$$

At $t_*=\pi\hbar/(4J)$ the retained states coincide. The $Y_*$ reading still gives the input label with certainty. This is the shortest isolated pulse with half spectral width bounded by $J$, since $|\dot z|\le2J\sqrt{1-z^2}/\hbar$ for $z=\langle Z\rangle$. The transfer uses existing purity. Net work and heat vanish in the ideal isolated model with zero bare Hamiltonian at both endpoints.

Require the measurement also to protect every old input. Let $\Lambda$ be its unread channel and $\delta=\|\Lambda^\dagger(Z)-Z\|_\infty\le1$. The sharp success bound for guessing the two $Y_*$ signs is

$$
p\le \tfrac12(1+\sqrt{2\delta-\delta^2}).
$$

In a dilation split the two output vectors according to the guess. Their matrix element of $Z$ must have magnitude at least $1-\delta$. Cauchy–Schwarz on the two branches bounds it by $2\sqrt{p(1-p)}$. Positive square-root operators for the effects $(I\pm\eta Y_*)/2$ attain equality. Exact protection leaves success at one half. The [archived checks](/Users/will/.codex/visualizations/2026/12/11/01a2673d-bbc7-7640-b742-a53d189e8783/overlap/energy.log) cover 505 pulse and dephasing pairs and 51 measurement strengths. The bounds are written proofs.

A reset raises another question. With an initially independent Gibbs bath $\omega_B$, joint unitary evolution and no endpoint interaction energy, the work supplied is

$$
W_{\rm on}=\Delta F_{\rm sys}+k_BT\big[I({\rm sys}:B)_f+D(\rho_{B,f}\Vert\omega_B)\big].
$$

The two corrections account for final correlations and reservoir disturbance. A controller, its stored outcome and its return to a blank state must be located on this accounting boundary. The entropy of a hidden distinction alone prices none of those operations.

## 4. When equal entropy permits opposite motions

In the [controlled loop study](/Users/will/Developer/obelisk-v6-wt/gravity-recovery/loop.md) let $q$ be a supplied transverse field doublet, $x$ a relative position, $a=(q\cdot x,\det(q,x))$, $R$ a positive quarter turn and $H(a)=a_1X+a_2Y$ with conventional Pauli matrices. Put

$$
A=H(a)\otimes I,\qquad B=H(Ra)\otimes Z,\qquad C=Z\otimes Z.
$$

The Bell state $\Phi^+=(|00\rangle+|11\rangle)/\sqrt2$ has $C=+1$. The commutator is $[A,B]=2i|a|^2C$. Consequently the ordered product $e^{-itA}e^{-itB}e^{itA}e^{itB}$ starts with $I-2it^2|a|^2C$. Exchanging $A,B$ reverses that coefficient. With free transverse drift and pulse areas of order $\sqrt{\Delta s}$, the two orders give opposite signs for the limiting relative acceleration. The proposed scaling requires growing control amplitudes as the step shrinks. The [Lean replay](/Users/will/Developer/obelisk-v6-wt/gravity-recovery/loop-checks.txt) covers the commutator and formal second-order terms.

On a fresh pair apply only $e^{-itB}$ at $|x|=1$. The two marginal probabilities are $(1\pm\sin(2t|q|))/2$. Thus $-S_1''(0)=4|q|^2$ in nats for either loop ordering. Even an exact measurement of the entropy curvature cannot select attraction.

### How much memory can that curvature save?

The [source coding argument](/Users/will/Developer/obelisk-v6-wt/gravity-record-dynamics/charge.tex#L510) takes $N$ independent copies with marginal $\rho_s=I/d+sR+o(s)$ and $Q=d\,\mathrm{tr}(R^2)$. All transmitted flags count toward one memory of dimension $K$. Require purification fidelity squared at least $1-\epsilon$. With $s\to0$, $Ns^2\to\infty$, $\epsilon\to0$ and $-\ln\epsilon/(Ns^2)\to\gamma$,

$$
\lim\frac{N\ln d-\ln K_{\min}}{Ns^2}
=\frac12\big(\sqrt Q-\sqrt{2\gamma}\big)_+^2.
$$

The finite optimization keeps enough of the largest eigenvalues to carry mass at least $\sqrt{1-\epsilon}$. For an unknown setting held fixed across the copies, with uniformly controlled expansion and bounded tangents, the common code uses the infimum of $Q$ over settings. The [compression log](/Users/will/Developer/obelisk-v6-wt/gravity-record-dynamics/compression.log) records 33 exact mass checks. At $Q=1$, $\gamma=1/8$, its estimate at the largest listed sample size, $N=134{,}217{,}728$, is $0.126034$ against the limit $0.125$.

An additional assumption ties available log dimension to beam area. At $\gamma=0$, storing the records then requires $\mathrm{Ric}(k,k)\le Q(k)/\ln d$. Under the [specified phase budget and mixed field conditions](/Users/will/Developer/obelisk-v6-wt/gravity-record-dynamics/charge.tex#L654) the largest compatible nonnegative coupling is $4W^2/(9\ln2)$, where $W$ is total calibrated exposure. Here is the source of the factor nine. In a fixed screen basis there are three calibrated inputs, two field components and a stream amplitude. Write $D$ for the derivative from those three inputs to $\sqrt d\,\dot\rho$ in Hilbert–Schmidt coordinates. A query of relative phase slope $2w_i v_i\cdot x$, $\|v_i\|\le1$, contributes a rank-one derivative of trace norm at most $2w_i$. The query directions are fixed, intervening operations are source-independent, and failed trials cannot be discarded for free. So the sum of the three singular values of $D$ is at most $2W$. At a mixed event the permitted beams and screen rotations test all input directions by homogeneity. If the focusing coefficient is $\kappa$, all three singular values must be at least $\sqrt{\kappa\ln d}$. This gives $3\sqrt{\kappa\ln d}\le 2W$.

A Bell pair with three equal exposures attains the leading bound at $d=2$. With cyclic Pauli indices the three commuting generators are $\sigma_{j+1}\otimes\sigma_{j+2}^{\mathsf T}$. At angles $\theta_j=sWx_j/3$ the output Bloch coordinates are $r_j=\sin(2\theta_j)\cos(2\theta_{j+1})$. The linearized response is isotropic even though the finite-angle response depends on the direction. The [probe checks](/Users/will/Developer/obelisk-v6-wt/gravity-record-dynamics/probe.log) include 1,000 finite unitary tests.

The most consequential control costs no exposure at all. Require the same aperture to preserve every freely chosen preparation protocol. An unexposed Bell pair has a maximally mixed marginal throughout, so $Q=0$. The proposed positive focusing allowance disappears. A physical theory would have to explain which records the geometry must carry and why. That choice changes the prediction even when the starting state, the inventory of instruments and the beam are held fixed.
