# Obelisk: integrating the supplied research methods

These methods materially sharpen the proposed [research engine](obelisk-research-engine.md). This is an integrated assessment, not installation, theory adoption, an empirical result or a recommendation to run every package. Official documentation/backgrounds were opened during this work. Documentation capabilities are not locally reproduced capabilities; HEAD references remain mutable.

## The architecture they imply

There are four connected scientific workstreams, not one all-purpose pipeline:

1. **Mathematical representation and consequence:** the Lorentz/Klein/de Sitter correspondence, axiomatic characterization where relevant, symbolic equivalence search and formal statements/proofs.
2. **Generative mechanism research:** explicit candidate realizations; model-class-appropriate identifiability analysis; parameter inference; discriminating experiments; sparse/symbolic discovery of alternative laws.
3. **Measurement and attribution:** independently qualified readers/observations, proposed activation estimators and coalition attribution, with the quantity's meaning held fixed.
4. **Research execution and inspection:** pinned specifications, checked derivations, reproducible runs, counterexamples, visualization and audit trails.

Shared project and goal-directedness remain fundamental across systems; no geometry package or control model supplies their interpretation automatically. Methods 2–3 concern a bounded uncertainty in a readout, not the whole programme. Methods 5–8 can investigate mechanisms only once a candidate realization and observation bridge exist. Method 9 supports both mathematical work and the integrity of other workstreams. Method 10 can expose measurement weaknesses before fitting dynamics.

## 1. Lorentz / hyperbolic base: a genuine mathematical foothold

In the inspected code, write an apex-relative vector as u=(x,s), with s=1−h and two-dimensional x. The reference cone has ||x||≤s. Current cells satisfy ||x||≥s and h<1. The actual pairing is

    E(u,p) = x·a + s b,       p=(a,b).

This is Euclidean, not the Lorentz pairing β(u,p)=x·a−s b. However, with J(x,s)=(x,−s), **E(u,p)=β(Ju,p)=β(u,Jp)**. Replacing E by β without the reflection would change the cuts.

For strict interior directions, s>0 and ||x||<s, set z=x/s. Then z is in the Klein unit disk and

    E(u,p) = s (a·z+b).

Consequently opposition E<0 becomes a hyperbolic halfspace a·z+b<0, bounded by a chord for a strict exterior p. For ||a||>b, β(p,p)>0, so p/√β(p,p) is on the spacelike unit hyperboloid (de Sitter); keep orientation/reflection explicit when identifying its corresponding cut. This is an incidence/duality correspondence directly motivated by existing formulas, not merely the visual resemblance of a cone.

**Research output:** a domain-qualified representation theorem, including null boundary cases, orientation, inverse/scale data and a table of preserved and lost quantities. Projection drops radial scale; retain it separately if needed. Existing Euclidean volume, the bounded height slab and semantic axes are not automatically invariant under Lorentz transformations. A natural hyperbolic metric in the geometric construction is not thereby an adopted empirical distance or generative law for Obelisk.

