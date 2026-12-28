# Stationary Gaussian port likelihood comparison

At 4,096 fresh readings, retaining both powers lowered RMSE on the selected engine fixture from 0.50788 to 0.45998. The paired MSE difference (full pair minus exact contrast) was −0.04636, with Monte Carlo SE 0.00799 and a normal-approximation 95% Monte Carlo interval [−0.06202, −0.03070]. The commuting control and the 200-read ZIP reproduction both gave paired differences compatible with Monte Carlo variation.

## Cursor recovery and sources

Cursor composer `04f5e157-ce79-4311-90b5-28071a5a540a` is titled **Obelisk information acquisition theorem**. Its local transcript has 489 JSONL records and SHA-256 `dd725f7fd2c7955252fd9e026d6f7a3ad5a8517bad29d8eb1ebc5630e9aee97f`. Record 356 requests the legacy comparison and 377 reports its result. The full-pair estimator, baseline and legacy second-moment inversion are present at `977ba52` and inherited by workspace HEAD `9ff9a88df10e114b3c2a930d96d7cfb4c8512ec8`. Record 456 switches to the actual likelihood of the contrast, 482–488 inspect candidate model quantities and prototype a convolution, and 489 records the usage interruption. The earlier inversion used a plug-in uncertainty estimate with both powers. This run gives the contrast likelihood only the difference and its declared calibration.

Cursor had used the same three-mode family in the earlier second-moment comparison. The criterion for this exact-likelihood run was evaluated from the stationary response before generating any of its datasets.

