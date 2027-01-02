# What would turn the scan into a physical law?

Read [the construction and sharp detector tests](CROSSINGS.md) first. All results here are conditional. No state, clock, null ray, temperature or spatial area occurs in the two-item comparison table.

## 1 · Positivity, boosts and a representation obstruction

In the December constitutive model $\alpha I+\lambda J_-$ the split energy is $\lambda\sum F_i^2/2$. Write $P_\pm=(F_0\pm F_4)^2+(F_1\mp F_3)^2$, $P_0=F_2^2+F_5^2$. Four times the boosted energy is $\lambda(a^2P_++a^{-2}P_-+2P_0)$, $a>0$. Expansion proves the sign test. Strict positivity on every nonzero field chooses $\lambda>0$ within this ansatz. It makes both null forms nonnegative. A choice of time direction, the constitutive ansatz, and the physical energy sign are inputs. This is a statement about quadratic forms. It supplies no positive-frequency quantization.

**Test of the missing representation.** If a unitary boost $V(t)$ scales a bounded nonzero null translation generator $P$ by $e^t$, the norm would obey $\|P\|=e^t\|P\|$. In fact
$$
\|V(t)PV(t)^*-e^tP\|\ \ge |e^t-1|\|P\|
$$
with equality for the identity. Thus no finite nontrivial cell, even a growing sequence in global relative operator norm at fixed nonzero rapidity, carries this covariance. Spectral cutoffs require a weaker topology or restricted tests. A positive matrix alone does not help. The classical scaling of a form under a nonunitary change of variables avoids the obstruction.

