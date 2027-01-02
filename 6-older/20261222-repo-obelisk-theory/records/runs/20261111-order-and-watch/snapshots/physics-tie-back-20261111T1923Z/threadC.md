# Thread C: coordinate positioning — reading notes (agent-written, 2026-11-11)

## 1. Nickel & Kiela 2017, Poincaré embeddings, NeurIPS. arXiv 1705.08039. READ: full text.
- Loss: softmax ranking over observed pairs vs 10 sampled negatives, distance = Poincaré arcosh form. Symmetric distance; hierarchy emerges unsupervised via NORM (distance to origin). Root near origin, leaves near boundary.
- WordNet noun transitive closure (82,115 nouns, 743,241 edges): d=5 MAP 0.823 vs Euclidean 0.024 (d=5), Euclidean 0.168 at d=200. Link pred MAP ~0.85.
- HyperLex graded entailment: score = -(1+alpha(||v||-||u||)) d(u,v), alpha=1e3: Spearman 0.512 (best prior 0.283; Euclidean 0.389).
- Collaboration networks: Fermi-Dirac edge prob (Krioukov), Poincaré beats Euclidean mostly at low dim.
- Role map: norm = generality (height-like, inverted: centre = general); angular position = similarity/direction; no fixed apex — origin plays root. Data: pairs/graph.
- Failure modes (per Ganea 2018 who read it): most points collapse to boundary; symmetric distance can't encode asymmetry, needs heuristic norm score. Authors: init/burn-in matters.

## 2. Nickel & Kiela 2018, Lorentz model, ICML. arXiv 1806.03417. READ: full text.
- Lorentz (hyperboloid) model, <x,y>_L = -x0y0 + sum xi yi, d = arcosh(-<x,y>_L). Closed-form geodesics, RSGD with exp map; avoids Poincaré numerical instability. Big gains in low dim (2D WordNet nouns MR 90.7 -> 22.8).
- Key: infers hierarchy from UNSTRUCTURED SYMMETRIC SIMILARITY, separating relatedness (distance) from generality (norm). Assumptions: (1) comparable concepts more similar; (2) general concepts are similar to more concepts.
- Evaluates norm vs normalized depth rank sp/(sp+lp): Spearman rho 0.59–0.76 (d=10) across WordNet, EuroVoc, ACM, MeSH.
- Enron email graph (no hierarchy given): norm vs org rank Spearman 0.589, better than degree (0.463), closeness, eigen (0.555), betweenness (0.319). Cognate data: ancient languages near centre.
- Role map: x0 (time coordinate on hyperboloid) = monotone in norm = generality → candidate HEIGHT. Direction in spatial part = phi. Data: any pairwise similarity matrix.
- Limit: norm ≈ generality rests on assumption 2 ("general = similar to many") — i.e. it is close to a centrality measure; on Enron only modestly better than eigen centrality.

## 3. Ganea, Bécigneul & Hofmann 2018, Hyperbolic entailment cones, ICML. arXiv 1804.01882. READ: full text.
- Entailment = nested geodesically convex cones at each point; four axioms (axial symmetry, rotation invariance, continuity, transitivity) force closed form aperture psi(x) = arcsin(K(1-||x||^2)/||x||) (Poincaré); Euclidean: r sin psi = K. Cone at origin impossible (aperture <= pi/2; must exclude an eps-ball around origin).
- Energy E(u,v) = max(0, Xi(u,v) - psi(u)) = angle outside the cone; max-margin loss.
- WordNet, test F1 d=10 with 50% closure edges: hyperbolic cones 94.4 vs Poincaré 85.3, order emb 84.1. At 0% non-basic edges, order embeddings win (43.0 vs 32.2).
- Role map: E(u,v) = ANGULAR DISTANCE OUTSIDE A CONE SURFACE — a direct analogue of d (distance outside surface, zero = inside/compatible). Apex = the more general item; cones nest.
- Failure modes: init very important (pretrain Poincaré, rescale 0.7); weak with no transitive-closure edges; Poincaré emb collapse to border.

## 4. Clough & Evans 2016/2017, Embedding graphs in Lorentzian spacetime, PLoS ONE 12(11):e0187301. arXiv 1602.03103. READ: full text.
- Lorentzian MDS: double-centre separation matrix, B = X G X^T, G = diag(-1,1,..). One negative eigenvalue = time dimension.
- Timelike separation^2 = -(longest path)^2 (causal set result); spacelike via "naive spatial distance" (min longest path between common past/future pair).
- Causal sets recovered; citation networks (hep-th, hep-ph, US Supreme Court) AUC between causal set and random DAG. Random DAG shows no clear eigenvalue gap = no natural dimension → a TESTABLE DIAGNOSTIC.
- Role map: time coordinate = height; spatial coords = direction; light-cone condition with c varied → edge = inside cone. Lightlike = surface.
- Limits: naive spatial distance fails >2D large graphs; multiple negative eigenvalues appear (multiple time dims?). Needs a DAG.

