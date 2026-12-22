# Arena calculations for new inputs

This page describes the `problem_run` methods. Use [study_schema and study_run](studies.md) for the source programs. The [input index](study_inputs.tsv) includes each numerical field and function signature location.

The 72 arena job IDs select 19 data contracts in [input_arena.py](../src/obelisk_local/input_arena.py). Related papers and tests can use the same mathematical operation. Ask `problem_schema` for the exact ID and copy its example into `problem_run` after substituting your data. All indices are zero-based. In rational fields use integers or strings such as `"-2/3"`. Floating-point fields accept JSON numbers.

For example, this network has identical endpoint readings at time zero. The middle site receives mass at rates 1 and 3 from the two preparations.

```json
{
  "job": "arena_evaluate",
  "data": {
    "volume": [1,2,1],
    "conductance": [[0,1,0],[1,0,3],[0,3,0]],
    "read": [[1,0,1],[0,1,0]],
    "first": [1,0,0],
    "second": [0,0,1],
    "drive": [1,0,1],
    "fold": [0,1,0],
    "times": [0,0.5,1]
  }
}
```

The first derivative separates the preparations. Replacing both 3s by 1 gives a closed fold, one blind dimension and equal readings for all times. The tests check both cases.

## Heat and transport

- **arena_transport** accepts 2–5 bins on any registered host or a custom network of 1–32 sites. The latter requires positive volumes and a symmetric, nonnegative conductance matrix with zero diagonal. The amount generator has entries Cᵢⱼ / Vⱼ off the diagonal and zero column sums. Native `exchange` is the mirror coefficient in generator units. Native `contact` adds a symmetric jump across equal-volume diagonal halves. Check `site_order` before assigning coordinates to vectors. The default sensor pools the two coordinate readings on native hosts and reads every site of a custom network. Supply `read` for a different linear sensor. Optional `lift` must be a right inverse. The numerical divider uses the first two times and withholds the minimum entry for a condition number above the threshold. A stochastic interpretation needs normalized, nonnegative inputs. Use the exact discrete `dynamics` tool for a stochastic certificate.
- **arena_heat** uses the same network. `fold` gives one label per site and defaults to the identity. The response uses a temperature drive, volume-weighted equilibrium on connected components, derivative leakage on the supplied fold, Lanczos compression of the symmetric heat operator, a clock threshold and optional `other_drive` cross-response. The clock search covers the first 100 generator units. Supply `switched` with a second symmetric conductance matrix to compare switch orders. To use a continuum-style n² time scaling, multiply sample times by n². The equilibrium, rank and energy calculations are rational. The evolution and fitted model are numerical.
- **arena_intervals** takes an upper triangular matrix of signed endpoint amounts, computes all containment and cut readings and inverts the containment readings exactly.

## Algebraic certificates

**arena_spectral** accepts a square rational operator `matrix` and observation rows `read`. It computes an exact rank staircase, the polynomial of the unseen invariant subspace, nonzero spectral multiplicities and p-adic Newton slopes. `outer` selects as many independent sensor columns as there are rows for the sufficient Schur exclusion test. For a second sheet, supply `second` and optionally `second_read` with the same number of observation rows. The result includes the exact simultaneous blind kernel and Bézout identity for the two characteristic polynomials after removing the zero roots.

To vary strength, supply `perturbation` B. The evaluated matrix is A + g B, where `strength` is g. The certificate interpolates the selected stacked observation minor as a polynomial in g and checks its determinant at an extra point. An exceptional root zeroes that minor. Examine the full rank at that strength before concluding blindness. Use `minor_rows` to choose the witness explicitly. Use `extra_minors` for up to five additional row selections and their common polynomial factor. A constant nonzero gcd suffices for full rank everywhere. A common root can require checking other minors. Bounds are 12 states per matrix, 20 jointly and a summed derivative order of 144 across selected minors. Large rational denominators are refused.

### Specialized witnesses

- **arena_sheets** builds mass-weighted exterior and transposed interior sheets from two to four positive ring weights. Face weights default to neighboring arithmetic means. It evaluates the exact observation, spectral, joint, Bézout and outer Schur tests and checks the observed adjugate recurrence. The result includes maximum entry-wise adjugate gcd degrees. It returns mathematical data only.
- **arena_elimination** takes two to four affine rings as [constant, t coefficient] pairs and optional affine faces. It accepts two selected bins and an adjugate column. Alternatively, give `left`, `right` and optional `joint` as sparse polynomials. Each term is [λ power, t power, u power, coefficient]. The solver eliminates λ and reports sparse resultants. To isolate real parameter roots supply an increasing rational `interval` and, for a bivariate result, specialize with `fix_u`. Read the degree, zero, multiplicity and joint checks at each reported crossing. A resultant zero alone can reflect lost leading terms. For long sparse outputs, supply `offset` in increments of 32. Each request recomputes the full sparse result and returns its SHA-256 digest alongside the page. Compare digests when combining pages.
- **arena_even** accepts 4–16 cone bins, an optional nonnegative exchange rate and an optional coefficient for each of the n−1 apex and plaquette witnesses. It measures exact bond images, closure rank and the chosen linear combination. The boundary residual is for the canonical formula at n ≥ 5. A residual sign alone cannot establish the general-n elimination claim.

