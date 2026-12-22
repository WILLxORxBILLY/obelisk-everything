# Sweep: learned geometry, hierarchy and cones, what cannot be recovered (items 2, 3, 5 of the brief)

tracker: pending. Agent-written by `skyfire` (subagent of the worker session on branch `claude/activation-l2-answer-0de6a4`, worktree HEAD `200810e2`), 2026-11-11 local (requests ran 01:29 to 01:36 UTC on 2026-11-12). Not reviewed. Nothing here is adopted, recommended or put to Will as a choice. No system named below is the project's model, and nothing in any source is evidence about the theory.

**What I read in the project.** `records/runs/20261111-placement-methods/brief.md` (in full; its Limits bind this file). As context only, not repeated: `records/runs/20261111-order-and-watch/snapshots/physics-tie-back-20261111T1923Z/threadC.md` (hyperbolic and Lorentzian embeddings, entailment cones, order embeddings, procedures P1 to P3) and the first 60 lines of `records/runs/20261111-order-and-watch/snapshots/measurement-first-pass-20261111T2131Z/PLACE.md` (trophic levels, SpringRank). The cone's own geometry: `git show "claude/session-e13cf057-20261111:theory/conjectures/C-041-the-cast.md"` and, for item 4 below, `git show "claude/session-e13cf057-20261111:theory/conjectures/C-047-what-the-outside-can-learn-of-the-inside.md"`, both read at commit **`c366e558f2441bc111c045f7c0fdc678f866000e`** of that branch (the brief cites `49b1d6c8`; the branch has moved).

**The cone as used below** (from C-041, its statement section): in the half-plane of a place's direction, r is distance from the axis, h height, surface r = 1 − h, departure d = r + h − 1; A at height 1; the half-angle is 45°. These coordinates are given by the theory. Everything below is about methods that produce coordinates from data, which is a different thing.

**The "activation" word.** Wherever "activation" appears in the literature below (network output units, neurons) it is not Will's activation and nothing here measures or stands for it.

**Depth marks.** ABSTRACT = abstract text in the Emergent Mind API result (saved JSON). ABSTRACT PAGE = the arXiv abstract page. PART = an HTML rendering (ar5iv or arxiv.org/html) read through the fetch tool, which returns a model-written summary of roughly the first 100,000 characters, not the raw text; sections named are those the summary reported. No source was read FULL in the sense of my own eyes on every page. **Author names**: for most papers I supplied author names in my request to the fetch tool from memory and the summary echoed them; they are therefore recalled, not independently confirmed, except where marked "confirmed". Titles and arXiv ids come from the API results and are reliable.

---

## (1) Learned geometry

### 1a. Implicit signed-distance fields

**arXiv 1901.05103, "DeepSDF: Learning Continuous Signed Distance Functions for Shape Representation"** (Park et al., recalled). Depth: PART (sections 3, 4.2, 5; appendices D, F per the summary).
- *Says.* A network takes a latent code and a 3D point and outputs a signed distance to a shape's surface; the surface is the zero level set, sign marks inside or outside. Training needs points with ground-truth signed distances computed from watertight meshes, normalised into a unit sphere and in a canonical pose; most samples are concentrated near the surface (App. F). The loss is a clamped L1 (Eq. 4), so the field is constrained only within a narrow band around the surface; no unit-gradient (eikonal) term is imposed, so away from the band the output need not be a distance at all. Stated limitation: the canonical pose must be known; otherwise an extra search over rotations and translations is needed. Short quotation: "currently assumes models are in a canonical pose."
- *Maps.* The signed field is the same kind of object as the theory's departure d: zero on the surface, signed by side. In the cone, d is already known in closed form (C-041); a learned signed field over the theory's coordinates would only be a fit of a surface the theory has already fixed, or a fit of something else (an intensity) mislabelled as distance.
- *Breaks.* The method needs ground-truth distances or an inside/outside label for training points; there is no approved measure that supplies either for records. It fixes pose and scale by normalisation, i.e. by fiat, which is exactly what a test of a fixed apex or a fixed angle must not do. Off the surface band it recovers nothing metric.

### 1b. Learned Riemannian metrics and pull-back metrics

