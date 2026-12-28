# p13-sources-surface: energy at a surface and in a medium (source check for S2, R2, S6, T6)

Agent-written, 2026-11-11, scratch work. No tracker, no ledger. All scripts are in this folder and
were run with `cd <this folder>; PYTHONDONTWRITEBYTECODE=1 /Users/will/Developer/obelisk/package/.venv/bin/python <script>`;
each script's output is saved beside it as `<script>_out.txt`.

Folder: `/private/tmp/claude-501/-Users-will-Developer-obelisk/d4e1903d-3bf1-4bc1-9d3d-f31bea4fa4ad/scratchpad/swarm/p13-sources-surface/`

## Verdicts

| id | verdict | label | one line |
|---|---|---|---|
| S2-a (conservation at a patch) | HOLDS UNDER STATED CONDITIONS | [SOURCE] [PROVED] | Physics gives absorbed + reflected + transmitted = 1 for each incoming channel (direction, frequency, polarisation), with no condition beyond energy conservation; the two-way split "sent back + taken in" is this law with transmission folded into "taken in", which is exact only if nothing passes through unchanged. |
| S2-b ("what is taken in is work that changes structure") | FAILS AS STATED, REPAIRED VERSION HOLDS | [SOURCE] [INFERENCE] | In every source, absorbed energy is first heat (or excitation); only a part changes structure, and only past a process-specific threshold or rate. Repaired: taken in = dissipated + carried onward; dissipated = structural change + what relaxes away. |
| S2-c (Kirchhoff addition) | HOLDS UNDER STATED CONDITIONS | [SOURCE] [INFERENCE] | For a linear, reciprocal surface in local thermal equilibrium, its efficiency at sending out equals its efficiency at taking in, channel by channel. Carried over: a soft patch (low rho) is also the patch that lets the interior's own field out most easily. This is new to S2 and constrains Phi_A. Under nonreciprocity, or far from equilibrium, the tie breaks. |
| S2-d (one rho per patch is enough for the cast) | HOLDS UNDER STATED CONDITIONS | [PROVED] [INFERENCE] | Real reflectance depends on angle, frequency and polarisation. Under W1 both arms meet the 45 degree surface at 45 degrees, as mirror images of each other, so one number per patch serves both arms if the patch is isotropic in the plane. |
| R2-a (structure sets reflectance) | HOLDS | [SOURCE] [COMPUTED] | Fresnel reflectance comes from the dielectric function, R = ((n-1)^2+k^2)/((n+1)^2+k^2). Measured examples: snow albedo falls as grains grow (0.848 to 0.747 for grain radius 100 to 1000 micrometres); amorphous films absorb more than crystalline ones; liquid SiGe reflects about 0.78 to 0.83, against about 0.60 for the crystal. |
| R2-b (absorbed energy changes structure) | HOLDS | [SOURCE] | Snow ageing (vapour diffusion, temperature gradient), photothermal crystallisation of an amorphous film, laser melting and regrowth: in each, absorbed energy rearranges the structure beneath the surface. |
| R2-c (direction: work taken in hardens the patch) | HOLDS UNDER STATED CONDITIONS | [SOURCE] [PROVED] [COMPUTED] | Both directions occur in nature. Hardening (crystallising LCO, melting Si/SiGe) is self-limiting, and with it the patch has exactly one rest state, globally attracting (proved). Softening (ageing snow, retreating ice) is self-reinforcing and can give two stable states, a fold, hysteresis and critical slowing (computed; ice-albedo and Daisyworld sources). R2 holds when reflectance rises with the structure that absorbed work builds. |
| R2-d (tipping in surface-feedback models) | HOLDS | [SOURCE] [COMPUTED] | Reproduced from the published equations. Budyko ice-line model: small ice cap is a sink, large ice cap a saddle, fold near A = 211.6 (paper: about 212). Daisyworld: temperature is held at 19 to 31 C while a bare planet would run from 3 to 61 C; collapse at the edge is abrupt (30.5 to 62.1 C between L = 1.54 and 1.56), with hysteresis. |
| S6 / T6-a (removal versus redistribution are separate coefficients) | HOLDS | [SOURCE] [COMPUTED] | Radiative transfer: extinction = absorption + scattering. Beer-Lambert governs only the unscattered part, exp(-(mu_a+mu_s)d). Computed: equal extinction with pure removal or pure scattering gives the same collimated transmission (0.135 vs 0.135) but totally different totals. |
| S6 / T6-b (how experiment tells them apart) | HOLDS | [SOURCE] [COMPUTED] | Collimated (ballistic) transmission measures only the sum; total reflection plus total transmission, measured over all directions (integrating sphere, inverse adding-doubling, diffusion fits), separates the two. This is the published version of p04's "two straight lines" test. |
| S6-c (correction: physical smearing also returns energy backward) | FAILS AS STATED, REPAIRED VERSION HOLDS | [COMPUTED] [INFERENCE] | S6(b)'s walk only ever moves down or across, so its total arrival holds. A physical scattering medium also scatters backward: with no removal at all, 52% returns to the entry side at scattering depth 2, and the far-side total falls roughly like 1/depth. Repaired: under forward-only smearing the total holds; under isotropic smearing the total falls algebraically; under removal it falls exponentially. These are three separable signatures. |
| PRB (partially reflecting boundary for persistent-walk transport) | HOLDS | [SOURCE] [COMPUTED] | The exact boundary rule for a telegraph walker: outgoing density = rho times incoming density, equivalently net flux = -eps v P with eps = (1-rho)/(1+rho). Diffusive limit: Robin condition. Monte Carlo reproduces the paper's mean absorption time b/(v eps) + alpha b^2/(2v^2) to within 0.4%. This is the transport form S2 takes when the medium is S6(b). |

