# Obelisk 01 · Memory at a hidden transition

[Interactive atlas](index.html) · [Experiment](figures/01-experiment.png) · [Certificates](figures/02-proof.png) · [Parallel inputs](figures/03-parallel.png)

**The exact sequential rate remains open.** Starting from b26b4e40f8a383b7c37a15aa0e3d15d5782cf265, the new interval is
$$
 \boxed{1.270450366546 < R < 1.270541306944\quad\text{bits per update}.}
$$
The width fell from 159.752354 to 90.940398 microbits, a 43.1% reduction. The endpoints are rounded outwards. Changing how the internal branches share their output constraint and then allowing coherence across copies each improved the cost. The converse uses the actual products of a common hidden sign through every resolvent trial.

## Experiment

Start at vertex zero. Both vertices accept all eight letters $(j,a,c)$ with destination $j=0,1$ and signs $a,c=\pm1$. Write $b=(I+X/5)/2,d=2Z/5$. The command sends either predecessor $i$ to $j$. At any nonempty legal stop demand $j$ and
$$
 \sigma_{0,ac}=(b+ad)\otimes b,\qquad
 \sigma_{1,ac}=b\otimes(b+cd).
$$
The terminal channel receives no predecessor or command history. No output is released earlier. For each horizon each letter has one fixed reversible update. All persistent memory counts. The dimensions here describe the local information optimization. [HiddenQuantum](../capacity/HiddenQuantum.md) supplies the sequential implementation and converse, including the other charged registers. [Flow](../capacity/Flow.md) justifies exact output equations in this faithful single-state problem. The [classical balanced-flow law](../capacity/Transport.md) and penalty $I(I;A\mid J,Y)$ are unchanged.

## Results

| Part | Finding |
|---|---|
| [01 · Symmetry](01-primal.md) | An exact signed swap removes the exchange flag. A 16-dimensional witness costs strictly less than the previous 32-dimensional witness. |
| [02 · Converse](02-dual.md) | A shared Gram matrix retains products of hidden sign blocks. Polynomial integration gives a finite lower certificate valid for every auxiliary dimension. |
| [03 · Mixture](03-mixture.md) | A single marginal constraint across two different branches lowers the cost. A supporting matrix on the output space exists and must pass universal Gibbs tests. |
| [04 · Strongest interval](04-coupling.md) | A 48-dimensional coherent coupling beats the mixture. A free-output trial raises the lower bound. |
| [05 · Collective tests](05-parallel.md) | At $2^{48}$ simultaneous ports and trace error $2^{-32}$ the per-port cost is below 1.270434, versus above 1.270450 for one. A separate pure-state example retains a gap even along $9^{-n}$. |
| [06 · Records](06-records.md) | Conditional operator projection defect $2117/3125$. Explicit matched tests against hidden return, Blueprint memory and the entropy return. |

A matching supporting matrix would have to satisfy the trace-exponential inequality in 03 for every invariant density and support split, including coherent sums with different sign actions. No matrix is certified to do so at the best upper value. The previous [fixed nonfaithful obstruction and faithful family](../capacity/Words.md) remain distinct. Neither decides the optimal dimension here.

## Verification

From this directory run **bash verify.sh**. Set B to the pinned Obelisk executable as in [the integration replay](../replay.sh) and put Lean 4.36.0 on PATH. The replay used Python 3.12.14, NumPy 2.3.5, SciPy 1.17.0, SymPy 1.14.0 and python-flint 0.9.0. [Receipt](certificates/replay.log). To regenerate figures run **python3 -B render.py** with Python Playwright and Chromium. Toolchains are external. The HTML itself has no dependencies.

* For the strongest upper bound [coupled.py](coupled.py) and [audit48.py](audit48.py) use different solve, scaling and spectrum methods. [Intervals](certificates/coupled.json) · [inertia receipt](certificates/audit48.log).
* For the lower bound [dual.py](dual.py) uses the Jacobi recurrence, also checked by binomial expansion. [audit_dual.py](audit_dual.py) derives a power basis from Rodrigues' formula, integrates monomials and proves positivity using the coefficients of $\det(tI+T)$. The [primary](certificates/dual.json) and [independent](certificates/audit-dual.log) evaluations agree on the exact rational nats.
* For the [degree plot](certificates/degrees.json) set terms above degree $k$ to zero. On each row choose $s$ in multiples of $10^{-12}$ and verify positivity after adding $sI$ before support restriction, hence $sN^tN$ afterwards. This adds $sI$ to both $A$ and $\Lambda$, costing $5s\,\mathrm{Tr}(m)$ on that row. Every shift is paid. Convergence here means reaching the selected feasible trial.
* [Finite receipt](certificates/finite.log) covers eight Lean declarations. Only the envelope induction prints propext and Quot.sound. All eleven native judgments passed and each reversal failed alone. No new rule, sorry or added axiom. Operator and coding arguments are written proofs.

## Data

[Template](template.html) · [Builder](build.py) · [Matrices](data/experiment.json) · [Spectra](data/spectra.csv) · [Search](data/search.csv) · [Pure bound](data/parallel.csv). The controls enumerate 16 transitions. The displayed matrix entries are rounded. Trace distance in the search plot is the worst half trace norm of the numerical residual across eight signals. The final rational equations have zero error. Iterations are optimization steps.

The optional [search code](search/try.sh) runs in a fresh directory. Numerical paths depend on eigensolver conventions and line searches. Repeated splitting without off-diagonal terms was nearly flat. The four-sign search did not beat the one-sign certificate. The arithmetic verification requires only the committed inputs. The earlier six-history work remains separate.

The download includes the pinned Rust source projection from the existing replay. A clean independent build of that source reproduced all finite judgments and the certificate directory. The replay prints the local executable hash separately because debug builds contain build paths. The reference executable hash remains in the original log. All Lean and native source hashes and verdicts are compared.