## 5. Vendrov, Kiros, Fidler & Urtasun 2016, Order-embeddings of images and language, ICLR. arXiv 1511.06361. READ: full text.
- Reversed product order on R^N_+: x above y iff x_i <= y_i all i; origin = TOP (most general). Penalty E(x,y)=||max(0,y-x)||^2, zero iff order holds. Max-margin with negatives; without negatives trivial collapse.
- WordNet held-out edges acc 90.6 vs transitive-closure baseline 88.2; COCO caption-image retrieval SOTA at the time; SNLI 2-class 88.6.
- Striking test: REVERSING order (images above captions) performs atrociously (R@1 11.2 vs 46.7) → the direction of generality is empirically testable, not a free choice. Directly usable as a falsification design for "which end is constitutive".
- min/max ~ abstraction/composition.
- Role map: penalty E = distance outside the region (d analogue, zero = inside). Origin = A-like top. Coordinates' magnitude = specificity (inverse height).
- Limits: orthant regions overlap heavily, capacity linear in dim (per Ganea); needs negatives.

## 6. Huh, Cheung, Wang & Isola 2024, The Platonic Representation Hypothesis, ICML. arXiv 2405.07987. READ: substantial parts (pp1-4, 10-11, App A, C).
- Alignment = mutual k-NN overlap of kernels (k=10, 1024 WIT image-caption pairs); CKA showed weak trends, CKNNA bridges. 78 vision models: more competent (VTAB) → more aligned. LLM-vision alignment rises ~linearly with LM score but tops at ~0.16 of max 1.
- Limits stated: only for bijective/high-info projections; abstract concepts may not convey across modalities; special-purpose systems might not converge; metric choice debated; 0.16 ambiguous.
- Role map: no height/direction per se; gives a TEST: if the cone is a "platonic" structure, cone coordinates computed from two independent encoders (or two record types) of the same items should agree (mutual-kNN on placements). The "shared statistical model" claim licenses kernel-level (relational) not coordinate-level agreement.

## 7. Park, Choe, Jiang & Veitch 2025, The geometry of categorical and hierarchical concepts in LLMs, ICLR 2025. arXiv 2406.01506. READ: substantial parts (pp1-2, 6, 9-10, App A-G).
- After whitening unembeddings into a "causal inner product" g(y)=Cov^-1/2 (gamma - E gamma), binary features become VECTORS ell_w with tokens of w projecting to constant b_w, others 0. Categorical concepts = polytopes (simplices for freely-manipulable ones).
- Theorem 8 hierarchical orthogonality: ell_parent ⊥ (ell_child - ell_parent); parent-grandparent difference ⊥ child-parent difference. So ||child||^2 = ||parent||^2 + ||child-parent||^2: specificity INCREASES NORM, as in Pythagorean stacking. (my reading of their B.9-B.13).
- Validated on Gemma-2B and LLaMA-3-8B, 900+ WordNet synsets; controls: random parent (not orthogonal), shuffled unembeddings + 70% train split (orthogonality breaks) → not a high-dim artefact.
- Fails under naive Euclidean inner product (whitening is essential). Only final layer. They explicitly do NOT find hyperbolic structure in LLMs.
- Role map: norm of concept vector = specificity (inverse height); parent vector direction = axis; child-parent differences live in orthogonal complement = "direction around the axis" at that level. A general reference A → a vector whose orthogonal complement holds subordinates. THIS IS A CONE-LIKE STACK: height along ell_A, siblings spread orthogonally.

## 8. Desai, Nickel, Rajpurohit, Johnson & Vedantam 2023, Hyperbolic image-text representations (MERU), ICML. arXiv 2304.09172. READ: substantial parts (pp1,3-4,7-9, App A, D).
- Lifts encoder output onto Lorentz hyperboloid via exp map at origin (parameterize only space components, x_time = sqrt(1/c + ||x_space||^2)); learnable curvature c; contrastive loss with negative Lorentzian distance + entailment cone loss (half-aperture asin(2K/(sqrt c ||x_space||)), K=0.1) "text entails image".
- Result: 12M RedCaps items: text and images form two concentric rings around origin, text nearer (Fig 4); CLIP distributions overlap. Image→ROOT geodesic traversals retrieve progressively more generic text.
- Ablations: entailment loss barely changes retrieval accuracy but is needed for structure; fixed c=1 fails at ViT-L; Lorentz inner product in loss diverges.
- Limits: linear probe underperforms CLIP; hierarchy evaluation mostly qualitative.
- Role map: x_time (or ||x_space||) = HEIGHT (inverted: origin=most general); entailment cone exterior-angle minus aperture = d analogue; [ROOT] = A analogue at origin. Note Ganea: no proper cone exists AT the origin, so ROOT entails all by convention.

