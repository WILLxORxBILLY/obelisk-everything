# Idea: what Hoffman, Deacon and Levin would say about the cone model

Agent-written, 2026-11-07, in answer to Billy's question: "What would Donald Hoffman say about this? Terrance deacon? Michael levin?" Advisory only; nothing here is a ruling. The three readings are reconstructed from each author's published positions, named below, and should be checked against the texts before any of it enters FORMAL-MODEL.md.

## Shared objection

The model has an axiom (the apex A) and facts (the space) but no agent. All three would put the agent at the apex and make the dynamics restorative.

## Hoffman (interface theory of perception; conscious agents)

Sources: Hoffman, *The Case Against Reality* (2019); Hoffman and Prakash, "Objects of consciousness", Frontiers in Psychology 2014; Hoffman, Prakash and Prentner, "Fusions of Consciousness", Entropy 2023; the fitness-beats-truth theorem (Prakash, Stephens, Hoffman, Singh, Fields 2020).

- The cube is an interface, not the territory. Fitness-beats-truth: perceived axes are shaped by payoff, so "necessary" and "constitutive" are icons.
- The cone is a rendering of a deeper dynamics among agents; the exponential count law N(d) = 2π(cosh κd − 1) is growth of interface detail, not of reality.
- Would like the wave facet (§6C): his program composes conscious agents into Markov kernels and seeks quantum structure from them; the facet runs the mirror move (unitary per axis, Born masses, classical chain after re-measurement).
- Ask: derive the cone from agent dynamics instead of stipulating it (S5 to S7).

## Deacon (Incomplete Nature, 2012; teleodynamics)

- The apex is an absential: a constraint that acts by what it excludes. Read the cone surface as the boundary of what the axiom rules out; the complement is the object of interest.
- Constraint reduces degrees of freedom, so the exponential count is the space the axiom has not yet closed, not expansion.
- Dynamics ladder: homeodynamic (dissipation) → morphodynamic (self-organisation) → teleodynamic (reciprocal constraint preservation). The octant operator and the wave facet are both at the first rung.
- Would read the pipeline result (nothing beats stay-put, RESULTS-20261107.md) as positive: a teleodynamic system preserves its own constraints, so stay-put is the signature of a live axiom.
- Likely against the Platonic Representation Hypothesis reading (§6A): form emerges from constraint, it is not pre-given.

## Levin (cognitive light cone; basal cognition; bioelectric networks)

Sources: Levin, "The Computational Boundary of a 'Self'", Frontiers in Psychology 2019 (cognitive light cone); Levin, "Technological Approach to Mind Everywhere", Frontiers in Systems Neuroscience 2022; Levin, "Ingressing Minds" (2025, Platonic space of patterns).

- Closest fit. The cognitive light cone is a cone with the agent at the apex whose extent is the size of the goals the agent can pursue. The axiom is a setpoint; the cone is the region of states the system can hold to it; slope κ is competency. Connects to IDEA-light-cone-reading.md.
- The z axis (one ↔ many) is his scale axis, cells to tissues to organisms, with light cones nested. Ties to the playground's z_G / z_S split.
- "Quantum agentic cellular neural network" is his bioelectric network: cells holding a pattern memory collectively, communicating through gap junctions.
- Missing from the model: error correction. A setpoint is real only if the system restores facts that leave the cone (anatomical homeostasis).
- Endorses the Platonic reading: biology ingresses patterns from a Platonic space.

## Testable consequence (candidate E8 for FORMAL-MODEL.md §7)

All three predict restoration. Hypothesis: facts outside the cone move toward it faster than facts inside drift out.

Test on the BLM density series (`notes/cone-model/examples/blm-density.json`): for each transition, classify the fact's mean at time t as inside or outside the cone (verdict function in `py/cone_model.py`), compute the signed change in hyperbolic distance to the axis minus the cone radius at that depth, and compare the two groups. Split and holdout are already frozen under the ml-pipeline process; this is a descriptive comparison on the training rows, not a fitted model, so no gate is needed. Record the result either way.

## Recommendation

For the new session: run the E8 comparison first (cheap, no fitting). Then decide whether the apex is reinterpreted as a setpoint (Levin) or a constraint (Deacon); these agree on dynamics and differ on what the interior means. Hoffman's demand (derive the cone from agents) is a research programme, not a next step.

## Update, 2026-11-08 23:45

The Three-axis session's pass 4 and `../cone-model/PROOF-HORIZONTAL-PLANE.md` make A "the system existing as a balanced loop", using Friston's Markov-blanket partition and Powers's reference signal (neither sensed nor enacted). That is Levin's setpoint reading of the apex above, now in the model by theorem rather than analogy, and Deacon's constraint reading sits with it (the loop is what the boundary constrains). The restoration test (E8) is unchanged in substance: facts off the loop's balance return toward it.
