# Held-out hysteretic write–return–probe comparison

**Frozen scope.** This comparison measures causal prediction and a common terminal forecast on the same fixed, logged probes. The adaptive reference-policy code remains available for a separate evaluation. This run prespecifies the full live-engine construction audit and result files.

## 1. Question

Spec §7.6 (`theory/dynamics/pre-benchmark-engineering-spec.md`) names the object under test: the accessible response law `𝒯_fe(τ; z) = b_fᴴ e^{−[K(z)+iH]τ} b_e`, a compact family in which a hidden constitutive state `z` lets experience change the relation. The claim tested here is that after a hidden loading history changes how a write at one port reaches another, Obelisk's constitutive model predicts the changed response with fewer interventions than equally informed rivals.

This sits outside two registered dead ends:
- the linear-Gaussian ceiling, because `K(z)` depends on the history;
- `gaussian-design-open-loop`, because the response changes and is learned online.

## 2. Source (`source.py`): independent, not generated from Obelisk

**Network.** Six masses on a chain with ground springs and damping. The (2, 3) link is a **Bouc–Wen hysteretic element**, a standard model from structural dynamics:
- `F = k_c[α D + (1 − α) h]`;
- `ḣ = A Ḋ − β|Ḋ||h|^{n−1}h − γ Ḋ|h|^n`.

**Ports.**
- Drives: velocity kicks at masses 1 and 4, one on each side of the link.
- Sensors: **velocities** at masses 0, 2, 3 and 5, σ = 0.02. At rest they read 0 whatever the history, so the memory shows up only under probing.

**Conditioning (hidden).** A force on one drive mass is ramped up quasi-statically, held, and ramped back down. The system then settles passively. With a fast release, the ringing wiped `h`, so the unloading has to be slow.

**Probe.** A kick of ±1.0 at one drive, followed by 10 velocity readings, 0.3 apart.

## 3. Identifiability gate (`gate.py` → `gate.json`): PASS

The source parameters were fixed here, before any model existed:
- **Persistence.** After conditioning at ±4, `h = ±0.61` survives the settle, and the residual speed is `1e-6`.
- **No static giveaway.** Rest readings are at most `1e-6`, so the history is invisible without probing.
- **Separation.** A single probe separates push from pull history by **3.7× sensor noise**, and push from none by 2.7× (probe-response norm ÷ noise norm).

**Scope of the gate (read before trusting PASS).** `gate_pass` in `gate.json` is `best > 3.0`, where `best` is the maximum over all 12 comparisons (3 history pairs × 4 drive/sign probes). Only push vs pull (3.66) exceeds 3.0. The two comparisons against no history reach at most 2.66 (none vs push, none vs pull), which is below 3.0, so the gate does not show that a probe separates a conditioned history from none. The gate threshold is also an exploratory criterion, not a frozen one, and the source parameters were chosen to make the gate pass (the repo has a single commit and does not record the tuning path). The "fixed before any model existed" wording above means before any Obelisk or NN model, not before the gate.
- **Probes are writes.** One probe moves `h` from 0.61 to 0.44. Every model must therefore account for its own interventions changing the relation, and the source does not reset between probes.

## 4. Constitutive training and replay

Use [`episodes.py`](episodes.py) with the existing
[`ConstitutivePortTrainer`](../../engine/learned_map/constitutive_trainer.py).
It learns drive and sensor locations, gains, and the constitutive damping
parameters by causal NLL. Use a declared `ApexReference`,
`validation_start="restart"`, and `noise_mode="drive_ports"`. The bulk
placement is declared and fixed. Each drive port has a fitted nonnegative
diffusion rate along its learned direction. Joint bulk fitting with Apex
needs a separate gradient check across changes in the interior basis.

A record contains only the probe index, kick amplitude, and ordered sensor
readings. The kick precedes the first interval of its probe. The model carries
its mean, covariance, mixture weights, and memory from probe to probe. Each
independent recorded episode starts from the same fitted initial belief.
Hidden conditioning, its label, and the source's hysteresis variable are not
inputs to either arm.

