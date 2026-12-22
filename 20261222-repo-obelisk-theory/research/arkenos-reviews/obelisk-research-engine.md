# Obelisk: a proposed scientific research engine

Status: recommendation, not adopted theory or implemented infrastructure. This replaces the generic workspace advice in the preceding conversation. The source reconstruction is background, not a scientific result merely because its links check.

## 1. The scientific architecture

My recommendation is a computer-assisted foundational research program: develop the ontology and mathematical theory, construct candidate realizations, derive consequences, search for obstructions and discriminating cases, and acquire evidence at the interface to real systems. The center is a connected research problem, not a collection of documents or a single benchmark.

There should be three tightly connected representations of each live piece of work:

1. A mathematical manuscript: meanings, objects, assumptions, derivations, conjectures, examples and unresolved difficulties. Conceptual/ontological arguments remain visible; they are not quietly replaced by whatever is easy to encode.
2. A machine-checkable mathematical development where appropriate: precise definitions, theorem statements, proof obligations, assumption reports and explicit model instances. Not every developing thought must enter Lean first.
3. An executable research implementation: examples and counterexamples, parameterized model classes, perturbations/interventions, search procedures and analysis. Its data and results must remain traceable to the exact model and observation semantics.

These must constrain one another. A simulator instantiates a mathematical proposal; it does not silently supply the meaning of a primitive. A theorem states its assumptions rather than laundering a toy-world mechanism into universal theory. A manuscript cannot retain a claim unchanged after a valid counterexample.

## 2. Shared research objects, not just a standard folder tree

The common substrate should distinguish:

- The reference-indexed theory: A, its local objects and relations, admissibility, observation definitions and semantic commitments, including fundamental shared-project/goal-directed structure. Historical editions remain addressable.
- A candidate realization M: what constitutes a system in that model, its own internal state and time, component identities and interactions, goals/projects, resources and transition mechanism. These are model-specific; no universal finite-dimensional state vector or differential equation is imposed.
- Its interpretation/observation bridge: how M realizes the theoretical roles, what is observed, what is lost, how configuration is represented relative to A, and how supplied activation and endpoint readings are obtained. No actor-unit or cell–agent identification is adopted by convenience. Configuration is not proposed as a near-complete dynamical state.
- A mathematical claim or empirical hypothesis, with its dependencies: the exact class of realizations, assumptions, scope and intended consequence.
- A study: a derivation, proof, exact search, numerical investigation or empirical protocol with a specified question and reproducible outputs.

Definitions, theorem results, model-relative findings and empirical claims have different warrants. W-082's activation meaning is fixed for this work; a simulator's control intensity or energy budget is not automatically L2. W-077's measurement priority still requires a justified acquisition procedure while keeping L2 externally supplied to the reading interface. A's constitutive role is not interchangeable with an agent target or an aggregate objective.

## 3. What the epistemic engine actually does

For a mathematical conjecture, its implementation is a conjecture–counterexample–proof loop:

- Write a precise candidate statement and identify which assumptions do the work.
- Construct the smallest informative instances; use enumeration, exact arithmetic or property-based generation to find violations. Where justified, use constraint solving or numerical optimization to search a larger class.
- Reduce a failure to a small witness, then verify that witness independently of the search procedure. Numerical instability is not a counterexample. A finite search with no failure is not a proof.
- Revise the conjecture, its domain or its definitions for an argued reason; attempt a proof of what survives. Formalize stable, load-bearing results and check their axiom dependencies.
- Ask what the result changes: a necessary condition, impossibility result, compositional rule, new distinction or reduction to another solved problem. Do not stop at a gallery of examples.

For candidate mechanisms, the loop is model construction–consequence derivation–discrimination:

- Maintain genuinely competing mechanisms that could explain the relevant behavior, rather than variations chosen only to make Obelisk look good.
- Derive interventions or regimes in which they disagree. Use simulation to discover or characterize those regimes, not merely to produce plausible trajectories.
- Separate parameter identification from testing consequences. If several mechanisms remain observationally equivalent under the available measurement, report that and design the additional observation/intervention required.
- Use controlled synthetic systems for known-mechanism checks, then independently acquired real-system observations for correspondence claims. A synthetic world built from the theory cannot establish that the world satisfies the theory.