**arXiv 1305.7255, "Non-linear dimensionality reduction: Riemannian metric estimation and the problem of geometric recovery"** (Perrault-Joncas and Meilă, recalled). Depth: PART (sections 2.1 to 2.5, 4.2, 5, 5.1, 6.1 to 6.3; Prop. 10, 12, 13; Alg. 1 to 3). Note: the API record gives the title as "...geometric discovery"; the rendered paper reads "geometric recovery".
- *Says.* Any embedding algorithm (Laplacian eigenmaps, Isomap, LLE and others) generally distorts the geometry; instead of correcting the embedding, estimate at each point the metric that the original manifold induces on the embedding coordinates, from the Laplace–Beltrami operator applied to products of coordinates (Prop. 13, Alg. 3). With that metric, lengths, angles, areas and volumes computed in the embedding match the manifold's (Prop. 12). Assumptions: compact manifold, i.i.d. sample from a density with respect to volume, intrinsic dimension d known in advance, bandwidth shrinking with n, density renormalisation (λ = 1) to remove the effect of non-uniform sampling; results asymptotic. Short quotation: "Manifold learning algorithms generally fail at preserving the geometry".
- *Maps.* This is the cleanest statement found that **coordinates from data are not unique; only the geometry carried with them can be**. Whatever coordinates an application learned, a height or a direction read off them is not meaningful until the metric is carried along and the reading is shown to be coordinate-independent.
- *Breaks.* It recovers the geometry of whatever manifold the data sit near, under the similarity used to build the graph; it says nothing about whether that manifold is the theory's cone, and it needs d supplied.

**arXiv 1806.04994, "Only Bayes should learn a manifold (on the estimation of differential geometric structure from data)"** (Hauberg, recalled). Depth: PART (sections on setup, kernel methods, GP-LVM, deep generative models, as summarised).
- *Says.* Learn a smooth map f from a latent space to data space; the pull-back metric JᵀJ makes the latent space Riemannian. Latent coordinates are determined only up to reparametrisation (a "swirl" that preserves a unit Gaussian changes latent Euclidean distances); the pull-back metric is invariant. Away from the data, non-probabilistic kernel fits make the metric vanish (geodesics "teleport" through empty regions) or go flat; only a model whose uncertainty grows away from the data keeps geodesics on the data. Experiments: one toy circle in 1000 dimensions.
- *Maps.* In the theory nothing moves and places are fixed; a region of the cone with no observed places is not observed, and this paper shows a learned geometry there is set by the regulariser or prior, not by data.
- *Breaks.* The data space must be a Euclidean measurement space in which distances already mean something; for records that is the untested step.

Read at ABSTRACT only: arXiv 1711.01204 ("Metrics for Deep Generative Models"), 1710.11379 ("Latent Space Oddity: on the Curvature of Deep Generative Models"), 1901.07229 ("Fast and Robust Shortest Paths on Manifolds Learned from Data"), 1907.00296 ("Geodesic Distance Estimation with Spherelets"). All four say, at abstract level, that latent Euclidean distance is a poor proxy and that distance should be the shortest path under a metric induced by the generator or by local fits. Not opened further.

### 1c. Identifiability of learned representations

**arXiv 2007.00810, "On Linear Identifiability of Learned Representations"** (Roeder, Metz, Kingma, recalled). Depth: PART (Def. 1, Thm 1, sections 2.2, 3.2 to 3.3, 4, 5.1 to 5.4, 6).
- *Says.* For a broad family of models scored by inner products (softmax classifiers, contrastive predictive coding, the GPT family, triplet losses), two models that fit the same distribution have representations related by an **invertible linear map** (Thm 1), under a diversity condition (enough distinct targets) and in the infinite-data limit. Tested by canonical correlation between independently trained models. Short quotation: "identifiable in function space, up to a linear indeterminacy."
- *Maps (my inference; the paper does not say it in these words).* An invertible linear map does not preserve lengths or angles. So in any such representation, a half-angle, a slope of 1, an "equal arms" property (C-041 item 3) or a ratio of distances is **not identified**; only properties invariant under linear maps are (incidence, order along a line, convexity, ratios along one line).
- *Breaks.* Only the final layer is covered; finite data has no guarantee.

### 1d. Graph networks over geometry

