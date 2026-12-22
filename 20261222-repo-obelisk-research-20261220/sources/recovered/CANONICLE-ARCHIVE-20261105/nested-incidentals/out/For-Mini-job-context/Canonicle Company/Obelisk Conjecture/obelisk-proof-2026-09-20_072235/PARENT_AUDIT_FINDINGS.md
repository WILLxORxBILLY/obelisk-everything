# Parent audit findings and required integration corrections

This ledger preserves findings rather than silently editing raw workstream reports. Later integration and final verification must resolve every blocking item.

## F01 — original Lean activity interface is vacuous (BLOCKING; repair dispatched)

Source: workstreams/07-formal/src/ObeliskCore.lean lines 58–63. `active` depends only on belief, but strict residual removal is required for every worked region. Choosing the universally true region makes its residual empty, from which no proper residual subset exists. Therefore every belief is inactive in every inhabitant of that interface.

Parent independently wrote diagnostics/VacuityDiagnosis.lean and compiled it against the original certificate. Lean returned exit 0 and `Obelisk.original_interface_has_no_active_belief does not depend on any axioms`. Thus the original compiler success is real but does not establish a nontrivial active mechanism. Do NOT count its active-update claims as successful model certification. Preserve it as diagnosed history; valid unrelated order/rational results remain valid.

Repair owner: workstream 10-formal-repair. Required: state-dependent/admissible-state signed updates; explicit kernel-checked inhabiting growth, decay, inactivity examples; actual strict measure witness; no-zero finite-step invariant; full axioms printout. No custom target axioms/sorry/admit.

## F02 — lagged allocation B=0 comparison needs an equilibrium-anchored class (BLOCKING for stated iff)

Source: workstreams/05-allocation/REPORT.md, Theorem B and its B=0 discussion. The theorem initially defines q_star=(d/c-A0)/B with B>0 and A0<d/c, then claims a reversal iff B>0 in B>=0 using q'=-ch exp(-kappa t) for B=0. That B=0 formula requires A0=d/c, not the previously stated A0<d/c. With A0<d/c fixed and B=0, actual q' tends to d-cA0>0 and DOES reverse from the specified initial excess effort.

Correct theorem family: choose q_star>0 independently and impose the equilibrium anchor A0+B q_star=d/c for B>=0, with A0>=0. Start q(0)=q_star, E(0)=d/c+h. Then the second-order homogeneous equation and the iff B>0 statement are valid; B=0 entails A0=d/c. Alternatively retain only the sufficient B>0 theorem and remove the claimed necessity. The final report will state the anchored family explicitly and include a counterexample for dropping the anchor. Primary nonautonomous parent theorem is unaffected.

## F03 — finite sorting theorem's count includes already-adopted zero-cost cases (PRECISION)

Source: workstreams/04-receptivity/REPORT.md R1 and witness E. A cost-zero subject already exceeds its adoption threshold. "Exactly m new conversions" cannot include that subject as a new conversion, and total adoption targets below the initial adopted count are infeasible without reversals.

Correct statement: minimize cost of selecting m cases and ensuring their thresholds, or ensure at least m total adopters; for exactly m total adopters require m at least the baseline adopted count and include all baseline adopters. For genuinely new conversions restrict the candidate population to initially unadopted cases. The sorting/exchange proof itself remains correct. Final theorem uses selected/threshold-satisfied cases and declares the baseline convention.

## F04 — semantic content regions and external contact markers are different maps (INTEGRATION)

Kernel witness orbits are on the outer scaffold, disjoint from the ideal; semantic nonrejection representation belongs in the ideal carrier. Do not silently identify the two. Workstream 11-semantic-composition is proving a joint typed realization, including resolution/coarsening and compatibility. The two-map interpretation is editor-added and must be marked, not claimed as the author's uniquely selected representation.

## F05 — work remaining is not always an admissible finite vanishing gap score (PRECISION)

Kernel M1 proposes g:Q->(0,infinity) with ideal extension zero and lists required work remaining as a possible example. This is valid only with additional integrability and appropriate static-field/path assumptions. For rho(s)=1/s in a positive-area last shell, remaining work is infinite at EVERY q>0, not such a scalar score. Time-varying density can change assessed work without geometric motion. Geometry and density reports already prove these limitations; integration must state them next to the interface.

## F06 — density per fixed model volume vs cost per arbitrary coordinate (PRECISION)

Do not rename energy per a reparameterized scalar as volume density. A coordinate change changes the geometric Jacobian and coordinate marginal cost, while rho=dE/dV remains invariant if V is held fixed. A genuinely different weighted progress measure changes cost per progress and can change diminishing-return behavior. Fix the application's measurement before evaluating those claims; no universal metric is demanded.

## F07 — strengthen the trajectory-universality witness (OPTIONAL)

Adversary U2 uses q'=gamma'(t) for one prescribed positive trajectory. For a positivity-preserving law for ALL positive initial states, use q'=[gamma'(t)/gamma(t)]q, with gamma positive C1. Its coefficient is locally bounded and the solution from q0=gamma(0) is exactly gamma. This makes the no-prediction-with-unrestricted-time-forcing result stronger and keeps the whole positive state space invariant.

## F08 — scope of finite/Nat-valued Lean measures (CERTIFICATE BOUNDARY)

A natural-valued strictly inclusion-monotone score on all regions is not automatically an ordinary real volume measure on continuous three-space. Lebesgue volume is insensitive to null-set changes; strict set inclusion alone does not force strict volume decrease. Formal discrete/rational certificates and written real-geometric theorems must be labeled separately, not conflated. Workstream 12 is adding real-analysis certification where feasible.

## F09 — composition witness Bayesian channel and evidence/work types (PRECISION)

Raw composition report 08 describes log-odds gain r_j z as 'tempered' evidence with a base likelihood ratio. For ordinary Bayesian semantics, instead specify valid type-specific likelihood channels L_j(z)=exp(r_j z), for example Pr(E_z|H)=1/2 and Pr(E_z|not H)=exp(-r_j z)/2 for z>=0. Then the log-odds formula is genuinely Bayes-conditional on the observed event. Different channels or subjective likelihood models are an explicit assumption, not different multipliers on one shared true Bayes factor. The evidence index is an external observational/calibration input in this witness, not automatically the productive work budget; collecting evidence would need a cost term if claimed. The receptivity-tranche-to-density multiplier remains an explicit domain bridge, not a Bayesian theorem.

## F10 — productive work vs net displacement (BLOCKING; parent text repaired)

Independent reviewer 09 passed P0–P5 but found P6's phrase 'inward monotone path' could falsely identify actual cumulative work with log(q0/q(T)) despite concurrent reopening. The corrected identity is W(T)=log(q0/q(T))+integral_0^T a(1-q(t)/Q)dt. The logarithm alone applies to one-pass removal without reopening. Parent proof text has been patched; the full verification must rerun the independent accounting check. Beta=0 types are zero-return-sensitivity types, not non-optimizers: they still optimize their stated entropy objective exactly.
