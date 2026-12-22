Results in brief
Opposition is the one tested mechanism that gives all three L2-L3 regimes and a cycle of its own. The other mechanisms shape where and how the cone cycles, but each needs a partner. All numbers are from the synthetic v2 testbed; the largest energy residual is 9.3e-16.
• Opposition (O1). A second cast with the same optics and the opposite work sign adds a negative feedback circuit. On the cone it gave a deadlock (L2 1.44 to 1.76, net alignment 0.00, L3 zero), an erosion phase (L3 -1.00 at L2 1.44), and an in-phase cycle (period 0.55) with no C1, C2 or budget.
• Pole rivalry (O2). It cannot erode. Without a negative work term, structure falls only by passive decay.
• Spin-1, not Ising. O1 has three node states. L2 is the mean of the squared spin. Net alignment is the mean spin.
• Even moment field. It does not break lock-in. Uneven coalitions shrink or die. Symmetric ones are untouched. No cycle in 13 runs.
• Twisted moment field. It rotates the whole cone in the repo direction. Its Hopf threshold is 5.5 times lower than the local loop's (3.26 against 18.07, both confirmed by simulation). It needs the budget.
• Vertical alignment. A one-sided log-ratio band with a tolerance keeps the apex alive (apex-to-base irradiance 1.06). Raw 2D C1 kills it (0.02). Radial breathing was weak (4%).
• Apex bridge. Lighting the apex band joins four base coalitions into one cluster. Their bridging factor jumps from 0.21 to 1.00 (span form), with no 1/D^2 weight. Under the knit form the apex bridge is a weak link. A single rotating coalition does not gain from it.
• Observables. Three tests separate the mechanisms: the phase between poles, structure loss faster than passive decay, and activation at the trough. L3 alone cannot separate a healthy lock-in from a deadlock.
No governing law is chosen. Section 7.2 lists the evidence for each open decision.
1. What changed since Part 2
I rebuilt the unified model, because I do not have your local script. My numbers agree with yours in kind and differ in value. Compare outcomes between the two, not periods.
Tags: [EL] Established Literature, [FCB] Formal Candidate Bridge, [AB] Analogy / Where It Breaks.
1.1 Correction to Part 2 section 3.6
Your note is correct. The statement "mean departure is blind to rotation" holds only for smooth pulses. The exact rule is this: for four equal sectors, a rotating cycle puts the envelope ripple at the fourth harmonic only. The ripple size depends on pulse sharpness. [FCB]
Source
Pulse shape
Ripple in mean departure
Part 2 side runs
Smooth
0.2% to 1.7%
Part 2 delivered file, S3e and S3f
Sharp
59% and 64%
Part 3 unified cone, rotation
Wide, 8 sectors
2% to 6%
1.2 The rebuilt unified model
One node law covers all runs. Each node has a constructive cast and, when O1 is on, an oppositional cast. [FCB]
\varepsilon\,\dot u_i^{\pm} = -u_i^{\pm} + S\!\Big(\frac{r_i\,(a^{\pm} + w\,\bar E_i^{\pm}) + o_i - \kappa_b B - \theta}{\Delta}\Big), \qquad r_i = e^{-2\kappa d_i}\sum_p K_{ip}\,\rho_{\mathrm{eff},p}
Here r_i is the own-cast return, E-bar is the irradiance in the node's own footprint, o_i holds the odd terms (loop, moment, vertical), and B is four times the area-mean irradiance. The surface has 64 patches. The lattice has 192 sites with uniform density in space.
\partial_t\sigma = k\,(1-\rho_{\mathrm{eff}})\,E^{+} - k_-\,(1-\rho_{\mathrm{eff}})\,E^{-}\,\sigma - \sigma + D_\sigma\,\Delta_{\partial A}\,\sigma
1.3 Where my rebuild agrees with your local runs, and where it differs
Your local result
My rebuild
Status
Raw 2D C1 kills the apex
Apex-to-base irradiance 0.02
Agrees
Raw 2D C1 can collapse the whole cone
Collapse with budget 0.3, and with the rotating baseline
Agrees
Rotation order 0, 270, 180, 90 with quarter-cycle leads
Leads 0.00, 0.25, 0.50, 0.75 in all rotating runs
Agrees
High gain: loop + budget freezes without C1; C1 unlocks rotation
Loop + budget 0.3 rotates without C1. Loop + budget 0.2 freezes all-on.
Differs. The freeze-to-rotate boundary is a budget value between 0.2 and 0.3 in my rebuild.
Period 0.97
Period 4.55 at the baseline
Differs. Scales are not matched.
Low gain (a = 1.0, w = 0.5) rotates
Collapses. The threshold 1.2 is out of reach at that gain.
Differs. My threshold is not calibrated to yours.
Addition A does not flatten coalitions
Not rerun. The switch D_u is in the file.
Your result stands.
Unified baseline used below ("CYC"): directed loop 1.0 with budget 0.3, no C1, start from one pole. It rotates with period 4.55.
2. Task 1: opposition and W-082
Opposition needs a second cast with the same optics and the opposite work sign (O1). Pole rivalry (O2) cannot erode structure. O1 adds a negative feedback circuit by itself. It gave a whole-cone cycle with no C1, no C2 and no budget.
2.1 Option O1: same optics, opposite work
The oppositional cast uses the same lattice, the same kernel, the same departure tax and the same reflectance. The surface does not know the sign of a cast. The sign enters in one place only: what absorbed work does to structure. [FCB]
• Activation. L2 counts both casts. An opposer registers in L2 exactly as a supporter does. Apathy is zero cast. This is W-082.
• Return. Opposers get return where structure is strong. Opposition is driven by the salience of A. I call this the reactive reading.
• Work. Absorbed constructive work builds structure. Absorbed oppositional work raises the decay rate of structure.
• Energy. Both casts obey reflected + absorbed = 1 at each patch. Absorbed oppositional work goes to heat, and the structure it removes also goes to heat. No new source appears.
• W-083. All terms are dimensionless. No domain term is used.
L_2 = \frac{M^{+} + M^{-}}{N}, \qquad \mathrm{net} = \frac{M^{+} - M^{-}}{M^{+} + M^{-}}, \qquad G = \Big\langle 1 - \frac{\rho_A(\sigma)}{\rho_{\max}} \Big\rangle_{\partial A}, \qquad L_3 = -\frac{d}{dt}\ln G
L3 is defined here on the structure gap G. Mean departure cannot carry the sign, because both casts sit on the same fixed lattice.
One exact fact limits every L3 reading. On a bounded attractor (a steady state or a cycle) the time-mean of L3 is zero. A lasting sign of L3 is always a transient, a drift, or one phase of a cycle. [FCB]
2.2 Relation to Ising models
Each node has three states: constructive, oppositional, apathetic. This is a spin-1 model, not the binary Ising model. [FCB]
Spin-1 term (Blume-Emery-Griffiths)
Term in O1
Spin S = +1, -1, 0
Constructive, oppositional, apathy
Mean of S squared
L2 (activation)
Mean of S
Net alignment
Bilinear coupling J
Same-sign coalition gain w
Biquadratic coupling K
Shared return from structure: both signs gain from salience
Crystal field
Threshold theta: the cost of leaving apathy
[EL] Blume 1966; Capel 1966; Blume, Emery, Griffiths 1971. [AB] The map breaks in three places: structure is a slow dynamic field, erosion is not reciprocal, and no energy function exists.
2.3 Jacobian sign pattern and eigenvalues
Reduced model for one patch, with constructive activity U, oppositional activity V and structure sigma:
J_{\text{reactive}} \sim \begin{pmatrix} - & - & + \\ - & - & + \\ + & - & - \end{pmatrix}, \qquad J_{\text{weakness-fed}} \sim \begin{pmatrix} - & - & + \\ - & - & - \\ + & - & - \end{pmatrix}
Rows and columns are U, V, sigma. The U-V entries come from the budget and are zero without it. The testbed prints these patterns from finite differences.
• Reactive. V erodes sigma (minus) and sigma raises V (plus). This is a negative two-step circuit. It exists before C1 or C2 is added. Cycles are possible. [FCB, with EL Gouze 1998]
• Weakness-fed. If opposers gain where structure is weak, both links are minus. The circuit is positive. The result is two stable states and hysteresis, with no cycle. [FCB]
Reduced runs (a = 2, w = 3, theta = 1.2, k = 6). Without opposition the patch settles at sigma = 1.76.
Budget
Opposer return a-
Erosion k-
Result
Evidence
0
2.0
2
Deadlock: both casts on, sigma 1.32
Leading eigenvalue -2.73, real
0
2.0
6
Deadlock, sigma 0.78
-4.87, real
0
1.0
6
Damped oscillation, then deadlock
-4.56 +/- 7.33i
0.3
2.0
6
Collapse: both casts die
All at the floor
0.3
1.4
6
Cycle, period 1.57
Fixed-point eigenvalues +9.77 and +0.78
0.3
1.0
6
Opposition off, constructive lock-in
Sigma 1.73
0.3
2.0 (weakness-fed)
2
Two stable states by start
(1, 0, 1.76) or (0, 1, 0); real eigenvalues
In the cycle, constructive activity stays on (amplitude 0.02). Oppositional activity pulses (amplitude 0.90). Structure follows (amplitude 0.55). Activation never falls below the constructive level.
2.4 O1 on the unified cone
No C1, no C2 and no budget in the first six rows.
Case
Result
L2
Net
Mean structure
L3 early
Other
No opposition, built start
Lock-in
0.91
1.00
2.58
+0.33
Reference
a- = 2, k- = 2
Deadlock
1.76
0.00
1.68
-0.01
Late L3 = 0
a- = 2, k- = 6, built start
Erosion, then deadlock
1.44
0.00
0.86
-1.00
Late L3 = 0
a- = 2, k- = 12, built start
Collapse
0.01
0.00
0.05
-1.32
Both casts die
a- = 1.4, k- = 12, built start
In-phase cycle, period 0.55
1.02
0.37
0.83
-0.97
Ripple: cast 64%, structure 66%, mean departure 32%
a- = 1.4, k- = 24, built start
Collapse
0.01
0.10
0.05
-1.01

