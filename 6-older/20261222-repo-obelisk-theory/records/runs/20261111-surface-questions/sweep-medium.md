# Sweep: removal against smearing in a medium (question 1)

tracker: pending

Agent-written 2026-11-11 by `skyfire` (subagent of the worker session on branch `claude/activation-l2-answer-0de6a4`). Brief: `records/runs/20261111-surface-questions/brief.md`, question 1. Record the question comes from: `theory/conjectures/C-042-the-medium.md` and `C-043-waves-on-the-lattice.md`, read with `git show "claude/session-e13cf057-20261111:<path>"`.

Nothing here adopts, recommends or ranks removal, smearing, both or back-scatter; that choice is Will's. No system below is said to be the project's model, and nothing here is evidence about the theory. Every source was opened in this run; where only an abstract or a page summary was readable, that is said. Each entry keeps three things apart: **Says** (the source), **Maps** (how it lines up with C-042's quantities), **Breaks** (where the line-up fails), and any **Judgment** is marked as mine.

C-042's terms, for the mapping: removal is a per-step kept fraction e^(−γ); smearing is a switching chance a per step; the "total arriving" falls as e^(−γd) under removal only; the "share at the cast points" (the unswitched, heading-keeping part as a fraction of what arrives) falls as (1 − a)^(d−1) under smearing only; the absolute amount at the cast points is the product of both. A structural feature that matters below: in C-042 both headings advance toward the surface every step, so everything arrives after exactly d steps. Almost no physical medium has that property.

---

## (A) Systems where both are recognised and measured separately

| System | Sent | Medium | "Total arriving" observable | "Sharp" observable | Separating method | Source, locator |
|---|---|---|---|---|---|---|
| Ocean / natural-water optics | light | water with dissolved absorbers and particles | power collected by a wide-acceptance detector (absorption meter; integrating sphere); irradiance E_d | power in a narrow (about 1°) acceptance cone along the beam | two detectors with different acceptance angles on the same path (ac-9 style: c channel about 1°, a channel about 40°); b = c − a | Mobley, Ocean Optics Web Book, "Inherent Optical Properties" (Fig. 1, Eqs. 1 to 4) and "Measuring IOPs" (Eqs. 1 to 4, Figs. 1 to 3); "K functions" page |
| Turbid slabs: tissue phantoms, colloids, disordered media | light | scattering suspension or solid | total transmittance TT (integrating sphere) | collimated / coherent / ballistic transmittance CT (pinholes, 4f Fourier filter, or ultrafast time gate) | ratio TT/CT; or thickness series of both | Hohmann et al. 2021, Sections 2.1, 3.1 to 3.5, Eqs. 1 to 9; Wang & Zhao 2020, Section 5.1, Eq. 106, pp. 74 to 77; Eq. 58, p. 40; pp. 68 to 69 |
| Crustal seismology | S-wave energy from local earthquakes | heterogeneous, absorbing crust | energy in late lapse-time windows (coda) relative to early windows, against hypocentral distance | energy in the first window after S onset (direct wave) | multiple lapse time window analysis (MLTWA): fit of windowed energy versus distance to an energy-transport model; output seismic albedo B0 and extinction length Le | Del Pezzo et al. 2019, Method section, Eq. 1, Fig. 2, Tables 1 and 2 |
| Solar radiation through the atmosphere | sunlight | air, aerosol, cloud | global horizontal irradiance GHI (pyranometer, 180° view) | direct normal irradiance DNI (narrow-view tracker); DHI by a shaded pyranometer | GHI = DHI + DNI·cos θz, the three measured separately | Sandia PVPMC "Global Horizontal Irradiance" page; Wikipedia "Diffuse sky radiation" (intro; Sections 2 and 5); Lee et al. 2018, Abstract and Section 1 |
| Solute tracers in porous media | dissolved tracer pulse | aquifer or soil column | zeroth temporal moment of the breakthrough curve (mass recovered) | not a sharp share as such; the second central moment (spread) plays the smearing role | temporal moments of one breakthrough curve; conservative versus decaying tracers | Day-Lewis & Singha 2008, Section 2.2, Eq. 4; Parker & van Genuchten 1984, Section 2, Eq. 1 |
| Passive cable (dendrite; also undersea telegraph cable) | current or charge injected | leaky RC cable | time integral of the voltage at distance x | peak and width of the transient | integrate the cable equation over time (agent derivation, below) | Wikipedia "Cable theory", Eqs. 14 and 20; Wikipedia "Heaviside condition", Background and Derivation |
| Transmission lines | electrical signal | line with R, L, G, C per length | received power or amplitude, falling as e^(−αx) | pulse shape (distortion, dispersion) | frequency dependence of attenuation α and phase velocity; Heaviside's condition removes distortion and leaves attenuation | Wikipedia "Heaviside condition", Background, Derivation; Wikipedia "Telegrapher's equations", Lossless and Lossy sections |

Depth on each follows.

### A1. Ocean optics

**Says.** A collimated beam crossing a thin volume splits its power into absorbed, scattered out of the beam, and transmitted "with no change in direction"; A + B + T = 1 (IOP page, Fig. 1). Per unit length these give absorption a, scattering b, and beam attenuation c = a + b (IOP page, Eqs. 1 to 3), with single-scattering albedo ω0 = b/c (Eq. 4). On the measurement page, c is −(1/R) ln(Φt/Φi) (Eqs. 2 to 3) with a detector that should reject all scattered light, in practice an acceptance of about 1°; a is measured on the same path with a detector of large acceptance (about 40°) that collects forward-scattered light, plus a correction for light scattered outside it (Eq. 4); b is usually obtained as c − a. Forward-scattered light inside the c detector's view makes c too small; instrument differences of tens of percent are reported (Measuring IOPs page, Fig. 2, citing Boss et al. 2009). The "K functions" page separates beam attenuation (an inherent property) from the diffuse attenuation K_d of downwelling irradiance (an apparent property, depending on the light field), states the bounds a ≤ K_d·μ̄_d ≤ c (citing Light and Water, Eq. 5.71), and shows in simulations with c = 1 m⁻¹ that the deep asymptotic K is 0.31 m⁻¹ when a = 0.2 and 0.87 m⁻¹ when a = 0.8 (Figs. 1 to 4); with inelastic effects off, K tracks a (Figs. 6 and 7).

**Maps.** a plays γ (removal), b plays the switching rate (smearing), c plays the decay rate of the absolute sharp amount, and ω0 = b/c is the fraction of extinction that is smearing. The narrow-acceptance detector reads "the sharp amount", the wide detector reads "the total arriving". K_d near a (not c) is the field's own statement that the total light field fades mostly by removal, while the beam fades by both.

**Breaks.** (1) Scattering in water is three-dimensional and partly backward (b_b), so "total arriving" depends on how wide the receiver looks; there is no detector that collects all non-absorbed light on a one-way path. (2) "Sharp" is defined by an acceptance angle, so the measured sharp share depends on the instrument, which C-042's two exact cast points do not. (3) Path lengths vary after scattering, so removal does not factor out exactly (see A2, C).

### A2. Turbid slabs (tissue optics, colloids, disordered media)

**Says.** Hohmann et al. measure collimated transmission CT through a 4f Fourier-filter setup that removes scattered light (Section 3.1) and total transmission TT with a 16 cm integrating sphere (Section 3.1). CT follows Beer–Lambert in μa + μs (Eq. 1; confirmed for Intralipid, R² > 0.99, Section 3.3). The ratio k = TT/CT (Eq. 3) under the diffusion approximation and μa ≪ μs gives μs = (ln k + E)/d (Eqs. 4 to 9), a scattering coefficient without inverse modelling; residual errors of about 20 to 25 % remain for absorbing samples (Section 3.5, Figs. 6 and 7). TT was underestimated because the finite cuvette lets light out sideways, corrected by Monte Carlo (Sections 3.2, 3.4). Wang & Zhao's review describes coherent ("collimated or unscattered/ballistic") transmittance giving the extinction coefficient by Beer's law (Section 5.1, Eq. 106, p. 74), notes that for thick samples multiply scattered light leaks into the collimated detector, handled by thickness series and very narrow acceptance (1.7 mrad; pp. 75 to 76), and describes ultrafast time gating as "a temporal version" of the pinhole that isolates unscattered photons (pp. 76 to 77). In a numerical procedure (p. 68 to 69) the total T(L) and coherent Tc(L) are obtained as functions of thickness; Tc gives the scattering coefficient from Beer's law and T(L) gives the transport mean free path.

**Maps.** TT is "the total arriving", CT is "the sharp amount", TT/CT is the inverse of "the share at the cast points". The thickness series of ln CT and ln TT is the closest physical analogue found to C-042 item 3's two-line plot. Intralipid (near-zero absorption) is a smearing-dominated case.

**Breaks.** (1) In a non-absorbing slab the total transmitted still falls with thickness, because scattered light leaves backwards and sideways (see C). (2) Hohmann's ratio needs a diffusion model and an error term, not an exact factorisation. (3) Sharpness is again instrument-defined (angle or time gate).

### A3. Seismology: intrinsic against scattering attenuation

**Says.** Del Pezzo et al. apply a modified MLTWA to about 5000 local earthquakes in Eastern Sicily. Energy is measured in three consecutive windows from S onset (0 to 12, 12 to 24, 24 to 36 s; Fig. 2) and plotted against distance (0 to 50 km), then fitted to an energy-transport model. Two parameters come out (Eq. 1): seismic albedo B0 = ηs/(ηi + ηs), the fraction of attenuation due to scattering, and inverse extinction length Le⁻¹ = ηs + ηi. Results (Table 1): in the volcanic areas B0 is 0.8 at 1.5 Hz, falling to 0.2 to 0.3 at 12 Hz, so scattering dominates below about 6 Hz; in the tectonic areas B0 is 0.5 or lower at all frequencies, so intrinsic absorption dominates; above about 6 Hz absorption dominates everywhere. (Only the first 100 000 characters of the article page were read; the method appendix was not.)

**Maps.** ηi is γ, ηs is the switching rate. The first-window energy is the sharp amount, falling with Le⁻¹ (both effects, like c in A1); the share of energy moved into later windows is what scattering does and absorption does not. B0 is the same ratio as ω0 in A1.

**Breaks.** (1) The sharp/total separation is in time (lapse windows), not in landing position, and it rests on a model fit, not a direct measurement of each. (2) The model assumes isotropic scattering in three dimensions, so scattered energy goes every way including back. (3) Geometrical spreading must be corrected first; C-042 has no spreading term. (4) A finding with a direction: which effect dominates changes with frequency and with geology in one dataset. The ratio is not a constant of "the medium".

### A4. Solar radiation: direct beam against diffuse

**Says.** Sandia PVPMC: GHI = DHI + DNI·cos θz; GHI is measured with pyranometers with a hemispherical view and true cosine response. Wikipedia "Diffuse sky radiation" (secondary; overcast figures tagged "citation needed"): scattering removes about 23 % of direct sunlight from the beam, about two-thirds of which reaches the ground as skylight (intro); under overcast all light is diffuse (Section 2); after Pinatubo (1991) direct sunlight fell about 30 % while total fell about 5 % (Section 5). Lee et al. 2018 state that clouds and aerosols raise the diffuse fraction and also reduce the total reaching the surface (Abstract; Section 1, p. 378).

**Maps.** GHI is "the total arriving", DNI is "the sharp amount", the diffuse fraction DHI/GHI is one minus "the sharp share". Pinatubo is a case where the sharp part fell far more than the total: smearing-dominated, by the article's figures.

**Breaks.** (1) The atmosphere does both at once and reflects to space; the source here (Wikipedia) did not quantify the part sent back. (2) "Distance" is the slant path through the atmosphere (air mass), set by sun angle and aerosol load; one site sees one path at a time. (3) The cos θz factor is projection onto a horizontal receiver, a geometric effect with no counterpart in C-042.

### A5. Tracer hydrology: temporal moments

**Says.** Day-Lewis & Singha 2008, Section 2.2: the zero- through second-order temporal moments, m_n = ∫ t^n c(t) dt (Eq. 4), are "related to total mass, mean arrival time, and spread, respectively" and are used to infer decay, advection and dispersion. Their mobile/immobile mass-transfer model (Eqs. 1a, 1b) produces long tails without loss: solute sits in an immobile domain for an average time 1/α (Section 1). Parker & van Genuchten 1984, Section 2, Eq. 1: the one-dimensional transport equation with dispersion D and first-order decay constants μw, μs.

**Maps.** m0 (mass recovered) plays "the total arriving"; for a conservative tracer m0 is the injected mass at every distance, for a decaying tracer it falls. Dispersion and mass transfer smear the curve (second moment grows) without changing m0. This is a removal/smearing pair measured from one curve.

**Breaks.** (1) There is no sharp, heading-keeping part: advection–dispersion is diffusive from the start, so the smearing observable is a width, not a surviving share. (2) **Agent derivation, not taken from an opened source:** with decay acting in time, c = e^(−μt)·u where u solves the decay-free equation; the recovered mass at distance x is then the Laplace transform of the decay-free arrival-time distribution at s = μ, which for the standard pulse solution depends on D as well as on μ and v. So in a dispersive medium removal and smearing do not factor exactly; they do only when every parcel takes the same time (the C-042 case). The Das & Kluitenberg (1996) moment method for decay rates was found only as abstracts and a dead link (see F) and was not read.

### A6. Passive cable (dendrite)

**Says.** Wikipedia "Cable theory": λ² ∂²V/∂x² = τ ∂V/∂t + V (Eq. 20), λ² = r_m/r_l, τ = r_m c_m; steady-state V = V0 e^(−x/λ) (Eq. 14). The transient sections do not describe broadening. Rinzel & Rall 1974 (abstract only read) report "severe attenuation" of voltage transients from branch to soma and a charge fraction reaching the soma that is independent of the input time course; Redman 1973 (abstract only) gives peak-amplitude attenuation curves depending on input time course and distance.

**Agent derivation from Eq. 20.** Integrate over all time with V = 0 at the start and the end: Q(x) = ∫V dt satisfies λ² Q'' = Q, the steady-state equation, so on a uniform infinite cable the time integral falls as e^(−x/λ) whatever the input's shape. The leak (finite r_m) is the only thing that removes; the capacitance with axial resistance only spreads. The peak falls faster than the integral because the transient is also broadened. This matches the Rinzel–Rall statement that the charge fraction does not depend on input time course; the Agmon-Snir & Segev moment framework, which would state this directly, was not read (two hosts refused; see F).

**Maps.** Time integral is "the total arriving" (removal only); peak or width is the smearing observable.

**Breaks.** No sharp part survives at all: the cable equation is diffusive, so smearing appears as width growth, not as a falling surviving share. Removal and smearing come from shared parameters (λ and τ both contain r_m), so they cannot be set independently in one cable.

### A7. Transmission lines and the Heaviside condition

**Says.** Wikipedia "Heaviside condition": distortion comes from attenuation varying with frequency or phase velocity varying with frequency (Background). If R/L = G/C, then α = √(RG) and v = 1/√(LC), both frequency-independent, so the signal decays as e^(−αx) with its shape intact (Derivation). Dispersion limited the first transatlantic cable to about 1/15 baud (Background). Wikipedia "Telegrapher's equations": lossless lines carry f(x − vt) + f(x + vt); lossy lines give "damped, dispersive, hyperbolic" equations with a GRV term.

**Maps.** The line has both a pure loss and a pure distortion, and Heaviside's condition is an engineered medium that removes without smearing. The telegraph form of C-043 item 4 has no GRV term; in the line, the shunt conductance G (leak to ground) is what makes such a term, so G is the "removal" parameter and R with L and C sets damped-wave spreading. *Judgment:* this is a resemblance of equations; a line has no two discrete headings and no landing points.

**Breaks.** "Sharpness" is pulse shape in time, not a surviving share; real lines reflect at impedance mismatches (a back-scatter channel, see C).

---

## (B) Removal-only and smearing-only systems

**Close to removal-only.**
- A distortionless (Heaviside) line: e^(−αx) with shape unchanged (A7). Engineered and approximate; the source says real lines rarely meet it.
- A pure absorber with no scatterer: the ocean-optics model treats dissolved organic matter as "non-scattering" (Ocean Optics Web Book, IOP overview page, Scattering section). This is a model assumption, not a measurement.
- A decaying tracer in plug flow (no dispersion): only the agent derivation in A5 supports exact factorisation here.

**Close to smearing-only (total conserved on the way).**
- A conservative tracer: m0 recovered at every distance while the curve spreads (A5). Real recoveries below 100 % are reported to need full curves and dense sampling; no recovery figures were read.
- A leak-free RC cable (r_m → ∞): charge conserved, pure diffusion (A6, derivation).
- Non-absorbing scattering suspensions (Intralipid, A2; non-absorbing disordered slabs, C). In these the sharp part falls as e^(−κs L), but the total reaching a receiver on the far side also falls, by back-scatter. So "nothing lost" does not give "total arriving constant" once scattering can go backwards.
- Overcast sky (A4): all arriving light diffuse; total also lower, so not total-conserving.

*Judgment:* no physical three-dimensional system was found in which the total arriving at a one-sided receiver is exactly conserved while the sharp share falls. Total conservation at the receiver needs either a forward-only medium (as in C-042's walk) or a receiver that collects everything not removed, in every direction.

---

## (C) Back-scatter

**Says.** Wang & Zhao 2020: in non-absorbing disordered media the diffusion coefficient is v_E·l_tr/3 (p. 39), and the "transmission of a thick slab geometry of thickness L obeys the well-known Ohms law", T = (l_tr + z_e)/(L + 2z_e), so T ≈ l_tr/L for L ≫ l_tr (Eqs. 58, 59, p. 40). In the same regime the coherent part follows Tc(L) = exp(−κs L) (pp. 68 to 69). Ocean optics: the bounds a ≤ K_d·μ̄_d ≤ c ("K functions" page) allow K_d near zero only when a is near zero, and the page attributes the gap between K_d and c to light scattered into a wide detector from neighbouring beams.

**Maps.** With back-scatter and no loss at all, the total arriving at the far side falls with distance, so C-042's first fingerprint ("the log of the total falls only under removal") no longer separates the two. But the shape differs in this one physical model: removal gives a straight falling line in log(total) against distance; diffusive back-scatter gives total ∝ 1/L, a log curve whose slope is about −1/L and flattens with distance. The sharp part still falls as a straight line at the scattering rate. A medium with back-scatter therefore has three readings: total transmitted, total reflected, and sharp transmitted; in a lossless one, transmitted plus reflected is constant (IOP page, A + B + T = 1, applied to the whole slab: agent step).

**Breaks.** The Ohm's-law result needs L much larger than the transport length and no absorption; with absorption both effects together set an absorption length in the diffusive regime that was not read in any source this run. The two-flux (Kubelka–Munk) closed form, whose K = 0 limit is reported in a search snippet as T = 1/(1 + SX), was not opened (two refusals; see F) and is not relied on.

*Judgment:* if back-scatter is admitted, the separating test in C-042 item 3 would need either the reflected total as a third reading or the curvature of log(total) against distance; this is a statement about what would tell cases apart, not a recommendation.

---

## (D) What a receiver can do with each kind of arrival

**D1. The theorem behind C-042 item 5.** Wikipedia "Majorization" (Geometric definition; Other definitions; Schur convexity): x is majorized by y exactly when x = Dy for a doubly stochastic D, and equivalently when Σh(x_i) ≤ Σh(y_i) for every convex h (it is enough to check equal totals and Σmax(0, x_i − t) for every t); symmetric convex functions are Schur-convex. The source cites Hardy, Littlewood & Pólya and Karamata (1932) only in references. **Maps.** One smearing step of C-042 sends each unit to two successor states with weights 1 − a and a, and each successor receives from exactly two predecessors with the same weights; on finitely supported amounts that is a doubly stochastic map (agent check). Item 5 (convex φ with φ(0) = 0 never rises) is then an instance of the majorization inequality (the Hardy–Littlewood–Pólya / Karamata theorem), with φ(0) = 0 used to pad supports with zeros; the "total excess over a threshold" in item 5 is exactly the Σmax(0, x − t) test the source names; the sum-of-squares drop in item 4 is the case h(x) = x². Item 6 (removal can raise the sum) fits because a lossy step is sub-stochastic, outside the theorem. **Breaks.** The Wikipedia page states the finite-vector form; the infinite-line form and Sherman's generalisation were not found in what was read.

**D2. The other side of the same theorem: saturating receivers gain from smearing.** Lee et al. 2018 (Abstract; Section 1): raising the diffuse fraction at fixed total irradiance raised modelled annual gross photosynthesis by about 0.94 % per 0.01 of diffuse fraction in a deciduous forest, because "sunlit leaves are often light saturated while shaded leaves receive little light", and spreading the light lifts shaded leaves more than it costs sunlit ones (citing Farquhar & Roderick 2003). **Maps.** The leaf light response is concave; for a concave response the same majorization theorem runs the other way, so smearing at fixed total can only raise the summed response. *Judgment:* whether smearing costs or helps a receiver depends on the curvature of the receiver's response, not on the medium. C-042 item 5 is the convex half. **Breaks.** Lee et al. is a model calibrated on eddy-covariance data, and clouds also change temperature and humidity (Section 1, p. 378), which they say are hard to separate.

**D3. Detection.** Wikipedia "Matched filter" (Derivation via matrix algebra): the best linear filter reaches SNR = sᴴR_v⁻¹s. In white noise (R_v = σ²I, agent step) this is Σs²/σ², the signal's energy, independent of its shape when the receiver knows the shape. **Maps.** If "what arrives" is an amplitude, smearing at fixed total Σs lowers Σs² (C-042 item 4 gives the exact drop), so a smeared-but-complete arrival is less detectable even by an ideal matched receiver; a faint-but-sharp one loses by the square of the kept fraction. If what arrives is itself energy, the comparison changes. Which reading applies is not settled by any source. **Breaks.** Coloured noise, unknown shape and counting noise were not covered.

**D4. Information and decisions.** Wikipedia "Blackwell's informativeness theorem" (Statement): an information structure obtained from another by passing its signals through a stochastic map (a garbling) is never better for any decision problem, and conversely. **Maps.** Smearing of where things land is a garbling of the landing position; no receiver decision can gain from it. Removal is not a garbling of the same kind; it lowers how much signal there is. **Breaks.** The theorem compares information structures, not amounts; it says nothing about a receiver that responds to the amount (D2).

**D5. Imaging.** Wang & Zhao (pp. 76 to 77): time-gated detection of ballistic photons underlies ballistic imaging in turbid media and works to optical thicknesses of several hundred. *Mapping:* the sharp share carries position; the diffuse total carries bulk properties (A2).

**D6. Work.** Gour et al. 2015 (abstract only read): in the resource theory of informational nonequilibrium the resource is a state's nonuniformity, consumed for instance in erasure, and conversion conditions are drawn as Lorenz curves (the majorization picture). Horodecki & Oppenheim 2013 (abstract only): fundamental limits on deterministic work extraction from small systems, with two different free energies for extraction and for formation. *Mapping:* mixing (noise-adding) operations can only lower nonuniformity, the same direction as C-042 item 5. *Breaks:* these are statements about thermodynamic states, not about signals crossing a medium; only abstracts were read.

---

## (E) Where each analogy breaks, plainly

- **Ocean optics.** Scattering is 3-D and partly backward; "sharp" means "inside a 1° cone"; total arriving depends on detector width; path lengths vary.
- **Turbid slabs.** Lossless slabs still lose transmitted total to reflection (as 1/L); collimated readings are contaminated by scattered light at large thickness.
- **Seismology.** Sharp/total split is in time windows and is a model fit; isotropic 3-D scattering; geometrical spreading; the ratio changes with frequency and region.
- **Atmosphere.** Both act at once; light goes back to space; one path per sun angle; secondary sources only for the numbers.
- **Tracers.** No sharp part; decay and dispersion interact through travel time, so they factor only without dispersion (agent derivation).
- **Cables.** No sharp part; removal and spreading share parameters.
- **Transmission lines.** Sharpness is pulse shape; reflections at mismatches.
- **Morphogen gradients** (Wartlick et al. 2009, Eqs. 2 to 4, section "Gradients formed by diffusion and linear degradation"): a steady exponential profile c0·e^(−x/λ) with λ = √(D/k) needs both spreading (D) and removal (k); "gradients formed by diffusion do not have a steady state" (same review, section "Gradients formed by diffusion"; this phrase is as reported by the page summary, not seen in raw text). So the exponential here is not removal alone, and its decay length mixes the two. Separate measurement of D and k is by long-time FRAP fits (same review). This is the clearest case found where an exponential fall with distance cannot be read as removal.
- **Transmission chains in psychology** (Mesoudi & Whiten 2008, Section 3, Fig. 1): Bartlett's chains showed loss of detail and assimilation to prior knowledge as two processes; later chains converge on stereotypes and on prior biases (Kalish et al. 2007; Griffiths et al. 2008, as reviewed). The review does not report separate measures of loss and distortion. Distortion here drives content toward a fixed prior, not toward a uniform spread, so it is not a smearing in C-042's sense.
- **Every system.** C-042's walk advances one step toward the surface on either heading, so arrival time is fixed and removal factors out exactly. Wherever travel time or path length varies with scattering (A1, A2, A3, A5, morphogens), removal and smearing interact and the clean factorisation of item 3 holds only approximately.

---

## (F) Searched, not covered, refused, and lapses

**Searched and opened (above):** ocean IOP/AOP pages; tissue and disordered-media transmittance; MLTWA seismology; direct/diffuse solar radiation; tracer moments; cable theory; Heaviside/telegrapher; majorization; Blackwell; matched filter; diffuse-light photosynthesis; resource theory of thermodynamics; morphogen gradients; transmission-chain experiments; modal dispersion in fibre (Wikipedia page had no length dependence or loss/dispersion separation; not used).

**Not found or not covered:** distance decay of knowledge spillovers (not searched); optical-fibre attenuation against dispersion measurement (only a thin Wikipedia page read); a source stating the exact moment results for passive dendrites (Agmon-Snir & Segev 1993); a source giving the first-order-decay zeroth-moment formula (Das & Kluitenberg 1996); the diffusive absorption length; the Kubelka–Munk K = 0 limit; Sherman's theorem and the infinite-line majorization form; how much scattered sunlight returns to space. Kac 1974 (Rocky Mountain J. Math. 4, 497 to 509, doi 10.1216/RMJ-1974-4-3-497) and Goldstein 1951, which by search snippet derive the telegrapher's equation from a two-direction persistent walk (the C-043 walk), were **not read**: the Project Euclid page returned empty. This is a lead for the prior-art sweep, unverified.

**Unreadable (scanned or image PDFs):** Gordon 1989, L&O (misclab.umeoce.maine.edu); Yu, Warrick & Conklin, moment method (literature.wolkersdorfer.info). Parker & van Genuchten 1984 was readable but has no moment section.

**Refusals (final for this session; not retried by any route):** accedacris.ulpgc.es (403, Canas et al. seismic paper); nottingham-repository.worktribe.com (403); data.zhenzhi.com (403, Agmon-Snir & Segev abstract); thermopedia.com (bot-protection access denied, two-flux page); infoscience.epfl.ch (429 with Retry-After, Kubelka–Munk paper); pubmed.ncbi.nlm.nih.gov (cookie wall, Arctic tundra diffuse-light paper); earth-prints.org (empty page). Redirects not followed: hukseflux.com/node/411 to a different domain's home page. Followed one redirect within k-state.edu, which led to an unrelated page; not pursued.

**Lapses (recorded as noticed; my only writable file is this one, so they are here rather than in a RESULTS.md):**
1. I made repeated requests to en.wikipedia.org (7), pmc.ncbi.nlm.nih.gov (4) and arxiv.org (3) before reading their robots files; I read them afterwards. None bans these pages or this agent. PMC sets a 1 s crawl delay and arXiv a 15 s crawl delay; the two arXiv abstract requests were consecutive and I did not time them, so the 15 s delay may have been broken once.
2. The fetch tool saved five PDFs it retrieved into Claude's own tool-results folder outside the run folder; I extracted text from three of them with a local PDFKit script into the session scratchpad. These are single papers read for this sweep, not a corpus, and nothing was installed.

Sources opened (full references):
- Mobley, C. D., Ocean Optics Web Book: "Inherent Optical Properties" https://www.oceanopticsbook.info/view/inherent-and-apparent-optical-properties/inherent-optical-properties ; "Measuring IOPs" https://oceanopticsbook.info/view/inherent-and-apparent-optical-properties/measuring-iops ; "Apparent Optical Properties" https://oceanopticsbook.info/view/inherent-and-apparent-optical-properties/apparent-optical-properties ; "K functions" https://oceanopticsbook.info/view/inherent-and-apparent-optical-properties/k-functions ; IOP overview https://www.oceanopticsbook.info/view/optical-constituents-of-the-ocean/level-2/iop-overview
- Hohmann, M. et al. 2021, "Direct measurement of the scattering coefficient", Biomed. Opt. Express 12(1):320–335, doi:10.1364/BOE.410248, https://pmc.ncbi.nlm.nih.gov/articles/PMC7899499
- Wang, B. X. & Zhao, C. Y. 2020, "The dependent scattering effect on radiative properties of micro/nanoscale discrete disordered media", arXiv:2003.13288, https://arxiv.org/pdf/2003.13288
- Del Pezzo, E. et al. 2019, "Study of the regional pattern of intrinsic and scattering seismic attenuation in Eastern Sicily (Italy) from local earthquakes", Geophys. J. Int. 218(2):1456–1468, doi:10.1093/gji/ggz208
- Sandia PVPMC, "Global Horizontal Irradiance", https://pvpmc.sandia.gov/modeling-steps/weather-and-design/irradiance-insolation/global-horizontal-irradiance/
- Wikipedia, "Diffuse sky radiation", https://en.wikipedia.org/wiki/Diffuse_sky_radiation
- Lee, M. S. et al. 2018, "Model-based analysis of the impact of diffuse radiation on CO2 exchange in a temperate deciduous forest", Agric. For. Meteorol. 249:377–389, doi:10.1016/j.agrformet.2017.11.016 (via https://par.nsf.gov/servlets/purl/10053897)
- Day-Lewis, F. D. & Singha, K. 2008, "Geoelectrical inference of mass transfer parameters using temporal moments", Water Resour. Res. 44, W05201, doi:10.1029/2007WR006750 (via https://water.usgs.gov/ogw/bgas/publications/WRR2008-Day-Lewis/WRR2008-Day-Lewis.pdf)
- Parker, J. C. & van Genuchten, M. Th. 1984, "Determining transport parameters from laboratory and field tracer experiments", Virginia Agric. Exp. Stn. Bull. 84-3
- Wikipedia, "Cable theory", https://en.wikipedia.org/wiki/Cable_theory
- Rinzel, J. & Rall, W. 1974, Biophys. J. 14(10):759–790, doi:10.1016/S0006-3495(74)85948-5 (abstract only)
- Redman, S. J. 1973, J. Physiol. 234(3):637–664, doi:10.1113/jphysiol.1973.sp010365 (abstract only)
- Wikipedia, "Heaviside condition", https://en.wikipedia.org/wiki/Heaviside_condition ; "Telegrapher's equations", https://en.wikipedia.org/wiki/Telegrapher%27s_equations ; "Telegraph process", https://en.wikipedia.org/wiki/Telegraph_process (does not cover the walk); "Modal dispersion", https://en.wikipedia.org/wiki/Modal_dispersion
- Wartlick, O., Kicheva, A. & González-Gaitán, M. 2009, "Morphogen gradient formation", Cold Spring Harb. Perspect. Biol. 1(3):a001255, doi:10.1101/cshperspect.a001255
- Mesoudi, A. & Whiten, A. 2008, "The multiple roles of cultural transmission experiments in understanding human cultural evolution", Phil. Trans. R. Soc. B 363:3489–3501, https://pmc.ncbi.nlm.nih.gov/articles/PMC2607337
- Wikipedia, "Majorization", https://en.wikipedia.org/wiki/Majorization ; "Blackwell's informativeness theorem", https://en.wikipedia.org/wiki/Blackwell%27s_informativeness_theorem ; "Matched filter", https://en.wikipedia.org/wiki/Matched_filter
- Horodecki, M. & Oppenheim, J. 2013, Nat. Commun. 4:2059, doi:10.1038/ncomms3059, https://arxiv.org/abs/1111.3834 (abstract only)
- Gour, G. et al. 2015, Phys. Rep. 583:1–58, doi:10.1016/j.physrep.2015.04.003, https://arxiv.org/abs/1309.6586 (abstract only)