`fit_obelisk_arms` fits the active and frozen arms on the same training
records and selects each using the same independent validation records.
It replays the selected parameters through the real constitutive engine.
This verifies scoring and memory-state parity for those trajectories.
The held-out runner scores the Obelisk arms through the live engine. It queries both fields initially and after each probe window, with recorded state-derived activation and field intensities.

## 5. Arms

All arms get the same training episodes, catalog, sensors, and 6-intervention budget.

| Arm | Model |
|---|---|
| `OB` | Fitted `ConstitutivePortTrainer`, replayed through `ConstitutiveMemorySystem` |
| `OB_frozen` | The same model with `z` frozen (constitutive layer off) |
| `LG` | Controlled linear-Gaussian state-space model, Kalman updated after each reading |
| `NN` | Echo-state network with fitted Gaussian readout trained on the same episodes |
| `BW_ref` | The true Bouc–Wen structure with unknown parameters (reference only) |

[`fit_probe_comparison`](comparison.py) uses the same training and validation
probe records for all four learned arms. The baseline latent dimension
matches one real field state. Parameter counts and any additional mixture
and memory states differ. The Kalman baseline fits a stable transition and a
kick matrix, then updates its posterior online with fixed fitted parameters.
The echo-state baseline selects its readout regularization on validation and
uses diagonal Gaussian residuals. Both score each reading before using it
to update the predictive state.

Pass final evaluation records only to the returned comparison's `score`
method. It reports causal NLL and counts of actual kicks and observed values
per episode and probe. It refuses records beyond six nonzero kicks. This is
a comparison on the same logged schedule. Online parameter refitting needs
its own declared evaluation rule.

[`record_matched_probes`](record.py) checks a declared tolerance on the
source's noiseless rest velocities at the observed sensors and runs the same
kick schedule on each preparation, with independent reading noise and
continuous source state across kicks. Only kick records and readings go to
the fitted arms. A rest-velocity match establishes equality at those sensors
to the chosen tolerance. Other source coordinates can differ.

The optional [`BW_ref`](reference.py) selects among caller-declared physical
parameter and preparation-prior candidates by training likelihood. It
carries a posterior over preparations across kicks and receives the same
kick and sensor records. Fix the candidate grid independently of the
held-out episodes. This arm uses more physical prior information and serves
as a reference outside the learned-arm decision rule.

The protocol uses geometry-independent rivals.

### Equal-budget adaptive comparison

[`PreparationInformationPolicy`](policy.py) propagates a declared
Bouc–Wen reference's preparation candidates through completed probes and
updates their probabilities using the readings. It estimates mutual
information between the hidden preparation and the next ten-reading
window for each of the four signed kicks. Integration noise is shared
across candidate actions and uses a stream separate from the source
noise. The policy score measures information under that reference prior.
Use its `fixed_schedule(budget)` as the matched open-loop control. It
greedily maximizes information in the joint record of the planned kicks
under the same prior and simulator, using no realized readings. The first
kick agrees with the adaptive policy. Greedy planning leaves global
open-loop optimality untested.
`evaluate_information_policy` builds both policies from the same
training-selected reference and runs the paired comparison.

[`evaluate_probe_policy`](comparison.py) restarts each policy from the
same source preparation and pairs the reading noise by preparation and
probe index. It exposes only completed kicks and readings to the policy.
It scores both trajectories with every frozen fitted arm at the same
kick budget and returns paired NLL differences. The policy is common
across models. The comparison measures the effect of this schedule on
predictive scores. Model-specific adaptive selection and a predeclared
prediction tolerance for early stopping remain separate evaluations.

## 6. Canon checklist

| Element | How it enters |
|---|---|
| A | The declared chain plus the catalog: 2 drive ports, 4 velocity sensors, probe queries, relation hypotheses. Not the target. |
| Two fields, paired bridge | The coherent-mixture state `(m, P_cl)`, propagated with an explicit `H` from `L` and `residual_mode="antisymmetric"`. |
| Activation (`[R-037]`) | Read from the state. Writes are coherent writes at drive ports, with no hand gating. |
| `[R-025]` / constitutive feedback | The `z` gradient law from co-activity at the native ports. |
| Process noise | Declared sources at the drive ports only. |
| Readings | Classical, nondestructive (spec §7.6). |
| Placement (`[R-027]`) | `ConstitutivePortTrainer`, end-to-end NLL, frozen before test. |
| L3 and D | The predictive task scores declared port observations. The three-dimensional replay projects actual coherent means and reports constitutive state and mixture weights. |
| Audit | Every held-out active and frozen replay must pass `construction_audit(require_apex=True)` and the exact operation counts and score parity in §7. Sensor and drive ports are learned within the declared bulk chart, with coverage enforced by the trainer. |

