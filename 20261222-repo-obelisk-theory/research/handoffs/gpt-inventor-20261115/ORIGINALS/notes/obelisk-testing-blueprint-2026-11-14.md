# Obelisk: a testing system for predictive closure and memory

Research and design date: 14 November 2026. This is a proposed protocol, not a completed benchmark or a certification of the archive's reported proofs.

## Recommendation

Build one reusable test harness with three stages: controlled conservative dynamics on the actual Obelisk construction; independent, fully resolved physical simulation data; controlled pedestrian experiments. Start the empirical pilot with Jülich's Caserne bottleneck trajectories. Use The Well's corrected shear-flow release for a complementary full-field test. Generate matched cone/cylinder/frustum experiments for the geometry-specific question: existing datasets do not supply that intervention with all other conditions held fixed.

The central experiment is **same observed present, different hidden interior, then measure future laws**. Its repair experiment asks which extra variables or history make those laws approximately agree. Its transfer experiment asks whether the repair and its quantitative accuracy survive new geometries and parameters.

This can decide a specified mechanism under stated dynamics. It cannot deliver a single verdict on all of Obelisk's ontology, agency, or sociophysics ambitions.

## 1. Declare the prediction task before selecting features

Specify the microscopic dynamics, admissible initial preparations, boundary inputs, observation map, future target, horizon, error metric, and precision budget.

For each trial retain:

- A geometry and observation identifier, physical units, cell measures, boundary conditions, and transport parameters.
- The fullest available microscopic state X(t), its observed reduction Z(t)=F(X(t)), and controls C(t) known at forecast time.
- Independent realization, seed, experimental run, session, and participant-cohort identifiers where available.
- The future target Y: initially cumulative boundary transfer and a small fixed collection of future collective observations at declared times.

Keep three targets distinct: conditional mean; fluctuations/covariance; the joint distribution at a finite collection of times. Continuous-path total variation is a separate mathematical task, not a realistic primary empirical score. A task-specific terminal variance is not necessarily a reusable dynamical state.

For simulated deterministic dynamics, a full state and specified future driving determine a trajectory. An ensemble of unresolved states induces uncertainty for a reduced observer. For stochastic dynamics, even identical full states require repeated stochastic continuations. These uncertainties should be recorded separately.

## 2. Controlled experiments

Use the approved Obelisk geometry and observation as the principal construction. A separate benchmark family may contain constant-depth columns, tapered/frustum columns, and the specified cone; label them as controls rather than replacing the original fold. Treat a sharp-apex limit separately from smooth/truncated approximations.

Use a ladder of generators:

1. Independent walkers or linear conservative diffusion, where algebra and exact small-state calculations provide positive and negative controls.
2. Local symmetric exclusion, where occupancy correlations can affect stochastic closure even if mean drift closes.
3. The specified Obelisk interface law, with its own assumptions and conserved quantities.

Hold the physical transport law fixed across geometries. Compare a family of geometric parameters rather than one cone/cylinder pair. Record volume, cell size, boundary area, conductance, longitudinal and transverse relaxation, and observation resolution. A geometry effect mediated by the spectrum is still a geometry effect; the stronger claim is whether Obelisk predicts it beyond established spectral or channel-reduction models.

At a fixed observed Z, prepare multiple admissible interiors. Preserve mass, nonnegativity/capacity constraints, the boundary summary, external state, and declared controls. In a linear Shadow setting, feasible perturbations along ker S are a natural construction. In occupancy models, within-column rearrangements preserve column totals. Vary depth profile, exchange-accessible occupancy, and circulation separately where feasible.

Fork many future realizations from each preparation. Use paired random streams for variance reduction where appropriate, but retain independent replicate seeds for estimating transition laws. Exact finite-state generators should be used on small graphs to establish closure or its failure before relying on learned predictors.

Sweep spatial refinement, population, retained coordinates K, quantization step b, initial relaxation time tau, forecast horizon T, and hidden mixing rate. Do not conflate these parameters. Under fixed-domain diffusive refinement the jump clock must scale consistently with cell size. Downsampling a single stored trajectory tests observation resolution; rerunning a convergent solver tests physical refinement.

For SSEP-style population scaling, also score fluctuation-normalized quantities. Otherwise vanishing macroscopic noise can make a trivial deterministic predictor look sufficient. Preserve the actual scope of the archived bound: fixed finite slow-mode observations, specified weak metric and preparation/waiting assumptions. An exp(-c K^2 tau) dependence is a hypothesis only in systems where the spectral argument supports it.