Source history, literature and conceptual analysis remain part of the engine. Mathematical novelty must be checked against relevant existing results; ontology must not be declared established by a theorem about an encoding. Software testing checks software, not scientific truth.

## 4. A concrete research thread: composition of goal-directed systems

A candidate investigation, not an adopted formalism or claim of novelty:

**Under what structural and resource conditions do goal-directed components compose into a system that sustains a shared project through specified disturbances and component change?**

The work is to determine whether there is a nontrivial compositional account of a specified mode of project realization, not to discover that configuration omits state or establish that only successful assemblies have goal-directedness. Shared-project structure and goal-directedness are fundamental commitments here; failed maintenance, conflict and disintegration do not establish their absence. Component goals, shared project and A must remain distinct unless an explicit argument relates them. Goal-directedness may not be defined as arbitrary attraction to a fixed point just to obtain a familiar stability theorem.

A candidate theorem shape is:

> Given systems with goal-directed and shared-project structure, independently checkable composition/resource conditions suffice for a specified mode of joint project realization to remain feasible under declared disturbances.

The unknown is a non-circular composition condition and a justified representation of that project-realization mode, together with their domain of validity—not a preselected inequality. Compatibility conditions may refer to component action constraints, resources, interaction topology and project-realization maps, but may not invoke global success as a premise. Any target-set or viability reduction needs an explicit semantic argument, a case it fails to represent and a rejection criterion. A conditional control result is not by itself an account of fundamental goal-directedness.

Concrete work products would be:

1. A proposed mathematical representation of a specified project-realization mode, stating which foundational relations it preserves and which it omits. Equal success or maintainability need not entail equal project structure; successful maintenance is not the definition of goal-directedness.
2. A model class with explicit local goals, couplings, resource constraints and disturbance/component-replacement operations. The choice of discrete, continuous or hybrid dynamics follows the question; results remain indexed to that class.
3. Exact small countermodels to the naive claim that locally successful regulation automatically entails system-level shared-project maintenance. Search should vary conflict, coupling, resource limits and replacement, not simply fit a trajectory.
4. A positive theorem or an obstruction result: independently meaningful conditions that suffice, conditions that are necessary, or an impossibility/non-identifiability result explaining why the proposed abstraction is inadequate.
5. A reproducible map of the consequential regimes, distinguishing proved boundaries from computationally observed ones, and a candidate intervention that separates surviving explanations in a suitable real system.

This does not require completing all five before publishing anything. A sharp obstruction, meaningful characterization or independently supported mechanism can be a substantial result. The toy examples are test instruments, not the scientific accomplishment. Relevant control, viability and collective-dynamics results would need to be retrieved and read before making novelty or superiority claims; that literature review is not claimed here.

### A bounded first study, if this thread is selected

Start with finite, fully observed, discrete-time transition systems with nonempty feasible actions and specified disturbances. A centralized choice rule is a deliberately limited first class, not an assumption about all organization or decentralized coordination. Interpret only one aspect of project realization as preserving a declared condition G. Hold the theoretical meaning of A, the distinctions among component goals/shared project, and the externally supplied activation interface fixed; treat the preservation interpretation and composition rule as candidates.

Use the robust predecessor `Pre(K) = {x : there exists a feasible u such that every declared disturbance takes the next state into K}`. Iterating `K_next = G ∩ Pre(K)` downward from G computes the finite preservation kernel. Ask which independently specified couplings permit the joint-condition kernel to equal the intersection of individual-condition kernels, with all sets lifted into the same joint state space. This is a conventional mathematical instrument, not a new Obelisk law or a claim of novelty.