a- = 1.4, k- = 6, budget 0.2
Opposition suppressed
0.63
1.00
2.26
+0.19
Constructive lock-in
a- = 1.4, k- = 2, with CYC
Cycle, no clean order
0.23
0.39
0.77
+0.10
Rotation order is lost; period not resolved
The three L2-L3 cases of the 2026-10-02 owner note all appear.
• High L2, positive L3: the reference build-up. L2 0.91, L3 +0.33.
• High L2, zero L3: the deadlock. L2 is 1.44 to 1.76, almost twice the reference. Net alignment is 0.00. Structure is 33% to 65% of the reference. This is activation that burns as noise.
• High L2, negative L3: the erosion transient. L2 1.44 with L3 -1.00. It ends in deadlock or in collapse.
2.5 Option O2: pole rivalry without a second field
O2 fails to represent direct opposition. The reason is exact. Without a negative work term, each patch obeys: [FCB]
\partial_t\sigma = k\,(1-\rho_{\mathrm{eff}})\,E - \sigma \;\ge\; -\sigma, \qquad \frac{\partial \sigma^{*}}{\partial E} > 0
• Structure can fall only by passive decay, and only where casts leave.
• More activation gives more steady structure, never less.
• High L2 with lasting erosion is not possible. A loss of structure faster than passive decay is a signature of O1.
O2 runs on the cone: four poles with budget 0.3 gave a partial lock-in (L2 0.26, net 1.00, structure 1.08). Four poles with CYC gave a symmetric lock-in. Neither eroded.
A third option is not tested. The Lean definition of Opp (angle above 90 degrees from A) suggests a continuous cast angle. Work then scales with the cosine of the angle. O1 is its two-state limit.
2.6 Answer to the test
Yes. O1 creates non-locking cycles before C1 or C2 is added, in a window of erosion gain. Below the window the system deadlocks. Above it the system collapses. The weakness-fed reading gives a polarization transition with hysteresis in place of a cycle.
3. Task 2.1: whole-cone moment field
The even moment field does not break lock-in. It removes uneven coalitions and leaves symmetric ones alone. The twisted dipole field rotates the whole cone without a sharp threshold, and its Hopf threshold is 5.5 times lower than that of the local loop. It still needs the budget.
3.1 Definitions
The azimuthal moments of structure over the whole surface: [FCB]
M_m = \frac{1}{|\partial A|}\int_{\partial A} \sigma(D,\varphi)\; e^{-i m \varphi}\; d\mu, \qquad m = 1 \text{ (dipole)},\; 2 \text{ (quadrupole)}
Two readings of "uneven structure radiates a field" follow.
• Even field. A global penalty on reflectance that grows with the size of the moments. It has no direction.
• Twisted field. An incentive pattern that copies the dipole of structure, turned by an angle delta around the axis. It reaches all departure shells with a falloff f(d) = (1 + d)^-2. The falloff exponent m + 1 is the multipole rule. [EL] Its use here is a modelling choice.
\Gamma_M = \frac{1}{1 + \big(\sqrt{|M_1|^2 + |M_2|^2}\,/\,g_M\big)^{m}}, \qquad F_i = 2\,\beta_M\, f(d_i)\; \mathrm{Re}\!\big[\,M_1\, e^{\,i(\varphi_i + \delta)}\big]
3.2 Jacobian results
Even field. The penalty is quadratic in the moments. The moments are zero at a symmetric state. The term is absent from the Jacobian there. [FCB] The testbed confirms it on the full system: the leading eigenvalue is -1.8537 with the even field and -1.8537 without it.
Twisted field. For the rotating mode, the field adds a complex term to one entry of the 2-by-2 block. With x the coupling strength in Jacobian units, and tr and det taken from the state without the field: [FCB]
\det\nolimits_1 = \det - x\,e^{i\delta}, \qquad \omega^2 = \det - x\cos\delta, \qquad \omega = \frac{x\,\sin\delta}{|\mathrm{tr}|}
• At delta = 90 degrees the field has no self term. The threshold is x_c = |tr| sqrt(det) and the frequency is sqrt(det).
• The local loop of Part 2 is the case delta = 135 degrees with size sqrt(2). Its self-inhibiting part raises the threshold to about tr squared.
• Below 90 degrees the field has a self-exciting part. A real eigenvalue can cross first, which gives a static pattern.
x_c^{\,90^\circ} = |\mathrm{tr}|\sqrt{\det}, \qquad x_c^{\,\mathrm{loop}} = \frac{\mathrm{tr}^2}{2}\Big(1 + \sqrt{1 + 4\det/\mathrm{tr}^2}\Big)
Check on the 4-pole ring near the fold (tr = -15.255, det = 8.083):
Coupling
Predicted threshold
Predicted period
At 0.9 times
At 1.1 times
Local loop (C2)
18.065
0.398
No cycle
Cycle, period 0.407
Twisted dipole, 90 degrees
3.257
2.210
No cycle
Cycle, period 2.095
Both cycles rotate in the repo direction with quarter-cycle leads.
Cross-gradient source. The integral of the product of the vertical and azimuthal gradients is zero for any separable pattern f(D) g(phi). It is non-zero only for a spiral pattern. It can detect a twist. It cannot start one. [FCB] Not tested.
3.3 Results on the unified cone
Start from one pole unless stated.
Case
Result
L2
Period
Apex / base irradiance
Even, steep (m = 4), g_M = 2
No effect: spreads, then all-on lock-in
0.91
none
1.05
Even, steep, g_M = 0.7
Frozen small coalition
0.06
none
0.07
Even, steep, g_M = 0.2
Collapse
0.02
none
n/a
Even, smooth (m = 1), g_M = 1
Frozen small coalition
0.07
none
0.11
Even, smooth, g_M = 0.2
Collapse
0.00
none
n/a
Even, steep, g_M = 0.2, symmetric built start
Untouched lock-in
0.91
none
1.05
Even, g_M = 0.5, with CYC
Rotation persists, faster
0.18
2.35
0.05
Twist 90, beta = 4, no budget
Symmetrizes, then all-on lock-in
0.91
none
1.05
Twist 90, beta = 1, budget 0.3
Cycle, no clean order
0.29
not resolved
0.99
Twist 90, beta = 4, budget 0.3
Rotation
0.33
2.96
1.01
Twist 90, beta = 10, budget 0.3
Rotation
0.37
1.81
1.01
Twist 135, beta = 4, budget 0.3
Static partial lock-in
0.27
none
0.04
3.4 Answers
• Does a moment field break lock-in without a sharp local threshold? The even field: no. It gave no cycle in 13 runs, smooth or steep. The twisted field: yes for rotation. It has no threshold nonlinearity of its own. It needs the budget, as the local loop does.
• Synchronized pulse or rotating wave? The twisted field gives a rotating wave. The even field gives neither.
• Local edge gradient against whole-cone moment. Both even forms are absent at a symmetric state. The local form acts at coalition edges. The moment form acts on all nodes at once. On the unified cone, neither cycles alone: local C1 gave all-on lock-in at g_c = 2.5 and collapse at g_c = 2.0.
• A separating signature. Under the twisted field the apex and the base rotate together (ratio 1.01). Under the local loop the apex is weaker (ratio 0.72).
4. Task 2.2: cone-normalized vertical alignment
A one-sided log-ratio band keeps the apex alive where raw 2D C1 kills it. It did not drive strong radial breathing in these runs: the one cyclic case had a 4% ripple in mean departure.
4.1 Derivation
Four requirements fix the form up to two tolerances. [FCB]
1. Proportional, not equal. The measure must not change when all structure is scaled by one factor. It is then a function of ratios, so of differences of log structure.
2. Zero on the natural taper. The measure must be zero on the profile of the symmetric state. With a lattice that is uniform in space, structure per unit area is close to flat (2.90 at the apex against 3.06 at the base in Part 2). Equal density per unit area then means that total structure per ring scales with D. That is the cone taper.
3. The frontier must be free to advance. A two-sided penalty hits the weak side of a frontier as hard as the strong side. The weak side dies first. The penalty must fall only on the side that is over-built.
4. A tolerance band. A ring may exceed its neighbour by a set ratio before the penalty starts. The two directions can have different tolerances.
For ring j, with l = ln(sigma + sigma_0), the excess and the reflectance factor are:
e_j = \big[\,l_j - l_{j+1} - \tau_{\uparrow}\big]_{+} + \big[\,l_j - l_{j-1} - \tau_{\downarrow}\big]_{+}, \qquad \Gamma_V = \frac{1}{1 + (e_j/g_V)^m}
Ring j+1 is the next ring toward the base. The first term penalizes a top-heavy ring: more structure than the ring that supports it. The second penalizes a bottom-heavy ring: more structure than the ring above it.
Two Jacobian facts follow. [FCB]
• Inside the band the excess is exactly zero, with zero slope. The term is absent from the Jacobian. The testbed gives the same leading eigenvalue with and without it: -1.8537.
• Raw 2D C1 is never at rest on a cone. It shifts the leading eigenvalue of the symmetric state to -1.8474, because the symmetric state itself has a vertical gradient.
A second, constructive form was also tested: a smoothing incentive. A ring gains incentive when its vertical neighbours hold more structure than it does.
o_j = \beta_L\,\big(\sigma_{j-1} + \sigma_{j+1} - 2\,\sigma_j\big)
4.2 Results
Start: the lower half of the cone is active and built. The upper half is not.
Case
Result
L2
Apex / base irradiance
Apex activity amplitude
Ripple in mean departure
No vertical term
Spreads to the apex, all-on
0.91
1.05
0.00
0%
Raw 2D C1, g_c = 0.5
Frontier frozen, apex dead
0.43
0.02
0.00
0%
Raw 2D C1, g_c = 0.3, budget 0.3
Whole cone collapses
0.00
n/a
0.00
0%
Band, zero tolerance
Apex dead
0.36
0.01
0.00
0%
Band, tolerance 0.2 / 0.5
Spreads to the apex, all-on
0.87
1.06
0.00
0%
Band + budget 0.3
Partial lock-in at the base
0.26
0.00
0.00
0%
Smoothing 0.5 + budget 0.3
Partial lock-in
0.35
0.14
0.05
0%
Smoothing 1.0 + band + budget 0.3
Cycle, period 5.63
0.32
0.07
0.12
4%
Band + CYC, start from one pole
Rotation, same as CYC alone
0.32
0.72
0.02
5%
Raw 2D C1 + CYC, start from one pole
Collapse
0.00
n/a
0.00
0%
4.3 Answers
• The band form does not kill the apex. With the band, the frontier climbs to the apex as it does with no vertical term. With raw 2D C1, or with zero tolerance, the apex stays dead. One-sidedness alone is not enough. The tolerance is necessary.
• The band is compatible with rotation. Band + CYC gave the same run as CYC alone, to all printed digits. The band stayed inactive.
• Under budget 0.3 the apex stays unlit from a base start. This is the budget, not the alignment term: the run with no vertical term and the same budget also has a dead apex.
• Radial breathing is weak. One case cycled (smoothing + band + budget), with a slow period of 5.63 and a 4% ripple. The strongest breathing in this pass came from opposition (32%, Section 2.4).
A structural reason is likely. The azimuth is a closed loop, so a directed term can circulate. The vertical direction is an open chain from base to apex. A sustained vertical cycle needs a return path from apex to base that does not use the surface. Two candidates exist in the model: the field that the cone emits into the medium, and opposition. [FCB] Neither was tested as a vertical return path.
5. Task 2.3: bridging forms and apex bridge leverage
The static conjecture holds for two of the three forms. Lighting the apex band joins four separate base coalitions into one cluster and lifts their bridging factor from 0.21 to 1.00 (span form) or from 0.50 to 0.94 (area form). It needs no 1/D^2 weight. Under the knit form the apex bridge is a weak link. In the dynamic runs, every bridging form moved work toward the base.
5.1 The three forms
A patch is lit when its irradiance is above E_on. Lit patches form clusters by contiguity. Patches closer than 0.35 on the surface also count as neighbours. This adds the short links across the apex that Part 2 section 4.4 describes. [FCB]
Form
Gain of a lit patch
Reads as
Area (Part 2)
1 - exp(-A_cluster / A_*)
How much surface my tent covers
Span (giant-component form)
(sectors touched by my cluster / 8) squared
How many neighbourhoods my tent connects
Knit (algebraic-connectivity form)
Area gain times min(1, n lambda_2 / pi^2)
How well my tent hangs together
The knit form uses the Fiedler eigenvalue lambda_2 of the lit cluster. [EL, Fiedler 1973] The product n lambda_2 is close to pi^2 for a compact 2D cluster of n patches and falls for a thin or elongated one. This normalization is my choice. [FCB] Raw lambda_2 falls as a cluster grows, which would punish a broad tent.
5.2 Static test of the apex bridge
Structure is built and fixed. Four pole coalitions cast from the near and middle shells. The table gives the bridging factor at the base patches of a pole.
Casts
Total cast
Clusters
Area form
Span form
Knit form
(a) 4 pole columns, base half only
48
4
0.504
0.213
0.259
(a) + top ring only (D < 0.25)
50
5
0.504
0.213
0.259
(a) + apex band, all sectors (D < 0.5)
56
1
0.937
1.000
0.420
(a) + one base ring (D = 1.125)
57
1
0.954
1.000
0.782
4 pole columns, D > 0.75
55
4
0.525
0.213
0.253
4 pole columns, D > 0.5
60
1
0.947
1.000
0.483
4 pole columns, full height
64
1
0.950
1.000
0.546
All nodes
128
1
0.991
1.000
0.980
Gain in bridging factor per unit of extra cast, apex band against base ring:
Form
Apex band
Base ring
Ratio
Area
0.0541
0.0500
1.08
Span
0.0984
0.0875
1.12
Knit
0.0201
0.0581
0.35
Five findings follow.
1. The jump is real. The apex band holds 6.25% of the area and 8 of 128 cast units. Lighting it joins all four poles. The bridging factor at the base jumps by 0.43 (area) or 0.79 (span).
2. It is slightly cheaper than a base bridge. The apex band costs 8 cast units. One base ring costs 9. Per unit of cast, the apex bridge is 8% to 12% better under the area and span forms.
3. It is a weak link under the knit form. The apex bridge gives 0.35 of the gain of the base ring per unit of cast. A thin bridge joins the poles but does not knit them.
4. An isolated apex does nothing. The top ring alone leaves the four base coalitions separate. The apex band works because cast spillover closes the gap rings between it and the base columns. A lit path along the surface is necessary.
5. Pole coalitions bridge themselves above a set depth. Columns that reach D > 0.5 form one cluster. Columns that stop at D > 0.75 do not. The spacing between adjacent sectors is 0.776 D. It falls to the middle-shell footprint radius (0.43) at D = 0.55. [FCB]
s(D) = 2\sqrt{2}\, D\, \sin\!\Big(\frac{\Delta\varphi}{2\sqrt{2}}\Big) = 0.776\, D \;\; (\Delta\varphi = 45^\circ), \qquad D_b \approx \frac{a(d)}{0.776}
5.3 Dynamic runs
Case
Result
L2
Period
Apex / base irradiance
Apex share of absorbed work
CYC, no bridging
Rotation
0.32
4.55
0.72
5.6%
CYC, area, floor 0.2
Rotation
0.22
3.59
0.07
1.2%
CYC, area, floor 0.6
Rotation
0.28
4.25
0.23
2.9%
CYC, span, floor 0.6
Rotation
0.15
2.23
0.02
0.2%
CYC, knit, floor 0.6
Rotation
0.22
2.88
0.06
0.9%
Four poles + CYC, no bridging
Symmetric lock-in
0.24
none
3.02
13.4%
Four poles + CYC, span, floor 0.2
Symmetric lock-in
0.18
none
4.27
16.4%
Four poles + CYC, area, floor 0.2
Collapse
0.00
none
n/a
n/a
• One rotating pole cannot use the apex bridge. With a single moving coalition, every bridging form rewards the large base cluster. The apex share of absorbed work falls from 5.6% to between 0.2% and 2.9%.
• Four simultaneous poles can. With all four poles active under the budget, the steady state sits at the apex. The apex share is 13.4% with no bridging and 16.4% with the span form. The area share of that band is 6.25%.
• Broad tent and cycles coexist. Rotation continued under all three forms at floor 0.6. This agrees with your local result.
Answer to the conjecture: yes as geometry, under the area and span forms and with no artificial weight. The leverage needs several pole coalitions at the same time and a lit path to the apex. A single rotating coalition does not gain from it.
6. Task 3: comparison matrix and observable signatures
6.1 Comparison matrix
All rows are from the delivered file, on the 64-patch cone with a lattice that is uniform in space. L3 early is the mean over the first time unit. L3 rms is taken over the last 40% of the run. The energy residual is the largest value in the run.
Switch
Variant
Outcome
L2
Mean departure
Ripple, mean departure
L3 early / rms
Apex share
Period
Residual
Baseline
CYC (loop + budget 0.3)
Rotation
0.32
0.32
5%
+0.27 / 0.10
5.6%
4.55
4.8e-16
Opposition
O1, deadlock (k- = 6)
Lock-in, both casts
1.44
0.41
0%
-1.00 / 0.00
6.4%
none
4.1e-16
Opposition
O1, cycle (a- = 1.4, k- = 12)
In-phase cycle
1.02
0.36
32%
-0.97 / 2.17
6.2%
0.55
5.1e-16
Opposition
O1, strong (k- = 12, a- = 2)
Collapse
0.01
n/a
0%
-1.32 / 0.00
n/a
none
5.0e-16
Opposition
O2, four poles + budget
Partial lock-in
0.26
0.31
0%
+0.03 / 0.00
0.5%
none
6.5e-16
Even gradient
Local C1 az, g_c = 2.5
All-on lock-in
0.91
0.56
0%
+0.02 / 0.00
6.4%
none
5.8e-16
Even gradient
Local C1 az, g_c = 2.0
Collapse
0.03
n/a
n/a
-0.01 / 0.03
n/a
none
7.1e-16
Even gradient
Moment, g_M = 0.7
Frozen small coalition
0.06
0.31
0%
+0.02 / 0.00
0.7%
none
6.5e-16
Even gradient
Moment, g_M = 0.2
Collapse
0.02
n/a
0%
-0.08 / 0.00
n/a
none
9.3e-16
Directed term
Local loop + budget (CYC)
Rotation
0.32
0.32
5%
+0.27 / 0.10
5.6%
4.55
4.8e-16
Directed term
Twisted dipole 90, beta = 4, + budget
Rotation
0.33
0.34
3%
+0.50 / 0.10
6.6%
2.96
5.6e-16
Bridging + CYC
Area, floor 0.6
Rotation
0.28
0.33
6%
+0.27 / 0.17
2.9%
4.25
5.6e-16
Bridging + CYC
Span, floor 0.6
Rotation
0.15
0.35
4%
+0.23 / 0.07
0.2%
2.23
4.7e-16
Bridging + CYC
Knit, floor 0.6
Rotation
0.22
0.33
2%
+0.26 / 0.11
0.9%
2.88
4.9e-16
Symmetry
Azimuthal C1, g_c = 1, + CYC
Rotation
0.33
0.31
3%
+0.34 / 0.02
8.4%
3.85
4.9e-16
Symmetry
Raw 2D C1, g_c = 0.5 (base start)
Lock-in, apex dead
0.43
0.35
0%
+0.40 / 0.00
0.4%
none
6.0e-16
Symmetry
Vertical band 0.2 / 0.5 (base start)
All-on lock-in, apex alive
0.87
0.53
0%
+1.17 / 0.00
4.1%
none
5.1e-16
Symmetry
Smoothing + band + budget
Slow cycle
0.32
0.32
4%
+0.15 / 0.02
1.2%
5.63
5.7e-16
6.2 Signatures that separate the cycle mechanisms
Observable
C1 threshold pulsation
C2 4-pole rotation
O1 struggle
Phase between poles
All poles in phase
Quarter-cycle leads in the fixed order 0, 270, 180, 90
All poles in phase
Envelope frequency
One per cycle
Four per cycle
One per cycle
Ripple in total activation
Large (198% in the Part 2 ring run)
Small (1% to 17%)
Large (64%), but activation stays high at the trough
Ripple in mean structure
Follows activation
Near zero (0% to 2%)
Large (66%)
Net alignment
1 at all times
1 at all times
Below 1, and it moves (mean 0.37)
Rate of structure loss
At most the passive decay rate
At most the passive decay rate
Faster than passive decay
L3 rms
Not measured on the cone
0.02 to 0.17
2.17
Three tests separate the three mechanisms.
1. Phase test. Measure activity at four or more azimuth positions. A fixed quarter-cycle order means rotation. Zero lag means pulsation or struggle.
2. Erosion test. Compare the fastest observed loss of structure with the passive decay rate. A faster loss means a negative work term, so opposition.
3. Trough test. In a C1 pulse the activation falls with the structure. In an O1 cycle the activation stays high while the structure falls.
Two more signatures separate the sub-variants.
• Local loop or moment field. Under the twisted moment field the apex and the base rotate together (irradiance ratio 1.01). Under the local loop the apex is weaker (0.72).
• Reactive or weakness-fed opposition. The reactive form cycles or deadlocks. The weakness-fed form shows two stable states and a switch with hysteresis.
6.3 Signatures that separate the L2-L3 regimes
Regime
In the model
Numbers from the testbed
How to tell it apart
High L2, positive L3
Build-up toward lock-in
L2 0.91, L3 +0.33, net 1.00
Structure per unit of activation is high: 2.84
High L2, zero L3: deadlock
O1 with both casts on
L2 1.44 to 1.76, net 0.00
Structure per unit of activation is low: 0.60 to 0.95
High L2, zero L3: plain lock-in
No opposition
L2 0.91, net 1.00
Same L3 as the deadlock. Net alignment or structure level is needed.
High L2, negative L3
O1 erosion transient
L2 1.44, L3 -1.00
Structure loss faster than passive decay. It ends in deadlock or collapse.
Low L2
Apathy or collapse
L2 0.00 to 0.03
No cast of either sign
L3 alone cannot separate a healthy lock-in from a deadlock. Both have zero L3. The separating quantity is structure per unit of activation, or net alignment.
6.4 Minimal empirical readiness criteria
These are properties that a future data set must have. No real data was used.
• Azimuth resolution. Activity at four or more positions around the loop. Without it, rotation and pulsation look the same.
• A sign or a structure proxy. Either activity split by sign, or an independent measure of built structure. Without one of them, O1 and C1 look the same.
• Sampling. Eight or more samples per cycle, because the rotation envelope sits at four per cycle. Three or more cycles.
• Two depth bands. One material and one constitutive measure, for the apex-to-base ratio.
• A passive decay rate. An estimate of how fast structure falls when casts stop. The erosion test needs it.
• A stationarity check. The mean of L3 over a full cycle must be near zero. If it is not, the window holds a transient or a drift.
7. Testbed v2, evidence for the open decisions, caveats
7.1 The file
obelisk_testbed_v2.py has 286 lines and uses NumPy and SciPy only. It ran end to end in less than 5 minutes on one core. It uses no data and fits nothing.
Part of the file
Content
Count
Unified cone runs
Baseline, opposition, moment field, vertical alignment, bridging
48 runs
Reduced patch
O1 Jacobians, sign patterns and eigenvalues
12 runs
Reduced ring
Hopf thresholds for the local loop and the twisted dipole
4 runs
Static bridge test
8 cast patterns for each of 3 bridging forms
24 rows
Full Jacobian
Leading eigenvalue at the symmetric state, 256 variables
5 checks
Energy check. The largest residual over all 48 cone runs is 9.3e-16. The v2 check compares two independent sums: landed and returned power counted at the nodes, and the same quantities counted at the patches. The Part 2 residual was an algebraic identity and tested less.
Main defaults (all dimensionless):
Group
Values
Surface and lattice
8 rings by 8 sectors; shells d = 0.15, 0.5, 1.2; lattice uniform in space
Cast and medium
tan(beta) 0.5; a_0 0.18; kappa 0.4
Reflectance
rho_min 0.1; rho_max 0.9; n = 2
Nodes
epsilon 0.05; a = 2.0; w = 3.0; theta 1.2; Delta 0.2
Structure
k = 6.0; D_sigma 0.02
Rotating baseline (CYC)
Loop 1.0; budget 0.3
Bridging
Floor 0.2 or 0.6; E_on 0.3; A_* 4.0
Vertical band
Tolerances 0.2 and 0.5; g_V 0.5; m = 4
Horizon
40 time units, step 0.004; 80 units for three vertical runs
7.2 Evidence for the open decisions
This table reports what the runs show. It does not choose.
Decision (Part 2 section 6.1)
What Part 3 shows
2. Symmetry
Azimuthal C1 is compatible with rotation and raises the apex share from 5.6% to 8.4%. Raw vertical equality kills the apex. The one-sided band does not.
3. Local gradient or moment field
Neither even form cycles alone on the cone. The twisted moment field rotates with a threshold 5.5 times lower than the local loop, and the apex and base move together.
4. Even or odd coupling
On the unified cone, C1 alone spreads or collapses. The directed term with a budget rotates.
5. Global budget
Every rotation in this pass used the budget. The loop froze at budget 0.2 and rotated at 0.3. The O1 cycle did not need a budget.
6. Bridging form
Static: area and span make the apex bridge slightly better than a base bridge; knit makes it 0.35 as good. Dynamic: all forms move a single rotating coalition to the base.
7. Leverage weight
The static jump needs no weight. The dynamic apex share is 0.2% to 5.6% for one pole and 13% to 16% for four poles.
Two new decisions appear.
• Reading of opposition. Reactive (gains where structure is strong), weakness-fed (gains where structure is weak), or a continuous cast angle. The first cycles. The second polarizes.
• Definition of L3. On the structure gap, as in this report, or on mean departure, as in Part 2. Only the first carries the sign of opposition.
7.3 Caveats
• Each table row is one parameter point. The windows of cycle, deadlock and collapse are located, not mapped.
• My unified model is a rebuild. Its periods and thresholds do not match your local script.
• Some statements rest on exploration runs that are not in the delivered file: 8 of the 13 even-field runs, and the run with budget 0.3 and no vertical term that also has a dead apex.
• "Cycle, no clean order" and "period not resolved" mean an oscillation that is irregular or slower than the window. I did not classify these further.
• The grid is coarse. Percolation thresholds are smeared at 64 patches. The apex shortcut radius (0.35) and the knit normalization are my choices.
• The O1 runs have bridging off. With bridging on, the lit test uses the sum of both casts. A sign-specific tent was not tested.
• The cross-gradient source, the continuous cast angle and a vertical return path are analysed and not run.
• I cited the references from memory. I did not open them again in this pass.
7.4 References
• Blume, M. (1966). Theory of the first-order magnetic phase change in UO2. Phys. Rev. 141, 517.
• Blume, M., Emery, V., Griffiths, R. (1971). Ising model for the lambda transition and phase separation in He3-He4 mixtures. Phys. Rev. A 4, 1071.
• Capel, H. (1966). On the possibility of first-order phase transitions in Ising systems of triplet ions with zero-field splitting. Physica 32, 966.
• Fiedler, M. (1973). Algebraic connectivity of graphs. Czech. Math. J. 23, 298.
• Fruchart, M., Hanai, R., Littlewood, P., Vitelli, V. (2021). Non-reciprocal phase transitions. Nature 592, 363.
• Gouze, J.-L. (1998). Positive and negative circuits in dynamical systems. J. Biol. Syst. 6, 11.
• Hirsch, M. (1985). Systems of differential equations that are competitive or cooperative II. SIAM J. Math. Anal. 16, 423.
• Stauffer, D., Aharony, A. (1994). Introduction to Percolation Theory. Taylor and Francis.