## 3. A necessary stochastic control

I directly enumerated a four-site local-exclusion example. Sites form two columns with two levels each; horizontal exchange joins matching levels and vertical exchange joins the two levels within each column. Each edge rings at rate one.

Two particles aligned at the top have column counts (1,1). Both horizontal edges are blocked. Two particles in opposite diagonal positions also have counts (1,1); two horizontal jumps are available, one increasing and one decreasing right-column occupancy.

Both preparations have zero instantaneous drift of right-column occupancy. Their instantaneous quadratic-variation rates are respectively 0 and 2. Vertical mixing does not immediately change the macro count but changes later accessible configurations.

Therefore a flat-column local exclusion system cannot be assumed to have full stochastic closure from its mean closure. This does not refute a differently specified cylinder theorem; its generator, observation and initial-law assumptions must be checked. The example is an exact elementary control, not a novelty claim.

## 4. Predictor comparisons and scores

Fit on identical training trials and compare on identical held-out targets:

- Present reduced state Z plus known controls.
- Z plus a declared short history and the same controls.
- Z plus theory-selected hidden summaries: depth moments, interface-accessible mass, pair occupancy/available exchange counts, boundary traces, or loop-flow statistics as applicable.
- Z plus generic additional coordinates with comparable storage, computational and model-capacity budgets: spectral/PCA coordinates, a learned encoder, or simple finely resolved local fields.
- The fullest measured state plus the same controls. In empirical systems this is a richer-observation benchmark, not a literal omniscient oracle.

Include persistence and simple autoregression, an appropriate diffusion/advection or crowd-flow closure, and a fitted memory model. Compare Fick–Jacobs-style approximations for geometrically confined dilute transport where their assumptions apply; do not impose that model on arbitrary crowds or exclusion fluctuations without justification. Generalized Langevin models can provide memory baselines, with nonlinear/state-dependent alternatives where warranted. Equilibrium fluctuation–dissipation assumptions should not be imported into driven crowds.

Score conditional mean error, conditional variance and calibration, and sample-based proper scores for the joint future target. Use scalar CRPS for flux/count summaries and an appropriate multivariate score plus prespecified smooth witness functions for joint observations. A finite test-function bank is not an exact computation of the supremum defining the theoretical d3 metric.

Define history gain as the held-out risk reduction when past observations are added. Define theory-feature gain similarly. At population-optimal log loss, a history gain has a conditional-information interpretation; finite fitted-model gains are diagnostics subject to estimation and capacity error. Avoid treating a fragile high-dimensional mutual-information estimate as the principal verdict.

Primary plots: predictive error against K at several waiting times; hidden-preparation forecast separation against elapsed time; error against history length; geometry dependence against taper and independently measured relaxation scales; accuracy against total stored bits and computation.

Report approximate sufficiency as an error band for a declared task. A small observed difference is evidence of negligible influence only if its confidence interval lies within a prespecified practical-equivalence margin and the test has adequate power.

## 5. Data transformations

**Conservative aggregation.** Store counts/mass before converting to density. Use physical cell area/volume and Jacobian weights for curved or transformed coordinates. Integrate a density over the fold fibers. Do not replace that pushforward with an unweighted average or an arbitrary cone embedding.

**Flux bookkeeping.** From individual trajectories, count signed crossings of cell faces over time intervals. Check that the count change equals inward minus outward crossings plus documented sources/sinks. A track appearing at the camera edge is an observation-boundary event; an identity break inside the frame is a measurement problem. Fluid/tracer fields need their correct advective and diffusive fluxes. Temperature, reaction concentrations, and energy require their actual source terms.

**Hidden-variable features.** Preserve within-fiber position moments, velocity/orientation distributions, interface-accessible fractions and local pair statistics before discarding them. For humans, position alone is generally insufficient even before folding: compare position-only and position-plus-velocity reductions so an ordinary missing-velocity effect is not mistaken for a distinctive geometry mechanism.

**Spatial and spectral scales.** Build nested partitions; use weighted graph/Laplacian coordinates with the correct physical measure. Compute Hodge/cycle components only on a justified fixed complex with measured oriented flows. Filtering must control aliasing and preserve or explicitly repair density positivity and mass. Distinguish changing observation geometry from changing the physical domain.

