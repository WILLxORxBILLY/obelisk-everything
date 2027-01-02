# Core XLV — Complete returned-expression phase control from the finite charged catalogue

## Result
XLIV derived 4,096 and 1,024 internal phase-control actions using only individually isometric native pairs. Removing that *extra* restriction, but retaining actual signed charge eligibility and the pure Markov expression quotient, gives **all 2¹⁴=16,384 phase characters** on each repaired returning expression. Each uses at most four charged doubled-comparison transvection attempts. These are genuine catalogue words, not supplied arbitrary phase functions.

The two implementations are equivalent on the returned expression and its phase control, but sharply differ on non-returning contexts. This gives a precise boundary of composition across charts.

## Construction
D=z^⊥ with z=15 or 63, v=B_E^{-1}z=B_U^{-1}z. The actual full admitted menu S_D has 12,160 or 9,088 labels. In both cases v is neutral, S_D is invariant under translation by v, and every s∈S_D yields the two-act word with s,s+v from XLIII. For each chart separately define

    G_s^R(u)=u+(u·v)ℓ_s^R + [(u·s)+Q_R(s)(u·v)]z.

For s∈D, q_R descends to D/span(v) since v is neutral and radical there. Thus the XLIV quadratic cancellation proves G_s^R G_t^R=G_{s+t}^R on all raw profiles, regardless of whether s,t are charged. For charged s the map is exactly the two-act paired word. This time q_E and q_U may differ on neutral composite controls: each is derived by its own polarization law, not assumed identical. The same charged word derives both maps. Kernel of each representation is precisely span(v), by evaluating the returned sector u·v=0. The joint group on the two charts is consequently D/span(v), dimension14.

## Exact two-pair compiler
Let f be the indicator of S_D on F₂¹⁶. Then the number of ordered charged decompositions of t is (f*f)(t)=the unnormalized integer Walsh transform of Walsh(f)^2 divided by 65536. The replay implements exactly this convolution, verifying integrality and every t∈D/span(v). The count is at least3968 for every nonzero control in the 15-repair and at least1920 in the 63-repair (raw ordered decompositions). Hence for every noncharged nonzero t choose an actual s with s,s+t∈S_D and synthesize G_t=G_sG_{s+t}. All issued axes belong to the common signed charged catalogue. The exact paired-word length within this library is:

| z | all control classes | one pair (2 acts) | two pairs (4 acts) | identity |
|---:|---:|---:|---:|---:|
|15|16384|6080|10303|1|
|63|16384|4544|11839|1|

This is an exact finite constructive classification. It does not lower-bound arbitrary native pulse implementations beyond the specified paired-word library or grant free physical source access.

## Context-dependent chart concordance
For the shared word with label s, chart difference is exactly

    G_s^E(u)+G_s^U(u)=(u·v)[ℓ_s^E+ℓ_s^U+(Q_E(s)+Q_U(s))z].

On the entire returned sector u·v=0 the difference vanishes, including the invisible reference. Elsewhere the bracket determines whether full state agrees, only expression agrees, or expression itself differs. Complete enumeration of the 16,384 controls gives:

| z | full E/U action identical | different only in invisible reference | different visible expression away from return sector |
|---:|---:|---:|---:|
|15|2048|2048|12288|
|63|1024|0|15360|

The visible difference span away from the return sector has rank2 and rank4 respectively. These classifications concern actual maps rather than passive label changes. The metric-preserving group of XLIV is exactly the common-expression-safe subprogram in all contexts for each repair (4096 and 1024 actions). This is an exact contextual boundary: extending phase control to completeness on the returned sector costs chart-independence elsewhere.

## Connection to entropy, quantum memory, and substrate
The returned expression quotient A/span(z), A={u:u·v=0}, has dimension14. D/span(v) is its full dual. Thus the earlier paired-control construction now supplies **every** character (-1)^(u·s) of the returned expression, with no missing character, under the explicit coherent permutation lift and X-odd hidden reference. The uniform coherent expression state gives an orthonormal character basis of 16,384 states. The same expression history under X-even reference gives no phase distinction. A single two-state reference supplies the sign action, while fourteen independent binary control parameters specify a complete family of phase transformations; this is a concrete critical-binary-exponential realization, not an identification of reference size with phase-action count.

This closes a native discrete character-generation step needed by coherent acquisition, quantum babbling/read selection, and hidden return. It does NOT by itself install a phase-clean physical oracle, implement arbitrary superpositions, enact the coherent lift, or justify a physical Hilbert space. Nor does the existence of all diagonal characters alone establish universal quantum computation: noncommuting coherent preparation and mixing, protected source continuity, and the native cost of those operations remain separate gates. The original NAND compiler provides a classical logic route, not permission to skip the physical interface.

## Reproduction and source
Run `node core45-complete-characters.js`. Exact complete integer convolution, all translation pairs, all 16,384 character classes per repair, chart-difference ranks and factorization tests. The group proof derives directly from XLIV. No new Rust, Lean, hardware, or global novelty claim.

Pinned XLIV `ea28d53b1f6708408ad719690013f7bf5ff2cdbe`; XLIII `3e467c223cb07d01fbd894e4cd7e335ae6c9827c`; XLII `3dd62d4ab2ffde8c34947f43542da3acc66d31f0`; native sign-clean compiler XXXVII `9de6a0f4bbcfc5c03bee7bf65d3cec97ddcc8e43`.
