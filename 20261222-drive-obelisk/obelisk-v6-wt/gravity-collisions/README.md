# What does one packet weigh?

**Obelisk · Gravity 02 · 11 December 2026**  
[Interactive experiment](Experiment.html) · [Verification log](checks.txt) · [Measured symbols](measurements.json) · [Test plan](protocol.md) · [Clock extension](clock-protocol.md)

A record that counts packets can pass an energy check and fail a momentum check. This study finds an exact alternative in a specified exchange model. A probe can read the energy of the proposed microscopic clock without receiving an energy label. A separate conservation argument shows why different matter channels would have to couple with the same strength. The proposed clock also exposes a scale problem.

| Question | Result |
| --- | --- |
| Can a unit mark sense energy? | Yes, under a specific clock and a balanced sum over signs. The two operators agree on all states. |
| Does the original exchange alone determine energy? | No. An extra full phase turn preserves the swap while changing its generator. |
| Can six different nonlinear matter responses survive collisions? | Only one constant survives in the stated local weak-field model. Zero is still allowed. |
| Do all observers read the same strength? | This requires an additional comparison. A connected set of reciprocal force tests suffices. |
| Does refining the clock and ruler recover finite gravity? | With one fixed-strength update per light-crossing time, the coupling tends to zero. |

The calculations use a proposed extension of Obelisk. The collision populations are physical test inputs. No observation of gravity or prior microscopic law selects the proposed clock. Sections 1–3 concern actual finite calculations. Sections 4–7 state the continuum hypotheses separately. Section 8 gives the scale test.

## 1 · Start with a distinction that returns

The [minimal recovery study](../minimum-recovery/README.md) derives a faithful signed action on one orbit from a return that preserves a difference. The [cell experiment](../gravity-cells/dynamics.md) uses the marked flags and port algebra, then adds a propagation rule. The [earlier memory experiment](/Users/will/.codex/visualizations/2026/12/11/01a26729-6475-7ff0-818c-8d816bf2cc13/gravity/Gravity.md) asks what a gravitational detector must remember. Here the direction of inference runs from the marks toward a proposed source.

In the two-component port, the signed exchange and conditional reversal give $X,Z$ and the off-diagonal matrix $N=(I+Z)X/2$ with $N^2=0$. Write
$$
H=\begin{pmatrix}a&p-iq\\ p+iq&b\end{pmatrix},\qquad
S_t=I+tN.
$$
The two possible signs of $t$ each preserve $\det H$ separately. Couple both to one probe and average their actions on the **coefficient matrix**. For zero mean and second moment $\beta$ the result is
$$
H\longmapsto H+\beta NHN^\dagger,\qquad
\Delta\det H=\beta b^2 .
$$
Averaging determinants first gives zero change. This ordering and the shared probe are physical choices. The coefficient transformation need not be a trace-preserving quantum channel.

At a marked address $k$ successive unit updates with fresh signs give gain $k$. Reusing a single sign through $k$ glides before averaging gives $k^2$, because $(I\pm N)^k=I\pm kN$. [Micro.lean](Micro.lean) checks both laws on the lower-port input for all natural $k$ using the actual [v6 port identities](upstream/Port.lean). In the parallel model an $n$-label square has one coincidence per row. A sum-preserving row average divides the increment by $n$. This assumes a communication rule.

## 2 · The probe can measure a clock it is never given

**Clock.** Use the actual four-flag permutations $U_j$ from [backend.act](upstream/backend.py). An involutive permutation is both unitary and Hermitian. Its odd projector is $P_j=(I-U_j)/2$. Realize each exchange in a common time $\tau$ by the shortest nonnegative eigenphase route, with no rotation on its even eigenspace. The isolated evolution is
$$
V_j(t)=(I-P_j)+e^{-i\pi t/\tau}P_j,\qquad V_j(\tau)=U_j .
$$
Use the generator of the product at time zero. Differentiation gives
$$
\mathcal H=i\hbar\,\partial_t\Big(\prod_j V_j(t)\Big)_{t=0}
=\varepsilon_0\sum_j P_j,\qquad \varepsilon_0=\pi\hbar/\tau .
$$
This is an additive Hamiltonian prescription. For noncommuting generators a finite product of complete swaps generally differs from evolution under their sum. Here $\mathcal H$ generates the simultaneous continuous evolution.