For comparison, assume a standard von Neumann algebra with cyclic separating vector, a strongly continuous nontrivial positive-generator translation group fixing the vector and mapping the algebra into itself under conjugation for positive translations. [Borchers](https://doi.org/10.1007/BF02099011) gives modular rescaling $a\mapsto e^{-2\pi t}a$ in this orientation. If the modular group is geometrically a boost rescaling that same group by $e^{-\beta t}$, then $\beta=2\pi$. Otherwise equality for all real $a$ would make every translation trivial. This fixes a coefficient on translations. Operators in their commutant need not be identified. The [Bisognano–Wichmann scalar-field result](https://doi.org/10.1063/1.522605) uses a relativistic local field vacuum and wedge algebra. A finite cell needs a state-preserving restriction intertwining the boost dynamics, e.g. an invariant matrix subalgebra with that restricted KMS state. An arbitrary partial trace has no such guarantee. Neither result is proved here or derived from $\lambda$.

**Weakest finite test for a specified generator.** On fixed support $S$ take a faithful normalized matrix $\rho$, compressed dimensionless boost $H$, $K=-\log\rho$. Against *all* Hermitian trace-zero variations on $S$, the first-law coefficient is $\beta$ iff $K-\beta H$ is scalar on $S$, equivalently $\rho=e^{-\beta H}/Z$ there. Proof follows by testing diagonal differences and real and imaginary off-diagonal units. On a smaller real tangent space $V$ the exact requirement is only $K-\beta H\perp V$ under the trace pairing. A nonzero energy direction is needed to identify $\beta$. At unit gap $H=\operatorname{diag}(0,1)$ and ground weight $p$, $\beta=\log(p/(1-p))$. Purifications $\sqrt p|00\rangle+\sqrt{1-p}|11\rangle$ have swap symmetry and opposite time phases for all $p$. The same scan with $p=1/2$ or $p=e^{2\pi}/(1+e^{2\pi})$ gives different answers. Bell factors have flat support. The finite BW odds are an added state condition. A boost reflection convention alone cannot select them.

## 2 · Exactly which first law?

For a trace-one differentiable path $\rho_s$ contained in the same support near zero, use nats $s(\rho)=-\mathrm{Tr}\rho\log\rho$. The exact identity
$$
\Delta s=\mathrm{Tr}((\rho_s-\rho)K)-D(\rho_s\Vert\rho)
$$
follows by subtraction. Differentiating the trace of $-x\log x$ inside the positive support gives $\dot s=\mathrm{Tr}\dot\rho K$ (in an eigenbasis only the diagonal of the first differential enters, and the trace derivative vanishes). For the line $\rho+tX$ with $\lambda_{\min}(\rho|_S)=p_*>0$, $|t|\|X\|\le p_*/2$, the remainder is between zero and $t^2\mathrm{Tr}(X^2)/p_*$. Indeed the Hessian of negative entropy on the path pairs $X$ with the differential of log, whose divided differences are positive and bounded by $2/p_*$. Integrate twice. Uniform estimates across changing supports need uniform control of this constant or a substitute. If a pure state leaks to $(1-t,t)$, the right entropy slope diverges. Leakage $t^2$ can instead have zero slope. Support preservation is the domain guaranteed here, not necessary for every isolated finite derivative.

An independent **matter** state on that support with fixed energy operator $E_*H$ has $\delta Q=E_* \mathrm{Tr}H\delta\rho$ for state changes at fixed Hamiltonian, and $k_B\delta s=\delta Q/T$ at $T=E_*/(k_B\beta)$ for $\beta>0$. Calling this heat presupposes the specified exchange channel. Hamiltonian driving adds a separate work term $\mathrm{Tr}\rho\,\delta(E_*H)$. Generalized stationarity is precisely
$$
\eta_A\delta A=-\beta\,\delta Q/E_* .
$$
Here $\eta_A$ is in nats per area. For $\beta=0$ it forces $\delta A=0$ if $\eta_A>0$. On any fixed positive support with a nonzero energy tangent and $\beta\ne0$, **every** finite prescribed area slope can be matched locally by scaling that tangent. Thus matching one slope by fitting the perturbation is empty as a dynamical test. With tangent speed $\|X\|_1\le b$ and unrestricted fixed-support perturbations the sharp attainable range is $|\eta_A\dot A|\le |\beta| b\,\mathrm{diam}(H)/2$ for stationarity. Subtract the spectral midpoint and use trace duality. Opposite projectors on extreme levels scaled by $b/2$ attain it. A small two-sided interval exists by faithfulness.

**Refinement conflict.** For the Bell implementation a single crossing pair contributes $\ln2$. Area calibration $A=A_*K/n^2$ is a choice of physical patch, or a density after division by $n^2$. Using total entropy gives $\eta_n=n^2\ln2/A_*$. One cannot simultaneously keep a nonzero limiting patch, a fixed finite area coefficient and one full physical bit per finer split pair. Counting per unit $n^2$ gives $\eta_A=\ln2/A_*$ for the normalized ledger only. Alternatives require a changing effective entropy per pair, a cutoff, a subtraction with controlled variations, or growing physical patches. Do not add the Bell entropy to itself as matter. No price, clock or $G$ follows from the change of units.

## 3 · Work, acknowledgment and duration

Import the [paid antipodal construction](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8847a908134504cc344090387808b05e0b66a45e/new/paid-return/Transfer.md) **only** under its six addressed rays, protected nonconsuming references until last use, prepared live radius above $1/8$, reliable cap comparison, known phase, admitted grade damage/repair, independent product gain $[.995,1.005]$ and no unavailable requests. Two permanent rail operands are sufficient and necessary in the cited pure-product adversary class (necessity includes the zero-loss execution). No translation between that rail product and F19 is built into either calculus.

Add a serial adapter, one successful request per positive passage. The controller must issue it, distinguish genuine overflow from outage, bind the response to that request and verify the grade and both slot updates before advancing the scan. Under this assumption an acknowledged return needs two successful requests. A fabricated success and actual success with identical journal entries are a collision for any journal-only monitor. For a specified binary delivered/missed fault, one independently reliable success flag per attempted update separates the two cases. Verifying arbitrary wrong grades needs more. A missing high cannot serve as evidence of overflow. Stopping forever remains possible without a progress contract.

For each interval from a successful live product to a candidate, including tail and refusals, let attenuation be $\exp[-D]$ with
$$
D=\sum_i d_i+\int\gamma(t)\,dt,\qquad d_i\ge0,\quad\gamma\ge0 .
$$
Protected reference gains remain as in the peer proof. If **every** such prefix has
$$
D\le D_0=-447\ln(0.9999)
$$
then the transfer proof applies verbatim. Bilinearity gives effective live gain at least $.995e^{-D_0}>.95$ for every candidate relative to the previous successful radius. The replay checks the high and low inequalities with the narrower reference bounds. Hence $R>1/8$ on success and $R>e^{-D_0}/8>.119$ between them. This is sufficient, not an optimal threshold. For at most 447 transactions (400 rail, 39 repair, 8 journal/meter), $d_i\le d$ and constant upper rate $\gamma>0$, the allowed total time is $(D_0-447d)/\gamma$ if nonnegative, **including** idle time and any extra observation overhead with its own losses debited. The full 100 ppm per transaction uses up this conservative allowance. Arbitrarily long waits at a strictly positive lower rate destroy any positive all-cut floor even with flawless bookkeeping.

Let $M=3B_n$. With the startup stock 51 attempts plus 8, the peer service reserves at most $59+447M$ transactions assuming the stated initial payload, phase and functioning equipment. This excludes provision of those inputs. Record actual trial count $C$, metered work $W_{\rm in}=W_{\rm setup}+\sum_{i=1}^C w_i+W_{\rm extra}$, elapsed seconds $t_{\rm setup}+\sum\tau_i+t_{\rm idle}+t_{\rm extra}$. Extra includes preparing the payload, protected storage, scan/drive, comparisons and authentication outside the peer entries, independent specimens, transport control, calibration, readout, processing, restoration and reset. Count any overlap only once. With $0<w_-\le w_i\le w_+$ in joules and nonnegative extras, $M w_-\le W_{\rm in}\le W_{\rm setup}+(59+447M)w_++W_{\rm extra}$, and similarly for positive serial duration bounds. Equalities between counts, watts, heat and information have not been used. No cross-platform speed or thermodynamic benchmark is implied.

**Finite-resource converse.** At fixed minimum joules per accepted request and scan budget $W$, $n(n-1)\le 2W/(3w_-)$ is necessary. Even a perfect simulator computing the polynomial at constant arithmetic cost has not executed this scan. A fixed-patch sequence with bounded work therefore needs vanishing mean charge per passage, a different act model or unbounded budget. A serial instrument with a fixed exposure time has the corresponding duration obstruction. Independent preparations at successive resolutions are assumed. No autonomous refinement is implied.

## 4 · Conditional null response and a falsifiable calibration

Take the continuum cut $A=A_*q(x)$, $x=1/2+\ell/L$ in a local patch, $A_*>0$ in m², $L>0$ in m. Here $\ell$ is a flat null length parameter with $x^0=ct$ and a fixed normalization of $k=dx^\mu/d\ell$. Assume a four-dimensional conformally flat metric $g=\eta/f^2$, transverse element $A=A_{\rm ref}f^{-2}$ and a stationary cut $A'=0$. These are additional geometric identifications. Primes here denote length derivatives. Then $f'=0$, $-A''/A=2f''/f$. For completeness the connection of $e^{2\omega}\eta$ is $\Gamma^a_{bc}=\delta^a_b\omega_c+\delta^a_c\omega_b-\eta_{bc}\omega^a$. Contracting the derivative terms of Ricci with constant null $k$ gives $-2\omega''$ and the quadratic terms $2(\omega')^2$, hence $R_{kk}=2f''/f$ for $\omega=-\ln f$. A metric-affine parameter with $ds/d\ell=f^{-2}$ rescales both stationary second derivatives and the stress contraction by $f^4$.

First-law stationarity in a state parameter **does not** imply a second derivative in length. A sufficient additional bridge is to identify a one-sided slab parameter $z=\ell^2/2$ and impose stationarity to first order in $z$, with boost heat moment
$$
\Delta\langle H\rangle=\frac{1}{\hbar c}\int_0^\ell s\,T_{kk}(s) A(s)\,ds+o(\ell^2).
$$
Require continuity at zero, a fixed-support state differentiable in $z$, and no other entropy flux at this order. Then $\delta A/\delta z=A''(0)$ and $\delta\langle H\rangle/\delta z=T_{kk}(0) A(0)/(\hbar c)$. Thus at $\beta=2\pi$ the resulting pointwise condition is exactly
$$
-\eta_A A''=\frac{2\pi}{\hbar c} T_{kk}A,\qquad
f''=\frac{\pi}{\eta_A\hbar c}T_{kk}f.
$$
Conversely the same local equation and moment give stationarity to that order. At other $\beta$ replace $2\pi$ by $\beta$. With the extra convention $\eta_A=c^3/(4G\hbar)$ this reads $f''=(4\pi G/c^4)T_{kk}f$. Only a stationary cut is tested. Off it the term $6(f'/f)^2$ in $A''/A$ cannot be dropped. Requiring the same fixed scan to be stationary everywhere would make it constant. There is no field equation for all directions or choice of cosmological constant here.

**Instrument test.** In addition to the serial adapter assume an independent, calibrated differential current experiment of `4 of [Crossings](CROSSINGS.md). A unit of *normalized transported amount* carries $\epsilon$ joules, one generator parameter unit takes $\tau$ seconds, and the specified device couples the contrast power $P=(\epsilon/\tau)J$ to this stress by $P=cT_{kk}A$. This last conversion depends on the detector and normalization of the null vector. It is a testable constitutive input, not a universal stress formula. At the central cut $A=A_*/4$, $A''=-2A_*/L^2$, $R_{kk}=8/L^2$. With $g$ now denoting the mirror strength, positive $\epsilon,\tau$, the joint requirement is **if and only if**
$$
P=P_{\rm req}=\frac{\eta_A\hbar c^2 A_*}{\pi L^2},\qquad
\frac{\epsilon g}{8\tau}=P_{\rm req}
$$
for the cone and BW normalization. The flat control needs $\epsilon g/(4\tau)$ instead. For a full-rank two-level matter state the required moment can actually be implemented mathematically by increasing the excited weight by $z P_{\rm req}/(\hbar c^2)$ at unit gap, small enough to stay positive. With the speed cap above, feasibility additionally requires $P_{\rm req}/(\hbar c^2)\le b/2$ at unit gap. The maximally mixed Bell state cannot do this at BW temperature.

At finite even $n$ measure $P_3$ using the same width for both channels. Ideally $\widehat J=g(1/8-h^2/6)$ and $-\widehat A''=2A_*/L^2$. For raw count uncertainty $E$ and normalized current errors at most $\xi$ per node, the measured residual
$$
\widehat{\mathcal R}=-\eta_A\widehat A''-2\pi\widehat P/(\hbar c^2)
$$
differs from its limit by at most
$$
\frac{4\eta_A A_* E}{L^2}+
\frac{2\pi\epsilon}{\tau\hbar c^2}(\xi+|g|h^2/6).
$$
Use the widened count bound for degraded receipts, keeping the current detector fixed. Independent power-meter uncertainty adds $2\pi\delta P/(\hbar c^2)$. A residual outside the interval rejects the *joint* assumptions. An interval containing zero does not identify the mechanism. For a sustained powered instrument operating over duration $t$, with no unmetered energy source, energy conservation also requires $P_{\rm req}t\le W_{\rm in}+E_{\rm stored,available}$ for that channel if unidirectional and constant. The instantaneous generator contrast alone is not sustained output. Storage depletion, reverse flows and dissipation require separate measurements.

**Independence certificates.** The same F19 log allows $g=0$ and $g>0$ (stationary curvature fixed), different cell odds, and arbitrary $(A_*,L,\epsilon,\tau)$, even after fixing $\lambda>0$. At fixed $A_*$, doubling $L$ quarters the required power without altering the log or the dimensionless rate. A meter of the single ratio $\pi\epsilon g L^2/(8\tau\eta_A\hbar c^2 A_*)$ distinguishes compatibility in this family, not the separate constants. For a binary yes/no target its equality-to-one flag is the coarsest supplement by F15. A physical prediction needs independent calibration of the ratio, trusted state and event records, and the local geometric and flux identifications. Tuning the energy conversion after observing curvature is only a definition.