**arXiv 2302.05743, "Is Distance Matrix Enough for Geometric Deep Learning?"** Depth: ABSTRACT. Says: message passing over all pairwise Euclidean distances cannot distinguish some symmetric point configurations; higher-order variants are complete. Maps: a network fed only the distances between places loses information about arrangement unless it is higher-order. Not opened. arXiv 1611.08097 and 2104.13478 (geometric deep learning surveys): titles only, not read.

---

## (2) Hierarchy, levels and cones, with tests

threadC covered Poincaré, Lorentz, entailment-cone and order embeddings, Lorentzian MDS and spacetime embeddings; PLACE covered trophic levels (MacKay et al. 2020, arXiv 2001.05173) and SpringRank. Not repeated. What follows are **tests** of tree-likeness, curvature and geometry, and what each assumes.

### 2a. Gromov hyperbolicity (four-point condition)

**arXiv 1201.1717, "On the Hyperbolicity of Small-World and Tree-Like Random Graphs"** (Chen, Fang, Hu, Mahoney, recalled). Depth: PART (sections 2.1, 3.1 Thm 1, 4).
- *Says.* δ (four-point condition) is 0 for trees and always at most half the diameter, so "hyperbolic" must be judged as δ against diameter across a family of growing graphs (constant, logarithmic, weak, or none). Kleinberg small-world graphs are not polylogarithmically hyperbolic even at the navigable setting. Ringed trees are constantly hyperbolic, but adding random leaf links destroys this except under exponentially decaying link probability. The authors conclude δ is quite sensitive to base structure and to long-range links. No randomised null is used.
- *Maps.* A single δ on one finite graph is not a test; it is a number bounded by the diameter.

**arXiv 1307.0031, "On the Hyperbolicity of Large-Scale Networks"** (authors not recorded in my reading). Depth: PART (sections as summarised).
- *Says.* δ estimated from sampled quadruples, read from the peak of the distribution, compared with diameter; road networks are the negative control (clearly non-hyperbolic), lattices flat references, a {3,7} hyperbolic grid the positive reference. Only Erdős–Rényi graphs are considered as a random null (cited, not tested); degree-preserving nulls are not tested. A flattening curve can be hyperbolicity or a boundary effect; telling them apart needs families of graphs. Renormalisation is said to preserve and amplify hyperbolicity, by numerical evidence only ("This argument is not a proof.").

**arXiv 1402.3364, "Metric tree-like structures in real-life networks: an empirical study"** (Abu-Ata and Dragan, recalled). Depth: PART.
- *Says.* Tree-likeness has several linked parameters (hyperbolicity, cluster-diameter and cluster-radius of a layering partition from a start vertex, tree-length, tree-breadth, tree-distortion), with inequalities among them such as δ ≤ Δs ≤ O(δ log n). The layering partition depends on the chosen start vertex; the study used one random start per data set and did not report root sensitivity. Raw values only; no random null. Directed graphs were made undirected.
- *Maps.* Even the one parameter built from a root does not test for a root: the root is chosen, and the tree-likeness parameter is minimised or sampled over roots.

**arXiv 1210.3323, "Computing the Gromov hyperbolicity of a discrete metric space"**: ABSTRACT. Exact δ costs about O(n^3.69); a 2-approximation O(n^2.69); fixed-base-point δ reduces to a (max,min) matrix product. **arXiv 1503.03061, "Hyperbolicity Measures 'Democracy' in Real-World Networks"**: ABSTRACT. Reads small δ as a few vertices carrying many shortest paths, and introduces hyperbolicity of a vertex's neighbourhood ("influence area").

*My judgment on 2a.* A hyperbolic space is homogeneous: it has no distinguished point. Evidence of small δ is evidence of tree-likeness of a metric, not of an apex, a root or a level ordering, and never of a particular opening angle. The Euclidean cone of C-041 is not a negatively curved space (its surface is intrinsically flat away from the apex; elementary geometry, not from a source), so a hyperbolicity test is not a test of the cone's shape.

### 2b. Detecting latent hyperbolic geometry against a non-geometric null