The initial contrasting fixtures are explicit. In a conflict model, state s satisfies G₁ and G₂; its two actions lead to absorbing p satisfying only G₁ or absorbing q satisfying only G₂. Each condition can be maintained separately from s but their conjunction cannot. In a comparison model, add a jointly feasible action that stays at s; the conjunction can then be maintained. Keep the conditions and semantics fixed between them. Compute both kernels and cross-check against exhaustive policy enumeration; a false equality must produce a retained exact witness. Alpha Trion's [mathematical brief](../runs/20261104-research-architecture/math-brief.md) gives the quantified formulation and scope.

The first deliverable is this exact obstruction and a tightly scoped lemma or semantic-reduction failure—not a year-long five-product programme. Before extending the checker into a theory of shared projects, select source-grounded cases that its proposed representation must distinguish. Reject it as adequate for that purpose if it collapses those distinct project relations into the same preservation judgment; do not repair the test by redefining the foundational commitments. The fixture tests the instrument. Scientific progress requires the subsequent characterization or obstruction to answer a substantive Obelisk question beyond this familiar baseline.

## 5. Actual tooling and what to build

Inspected baseline:

- A modular Lean theorem library and a `theory/proofs/reproduce.sh` entry point in the preserved public snapshot.
- A Python >=3.12 package, `obelisk` 0.1.0.dev0, with no base dependencies; optional synthetic-world dependencies NumPy and SciPy. It includes an explicit-input JSON window calculator, geometry, flow and synthetic-world modules.
- Existing tests and a viewer, with historical verification documentation. These are not newly reproduced results, and older proof domains must be checked against later theory revisions.

See the [tooling inspection](../runs/20261104-research-architecture/tooling-brief.md), the inspected [package specification](../runs/20261104-program-inspection/public-snapshot/package/pyproject.toml), and the [formal foundations reconstruction](obelisk-formal-foundations-deep.md). Their existence does not establish a current unified build. The inspected shell did not expose Lean/Lake or the Python test environment on PATH; bringing the selected projects into a pinned working environment is actual work still to do.

I would build on these rather than start with a database platform or agent swarm:

- Pin the selected Lean/Mathlib and Python environments to theory-compatible source revisions. Restore and reproduce the relevant baseline before extending it. Preserve old editions rather than automatically upgrading their meanings.
- Establish a small reference implementation and model/observation contracts. Do not assume direct code extraction or semantic equivalence between Lean and Python. Use independently checked examples, exact calculations and conformance/property tests at explicitly justified overlaps.
- Add targeted search tools: exact arithmetic and small-case enumeration first; property-based generation and shrinking; symbolic calculation, constraint solving or numerical solvers only for specific questions that need them. These additions are proposed, not installed.
- Separate exploratory notebooks from reusable computational modules. An interesting notebook result should become a reproducible study command with explicit model/input revisions, settings and seeds, retained outputs and analysis.
- Run the relevant proof/build, software and study-reproduction checks automatically. A changed definition marks dependent results as requiring review/rechecking; it does not mechanically decide whether they are scientifically false. Preserve the old result under its old assumptions.
- Generate manuscript figures and numerical tables from retained results, not manual transcription. Keep mathematical prose and proof-source links together so the publishable argument is the accumulated research, not a retrospective rewrite from scattered chats.

Logically the workspace becomes `theory/`, `formal/`, `models/`, `studies/`, `sources/`, and `papers/`, with `.arkenos/` operating it. The names are secondary. The actual dependency chain—meaning → assumptions → mathematical realization → consequences → evidence—is primary.

## 6. How I should direct the work

One lead owns a connected scientific argument through model construction, consequences, counterexamples and synthesis. Delegate independent constructions, proof obligations, implementations or genuinely competing mechanisms—not multiple essays on the same vocabulary. A critic must be able to run the case, inspect the assumptions and produce a concrete objection. Agent agreement is not independent evidence.

My immediate recommendation is to establish one narrow vertical slice of this apparatus around a substantive foundational problem, while retaining a second genuinely different approach where informative. Do not first build a universal research operating system, formally encode the entire archive or wait for an exhaustive ingestion. The slice must produce a mathematical or empirical result worth keeping; infrastructure earns its place by enabling that result.
