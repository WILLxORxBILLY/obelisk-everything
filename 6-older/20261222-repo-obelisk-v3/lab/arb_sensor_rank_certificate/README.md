# Certified observation ranks for Theorem R4 (8-cell ring)

Status: `explore` (a proof certificate; no data, no fitted parameters, no replay). Code: [`run.py`](run.py). Numbers: [`results.json`](results.json). It checks the rank table under Theorem R4 in [`theory/dynamics/reciprocal-observer.md`](../../theory/dynamics/reciprocal-observer.md) §2.

**Why.** The ranks 10, 10, 14 and 16 rested on a hand argument plus a floating-point SVD that counts singular values above a tolerance ([`test_reciprocal.py`](../../engine/coherent_bridge/test_reciprocal.py)). A float SVD with a cut-off is evidence, not a proof. Here each rank is pinned by two bounds that meet.

**Setup.** This is the same system as the engine test.
- `G` is the 8-cell ring Gram matrix: `1` on the diagonal, `c = 1/4` to each neighbour.
- Readings are `Re((S e^{−isωS} a)_j)` with `S = √G`, over the 16 real dimensions of `a`.
- `ω = 1`, at stages `s = 1, …, 12`.

## How each bound is proved

**Upper bound (exact; no floating point).** Take any real eigenvector `w` of `G` that is zero on every sensor. Then `a = w` and `a = iw` both give zero readings at every stage and every `ω`. The reason: `G w = λw` implies `f(G) w = f(λ) w` for every function `f`, so each reading is `f(λ)·w_j = 0`.

The ring's eigenvectors are cosine and sine harmonics with entries in `ℚ(√2)`. The script works exactly in `ℚ(√2)` (pairs of fractions) and does three things:
- finds the eigenvectors that vanish on the sensors;
- checks `G w = λw` exactly;
- checks the five harmonic eigenvalues `1 + ½cos(πk/4)` are pairwise distinct, so the vectors it finds are independent.

So `rank ≤ 16 − 2 × (number of such vectors)`.

**Lower bound (interval arithmetic: python-flint 0.9.0 / Arb, 200 bits).** The readings are computed as guaranteed enclosures from the exact spectral form `Σ_k √λ_k e^{−isω√λ_k} P_k`, where the `P_k` are the DFT projectors. For the chosen rows `R`, the enclosure of `det(R Rᵀ)` excludes zero. Those rows are therefore independent, which proves `rank ≥` the number of rows.

Which rows to use is picked by floating-point Gram–Schmidt. That choice only has to be good; the Arb determinant is what certifies it.

## Findings

| sensors | blind harmonics (exact) | upper | `det(R Rᵀ)` (Arb) | lower | rank |
|---|---|---|---|---|---|
| `{0}` | sine `k = 1, 2, 3` | 10 | `5.374e-20 ± 5e-69` | 10 | **10, certified** |
| `{0, 4}` | sine `k = 1, 2, 3` | 10 | `4.532e-4 ± 7e-59` | 10 | **10, certified** |
| `{0, 2}` | sine `k = 2` | 14 | `4.014e-14 ± 3e-66` | 14 | **14, certified** |
| `{0, 1}` | none | 16 | `2.098e-21 ± 2e-72` | 16 | **16, certified** |

All four ranks in the theory table are now proved. The engine's float `observation_rank` gave the same values on the same stages when this was built. The script does not import it, because the lab gate counts any import of `reciprocal.py` as building an Obelisk arm, and this certificate builds none. Two of the determinants are small (`1e-20`, `1e-21`), but their enclosures are about fifty orders of magnitude narrower still.

**One clarification for the theory.** The `{0, 2}` rank of 14 is not an instance of R4 as stated. No symmetry of the ring fixes both cell 0 and cell 2. The blind direction comes from the more general mechanism the upper bound uses: an eigenvector of `G` that happens to vanish on every sensor. R4's `σ`-odd directions are a special case of this. The theory table already gives the right reason ("one sine mode vanishes at both"); this certificate makes the general mechanism explicit.

**Scope.**
- This is the 8-cell ring with `c = 1/4` only.
- The upper bound holds for every stage and every `ω`. The lower bound is shown at `ω = 1` and stages 1–12; adding more stages can only keep or raise a rank, and the upper bound caps it.
- Theorem R4 itself, for a general `G`, is still a hand proof.
- Not attempted here: the `~3e-3` cylinder residual (audit Proposition 9). It is the minimum of an optimisation over height maps, so a proved lower bound needs an argument over every height map, not interval arithmetic on fixed numbers.

**Run.** `python-flint` is installed in the gitignored `.venv` (`uv pip install --python .venv/bin/python python-flint`), then:

```sh
PYTHONPATH=. .venv/bin/python lab/arb_sensor_rank_certificate/run.py
```

It takes under a second.