**arXiv 2206.01553, "Detecting hyperbolic geometry in networks: why triangles are not enough"** (Michielan, Litvak, Stegehuis, recalled). Depth: PART.
- *Says.* Null: an inhomogeneous random graph with the same degree distribution and no positions; alternative: a geometric inhomogeneous random graph (equivalent to hyperbolic random graphs in a limit). Triangle counts and clustering do not separate them: counts scale alike for exponent τ < 7/3, and the authors build a non-geometric two-type model whose clustering stays constant (a **false positive** for clustering). Their statistic W sums 1/(dᵢdⱼdₖ) over triangles; it stays bounded without geometry and grows at least linearly with it. No significance level is given; the decision is by growth across snapshots of different size. All four real networks showed linear growth; hidden communities may also produce it, so linear growth is **not specific** to hyperbolic geometry.

### 2c. Testing which constant-curvature geometry fits a distance matrix

**arXiv 2012.10559, "Identifying the latent space geometry of network models through analysis of curvature"** (Lubold, Chandrasekhar, McCormick, recalled). Depth: PART (sections 1 to 4.1; Assumptions 1.1 to 1.3; Props 3.1 to 3.5; Eqs 4 to 10, 12, 14).
- *Says.* From cliques in one graph (or any consistent estimate of distances among K points), form a distance matrix, then test in turn Euclidean, spherical and hyperbolic space by the sign of a particular eigenvalue of a curvature-dependent transformed matrix, with a bootstrap null; also estimate curvature and dimension. Assumptions: simply connected, complete, **constant** curvature (inhomogeneous spaces ruled out); latent positions i.i.d.; at least K > p* points in the support to identify the manifold; a known link from distance to edge probability. Footnote: testing one eigenvalue does not by itself establish hyperbolicity. Not rejecting a geometry means only that the distances are consistent with it.
- *Maps.* This is the one established procedure found that **tests** a geometry rather than learning inside an assumed one. It tests type, curvature and dimension, not shape within the space.
- *Identifiability (my inference from the equations as summarised, not stated in the paper):* curvature enters only multiplied by distance, so curvature is identified only once the units of distance are fixed, here by the exponential link.
- *Breaks.* A cone surface is neither constant-curvature nor complete at the apex; a solid cone region inside Euclidean 3-space is a subset of a flat space. The test cannot say "cone"; at best it says "flat, dimension 3".

### 2d. Discrete curvature

**arXiv 2008.01209, "Ollivier-Ricci curvature convergence in random geometric graphs"** (van der Hoorn, Cunningham, Lippner, Trugenberger, Krioukov, recalled). Depth: PART (sections II.3, III, IV.1 to IV.2, V; Eqs 10 to 20).
- *Says.* For random geometric graphs on a known Riemannian manifold, a generalised Ollivier curvature over **mesoscopic** neighbourhoods, rescaled, converges to Ricci curvature (Eqs 10, 16) only within stated windows of neighbourhood and connection radii as density grows (Eq. 12). The **standard one-hop definition cannot converge**. Nothing is proved for networks of unknown origin; inferring geometry from a discrete structure is left open (section V).
- **arXiv 1712.07600** (Forman vs Ollivier curvature): ABSTRACT; the two are highly correlated on many networks. **arXiv 1501.04138, 1607.08654**: titles only.
- *Maps.* A curvature number from a graph of records is not a curvature of anything unless the graph is a geometric sample of a manifold at a known density scaling.

### 2e. Levels and ranking from directed comparisons (extending PLACE)

**arXiv 2001.05173, "How directed is a directed network?"**: ABSTRACT (PLACE read it PART). The abstract confirms levels on any directed network without source nodes, and coherence as alignment of edges in one global direction. *What I add from the abstracts and PLACE's reading, as my judgment:* levels are unique only up to one additive constant per connected component (PLACE finding 3), so **the level of the top is not fixed by data**; the unit is "one edge"; and nothing makes the highest-level node unique. **arXiv 1202.0191, "Hierarchy measure for complex networks"** (global reaching centrality): ABSTRACT; a hierarchy score as the gap between maximum and mean reach. **arXiv 1504.01070, "Sync-Rank"**: ABSTRACT; ranking from incomplete, inconsistent pairwise comparisons as angular synchronisation over SO(2), with spectral or semidefinite relaxation and a noise bound for exact recovery. **arXiv 1505.01462** (sharp minimax bounds with topology dependence): title only, not read; its title says the comparison graph's topology limits what is estimable.

