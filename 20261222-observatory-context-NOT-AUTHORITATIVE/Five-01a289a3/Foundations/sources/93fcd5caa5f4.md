# How long must a record live?

**Obelisk · Gravity 03 · 11 December 2026**  
[Interactive experiment](Experiment.html) · [Initial test plan](protocol.md) · [Replay log](checks.txt)

The previous exchange model lost its gravitational coupling as the cells shrank. **A record that evolves in step with its source keeps the coupling finite.** The cost is a physical recording time $T$, an additional comparison register and a rule for carrying its history. All three enter here as hypotheses.

There is a stringent test of the history rule. Describe the same light pulse once as a packet of energy $2E$ and once as two co-located packets of energy $E$. Suppose an isolated packet starts blank, has only its null momentum to specify its delay law, and the record is a positive, causal, Lorentz-covariant response. By the time the two smaller records have finished, the single record has formed **at most one quarter** of the response. This conflicts with the requirement that the division into packets be invisible. The discrepancy concerns this model of a record. There is no measurement of gravity here.

| What changes | What follows |
| --- | --- |
| The source and comparison registers have matched clocks | The accumulated strength equals $m^2$ times the one-tick strength on every input state. |
| Each tick has a fixed norm budget | This is the maximum. A blank record needs time to reach it. |
| A collision transports the old comparisons isometrically | The record can keep its age through a change of channel. |
| A single fixed finite convolution is used for all stress tensors | Exact Lorentz covariance and unit total response force zero delay. |
| Each light packet gets its own covariant clock | With only its momentum as input, the packet division becomes detectable. |

Sections 1–4 cover the meter and its controls. Sections 5–6 establish the cost of forgetting. Sections 7–8 test two ways to assign a spacetime delay. The calculations separate a meter reading, a proposed source law and the assumptions that would make a metric respond to that source.

## 1 · What has to survive refinement?