**Time processing.** Synchronize clocks and retain the native sampling interval. Sweep temporal aggregation rather than smoothing until memory disappears. Avoid centered smoothing and velocity estimates that use future frames in an online prediction test. Label outputs using future data only on the target side. Quantify how localization error and differencing inflate short-time covariance.

**Controls and normalization.** Include known geometry, model coefficients, incoming flow history, initial crowd size, and experimental instructions where recorded. Future driving may be supplied only for an explicitly known-input forecast task. Use training-only normalization and keep units for conservation checks. Do not force a conservation law onto nonconserved quantities.

**Splitting and uncertainty.** Hold out entire independent trajectories, experimental runs, geometries and parameter regimes. Purge overlapping forecast/history windows and allow temporal gaps. Repeated participants and shared simulation initial conditions create clusters. Bootstrap at the independent-run or highest justified cluster level, not individual frames. Use a pilot to estimate cluster variance, measurement floor and sample size for the chosen error/equivalence margin; thousands of frames do not imply thousands of independent trials.

## 6. Dataset decisions

### First empirical pilot: Jülich Caserne bottleneck

The official page supplies 25-fps combined trajectories, run metadata, and videos; trajectory archives are approximately 11 MB (text) or 15 MB (HDF5). I downloaded and inspected the small metadata file, not the trajectory archive. It lists 25 runs, 24 marked published, with bottleneck widths 0.9–2.5 m, lengths 0.06/2/4 m, and variation in crowd size, floor width and initial distance. Not all parameter combinations are replicated. The cohort is soldiers, which limits immediate population transfer.

Use longitudinal strips as the first reduction; retain lateral position, velocity and doorway-accessible occupancy as candidate repairs. Predict next-interval discharge counts, cumulative exits and joint density/flow summaries. Compare full 2D spatial features with strip totals and short histories. Hold out runs and width settings, while checking overlap of density, instructions and input conditions. Geometry and preparation are not fully randomized or exhaustively crossed, so this tests empirical predictive relevance rather than proving a causal cone theorem.

Sources: https://ped.fz-juelich.de/da/doku.php?id=bottleneck2 ; https://ped.fz-juelich.de/experiments/2006.11.27_Duesseldorf_Casern/data/eg/2006bottleneck2_metadata.json

Useful extensions are the archive's corridor experiments and the crowdqueue study. The latter explicitly varies width, motivation and priming, useful for distinguishing spatial effects from behavioral preparation. Access and reuse terms should be checked per downloadable dataset; the wiki's blanket content license is not by itself a complete audit of every asset.

Source: https://ped.fz-juelich.de/da/doku.php?id=crowdqueue

### First independent full-field benchmark: The Well shear_flow

The dataset documentation describes periodic incompressible flow with tracer, pressure and velocity, 1,120 simulations across 28 PDE parameter combinations and 40 initial conditions, and 200 stored time steps. This permits comparison of integrated tracer observations against the resolved fields and variation of viscosity/diffusivity. It is simulated physical data, not laboratory evidence, and its periodic rectangular domain is not a matched cone/cylinder experiment.

Pin v2.0 and inspect per-file metadata. The official documentation reports that about 80% of v1.0 validation/test trajectories duplicated training trajectories, and says v2.0 rebuilt the splits with disjoint initial conditions. The overview and detail pages also give different resolution descriptions; the file headers should settle the actual array shape before implementation. Do not quote old benchmark scores as reliable. Use a selected parameter subset rather than downloading the full roughly 437.5-GB collection.

Source: https://polymathic-ai.org/the_well/datasets/shear_flow/

Rayleigh–Bénard is a subsequent boundary-driven test; active matter is a subsequent collective-orientation test. Their purpose is cross-system transfer of the diagnostic/repair mechanism, not confirmation of conical geometry.

Sources: https://polymathic-ai.org/the_well/datasets/rayleigh_benard/ ; https://polymathic-ai.org/the_well/datasets/active_matter/

### Other useful datasets

**PDEBench:** useful for inexpensive pipeline controls, especially time-dependent advection/Burgers and fluid problems with known generators and reproducible initial conditions. Select time-dependent subsets; static inverse problems cannot test memory. Useful for testing whether the method merely rediscovers ordinary nonlinear closure. Source: https://github.com/pdebench/PDEBench

**Johns Hopkins Turbulence Database:** useful for rich hidden circulation and subgrid stress against resolved velocity fields. Select a space-time dataset, not a spectacular high-resolution snapshot-only release. Query local cutouts first. One long simulation is not an ensemble of independent preparations, and incompressible constant density is not the appropriate informative observable; use velocity, circulation, flux or stresses. Source: https://turbulence.idies.jhu.edu/home