### 2f. Is there an established test for a FIXED opening angle or a FIXED apex?

**None found.** What came closest:
- **arXiv 1309.6581, "Exact inversion of the conical Radon transform with a fixed opening angle"** (ABSTRACT): integrals over cones whose opening angle and axis are **given by the instrument**; the angle is an input, never tested.
- **arXiv 1603.04582, "Extraction of cylinders and cones from minimal point sets"** (ABSTRACT): algebraic fitting of a cone through six points (or fewer oriented points) in space, with bounds on the number of solutions. Apex and angle are free parameters to be fitted, in a space where distances are already Euclidean.
- Entailment-cone and hyperbolic-cone embeddings (threadC) **learn** apertures; a fixed aperture there is a hyperparameter.
- Lubold et al. (2c) test curvature type, not a cone.

A test of a fixed apex and angle could be assembled (constrained fit against a free fit), but I found no established method, and its meaning would depend on the representation being identified up to similarity at least (see 4b). "Not found" is not "does not exist": my searches were arXiv only (section 7).

---

## (3) Static places against trajectories

**Static (no motion assumed):** DeepSDF and signed fields; Riemannian metric estimation and pull-back metrics; linear identifiability; Gromov δ and tree-likeness parameters; the weighted-triangle statistic; the curvature-type test of Lubold et al.; Ollivier–Ricci curvature; trophic levels, SpringRank and pairwise ranking; h-MDS. All take one snapshot of positions, distances or edges. (The weighted-triangle test uses snapshots of growing size, which is growth of a record, not motion of units.)

**Resting on trajectories of moving units:** trajectory inference from population snapshots. Two read:

**arXiv 2102.09204, "Towards a mathematical theory of trajectory inference"** (Lavenant, Zhang, Kim, Schiebinger, recalled). Depth: PART (sections 1.1 to 1.3.7, 2, 2.1; Thms 1.1/2.1, 1.2/2.3; Remark 2.6).
- *Says.* Observed: independent samples of the population density at each time; no unit is followed. The population model is **Eulerian** (a density solving a drift-diffusion-branching equation, Eq. 1.2); the target is **Lagrangian** (a law on paths). Paths are recovered only if the drift is the gradient of a potential and the diffusion coefficient is known; otherwise not unique (with unknown diffusion, different potentials and noise levels give the same equilibrium but different paths). A periodic motion with constant marginals is invisible. Consistency is not quantitative; branching is not covered.

**arXiv 2410.22729, "Identifying Drift, Diffusion, and Causal Structure from Temporal Snapshots"** (Guan et al., recalled). Depth: PART (sections 2.2, 3.1 to 3.2, 4; Defs 1, 2, 4; Thms 3, 5, 6; Eqs 10 to 11).
- *Says.* For linear drift and additive noise, drift and diffusion are identifiable from the time-marginals if and only if the initial distribution lacks a generalised rotational symmetry (Thm 5). Counterexample (Eqs 10 to 11): Brownian motion and a rotating process from the same point have identical marginals. Discrete observation times can alias a rotation. Only GGᵀ, not G, is identified. Short quotation (the sentence continues beyond it): "non-identifiability is only possible if the initial marginal".
- Also ABSTRACT only: arXiv 2205.07146, 2206.14928, 2106.06345.

*Maps.* The theory's records are intensities at fixed places over time (W-090: a cell is a fixed place). That is already an Eulerian description, and these two papers show that **a motion story added on top of an Eulerian record is underdetermined**: different motions, or motion and no motion, give the same record unless strong structure (gradient drift, known noise, no symmetry) is imposed. The parallel with C-047 item 4 (a slice cannot tell an inside from its mirror) is a parallel of form only: both are symmetry-induced non-identifiability; neither is evidence about the other.

*Breaks.* Methods resting on motion (trajectory inference, velocity fields) are marked **resting on motion**. Their Eulerian part, the density equation, is a field over fixed coordinates and is the only part that transfers in form; the recovered paths do not.

---

## (4) What cannot be recovered