## Exact statements

### Sources opened (what each says, its assumptions, and how much was read)

**K1. Park, Asadchy, Zhao, Guo, Wang, Fan, "Violating Kirchhoff's law of thermal radiation in semitransparent structures", arXiv 2105.08954 (ACS Photonics 2021).** Read: the full text that the reader returned (pp. 1 to 23, including references). [SOURCE]
- Energy balance (their eqs 1 to 4): for energy arriving from side 1, alpha_1 + t_1 + r_1 = 1. For what side 1 receives, epsilon_1 + t_2 + r_1 = 1, and the same with 1 and 2 swapped. This assumes only energy conservation, at one frequency and incidence channel.
- Kirchhoff's law in their wording: emissivity equals absorptivity "for a given angle-polarization and frequency". It is "generally obeyed by any system that satisfies the Lorentz reciprocity"; once reciprocity is broken (for example by a magneto-optical material) emissivity and absorptivity can differ. In the semitransparent case the contrast between them equals the transmission contrast |t_1 - t_2|.
- Original citations given there: Kirchhoff 1860 (Ann. Phys. 185, 275); Planck 1914, The Theory of Heat Radiation; Howell et al., Thermal Radiation Heat Transfer, 7th ed.

**K2. Wikipedia, "Kirchhoff's law of thermal radiation"** (secondary; read through the fetch tool's summary only). Statement: in thermodynamic equilibrium, at each wavelength (and the same direction and polarisation), emissivity equals absorptivity. Emissivity cannot exceed 1 because absorptivity cannot, by energy conservation. A good reflector is a poor absorber. [SOURCE, secondary]

**F1. Ricciarelli et al., "Impact of surface reflectivity on the ultra-fast laser melting of silicon-germanium alloys", arXiv 2303.15977.** Read pp. 1 to 10. [SOURCE]
- R = [(n-1)^2 + k^2]/[(n+1)^2 + k^2] at the air/material interface, from the dielectric function (their eqs 6 to 8). Normal incidence is assumed, and the layer is opaque: absorption dies out within about 5 nm, so the absorbed fraction is 1 - R.
- The melting threshold and the melt depth are set by (1 - R). Crystalline SiGe has R of about 0.60 at 308 nm; liquid SiGe has R of about 0.78 to 0.83 (their Table 2). Liquid reflectivity is highest near the melting point and falls with temperature. The liquid "acts as a metal".

**F2. Hu, Sklénard, Vels, Romanyuk, Turlo, "Critical role of phase-dependent properties in modeling photothermal sintering of LiCoO2 cathodes", arXiv 2604.21842.** Read the main text, pp. 1 to 15. [SOURCE]
- Measured A = 1 - R - T, with alpha = (1/d) ln[(1-R)^2/T]. The amorphous film absorbs more than the crystalline one everywhere from 300 to 1500 nm (up to about 52.5% more near 1200 nm). The crystalline film has higher reflectance. The absorbed power density goes as (1-R)alpha.
- "Self-limiting" flash annealing: "once crystallization proceeds and κ increases while absorptance drops, subsequent pulses couple less energy into the film and peak temperatures naturally saturate". The authors name the "feedback loop between crystallization kinetics, changing absorption, and self-limiting temperature rise" as the next modelling step. They did not model it; they modelled the two phases separately.

**F3. Snow.** [SOURCE, abstracts and one extract]
- Warren 1982, "Optical properties of snow", Rev. Geophys. 20, 67 (full abstract via OpenAlex): "Grain size normally increases as the snow ages, causing a reduction in albedo". The near-infrared albedo is very sensitive to grain size, while the visible albedo is not but is affected by impurities and thickness.
- Wiscombe & Warren 1980, J. Atmos. Sci. 37, 2712 (abstract, truncated in the record): the model has one adjustable parameter for deep snow, an effective grain size; it uses delta-Eddington multiple scattering with Mie single scattering; "The decrease in albedo due to snow aging can be mimicked by reasonable increases in grain size".
- Flanner & Zender 2006, JGR 111, D12208 (abstract): snow ageing changes reflectance on timescales of days. Vapour diffusion driven by curvature differences causes rapid albedo decay in the first day; after that the vertical temperature gradient dominates grain growth. Different snow states move albedo by 0.12 or more within 14 days. This "influences the strength of snow albedo feedback".
- Flanner et al. 2021, SNICAR-ADv3, GMD 14, 7673 (extract via fetch, about 200k of 257k characters): broadband albedo of 0.848 to 0.747 for effective radius 100 to 1000 micrometres, "primarily in the NIR".

**E1. Widiasih, "Dynamics of the Budyko energy balance model", arXiv 1105.4918 (SIAM J. Appl. Dyn. Sys. 2013).** Read pp. 1 to 11, 19 to 20 and 22; the core proof pages were skipped. [SOURCE]
- Model: R dT/dt = Q s(y)(1 - alpha(eta,y)) - (A + B T) - C(T - Tbar), with y = sin(latitude), s(y) = 1 - 0.482(3y^2-1)/2, and an albedo that steps from water (alpha_1) to ice (alpha_2) at the ice line eta. The ice line moves as d eta = eps (T(eta) - T_c), with eps much less than 1.
- Theorem 3.3: for eps small enough there is a one-dimensional, locally exponentially attracting invariant manifold. Corollary 3.5: with the parameters used, "the ice free Earth and the big ice cap are unstable while the small ice cap and the snowball earth are stable". The big ice cap is a saddle and the small one a sink. The fold in A is near A = 212, eta = 0.6, with boundary bifurcations near A = 186 and 198.

**E2. Bensid & Díaz 2019, DCDS-B (abstract only, via OpenAlex).** In a simplified Budyko diffusive model the bifurcation curve in the solar parameter is S-shaped; the decreasing part is unstable and the increasing part stable. [SOURCE, abstract]

**E3. Watson & Lovelock 1983, "Biological homeostasis of the global environment: the parable of Daisyworld", Tellus 35B, 284.** Read the author-hosted text (jameslovelock.org) through the fetch tool's extraction, so the equations passed through an automated transcription of an OCR'd scan. Treat it as [SOURCE] with a transcription risk.
- d a_w/dt = a_w(x beta - gamma) and the same for black daisies, with x = p - a_w - a_b. beta(T) = 1 - 0.003265(22.5 - T)^2.
- Planetary albedo A = a_g A_g + a_w A_w + a_b A_b. The energy balance is sigma(T_e+273)^4 = S L (1 - A). Local temperature T_i = q'(A - A_i) + T_e.
- Parameters: A_w = 0.75, A_g = 0.5, A_b = 0.25, gamma = 0.3, p = 1, S = 9.17e5 erg cm^-2 s^-1, q' = 20.
- The authors say the system "may exhibit hysteresis". The Wikipedia article on Daisyworld (fetched) adds that regulation holds over "a broad range" of luminosities and fails at the extremes.

**T1. Angelani, "Run-and-tumble particles, telegrapher's equation and absorption problems with partially reflecting boundaries", arXiv 1601.04845.** Read the full text, pp. 1 to 13. [SOURCE]
- Equations: dP_R/dt = -v dP_R/dx - (alpha/2)P_R + (alpha/2)P_L, and the same for P_L. Then P = P_R + P_L and J = v(P_R - P_L) satisfy the telegrapher's equation.
- Partially reflecting walls (eqs 18 to 19): P_R(a) = gamma_a P_L(a) and P_L(b) = gamma_b P_R(b). Here "reflection coefficient gamma (absorption coefficient eta = 1 - gamma)" means a particle arriving at the wall is either reversed or absorbed.
- Equivalent flux form (eqs 20 to 22): J(b) = eps_b v P(b), with eps = (1-gamma)/(1+gamma) = eta/(2-eta).
- Brownian limit (v and alpha both large with D = v^2/alpha fixed, and eps v tending to k): the radiation (Robin) condition J = kP.
- Results: mean absorption time on [-b,b] with equal walls, starting at 0, is tau = b/(v eps) + alpha b^2/(2v^2) (eq 58). With no tumbling, the probability of absorption exactly at t = b/v is 2eps/(eps+1) exp(-b alpha/(2v)) (eq 71).
- The paper states that this boundary rule does not cover particles that stick to the wall.

**T2. Li et al., "Inverse diffusion approximation for extraction of scattering and absorption coefficients in highly scattering media", arXiv 2411.11887.** Read the full text and appendix. [SOURCE]
- Radiative transfer equation (S.1): (1/v d_t + sigma_a + sigma_s + s.grad) I = (scattering integral) + Q, with extinction sigma_t = sigma_a + sigma_s.
- Diffusion approximation: D = 1/(3(mu_s' + mu_a)) with mu_s' = (1-g)mu_s, and mu_eff = sqrt(mu_a/D).
- Partial-current boundary condition (S.13 to S.16): the outward hemispheric intensity equals the Fresnel-reflected inward intensity, which gives phi - 2AD n.grad(phi) = 0 with A = (1 + 3∫R cos^2 sin)/(1 - 2∫R cos sin), citing Contini, Martelli & Zaccanti 1997.
- Validity: the slab must be several transport lengths thick, and mu_a must be much less than mu_s'.

**B1. Blaney, Sassaroli, Fantini, "Method for measuring absolute optical properties of turbid samples in a standard cuvette", arXiv 2209.06919 (Appl. Sci. 2022).** Read pp. 1 to 2, 6 to 8, 11, 18 and 20 to 22. [SOURCE]
- There are two options. One can measure a coefficient that couples absorption and scattering, mu_t or mu_eff, or one can separate mu_a and mu_s'. "Only option 2 allows for careful quantitative analysis".
- Ordinary spectrometers measure non-diffuse (collimated) transmittance. In a turbid sample this is "confounded by scattered light", so mu_a is "overestimated and its spectral dependence distorted".
- Separation is done with integrating spheres (total diffuse reflectance and total diffuse transmittance) or with frequency- or time-domain diffuse measurements.
- Diffuse measurements actually determine mu_s' n_i and mu_a/n_i, so the refractive index (the boundary) cross-talks with the recovered coefficients.

**B2. Xie et al., "Methodology development and evaluation of optical properties characterisation of small size tissue samples", arXiv 2107.04909.** Read pp. 1 to 5, 9, 11 and 13 to 16. [SOURCE]
- "Direct methods" rest on the Beer-Lambert law and need very thin samples, "to allow only single scattering events".
- The indirect standard is integrating-sphere total R and total T inverted by inverse adding-doubling (Prahl, van Gemert & Welch 1993, Appl. Opt. 32, 559).
- A known failure is "cross-talk" between mu_a and mu_s' where absorption is very high. Light lost through the sample's sides biases the result.

### Claims restated precisely

**S2-a.** Definitions: at a surface patch s, energy arrives per unit time in a channel c (direction, frequency, polarisation). Let R_c, A_c and T_c be the fractions returned to the outside, dissipated in the surface layer, and passed through into the interior unchanged. Assumption: energy is conserved and the patch stores nothing in steady state. Statement: R_c + A_c + T_c = 1 for each channel (K1 eq 1; F2 eq 6). S2's two-way split with "taken in" = A_c + T_c is the same law. S2's form, sent back = rho I and taken in = (1-rho) I, is this law with rho = R_c.

**S2-b (repaired).** "Taken in" = A + T. Of that, T is carried onward into the interior medium and is dissipated somewhere deeper, re-emitted, or passes out elsewhere. A is first heat or excitation; only a part of it changes structure, and only where a process threshold or rate is met (melting threshold in F1; crystallisation and decomposition thresholds in F2; grain-growth rates in F3). Statement: work changing structure ≤ A·I ≤ (1-rho)·I, with equality only in an idealised limit.

**S2-c (Kirchhoff carry-over).** Assumptions (K1, K2): linear, Lorentz-reciprocal, and in thermal equilibrium (or local thermal equilibrium for thermal emission). Statement: for each channel the emissivity epsilon_c equals the absorptivity A_c, and for an opaque patch A_c = 1 - R_c. Carry-over [INFERENCE]: if the interior's field through patch s is emission from the interior, and the conditions hold, then the patch's out-coupling efficiency equals 1 - rho_s, where rho_s is the same number that governs what it sends back. A soft patch then takes in most and also lets the interior out most. A model that sets Phi_A and rho independently is a nonreciprocal (or far-from-equilibrium) surface, and should say so.

**S2-d.** Under S3 the down arm travels along -h and the across arm along -r. The surface r = 1 - h has unit normal (1,1)/sqrt(2) in the (r,h) half-plane. The angle between the arm direction (0,-1) and the inward normal -(1,1)/sqrt(2) satisfies cos = 1/sqrt(2), so the incidence is 45 degrees; the same holds for (-1,0). The two arms are mirror images under reflection through the normal. Statement: for a patch that is isotropic in its own plane and reciprocal, both arms see the same reflectance, rho_s(45 degrees). [PROVED]

**R2-c.** Patch model: ds/dt = k(1 - r(s)) I - lambda s, with k > 0, lambda > 0, I ≥ 0, and r taking values in [0,1].
- (H) If r is nondecreasing, there is exactly one rest state s* ≥ 0, and every solution converges to it monotonically. There is no hysteresis in I.
- (S) A second stable rest state exists only if k I sup_s(-r'(s)) > lambda. Under that condition there can be two stable states separated by an unstable one, with folds at the ends of a window in I, and the recovery rate goes to zero at each fold.

**S6/T6.** Medium between a place and the surface, with removal rate mu_a (S6(a)'s gamma) and redistribution rate mu_s. The unscattered (sharp) part arriving after path length d is exp(-(mu_a + mu_s) d), whatever the split. The total arriving at all exits depends on the split and on the angular law of redistribution. Three cases:
- removal only: the total falls as exp(-mu_a d);
- forward-only redistribution (S6(b)): the total is constant;
- isotropic redistribution: the far-side total falls roughly as 1/d, and a matching amount comes back to the entry side.
Measuring the sharp part and the totals on both sides identifies all three.

**PRB.** In the two-heading walk of S6(b) meeting the surface, let P_in be the density arriving and P_out the density leaving in the mirror heading. The boundary rule is P_out = rho P_in, which is exactly Angelani eq 18 with gamma = rho and the headings relabelled by the 45 degree mirror (down to out, across to up). The flux form is J_into-surface = eps v P with eps = (1-rho)/(1+rho). In the diffusive limit this becomes the Robin rule, equivalently the extrapolated boundary phi - 2AD n.grad(phi) = 0, where A rises from 1 as the surface reflects more.

## Proofs and computations

**Proof of S2-d.** Given above in Exact statements: direct computation of the cosines; the mirror symmetry follows because (0,-1) and (-1,0) are exchanged by reflection in the line through the normal (1,1). [PROVED]

**Proof of R2-c (H).** Let f(s) = k(1 - r(s))I - lambda s. If r is nondecreasing, then 1 - r is nonincreasing, so f is strictly decreasing because of the -lambda s term. Also f(0) = k(1 - r(0))I ≥ 0, and f(s) ≤ kI - lambda s tends to -infinity. Hence f has exactly one zero s* ≥ 0 (s* = 0 only if r(0) = 1 or I = 0). For the one-dimensional autonomous ODE ds/dt = f(s), the sign of f(s) is the sign of (s* - s), so s(t) moves monotonically toward s* and cannot cross it. A rest state that is unique for every I leaves no room for hysteresis. [PROVED]

**Proof of R2-c (S), necessary condition.** If kI sup(-r') ≤ lambda, then f'(s) = -kI r'(s) - lambda ≤ 0 everywhere, so f is nonincreasing. Then f's zero set is a single point or an interval, and no two stable states are separated by an unstable one. So a second, separated stable state needs kI sup(-r') > lambda. [PROVED] Folds and critical slowing in the example: [COMPUTED] `feedback_sign.py` (output in `feedback_sign_out.txt`), with r_S(s) = 0.8 - 0.6/(1+e^{-20(s-0.5)}) and k = lambda = 1.
- Bistable window: I from 0.85 to 1.50 (sweep up versus sweep down; at I = 1.0 the two stable states are s = 0.202 and 0.798).
- Recovery rate on the lower branch: 0.97, 0.85, 0.74, 0.64, 0.46, 0.32 and 0.21 at I = 1.0, 1.3, 1.4, 1.45, 1.5, 1.52 and 1.53.
- The hardening case r_H, swept the same way, shows max |up - down| = 0.0.

**Budyko reproduction.** [COMPUTED] `budyko.py`, output `budyko_out.txt`.
- Model as in E1 eqs 2.7 to 2.9, with an exact integral and the ice-line albedo set to the average.
- Parameter values: Q = 343, B = 1.9, C = 3.04, alpha_1 = 0.32, alpha_2 = 0.62, T_c = -10. These are [MEMORY] of the Tung set; E1 cites the set but its pages read here do not list it.
- At A = 202 the ice-line equilibria are eta = 0.2455 (saddle) and 0.9487 (sink); the paper gives about 0.2 and 0.95 or 0.962.
- Fold at A ≈ 211.64 (paper: near 212). Snowball edge where T(0) = T_c near A ≈ 186; ice-free edge near A ≈ 198.7 (paper: 186 and 198). The source's structure is reproduced.

**Daisyworld reproduction.** [COMPUTED] `daisyworld.py`, output `daisyworld_out.txt`.
- E3 equations and parameters, with a seed of 0.01 for absent daisies and luminosity swept up then down.
- Daisies persist for L from 0.72 to 1.54 on the way up and from 0.64 to 1.20 on the way down: hysteresis at both ends.
- Over 0.72 to 1.54, T_e stays between 19.3 and 30.5 C, while a bare planet would go from 3.2 to 61.1 C.
- Collapse on the way up: T_e jumps from 30.5 to 62.1 C between L = 1.54 and 1.56.
- Caveat: the hysteresis is partly a seeding effect. A hot bare planet cannot be colonised from a 0.01 seed because the local temperature puts beta = 0. That is the model's real behaviour under that seed rule, which is not stated in the source.

**Slab Monte Carlo.** [COMPUTED] `slab_mc.py`, output `slab_mc_out.txt`.
- Index-matched slab of depth d = 1, normal collimated beam, isotropic scattering, 200,000 photons.
- With mu_t = 2 in all three cases (pure removal, pure scattering, half and half): collimated T_c = 0.1350, 0.1354 and 0.1365, against exp(-2) = 0.1353.
- The totals are different. Pure removal: R = 0, T_diffuse = 0, A = 0.865. Pure scattering: R = 0.516, T_diffuse = 0.348, A = 0. Half and half: R = 0.112, T_d = 0.055, A = 0.697. R + T + A = 1.0000 in every case.
- Pure scattering, mu_s = 2, d = 0.5, 1, 2, 4, 8: far-side total = 0.659, 0.481, 0.309, 0.180, 0.096 (roughly 1/d at large d); entry-side return = 0.34, 0.52, 0.69, 0.82, 0.90; the sum is always 1.

**Telegraph wall check.** [COMPUTED] `telegraph_wall.py`, output `telegraph_wall_out.txt`.
- Event-driven Monte Carlo on [-1,1] with v = 1 and tumble rate alpha = 2 (direction reverses at rate alpha/2), 200,000 walkers.
- gamma = 0, 0.5, 0.9 give eps = 1, 0.333, 0.053. Mean absorption time (Monte Carlo against eq 58): 1.9998 vs 2.0000, 4.0148 vs 4.0000, 20.0107 vs 20.0000. Probability of absorption at t = b/v (against eq 71): 0.366 vs 0.368, 0.184 vs 0.184, 0.0365 vs 0.0368. The reflected fraction per hit equals gamma.

**Robin coefficient from Fresnel.** [COMPUTED] `robin_A.py`, output `robin_A_out.txt`. Inside index n = 1, 1.33, 1.4, 1.5, 2.0 gives hemispheric internal reflectance 0, 0.472, 0.529, 0.596, 0.790 and A = 1, 2.52, 2.95, 3.63, 8.12. The value 2.95 at n = 1.4 agrees with the commonly quoted figure, which is [MEMORY].

## What the sources support, correct or add, claim by claim

- **S2.**
  - Supported: the conservation core, exactly and without conditions.
  - Corrected: "taken in" is not all work on structure (S2-b). Transmission is a third outcome distinct from "lost at the surface", which was withdrawn: it is energy carried onward into the interior, not lost. Whether the model wants it is the owner's question, since it needs an interior medium with its own transport.
  - Added: Kirchhoff (S2-c) ties the field the patch lets out to the same rho. This is the strongest new constraint, and it bears on T3/T4 (p01's net flow J = (1-rho)I - Phi): under reciprocity, Phi through the patch carries a factor (1-rho) too.
- **R2.**
  - Supported: structure sets reflectance, and absorbed energy reworks structure.
  - Corrected: the direction is not universal. Hardening under absorbed work is physically real (crystallising films, metallic melts) and self-limiting, but snow and ice show the opposite sign, which runs away and tips.
  - Added: the sign of dr/ds decides between one stable state and bistability with hysteresis (proved and computed). W21's "threshold beyond which combustible" sits naturally in the softening sign, or in a hardening that saturates and then fails, as with F2's decomposition threshold [INFERENCE]. The literature calls the self-limiting branch "self-limiting" in so many words (F2).
- **S6/T6.**
  - Supported: removal and redistribution are distinct, independently identifiable coefficients, and the published test is exactly sharp part against totals (B1, B2, T2). This agrees with p04.
  - Corrected: physical redistribution is not forward-only. A model that lets the medium smear only "down" and "across" has chosen a forward-only medium, and should say so, because with isotropic smearing much of what is cast returns to the place's side. With partial reflection at the cone surface, the medium and the surface together become the partially reflecting boundary problem (PRB).
  - Added: the exact boundary rule and its diffusive limit.

## Testable hypotheses

1. **Sharp part against totals (synthetic, yes).** In a synthetic world with a known medium, measure (i) the arrival at the two cast points and (ii) the total over the strip plus anything returning to the place's side, both against d. Prediction: log(i) is linear in d with slope -(gamma + switching rate), and (ii) is flat (forward-only smearing), algebraic (isotropic smearing) or exponential (removal). Refuted if (i) is not exponential in d, or if (ii) fits none of the three shapes.
2. **Reciprocity tie (synthetic, yes; real data, only with independent measures of in and out).** At each patch, measure the fraction of arrivals returned (rho) and, separately, how readily the interior's field passes out through it. Prediction under a reciprocal surface: out-coupling = 1 - rho, patch by patch. Refuted by patches where both are high or both are low. A refutation means the surface is nonreciprocal, which is itself a finding.
3. **Sign of the feedback (synthetic, yes).** Light one patch with slowly rising then falling I and record its returned fraction. Prediction: under hardening there is no hysteresis and the return rises smoothly. Under softening there is a window of I with two states, jumps at its ends, and a recovery time after a small kick that grows without bound near each jump. Refuted if hysteresis appears with a monotonically rising r, or if a jump occurs without the recovery time lengthening first.
4. **Lingering before uptake (synthetic, yes).** For the two-heading walk between the place's region and a surface of reflectance rho, the mean time before energy is taken in is (path)/(v eps) + (diffusive term independent of rho), with eps = (1-rho)/(1+rho). Prediction: halving 1-rho roughly doubles the first term. Refuted by Monte Carlo deviating beyond sampling error, which would mean the boundary rule is not the telegraph one.
5. **Self-limiting uptake (synthetic, yes).** Under hardening, the energy taken in at a patch per unit arrival falls as structure builds and saturates at k I/(kI + lambda)-type values, as in p07. Refuted if uptake per unit arrival rises with accumulated uptake, which would be the softening sign.

## What rests on what

- S2-a rests only on energy conservation (the K1 sources) and on S2's own words (W20). S2-b and S2-c rest on S2-a and on the source conditions: reciprocity and local equilibrium for S2-c. Their carry-over to the model is [INFERENCE], and S8 (held far from equilibrium) may void S2-c; that is open.
- S2-d rests on S3 (the 45 degree cone and W1's two arms) and on assuming the patch is isotropic.
- R2-c rests on S2's form (rho = r(structure)) and on a chosen build law ds/dt = k(taken in) - lambda s. The build law is a construction, not the owner's words and not derived; it is the same law p07 uses. W17's "catalyst" remark is the owner's caution, not a rule.
- S6/T6 rest on S6's two candidates. The correction rests on the slab computation and the RTE (T2). PRB rests on S6(b), S2's form and the T1 boundary rule, with the 45 degree mirror relabelling from S3.
- Owner's words used: W17, W20 and W21 (quoted in the brief). No approved theory text is relied on; CURRENT-POSITION section 5 says work, energy and residual are distinct and no law is selected, and nothing here selects one.

## Not done

- The Kirchhoff original (Kirchhoff 1860), Planck 1914 and a radiative-heat-transfer textbook were not opened. Kirchhoff is sourced from K1 (full text) and Wikipedia (summary).
- Watson & Lovelock was read only through an automated extraction of an OCR'd text. Wiscombe & Warren 1980, Warren 1982, Flanner & Zender 2006 and Bensid & Díaz 2019 were read at abstract level only.
- No source on surface roughness and reflectance (Beckmann-Spizzichino, moth-eye structures) was opened. Structure-to-reflectance rests on Fresnel (F1), grain size (F3) and phase (F2).
- Prahl, van Gemert & Welch 1993 (inverse adding-doubling) and the IAD manual were not opened beyond the repository page, which does not state the collimated-transmission rule. That rule is sourced from B1 and B2.
- The Tung parameter values in `budyko.py` are from memory, though the outputs match the paper's stated equilibria and fold.
- The 1/d law for diffusive transmission is shown only by the computation; no source was opened for it.
- Not done: a joint model of the cone surface with the two-heading medium and partial reflection in the cone's own coordinates (PRB is stated by mapping, not simulated on the cone), and no tie-in to S7's loop threshold.
