# Idea: Schrödinger's far-from-equilibrium conjecture, applied

Agent-written 2026-11-08 on Billy's order: "let's also endeavor to apply schrodinger's "far from equillibrium" conjecture about systems here". Advisory; the session that owns `../cone-model/` decides what enters the model. Sources: arXiv ids checked today through the Emergent Mind API; Schrödinger, Prigogine and Onsager from memory.

## The conjecture, and whose words are whose

Schrödinger, *What is Life?* (1944), chapter 6, "Order, Disorder and Entropy": a living system keeps itself far from the equilibrium its physics would otherwise reach by continually exchanging matter and energy with its surroundings, "feeding on negative entropy", and it is organised by "order from order", a stored code (his aperiodic crystal) rather than by statistical averaging. The phrase "far from equilibrium" and the theory of what such systems do are Prigogine's (dissipative structures; Nicolis and Prigogine 1977; Nobel lecture 1977): beyond a critical distance from equilibrium, a driven system leaves the regime where disturbances decay (Onsager's near-equilibrium regime, minimum entropy production) and bifurcates into ordered states, including oscillations. The modern forms the model can use are stochastic thermodynamics (Seifert; Barato and Seifert, arXiv 1502.05944), dissipative adaptation (England, arXiv 1209.1179 and 1412.1875), and the free energy principle, which begins from Schrödinger's question and whose Markov blanket the model already uses (Friston, arXiv 1906.10184).

## The model is already a Schrödinger system; the mapping is exact, not an analogy

| Schrödinger and Prigogine | The model (THE-SPACE v8, PROOF-HORIZONTAL-PLANE, PROOF-DYNAMICS) |
|---|---|
| Exchange with the surroundings keeps the system from equilibrium | The exchange loop outer → input → inner → output → outer is the exchange; the directed part of the weights (k⁺ − k⁻ ≠ 0, Theorem 1) is the through-flow |
| Equilibrium is death: no flow, order decays to the average | k⁺ = k⁻: the lean only shrinks, no rotation; the network has an energy and can only settle (Theorem 4, Hopfield). Stay-put forever |
| The organism's steady state is a non-equilibrium steady state, held by through-flow | A is the balance the loop keeps (P3): a non-equilibrium steady state, not an equilibrium. Lean 0 with circulation |
| Entropy production measures the distance from equilibrium | The loop's driving 𝒜 in Theorem 2 is the cycle affinity; entropy production per cycle is J·𝒜 (current × affinity). D2's simulation already prints an entropy production rate ("0 iff reversible") |
| Below a threshold, disturbances decay; above it, ordered states and oscillations appear (bifurcation) | P8: a cell lights past a threshold, then tires. The threshold is the bifurcation; the movement's cycle is the oscillatory dissipative structure; quiet stretches are the sub-threshold regime |
| Order from order: a stored code organises the system | A and the presupposition axis: everything downstream rests on the apex (pass 3). The constitutive layer is the code |
| Structures that dissipate the drive reliably are the ones that persist (England) | The ratchet in height (PROOF-DYNAMICS §7): what the collective keeps becomes what rests under the rest |

## What it adds that the model does not yet have

1. **A computed, direction-free activation.** Billy, 2026-11-01: cells have "some level of activation, which says nothing of the direction". Entropy production rate is a scalar, direction-free, and agentless. Proposal: activation := local dissipation rate (current × affinity through the cell). Obelisk and the model both leave activation "supplied"; this computes it from the flow.
2. **A measure of how far from equilibrium the collective is at each moment**, from data: time-irreversibility. Roldán and Parrondo (arXiv 1004.2831, 250 citations) estimate dissipation from a single stationary trajectory as the Kullback-Leibler divergence between the forward and the time-reversed sequence; the discrete-state form is arXiv 1201.5613. Cheap on the weekly channels.
3. **A bound the law must respect.** The thermodynamic uncertainty relation (Barato and Seifert, arXiv 1502.05944): the precision of the cycle is bounded by dissipation. Theorem 2 is already its ring form. So "how regular can the movement's cycle be" has a thermodynamic ceiling set by how far from equilibrium the collective runs.
4. **A reading of the pipeline's lead-lag finding.** Killings lead protests by 7 weeks and protests lead pro-police events by 8 (training weeks, `../cone-model/dynamics-test/ml_pipeline/`). A reversible system has symmetric cross-correlations. Asymmetric lead-lag is time-irreversibility, that is, nonzero entropy production: the collective is measurably far from equilibrium in those years, and the size of the asymmetry is the distance.

## One check to run on the training weeks (descriptive, no fitting)

For each pair of observed channels, compute the cross-correlation at lags +k and −k and their difference; and for each channel, the Kullback-Leibler estimate of forward against reversed sequences on the 157 training weeks (coarse-grained to three states, Roldán and Parrondo's discrete form). Both are zero for a reversible process. Report them beside the law's predicted current direction around the loop. Validation and holdout weeks are not touched.

## What it does not settle

Whether the drive is exogenous (events from outside, as the law has it) or sustained internally; Prigogine's bifurcation needs a control parameter, and in the model that is the strength of the directed part, which is declared, not measured. The check above measures its consequence, not the parameter.

Correction, 2026-11-08, from report P: PROOF-DYNAMICS Theorem 2 is Barato and Seifert's 2017 bound on the coherence of oscillations in a ring, not the ring form of the 2015 thermodynamic uncertainty relation; the two are related results from the same authors but not the same statement. Li, Horowitz, Gingrich and Fakhri 2019 appeared in Nature Communications. Also from P: an irreversibility estimate that spans June 2020 measures the step change and the data's phase change, not the loop (Lacasa and Flanagan 2015: non-stationary series are irreversible by construction), so the check in §"One check" must be run within stationary stretches.

Further corrections from reports P and R: "activation := dissipation rate" is circular because activation sets the clock; the repair is to measure housekeeping entropy production per calendar week over a cell's members and test whether it tracks the fitted activation. The lead-lag asymmetry (at most 0.15 on 157 weeks, about two standard errors, picked as a peak over lags) is not yet evidence of circulation; it is confounded by the outside drive and must be tested after conditioning on killings, with reversible surrogates, inside one data phase. Prigogine's oscillating dissipative structure is a refutation condition of the model (PROOF-DYNAMICS §8), so the bifurcation sense of "far from equilibrium" is not to be claimed. See `DYNAMICS-PRINCIPLES-SYNTHESIS-20261108.md` §3 and §4.