In [Gravity 02, section 8](../gravity-collisions/Report.html#s8), a single comparison of a marked exchange gave $G_*=h^2/(2\pi\hbar)$ with cell length $h$ and tick duration $h$ in units with light speed one. Here is the dependence on the physical assumptions.

An involutive permutation $U_j$ has orthogonal odd projector $P_j=(I-U_j)/2$. Set $K=\sum_j P_j$. Give each odd part a half-turn and each even part zero phase in one isolated tick. Add their infinitesimal generators. The resulting simultaneous Hamiltonian and its energy in state $\rho$ are
$$
\mathcal H_{\rm src}=\frac{\pi\hbar}{h}K,\qquad
E=\frac{\pi\hbar}{h}\langle K\rangle,\qquad
\langle K\rangle=\operatorname{tr}(\rho K).
$$
Choosing that phase history is consequential. The same endpoint swap admits extra windings.

The previous two-component port uses $N=\left(\begin{smallmatrix}0&1\\0&0\end{smallmatrix}\right)$, so $N^2=0$. For a Hermitian coefficient matrix $H$ with $H_{22}=b$, the centered coefficient response $H+\beta NHN^\dagger$ changes the determinant by $\beta b^2$. Average the coefficients before taking this determinant. Adopt the [earlier radial prescription](../gravity-cells/field.md) with one coincidence per row of $n$ labels, radius $R=hn$, and metric coefficient $u=\beta/n$. **Identifying** $Ru=2G_*E$ then gives
$$
G_*=\frac{h\beta}{2E},\qquad
g=\frac{2\pi\hbar G_*}{T^2}=\frac{\beta}{m^2\langle K\rangle},\qquad T=mh.
$$
The ratio assumes positive source energy. The input is one persistent source, with one parallel comparison per tick for $m$ ticks. Hold $T$ fixed as $h$ decreases. A single observation gives $g=1/m^2$. Independent observations with fresh signs give $g=1/m$. The goal is $g=1$.

Simply grouping the old single-tick observations cannot supply the missing factor. For $A_s=\sum_j s_jP_j$ with centered pairwise uncorrelated signs, $\mathbb E A_s^2=K$. Partition the observations by any label $Y$. The mean determinant response divided by $b^2$ after taking conditional coefficient means is
$$
\langle K\rangle-\mathbb E\!\left[\operatorname{tr}(\rho\,\mathbb E[A_s\mid Y])^2\right]\le\langle K\rangle.
$$
The square here is the square of the scalar trace. A different operation is required.

## 2 · A clock for the differences

Stack the comparisons vertically. The direct sum gives distinct exchange labels orthogonal places to write.
$$
C\psi=\bigoplus_j P_j\psi,\qquad
C^\dagger C=K,\qquad L=CC^\dagger,\qquad LC=CK.
$$
Use $\pi\hbar L/h$ as the comparison Hamiltonian. Then $U=e^{-i\pi K}$ and $V=e^{-i\pi L}$ satisfy $VC=CU$, by the power series. Comparing after the source has moved gives exactly the same vector as moving the old comparison forward. No commutativity of the $P_j$ is needed.

**How much of the extra clock is fixed?** Demand the matching for all real durations. Differentiating at zero forces $LC=CK$, so $L$ agrees with $CC^\dagger$ on the image of $C$. This fixes the active part. A Hermitian generator is free on the orthogonal complement. Matching at a single tick allows additional phase windings. The smallest possible register dimension for a factor with $C^\dagger C=K$ is $\operatorname{rank}K$, by the equality of kernels and restriction to the image.

Define the Hermitian block operator
$$
Q=\begin{pmatrix}0&C^\dagger\\ C&0\end{pmatrix},\qquad
Q^2=K\oplus L,\qquad D=e^{-i\pi Q^2}=U\oplus V .
$$
This square is familiar from incidence operators in [higher-order signal processing with the Dirac operator](https://arxiv.org/pdf/2212.10196#page=2). Here it supplies a testable choice of how to evolve the comparison in the Obelisk port.

**Proposed interaction.** Apply $W=I+N\otimes Q$ by congruence to the coefficient matrix, interleaved with the joint tick $I\otimes D$. Since $Q$ commutes with $D$ and $N^2=0$, the $m$ steps reduce to a free evolution times $I+mN\otimes Q$. Start with $H\otimes I$. The free evolution cancels in the congruence. Compress the joint register to the source block. The terms linear in $Q$ vanish and the quadratic term compresses to $K$. Thus the full output before taking the source expectation is
$$
H\otimes I_{\rm src}+m^2 NHN^\dagger\otimes K.
$$
It follows for every pure or mixed state that
$$
\boxed{\beta=m^2\langle K\rangle,\qquad G_*=\frac{T^2}{2\pi\hbar}.}
$$
The meter uses the same odd comparisons as the clock, with their multiplicities. It receives no scalar energy label. This is an algebraic coefficient transformation. The shear $W$ is nonunitary, and the calculation supplies neither a quantum measurement apparatus nor its energy cost.

An equivalent accumulation rule starts with $B_0=0$ and updates
$$
B_{k+1}=VB_k+CU^{k+1},\qquad B_m=mV^m C=mCU^m,\qquad B_m^\dagger B_m=m^2K.
$$
The first equality for $B_m$ follows by induction from $VC=CU$. A midpoint reversal of the accumulated comparison makes the two halves cancel exactly while the source keeps evolving. Equivalently, change $Q$ to $-Q$ for the second half. The free generator $Q^2$ is unchanged. **The response therefore depends on how the meter handles history even at identical energy.**

### What was paid for?

Transport each tick's contribution to the final register, calling it $x_j$. Impose $\|x_j\|\le d$ where $d^2=\langle K\rangle$. The proposed clock satisfies this bound with equality. A mixed input can use $C\sqrt{\rho}$ with the Hilbert–Schmidt norm. The triangle inequality gives
$$
\left\|\sum_{j=1}^m x_j\right\|^2\le m^2d^2 .
$$
For equal norms the deficit is exactly $\sum_{i<j}\|x_i-x_j\|^2$. A matched clock attains the maximum by alignment. This is a bound on additive amplitudes with the stated norm budget. It excludes arbitrary amplification. If each tick instead consumes a distinct source of the same energy, the denominator grows by $m$ and the maximum normalized coupling falls to $1/m$.

The comparison Hamiltonian contains blocks $P_iP_j$. Even exchanges on disjoint factors can give nonzero blocks. Locality and the physical availability of the matching evolution are open. With an independent tick duration $\tau$ the calibration would be $G_*=(h/\tau)T^2/(2\pi\hbar)$ with $T=m\tau$. The normalization is sensitive to the clock.


## 3 · Can a simpler sign rule do the same job?

The old meter writes the signed projectors on the source itself. Holding the signs fixed across time works when every comparison commutes with the clock. It fails as a common calibration on the two nontrivial levels of the four flags. For $\lambda=1\pm1/\sqrt2$, the fraction of the matched strength with independently chosen, time-persistent signs is
$$
\frac{\lambda}{2}+\left(1-\frac{\lambda}{2}\right)
\left|\frac{\sin(m\pi/\sqrt2)}{m\sin(\pi/\sqrt2)}\right|^2.
$$
At sixteen ticks the two fractions are 0.150106 and 0.854181. The next result covers a wider family of sign rules.

### Sharp bound for a sign law independent of the overlap

Take two rank-one projectors $P,R$ on their two-dimensional span with absolute vector overlap $0<c<1$. Let $K=P+R$, $D_0=P-R$. In the eigenbasis of $K$ the two eigenvalues are $\lambda_\pm=1\pm c$. The diagonal entries of $D_0$ vanish since $KD_0+D_0K=2D_0$, and $D_0^2=2K-K^2=(1-c^2)I$. Its off-diagonal magnitude is $\sqrt{1-c^2}$.

Allow arbitrary temporal and cross-projector correlations of centered signs. Require the **same** distribution on sign histories for every overlap. For $0\le t<m$, put $x_t=(s_{P,t}+s_{R,t})/2$ and $y_t=(s_{P,t}-s_{R,t})/2$. Then $x_t^2+y_t^2=1$. Moving each contribution into the clock's interaction picture gives $x_t K+y_t U^{-t}D_0 U^t$. The off-diagonal phases advance by $2\pi c$. With independent time-persistent signs, averaging the squared amplitude gives the geometric sum in the preceding formula.

Now require the mean square operator to equal $\kappa K$ on every input. In the two eigenstates its diagonal entries satisfy
$$
\lambda_\pm^2 A+(1-c^2)B(c)=\kappa\lambda_\pm,\qquad
A=\mathbb E\left(\sum_t x_t\right)^2,\quad
B(c)=\mathbb E\left|\sum_t y_t e^{2\pi ict}\right|^2 .
$$
Subtract to get $A=\kappa/2$. Substitution gives $B(c)=\kappa/2$ for every overlap. Integrate $c$ from zero to one. Fourier orthogonality gives $\sum_t\mathbb E y_t^2=\kappa/2$. Cauchy–Schwarz now gives
$$
\frac{\kappa}{2}\le m\sum_t\mathbb E x_t^2=m(m-\kappa/2),\qquad
\boxed{\kappa\le\frac{2m^2}{m+1}} .
$$
To attain the bound, with probability $1/(m+1)$ choose one fair common sign for both projectors at all times. Otherwise choose fresh fair opposite signs at each tick. The mean square is
$$
\frac{m^2 K^2+m^2(2K-K^2)}{m+1}=\frac{2m^2}{m+1}K.
$$
The best normalized coupling for this class is $2/(m+1)$, which tends to zero. This excludes sign histories selected without knowing the overlap. It leaves open spectrum-dependent schedules, feedback and different interactions. The extra register in section 2 changes the available operations.

## 4 · What survived the tests?

[The matrix calculation](probe.py) rebuilt the flag permutations from the [saved implementation](upstream/backend.py). The clock used the isolated odd eigenspaces. The probe used half-differences of the permutations. The two free evolutions were diagonalized separately. The test compared the entire compressed coefficient matrix for all four real basis elements of the Hermitian port, using operator norm divided by $\max(1,m^2\|K\|)$.

| Source | Source dimension | Auxiliary dimension / active rank | Ticks | Largest reported error |
| --- | ---: | ---: | --- | ---: |
| Four flags | 4 | 8 / 3 | 1, 2, 4, 8, 16 | $5.1\times10^{-15}$ |
| Reserved coupled flags | 16 | 80 / 15 | 3, 7, 12 | $2.0\times10^{-14}$ |
| Three traversals of the first swap, counted separately | 4 | 16 / 3 | 5, 11 | $6.5\times10^{-15}$ |

The reserved case uses $X\otimes I,Z\otimes I,I\otimes X,I\otimes Z,X\otimes Z$ without refitting. Every even midpoint reversal gave zero to the reported precision. An idle comparison register missed by 0.985 on the four flags at sixteen ticks. Fresh signs reproduced $mK$.

**Hidden winding.** Replace one half-turn by three. The endpoint remains $X$, while the dimensionless generator increases by $2P_X$. The endpoint meter misses by operator norm 2. Giving the probe two additional comparison channels for the extra traversals restores exact equality. This requires the extra path information. Endpoint data alone fail the test.

### A family with nonvanishing source energy

[The refinement calculation](scale.py) extends the exchanges to a cycle of $8m$ sites with two alternating matchings. Take $T=1$, $h=1/m$, and $R=4$. Compress each bond comparison to its odd line, $(C\psi)_j=(\psi_j-\psi_{j+1})/\sqrt2$. The sum of the two matching projectors is $C^\dagger C$ with Fourier eigenvalue $\lambda=1-\cos\theta$ where $\theta=2\pi\ell/(8m)$. For square $m$ choose $\ell=\sqrt m$. Then
$$
\frac{E}{\pi\hbar}=m\lambda\longrightarrow\frac{\pi^2}{32},\qquad
u(4)=\frac{m^2\lambda}{4m}\longrightarrow\frac{\pi^2}{128}.
$$

| Ticks | $E/(\pi\hbar)$ | $u(4)$ | Matched $g$ | Fresh $g$ | Single $g$ |
| ---: | ---: | ---: | ---: | ---: | ---: |
| 4 | 0.304482 | 0.076120 | 1 | 0.25 | 0.0625 |
| 16 | 0.307436 | 0.076859 | 1 | 0.0625 | 0.003906 |
| 64 | 0.308177 | 0.077044 | 1 | 0.015625 | 0.000244 |
| 256 | 0.308363 | 0.077091 | 1 | 0.003906 | 0.0000153 |
| 1,024 | 0.308410 | 0.077102 | 1 | 0.000977 | 0.000000954 |

The code applies the swaps and differences directly, then iterates the two mode amplitudes. The apparent survival of energy depends on the input sequence. Its wavelength $8/\sqrt m$ shrinks, and its group speed $\pi\sin\theta$ tends to zero. A fixed Fourier index has vanishing energy. The maximum group speed across modes is $\pi$, above the adopted radial speed 1. This family tests a coefficient ratio. It does not supply relativistic matter or establish a causal lattice.

## 5 · The cost of a blank record

Consider a new source with no stored comparisons. Suppose the target is the maximal response at age $T$. At tick $k\le m$ the norm bound in section 2 allows a fraction at most
$$
F_k\le\frac{k^2}{m^2}.
$$
A pre-existing record, a lower target, a new amplifier or a different definition of strength changes this premise. In particular the bound concerns the meter. To obtain a delay of a physical source one needs an additional release law.

**Positive release hypothesis.** Treat the accumulated fraction as the maximum cumulative amount releasable by that age. Release nonnegative increments with $F_0=0,F_m=1$. For a single impulse, the mean delay obeys
$$
\begin{aligned}
\bar a/h&=\sum_{k=1}^m k(F_k-F_{k-1})=m-\sum_{k=0}^{m-1}F_k\\
&\ge\frac{(m+1)(4m-1)}{6m}.
\end{aligned}
$$
Equality forces saturation at every tick. The unique fastest weights are $(2k-1)/m^2$. Permitting a later finish cannot lower the mean since the cumulative response can never exceed one. In the continuum the earliest density and its mean are
$$
w(a)=\frac{2a}{T^2}\mathbf 1_{[0,T]}(a),\qquad \bar a=\frac{2T}{3}.
$$
For a linear response to unit flux lasting $2T$, put $F(a)=\min(1,\max(0,a/T))^2$. The output at time $a$ is $F(a)-F(a-2T)$. It is $1/4$ halfway through formation, 1 at shutoff and $3/4$ half an interval after shutoff. The integrated flux is conserved. A sinusoid at frequency $1/T$ has amplitude ratio $1/\pi$ by integrating $w(a)e^{-2\pi ia/T}$. The 1,024-tick test gave 0.3183104.

If the derivative of the geometrical mass is set to $G_*(w*\mathrm{flux})$, its response to rapid changes differs from an instantaneous source law at the same ingoing coordinate. This delay is additional to ordinary propagation time. Using a measured value of $G$ to set $T=\sqrt{2\pi\hbar G}$ would calibrate the model. No microscopic prediction of $T$ has been obtained.


## 6 · Transfer the record through a collision

Let $S$ map the incoming source space to the outgoing one. Write $K_i=C_i^\dagger C_i$ and $K_o=C_o^\dagger C_o$. There is an isometry $A$ from the active incoming comparisons into the outgoing comparisons satisfying $A C_i=C_o S$ **if and only if**
$$
S^\dagger K_o S=K_i .
$$
Necessity follows by taking the Gram matrix. For sufficiency, define $A(C_i\psi)=C_o S\psi$. The equality shows that every input in $\ker C_i$ maps to zero, so the definition is independent of the representative. The same equality preserves every inner product. Equal energies on a basis alone are insufficient. For example the row $(1,1)$ has unit column norms and kills $(1,-1)$.

If in addition $K_o S=S K_i$, then on the active range
$$
L_o A C_i=C_o K_o S=C_o S K_i=A L_i C_i.
$$
The transported comparison stays synchronized. Applying $A$ to a record of age $k$ gives $k C_o S\psi$ for the current source vector $\psi$. Future comparisons add to that age. The change of channel needs no new observation.

There is a consistency check for two collision histories. For consecutive transfers $A_1,A_2$ one has $A_2 A_1 C_i=C_f S_2 S_1$. The active transfer depends only on the total source map and the two endpoint comparisons. Two histories with the same total source map agree on every mature comparison, even if the intermediate channels differ. A history-dependent effect would need another degree of freedom or a violation of that transfer condition.

[The collision test](carry.py) used the four prepared channels with total four-momentum $(50,30,0,0)$ from [Gravity 02](../gravity-collisions/Report.html). All twelve directed changes between different channels transferred the 50 active slots of the two 40-slot banks at tick 11 of 16. They finished at full strength. Erasing the records gave $25/256$ of the target at the same deadline. A coherent equal-weight superposition across orthogonally labeled routes yielded 31 and 19 units in the two banks. These are constructed transfers with supplied momenta.

**Distinguish time from multiplicity.** Repeated measurements of the same unit should align in time. Two distinct units should contribute additively. With orthogonal labels two unit writes give 2. With one shared label they give 4 or 0 depending on relative sign. The isometry condition is what protects the cross terms on coherent inputs.

### Can an existing record travel forever?

Yes, in the linear coefficient model. Stop writing once the record is mature. For any real amplitude $a\ge0$ form the graph map $J_a\psi=(\psi,a C\psi)$. Then
$$
(K\oplus L)J_a=J_a K,\qquad (S\oplus A)J_{a,i}=J_{a,o} S .
$$
These identities hold for **every** $a$. They compose through any sequence of matched free evolutions and permitted collisions, so a mature record avoids repeated startup delays. The same observation shows why this remedy leaves the normalization undetermined. Its $G_*=h^2 a^2/(2\pi\hbar)$ is free. Neither transport nor conservation chooses $a$ or explains how the record formed.

There is also a distinction between a coefficient and a quantum probability. $J_a^\dagger J_a=I+a^2 K$. Make the graph map an isometry by right multiplication by $(I+a^2 K)^{-1/2}$. The probability operator for finding the state in the record block is then
$$
a^2K(I+a^2K)^{-1}.
$$
It saturates. At $a=1$ the levels 1 and 3 give probabilities $1/2$ and $3/4$. A bare record occupation measurement therefore loses the linear energy reading. [The symbolic check](carry.py) transports a nontrivial graph through a change of register dimension at arbitrary $a$. This calculation rules out that simple identification of the observable. Other observables remain possible.

## 7 · A fixed delay and the choice of frame

A linear release rule suggests convolving the stress tensor with a delayed kernel. Test this in flat spacetime on arbitrary symmetric tensor test fields. Suppose the kernel $M$ is a matrix of finite signed Borel measures, with total mass the identity, and acts by translation-invariant convolution. Require
$$
M(\Lambda A)=D(\Lambda)M(A)D(\Lambda)^{-1},
$$
where $D$ acts on symmetric rank-two tensors and $\Lambda$ ranges over proper orthochronous Lorentz transformations. This is covariance of a single kernel without any extra background field.

**Claim.** These assumptions force $M=\delta_0 I$.

Choose null coordinates $x^\pm=t\pm x$ and a boost multiplying them by 2 and $1/2$ respectively. Its tensor representation is diagonal with weights $2^{w_i}$, $w_i\in\{-2,-1,0,1,2\}$. Every one of the 100 matrix entries therefore transforms with a positive factor $r=2^{w_i-w_j}$. Take any Borel subset of the shell $1\le |x^+|<2$. If its signed mass in this entry is $b$, its forward boosts have masses $br^n$, and its backward boosts have masses $br^{-n}$. Within each sequence the images are disjoint. Finiteness forces both sequences to tend to zero, yet their termwise product is $b^2$. Thus $b=0$.

All subsets of that shell have zero mass. Its dyadic images cover $x^+\ne0$. Repeat for $x^-$, then use boosts along the other two spatial axes. Only the origin remains. Normalization fixes its matrix weight. This proof concerns finite measures. It imposes no such restriction on arbitrary distributions, unbounded Green functions, nonlinear evolution or a law defined only on a restricted input subspace.

### A collective rest clock

Given a fixed future unit timelike vector $u$, the rule
$$
T_{\rm eff}^{ab}(x)=\int_0^T w(a) T^{ab}(x-au)\,da
$$
commutes with flat divergence by differentiation. It transforms covariantly if $u$ transforms as well. For the shared channel momentum, using signature $(-+++)$ gives $u=(5/4,3/4,0,0)$. At a distant observation direction $\mathbf n$, the retarded time $t-\mathbf n\cdot\mathbf x$ shifts on average by $(u^0-\mathbf n\cdot\mathbf u)2T/3$. The means along $+x,-x,+z$ are respectively $T/3,4T/3,5T/6$.

Choosing $u$ from the total momentum of everything in the calculation has a cost. Consider two impulses at the same event with momenta $(5,3,0,0)$ and $(5,-3,0,0)$. The energy-weighted time moment divided by $2T/3$ is $5(5/4)+5(5/4)=25/2$ for separate rest clocks. Combining them into one rest clock gives 10. Merely changing the grouping has changed the prediction. Also, an isolated null momentum has no rest frame.

## 8 · A light pulse exposes the problem

Can each packet carry a delay set by its own momentum? This test allows a different law for every momentum. It goes beyond the fixed kernel of section 7.

Take a future lightlike momentum $p=E(1,1,0,0)$. Let $\mu_p$ be a probability measure for the spacetime displacement between the start of the packet and a unit of released record. Its total strength is proportional to energy, so we compare normalized profiles. The hypotheses are explicit.

1. **Isolation.** The only packet datum affecting the normalized law is $p$. No timelike vector, apparatus, finite width, polarization or inherited record supplies another datum.
2. **Covariance and causality.** $\mu_{\Lambda p}=\Lambda_*\mu_p$ where the star denotes pushing the delay displacements forward. The measure is supported in the closed future cone.
3. **Blank start.** For the reference packet in the laboratory, $F(t)=\mu_p\{z:z^0\le t\}$ obeys $F(T)=1$ and $F(T/2)\le1/4$. The stronger quadratic envelope is used only when indicated. These conditions concern the reference energy only.
4. **Splitting test.** Compare a packet of momentum $2p$ with two co-located, independent packets of momentum $p$. If this division is physically immaterial, the normalized responses must coincide. Normalization cancels the common total energy $2E$.

**Result.** Under the first three assumptions the fourth fails by at least 75 percentage points at time $T$.

### Why the delay has to lie on the ray

Use $v=t+x$, $u=t-x$, and transverse coordinates $y,z$. The Minkowski norm is $-vu+y^2+z^2$. Consider the one-parameter family of null rotations
$$
(v,u,y,z)\longmapsto(v+2by+b^2 u,\ u,\ y+bu,\ z).
$$
These transformations preserve the norm, lie in the connected Lorentz group and fix $p$. They therefore preserve $\mu_p$. Where $u\ne0$, the ratio $y/u$ translates by $b$. The strips $n\le y/u<n+1$ for integers $n$ are disjoint, have equal mass and cover the region $u\ne0$. A probability measure forces their total mass to zero. On $u=0$, causality forces $y=z=0$ and $t=x\ge0$. The only displacements left are nonnegative multiples of the light momentum.

### Why the gap is sharp

Let $B$ be the axial boost with $(t,x)\mapsto((5t+3x)/4,(3t+5x)/4)$. It sends $p$ to $2p$. On the ray just found it doubles every time coordinate. Covariance then gives
$$
F_{2p}(t)=F_p(t/2),\qquad
F_{\rm split}(T)-F_{2p}(T)=1-F_p(T/2)\ge\frac34 .
$$
For $k$ co-located packets compared to one of momentum $kp$, use an axial boost multiplying the ray by $k$. Under the full quadratic envelope the gap at $T$ is at least $1-1/k^2$. This also exposes why one universal laboratory duration for all light energies would conflict with the isolated covariant law.

The bound is attained by $F_p(t)=\min(1,\max(0,t/T))^2$ on the ray. Up to $T$ the doubled-energy density is a quarter of the original density. After $T$ only the doubled-energy law has weight, until $2T$. Thus the total variation distance $\sup_A|\mu_p(A)-\mu_{2p}(A)|$ is exactly $3/4$. [The discrete tests](ray.py) attain the same distance at twelve even window sizes through 1,024. For exact splitting invariance alone, $F_p(t)=F_p(t/2)$ iterated to zero would force the whole record to be instantaneous.

These are events in the proposed release profile. The calculation does not establish that a distant gravitational detector can measure those events. It also does not assume that one physical photon and two physical photons are identical quantum states. The test asks whether a source intended to depend only on an additive null energy flux can distinguish different subdivisions of that flux.

### A weaker symmetry already suffices

Drop the null rotations and retain only the doubling boost with $\mu_{2p}=B_*\mu_p$. Put $d=\sup_A|\mu_p(A)-(B_*\mu_p)(A)|$. Each of the twice-boosted laws in the forward and backward directions has distance at most $2d$ from the original by the triangle inequality and invariance under a common invertible change of variables. Each therefore puts at most $2d$ beyond $T$.

The two transformed times are $(17t+15x)/8$ and $(17t-15x)/8$. If $t>T/2$, at least one exceeds $T$. At least $3/4$ of the original mass lies in this late set. Hence
$$
3/4\le 2d+2d,\qquad d\ge 3/16 .
$$
[The rational examples](split.py) include a transverse orbit of four points with times $T,2T/3,2T/3,T$. Giving each mass $3/16$ and placing $1/4$ at the origin attains $3/16$ under the half-time constraint alone. That atom violates the full blank-start envelope. The instantaneous control has zero discrepancy and also fails the blank-start condition.

**Implication for Obelisk.** A history that survives a collision can bypass repeated formation. Starting every freely propagating light packet from an empty record is incompatible with the joint requirements above. The distinction between an inherited history and a fresh measurement has a quantitative consequence.


## 9 · Evidence and open questions

The [initial protocol](protocol.md) fixes the matrix, refinement and time tests. The [axial boost follow-up](split-plan.md) and [isolated ray follow-up](ray-plan.md) record later predictions separately. Their checksums are local records of the inputs. The sign optimum, collision transport theorem, stationary graph and fixed convolution argument are follow-up analyses. All the experiments have known mathematical targets. There is no observational fit or external preregistration.

| Proof file | Checked in Lean | Assumptions or steps left outside |
| --- | --- | --- |
| [Partner](Partner.lean) | Factorization, active range, accumulated powers, gain and reversal | Pass from generators to exponentials, identify the port and clocks |
| [Budget](Budget.lean) | Norm bound, quadratic fraction and scale inequality | Physical query budget and link to the metric |
| [Lag](Lag.lean) | Discrete minimum mean delay and equality case | Interpreting increments as a physical release rule |
| [Boost](Boost.lean) | Vanishing of a signed measure component on disjoint reciprocal orbits | Null-coordinate shell geometry and tensor action |
| [Split](Split.lean) | Double boosts, finite weighted union bound, $3/16$ arithmetic | Total variation triangle estimate and general measure extension |
| [Ray](Ray.lean) | Finite-measure strip argument under the stated rotation action, half-time arithmetic | Lorentz identification, causal cone restriction and comparison of profiles |

[Full verification log](checks.txt) · [Comparison controls](rivals.py) · [Replay script](replay.zsh) · [Package checksums](SHA256SUMS.txt)

Run `zsh replay.zsh /path/to/obelisk-v6` with the built Lean 4.36.0 dependencies. Set `LEAN_BIN` if the toolchain is elsewhere. The saved run used Python 3.9, NumPy 2.0.2, SciPy 1.13.1 and SymPy 1.14.0. The script verifies the input hashes, compiles six proofs with warnings treated as errors, compares axiom reports, then runs six Python checks. The archived copies of the clock, emitter and flag backend are the inputs from Gravity 02. Links to the two earlier studies point to sibling folders. The present derivation and interactive page include the needed definitions.

**What remains to recover gravity?** The next physical question is which microscopic quantity carries a mature record through a real interaction. A candidate must preserve the full comparison inner products, explain the initial scale, and yield an independently measurable linear response to energy. It must give the same source under arbitrary subdivision of a null flux or identify physical data that distinguish the preparations. A derivation of a common causal geometry, locally conserved stress, nonlinear gravitational dynamics and a successful independent prediction remains open. A finite coefficient in the adopted radial prescription settles only one part of that problem.