## 7. Frozen design and evaluation

- **Preparation and return.** The unchanged independent six-mass simulator sees a left-side force ramp, hold, release and 90-unit settle. Hidden training force amplitudes are ±3, ±4, ±5, and an additional replicate each at ±4. Validation uses ±3.75 and ±4.25. Holdout uses ±3.5 and ±4.5, four independent noise draws per preparation per replicate. Match noiseless velocities at all four observed sensors within a maximum spread of 10⁻⁵, before drawing probe noise. The model sees only controls and noisy sensor readings. Hidden force labels, static displacement and source hysteresis are recorded for analysis outside the fit. Preparations and probe noise for held-out episodes are generated only after freezing and fitting.
- **Replicates.** Seeds are 11, 23, 37, 53 and 71. For disjoint train, validation and test splits, the observation seed is respectively 100000, 200000 or 300000 plus 100 times the replicate seed plus the zero-based episode index. Both active and frozen fits start at the same declared parameters. All five arms have identical logged controls and sensor data. The five seeds vary training and test noise and the fitted rival initialization.
- **Budget.** Drive indices 0 and 1 refer to source masses 1 and 4. The fixed sequence is (0,+1), (1,+1), (0,−1), (1,−1), (1,+1), (0,+1). Every episode has six unit kicks, 60 elapsed observation bins at Δt=0.3, and 240 scalar velocities. All models receive the same schedule. A classical sensor update is nondestructive. The source evolves across probes with no resets. Drive and sensor port locations and gains are fitted within the same declared four-cell Apex chart for both Obelisk arms. Both use two coherent mixture components and a single shared memory coordinate for pair (0,2). Optimizers are limited to 60 iterations and retain the PR's validation selection rules. The two statistical rivals match one real field state's dimension. The extra physics reference uses a training-amplitude prior and selects its declared noise scale from the training records.
- **Full construction and parity.** Before accepting held-out results, each actual Obelisk scoring replay must pass the engine audit with its declared Apex installed. Check 60 propagations with process noise on learned drive directions, six coherent writes, 240 assimilated classical readings, zero passive reads or unread taps, seven real queries of each field, and state-derived activation. Require score agreement with the fast trainer at each bin to 10⁻⁸ and final memory and mixture weights to 10⁻⁹. The queries provide diagnostic field readings and replay coordinates and are not extra observed source samples.
- **Primary comparison.** Causal joint negative log likelihood per scalar velocity over identical complete records. Score with the real engine for both Obelisk arms. Report means, per-probe scores and paired differences within each replicate. The active arm earns the preregistered success verdict only if it beats the refitted frozen arm, controlled Kalman and echo-state in at least four of five replicates each. The physical Bouc–Wen reference is an additional reported comparator with simulator structure.
- **Common prediction and decision.** After five fully observed probes, apply the sixth kick and predict its fifth reading (1.5 time units after the kick) at the end sensor, source mass 5. Withhold the entire sixth window from all models for this forecast. Record RMSE and whether the predictive mean chooses the observed side of velocity −0.02, a threshold chosen from a development training example before holdout. Compare the same active parameters with memory frozen as a mechanism diagnostic for this terminal forecast. The prequential NLL score separately uses the full sequence. This measures performance at one equal cost. A claim about fewer interventions requires a different experiment with a frozen stopping criterion.
- **Source evidence and scope.** Save the remaining source hysteresis and displacement at return. Subtract a same-state unprobed counterfactual from the noiseless first-probe trajectory before comparing opposite loading histories. This verifies a changed probe response with matched accessible rest readings. Because the model begins from a common prior after return, the benchmark tests online recovery from later probes. It does not test retention of conditioning that the model itself observed. Source parameters were previously selected by the exploratory gate. The held-out split tests unseen amplitudes and noise under this fixed synthetic source, not unseen source laws.