**inD:** naturalistic trajectories of vehicles, cyclists and pedestrians at four intersections; the original paper describes approximately ten hours and over 11,500 road users. Good later transfer test for density, flux and interaction summaries. Apply for appropriate noncommercial access or obtain commercial rights as necessary. The live landing page contains an apparent cross-dataset licensing-template inconsistency, so confirm actual supplied terms. Unobserved intentions, open boundaries and finite field of view prevent a clean microscopic-closure interpretation. Sources: https://arxiv.org/abs/1911.07602 ; https://levelxdata.com/ind-dataset/

**SocioPatterns:** potentially useful later for temporal-network predictive sufficiency. The verified high-school releases contain four days in 2011 and seven days in 2012, with contact lists in 20-second intervals. Contacts are observations, not conserved material transport or a full microscopic social state. It cannot directly adjudicate the cone/depth-fold mechanism. Source: https://sociopatterns.org/datasets/high-school-dynamic-contact-networks/

**Colloidal microchannels:** physically attractive for a future matched experiment. A verified study tracks particles entering confinement under pressure-driven flow, but its raw data are available upon request rather than a verified immediately downloadable archive. It is a collaborator/request-data option, not a frictionless starting dataset. Source: https://iopscience.iop.org/article/10.1088/1361-648X/ac7764

## 7. What would count as a strong result?

Before looking at held-out results, commit to a quantitative prediction or bound from the actual construction: a hidden influence/relaxation timescale, a dependence on geometry and observation, or an information–accuracy tradeoff. It must predict more than a freely fitted curve.

The strongest evidence chain would be:

1. An algebraic or exact-small-system result correctly identifies the closure failure and the missing variable.
2. Large controlled trials reproduce its predicted dependence across refinement and held-out taper/mixing parameters.
3. A small set of theory-selected measurements repairs prediction at a measured precision budget, compared with equal-budget generic summaries and memory models.
4. The same physically interpretable mechanism predicts a measurable held-out human or laboratory effect, with new parameters only where the physical system requires them.

Success may be better explanation or cheaper data acquisition at equal forecast quality, even if a large black-box predictor matches accuracy. Failure of a cone-specific difference after the proper controls narrows the geometric claim; it does not invalidate the entire program of predictive sufficiency.

## 8. Research provenance and baseline literature

Used the Emergent Mind API for a semantic search and a direct paper-detail/related-work lookup. Used the Semantic Scholar API for two searches and a reference trail. Read official dataset documentation and the Caserne metadata; read selected full-text passages in the two papers below, not their entire proofs. This is a targeted research/design pass rather than an exhaustive literature review.

- Lei, Baker and Li, *Data-driven parameterization of the generalized Langevin equation*, arXiv:1606.02596. Emergent Mind abstract and related-paper metadata read. Establishes a relevant existing data-driven memory-kernel/auxiliary-state baseline. https://www.emergentmind.com/papers/1606.02596
- Jung and Jung, *Dynamic coarse-graining of linear and non-linear systems: Mori–Zwanzig formalism and beyond*, arXiv:2307.08143. Abstract and selected nonlinear-projection and results passages read. Its example reproduces some low-order dynamics while missing higher-order statistics under linear projection, reinforcing the need for distributional tests. https://arxiv.org/html/2307.08143
- Brey, García de Soria and Maynar, *Kinetic theory of diffusion in a channel of varying cross section*, arXiv:2407.04300. Abstract and selected introduction/derivation passages read; Semantic Scholar reference trail consulted. Identifies geometric entropic-drift/effective-diffusion and fast-transverse-relaxation approximations as essential existing comparisons. https://arxiv.org/html/2407.04300v1

Search formulations: predictive coarse-graining, stochastic memory and varying-cross-section diffusion (Emergent Mind); Mori Zwanzig memory kernel coarse graining geometry diffusion, and diffusion channels varying cross section Fick Jacobs memory (Semantic Scholar). Paper identifiers were used to link preprint/published records, not counted as separate evidence.

Parallel Research did not return a completed report: the connector twice returned an authentication-success/retry message. No completed research response ID was produced. The first Emergent Mind HTTP client was blocked at the edge; the documented curl client succeeded. One guessed Well catalog URL returned 404; the actual overview and dataset pages were subsequently located. No clipboard credential was read or exposed.