**Tools:** [Geomstats](https://raw.githubusercontent.com/geomstats/geomstats/main/README.rst) implements manifold geometry/metrics and manifold statistics. [Geoopt](https://raw.githubusercontent.com/geoopt/geoopt/master/README.rst) supplies manifold-aware PyTorch optimization; `geoopt.Lorentz` is the hyperbolic **hyperboloid model**, not a de Sitter optimizer. Use these when a defined metric/objective warrants numerical work, not as the argument establishing the correspondence. Opened mathematical backgrounds: [Klein](https://en.wikipedia.org/wiki/Beltrami%E2%80%93Klein_model), [de Sitter](https://en.wikipedia.org/wiki/De_Sitter_space). Local source: [geometry.py](../runs/20261104-program-inspection/public-snapshot/package/src/obelisk/geometry.py), with its explicit old/current occupant-domain distinction.

## 2–3. Axioms and robust readouts: linked but different problems

**Method 2 — choose the drawing by its axioms.** The real mathematical target is a characterization theorem, or a nonuniqueness/impossibility result, for an operator D mapping configurations to regions. First state independently justified operator axioms, such as containment, monotonicity, continuity and reference-equivariance; establish their consistency before demanding uniqueness.

[Hadwiger's theorem](https://en.wikipedia.org/wiki/Hadwiger%27s_theorem) classifies continuous rigid-motion-invariant **scalar valuations on compact convex sets** as combinations of intrinsic volumes. With degree-three homogeneity in three dimensions it singles out volume up to scale. It does not select the set-valued operator D that produced the set. Full Euclidean rigid-motion invariance also needs justification in an A/axis-relative theory; a hyperbolic reformulation does not automatically inherit the Euclidean theorem.

**Output:** a justified operator characterization, two distinct operators satisfying the proposed axioms, or proof that some desired axioms are incompatible. Do not choose axioms solely to force a preferred construction.

**Method 3 — report change only where all drawings agree.** For a declared nonempty admissible class 𝒟, use the same D at both endpoints and define Δ_D=g_D(t₀)−g_D(t₁). Report a positive sign only when every Δ_D is positive, a negative sign only when every value is negative, and zero only when every value is zero; otherwise the sign is unidentified. Missing/inadmissible records remain distinct from all three.

A few lines implement consensus over a finite family. A universal certificate needs an exhaustive family or mathematical bounds; agreement among three implementations is not universal agreement. A certified strictly positive lower bound suffices for universal positivity, but is not necessary (all values might be positive with infimum zero). Bounding endpoints independently can lose information because the same D couples them.

**Output:** a sign certificate for the stated class or opposite-sign witnesses, without claiming magnitude identification. This is a useful partial-identification strategy that can avoid premature selection of a drawing; it does not explain why the system changes.

## 4. Shapley activation: specify the game, then test the estimator

[Shapley attribution](https://en.wikipedia.org/wiki/Shapley_value) is an exact coalition-marginal construction. Small cases need no library. The scientific specification is the player units, coalition intervention/background, characteristic function v(S), reference/window and empirical interpretation.

Three different projects must not be conflated:

- Attribution of work/progress to components.
- Attribution of an independently justified activation quantity.
- A proposed estimator of activation from other observations.

The first is not automatically the third. A Shapley value of performance is performance attribution; an intensely opposed or powerless but highly engaged actor may receive a negative or zero value. Cancellation is not apathy. Taking absolute values or normalizing does not establish the required meaning. If v(S) already measures coalition activation, Shapley can decompose it, but has not independently acquired that measurement.

W-082 fixes activation as A's existential/nontrivial consequential salience in within-system engagement, including highly activated opposition. W-077 leaves justified measurement a priority while L2 remains externally supplied. A Shapley-based estimator is a legitimate candidate if its coalition game has an argued correspondence and independent validation; it is neither adopted nor ruled out here. Coalition interventions must also preserve or explicitly account for A and operativity rather than silently changing the system/reference. Do not assume cells are the player units.

**Output:** the declared game, exact small-case attributions, sensitivity to baselines/unit boundaries, and predictions distinguishing activated opposition, apathy and low-impact engagement. The [mathematical assessment](../runs/20261104-method-integration/math-methods.md) includes an explicit cancellation case and source trail.

## 5–8. The inference/discovery machinery

These methods make the generative-research branch concrete, but their order is conditional and iterative—not a requirement to connect every library.

| Method | Actual research operation and proposed tool | Decisive artifact / prerequisite |
|---|---|---|
| **6. Structural identifiability** | Write the chosen mechanism, inputs and observations in a suitable symbolic class. ModelingToolkit constructs/composes supplied systems; StructuralIdentifiability tests parameter or combination identifiability. | An ideal-data identification/observability result, identifiable combinations or an exact ambiguity, indexed to model and observation assumptions. Check applicability to the relevant rational-ODE or supported discrete-time algorithm, and exciting known inputs. |
| **5. Simulation-based inference** | Run an executable candidate simulator and use `sbi` to estimate a posterior when likelihood evaluation is difficult. | Approximate posterior over parameters/identifiable combinations, known-parameter recovery/calibration and posterior-predictive/held-out checks. Requires a prior, observation/noise model and matching simulated acquisition protocol—not just endpoint arithmetic. |
| **7. Optimal experimental design** | Specify feasible perturbations, controls, sensors or sampling times, costs and target unknowns; use Pyro OED to rank expected information gain. | A justified design, utility-estimator diagnostics, predictions and independently acquired observations. To distinguish mechanisms, target model identity or an explicit separation objective—not merely precision of parameters inside one mechanism. |
| **8. Gradient test and law discovery** | Use PySINDy/DataDrivenDiffEq for sparse candidate dynamics; SymbolicRegression for expression search under declared operators, units and loss/complexity choices. | Explicit candidate laws, failure witnesses and tests on independent trajectories, initial conditions and interventions. Requires time-resolved informative data plus justified derivatives or an appropriate integral/weak method, not two endpoint readings. |

An inference posterior cannot eliminate structural observational equivalence by computational force; a prior can hide the ambiguity. Structural identification does not guarantee useful precision with noisy sparse data. A fitted symbolic expression is not a mechanism just because it is short. Hidden variables may invalidate a Markovian law in the measured coordinates; this is a question about the candidate model, not a discovery that configuration is incomplete.

For Method 8, **if** the proposed gradient test is that the process is descent of a potential, specify the state space, metric, potential class and noise model first. Decrease of a scalar readout alone does not establish a gradient law. Under a smooth deterministic hypothesis F=−grad_g U, the metric-dual one-form g(F,·)=−dU must be closed; a failure is a conditional obstruction, while global sufficiency requires further domain/topological assumptions. Do not silently replace an indefinite Lorentzian metric with a Riemannian descent metric. Nonsmooth drawings require a different formulation.

A useful research chain is **candidate mechanism + observation bridge → appropriate identification analysis → inference/calibration → discriminating design → new observations → revision**. Law discovery can generate alternatives upstream or challenge a proposed mechanism downstream. For model classes outside the symbolic identification tool's scope, choose a different analysis rather than forcing an ODE encoding.

Opened official sources and API evidence are recorded in the [inference methods assessment](../runs/20261104-method-integration/inference-methods.md), including [`sbi`](https://raw.githubusercontent.com/sbi-dev/sbi/HEAD/README.md), [StructuralIdentifiability](https://raw.githubusercontent.com/SciML/StructuralIdentifiability.jl/HEAD/README.md), [ModelingToolkit](https://raw.githubusercontent.com/SciML/ModelingToolkit.jl/HEAD/README.md), [Pyro](https://raw.githubusercontent.com/pyro-ppl/pyro/HEAD/README.md), [OED](https://docs.pyro.ai/en/stable/contrib.oed.html), [PySINDy](https://raw.githubusercontent.com/dynamicslab/pysindy/HEAD/README.rst), [DataDrivenDiffEq](https://raw.githubusercontent.com/SciML/DataDrivenDiffEq.jl/HEAD/README.md), and [SymbolicRegression](https://raw.githubusercontent.com/astroautomata/SymbolicRegression.jl/HEAD/README.md). Pyro's OED documentation expressly conditions its information-theoretic optimality on the predictive model being correct.

## 9. Lean statement pinning: a concrete acceptance boundary

Use a blueprint for the mathematical argument and dependencies; keep a separate, pinned specification of statements and definitions; permit candidate proofs without granting authority to alter that specification. Check the elaborated statement/context, proof/axiom dependencies and kernel acceptance in the selected environment, plus independent review that the formal statement actually expresses the intended claim.

- **leanblueprint:** exposition and declaration links. Its `checkdecls` checks that referenced names exist, not that prose and formal meaning agree.
- **Mathlib:** mathematical definitions, results and tactics at a compatible pinned revision.
- **leanchecker:** compiled-declaration replay with Lean's own kernel. The separate **lean4checker** README now says it was merged into Lean starting at **v4.28.0**; prefer the matching built-in tool for supported toolchains. It is not an independently implemented kernel.
- **LeanCopilot / LeanDojo:** candidate tactic/proof generation, retrieval, tracing and potentially learning. They operate inside the acceptance boundary, not as judges of semantic correctness. The original LeanDojo README directs new projects to **LeanDojo-v2**.
- **Formal-Verification-RSI:** a candidate anti-tampering harness/design reference, including attacks that keep statement text unchanged while changing its elaborated meaning. Its trust and benchmark claims are repository-author reports, not independently validated here.
- **formal-conjectures:** a useful pattern for source-linked, versioned statements whose proof status is separate. Its own README explicitly warns about misformalizations and calls for careful review.

**Output:** for each load-bearing claim, a reviewed prose/formal pairing, pinned semantic dependencies, proof or explicit conjecture status, checker/axiom evidence, and interpretation limits. Successful compilation, statement-byte identity and correct scientific formalization are different checks. Exact opened sources and documentation changes are in the [formal-method assessment](../runs/20261104-method-integration/formal-method.md).

## 10. Qualify the real-text reader

[Dawid–Skene (1979)](https://crowdsourcing-class.org/readings/downloads/ml/EM.pdf) provides categorical latent-class/observer-confusion estimation using EM. It can help estimate observer error under its assumptions; it cannot manufacture semantic truth or an interval coordinate scale from agreement.

The original model conditions observer independence on a latent true category; the paper warns about common intervening variables, relabeling ambiguity and local maxima. Correlated LLM families are therefore a substantive modeling issue, not extra independent votes. Ordinal or continuous placements need additional modeling; unrestricted categorical confusion matrices do not identify equal intervals, and azimuth has circular structure.

**Study:** freeze facets, unit boundaries, rubric, reader versions, sampling and abstention rules; obtain overlapping blinded annotations and independent withheld anchors/semantic contrasts. Inspect multiple starts, confusion matrices, missingness, family-removal/dependence effects and anchor recovery; compare majority/single-reader baselines. For coordinates, separately check scale meaning and uncertainty coverage. Fit-consensus labels must not also be the supposed independent validation truth.

**Output:** a bounded permissible-use statement with measured error/coverage and known failure modes—or a failed qualification. The [reader assessment](../runs/20261104-method-integration/reader-method.md) gives the original-paper locators and concrete outputs. No new reader experiment was run.

## Earlier-pass tools: supporting roles, not interchangeable evidence

- **egg / egglog:** equality-saturation and relational symbolic search for candidate identities, equivalent encodings and compact expressions. Rewrite rules need their own semantic justification; extraction is not empirical law discovery.
- **Awesome hyperbolic collection:** literature discovery index; open the underlying papers before relying on claims.
- **Manim / Observable Plot:** make constructions, counterexamples, sweeps and uncertainty inspectable. Rendering is neither a proof nor an inference procedure.
- **hyperbolic-world-model:** the README describes a controlled geometry-comparison research harness around a frozen video model. It is an experimental-design reference, not evidence that Obelisk should learn hyperbolic latent representations.
- **Deterministic-Agent-Harness:** explicit workflow states, bounded actions, dry runs and replay/audit patterns. A deterministic surrounding state machine does not make model inference scientifically correct or establish causal validity.

All seven supplied links were inspected at README level; the exact URLs, quotes and unverified author-reported statuses are in the [supporting-tools assessment](../runs/20261104-method-integration/supporting-tools.md). No test counts are used here as scientific evidence.

## What changes in the programme

I would retain Method 1 as a concrete foundational representation investigation, make Method 9 the specification/proof discipline, and connect Methods 5–8 to an actual candidate account of project-directed organization. Methods 4 and 10 form explicit measurement/attribution investigations rather than being folded into a dynamics fit. Methods 2–3 remain a bounded reading-calculus branch, with robustness potentially avoiding forced uniqueness.

This is not an instruction to install eleven stacks. Pick a scientific question, the model class and evidence required; use the relevant machinery. A Python/Julia boundary needs checked matching models/units/observation semantics, not merely compatible file formats. Reproduce chosen baselines at pinned revisions before relying on them. The next scientific work product should be a representation result, a model/identification result, a validated measurement result or a discriminating experiment—not another inventory of libraries.
