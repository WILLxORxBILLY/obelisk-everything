# New inputs for the 38 research jobs

This page describes the `problem_run` methods. Use [study_schema and study_run](studies.md) for the source programs. The [input index](study_inputs.tsv) includes each numerical field and function signature location.

Call `problem_schema` with a job ID for its closed JSON schema and example. Pass the example's `job` and your replacement `data` to `problem_run`. Several historical scripts used the same calculation with different datasets. Their IDs share a method where the input represents those choices directly. The methods compute individual instances. Archived campaigns, proofs, exhaustive tables and their control results belong to the original replays.

## Quaternion twists and resolutions

Use the `abelian_blind_twist_` prefix. Q8 elements 0–7 are 1, i, j, k and their negatives. Bit 3 adds the C2 coordinate a. Bit 4 adds the swap. Words are cup products added modulo two. Use an empty list for zero.

- `partition`, `q8xz2`, `state_space` take length-four words in x,y,a and an optional lens order. They compute homomorphisms, centralizer averages and conjugacy orbits. Each orbit row gives the images of i and j, image order, centralizer order and average. The three pairing bits use the Q8 cycle crossed with a and the two abelian probes i and j crossed with the C2 cycle. Try `{"words":["xxya"],"directions":["xaaa","yaaa"]}`.
- `swap_partition` and `swap_coset` use s,a,y for swap, C2 and x+y. The additional terms omega, iso and osi use the source extension cocycle cup a, s cup that cocycle and that cocycle cup s respectively. For either group, add up to 32 directions. Mask bits select the indicated zero-based direction indices. Above six directions the result uses a basis of the detected span, limited to rank ten.
- `boundaries` and `set_boundaries` use beta and eta of lengths three and two in x,y. They report the endomorphism, character, twisted and connected-sum counts. Across these seven jobs, `cycle` accepts closed signed integral Q8 bar chains as [coefficient,g,h,k]. The default is the source fundamental cycle.
- `comparison_certificate`, `comparison_sha_exact` and `resolution_q8res` compute the periodic Q8 × C2 resolution comparison at degrees 2–4. Use sparse `bar_values` rows [value,g1,…,gd] to override the cup sum, or supply 5, 6 or 7 resolution values respectively. The default modulus is two. Cup sums use half the modulus. Use `probes` for individual tuples or `chain` for signed pairings. An optional `subgroup` checks the transferred resolution cochain on every tuple, with subgroup order raised to d+1 capped at 32768. Returned values follow Cartesian product order. Cocycle tests alone do not establish Sha membership or certify arbitrary bar input.
- `resolution_res` takes a multiplication table with identity zero and degree 1–3. It checks the group axioms then generates an integral resolution, capped at order 16, 112 translated generators per stage and 512-bit elimination coefficients.

## Code boundaries

Use `code_boundaries_` with Z4 generator words of length four or eight, first half followed by second half. `replay` computes span, self-duality, oddness, block-monomial orbit size and optional NS intersection and signed Ramond overlap with `against`. The following tests require odd self-dual codes.

- `n4_test` checks chiral support matchings and SU(2) currents. `n4_closure` runs the singular OPE for the source supercurrent on each pair at tolerance 1e-9. Block numbers start at one and root coordinates at zero.
- `witten_index` computes the shifted signed numerator through weight three in each variable. Each row gives the two exponents in sixteenths and the coefficient. `witten_index_exact` also checks proportionality by symbolic reduction modulo the source Jacobi relations. A nonzero remainder is inconclusive beyond those relations. Try `{"generators":["0011","1302"]}`.

## Causal and essential classes

`causal_boundary_rigidity_check` accepts commuting stabilizer bytes, high and low nibbles representing left and right two-qubit ZZXX labels. It searches all 4489 pairs of local spaces. Independent options check Bell-coordinate logical generators, qutrit Weyl shifts [a,b] and mixtures weighted in (00,01,10,11) order. Pairing equality is exact. Singleton partial transpose spectra are numerical. `causal_boundary_rigidity_petersen` accepts any simple connected cubic graph with 4–12 consecutively numbered vertices starting at zero. It checks odd cuts and stops at the first three-copy completion or fails at 180000 visits.

`essential_classes_essential` accepts homogeneous exponent rows over F2 and optional hyperplane normals. Kernel dimension refers to restriction of the Sq1 image. `essential_classes_klein` restricts a square binary bilinear form to two independent bit masks and verifies a detecting cycle or primitive.

## Level spaces and Bethe products

`l_gct_086_level_spaces_086_check` expands all subpermanent sums exactly on an integer matrix span. `l_gct_086_sqrt2_45_bethe_check` computes products for nonnegative integer 2×2 blocks. `l_gct_086_search_ls5_analyse` samples tangent and extension dimensions for 4×4 bases. Interpret them only near a level space.

The other seven search IDs use the same damped least-squares solver. Supply up to three blocks of independent sum-zero rows forming base + X times directions. Flatten each matrix in row-major order using real entries or [real,imaginary] pairs. Choose arbitrary rectangular shapes from 2×2 through 4×4 and up to six base rows. Use `trials` for a campaign, `rotate` for unitary chart changes and `initial` for recharting a supplied start or end basis. For `gauge_free` supply two blocks with the first directions repeated at the end of the second. Limits are eight trials and 180 total steps. Numerical hits use a sampled residual below 1e-6 and normalized minimum singular value above 1e-4. They provide candidates for further checking.

## Cones and six-record cutoffs

`cone_lattice_square`, `hex` and `deficit_recheck` use a positive rational squared slope [p,q] at most 16 and heights 200–20000. Fits start at one tenth of the height. Use stride 250 for the historical recheck spacing or the default one for every height. `sieve` accepts a real Dirichlet power and partial-sum limit.

`record_cutoffs_six_simplex` and `local` take n cube responses of width n−1 and positive weights for 2–6 records. Enter scalars as integers or [a,b,c] for (a+b√3)/c. Supply multipliers in saturated row-major order and optional active minor row indices. `signs` and `sharp` classify five negative sets at the supplied threshold in hundred-thousandths (1–100000), check the scalar inequalities and moment grid, and cut a weight polytope. The historical 0.735 classifier is reported separately. A breakdown of a bound at a new threshold leaves the corresponding conclusion open. Three-element sets must contain zero. Optional edge weights follow lexicographic pair order. Vertex tests cover the supplied pattern and weights only.