**Probe.** A local comparison between the original mark and its exchanged copy gives the half-difference $P_j$. Make a unit glide on that difference using a sign $s_j\in\{-1,1\}$. Multiply these block matrices before averaging. All cross terms in the product vanish because the common port has $N^2=0$, without requiring the $P_j$ to commute.
$$
L_s=\prod_j(I+s_jN\otimes P_j)
=I+N\otimes A_s,\qquad A_s=\sum_j s_jP_j .
$$
No phase, Hamiltonian or energy value enters this operation. A new physical assumption is that the clock and the probe use the same exchanges with the same multiplicities.

Start from $H\otimes I$ and average $L_s(H\otimes I)L_s^\dagger$. Read the source against a state $\rho$. Setting $m=\operatorname{tr}(\rho\,\mathbb E A_s)$ and $v=\operatorname{tr}(\rho\,\mathbb E A_s^2)$ gives
$$
\begin{pmatrix}a+2pm+bv&p+bm-iq\\p+bm+iq&b\end{pmatrix},
\qquad \Delta\det=b^2(v-m^2).
$$
Center every sign and impose $\mathbb E s_i s_j=0$ for distinct indices. Now $m=0$ and $\mathbb E A_s^2=\sum_jP_j^2=\sum_jP_j$. The result for every state, including entangled states, is
$$
\boxed{\beta(\rho)=\operatorname{tr}(\rho\mathcal H)/\varepsilon_0.}
$$
In particular, if the source evolves under this same time-independent Hamiltonian, its total gain is conserved. The algebra proves equality for the stated clock. It has yet to explain why nature would select that clock or why its energy would be the energy transported by a moving packet.

### The five-exchange test

On two four-state copies use $X\otimes I,Z\otimes I,I\otimes X,I\otimes Z,X\otimes Z$, with the four-dimensional **permutation** versions of $X,Z$. [clock.py](clock.py) obtains the generator by eigendecomposition and, independently, multiplies the full $32\times32$ glide matrices on a probe and source. It tests the entire coefficient basis. In the one-copy control the dimensionless energies are $0,\ 1-1/\sqrt2,\ 1,\ 1+1/\sqrt2$. The mechanism is not restricted to integer event counts.

| Two-copy input | Phase energy in units $\varepsilon_0$ | Probe with 8 patterns | One reused sign | Alternate phase energy |
| --- | --- | --- | --- | --- |
| Uniform coherent state | 0 | 0 | 0 | 0 |
| Maximally mixed | 2 | 2 | 43/8 | 3 |
| $\frac12\sum_{i=0}^3\lvert i,i\rangle$ | 2 | 2 | 13/2 | 3 |

The alternative clock winds the odd mode of the first isolated exchange through $3\pi$ rather than $\pi$. It has exactly the same endpoint. The probe cannot infer that hidden winding from the endpoint.

### Why eight patterns are enough and seven fail

Here a pattern is one joint assignment of five classical signs, sampled independently of the input state. Only the support size of this distribution is being minimized. The claim does not cover arbitrary implementations.

The five projectors are linearly independent, as are the ten anticommutators $P_iP_j+P_jP_i$ for $i<j$. [followup.py](followup.py) gives exact nonzero minors $1/32$ and $-1/2048$ respectively. All five projectors annihilate the uniform coherent state. For any other state, mix it with this common zero state in equal proportions. The desired energy is affine in the state, while $m^2$ scales quadratically. Comparing the two forces $m=0$ for every state. Independence of the projectors now forces every sign mean to vanish. The ten independent anticommutators force every pair correlation to vanish.

