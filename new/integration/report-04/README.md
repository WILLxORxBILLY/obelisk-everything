# Obelisk 04 · Memory growth under partial control

[Interactive atlas](index.html) · [One-way clocks](figures/01-orbit.png) · [Exact reset rates](figures/02-overwrite.png) · [Separation detail](figures/13-disk.png) · [Price rigidity](figures/03-price4.png) · [Bloch channel](figures/09-experiment.png) · [Replay](verify.sh)

Continuation of [Report 03](../report-03/README.md) from 8f41295217755cd5b8b6367d8f985274123e4c22. A device receives legal commands one at a time. It must answer at every permitted stop, using one channel for each named request. The whole preparation, including any random seed, lives in the counted memory. There is no released intermediate output, discarded garbage, externally supplied clock, command history or predecessor port.

**Main finding.** Failure of compatible transport gives sharp universal lower bounds. It does not by itself set the growth rate. A distinction lost once can be carried by the phases of one small clock. A distinction lost repeatedly inside a strongly connected graph imposes a positive information cost on successive windows of commands.

## Which law applies?

Here $D$ denotes dimension, $T$ horizon, and $e$ maximum terminal trace distance. For a finite deterministic partial presentation write $e_*$ for the least tolerance admitting profile transport. At and above $e_*$ memory is bounded. Below it the first two rows are optimal universal lower bounds, attained in order by the overlapping one-way example. The remaining rows are instance laws. Rates count bits per command, using $\log_2 D$.

| Setting | Classical | Quantum |
|---|---|---|
| Any failed finite transport, exact | $\Omega(T)$ | $\Omega(\sqrt T)$ |
| Any failed finite transport, fixed positive error | $\Omega(\log^2 T/\log\log T)$ | $\Omega(\log T)$ |
| Strongly connected, failed fold, all finite horizons feasible | $2^{\Theta(T)}$ | $2^{\Theta(T)}$ |
| Noisy binary reset, crossover $p$ | rate $1-h_2(\min(p+e,1/2))$ | same, including exact simulation |
| Repeated keep posterior alone, exact | $\Theta(T)$ | $\Theta(T)$ |
| Affinely softened posterior, exact | $\Theta(T)$ | $\Theta(\sqrt T)$ |

At horizon 72 the one-way noncommuting mixed example needs **73 classical states or nine quantum dimensions**. The corresponding two pure, nonorthogonal signals require 73 in both models. At error $1/20$ in the separate last-reset qubit experiment, the quantum rate is below **0.397299** and the classical rate above **0.402814**. The strict advantage holds throughout the interior positive-error range, by exact variational laws.

## Reading order and scope

1. [Collision witnesses](01-collision.md) turn infeasible transport into simultaneous obligations of equal group value. Finite recurrence and interpolation quantify the obstruction without adding legal inverse commands. A literal ordinary-word inconsistency can instead rule out even long finite horizons.
2. [Support and clocks](02-clocks.md) give matching classical and quantum examples. A cyclic difference set gives a leading constant of one in the square-root regime. At positive error, preparation randomness and eigenphases have different optimal recurrence orders.
3. [Entropy and reversible updates](03-entropy.md) prove the exponential alternative, then match the exact noisy binary rate by reusing an internal syndrome. This chapter separates promises, observable refusals and released transcripts. It includes the fixed-positive-error quantum minimax formula.
4. [The hidden-predecessor price](04-price.md) identifies the only point on the line $C=\Delta+\eta$ even in the closure over all dimensions. At signed price $-1$ an internal parity bit attains the bound. Approaching equality forces full splitting on every row.
5. [The conditioned filter](05-filter.md) uses amplitudes to prove linear dimension despite strictly positive probabilities. [Simultaneous interpolation](06-transfer.md) gives a general exact quantum construction for matrix-valued summable perturbations with a uniform eigenvalue floor. It applies to a silent-wait version of the entropy branch's mark law.
6. [Dimension-free stability](07-stability.md) supplies a quantitative entropy modulus for price $-1$. [Strict qubit separation](08-noncommuting.md) solves the classical partial reset optimization including exact error and compares it to the quantum formula at fixed positive error.

**Still open.** For the hidden two-vertex, two-qubit experiment the unrestricted zero-price sequential interval stays $1.270450366546<R<1.270541306944$ bits per update. The supporting line at negative price does not give primal and dual equality at zero. There is no assumed cap on auxiliary dimension. The classical balanced-flow theorem and penalty $I(I;A\mid J,Y)$, [parallel versus sequential access](../report-01/README.md), and [dimension examples](../report-02/README.md) remain separate results. We give no universal per-instance growth formula for arbitrary reducible partial graphs and no exact zero-error quantum formula for arbitrary faithful noncommuting reset states.

## Reproducibility

From the archive root build the pinned Rust engine as described in its README, set B to its executable and run the following with Lean 4.36.0 on PATH.

~~~sh
bash new/integration/report-04/verify.sh --render
~~~

The new general results are **written proofs**. The following checks have narrower scopes.

* [Growth.lean](Growth.lean) checks seven finite statements, including the 73-period difference counts and the seven-bit syndrome recycling equation. [Growth.obl](Growth.obl) uses the existing bit operations, shared products, coverage and force tests. [The log](certificates/finite.log) includes all 12 positive or negative judgments and the sole failure produced by reversing each. No new primitives or axioms are introduced.
* [Exact checker](check.py) verifies [seven clocks](data/clocks.json), 293 cyclotomic samples, 7,428 prime-cycle stops, [all 128 reset words](data/reset.json) at all shifts and seeds, the [three-way obstruction and Choi bound](certificates/collision.json), and the [polar factors](certificates/price.json). It certifies [strict separation](certificates/separation.json) with rational margins and outward Arb brackets. Divide bracket integers by the recorded scale.
* [Builder](build.py) embeds data and all prior plates in one offline HTML file. [Browser tests](render.py) exercise the graphs, 168 seed changes, error schedules, parity tags, legality menus, pulse, spectra, all 16 Bloch transitions and four viewport widths. [Render log](certificates/render.log) · [Full replay](certificates/replay.log). Exact markers and enclosing intervals are distinguished from plots of example witnesses, interpolations and inherited floating diagnostics.
* [Observation 43](../pins/43.tsv) and [44](../pins/44.tsv) pin the other branches. The archive includes all four reports, source data, verification programs and pinned interpreter projection. Historical references beyond the selected files require repository access.
