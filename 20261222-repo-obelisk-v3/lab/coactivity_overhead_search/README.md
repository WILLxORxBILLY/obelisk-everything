# Coactivity overhead search

Random-restart maximization of the sampling overhead `𝓛(g)` of sum/difference coactivity reconstruction, at fixed `(g/k₀, h/k₀, ν/c)`. It supplies the numerical statements in [`theory/acquisition/coactivity-overhead-bound.md`](../../theory/acquisition/coactivity-overhead-bound.md). No data, no Obelisk arm, no replay: this is a search over the declared matrix class.

Run: `.venv/bin/python lab/coactivity_overhead_search/run.py` (under a minute; seeded; writes `results.json`).

A search gives lower bounds on a supremum. A value above the two-mode law refutes that law as a dimension-free bound. A value equal to it is evidence only.

## `g = 0`: best `𝓛(0) / (1 + η²)` found

| `η = h/k₀` | 3 modes | 4 modes | 6 modes | proved upper bound `U/(1+η²)` |
|---|---|---|---|---|
| 1.0 | 1.000000 | 1.000000 | 1.000000 | 1.620 |
| 2.0 | 1.000000 | 1.000000 | 1.000000 | 1.514 |
| 2.5 | 1.000000 | 1.000000 | 1.000000 | 1.495 |
| 2.8 | 1.000000 | 1.000000 | 1.000000 | 1.487 |
| 2.9 | 1.000000 | 1.000000 | 1.000046 | 1.485 |
| 3.2 | 1.001099 | 1.000000 | 1.001099 | 1.481 |
| 5.0 | 1.019948 | 1.019948 | 1.021954 | 1.467 |
| 10.0 | 1.067825 | 1.089208 | 1.097401 | 1.460 |
| 30.0 | 1.123820 | 1.178156 | 1.226023 | 1.457 |

The two-mode value is never exceeded up to `η = 2.8` and is exceeded from `η = 2.9` on. The predicted threshold is `2√2 ≈ 2.828`. A cell showing `1.000000` above the threshold is a restart that stayed at the two-mode optimum, not a bound.

## `g ≠ 0`, four modes

On the grid `g/k₀ ∈ {0.3, 0.6, 0.9}`, `η ∈ {0.3, 1, 3}`, `ν/c ∈ {0.01, 1, 100}`, the best value equals the two-mode law in 23 of 27 cells. The four exceptions all have `ν/c ≥ 1` and `g/k₀ ≥ 0.6`. The largest excess is the factor `1.071` at `(0.9, 0.3, 100)`, where the search lands on the soft-mode ancilla family (`4.33527`).

## Verdict

MIXED. The two-mode law is not the dimension-free supremum of the contrast-only overhead. It is the numerical supremum at `g = 0` for `h ≤ 2√2 k₀` and on most of the `g ≠ 0` grid. The large-gap contrast-only coefficient is `c_∞ ≈ 1.457`. Keeping the total changes that leading worst-case coefficient to `1` and leaves a quadratic cost, `lim (R*(η) − η²) = 2` ([`full-pair-ceiling.md`](../../theory/acquisition/full-pair-ceiling.md)). This search does not score that ratio.
