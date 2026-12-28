# W4. Collective activation as waves and clusters over a field: what the record proves, what it refutes, and how to estimate the field without dots

Agent-written 2026-11-09 (CST), strand W4 of the wave pass. Brief: `BRIEF.md` in this folder, including §4 (H-M), added 10:48 CST.

**Checks.** Standard library only, run as `python3 -E -s -B` from `code/W4/`. Each check's output is saved beside it:
- `check1_likelihood_phase.py` → `check1_output.txt`
- `check2_hawkes_cone.py` → `check2_output.txt`
- `check3_compass_waves.py` → `check3_output.txt`
- `check4_mimetic_threshold.py` → `check4_output.txt`

**Not done.** No other file was edited. Nothing was installed, downloaded as data, fitted or committed. No session was messaged. The Firecrawl connector ran out of credits during the pass, so two papers were read through the alphaXiv reader instead; nothing else was affected. The local series in `notes/cone-model/dynamics-test/` were only inspected for their column names, not analysed.

## 1. Answer

1. **"No dots, only waves and probability" has one exact mathematical meaning.** The state is the intensity field Λ of a point process, possibly a random one (a Cox process). The dated, coded records are a sample drawn from that field. This is proved in T1 below. The dots are the observations, never the state.
2. **Nothing about the field is lost by giving up the dots.** The counting measure of the events is sufficient for Λ. What is lost is only the identity of each event (who, which unit), unless the field is lifted to carry that mark as one more coordinate.
3. **Probability is readable from the field exactly (Q10).** The chance of no event in a region B is exp(−∫_B Λ), and the chance of one event in a small cell dx is Λ dx.
4. **The "electron" part, a complex amplitude with phase, cannot be seen in event records directly.** If Λ = |ψ|², the phase of ψ leaves the likelihood of any snapshot unchanged (T2). It shows only through a stated dynamics that turns phase into later changes of Λ. So a wave function earns its keep only if a fixed, small law for ψ predicts paths of Λ that a real field with the same number of parameters cannot.
5. **Self-exciting point processes and neural fields are one family, not rivals.** The mean-field limit of a spatially extended nonlinear Hawkes process is the Amari neural-field equation (Chevallier, Duarte, Löcherbach and Ost 2018, read this session). So "points or waves" is not a choice of model. It is a choice of level: the events are samples, and the field is their large-population law.
6. **Finite speed (Q5) holds for a self-exciting model exactly when its kernel lies inside a cone (T4).** The usual kernels (Gaussian or power law in distance, as in crime, earthquake and riot fits) leak beyond every cone. A subcritical self-exciting process makes decaying pulses with a definite apparent speed, not lasting waves.
7. **A loop that keeps turning without fresh shocks needs a nonlinear field with refractoriness or depletion (T6).** A linear self-exciting loop decays if its gain is below 1 and explodes if above. An excitable ring carries one pulse round indefinitely at constant size and finite speed.
8. **The record supports waves and clusters of collective activation, with measured speeds in two cases:**
   - **The Mexican wave.** Farkas, Helbing and Vicsek (2002) analysed 14 waves: about 12 m/s (20 seats/s), 6 to 12 m wide, and more often clockwise. A few dozen people trigger one, and an excitable-medium model with active and refractory states reproduces its size, form and speed. This is a wave of human activation on a ring, at finite speed, with a preferred direction.
   - **The 2005 French riots.** Bonnasse-Gahot et al. (2018) fitted daily police counts in 853 municipalities over 44 days from one shock at Clichy-sous-Bois.
     - A model in which every site is equally influenced by every other (the common-shock null) makes all sites peak at once. It loses to the distance-dependent model by ΔAIC = −438.
     - The fitted influence fell off with distance (scale 36 km), plus a constant long-range share of 0.06.
     - So the riot travelled as a wave around Paris, with no rioters moving.
9. **The record refutes two things:**
   - **independent events** for riot and protest waves (Myers 2000; Bonnasse-Gahot et al. 2018);
   - **a pure common shock** for the 2005 French riots.
10. **The record does not support strict geographic finite speed as a general law.** Diffusion often runs through media and network ties: 1960s riots along media markets (Myers 2000), the 1960 sit-ins through news media (Andrews and Biggs 2006), and a non-local share even in France. For the model this is not a defeat, because the compass is not geography. But **I found no study of a wave travelling round a functional exchange-loop compass.** That claim is untested anywhere I searched (§7).
11. **Recurrence is common, and nested periodicity has been claimed.**
    - **Recurrence.** On Facebook, 40% of popular image memes that began in 2014 came back in later bursts, a mean of 32 days apart (Cheng, Adamic, Kleinberg and Leskovec 2016).
    - **Nested periodicity.** Turchin (2012) reports two superposed cycles in US political violence, 1780 to 2010: a secular wave and a 50-year oscillation. Only the abstract was read, and the claim rests on one realization of about four periods.
12. **On H-M (his hypothesis that things travel mimetically, like travelling waves and clusters).**
    - **Proved as a mechanism.** Imitation that needs affirmation from several neighbours (complex contagion) travels as a front at finite speed over clustered, spatial-like ties, and it survives a few long ties (check 4).
    - **Refuted as a general law.** Imitation that needs one contact (simple contagion) loses every wave signature once 1% of ties are long. It then looks like a common shock.
    - **So H-M is true for some contents and false for others.** The test is in §8.
13. **The decisive test on the model's data** uses the activation centroid on the compass, c₁(t) = (λ_outer − λ_inner) + i(λ_output − λ_input), which is the model's own (x, z) weighted by activation (T9). Wave and its rivals are told apart by:
    - its phase winding;
    - the order of quadrant peaks from wherever an episode starts;
    - lags that add up between adjacent quadrants;
    - the amplitude after a turn with no new shock.

    The one test that only a wave passes is **start-point invariance across episodes** (§5).

## 2. Theorems and derivations

### T1. Points against field: the likelihood (Daley and Vere-Jones)