## 9. Law, Liao, Snell & Zemel 2019, Lorentzian distance learning for hyperbolic representations, ICML (PMLR 97). proceedings.mlr.press/v97/law19a. READ: full text (main paper pp1-8; appendix not read).
- Hyperboloid H^{d,beta}: <a,a>_L = -beta, curvature -1/beta. Squared Lorentzian distance d^2 = -2beta - 2<a,b>_L (no triangle inequality). Map g_beta(f) = (sqrt(||f||^2+beta), f): Euclidean norm order preserved across models (Thm 3.1).
- CLOSED-FORM CENTROID (Thm 3.3): mu = sqrt(beta) * sum(nu_i x_i) / |‖sum nu_i x_i‖_L| — i.e. SUM THE TIMELIKE VECTORS, renormalise onto the hyperboloid. Thm 3.4: centroid's Euclidean norm shrinks as beta shrinks → parents (centroids of descendants) sit nearer origin.
- Results: WordNet nouns MAP 94.0 (vs 92.8 NK2018); but norm–depth rho drops to 40 with local loss alone; rises to 71.1 only with an explicit rank regulariser (lambda). Subtree classification F1 big gains (worker.n.01 94.5–96.3 vs Ganea 66.8). CIFAR-100 superclass centroids → agglomerative taxonomy more natural than Euclidean.
- ROLE MAP / LEVERAGE: the parent of a set = normalised Lorentz SUM of members. This is the same algebra as the owner's already-checked m^2 = 2E1E2(1-cos theta): members spread in opposite directions sum to a more interior (more general, nearer origin) point. Gives a testable generality rule.
- Limit (authors): local pairwise constraints do not fix global depth; global rank info needed for norm=depth.

## 10. Derrac & Schockaert 2015, Inducing semantic relations from conceptual spaces: a data-driven approach to plausible reasoning, Artificial Intelligence 228:66–94. Open copy orca.cardiff.ac.uk/id/eprint/90101. READ: part — tool-extracted summary of the full 59-page PDF (not page-by-page reading).
- Entities (place types, movies, wines) → PPMI bag-of-words from text → MDS on normalised angular distances (20–200 dims) → Euclidean conceptual space.
- Quality dimensions: per term, linear SVM separating entities the term applies to; normal vector = direction; rank terms by Cohen's kappa; pick 2n directions greedily least-cosine-similar; cluster terms around each.
- Betweenness (convexity proxy): Col(a,b,c) = distance of b to line ac; Btw_A, Btw_B. Betweenness classifiers beat 1-NN on place types (e.g. CYC taxonomy accuracy 0.671 vs 0.591; humans 0.675–0.704).
- Limits: region boundaries need prohibitive data; some salient properties missing (wine tannin, acidity); labels for directions can be poor; quadratic cost; small entity sets under-constrain MDS.
- Role map: Gärdenfors quality dimensions as SVM normals = candidate pole AXES (phi); convexity/betweenness = test that A-compatible items form a convex region (as the cone interior must, being convex).

## 11. Mohammad 2018, Obtaining reliable human ratings of valence, arousal, and dominance for 20,000 English words, ACL. aclanthology.org/P18-1017. READ: full text.
- Best–Worst Scaling on 4-tuples (2N tuples, each item in 8 tuples, 6 judges per tuple); score = %best − %worst.
- Split-half reliability V .95, A .90, D .90 (Warriner rating-scale A only .69). Inter-dimension correlations: V–A −0.27, A–D 0.30, V–D 0.49 — arousal (= "activation", active–passive) is close to independent of valence.
- Role map for the activation gap: intensity-of-engagement is separable from polarity and reliably measurable by forced relative comparisons rather than absolute ratings. Domain-general only where a comparative judge exists (human or model).
- Limits: lexicon-level, English, demographic differences in shared understanding.

## Not found / not read
- Sun et al. 2015 Space-time local embeddings (NeurIPS) — cited by NK2018; not read.
- Clough & Evans 2016 "What is the dimension of citation space?" (Physica A) — not read.
- Law & Lucas 2023 Spacetime representation learning (ICLR) — not read.
- Bechberger & Kühnberger conceptual spaces formalization (arXiv 2111.08409) — located, not read.
- Gärdenfors 2000/2014 books — not read (not open).
- A domain-general salience-vs-stance method for non-text records — no peer-reviewed full text found in this pass; search results were stance-detection NLP only (abstract-level).