### Fold and heat certificates

| Method | Inputs and result |
|---|---|
| `arena_faces` | At 2–10 bins check the canonical heat stencil, diagonal sign and skew off-diagonals. Give one coefficient per face to evaluate its image. |
| `arena_residue` | Give 2–12 radial weights and an optional drive in triangular address order. Compare exact reciprocal and midpoint stencils. The Bessel recurrence check is a separate canonical calculation at a selected order through 96, modulo 65537. |
| `arena_capacity` | Give two volumes, a split share, relative tolerance and optional uncertainty bounds. The disconnected minimum includes the interior critical share when applicable. A reading tests interval membership. |
| `arena_path` | Supply distinct rational decay rates starting with zero, positive weights summing to one, and an endpoint mass. The exact Stieltjes path uses a unit clock multiplier. |
| `arena_radau` | Supply 2–16 equally spaced normalized returns (even count) and a known equilibrium as decimal strings. The samples are at k × `dt` starting at k = 1. Defaults are dt = 1/32, the left Gauss–Radau node `left` = 0.0009765625 in exponential coordinates and `clock_multiplier` = 16 in the fitted conservative generator. Check the numerical moment residual. Degenerate or inconsistent data can fail the fit. |
| `arena_uniform` | Supply two networks with nonnegative, nonzero drives. Choose a rational time step, tolerance and up to 512 steps. The two-sided bound on the largest normalized self-return gap covers all nonnegative times. It uses lower-rounded Poisson powers, a curvature bound between samples and monotonicity beyond the last time. The verdict can remain undetermined. |

## Write, reset and read back

- **arena_contact** takes an incidence array of internal modes by exterior channels. The exact contact is the Cayley transform of the skew incidence block. An optional orthogonal routing matrix acts after each contact. The exterior coordinates are cleared once after `write_ticks`. Supply `inputs` as launch rows or use the unit basis. `first` and `second` each select two rows. Coherent powers use the square of the summed amplitudes divided by two. Mixtures use the mean of squares. `quartet` selects four [tick, slot] rows for a projective comparison.
- **arena_walk** applies the original sparse scattering algorithm with a selected host, size, sector count, optional delays and four launch pairs. The first two and last two form the compared batches. A read is [return tick, sector, endpoint i, endpoint j] with i < j. The optional interventions clear [sector, pad] coordinates immediately after reset. Compare mesh sizes by making separate calls. The result includes exact second moments and the projective coincidence pattern. A cross ratio requires four distinct nonzero rays.
- **arena_band** takes squared pair distances and optional positive strip weights. Its incremental Gram is tested on every principal minor. A negative determinant gives a failure witness.

## Profiles and surface geometry

- **arena_surface** evaluates dipole and monopole integrals in both directions on a cone, cylinder and plane, for matched and uniform receivers. It also reports two tilted-wall image magnitudes. Supply physical positions and half-side. Change `backing` and `tilt` to evaluate candidate rivals. The quadrature order comparison is numerical.
- **arena_terminals** takes two private centers, one common center, two inward extents, a lobe width and ratios, an angular width and a physical pad size. The native mass and gradient matrices define the two-mode Galerkin generator. The response includes finite-duration drive/read pulse averaging through a squared sinc factor in the eigenbasis. Compare the cone and the optionally deformed flat geometry. Use separate calls to fit different geometries. Equal bulk overlap by itself does not imply matching dynamics or terminal readings.
- **arena_profiles** evaluates four endpoint-pair profiles with user-supplied squared slope and calibration. Ring energies are rational. Angular hat energies use Simpson integration.

## Interpretation

These are finite calculations on the submitted operators or geometry. A job ID is a cross-reference to its mathematical family. The source scripts also contain historical assertion suites, file generators, preselected grids, geometry-specific elimination and witness selection rules, real-root searches, interval enclosures, rival fitting and continuum extrapolation. Those exact campaigns and their saved evidence remain in `native_replay`. For example, a new two-sheet matrix gives a spectral calculation at its own entries. For symbolic elimination, supply the corresponding ring or polynomial data to `arena_elimination`. No call generates executable Lean or Wolfram source. The mesh walk uses finite site pads. It does not derive an outward-rounded continuum refinement bound. Numerical profile outputs give no symbolic proof of uniqueness or exact rival matching. The original observations and these scope distinctions matter when applying the results.