**4a. Isometries and choice of centre.** **arXiv 1804.03329, "Representation Tradeoffs for Hyperbolic Embeddings"** (Sala, De Sa, Gu, Ré, recalled). Depth: PART (sections 3, 3.2, 4.1, 4.2; Prop. 3.1; Lemmas 4.2, 4.3, D.1; Alg. 2; Table 5).
- *Says.* Given all pairwise hyperbolic distances, h-MDS recovers points **up to isometry** (section 4.1); the output is centred at a "pseudo-Euclidean mean", a choice, and can be recentred by any isometry. Trees embed with distortion 1 + ε, but precision needed grows linearly with the longest path (Lemma D.1 lower bound; about 500 bits for WordNet in two dimensions); the edge scale τ is a free choice trading distortion against precision; breaking long cycles to make a tree necessarily adds distortion; dimension reduction by principal geodesic analysis is non-convex.
- *Maps.* In hyperbolic space every point can be moved to the origin by an isometry, so "the root sits at the origin" is a convention of the fit, not a recovered fact, unless the loss breaks the symmetry (threadC's norm-based scores do this by design).

**4b. What each family identifies (my synthesis from the sources above).**

| Family | Identified up to | Preserved | Not recovered |
|---|---|---|---|
| Euclidean MDS from all distances (standard; restated in 1804.03329 §4.1) | rotation, reflection, translation | distances, angles | a privileged point, orientation |
| h-MDS (1804.03329) | isometries of hyperbolic space | distances | any distinguished point; absolute scale is tied to curvature |
| Curvature-type test (2012.10559) | units of distance, via the link (my inference) | type and sign of curvature, dimension | shape within the space |
| Embedding + carried metric (1305.7255) | any change of coordinates | lengths, angles, volumes under the carried metric | the coordinates themselves |
| Pull-back metric (1806.04994) | reparametrisation of latent space | geodesics near data | geometry where there is no data |
| Inner-product representations (2007.00810) | invertible linear map | incidence, linear order along a line (my inference) | lengths, angles, a 45° slope |
| Trophic levels / SpringRank (PLACE) | one additive constant per component | differences of level | the level of the top; a unit other than "one edge" |
| Trajectory inference (2102.09204, 2410.22729) | symmetries of the initial density | the curve of marginals | paths, under symmetry or unknown noise |

Consequence for a fixed 45° half-angle (my judgment): a cone's half-angle survives rotation, translation and uniform scaling, and nothing more general. In a representation identified only up to a linear map, or up to reparametrisation, "the angle is 45°" has no meaning. In a hyperbolic or ranking representation the apex is not identified at all.

**4c. Dimension and similarity.** Perrault-Joncas and Meilă need the intrinsic dimension supplied; Lubold et al. estimate it but do not claim consistency for their dimension estimator; Sala et al. trade dimension against bits. **arXiv 2110.14507, "Detecting the ultra low dimensionality of real networks"** (Almagro-Blanco, Boguñá, Serrano, confirmed on the abstract page): ABSTRACT PAGE; a hyperbolic-model-based dimension estimate reports dimensions far below other approaches, so **the dimension found depends on the geometry assumed**. Every method above starts from a chosen similarity or edge definition; none is invariant to that choice.

**4d. Sampling density and finite observation points.** Perrault-Joncas and Meilă: density must be renormalised out, results asymptotic, bandwidth hard to choose. Ollivier curvature: convergence only within density-scaling windows, never at one hop. Hauberg: no-data regions are set by the regulariser. Lubold et al.: need K > p* well-spread points to identify the manifold. h-MDS: exact recovery needs all pairwise distances. Guan et al.: identifiability needs continuous-time marginals, discrete times alias. Lavenant et al.: no rates. **arXiv 1705.00989, "Non-Asymptotic Rates for Manifold, Tangent Space, and Curvature Estimation"**: ABSTRACT; minimax rates and lower bounds for curvature (second fundamental form) estimation from n samples exist, i.e. curvature from finite samples has a floor on its error. Compare C-047 item 2 (more inside points than reading places leaves a hidden change of weights): same counting form, different object.

---

## (5) Falsifiable predictions an application could run

Each is stated for an application that has records over a declared set of fixed places and a declared similarity or edge rule, frozen before outcomes. None was run. Each tests the method or a mapping, not the theory, unless said.

1. **Carried metric (1305.7255).** Two different embedding algorithms on the same places, each with its estimated metric, give geodesic distances whose rank correlation exceeds a pre-set threshold and beats a place-label-shuffled control. *Fails if* the distances depend on the algorithm: then no stable geometry is in the records under that similarity.
2. **Pull-back geometry in gaps (1806.04994).** Hold out all places in one region; refit; geodesic distances across the held-out region predicted by the model agree with those from the full fit. *Fails if* they shortcut ("teleport"): the geometry there was the regulariser's.
3. **Identification class (2007.00810).** Two independently trained representations of the same places align by a similarity transform (rotation, reflection, uniform scale) with residual not significantly worse than by a general linear map. *Fails if* only a general linear map aligns them: then angles and the 45° are not identified in that representation and must not be read.
4. **Signed field (1901.05103 form).** Given an independent inside/outside label (none approved exists), a signed field fitted over the theory's (h, r) has its zero set within a pre-set tolerance of r = 1 − h. *Fails if* the fitted zero set lies elsewhere. Note: this tests a surface slope in (h, r); it uses no pairing or angle between points taken from A.
5. **Hyperbolicity (1201.1717, 1307.0031).** δ/diameter of the record graph lies below the 5th percentile of a degree-preserving randomised null, and stays bounded as nested snapshots grow. *Fails if* not. Even a pass says tree-like metric, not apex.
6. **Weighted triangles (2206.01553).** W grows at least linearly over nested snapshots, and a community-preserving non-geometric null does not grow so. *Fails if* W is bounded, or the null grows alike (then growth is not evidence of geometry).
7. **Curvature type (2012.10559).** If the places sit in a flat three-dimensional space and records give consistent distance estimates among well-spread place groups, the Euclidean test is not rejected at dimension 3 and the estimated dimension is not below 3. *Fails if* Euclidean is rejected or the dimension differs. The link from records to distances is itself the untested step.
8. **Ollivier curvature (2008.01209).** The sign of mesoscopic curvature estimates is stable across neighbourhood radii inside the convergence window. *Fails if* it flips with radius: then it is not curvature of anything.
9. **Levels (2001.05173 via PLACE).** Trophic incoherence lies below an edge-direction-randomised null, held-out edge directions are predicted, and the records stating the declared top fall among the highest-level nodes in their component. *Fails if* any of the three does not hold. Passing fixes level differences only, never the top's absolute level.
10. **Motion against no motion (2102.09204, 2410.22729).** On intensity series at fixed places, adding a transport (motion) term does not improve held-out prediction over a fixed-place model by more than a pre-set margin. *Fails if* it does. If the initial pattern is symmetric, the literature predicts the two cannot be told apart at all, so a "win" there would itself be suspect.
11. **Fixed apex and angle (no established method; my construction).** In a representation passing test 3, a cone fit with apex pinned at the declared place of A and half-angle 45° is not rejected against a fit with both free, by a likelihood-ratio or held-out comparison fixed in advance. *Fails if* rejected. Undefined if test 3 fails.

---

## (6) Where it breaks

- **Coordinates from data against coordinates from the theory.** Every method here produces coordinates, levels or curvature from data under a chosen similarity; the theory's height, direction and departure are given by the theory. Before a learned coordinate could be read as one of the theory's, an application would have to show, at minimum: (i) the learned geometry is stable across algorithms and encoders (tests 1, 3); (ii) its identification class is no larger than rotation, reflection, translation and uniform scale, or else only invariants of that class are read (4b); (iii) the dimension found matches without being imposed; (iv) the point read as A is located by the data, not by centring, normalisation or a loss that pins it (4a; threadC's root-at-origin conventions); (v) the unit of height is fixed by something other than "one edge" or a normalisation; (vi) the mapping holds on places held out of the fit; (vii) the similarity or edge rule was frozen before outcomes and its choice is shown not to drive the result (4c). The approved text binds here: "Reliable extraction alone does not establish coordinates." (CURRENT-POSITION section 8, as quoted in the brief.)
- **Tree-likeness, hyperbolicity and curvature are not cone tests.** They measure properties of a metric; a homogeneous negatively curved space has no apex; the theory's cone is a flat-space object. A pass on 2a to 2d would be about the records' metric, not about the cone.
- **No pairing or angle from A.** Nothing above uses an angle between two points taken from the top of the cone (W-091). Hyperbolic-cone apertures (threadC) are angles measured at points, which is close to that ground; I have built nothing on them. A distance between two places, wherever it appears above, is a quantity only.
- **Motion.** Trajectory methods rest on motion and their paths do not transfer; the record they start from is already a field at fixed coordinates.
- **Learned fields over the cone.** Fitting an intensity field over the theory's coordinates (an implicit representation) is possible in form, but what is fitted would be an intensity, not geometry; calling the fitted field's level sets "surface" or its magnitude "departure" would be a relabelling, not a finding.

---

## (7) Searched, not covered, refusals, PDFs, conduct

**Emergent Mind API queries (24 of the 30 cap; EM_NUM=12; no date filters):**
1. implicit neural representation signed distance function learning
2. learning a Riemannian metric from data
3. neural geodesic distance learning on point clouds and meshes
4. pullback metric of a decoder latent space geometry
5. identifiability of learned representations up to transformation
6. geometric deep learning equivariant graph neural network distances
7. estimating Gromov hyperbolicity of networks
8. statistical test for tree-like structure in a metric space
9. trophic coherence directed networks
10. measuring hierarchy in directed networks flow hierarchy
11. ranking from pairwise comparisons spectral method consistency
12. Ollivier Ricci curvature of networks
13. inferring latent hyperbolic geometry of complex networks
14. Eulerian versus Lagrangian formulation trajectory inference from population snapshots
15. lower bounds on distortion of embedding graphs into hyperbolic or Euclidean space
16. uniqueness of multidimensional scaling reconstruction from incomplete distances rigidity
17. manifold learning sampling density bias geodesic estimation
18. minimax estimation of manifold curvature from samples
19. estimating the apex and opening angle of a cone from point data
20. testing the sign of curvature of a metric space from samples
21. hypothesis test for curvature of latent space in network models
22. learning mixed curvature product manifold embeddings
23. measuring ultrametricity of data hierarchical clustering
24. identifiability of trajectory inference from snapshot marginals

**Allowance remaining after the last call, as the script printed it: 8108 of 10000.** The counter fell by more than one between some of my calls (for example 8146 to 8145 to 8144 to 8142), so another user of the same account was likely querying concurrently; I count only my 24. Raw results are saved outside the repository in the scratch folder `em-raw-geometry`.

**Pages opened (sequential, at least 15 seconds apart, timed with `date`):** robots files of arxiv.org (crawl-delay 15 s for all agents; `/abs` and `/html` allowed) and ar5iv.labs.arxiv.org (only `/log/` disallowed, no delay; I kept 15 s); then ar5iv renderings of 2012.10559, 1804.03329, 1806.04994, 1305.7255, 2206.01553, 1201.1717, 2102.09204, 1901.05103, 2007.00810, 2008.01209, 1402.3364, 1307.0031; arxiv.org/html/2410.22729; arxiv.org/abs/2110.14507. Fourteen papers in all; the fetch tool reported reading only the first 100,000 characters of the longer pages, so later sections and appendices were not seen. **No PDF fetched or cached. No refusals.**

**Not covered.** Spectral coordinates (items 1 and 4 of the brief; the other sweep). Classic sources not on arXiv and so absent from this index: Gromov's original work on hyperbolic groups, Bourgain's and Linial–London–Rabinovich's embedding distortion bounds, Sarkar's tree embedding (seen only as restated in 1804.03329), Levine's trophic levels, classical MDS (Torgerson, Gower), Kendall-style ranking theory, phylogenetic tests of treeness. Neural fields with eikonal regularisation (no such paper opened), mixed-curvature embeddings (abstracts not read), ultrametricity tests (results not useful), Eulerian velocity-field methods beyond the two trajectory papers, and the many titles listed in the raw results but not opened. Not searched: Consensus, Semantic Scholar or any other index (the owner requires Emergent Mind).

**Conduct.** No lapse noticed. One matter to declare: the author names I gave the fetch tool for several papers came from memory, and the summaries echoed them; they are marked "recalled". The fetch summary for 2410.22729 added a check of its own (a Gaussian version of the counterexample); I have not relied on it. The summary for 2012.10559 offered an inference about curvature and scale; I have marked it as an inference.
