# R. Red team: do the three proposed principles cohere?

Agent-written 2026-11-08. Billy's order, verbatim: "What about Euler Lagrange? Do an emergent mind and deep research pass on these". Findings only; the cone-model session decides. Sources: "verified live" (Emergent Mind or OpenAlex today) or "from memory". Emergent Mind calls used: 8 of 10.

## Findings first

1. **The principles pull against each other at one exact place: the directed weights.** The far-from-equilibrium reading calls them the source of dissipation; a Hamilton or GENERIC reading calls the same rotation the reversible, non-dissipating part. The resolution is standard: shares are even under time reversal (positions, not velocities), so their rotation is irreversible and produces entropy. Hamilton's principle is the wrong Euler-Lagrange form here.
2. **The right Euler-Lagrange form is the jump chain's path action, not Onsager-Machlup.** Onsager-Machlup assumes diffusion, which PROOF-DYNAMICS rejected because it leaks 61% of mass outside the cone (P6, D3). The jump-chain path functional (level-2.5 large deviations) keeps the cone: a step beyond a neighbour costs infinite action. Its time-odd part is exactly the entropy production, so it joins the Euler-Lagrange and far-from-equilibrium proposals.
3. **The symmetric and directed split is exact only for the linear loop law** (PROOF-DYNAMICS Theorem 1): decay k⁺ + k⁻ is the gradient part, rotation k⁺ − k⁻ the solenoidal part. For the Wilson-Cowan network, W = S + K splits a matrix, not the vector field; the logistic curve mixes the two. For the cloud chain with wells at the poles, Metropolis plus push is not the split with respect to its actual resting cloud unless U is unchanged by rotation. Both are analogy.
4. **Deacon's coupling collides with Theorem 3.** Thresholds that depend on the height profile make rates differ by part, which moves the resting state off centre (PROOF-DYNAMICS §2); a stored setpoint breaks Theorem 3 (PROOF-HORIZONTAL-PLANE). It is consistent only if unchanged by the half-turn.
5. **Prigogine's oscillating dissipative structure is one of the model's own refutation conditions.** A Hopf bifurcation gives a limit cycle with its own period; PROOF-DYNAMICS §8 says the law is wrong if activation shows "a regular period with no triggers". The model is excitable, not oscillatory, so Prigogine's bifurcation sense of "far from equilibrium" must not be claimed.
6. **None of the three measurable claims is valid as stated**; controls are in §3.
7. **Grades.** Far-from-equilibrium: decorative, with one structural test. Deacon: decorative as a reading, structural as the coupling once repaired. Euler-Lagrange: decorative as "the law has an action" (always true); structural only as the jump-chain path functional, used for rare paths and fitting.

## 1. Consistency check

**Where they pull.** Hamilton's principle gives reversible, energy-conserving dynamics. The far-from-equilibrium reading needs steady entropy production. Teleodynamics needs constraints the system rebuilds itself, which neither a fixed action nor a fixed drive supplies. The standard reconciliations:

- **GENERIC and metriplectic** (Grmela and Öttinger 1997, DOI 10.1103/PhysRevE.56.6620, verified live; Morrison 1986, Physica D 18, from memory). dx/dt = L∇E + M∇S, L antisymmetric, M symmetric. The loop law fits a one-functional form exactly: dℓ/ds = (J − R)∇H, H = |ℓ|²/2, J the rotation, R = k⁺ + k⁻. But GENERIC calls J reversible, true only for odd variables such as momenta; for even shares the rotation breaks detailed balance (Kaiser, Jack and Zimmer, arXiv 1708.01453, verified live). This is finding 1's conflict.
- **Entropy production split** (Esposito and Van den Broeck, "Three faces of the second law" I and II, arXiv 1005.1686 verified live for II, I from memory). Entropy production = non-adiabatic (relaxation) + adiabatic (housekeeping, kept up by circulation). For the loop law this matches the model's split exactly: decay is non-adiabatic, the loop push adiabatic.
- **Dissipative Lagrangians with a Rayleigh function** (Rayleigh; Onsager's variational principle, e.g. arXiv 2011.10821, verified live). Gradient flows only; the directed part needs a gyroscopic term added by hand. Any first-order law has an action by doubling variables (Galley, arXiv 1210.2745, verified live; Bateman 1931, from memory), so existence proves nothing.
- **Onsager-Machlup and Freidlin-Wentzell** (Onsager and Machlup 1953, Phys. Rev. 91, from memory). The law is the zero-action path; other extremals are the most probable rare paths; the time-odd part is entropy production (Maes and Netočný 2008, EPL 82, from memory). The jump-chain form is the level-2.5 functional; the field version is macroscopic fluctuation theory (Bertini et al., arXiv 1404.6466, verified live).
- **Helmholtz decomposition.** Exact for linear systems (Kwon, Ao and Thouless 2005, PNAS, from memory), analogy for the network. "Helmholtz conditions", the test for whether an equation has a Lagrangian, is a different Helmholtz.

## 2. Word drift

| Word | The model uses | The imported literature uses | Mismatch |
|---|---|---|---|
| activation | a_J in [0, 1], a Wilson-Cowan rate and the clock (P5) | firing rate; in Arrhenius, a barrier (high means less activity); proposed: a dissipation rate | Yes: dissipation lives on cloud-chain edges, activation on network cells, layers Theorem 2 keeps apart |
| equilibrium | "balance", a fixed point | detailed balance, zero currents; Prigogine's "far" is beyond linear response | Yes: A with k⁺ ≠ k⁻ is a non-equilibrium steady state; "far" would need 𝒜 ≫ 2N in Theorem 2 |
| dissipation | decay of the lean toward A | entropy production, at steady state from circulation | Yes, opposite parts of the split |
| constraint | Reach, a stipulated inequality | Deacon: generated and kept up by the dynamics; Lagrange: holonomic equalities | Yes: the cone is given, not produced, and not holonomic |
| setpoint | A is explicitly not one (P3); cells have reference states w_J | a stored reference held by feedback | Yes for A: "self-maintaining A" pushes it toward a setpoint |
| ratchet | §7: height rises as facts come to rest on a claim | Brownian ratchet (Reimann 2002, Phys. Rep. 361, from memory); IDEA-deacon: a raised protest floor | Yes, three meanings; the Deacon test measures activation, not height |
| phase | place in an excursion; Koopman argument; carried memory | phase transition; phase space; the pipeline's CCC data phase | Yes: "CCC phase" sits on top of claim (b) |
| cycle | the loop E → S → I → O → E; one excursion per trigger | Schnakenberg cycle; limit cycle with its own period | Matches the first, clashes with the second (finding 5) |

## 3. The three measurable claims

**(a) Lead-lag asymmetry means time-irreversibility, so entropy production is above zero.** Valid only for a stationary process with even observables, and then only as a lower bound on a Kullback-Leibler rate, not heat (Roldán and Parrondo, arXiv 1004.2831 and 1201.5613, verified live). Confounds:
- **Nonstationarity:** a trend or a decaying transient looks irreversible.
- **Outside drive:** killings driving protests with a lag make the joint series irreversible even if the collective is reversible.
- **Noise:** training correlations of at most 0.15 on 157 weeks (standard error about 0.08), picked as a peak over many lags.
- **Estimation:** three-state binning can hide or create asymmetry; plug-in Kullback-Leibler estimates are biased upward.
- **Single channels:** a linear Gaussian series is always reversible (Weiss 1975, DOI 10.1017/S0021900200048804, verified live), so per-channel asymmetry measures bursts (fast rise, slow fall), not circulation.

Control: reversible surrogates (time-reversed and block-shuffled copies within one CCC phase), a bias-corrected estimator, a lag window declared in advance, single-phase segments, and the protests-to-counter asymmetry tested after conditioning on killings (Martínez et al., arXiv 1809.02084, verified live).

**(b) A floor that settles higher after a wave is the teleodynamic ratchet.** Not valid. A symmetric Hopfield network with two attractors settles higher after a big kick: hysteresis, which is Deacon's homeodynamics. Confounds: the 2021 CCC coverage change (flagged in PIPELINE.md), the 2020 jump lying wholly in validation, attention raising reporting, and the measured variable being output activation, not height. Control: measure floors within one CCC phase; check whether non-BLM topics rose too (coverage); repeat on MPV and Trends. The teleodynamic signature needs more: sensitization (equal later triggers, larger responses) and restoration of a floor pushed down by the system's own activity.

**(c) Activation can be defined as the local dissipation rate.** Not consistent as stated: activation sets the clock, so a rate per unit time is circular unless the time is named; the Wilson-Cowan layer is deterministic and has no stochastic entropy production; and a circulating steady state dissipates steadily while the model sets quiet activation near zero. Repair: measure the housekeeping entropy production per calendar week of the cloud chain over a cell's members, and test whether it tracks the fitted a_J. Activation stays a state; dissipation becomes its measured shadow.

## 4. What adoption would change, and what it would leave

**Far-from-equilibrium.** Leaves the space, A, the cone, Theorems 1 to 4 and every prediction; its table relabels. Adds an irreversibility statistic, a model-free form of the existing "symmetric twin" refutation. Theorem 2 already is the ring's uncertainty relation. **Decorative, with one structural test.**

**Deacon.** As a reading, changes nothing. As the coupling, adds equations and predictions (sensitization, restoration, failure) and makes thresholds produced, not declared. It must keep the half-turn symmetry and say how a content relation (rests-on) becomes a dynamical state. **Structural if built; not yet consistent.**

**Euler-Lagrange.** Hamilton's form contradicts the model; a doubled action is empty. The jump-chain path functional leaves the law as its zero-cost path and adds the most probable path of a rare uprising, a predicted difference between a wave's rise and its reversed fall, and the pipeline's fitting likelihood. **Decorative unless used for rare paths and fitting.**

## 5. A sceptical physicist's objections, with short answers

- **Far-from-equilibrium.** "No temperature, no heat": correct, it is information-theoretic entropy production. "Far on what scale?": affinity against 2N, unmeasured. "The asymmetry is the drive": yes, unless it survives conditioning on killings.
- **Deacon.** "Teleodynamics has no equations": true; Deacon gives the criterion and tests, the mathematics is adaptive-threshold networks. "A raised floor is hysteresis": agreed; only restoration and sensitization separate them.
- **Euler-Lagrange.** "Every ODE has an action": yes; only the path-probability action has content. "Hamilton is for conservative systems": that form is not proposed. "Your time is state-dependent": write the action in calendar time with the clock inside the rates.

## Summary table

| Principle | Grade | What it changes | What it leaves | Strongest objection |
|---|---|---|---|---|
| Far from equilibrium | Decorative, plus one structural test | Adds a model-free irreversibility test | Space, A, cone, Theorems 1 to 4, predictions | The asymmetry measures the outside drive and nonstationarity; a Prigogine limit cycle would refute the model |
| Deacon | Decorative as reading; structural as coupling | Produced thresholds; sensitization, restoration, failure | Geometry; the current law as the uncoupled case | Breaks Theorem 3 unless half-turn symmetric; a raised floor is hysteresis |
| Euler-Lagrange | Decorative as "an action exists"; structural as jump-chain path action | Rare-path and rise-fall predictions; fitting likelihood | The law, as the zero-cost path | Any first-order law has an action; Hamilton contradicts the model; Onsager-Machlup breaks the cone |
