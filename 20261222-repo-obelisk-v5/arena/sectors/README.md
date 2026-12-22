# Sector hosts: apex exponents beyond m = 0, and the fold residual in sectors ½, 0, 3/2

Every arena host is axisymmetric and carries only the angular sector m = 0. This directory adds sector-m hosts (the meridian host plus the centrifugal term m²/r² on each sheet's own radius) and cones of other half-angles. It runs two experiments against a forecast frozen in commit `18db0b9`, before any experiment ran (the code was committed 5 min 52 s later, with a 242 s recorded run). [Forecast](forecast.md)

## Pass or fail

**Experiment 1, frozen procedure.**
- **Cone 45°: PASS, 6 of 6 rows.** Exterior and interior sheets, sectors 0, 1 and 2, all within 5% at 2048 bins, with F2 convergence, F3 discrimination and F4 ordering in angle also passing.
- **Rivals: 4 of 20 rows FAIL** their own 5% bands: open cylinder m = 0 (+13.5%) and m = 1 (+7.4%), and exterior m = 1 at 30° (+12.0%) and 40° (+5.1%).
- **Control 1B (ray family): PASS.**
- **F2: two rival rows are flagged "not converged"**, though their changes between 1024 and 2048 bins are below 1e−4.
- **The six cone rows are resolved on the equal-half diagonal**, the convention the forecast used. With integrated triangle volumes on the diagonal ([exponents_area.py](exponents_area.py), [exponents_area.txt](exponents_area.txt), added after review, not frozen):
  - every F1 verdict is unchanged, and no sector m ≥ 1 exponent moves by more than 3.0e−5 at 2048 bins;
  - **the 45° exterior m = 1 row fails F2**: its successive changes grow from 0.0000394 to 0.0000712;
  - the 50° exterior m = 1 row converges, and the 60° interior m = 0 row keeps its flag (sector 0 is identical on both conventions).

**Experiment 2, frozen procedure.**
- **The seats' claim about bulk rows: PASS.** At m = ½ the bulk residual falls like n⁻² with the forecast coefficient; at m = 0 and 3/2 it converges to the forecast nonzero limits within 0.2%.
- **Rough-data and boundary-core forecasts: PASS.**
- **One sub-forecast FAILS:** the bulk-all class grows like n², not n^1.5. My derivation took the maximum at a fixed physical distance from the axis, but it sits at fixed bin indices next to A.
- **FlatMeridian rival: PASS exactly.**

The four Experiment 1 failures are failures of the frozen **fit window**, not of the mesh. Under the frozen F2 rule, two rival rows are not converged on the equal-half diagonal, and the 45° exterior m = 1 row is not converged with integrated areas. A post-hoc two-exponent fit (labelled below) recovers every continuum exponent within 0.3% and, on the contaminated rows, also recovers the next exponent.

**Independent review.** A referee wrote a separate solver from the forecast before opening this directory's code. It reproduced all six 45° rows, the four F1 misses, the two F2 flags, all F3, F3′ and F4 verdicts and Control 1B, and found the integrated-area F2 failure above. [Review on PR #30](https://github.com/WILLxORxBILLY/obelisk-v5/pull/30#pullrequestreview-6200823219)

## Labels used below

- **Exact at a stated size:** rational arithmetic on the host.
- **Float:** double precision, one run.
- **Fitted:** an exponent from a least-squares fit to float data.
- Claims are tagged PROVED, COMPUTED (script and output file), READ (source) or MINE.

## The hosts ([hosts_sector.py](hosts_sector.py), output [hosts_sector.txt](hosts_sector.txt))

- **Sector m.** Add τ·m²·vol(s)/r̂(s)² to the stiffness diagonal, with r̂ = i + ½ the centre of the site's radius bin.
- **Innermost bin.** The axis bin uses r̂ = ½, its centre, and both diagonal halves use k + ½.
  - Why (PROVED, and **exact** in Fractions): with centre radii the radial stencil annihilates r̂^|m| at every bin, axis bin included, for m = 0, 1, 2, and not for m = 3.
  - Bessel check (COMPUTED, **float**): the lowest Neumann eigenvalue on the unit disk converges to (j′ₘ₁)² at order 2.00 for m = 0, 1, 3/2, 2, but only at order 1.00 for m = ½.
  - Local exponent of the discrete eigenfunction at bins 0, 1, 3, 7: 1.0000 and 2.0000 for m = 1, 2; 0.369, 0.437, 0.469, 0.484 for m = ½ (exact value 0.5).
  - So the integer sectors reproduce r^|m| at the axis, while sector ½ is resolved poorly next to the axis. A volume-averaged 1/r² would be infinite in the axis bin.
- **Slope.** τ = cot²α multiplies the radial links and the centrifugal term. The method is from b1-slope (READ: `~/Developer/obelisk-replay-archives/20261205-claude-research-team/team/b1-slope/slope_hosts.py`), re-derived here.
- **Exact checks at n ≤ 16** (COMPUTED, **exact**):
  - m = 0 with τ = 1 gives back Cone3D, Cone3DExactArea, FlatMeridian and MatchedCylinder exactly, with equal geometry hashes.
  - The scaled slope sector host equals an independent physical build for 30 combinations of m² and m_s².
  - The fast float builder matches the exact host to 2.2e−16.
  - On the interior sheet in sector 1, with equal halves, r(1−h) is annihilated exactly at every site except the base row, including the axis bin and the sealed diagonal halves. On the 30° host it fails on every diagonal site. This is the "2, exactly, only at 45°" entry of the continuum table, realized on the lattice.
  - With integrated triangle volumes the same polynomial leaves −1/(12n) on each diagonal site away from the base, in arena stiffness units. The equal-half identity therefore needs its area qualifier. [Sealed-apex certificates](../sealed_apex/check.py)
- **Continuum exponents** (COMPUTED, [continuum_exponents.txt](continuum_exponents.txt)). Shooting on the angular ODE, cross-checked with mpmath Ferrers functions to better than 1e−11. They reproduce every value in the lead's table and add the m = 0 slope values and the next exponents.

## Experiment 1: exponents as the radial setpoint approaches A ([exponents.py](exponents.py), [exponents.txt](exponents.txt))

**Setup.**
- The static response on one sealed sheet. The drive is a unit heat injection at the vertical setpoint P_v (diagonal bin n/2). For m = 0 the rim diagonal site is grounded as the matching sink.
- The read is the radial setpoint P_r (diagonal bin k) of the cells (k, n/2). Their radial setpoints approach A while P_v stays fixed.
- The fit is ν = 1 + slope of log|u_{k+1} − u_k| over k ∈ [n/32, n/8), at n = 64 … 2048.
- Why not cells shrinking along a ray (PROVED in the forecast): the Green function on the infinite cone is homogeneous of degree −1, so a ray family reads only the s⁻¹ singular part. Control 1B confirms this: local slopes −0.92 to −1.00 on the cone's exterior and interior sheets and on the cylinder, with no trace of ν (**float**).

**Frozen results at n = 2048** (**fitted**). Changes between 1024 and 2048 bins are at most 1.9e−3 (30° interior m = 0, exponent 6.8), below 7e−4 on every other row.

| Host, sheet, m | Continuum ν | Frozen fit | Error | F1 | Post hoc two-exponent ν₁ (ν₂ found / continuum) |
|---|---:|---:|---:|:-:|---|
| Cone 45° ext, 0 | 3.611785 | 3.6154 | +0.10% | PASS | 3.6115 (7.36 / 7.56) |
| Cone 45° int, 0 | 4.405329 | 4.4080 | +0.06% | PASS | 4.4047 |
| **Cone 45° ext, 1** | **0.721788** | 0.7432 | +2.97% | PASS | **0.7217** (3.780 / 3.773) |
| Cone 45° int, 1 | 2 | 2.0011 | +0.06% | PASS | 2.0000 |
| Cone 45° ext, 2 | 1.775613 | 1.8416 | +3.72% | PASS | 1.7758 (4.248 / 4.226) |
| Cone 45° int, 2 | 3.633239 | 3.6340 | +0.02% | PASS | 3.6332 |
| 30° ext, 1 | 0.817275 | 0.9154 | +12.0% | **FAIL** | 0.8179 (3.019 / 2.963) |
| 40° ext, 1 | 0.749494 | 0.7876 | +5.08% | **FAIL** | 0.7495 (3.446 / 3.424) |
| 50° ext, 1 | 0.698036 | 0.7085 | +1.50% | PASS (F2 flag) | 0.6980 |
| 60° ext, 1 | 0.661200 | 0.6624 | +0.18% | PASS | 0.6612 |
| 30°/40°/50°/60° int, 1 | 3.1196 / 2.2754 / 1.7834 / 1.4680 | 3.1196 / 2.2759 / 1.7855 / 1.4722 | ≤ 0.29% | PASS | all within 0.01% |
| 30°/40°/50°/60° ext, 0 | 2.6748 / 3.2300 / 4.0955 / 5.5674 | 2.7045 / 3.2377 / 4.0970 / 5.5672 | ≤ 1.11% | PASS | within 0.16% |
| 30°/40°/50°/60° int, 0 | 6.8354 / 5.0120 / 3.9207 / 3.1957 | 6.8349 / 5.0130 / 3.9263 / 3.2156 | ≤ 0.62% | PASS (60°: F2 flag) | within 0.27% |
| Open cylinder, 0 | 2 | 2.2704 | +13.5% | **FAIL** | 2.0022 (4.050 / 4) |
| Open cylinder, 1 | 1 | 1.0741 | +7.41% | **FAIL** | 1.0005 (3.049 / 3) |
| FlatMeridian ext and int, 0 | 4 | 4.0032 | +0.08% | PASS | 3.9997 |

**Reading the table.**
- F3 passes on all six cone rows. F3′ resolves the 40° and 50° values where forecast, and does not resolve them (as forecast) for exterior m = 1, 2: the frozen exterior m = 1 fit 0.7432 lies nearest the 40° value 0.7495.
- F4 passes: the fitted exponents are ordered in half-angle exactly as the continuum table says.
- **What would have resolved the four failures:** a better estimator, not a graded mesh. The post-hoc narrow window [n/64, n/32) alone brings them to +1.05% (30° ext m = 1), +0.21% (40° ext m = 1), +1.60% (cylinder m = 0) and +0.77% (cylinder m = 1). The local exponent at the start of the frozen window was already 0.7233 for the cone's exterior m = 1 at 2048 bins, against 0.7218 in the continuum.
- **Post hoc** ([exponents_posthoc.py](exponents_posthoc.py), [exponents_posthoc.txt](exponents_posthoc.txt); **fitted**, not frozen, written after reading the frozen results):
  - The two-exponent fit puts every ν₁ within 0.3% of its continuum value.
  - The third figure of a post-hoc error can depend on assembly. For the 30° interior m = 0 row the review reproduced −0.267% on this run's trace and −0.240% on its own independent assembly, and −0.359% on that assembly with τ evaluated as cot²(π/6) in floating point. This run also used τ = 3 exactly, so the first difference comes from assembly. The post-hoc fits are not gated. All three fits sit at the minimum allowed exponent gap of 0.2.
  - Wherever the contamination coefficient |C| ≥ 1, it also recovers the next exponent within 3.1%.
  - Under that estimator the 45° exterior m = 1 value 0.7217 is separated from the 40° and 50° hosts' own fitted values 0.7495 and 0.6980.
- **Resolution reached:** 2048 uniform bins, with the closest read 64 bins from A. Uniform meshes suffice at this size; the separated angular ODE (continuum_exponents.py) is the direct check.

**What this establishes (MINE, from COMPUTED results).**
- A sector-1 host sees the apex structure that the axisymmetric hosts cannot carry. In sector 1 the open cylinder (half-space at A) gives one exponent, 1.
- The cone splits it: 0.72 on the exterior and 2 on the interior. The exterior field vanishes more slowly than linearly at A, so its gradient grows like ρ^−0.28. The interior's leading m = 1 field is the polynomial r(1−h).
- Both numbers move with the half-angle. Exterior m = 1: 0.817, 0.749, 0.722, 0.698, 0.661 from 30° to 60°. Interior m = 1: 3.12, 2.28, 2, 1.78, 1.47.
- Only the interior value 2 is special to 45°: it is an exact polynomial harmonic there. The exterior 0.722 is generic in the slope family.
- Strongest rivals:
  - For "0.72 is visible": the 40° and 50° cones, separated only post hoc.
  - For "the cone differs from flat in sector 0": FlatMeridian. Its 4.0032 against the cone's 3.6154 and 4.4080 is separated in the frozen run.
  - For "the cone differs from the cylinder in sector 1": the open cylinder, 1.0741 against 0.7432 frozen and 1.0005 against 0.7217 post hoc.

## Experiment 2: the weighted fold residual ([fold_residual.py](fold_residual.py), [fold_residual.txt](fold_residual.txt))

**Definition.**
- Rogers–Pitman intertwining with the amplitude split, as specified in seat-06 §3 T1 and seat-12 §3 (READ). Λ(p,·) = α δ_E + (1−α) δ_I with β = (1−α)/α = √(vol_I/vol_E).
- R = L_E D_β − D_β L_I, which is zero iff the fold is Markov from Λ-initial laws.
- ε(h) = n² D_α R h, which equals −n²ΛLf on ker Λ.
- Continuum value (PROVED by expansion): R h = β(m² − ¼)(1/x² − 1/y²) h. It agrees with both seats up to their ½Δ normalization.
- Hosts: sealed Cone3D sector hosts, m ∈ {0, ½, 3/2}, n = 16 … 2048. All results are **float** unless marked exact.

**Results.**

| Rows (h ≡ 1 unless stated) | m = 0 | m = ½ | m = 3/2 | Forecast |
|---|---|---|---|---|
| Bulk core, max\|ε\| at 2048 | 5.2028 (ref. 5.2130) | 2.708e−5; n² × max = 113.6 (ref. 114.0); slope −1.983 | 41.622 (ref. 41.704) | E2.1, E2.2 PASS |
| Bulk core, h₂ = cos πx cos πy | 3.6555 | slope −1.984 | 29.244 | PASS |
| Bulk core, ratio ε(3/2)/ε(0) | | | −8.0000 on every row | PASS |
| Bulk core, checkerboard h₃ / row ℓ¹ | 5.2028 / 8.2576 | **10.406 / 13.207** | 52.028 / 53.849 | E2.3 PASS |
| Γ core, exponent | 1.0021 | 1.0021 | 1.0021 | PASS (identical across m) |
| Apex plane / axis core, exponent | 1.5225 | 1.5225 | 1.5225 | PASS |
| Outer wall / base core, exponent | 1.0002 | 0.9998 | 0.9965 | PASS |
| Bulk-all, exponent | 2.0000 | 2.0000 | 2.0000 | **FAIL** (forecast 1.5) |
| FlatMeridian | R = 0, every row, every n | | | E2.5 PASS (**exact** at n = 4, 8, 16) |

**Findings.**
- **The seats' bulk claim holds on the finite host** (**float**). At m = ½ the bulk-core residual vanishes like n⁻² for smooth data. At m = 0 and 3/2 it converges to the continuum inverse-square difference.
- **It does not hold for lattice-scale data** (**float**, forecast E2.3). R is an O(1) stencil whose row sums cancel at m = ½; its entries do not. A checkerboard pattern sees a residual of 10.4 at m = ½, twice the m = 0 value.
- **It does not hold on any boundary.**
  - The Γ residual grows like n and is identical in every sector. PROVED: the two diagonal halves share r̂, so both generators carry the same centrifugal term −m²/r̂² there and it cancels, whatever β is.
  - The Γ-core coefficient 4n holds with equal halves. With integrated triangle volumes the independent review computed the diagonal-core constant residual at 2048 bins as 5454.24, against 8184.01 with equal halves, a ratio of about 2/3. The exponent, which E2.4 grades, is unchanged.
  - The apex plane / axis rows grow like n^1.5, from the √x split singularity. The outer wall rows grow like n.
  - The bulk-all maximum sits at address (1, 4) for m = 0 and 3/2, and (1, 3) for m = ½, with max/n² equal to 0.0435, 0.0075 and 0.282 at 256 and 2048 bins alike (COMPUTED, exponents_posthoc.txt).
- **Strongest rival: FlatMeridian.** Its fold is exactly Markov with equal shares on every row (**exact** in Fractions at n = 4, 8, 16; float zero at every n).
  - By √r conjugation, sector ½ is the flat Laplacian in the bulk (READ: seat-06 §5). So the m = ½ result reproduces the flat slice rather than marking the cone. Nothing in the bulk result is conical.
  - The cone enters only through the boundary rows. Those rows keep memory at every m on this sealed host.
- **Deviation.** Seat-06 asked for a transparent Γ and a held plane through A. This job's sealed hosts were used. Bulk rows contain no boundary link, so the bulk result is unaffected; the boundary results are specific to the sealed host.

## What instrument these results assume

- **A sector-selective ring drive.** Experiment 1 writes and reads one chosen angular sector m: the drive and the read carry the profile cos mφ around the ring through each setpoint, and the fit uses many diagonal sites. A uniform ring has zero overlap with every sector m ≠ 0, so a sector-1 measurement needs a calibrated angular drive and an angular readout.
- **Same-generator point pads.** A follow-up sums the angular sectors for an ideal point source and point receiver. At 2048 bins the 45° exterior fit is about 0.746 in both area conventions, closer to the 40° reference, while the interior fits 2.005 and resolves the two neighboring reference angles. Physical realization of the ideal point contacts remains open. The four-pad pairing contrast was given the same held-out protocol in [#51's follow-up](../apex_pairing/heldout/README.md). [Point-pad forecast and readings](point-pads.md)
- **Sector 0 needs no angular selectivity**, because a uniform ring is sector 0. The frozen sector-0 separation of the cone from FlatMeridian (3.6154 and 4.4080 against 4.0032) provides a separate uniform-ring benchmark. The protocol uses a family of cells approaching A and a grounded rim.
- So the sector m ≥ 1 exponents and their rival comparisons are a numerical benchmark for a sector-selective instrument. They do not yet show that a cell can read the apex.

## Open

- Whether a cell can access sector m ≠ 0 at all through its two point setpoints. A point setpoint is a ring in the axisymmetric hosts. A sector-1 drive needs an angular profile cos φ around the ring.
- Whether seat-06's boundary laws (transparent Γ, held plane) make the m = ½ boundary rows vanish.
- Why the coefficient of the next exponent is large (C ≈ 1.9 to 3.2) on every exterior m ≥ 1 row, and 8.1 on the open cylinder at m = 0. MINE: drive and read both sit on Γ, where every Neumann mode has its largest values.
- The F2 rule flagged two plateaued rows on equal halves, and the 45° exterior m = 1 row with integrated areas, whose last change is 7.1e−5. A tolerance-based convergence rule would not flag them; the rule stays frozen.

## Replay

Python 3 with NumPy and SciPy (mpmath for the continuum cross-check), from this directory:

The gate runs `check.py` (standard library: exact stencil and diagonal volumes, and the frozen verdicts including the expected failures). `check --deep` runs `replay.py`, which reruns `hosts_sector.py`, `fold_reference.py`, `exponents.py`, `exponents_area.py` and `fold_residual.py` and compares every line with its committed output. The continuum table and the post-hoc fits are replayed by hand.

```sh
python -I -B check.py               # fast gate check, standard library only
python -I -B replay.py              # deep replay against the frozen outputs, about 8 minutes
python -I -B hosts_sector.py        # exact construction checks, < 1 s
python -I -B continuum_exponents.py # continuum exponents, a few minutes
python -I -B fold_reference.py      # Experiment 2 reference limits
python -I -B exponents.py           # Experiment 1, about 4 minutes, a few GB at n = 2048
python -I -B fold_residual.py       # Experiment 2, about 1 minute
python -I -B exponents_posthoc.py   # post hoc, about 4 minutes
python -I -B exponents_area.py      # integrated-area diagonal, added after review, about 2 minutes
```

Commits:
- `18db0b9`: forecast, hosts and references.
- `5973bc1`: experiment code.
- `794cfb4`: frozen results.
- Post hoc and this README follow.
- After the independent review: the integrated-area rerun, the gate check and the deep replay.