---------------------------------------------------------------
# AGENT SYNTHESIS (agent-written; not from any paper)

## Algebraic bridge (my derivation, check before use)
Put A at event (t=0, origin) in Minkowski 1+2 with c=1 and let t = -(1-h) (material end is past). For a cell at height h and radius r, the interval to A is s^2 = r^2 - (1-h)^2 = d(d + 2(1-h)). So
   d = sqrt((1-h)^2 + s^2) - (1-h),   d>0 iff spacelike to A, d=0 on the light cone, inside = timelike.
=> Any placement method that yields (time coordinate relative to A, interval to A) yields (h, d) with NO free parameter except the unit of time. phi = angle of the spatial projection.
Hyperboloid embeddings (NK2018, Law, MERU) live entirely INSIDE the light cone (timelike), i.e. they place factspace, not expressionspace. Exterior (spacelike) items need either free Minkowski coordinates (Clough–Evans, Law's g_beta before normalisation) or the one-sheet hyperboloid <x,x>_L=+1 (de Sitter) — the latter is my inference, not from a paper read here.

## Procedure P1 — Causal-order placement (Lorentzian MDS, A pinned)
Inputs: records with a direction (j reuses/cites/derives from/follows i), giving a DAG over items; A included as a node (the records that state A).
Fit: Clough–Evans Lorentzian MDS: timelike sep^2 = -(longest path)^2, spacelike via naive spatial distance; B = -1/2 J S J; take ONE negative and TWO positive eigenvalues.
Fixed in advance: dimension 1+2; c = 1 (45°); A at apex; time unit set by the longest path from A to the farthest item (h=0); pole orientation fixed by declared anchor sets chosen before outcomes (only rotation/reflection free).
Read-out: h = 1 + t_i/T (t_i <= 0); phi = atan2 of spatial coords; d from the identity above.
Falsifiers: (a) spectrum: real records must show 1 clear negative + 2 clear positive eigenvalues above a random-DAG null with the same degree sequence (Clough–Evans: random DAGs show no gap). (b) held-out: future edges i->j predicted iff timelike at c=1; AUC vs random-DAG and vs persistence baseline. (c) items with small d at period k get their first direct link to A at k+1 more often than persistence predicts.

## Procedure P2 — Membership-fraction coordinates in a frozen encoder (Park et al. + Derrac–Schockaert)
Inputs: any frozen encoder of records (text LM; for gene expression a pretrained expression model — assumption); exemplar record sets: S_A (records that state A), and four pole exemplar sets.
Fit: whiten (Park: g = Cov^-1/2 (x - mean)); LDA/mean vector ell_A; pole contrast vectors ell_out - ell_in, ell_glob - ell_loc (or SVM normals per Derrac–Schockaert).
Read-out: h = <g(x), ell_A>/||ell_A||^2 (Park Thm 4: 1 for members, 0 for non-members); p1, p2 = normalised projections on the two pole axes (1 = full pole membership); r = sqrt(p1^2+p2^2); phi = atan2(p_out-in, p_glob-loc) with 0° at global; d = r - (1-h).
Fixed in advance: encoder, exemplar sets, cone (slope -1, intercept 1).
Falsifiers: (a) Park orthogonality: pole axes ⟂ ell_A (cos ~0) vs random-parent control; if not, the cone has no axis in this space. (b) THE 45° TEST: with an independent compatibility label on held-out records, the fitted logistic boundary in (h, r) must have slope -1 and intercept 1 (CI covering both); any other slope refutes the 45° at fixed scale.

## Procedure P3 — Generality-by-sum placement (Lorentz hyperboloid, NK2018 + Law centroid)
Inputs: symmetric similarity among items only (co-occurrence, co-expression, shared-reference counts).
Fit: NK2018 ranking loss in Lorentz model (learned curvature as MERU); A not fitted: pinned at origin.
Read-out: h = 1 - ||Poincaré image|| (= 1 - tanh(d_H(A,x)/2)); phi from spatial angle after anchor orientation. Only interior placement (d = 0 for all by construction) — so P3 tests height/generality, not compatibility.
Prediction: for held-out sets of items, the Law centroid of a set spread across opposite phi (pole pairs) is nearer A than a same-size set concentrated at one phi (identity), AND such spread sets are empirically more general in an independent hierarchy/usage record (empirical, could fail). Also: norm–depth rho must exceed degree/eigen centrality (Enron result 0.59 vs 0.46/0.56) or "height" is just centrality.