The executed ZIP was recovered from the [original handoff](https://chatgpt.com/c/6b03c779-8254-83ea-bd25-302ac1bcb0a8). ZIP SHA-256 `cd72a29278c075c50a095cbefaa93690460d4a4c6e1777193f7c0217ba5977da`. The archive includes the original source, results, execution log and v2 evidence manifest. All archive input and output hashes in the manifest match.

## Engine correspondence

On the active support, the engine uses $F_r=\operatorname{real\_rep}[-(K+iH)]$ and solves $F_r P_{\rm cl}+P_{\rm cl}F_r^T+D_r=0$. Set $K=k_0 I-gT$ and use `ProcessNoise.from_complex_diffusion` with $D_c=k_0 I$, which sets $D_r=\operatorname{real\_rep}(D_c)$. The circular solution has $P_{\rm cl}=\operatorname{real\_rep}(C)$ and zero anomalous covariance in `xi = sqrt(2) (Re alpha, Im alpha)` coordinates. Dividing the complex stationary equation by $k_0$ gives
$$
A_{\theta}C+CA_{\theta}^\dagger=I,\qquad
A_{\theta}=I-\theta T+iH/k_0,\qquad \theta=g/k_0.
$$
The runs choose $k_0=1$. Here $g$ and $H$ are rates, the reference parameter is dimensionless, $G=H/(2k_0)$, $C(0)=I/2$, and $\partial_g C(0)=X/(2k_0)$. Drift stays Hurwitz since $|g|<k_0$.

The permitted zero-mean phase-zero homodyne law at retained power `zeta=0` is $Y_b\sim N(0,b^\dagger C b+1/2+\texttt{obs\_var})$ for a unit port. This uses the engine's output vacuum variance $1/2$ and added detector variance `obs_var=0.5` to match the ZIP's standalone additive variance of 1. Vacuum belongs to the readout, whereas $D_c=I$ drives the state. Anisotropic real diffusion can introduce phase-sensitive covariance, and different retention changes the state contribution. These matches use the declared projected finite Hamiltonians and circular noise in the engine APIs. They concern neither an ApexReference Hamiltonian nor correlations from repeated taps on one state.

Each reading uses an independently prepared stationary copy and independent detector noise. Each port's sum of squares is therefore a scaled chi-square, and the two port sums are independent conditional on $g$. Direct Gamma draws are equivalent to generating fresh Gaussian copies and squaring and summing the readings. The estimators share the generated pair and the counts. The pair keeps both sums, and the contrast receives their difference. The independently drawn direction frozen at $g_0=0$ uses the same physical budget as a separate arm of the engine simulation. Both comparisons use zero calibration or pilot reads. Computing model variances from declared parameters uses no observations.

The original fixture uses `H = diag(-1.5, 0, 1.5)` and the normalized and orthogonalized source ports. Its $\eta=1.5$, $y=0.67075775$, and $c=0.00097290$. The three-mode engine run uses `three_mode_family(4, 0.35)` at $\eta=4$, $y=0.19830941$, and $c=0.14085423$. The fixture was fixed before the new draws by its existing model and $|c|/y=0.7103$, so the leading local pair-to-mean-based coactivity information factor is $1+(c/y)^2=1.50449$. The commuting control uses the reference ports and $H=0$, giving $y=2$, $c=0$ and $v_\pm=1+[2(1\mp g)]^{-1}$. The exact finite-sample contrast density can still depend on common power through its shape.

## Estimators and outputs

- [Reference rerun](reference_rerun.json) uses the original seed 42, 400 trials, 200 bootstrap resamples per trial and 200 total readings, split 100/100. Truth is 0.12 and the bracket is [−0.35, 0.35]. The original MLEs match within $4.2\times10^{-7}$, with unchanged boundary and coverage counts and bit-identical interval endpoints. All 800 percentile intervals have width 0.7. The paired MSE difference is −0.002485 ± 0.002272 MC SE. Engine/reference observation variances agreed to $2.0\times10^{-15}$ on 41 points in each reference control and noncommuting bracket.
- [Engine results](execution/engine_results.json) use seed 42 with separate `SeedSequence` children per fixture and arm, 400 trials per fixture, $g=0.12$, and the signed bracket [−0.75, 0.75]. Each paired dataset uses 2,048 fresh copies per port. The frozen direction has 4,096 additional independent readings per trial. Exact pairs, baseline powers, MLEs, reported likelihood-ratio sets, trial coverage and boundary flags are serialized.
- [Evidence manifest](execution/manifest.json) records the workspace revision, input and output hashes, versions, execution time, recorded observations and scope. An initial run and the manifested execution gave equal JSON results after removing the command field.
- [3D replay](replay.html) shows fitted three-mode covariances and the true covariance projected onto the diagonal Hilbert–Schmidt basis. It uses the saved trial sequence and exact stationary model.
- The reusable likelihoods are in [coactivity_acquisition.py](../../engine/coherent_bridge/coactivity_acquisition.py). The Gamma-difference formula is exact for equal positive even per-port counts, with a positive finite sum in log space. The independent reference evaluation and a direct Gamma convolution check match within $1.5\times10^{-12}$ in log density across the checked counts and signs, including zero.

The ZIP uses 81- and 321-point grids and its original percentile bootstrap. The engine fits compare both endpoints with all grid-local peak brackets and relevant endpoint cells, then refine numerically. Moving from 321 to 1,281 grid points changed engine MLEs by at most $8\times10^{-6}$. The engine intervals are nominal 95% likelihood-ratio sets with grid-interpolated boundaries and independent exact likelihood evaluation at the true parameter for coverage. Numerical grid checks do not establish global maximization or calibrated finite-sample coverage. The engine and reference use different budget, fixture strength, domain and interval construction. A comparison of their reported interval widths across runs would combine those differences.

The ZIP counts estimates within `1e-7` of either boundary. The engine counts exact endpoints explicitly scored in the constrained fit. At the engine truth, inverse-Fisher scales using the full pair, leading mean-based coactivity and frozen direction are 0.501, 0.670 and 0.184 on the three-mode fixture. The observed errors follow that ordering, with substantial constraint effects and wide intervals in the two-port fits. At zero the commuting pair and contrast share the score, and the leading information advantage vanishes there. The measured comparisons cover one parameter and one budget per fixture.

## Reproduce

From the repository root, with NumPy and SciPy installed in `.venv`:

```sh
reference_work=$(mktemp -d)
unzip -q ~/Downloads/obelisk_port_likelihood_reference.zip -d "$reference_work"
repo_python="$PWD/.venv/bin/python"
(cd "$reference_work/port_likelihood_reference" && "$repo_python" -u port_likelihood_comparison.py --trials 400 --bootstraps 200 --output rerun_results.json)
.venv/bin/python -m lab.port_likelihood_comparison.verify "$reference_work/port_likelihood_reference"
.venv/bin/python -u -m lab.port_likelihood_comparison.run --output /tmp/obelisk_engine_rerun.json
.venv/bin/python -m lab.port_likelihood_comparison.replay
.venv/bin/python -m unittest engine.coherent_bridge.test_coactivity_acquisition engine.coherent_bridge.test_full_pair_estimator -q
```

The first command group preserves the archive and writes the rerun alongside the extracted original. The engine run shown in the evidence manifest used Python 3.12.16, NumPy 2.5.5 and SciPy 1.18.1.
