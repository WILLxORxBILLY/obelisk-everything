# Noisy Constitutive Memory Diagnostic

Status: `explore`. This is a bounded mechanism diagnostic on the native engine, not a benchmark: no data, no held-out scoring, no replay. Theory and claims are in [`theory/dynamics/noisy-memory-contract.md`](../../theory/dynamics/noisy-memory-contract.md). Code: [`run.py`](run.py). Numbers: [`results.json`](results.json).

```bash
PYTHONPATH=. .venv/bin/python lab/noisy_memory_diagnostic/run.py
```

It takes about 2 minutes and is fully seeded (`20261122`).

**Setup (predetermined).**
- **Cells and pair:** four native cells, one native pair `(0, 1)` (`γ = 0.257`), `k₀ = 1.8`, `α = 1`, `κ = 0.543`.
- **Hamiltonian:** `H = 0.3 L_norm + i 0.4 J_θ` (antisymmetric mode), with `‖[H, T]‖ = 0.75`.
- **Noise:** `ProcessNoise.distributed(q)`, `q ∈ {0, 0.01, 0.04, 0.3}`. The analysis also uses `q = 100`.
- **Centerings:** none; fixed background `R_bg = C_∞(−1)`; stationary noise.

**Two models, kept apart.**
- **Engine:** `ConstitutiveMemorySystem` moves `z` from the moment `R`. Here this is model B, deterministic under the fixed inputs. The only reading is the final classical read, taken at its predicted value. With readings drawn at random it would be model C, which is random across records.
- **Sample paths:** `noisy_memory.MicroscopicMemoryPath` moves `z` from the realized coactivity on the same native operators (model A). There are 12 seeded paths per arm.

**Protocol.** Each step that is not passive evolution is a declared, logged intervention.
1. Re-preparation to the stationary law at `z = −1`.
2. Clamp `(1.2, 1.2)` for 6 (the reference arm uses `(0, 0)`), then settle for 6.
3. Re-preparation to the stationary law of the intended well. The mismatch just before it is recorded.
4. Passive retention for 20. The certificates cover this interval.
5. Common re-preparation to the stationary law at `z = −1`.
6. Dual probe `ε = 0.5`, `t_read = 0.7`, classical read of `b_f`.

## Results

| `q` | engine `z` after retention, written / ref (none · fixed · stationary) | engine contrast | model-A certificate, write / erase (fixed · stationary) | model A: writes held; switches seen |
|---|---|---|---|---|
| 0 | 1.0000 / −1.0000 in all three | 0.1409 | deterministic no switch (field ≡ 0, reference 0) | A = engine exactly |
| 0.01 | 1.0008 / −0.9999 · 1.0008 / −1.0000 · **1.0000 / −1.0000** | 0.1409 | 4.6e-21 / 1.5e-39 · 4.5e-21 / 2.5e-39 | 12/12; 0 |
| 0.04 | 1.0034 / −0.9997 · 1.0031 / −1.0000 · **1.0000 / −1.0000** | 0.141 | 4.3e-3 / 8.7e-7 · 4.2e-3 / 1.3e-6 | 12/12; 0 |
| 0.3 | 1.0240 / −0.9979 · 1.0222 / −1.0000 · **1.0000 / −1.0000** | 0.141 | **uninformative** (1) | 12/12; 0 |

**Further results.**
- **Moment-model stability at `z = −1`, `q = 100`.**
  - Fixed reference: `F′(−1) = +0.303`, Jacobian max Re `+0.188`. The fixed reference makes the declared left state unstable.
  - Stationary reference: `F′(−1) = −2.000`, Jacobian max Re `−1.009` (numerically stable here; the sufficient criterion holds, `4.30 > 3.82`).
  - Stationary centering is **not** stable in general. The 2 × 2 counterexample in `results.json` (`stationary_centering_counterexample`) has eigenvalues `0.92870 ± 1.70521i` at an exact equilibrium.
- **After a write with only a mean reset** (no re-preparation), the model-A certificate is `initial_moment_unavailable` for `q > 0`.
- **Native write-but-not-erase.** The noise source runs along `b_e + b_f`, `H = 0`, at rate 2.0. From `−1`, 12/12 paths crossed `0`. From `+1`, 0/12 did, and `min z = 1.000`. The certificate calls erasure `pathwise_impossible`. With the noncommuting `H` the accessible dimension becomes 4.
- **Step size.**
  - Engine `dt = 0.02 → 0.01`: contrast and `z` change by `≤ 2.1e-7`.
  - Model A, coupled paths on the same increments: `|Δz| ≤ 6.5e-3`, sign agreement 4/4.

Zero observed switches are counts from 12 seeded paths, not probabilities. Only the certificates bound probabilities, and only under their stated assumptions.
