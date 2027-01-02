# Core XXXIX — Direct charged-menu acquisition in twelve calls

## Exact improvement
Core XXXVIII proved that three independent chart-dependent placements suffice to remove the fundamental joint blind sector, and that eight clean coherent calls suffice if arbitrary coherent vectors within the repaired hyperplane are supplied. Core XXXIII proved an exact 14-call limit on the original 16 installed directions. Here we bridge these two results *without* allowing arbitrary vector input: the actual finite catalogue contains a repaired hyperplane supporting **at most 12 clean coherent shared calls** for every joint residue character, with each queried input itself an admissible charged grade. The unrestricted lower remains 8, so the exact optimum on this enriched direct menu is in [8,12]. This is a constructive universal upper, not an empirical estimate or a claim of optimality.

## Local algebra of the actual catalogue
On V=F₂¹⁶, define q=Q_E and the two quadratic differences f=Q_E+Q_U, g=eta_E+eta_U. Eligibility is q=1,f=g=0. The common radical H of the polar forms of f,g has dimension 12, basis (9,10,12,144,160,192,2304,2560,3072,36864,40960,49152). Both differences vanish on H itself, hence are constant on H-cosets. Its annihilator N=H^⊥ has basis (15,240,3840,61440). The restriction of the E polar form for q to H has rank 8 and radical R=span(15,240,3840,61440) in V. H is **not** the identical-placement space C of XXXVIII; the distinction matters.

Choose z=15 and D'=z^⊥. Both C and H lie in D'. On D'/H, the allowed difference-zero cosets are masks 0,2,4,8,10,12 in the N coordinates. All contain charged candidates: 1,920 in mask 0 and 2,048 in each other mask, totaling 12,160. The six masks span D'/H. The actual differing placements x=26876,6403,793 extend C to D' and are independently necessary in the XXXVIII sense. (This is a different repaired hyperplane from z=63.)

## Universal constructive proof
For arbitrary representatives a,b of the target pair of alternating Fourier characters (regarded as alternating forms on V*), set L₀=ker a(z,·)∩ker b(z,·). Then dim L₀≥14. Because Ann(R) has dimension12, choose w₁∈L₀ not annihilating R. Such w₁ lies outside N because R⊂H. Begin L=span(z,w₁). Extend L by two vectors, each simultaneously a- and b-orthogonal to all existing vectors and outside N+L. At the stages dim L=2,3, the relevant orthogonality subspace has dimension≥12,10 respectively, whereas N+L has dimension≤5,6. Thus both extensions exist. L is jointly isotropic of dimension4, contains z, and L∩N=span(z).

Let W=L^⊥. Then W⊂D', dim W=12, and W+H=D' since Ann(W+H)=L∩N. Therefore W₀=W∩H has dimension9. The nonvanishing of w₁ on R implies dim(W₀∩R)≤3. Project W₀ into H/R, which is symplectic of dimension8. Its image has dimension≥6, whose restriction of a nondegenerate alternating form has rank≥2·6−8=4. Hence the polar rank of q|W₀ is at least4.

Every affine hyperplane in any W₀-coset retains polar rank≥2 (restriction to codimension one reduces rank by at most two), so q assumes both 0 and 1 there. Consequently its q=1 points affinely span each such coset. For every allowed quotient mask in D'/H, surjectivity of W→D'/H supplies a W₀-coset, throughout which f=g=0. Its charged candidates affinely span that coset. Since the allowed quotient masks span, the full admissible charged set in W linearly spans W. Extract a 12-element independent subset of actual eligible grades.

The two Fourier characters vanish on L×L and therefore decompose into sums of wedges with shared first factors in this chosen basis of W. The exact character-preparation and phase-kickback construction of XXXI now uses 12 direct catalogue inputs. No noncatalogue direction is queried. The construction is finite Gaussian elimination plus catalogue enumeration. This proves 12 calls sufficient for *every* character, not only sampled instances.

## Composition and limits
- The chart-dependent placement theorem is an unobservability theorem; the present H is instead the common radical of signed eligibility differences. Conflating them would give an incorrect proof.
- The direct-menu contract still permits coherent superposition *of eligible labels* and requires clean vector-read phases. XXXII proves why uncontrolled input phase defeats that advantage. Twelve here counts ideal coherent calls, not pulses, transport, or physical resource tariffs.
- The constructive character compiler can select actual charged labels via binary elimination; XXXVII supplies a sign-clean native Boolean coordinate compiler, but no coherent quantum compilation from classical NAND is presumed.
- This combines fixed geometry, charge, signed orientation, non-invertible fusion residue, and the acquisition memory law, and improves the direct-input upper bound from 14 to 12 without assuming all linear combinations are valid contact grades.
- Remaining exact direct-menu lower and phase-clean laboratory execution are independent open obligations. No P vs NP conclusion, hardware result, Lean compilation, or general novelty claim.

## Exact replay
Run `node core39-direct-menu.js`. It checks the actual E/U matrices, both difference radicals, q restriction rank, all quotient counts, the three placements, and constructive elimination on 1,024 deterministic alternating-form pairs (including zero controls). In those tests the minimum restricted polar rank was 4, the minimum eligible pool was 1,408, and every selected basis had rank12. The all-character mathematical proof above, not these samples alone, establishes the upper bound.

Sources: XXIX `56e6006e43ebfbd24d79b2a7d1bfdde77d8e0326`; XXXI `5667b460aae1d7a5290808035694004ae292bf4a`; XXXIII `d79f52f7bfee70cc68f61492683dd611ccadbc60`; XXXVII `9de6a0f4bbcfc5c03bee7bf65d3cec97ddcc8e43`; XXXVIII `8cb5bec875bb20b30e8f8a2ec1abb307a3e0d5d0`.