For any fixed sign pattern $x$, these moments imply $\mathbb E(1+x\cdot s)^2=6$. The atom at $x$ contributes $36\Pr(s=x)$, so its probability is at most $1/6$. The first two signs have four equiprobable joint values. Each bin of mass $1/4$ requires at least two atoms. Therefore the support contains at least eight patterns.

Conversely, draw a uniform three-bit string $z$ and take five distinct nonzero binary vectors $v_j$. The five signs $(-1)^{v_j\cdot z}$ have exactly the required moments. The computation verifies all 8 patterns against all 32 independent assignments. This is a minimum support result, with a three-bit uniform implementation.

## 3 · A packet count fails a change of frame

Use flat signature $(-+++)$. Here is the collision table. Each row gives two four-momenta in units of one energy quantum with light speed one.

| Channel | First | Second | Rest mass of each |
| --- | --- | --- | --- |
| A | $(40,40,0,0)$ | $(10,-10,0,0)$ | 0 |
| B | $(25,15,20,0)$ | $(25,15,-20,0)$ | 0 |
| C | $(25,15,0,12)$ | $(25,15,0,-12)$ | 16 |
| D, reserved | $(34,30,0,16)$ | $(16,0,0,-16)$ | 0 |

All sum to $(50,30,0,0)$. In the pair's rest frame every individual energy is 20. A boost of speed $3/5$ gives the displayed table. A rule counting every packet once therefore passes the equal-energy comparison in the rest frame.

For a measured gain $\beta_i$ per packet of energy $E_i$, the candidate coefficient of stress relative to unit calibration is $w_i=\beta_i/E_i$. Section 7 derives this comparison for the radial cell interpretation. Extension to other directions and to massive matter is a hypothesis being tested. Compare the weighted four-vector $\sum_i w_i p_i$ before and after scattering. This vector is a consistency test of the proposed gravitational source. The physical input momenta are conserved in every row.

[experiment.py](experiment.py) reads $n$ times the determinant change on the lower port after two quiet ticks. It uses byte copies of the parallel implementation at 8, 11 and 17 labels, both with and without relabeling. [verify.py](verify.py) reads the saved matrices independently. All 180 settings gave the predicted gains.

| Encoding | Gain | B minus A, four components | Outcome |
| --- | --- | --- | --- |
| One write per packet | $1$ | $(0,6/5,0,0)$ | Fails momentum |
| One fresh write per metered unit | $E$ | $(0,0,0,0)$ | Passes |
| Same sign across all units | $E^2$ | $(-450,-750,0,0)$ | Fails both |
| Erasure | $0$ | $(0,0,0,0)$ | Silent |
| Doubled reader | $2E$ | $(0,0,0,0)$ | Different calibration |

On D the packet-count residual is $(0,15/17,0,-9/17)$. The fresh-unit residual again vanishes. The original table rule specifies equal elementary packets. Its extension to unequal packets by assigning one write to each is what fails. The integer test supplies the encoding. The exchange-clock experiment in section 2 is a separate way to produce energy-proportional gains without passing in integers.

### A reversible realization on actual marked flags

After the tests above, [exchange.py](exchange.py) constructs a finite implementation of the collision labels. Each of 80 slots carries a four-state flag. On one slot take the symmetric and antisymmetric superpositions of the two orientations at fixed mark. They have energies 0 and $\varepsilon_0$ under the isolated $X$ clock. The gain measurement uses the parity contrast, with no energy input.

Use a separate four-valued routing label and divide the slots into two banks of 40. The initial word contains 50 odd and 30 even slots. For each channel $i$ choose a permutation $R_i$ routing the odd slots to the required prefixes of the two banks. Apply $R_jR_i^{-1}$ when changing $i$ to $j$. The inverse is $R_iR_j^{-1}$ and any route through a third channel has the same endpoint. On the word subspace a controlled interchange of two complete labeled configurations is a reversible permutation. B and C have the same bank counts but distinct routing labels.