**Statement.** Let N be a point process on a window W (space × time, or the model's coordinates × time) with conditional intensity λ*(x | history). Its density against a unit-rate Poisson process is

  L = exp(∫_W (1 − λ*)) · ∏_i λ*(x_i).

For a Cox process directed by a random field Λ, the points given Λ are Poisson with mean measure Λ. Then:
- (a) the likelihood of a field Λ given the record is exp(−∫_W Λ) ∏_i Λ(x_i);
- (b) the counting measure N is sufficient for Λ, so the posterior over the field depends on the record only through where and when events fell;
- (c) P(N(B) = 0 | Λ) = exp(−∫_B Λ), and P(one event in dx | Λ) = Λ(x)dx + o(dx).

**Proof.**
- The density is Daley and Vere-Jones, *An Introduction to the Theory of Point Processes*, vol. I, §7.2 to §7.3 [memory for the section numbers]. The same formula is restated in Iakovlev and Lähdesmäki (ICLR 2025, eq. 2), read this session as a Lune passage.
- (a) is that density with λ* = Λ, which holds because given Λ the Cox process is Poisson.
- (b) follows by factorisation: the likelihood depends on the data only through the points' locations.
- (c) gives the Poisson void and first-order probabilities. ∎

**What it settles.**
- His "no dots, only the expressions of wave functions and probability" means: the model's state is Λ, a field over reality, and the coded records are draws from it. Q1 and Q10 are met exactly.
- **Kept:** everything the record says about the field.
- **Lost:** event identity, unless marks (unit, actor) are added as coordinates of the field.
- So the identity-or-lattice choice in `DECISION-FIXED-CELLS.md` §2.5 becomes this: a field on fixed sites, with identity carried, if wanted, as a mark coordinate.

**Check.** `check1` (a): a 64-site ring with Poisson counts; the log-likelihood is −141.379716279.

### T2. The phase of a complex amplitude is not identifiable from events, except through dynamics

**Statement.** Let Λ = |ψ|².
- (a) For any snapshot record, the likelihood is the same for ψ and for ψ·e^{iφ(x)}, for every phase function φ.
- (b) If ψ evolves by a fixed unitary law U_t, then |U_t ψ|² and |U_t (ψe^{iφ})|² differ in general. Later records can then tell the phases apart.

**Proof.**
- (a) T1(a) depends on ψ only through |ψ|².
- (b) A counterexample suffices: the check below gives one. ∎

**Check.** `check1` (b).
- ψ_A has no phase, and ψ_B has the same modulus with a phase that winds three times round the ring. Their snapshot log-likelihoods are identical (−141.379716279 both).
- After discrete Schrödinger evolution to T = 1.5, both conserve total mass (320.0), yet their intensities differ by up to 0.7085.
- The log-likelihoods of new events drawn from A's evolved field are −138.915 under A and −140.324 under B.

**What it settles.** This sharpens S5 and SYNTHESIS item 8. Phase is observable whenever a stated dynamics feeds it back into Λ, not only under an intermediate measurement.
- Two things follow. Any path of Λ can be reproduced by some real field, Λ itself. So the electron reading has content only if a small, fixed ψ-law out-predicts a real field law of the same size on held-out records.
- I found no social-science study that did this. Searches: Lune and OpenAlex in this pass, and S5's searches, which this pass did not repeat.

### T3. One realization cannot separate self-excitation from exogenous variation

**Statement.** Let H be a self-exciting (Hawkes) process with conditional intensity λ*(t), and let a record on [0, T] be given. The inhomogeneous Poisson process with deterministic rate r(t) = λ*(t | observed history) gives that record exactly the same likelihood.

**Proof.** T1's likelihood is the same functional of the same function in both cases. ∎

**Check.** `check1` (c): 273 events. The Hawkes log-likelihood is −132.8878, and the frozen-rate Poisson log-likelihood is −132.8857; the difference of 0.002 is quadrature error.

**What it settles.** "A wave carried by imitation" and "a run of separate shocks" can be told apart only by restricting the exogenous term or by replicating across episodes.
- Bonnasse-Gahot et al. could reject the common shock because they allowed exactly one exogenous shock, at one site, on one day.
- Crane and Sornette (2008) separate endogenous from exogenous bursts by shape. Endogenous bursts have precursory growth and decay almost symmetrically after the peak; exogenous bursts jump and then relax as a power law.
- Any test of the model must declare its exogenous term before it looks.

### T4. A self-exciting process has finite speed exactly when its kernel lies in a cone

**Statement.** Let K be a space-time triggering kernel with branching ratio n > 0. The mean response to one event at the origin is R = Σ_{k≥1} nᵏ K^{*k}. Let C_c = {(x, t) : t > 0, ‖x‖ ≤ ct}.
- (a) If supp K ⊆ C_c, then supp R ⊆ C_c, and every event of every cluster lies in its ancestor + C_c.
- (b) Conversely, supp K ⊆ supp R. So any kernel with mass outside C_c gives a response outside C_c.

**Proof.**
- (a) Use supp(f * g) ⊆ supp f + supp g. C_c is a convex cone, so it is closed under addition. This is the same step as R2(a) in `THE-THREAD-PROVED.md`. For clusters, an offspring lies in its parent + supp K, and the claim follows by induction on generation.
- (b) The k = 1 term is nK, and every term is non-negative. ∎

**Check.** `check2`.
- (a) A compact kernel (delays 1 or 2, jumps of at most 1, n = 0.8) leaves 0 cells with mass outside |x| ≤ t.
- (b) A Gaussian kernel (σ = 1, delay 1) has mass 9.4 × 10⁻² beyond |x| > t after one step, 9.7 × 10⁻⁹ beyond 5t, and 1.1 × 10⁻⁹⁶ beyond 20t. That is never zero.

**Corollary (decaying pulse; sketch, checked numerically).**
- In a subcritical process with a compact kernel, the arrival time of the peak at distance x grows linearly in x. The term of R that dominates at distance x has its generation number k proportional to x: n^k decays only geometrically, so spreading is spent in many short hops rather than few long ones.
- **Check** `check2` (c): peaks arrive at x/t = 0.34, 0.33, 0.33, 0.33, 0.33 for x = 10 to 30. The cone speed is 1. Peak heights fall by about e^(−1) per cell (6.2 × 10⁻⁶ at x = 10, 4.1 × 10⁻⁸ at x = 15).
- So a subcritical self-exciting process gives a measured speed with no lasting wave. A speed seen in data does not by itself show a wave that sustains itself.

### T5. A travelling wave is never of product form, except an exponential front

**Statement.** Let λ(x, t) = f(x − vt) > 0, with v ≠ 0 and f twice differentiable.
- λ has the product form a(x)b(t) if and only if f(u) = Ce^{ku}.
- On the compass (a ring), a non-constant periodic f is never exponential. So a circulating wave is never separable.
- If λ(θ, t) = a(θ)b(t), the phase of the first Fourier mode, c₁(t) = ∫λ e^{iθ} dθ = b(t)∫a e^{iθ}, is constant in time. A circulating wave instead advances it at the wave's angular speed.

**Proof.**
- Product form means log λ = α(x) + β(t), so ∂ₓ∂ₜ log λ = 0.
- But ∂ₓ∂ₜ log f(x − vt) = −v (log f)″. So (log f)″ = 0, and log f is affine. The converse is immediate.
- The phase claim holds because b(t) > 0. ∎

**Caveat, proved by the same line.** The leading edge of a pulled front (Fisher-KPP, Kendall's epidemic) is exponential. Locally it is indistinguishable from a common shock times a spatial gradient, so the test must use the whole profile or the ring.

**Check.** `check3` (a), (b), (c).
- The mixed second difference of log λ is 4.4 × 10⁻¹⁴ for an exponential front, 1.36 for a sech² pulse and 0.17 for a logistic front.
- Cox events were sampled on the ring from a circulating wave (one turn per 20 units, in the loop's direction) and from a separable common shock. The field was estimated with a von Mises × Gaussian kernel, and the phase read off.
  - Wave, 3,369 events: estimated ω = −0.3105 against a true −0.3142, a winding of −1.87 turns where 2 are expected (the shortfall is the smoothing's edge effect).
  - Common shock, 2,619 events: ω = +0.0029, a winding of +0.01 turns.

### T6. Turning without fresh shocks needs nonlinearity

**Statement.**
- (a) A linear self-exciting process on a loop of sites, passing activation one site on with gain g per hop, has mean mass gᵏ after k hops. This decays for g < 1, is constant only at g = 1 (critical, not generic), and explodes for g > 1.
- (b) A nonlinear, spatially extended Hawkes process has a mean field obeying the neural-field equation
  ∂ₜu = −αu + ∫ w(y, x) f(u(t, y)) ρ(dy), with λ = f(u).
  This is Chevallier et al. 2018, eq. (1.2) and (3.12), Theorems 1 and 2, read this session. Their assumptions: f is Lipschitz, w is Lipschitz and bounded, and the positions' limit law ρ is a probability measure with exponential moments (their Assumption 3).
- (c) An excitable field with a refractory state carries a single pulse round a ring indefinitely, at constant amplitude and finite speed.

**Proof.**
- (a) Linearity: the mean obeys m_{k+1} = g·(shift of m_k).
- (b) Cited.
- (c) A Greenberg–Hastings ring, constructed: the excited cell has a refractory tail on one side, so it can excite only the other neighbour. One step later the same picture is shifted by one cell. ∎

**Check.** `check3` (d).
- Linear loop after 10 turns: mass 1.3 × 10⁻⁴ at g = 0.8, 1.000 at g = 1.0, and 1.47 × 10³ at g = 1.2.
- Excitable ring of 40 cells: one excited cell at every one of 200 steps, back at its start every 40 steps.
- The direction is set by the side of the refractory tail. This is the same symmetry-breaking that Farkas et al. invoke for the Mexican wave's clockwise preference.

**What it settles for Q7.**
- "Cycles", and "cycles of cycles" that recur without fresh outside shocks, require a nonlinear field with refractoriness, depletion or adaptation. In social terms these are fatigue, exhaustion of the susceptible, and repression.
- A linear Hawkes or ETAS model gives recurrence only through recurring exogenous input. Cheng et al. (2016) found both mechanisms on Facebook:
  - large initial bursts exhausted the susceptible population;
  - fresh copies of the same content catalysed new bursts.

### T7. Start-point invariance

**Statement.** Suppose the field law on the compass is rotation-equivariant: its kernel depends on θ − θ′ only, and the order's deterministic input is held fixed. Then the response to a shock at θ₀ is the response to a shock at 0, rotated: R(θ, t; θ₀) = R(θ − θ₀, t; 0).
- So the order of quadrant peaks is the loop order **starting from wherever the shock landed**.
- A fixed calendar of separate exogenous shocks gives the same absolute order whatever starts it.
- A common shock gives simultaneous peaks.

**Proof.** Convolution commutes with rotation. ∎

**Check.** `check3` (e) tabulates the three predicted orders for each starting quadrant.

### T8. Equal-time correlation cannot decide finite speed

**Statement.** Let a stationary field be u = G * ξ, with ξ white noise and G a causal Green's function supported in a cone. Then Cov(u(x, t), u(y, t)) = ∫∫ G(x − z, t − s) G(y − z, t − s) dz ds. This is non-zero for every separation |x − y| ≤ 2c(t − s) for some past time s, and so for all separations.

**Proof.** Two points share past sources once the past is long enough. ∎

**What it settles.** Finite speed shows in lead-lag structure: asymmetric cross-covariance, with lag proportional to distance. It does not show in simultaneous correlation. The same holds for LGCP covariances: a Matérn field, via the SPDE link of Lindgren, Rue and Lindström (2011), is the solution of an elliptic equation and has no time direction.

### T9. The activation centroid is the first Fourier mode of the compass

**Statement.** With outer at 0°, output at 90°, inner at 180° and input at 270° (THE-SPACE §1), the first Fourier coefficient of quadrant intensities is

  c₁ = Σ_k λ_k e^{iθ_k} = (λ_outer − λ_inner) + i(λ_output − λ_input).

This is THE-SPACE's x + iz (x = p_outer − p_inner, z = p_output − p_input), weighted by activation instead of by a fact's content shares.

**Proof.** e^{i0} = 1, e^{iπ/2} = i, e^{iπ} = −1 and e^{i3π/2} = −i. ∎

**What it settles.** Four quadrant series already determine c₁ exactly. So T5's winding test and T7's order test can run at the resolution the coding gives. In the model's angle convention the loop (outer → input → inner → output) runs in decreasing θ, so a wave in the loop's direction has ω < 0.

## 3. Evidence in the record: waves, clusters, speeds and cycles

| Case | What was measured | Wave or common shock? | Finite speed? | Read |
|---|---|---|---|---|
| Mexican wave (Farkas, Helbing, Vicsek 2002) | 14 waves in stadiums of over 50,000 people; about 12 m/s (20 seats/s); width 6 to 12 m (about 15 seats); more often clockwise; triggered by a few dozen people; an excitable model (active and refractory states) reproduces form and speed; triggering needs a critical mass | Wave on a ring | Yes, measured | full |
| 2005 French riots (Bonnasse-Gahot et al. 2018) | Daily police counts, 26 Oct to 8 Dec 2005; 853 municipalities with events; metapopulation SIR fitted as Poisson means λ_k(t); weights exp(−d/36 km) plus a constant 0.06 (départements), or a power law with exponent 0.80 (départements) or 0.67 (Île-de-France municipalities); distance-free null rejected, ΔAIC = −438; peak dates against the model r = 0.80 (12 municipalities), 0.77 (départements), 0.87 weighted; no rebounds | Wave, with a 6% non-local share | Front speed yes; strict cone no (non-local share) | full (relevant sections) |
| US riots 1964 to 1971 (Myers 2000) | Riots are interdependent; cities differ in propensity and in responsiveness to diffusion; diffusion runs along mass-media networks | Interdependent wave | In a media metric, not geographic | abstract |
| 1960 sit-ins (Andrews and Biggs 2006) | News media crucial; little evidence that social networks carried diffusion between cities | Wave in a media metric | Not geographic | abstract |
| Civil unrest, 170 countries, 1919 to 2008 (Braha 2012) | Yearly event counts reproduced by a nonlinear, spatially extended model with spread between linked regions | Contagion | Not measured | abstract |
| 1848 and the Arab Spring (Weyland 2012) | Both waves "swept with dramatic speed" across regions; heuristics after Tunisia's fall | Wave | Fast, not measured as a speed | abstract |
| West German protest waves (Koopmans 1993) | Waves, with similar dynamics across four countries | Waves | Not measured | abstract |
| 2020 BLM in Europe (della Porta, Lavizzari, Reiter 2022) | A wave of events spread to Europe in June 2020 | Wave | Not measured | abstract |
| 2020 BLM attention (Dunivin et al. 2022) | Attention to the BLM agenda rises with protests and is sustained afterwards | Burst with memory | n/a | abstract |
| YouTube, about 5 million series (Crane and Sornette 2008) | About 90% Poisson-like; about 10% (about 500,000) bursts; relaxation exponents cluster at 1.4, 0.6 and 0.2, consistent with θ = 0.4 ± 0.1 in a Hawkes model with power-law memory; endogenous bursts show precursory growth | Clusters, endogenous and exogenous told apart by shape | n/a (no space) | full |
| Facebook cascades, 2014 (Cheng et al. 2016) | 59% of popular image memes recur (40% of those that began in 2014); videos 33% (30%); mean 32 days between first and second bursts; chance of recurring rises from 0.40 to 0.60 after the first recurrence; bursts reach different but connected parts of the network (sharer Jaccard 0.02); large bursts exhaust the susceptible | Recurring clusters | n/a | full (relevant sections) |
| US political violence, 1780 to 2010 (Turchin 2012) | 1,590 events; spectral analysis finds a secular wave plus a 50-year oscillation, with peaks near 1870, 1920 and 1970 | Nested cycles | n/a | abstract |
| Social-media mood (Golder and Macy 2011) | Diurnal and seasonal rhythms across cultures | Periodic forcing | n/a | memory for content |

**What this does and does not show about speed (item 2 of the brief).**
- Finite-speed spread rather than an instantaneous common shock is shown in two cases: the Mexican wave, with a measured speed, and the French riots, where the common-shock null was decisively rejected.
- In the 1960s US cases, diffusion was real, but its metric was media reach, not distance.
- For 2020 in the US I found no study measuring a propagation speed or an onset time against distance. Searches: OpenAlex keyword search, "George Floyd protests 2020 spatial diffusion spread across cities timing", 0 results; OpenAlex semantic search, "Black Lives Matter protests 2020 diffusion spatial", top 8 read as titles and abstracts; Lune, 8 angles.
- That is an absence in what I searched, not a finding that none exists.

## 4. Estimating a continuous activation field from coded events, on the model's coordinates

The coded records in `MEASUREMENT-MAP.md` give, for each unit, a date, depth D, direction θ, and departure (hence lean ρ and σ). Each is a dot in reality. Three estimators turn them into a field Λ(D, θ, σ, t) on reality's region. They are ranked by what they let the model test.

1. **Kernel intensity (descriptive).**
   - **Method.** Use a von Mises kernel in θ, a boundary-corrected kernel in D on [0, 2] and in σ, and a Gaussian in t. Choose bandwidths by likelihood cross-validation (T1).
   - **What it gives.** Q1 and Q10 at once; T5 and T9 phases (as in check 3); no law. Cheap.
   - **What it fails.** Q5 and Q6, since it has no dynamics.
2. **Log-Gaussian Cox process.**
   - **Method.** log Λ is a Gaussian field with a periodic covariance in θ, Matérn in D, and AR(1) in t. Brix and Diggle (2001) give spatio-temporal prediction for this model, and Diggle et al. (2013) review it [both resolved; content from memory]. Inference is by MCMC or by INLA with the SPDE representation (Lindgren et al. 2011).
   - **What it gives.** A posterior field with uncertainty (Q10, Q11).
   - **What it fails.** By T8, its covariance does not encode finite speed. It is the right baseline, not the law.
3. **Data assimilation into a field law.**
   - **Method.** A state-space model in which a latent field obeys a candidate law and the events are point-process observations of it. Smith and Brown (2003) estimate such models by EM [abstract level; content from memory]; Bonnasse-Gahot et al. (2018) did the same in practice, reading each count as a Poisson draw with mean λ_k(t).
   - **Candidate laws to run:**
     - a neural or excitable field on the compass (T6);
     - a linear multivariate Hawkes process (T4);
     - an SIR-type field (Kendall; Bonnasse-Gahot).
   - **What it gives.** The only estimator that puts the model's own law inside the fit, so it is the only one scored by held-out likelihood on the law itself (Q11).

**What the model's records can support.** Without new coding, no full four-coordinate field can be estimated.
- The BLM chronology has 586 sourced rows (MEASUREMENT-MAP §4).
- `ml_pipeline/weekly.csv` has 469 weekly rows with columns input, output, counter, outer and counter_search. It has no inner column.
- The estimable marginal is (θ, t), at quadrant resolution, and T9 shows that is enough for the decisive tests, **provided the inner quadrant is coded.**
- Depth and lean enter later, as coordinates of the same field.

**The de Sitter geometry (Q12) adds one condition.** Chevallier et al.'s limit needs ρ to be a probability measure. Reality's levels have infinite area that grows exponentially toward the material. So the coupling w must be normalised per level, or the domain truncated, or the input ∫ w ρ grows without bound. This is a modelling choice to state, not a free detail.

## 5. Cycles, and cycles of cycles (Q7): how to test for a circulating wave rather than separate shocks

1. **Recurrence exists.** Cheng et al. (2016) found it common, with two named mechanisms: exhaustion (nonlinear) and reintroduction (exogenous). Turchin (2012) claims two superposed periods, but from one realization of about 4.6 fifty-year periods. Spectral claims on that length are weak [READING; the method was not read]. Rhythms forced by daily and seasonal life are well documented (Golder and Macy 2011, memory).
2. **A circulating wave is not the same as recurrence.** The test has four parts:
   - **(i) Winding.** The phase of c₁(t) (T9) winds monotonically in the loop's direction, ω < 0. A common shock gives no winding (T5). Separate shocks give jumps rather than steady advance.
   - **(ii) Additive lags.** The cross-correlation lag between adjacent quadrants is the same for each pair. The lag between quadrants two apart is double it. A finite angular speed predicts this; T8 is why equal-time correlation will not do.
   - **(iii) Start-point invariance across episodes (T7).** This is the test only a wave passes.
   - **(iv) A turn without a new trigger.** At least one full turn of c₁ between recorded triggers, at amplitude that does not decay, picks the excitable field over a subcritical Hawkes process (T6). A single pass that dies points to an SIR field with depletion.
3. **Cycles of cycles.**
   - Nested periodicity would show as a winding rate of c₁ that is itself modulated at a slower period.
   - The test: compare the spectrum of the unwrapped phase against surrogates that shuffle episodes while keeping each episode's internal order.
   - This needs many episodes. One movement's record (the BLM holdouts are used up, BG-4) cannot carry it.

## 6. The candidates against Q1 to Q12

Candidates:
- **A** kernel intensity estimate;
- **B** LGCP;
- **C** linear spatio-temporal Hawkes or ETAS;
- **D** nonlinear Hawkes, whose mean field is an Amari or excitable neural field;
- **E** SIR-type reaction field (Kendall; Bonnasse-Gahot);
- **F** complex amplitude ψ with Λ = |ψ|² and a unitary or open-system law.

| Q | A | B | C | D | E | F |
|---|---|---|---|---|---|---|
| Q1 field, no dots | Yes (Λ) | Yes | Partly: its intensity is a field, but its state is the history of points | Yes (u, λ = f(u)) | Yes | Yes |
| Q2 waves and clusters that form and move | Describes only | Describes clusters; no law of motion | Clusters; decaying pulses with apparent speed (T4); lasting waves only if supercritical | Yes: fronts, pulses, circulating excitable waves | Yes: one passing wave (France 2005) | Moves, but no finite speed if free (S5) |
| Q3 each cell holds a wave amplitude | A real amplitude, log Λ | Same | Intensity per cell | u(t, x) per cell | (S, I) per cell | Complex amplitude, literally; the phase is unseen in a snapshot (T2) |
| Q4 waves in reality; the order deterministic, acting by constraint | Placeable on reality | Same | The order enters as a fixed μ (allowed by R8(e)) | The order enters as a fixed input u_ext (allowed by R8(e)) | Same as D | Same as D |
| Q5 finite speed | No law | No; covariance cannot show it (T8) | Iff kernel in a cone (T4); the usual kernels fail | Only with a compactly supported w plus delay; the instantaneous Amari equation fails a strict cone | Finite asymptotic front speed (Diekmann 1978, Mollison 1977, memory), but no strict cone | Fails if free (S5) |
| Q6 memory | None | Via temporal correlation | Yes (kernel) | Yes (leak, refractoriness) | Yes (depletion) | Yes |
| Q7 cycles, and cycles of cycles | No | No | Only with recurring exogenous input (T6a) | Yes: sustained circulation (T6c); nesting needs two timescales | One pass; no rebound unless recovered cells become susceptible again | Revivals possible [memory]; untested socially |
| Q8 the order acts at first order, with no meeting | Not represented | Not represented | Via μ | Via u_ext | Via an external term | Via a potential |
| Q9 persuasion | None | None | Excitation α_kj = channel strength | w, with sender and receiver factors separable | β (receiver susceptibility) × λ (sender activity) | None |
| Q10 probability readable | Exactly (T1c) | Exactly | Exactly | Exactly | Exactly (Poisson means) | Only if the Born rule Λ = \|ψ\|² is declared |
| Q11 ML-testable | Yes | Yes | Yes | Yes, via assimilation (§4.3) | Yes (done in France) | Yes, only through dynamics (T2) |
| Q12 de Sitter levels | Kernel on levels | Same | Kernel on levels | Needs normalised w (§4) | Same | Needs the operator on dS |

**Readings for Q9.**
- [READING] Myers' "infectiousness" and "susceptibility", and Bonnasse-Gahot's sender activity λ_j times receiver susceptibility β σ_k, are city-level analogues of R7's persuasiveness and persuadability.
- R7 bounds information, not intensity. So these coefficients are measures of activation coupling, and R7(a) still has to be checked separately on them (MEASUREMENT-MAP §2.6).

## 7. What a test on data would have to show to tell the candidates apart

Run on cases the model has not seen. BG-4: the BLM holdouts are used up. Any download needs his go-ahead (BG-2), and street-event data need an ACLED account only he can create (BG-3).

**Common to all of it:**
- Weekly quadrant intensities, with all four quadrants coded, including inner.
- The activation centroid c₁(t) (T9).
- The exogenous term declared in advance: a dated trigger list fixed before scoring (T3).

| Signature | A/B (no law) | C, linear Hawkes | D, excitable field | E, SIR field | Separate shocks | Common shock |
|---|---|---|---|---|---|---|
| Winding of arg c₁ | Whatever the data show; predicts nothing | Partial winding, decaying | Steady winding in the loop's direction | One partial pass | Jumps | None (T5) |
| Order of peaks across episodes with different starting quadrants | Nothing | Loop order from the start, but amplitude dies within one turn | Loop order from the start, every time (T7) | Loop order from the start, one pass | Same absolute order every time | Simultaneous |
| Lags between adjacent quadrants | Nothing | Equal, additive | Equal, additive | Equal, additive | Arbitrary | Zero |
| Turns after a trigger with no new trigger | Nothing | < 1, decaying | ≥ 1, steady amplitude | < 1, no rebound | 0 | 0 |

**The test only one candidate can pass:**
- Take a held-out episode whose triggering quadrant differs from that of every training episode.
- The excitable field (D) predicts a full turn in the loop order from that new start, at undiminished amplitude.
- Separate shocks predict the old absolute order; the common shock predicts simultaneity; the linear Hawkes process predicts decay within the turn; the SIR field predicts one pass with no return.

**Scoring.**
- Held-out log-likelihood under T1, with equal parameter budgets, against B as the field baseline.
- Plus the A-swap, and the stay-put baseline, which won before (SYNTHESIS).

## 8. H-M: "things travel mimetically", tested

His words, verbatim (BRIEF §4): "my hypothesis is that yes, things travel mimetically and that resembles something like travelling waves and clusters, and the right data would reveal this. (very inflormally worded hypothesis but you get the point)".

### 8.1 The mechanism, and when it fails

**Statement (Centola and Macy 2007, abstract read; reproduced in check 4).** Take imitation as threshold adoption: a unit adopts once at least m of its contacts have (Granovetter 1978: a distribution of thresholds, from memory, because OpenAlex holds a wrong abstract under that DOI). Then:
- **(a) Simple contagion (m = 1), on clustered, spatial-like ties, travels as a front at finite speed** (one contact radius per step).
  - A small share of long ties makes spread almost simultaneous. The front disappears, and the record looks like a common shock.
- **(b) Complex contagion (m ≥ 2) needs wide bridges, meaning several redundant ties between neighbourhoods.**
  - It travels as a front on clustered ties.
  - It survives a few long ties, because a long tie alone cannot meet a threshold of 2.
  - It fails to spread at all when ties are mostly long.
  - Centola and Macy give this as a reason social movements tend to diffuse spatially.
- **(c) Experimental support.** In Centola (2010, abstract read), adoption of a health behaviour was much more likely with reinforcement from several neighbours. The behaviour spread farther and faster on clustered lattices than on matched random networks.

**Check.** `check4`: a ring of 2,000 nodes, 3 ties each side, Watts–Strogatz rewiring p, mean of 5 graphs.

| Contagion | p | Share adopted | Steps | r(adoption time, distance from seed) | Front speed (cells/step) |
|---|---|---|---|---|---|
| Simple | 0 | 1.000 | 333 | 1.000 | 3.00 |
| Simple | 0.01 | 1.000 | 34.6 | 0.098 | 29.4 |
| Simple | 0.05 | 1.000 | 13.6 | 0.004 | 73.8 |
| Simple | 0.20 | 1.000 | 7.2 | 0.030 | 139 |
| Complex | 0 | 1.000 | 499 | 1.000 | 2.00 |
| Complex | 0.01 | 1.000 | 495.8 | 1.000 | 2.02 |
| Complex | 0.05 | 1.000 | 236 | 0.719 | 4.32 |
| Complex | 0.20 | 0.017 | 14.2 | (fails to spread) | |
| Complex | 1.00 | 0.003 | 0 | (fails to spread) | |

- One percent long ties destroy simple contagion's wave: the correlation of adoption time with distance falls from 1.000 to 0.098.
- Complex contagion keeps a perfect front at 1% (1.000), and a clear one at 5% (0.719).

**So H-M holds where imitation needs affirmation from several others over a clustered metric, and fails where one contact suffices over a network with long ties.**
- The metric is whatever carries the ties.
- For the model, the relevant question is whether ties are clustered round the compass: whether units mostly imitate units in the next part of the loop.
- That is an empirical property of the coded records, and it can be measured (§8.3).

### 8.2 Imitation (Girard) against copied units (memetics): which a test can tell apart

- **Imitation (Girard's mimetic theory).**
  - Girard's mimetic desire is acquired by imitating a model's desire (*Deceit, Desire and the Novel*, resolved; content from memory).
  - What spreads is an orientation or an act. No identical token need pass.
  - Data signature: adoption depends on exposure to adopters, with a threshold (§8.1), and the adopters' expressions need not share wording.
- **Copied units (memetics).**
  - What spreads is a replicating unit (Dawkins 1976, resolved; content from memory).
  - Data signature: identifiable variants with a lineage. Copies of the same content (Cheng et al. 2016 tracked 76,301 image clusters of near-identical copies) and phrase variants (Leskovec, Backstrom and Kleinberg 2009, resolved; content from memory) can be traced.
  - Variant distance should grow with distance along the copying tree.
- **The test that separates them.**
  - Given text of each unit's statements, build the copying tree from exposure order.
  - Measure whether textual variant distance grows with tree distance.
  - Memetic spread predicts it does. Imitation without a copied unit predicts adoption that follows exposure, while wording carries no lineage.
- **Both produce waves and clusters.** The wave test of §7 cannot tell them apart; only the lineage test can.
- **A Girardian prediction that is not a wave** [READING; Girard's own claim taken from memory]. Mimetic rivalry converging on one target would show as the activation's angular concentration rising: the mean resultant length |c₁| / Σλ grows toward 1 as everyone's activation converges on one direction. This is measurable with T9, and it is distinct from winding.

### 8.3 The data that would reveal it, and the test that would refute it

**Data that would reveal it.**
- Dated, coded units with an exposure structure: who could see whom, from citations, replies, shared venues or co-membership.
- All four quadrants coded.
- Several episodes with different triggering quadrants.
- Text, for the lineage test.

**The refutation test on the model's data. H-M, read as "activation travels by imitation as waves and clusters", is refuted if all three of the following hold on held-out episodes with a declared trigger list:**
1. **No exposure dependence.** Adoption hazard does not rise with the number of exposed contacts already active, after conditioning on the declared exogenous triggers. This is the Hawkes or threshold excitation coefficient, tested against zero. By T3 it is identifiable only because the triggers are declared in advance.
2. **No front.** Onset times do not grow with distance in the exposure metric, or round the compass. r(onset, distance) is no better than in a common-shock surrogate that keeps each episode's onset times and shuffles their locations.
3. **No clustering beyond the field's inhomogeneity.** The pair-correlation of events, after dividing by the fitted inhomogeneous intensity (an inhomogeneous K-function), shows no excess at short space-time lags.

**H-M survives in its strong form only if:**
- (1) is positive;
- the excitation needs reinforcement from more than one source (complex contagion: the hazard is convex in the number of active contacts);
- the start-point test of §7 passes.

If (1) is positive but the hazard is linear in exposure and the ties are long, H-M holds as imitation but yields no waves, which is §8.1(a).

## 9. Verdict for this family

**Proved.**
- "No dots" means modelling the intensity field of a Cox process. The records are its samples, the field is fully recoverable in principle from where and when events fell, and probability is read from it exactly (T1).
- The phase of a complex amplitude is invisible in a snapshot and visible only through a stated dynamics (T2).
- Points and waves are one family, joined by the mean-field limit (Chevallier et al. 2018).
- Finite speed holds iff the kernel lies in a cone (T4).
- A circulating wave is never separable (T5).
- Sustained turning needs nonlinearity (T6).
- The compass's own (x, z), weighted by activation, is the statistic that tests turning (T9).

**Supported by the record.**
- Collective human activation forms clusters and travelling waves: the Mexican wave (finite speed measured, on a ring, with a preferred direction) and the 2005 French riots (a wave that decisively beat the common-shock null).
- Bursts are endogenous or exogenous, told apart by shape.
- Recurrence of the same content is common.

**Refuted by the record.**
- Independent events, and a pure common shock, for the riot waves studied.
- Strict geographic finite speed as a general law: media and long ties carry part of the influence.

**Not supported.**
- The electron part (complex phase, interference) of "akin to electron waves". No social study found identifies phase, and T2 says only a dynamics test could.
- Any wave round a functional compass. It is untested in what I searched.

**Conditional.**
- Q5 holds in reality only if influence round the compass is carried by clustered ties, local in θ: complex contagion or a cone-supported kernel. That is the premise P-Sig′ (DECISION-FIXED-CELLS §2.3), now with a measurable condition.

**H-M.** True as a mechanism under complex contagion over clustered ties; false under simple contagion over long ties. The refutation test is §8.3.

**The test that decides, on the model's data.** Start-point invariance of the quadrant-peak order, with a sustained turn after the trigger, on held-out episodes whose triggers fall in different quadrants (§7). Only the excitable field passes it.

**What this means for the draft law.** The state of reality in `MINIMAL-LAW.md` should be a field Λ over reality, with cells' events as Cox samples of it, not points with occupancy (T1). The candidate law is a nonlinear field whose kernel is local in θ, with refractoriness (D). Finite speed is imposed by the kernel's support (T4), and the order enters as a fixed deterministic input (R8(e)).

## 10. Sources

DOIs and arXiv ids were resolved live through OpenAlex `resolve_references` or `get_work` this session unless marked otherwise.

| Source | Id | Read |
|---|---|---|
| Farkas, Helbing, Vicsek, "Mexican waves in an excitable medium", Nature 419 (2002) 131 | doi:10.1038/419131a; arXiv cond-mat/0210073 | full (arXiv version) |
| Bonnasse-Gahot, Berestycki, Depuiset, Gordon, Roché, Rodríguez, Nadal, "Epidemiological modelling of the 2005 French riots: a spreading wave and the role of contagion", Sci. Rep. 8 (2018) 107 | doi:10.1038/s41598-017-18093-4 | full (relevant sections: pp. 1–5, 13–14, 17) |
| Chevallier, Duarte, Löcherbach, Ost, "Mean field limits for nonlinear spatially extended Hawkes processes with exponential memory kernels", Stoch. Proc. Appl. 129 (2019) 1–27 (OpenAlex dates it 2018) | doi:10.1016/j.spa.2018.02.007; arXiv 1703.05031 | full (relevant sections) |
| Crane, Sornette, "Robust dynamic classes revealed by measuring the response function of a social system", PNAS 105 (2008) | doi:10.1073/pnas.0803685105; arXiv 0803.2189 | full |
| Cheng, Adamic, Kleinberg, Leskovec, "Do cascades recur?", WWW 2016 | doi:10.1145/2872427.2882993; arXiv 1602.01107 | full (pp. 1–6) |
| Myers, "The diffusion of collective violence", AJS 106 (2000) 173 | doi:10.1086/303110 | abstract |
| Andrews, Biggs, "The dynamics of protest diffusion", ASR 71 (2006) 752 | doi:10.1177/000312240607100503 | abstract |
| Braha, "Global civil unrest: contagion, self-organization, and prediction", PLoS ONE 7 (2012) e48596 | doi:10.1371/journal.pone.0048596 | abstract |
| Weyland, "The Arab Spring: why the surprising similarities with the revolutionary wave of 1848?", Persp. Politics 10 (2012) 917 | doi:10.1017/s1537592712002873 | abstract |
| Koopmans, "The dynamics of protest waves: West Germany, 1965 to 1989", ASR 58 (1993) 637 | doi:10.2307/2096279 | abstract (French summary in OpenAlex) |
| Turchin, "Dynamics of political instability in the United States, 1780–2010", J. Peace Res. 49 (2012) 577 | doi:10.1177/0022343312442078 | abstract |
| della Porta, Lavizzari, Reiter, "The spreading of the Black Lives Matter movement campaign: the Italian case in cross-national perspective", Sociol. Forum (2022) | doi:10.1111/socf.12818 | abstract |
| Dunivin, Yan, Ince, Rojas, "Black Lives Matter protests shift public discourse", PNAS 119 (2022) | doi:10.1073/pnas.2117320119 | abstract |
| Centola, Macy, "Complex contagions and the weakness of long ties", AJS 113 (2007) 702 | doi:10.1086/521848 | abstract |
| Centola, "The spread of behavior in an online social network experiment", Science 329 (2010) 1194 | doi:10.1126/science.1185231 | abstract |
| Granovetter, "Threshold models of collective behavior", AJS 83 (1978) 1420 | doi:10.1086/226707 | memory (OpenAlex's abstract under this DOI belongs to another work) |
| Girard, *Deceit, Desire, and the Novel* (Johns Hopkins; OpenAlex edition 1976) | doi:10.56021/9780801802201 (likely match) | memory |
| Dawkins, *The Selfish Gene* (1976) | OpenAlex W2624262714 | memory |
| Leskovec, Backstrom, Kleinberg, "Meme-tracking and the dynamics of the news cycle", KDD 2009 | doi:10.1145/1557019.1557077 | memory |
| Hawkes, "Spectra of some self-exciting and mutually exciting point processes", Biometrika 58 (1971) 83 | doi:10.1093/biomet/58.1.83 | memory |
| Ogata, "Space-time point-process models for earthquake occurrences", AISM 50 (1998) | doi:10.1023/a:1003403601725 | memory |
| Mohler et al., "Self-exciting point process modeling of crime", JASA 106 (2011) | doi:10.1198/jasa.2011.ap09546 | memory |
| Reinhart, "A review of self-exciting spatio-temporal point processes and their applications", Stat. Sci. 33 (2018) | doi:10.1214/17-sts629 | memory |
| Møller, Syversveen, Waagepetersen, "Log Gaussian Cox processes", Scand. J. Stat. 25 (1998) | doi:10.1111/1467-9469.00115 | memory |
| Brix, Diggle, "Spatiotemporal prediction for log-Gaussian Cox processes", JRSS-B 63 (2001) | doi:10.1111/1467-9868.00315 | memory |
| Diggle, Moraga, Rowlingson, Taylor, "Spatial and spatio-temporal log-Gaussian Cox processes", Stat. Sci. 28 (2013) | doi:10.1214/13-sts441 | memory |
| Lindgren, Rue, Lindström, "An explicit link between Gaussian fields and Gaussian Markov random fields: the SPDE approach", JRSS-B 73 (2011) | doi:10.1111/j.1467-9868.2011.00777.x | memory |
| Smith, Brown, "Estimating a state-space model from point process observations", Neural Comput. 15 (2003) | doi:10.1162/089976603765202622 | memory |
| Amari, "Dynamics of pattern formation in lateral-inhibition type neural fields", Biol. Cybern. 27 (1977) 77 | doi:10.1007/bf00337259 | memory (equation as restated in Chevallier et al., read) |
| Pinto, Ermentrout, "Spatially structured activity in synaptically coupled neuronal networks: I", SIAM J. Appl. Math. 62 (2001) | doi:10.1137/s0036139900346453 | memory |
| Diekmann, "Thresholds and travelling waves for the geographical spread of infection", J. Math. Biol. 6 (1978) | doi:10.1007/bf02450783 | memory |
| Mollison, "Spatial contact models for ecological and epidemic spread", JRSS-B 39 (1977) | doi:10.1111/j.2517-6161.1977.tb01627.x | memory |
| Brockmann, Helbing, "The hidden geometry of complex, network-driven contagion phenomena", Science 342 (2013) | doi:10.1126/science.1245200 | memory (summarised in S5) |
| Golder, Macy, "Diurnal and seasonal mood vary with work, sleep, and daylength across diverse cultures", Science 333 (2011) | doi:10.1126/science.1202775 | memory |
| Bahid, Kutsenko, Rodríguez, White, Euromaidan modelling, PLoS ONE (2024) | doi:10.1371/journal.pone.0301639 | memory (via ontology-cube notes) |
| Watts, "A simple model of global cascades on random networks", PNAS 99 (2002) | doi:10.1073/pnas.082090499 | memory |
| Kuran, "Sparks and prairie fires", Public Choice 61 (1989) | doi:10.1007/bf00116762 | memory |
| Bikhchandani, Hirshleifer, Welch, "A theory of fads, fashion, custom, and cultural change as informational cascades", JPE 100 (1992) | doi:10.1086/261849 | memory |
| Candia et al., "The universal decay of collective memory and attention", Nat. Hum. Behav. 3 (2019) | doi:10.1038/s41562-018-0474-5 | resolved only; not used for any claim |
| Lorenz-Spreen et al., "Accelerating dynamics of collective attention", Nat. Commun. 10 (2019) | doi:10.1038/s41467-019-09311-w | resolved only; not used for any claim |
| Iakovlev, Lähdesmäki, "Learning spatiotemporal dynamical systems from point process observations", ICLR 2025 | Lune passage | abstract-level passage (restates the likelihood) |
| Daley, Vere-Jones, *An Introduction to the Theory of Point Processes*, vol. I (Springer) | not resolved | memory |
| Downs, "Up and down with ecology: the issue-attention cycle" (1972) | not found in OpenAlex | memory; not used for any claim |

**Not found.**
- A study measuring the speed or onset-by-distance of the 2020 US protests.
- A study of a wave round a functional or exchange-loop compass.
- A social-science study that identifies the phase of a complex amplitude from event data.
- Searches: OpenAlex keyword and semantic; Lune `search_papers_many` (8 angles).

Emergent Mind and Perplexity were not used. Firecrawl was out of credits.
