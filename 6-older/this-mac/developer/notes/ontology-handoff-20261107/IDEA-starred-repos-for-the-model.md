# Billy's starred GitHub repositories: the ones to consider applying to the model

Agent-written 2026-11-08, on Billy's question "can you look through all of the gh repos i have starred and find the top 2 or 3 that should absolutely be considered for application?" Advisory only. Source: the public star list of github.com/WILLxORxBILLY (138 repositories, read 2026-11-08 through the GitHub API, no login); READMEs read for the fourteen that could bear on the model. Most of the 138 are agent tooling, job-hunt tools, ML frameworks and curated lists, and do not bear on it.

## 1. ATaylorAerospace/hyperbolic-world-model (first)

What it is: a research harness that retrains the action-conditioned predictor head of a frozen video world model (V-JEPA 2-AC; DINO-WM as a second subject) in Euclidean, Poincaré and Lorentz latent spaces, and measures whether negative curvature buys better rollouts, hierarchy recovery and dimension efficiency. Two rules it enforces: every distance is computed in the native geometry of the model that produced it, and curvature is always swept ({−0.1, −0.25, −0.5, −1, −2, −4}), never fixed. Cross-geometry comparisons use dimensionless quantities (geodesic error normalised by distance travelled, mAP, scale-fitted distortion, relative delta-hyperbolicity). Python 3.11+, PyTorch, geoopt. 493 tests. License PolyForm Noncommercial 1.0.0. Pushed 2026-10-31.

Why it is first: it asks the model's own question as an experiment. Its motivation is branching futures growing exponentially with horizon, which is the cone's count law, and its Lorentz latent is the hyperboloid of THE-SPACE §3. The survey's S3 found the model's numbers (45°, H, curvature −1) are unit choices the ordinal axes do not fix; this harness is the standard way to make such a choice empirical: a Euclidean control, swept curvature, native-geometry metrics. The same design would test whether version 8's geometry earns its keep on the BLM weekly channels against a flat control. Its "hierarchy recovery" metric is a ready test of the presupposition axis (y as how much rests on a fact is a tree depth). What to take: the methodology, the metric definitions and the geoopt Lorentz primitives; not the video encoder, which is heavy and beside the point. Cost: PyTorch and geoopt are not installed here, and the license is noncommercial.

## 2. arjmandi/assay (second)

What it is: a reasoning harness in which the agent must predict what each action will do before it acts, code grades the prediction against the world's response (held or missed), a fact enters the agent's world model only through a prediction that held, and the run ends when the world says so. The agent builds a small formal language of addressable states. Worlds attach through a one-file Python adapter and a JSON registry of actions. Claude Code plugin available. Pushed 2026-10-28.

Why it is second: it is the discipline Billy asked for on 2026-11-08 ("stop coming back to me with incomplete models") made mechanical, and it matches the model's own standing relation: a fact counts only by how a prediction fares against the world. Two applications. (a) Wrap the law of motion as an ASSAY world: the adapter advances one week of the BLM weekly channels, the registry's actions are the law's predictions, and every weekly prediction is graded held or missed with the run ending at the holdout's last week; this gives the pipeline's test an independent ledger. (b) The agentic cells of PROOF-DYNAMICS P7 are "clusters returning to a reference when disturbed"; ASSAY's held-or-missed ledger is a candidate measure of a cell's activation that is computed rather than supplied, which Obelisk and the model both leave open. Cost: small; standard library plus the plugin.

## 3. astroautomata/SymbolicRegression.jl (third), with PySR as its Python front end

What it is: distributed symbolic regression; searches for closed-form expressions that fit data (arXiv 2305.01582). Pushed 2026-11-02.

Why it is third: the pass 5 law has every parameter declared and none fitted (PROOF-DYNAMICS §10). Once the weekly pipeline's fitting runs, symbolic regression over the 470 weeks would propose closed forms for the loop drive and recovery terms that can be read against the declared law, which is the kind of answer "figure out what the rules of motion are" wants: an equation, not a weight matrix. It must run inside the ml-pipeline gates like any fit. Cost: a Julia runtime, which this Mac does not have; installing it is a system change that needs Billy's word.

## Runners-up

- semantica-agi/semantica (MIT, Python 3.11+): a knowledge graph with provenance and causal reasoning. A fit for the chronology Billy ordered built "hypervigilant[ly]": every event as a node with its source, so the event list fed to the law carries its evidence. Not for the model's mathematics.
- SciML/ModelingToolkit.jl: acausal modelling with delay and stochastic differential equations; the countermovement lag of 7 to 8 weeks is a delay term. Same Julia cost as item 3.
- keon/jepa: minimal single-file JEPA implementations; useful only as a reading companion to item 1.
- GoogleTrends/data: an index of datasets behind Google's own Trends graphics, not keyword time series; it does not supply the "blue lives matter" series the other session needed (the same limit that session found with the BigQuery Trends dataset).

## Not applicable

NVIDIA/auto-ontology (enterprise metadata and text-to-SQL), AmpliGraph (knowledge-graph embeddings, Euclidean), kanren, Metatheory.jl, tensorgrad, SCSS (CLIP negatives), cordis, and the rest of the list.