Measure the projected energy of each bank using 80 orthogonal sign columns from a 128-pattern Walsh table. The four measured pairs are $(40,10),(25,25),(25,25),(34,16)$. The total measured gain is 50 on every word. The computational representation uses occupation strings and exact permutations. It does not form a dense $4^{80}$ matrix.

**A useful failure.** The slot permutation preserves total clock energy on the entire tensor product. Momentum comes from assigning each bank its channel velocity $\mathbf p/E$. On the prepared four configurations the assigned total momentum is always $(30,0,0)$. On a stray excitation in the first slot the bare A to B transition changes its assigned four-momentum from $(1,1,0,0)$ to $(1,3/5,4/5,0)$. An explicit eligibility check that exchanges only prepared words and fixes every other state eliminates that defect. This is an extra rule. In particular the flags themselves do not supply the momenta, the mass of C, or the permitted reactions.

To connect to the next section, choose a volume $V$ and occupation counts $N_i=VE_i f_i$. For a transition from a pair $(i,j)$ to a neighbor give the process rate $wN_iN_j/(VE_iE_j)$, with the reverse process defined analogously. Each event removes one of each incoming packet and creates one of each outgoing packet. Dividing the conditional count drift by $V$ gives exactly the collision term in $E_i\partial_t f_i$ at that state. The symbolic checker verifies all six identities for arbitrary counts and volume. The rates and streaming law are supplied. Expected products in a finite stochastic population need not factor into products of expectations. No fluid limit is claimed.


## 4 · Why collisions can force the same source strength

**Conditional theorem.** In a flat-background weak-field experiment use the six distinct beams A, B and C. Allow an arbitrary twice continuously differentiable local response $S=F(f_1,\ldots,f_6)$ with values in trace-free symmetric tensors, continuous at vacuum with $F(0)=0$. Suppose it can serve as the trace-free linearized Ricci tensor for every smooth local solution of the collision system below. Then for a single constant $c$,
$$
\boxed{F(f)=c\,\Pi\Big(\sum_i f_i\,p_i^\flat\otimes p_i^\flat\Big)},\qquad
\Pi Y=Y-\tfrac14\operatorname{tr}_\eta(Y)\eta.
$$
No initial additivity, common gain or dependence only on total stress is required. The proof uses local compatibility with a metric. It does not supply that metric from the cells.

### The kinetic model

Absorb the momentum-bin weights into $f_i$. Use $p_i^a\partial_a f_i=C_i$. The two members of each pair have the same collision term. For pair $j$ write $r_j=f_{j,1}f_{j,2}$ and put
$$
C_{j,1}=C_{j,2}=\sum_k w_{jk}(r_k-r_j).
$$
Connect A to B and B to C with strictly positive symmetric rates. Because each pair has the same four-momentum, the stress $T=\sum_i f_i(p_i^\flat)^2$ is conserved. This is a selected finite velocity model. The usual continuum framework is described by [Acuña-Cárdenas, Gabarrete and Sarbach](https://arxiv.org/abs/2106.09235).

Work locally at positive populations. The transport equations have constant future momenta and a smooth algebraic right side. On a common initial-time plane the spatial data and their first and second derivatives are freely specifiable. The equations fix the time derivatives. This freedom is important. Testing a single equilibrium or a single simulated trajectory would be insufficient.

### Step 1. Geometry restricts every derivative

The linearized contracted Bianchi identity gives $\partial^a S_{ab}=\partial_b R^{(1)}/4$, hence the curl of this divergence vanishes. Hold the occupations and first derivatives fixed at an event. Change just the second derivatives of one population by $\xi\otimes\xi$, with $\xi(p_i)=0$. This variation is obtained by changing its spatial initial Hessian and differentiating the transport equation. All terms from the collision functions cancel at this order because the lower derivatives are unchanged.

For $Y=\partial_iF$ the result is $\xi\wedge Y(\xi^\sharp,\cdot)=0$. The endomorphism $\eta^{-1}Y$ therefore preserves every line in the three-dimensional hyperplane perpendicular to $p_i$. It must act there as one scalar. A basis and the sums of its first two and last two elements suffice to force that fact. Subtract the scalar times $\eta$ from $Y$. The remaining symmetric form annihilates the hyperplane in both slots and is a multiple of $(p_i^\flat)^2$. This argument also works for a null $p_i$. Taking out the trace gives
$$
\partial_i F=a_i(f)\,\Pi (p_i^\flat)^2 .
$$
The exact checker finds rank eight on the nine tensor entries for each of the six beams.

### Step 2. The response separates itself

The projected squares of two nonparallel causal momenta are linearly independent. Otherwise a combination of two rank-one matrices would be a nonzero multiple of a rank-four metric, or the two momenta would be proportional. Equality of mixed partial derivatives therefore makes $\partial_j a_i=0$ for $i\ne j$. Thus $a_i$ is a function only of its own population. This conclusion would need modification for repeated parallel beams.

Let $\Phi_i'=a_i$. The divergence of $F$ on solutions is, up to an exact gradient from removing the trace,
$$
Q(f)=\sum_i a_i(f_i)\,p_i^\flat C_i(f).
$$
Its curl must vanish. Hold the occupations fixed and vary one first derivative by any $\xi$ with $\xi(p_i)=0$. This forces $\xi\wedge\partial_i Q=0$ for all such $\xi$, hence $\partial_i Q=0$. Thus $Q$ is constant. At balanced pair products every collision term vanishes, so $Q=0$ identically.

### Step 3. Exchange removes the remaining nonlinearities

Write $W_j=a_{j,1}p_{j,1}+a_{j,2}p_{j,2}$ at the two occupations of pair $j$. Setting $r_C=r_B\ne r_A$ isolates the A–B edge of $Q=0$, so $W_A=W_B$. Likewise $r_A=r_B\ne r_C$ gives $W_C=W_B$. The only vector common to the two incident momentum planes is a multiple of $(50,30,0,0)$, up to overall normalization. Since each pair's two momenta are independent, the four coefficients on each compared edge are equal. Varying one population freely and picking the other products to avoid equality connects every positive argument to the same reference value.

[Collision.lean](Collision.lean) proves this last implication for **arbitrary functions** on positive occupations and any two nonzero rate constants. The theorem `universal` leaves the common constant free. The theorem `calibrated` supplies one measurement. Integrating the six derivative identities and imposing the vacuum value proves the stated result. The differential argument is a paper proof.

With $S=c\Pi T$ and conserved $T$, the contracted Bianchi identity implies
$$G^{(1)}_{ab}+\Lambda\eta_{ab}=cT_{ab}.$$
Flat vacuum boundary conditions set the constant $\Lambda$ to zero. The conclusion fixes the weak-field equation on this model's matter sector. Free gravitational radiation requires initial or boundary data. In particular the argument never determines a nonzero $c$ by itself.

### Where the result fails

The linear constraint system on six constant slopes has rank five for rates $(1,1)$ and $(2,5)$. Disconnecting C drops its rank to three. Removing all exchange gives zero. Even connected collisions need sufficiently different directions. Take two pairs $(1,\pm 1/2,0,0)$ and $(1,\pm 1/3,0,0)$. Unequal positive slopes $(5/4,3/4)$ and $(11/8,5/8)$ give the same weighted sum $(2,1/4,0,0)$. The program verifies the exception. A response with derivatives of matter, nonlocal dependence or a separate history variable also lies outside the proof.

## 5 · A conditional extension to curved spacetime

The finite calculation keeps six momenta fixed against a flat background. In curved spacetime take a separate, stronger premise. Suppose the local response is an integral over individual populations, with no preferred vector and no derivatives of the distribution,
$$
S=\sum_s\int \Pi(p^\flat\otimes p^\flat)\,\Phi_s(f_s(p))\,d\mu_s(p).
$$
Here $d\mu_s$ is the invariant future mass-shell measure, species masses are fixed, $\Phi_s$ are $C^2$ on positive occupation with $\Phi_s(0)=0$ continuously, and zero-field integrals and derivatives are assumed well-defined. The response is separable in momentum by hypothesis in this section. Use geodesic transport with local reversible binary collisions. Require the following conditions.

* At fixed frame and distributions, first spatial data can vary freely, or equivalently the transverse first-derivative test below is allowed. The collision operator has no derivatives. Assume regularity and integrability for differentiation under the integrals, localization and the quadratic test.
* Each allowed binary process conserves four-momentum, with a symmetric nonnegative transition measure for forward and reverse processes. There are no external forces exchanging energy with an omitted subsystem.
* The admissible distributions include the family $f_s^*=\exp(\alpha+b\cdot p)$ with arbitrary common $\alpha$ and future timelike $b$ in signature $(-+++)$. Require each species to occur in the incoming side of a noncollinear scattering with timelike total momentum and nonzero relative momenta. The resulting species graph must be connected. Equality on collision support uses continuity or holds almost everywhere.

The invariant moment identity applied to $\Phi_s(f_s)$ gives a divergence, up to a gradient, of
$$Q_b=\sum_s\int \Phi_s'(f_s)\,p_b C_s[f]\,d\mu_s.$$
The transverse variation argument of section 4 in a normal frame gives $DQ=0$. In detail, localize a change in the spatial gradient to a small momentum patch and choose the time component from transport so that $\xi(p)=0$ there. Shrink the patch, or use arbitrary test functions against the regular functional derivative. Two independent transverse covectors at each momentum force the derivative to vanish there. On a connected distribution domain $Q$ is constant and it vanishes at equilibrium.

At each $f^*$ the incoming and outgoing products agree on every collision. Differentiate $Q=0$ at that state in the direction $\delta f_s=f_s^*\psi_s$ with $\psi_s=\Phi_s'(f_s^*)p_b$ for one fixed component $b$ at a time. Use bounded compactly supported truncations of this direction and pass to the limit under the integrability premise. The derivative of the weight multiplies $C_s[f^*]=0$. Symmetrizing the remaining expression over the two incoming and outgoing legs gives a positive multiple, up to sign, of
$$
\int f_1^* f_2^*
 (\psi_1+\psi_2-\psi_3-\psi_4)^2\,dW=0.
$$
Therefore the weighted four-momentum is conserved on each scattering. In the center-of-momentum frame the incoming and outgoing spatial lines are different. Equality forces the two slopes within each pair to agree. Energy conservation then equates the slopes across the pairs.

For fixed independent incoming momenta the two positive occupancies can be chosen arbitrarily by adjusting $b$ along the incoming spatial axis, making its time component large enough to stay timelike, and shifting $\alpha$. This forces both derivative functions to be constant. Connectivity propagates the constant. Hence $\Phi_s(x)=cx$ and
$$
\boxed{G_{ab}+\Lambda g_{ab}=c T_{ab}.}
$$
This is a conditional compatibility result for the given kinetic response class. The full nonlinear statement needs these extra assumptions. It neither constructs the coupled spacetime solution nor derives kinetic matter from the signed flags. The collision-invariant and moment methods are standard tools in [relativistic kinetic theory, §§V–VI](https://arxiv.org/pdf/2106.09235#page=35). The use here to restrict the proposed responses is the argument being tested.

## 6 · What about different readers?

The source theorem applies to one response at a time. Reader $i$ can have coupling $c_i$ and reader $j$ coupling $c_j$. At eight labels a unit event gives outgoing speed $7/9$ in the radial model. A second response doubled everywhere gives $3/5$. Both conserve the weighted momentum at all tested collisions.

There is an independent way to rule out that difference. Require that the same systems can serve as sources and probes, with the normalization already established carried over to a slow, isolated, conservative two-body limit. In each tested pair require that only the two central forces carry the leading momentum change. Their sum is proportional to
$$m_i c_i m_j-m_j c_j m_i.$$
With nonzero masses a zero sum implies $c_i=c_j$. A connected network of such comparisons propagates one calibration. [Readers.lean](Readers.lean) proves the algebra and its composition with the six-beam theorem. This is conditional on reciprocal exchange in that limit. Field momentum, radiation, external supports or a failed identification of passive and active channels invalidate a naive two-body comparison. Such a comparison has not been supplied by the cell dynamics.

## 7 · From the radial record to a scattering prediction

This part uses two bridges. The [parallel cell calculation](../gravity-cells/field.md) interprets the shared propagation symbol with $n$ labels as a spherical geometry with $r=hn$. Its angular ruler, synchronization and metric interpretation are assumptions. A succession of gains gives
$$
u=\sum_i\beta_i/n,\qquad m=\tfrac h2\sum_i\beta_i,\qquad
ds^2=-(1-2m/r)\,dv^2+2\,dv\,dr+r^2d\Omega^2 .
$$
Here $h$ denotes the length per radial step. For radially ingoing null packets of energy $E$ and arrival rate $\dot k$, the radial Ricci term is $2m'/r^2=h\beta\dot k/r^2$. The independently metered flux would be $T_{vv}=E\dot k/(4\pi r^2)$. Thus
$$
c=4\pi h\,\beta/E,\qquad G_*=\frac{c}{8\pi}=\frac{h\beta}{2E}.
$$
This is the origin of the gain-per-energy test. It assumes that the isolated spherical calibration can be used in the weak-field collision experiment. The finite code tests individual beam weights. It does not compose opposing port updates into a nonlinear geometry. Opposite ports need not commute.

Now suppose that one calibrated response applies to the scattering sources and use outgoing boundary conditions. In harmonic gauge the weak-field equation gives $\Box\bar h_{ab}=-2cT_{ab}$, with $\bar h$ the trace-reversed perturbation. These standard geometric steps are reviewed in [Tong, When Gravity is Weak](https://www.damtp.cam.ac.uk/user/tong/gr/grhtml/S5.html). For a freely moving leg the retarded delta function contributes the factor $1/(1-\mathbf n\cdot\mathbf v)$. With the point-source stress $p^a p^b\delta^3(\mathbf x-\mathbf v t)/E$, the leading outgoing minus incoming field is
$$
\Delta h^{TT}_{ij}
=\frac{4G_*}{R}
\left[\sum_{\rm out-in}
\frac{p_i p_j}{E-\mathbf n\cdot\mathbf p}\right]^{TT}.
$$
The projection keeps the two transverse axes and removes half their trace. This is the leading scattering memory formula, with radiation from nonlinear gravitational self-interactions omitted. See [Favata on gravitational memory](https://arxiv.org/abs/1003.3486) and [the classical soft-graviton treatment](https://arxiv.org/abs/2105.08739). This observable is different from the returning detector's velocity in the earlier plane-wave example.

There is a useful independent check. In the full four-tensor sum, give each leg its candidate weight $\beta_i/E_i$ in unit calibration. Contract with the observation covector $(-1,\mathbf n)$. Each denominator cancels, leaving minus the weighted momentum residual. A nonzero residual breaks transversality before projection. The relationship between longitudinal decoupling and universal coupling is well established in [Weinberg's 1964 analysis](https://journals.aps.org/pr/abstract/10.1103/PhysRev.135.B1049). No quantum scattering amplitude is assumed here.

In units of $4G_*\varepsilon_0/R$ the two transverse components are

| Transition | Direction | Plus | Cross |
| --- | --- | ---: | ---: |
| A to B | $+z$ | $-32$ | $0$ |
| A to C | $+z$ | $-6400/481$ | $0$ |
| A to D, reserved | $+z$ | $0$ | $0$ |
| A to D, follow-up | $+y$ | $-400/17$ | $-240/17$ |

The angular axes are $(x,y)$ and $(x,-z)$ respectively. D was withheld from the coefficient calculation. Its first result was zero. The second direction was checked afterward and is labeled separately. For the original direction the code compares the momentum formula against the velocity expression for the same standard retarded field. This checks the algebra. It is not an independent observation or a microscopic wave-propagation simulation.

## 8 · The scale obstruction

For the clock in section 2 the spherical calibration becomes
$$
\boxed{G_*=\frac{h}{2\varepsilon_0}=\frac{h\tau}{2\pi\hbar}.}
$$
The factor is nonzero at finite positive scales under the stated unit-strength, equal-time, single-port assumptions. A gain multiplier or a different clock changes it. The half-difference, shared kinetic symbol, common energy calibration and geometric ruler are all consequential.

Now set $\tau=h$ in units with light speed one. Under physical refinement $h\mapsto h/2$, this law gives $G_*\mapsto G_*/4$. A fixed finite number of these readers with bounded gains cannot maintain a nonzero limiting coupling under that refinement. Making the packet count grow does not change this ratio. The previous radial simulation set the unit packet energy proportional to $h$, whereas this clock sets it proportional to $1/h$. They are different scaling prescriptions.

Two distinct questions follow. At fixed microscopic spacing one can test a large-distance approximation with $R/h$ large. Shrinking a physical cutoff with a fixed nonzero coupling instead requires another mechanism. With the same clock an effective dimensionless multiplier would have to grow like $h^{-2}$. The table having $n^2$ addresses does not supply that multiplier because the current response takes a mean. No independent mechanism selecting the physical length, energy scale or amplification has been found in this calculation.

**The next discriminating measurement** would use two independently timed exchange implementations with the same endpoint swap and distinct phase windings. Hold the aperture and port gain fixed. Measure the phase energy and the probe shift separately. The endpoint-only probe predicts identical shifts even where the clock energies differ. A genuine universal energy response must either exclude the extra winding dynamically or respond to it. This is a failure test for the proposed clock identification.

## 9 · What was checked

* [Frozen inputs and rules](protocol.md) and the [separate clock plan](clock-protocol.md) have local SHA-256 records. They describe known-target consistency tests. These local hashes do not constitute an external preregistration.
* [Collision.lean](Collision.lean) proves common slopes from the vanishing weighted collision vector for arbitrary positive arguments. [Readers.lean](Readers.lean) propagates a calibration with additional reciprocity. [Micro.lean](Micro.lean) uses [Port.lean](upstream/Port.lean) and v6 matrices. [Meter.lean](Meter.lean) checks the projector and determinant identities, the affine bias argument and scalar bounds. These are the formalized parts. The tensor derivatives, continuum argument, sign support proof and gravitational interpretations are paper arguments.
* [experiment.py](experiment.py) emits the coefficient data. [verify.py](verify.py) checks the ranks and residuals, using exact rational linear algebra. [clock.py](clock.py) constructs the two readings independently from the same permutations. [followup.py](followup.py) checks the nonzero minors and the second view of D.
* Run `zsh replay.zsh /path/to/obelisk-v6` with built Lean 4.36.0 dependencies, Python 3 and SymPy 1.14.0. The program compiles into a temporary directory, compares axiom logs, reproduces [measurements.json](measurements.json), then runs the exact checks. [Saved replay](checks.txt). The frozen files in `upstream/` come from the sibling `gravity-cells` session. The live Obelisk checkout and those sibling studies were left unchanged.

**Scope.** The reversible flag construction realizes the chosen energy counts. It still supplies the channel momenta and collision rates. A complete recovery would need to derive and transport the same stress from the microscopic dynamics, establish the common spacetime and its response, fix the physical normalization, and pass a measurement not used to select those rules.

