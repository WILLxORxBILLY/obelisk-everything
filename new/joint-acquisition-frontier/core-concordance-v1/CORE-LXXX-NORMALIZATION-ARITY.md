# Core LXXX — exact normalization arity threshold for the arithmetic obstruction

Core LXXIX established that binary integer-count operations, even finite adaptive complex feedback with coordinate measurements, preserve an integral ring at every prime p≡3 mod4. This prohibits exact deterministic uniform k-mode preparation whenever such a prime divides k. We now separate the minimal arity that removes this arithmetic obstruction from the arity sufficient to construct every uniform preparation.

## 1. Three-way normalization breaks every binary-prime obstruction
Let p≡3 mod4 be prime. Two-way primitive integer norms u²+v² are units at p, as proved in LXXIX. Consider an admitted coherent count operation on three orthogonal modes with integer vector (x,y,z), normalized by √D, D=x²+y²+z².

Let S be the set of quadratic residues including zero in F_p; |S|=(p+1)/2. Every t∈F_p is a sum of two squares: S and t−S must intersect. Choose integer x,y with x²+y²≡−1 mod p and put z=1. Then D is divisible by p. If D is divisible by p², replace z by 1+p: this changes D by 2p+p² and hence makes its p-adic valuation exactly one. In either case z is a unit mod p.

The admitted normalized entry z/√D then has square z²/D, whose p-adic denominator is nontrivial. In the coefficient ring extended by that entry, 1/p is generated: z is a unit in Z_(p), so 1/D is in the extended ring; multiply by D/p. Thus the integral obstruction is removed.

**Arity three is necessary and sufficient to break this specific binary-normalization arithmetic invariant, for every p≡3 mod4.** This is a statement about allowed coefficient rings. It does not assert that every uniform k-mode vector is immediately reachable with ternary controls.

For p=3 the coherent count triple (1,1,1) is precisely the missing exact W state. No sequential finite binary-count adaptive circuit realizes its deterministic effect, by LXXIX. The above construction for other primes merely breaks their integral barrier, not necessarily the entire reachability obstruction.

## 2. Four-way coherent count preparation suffices for every uniform size
Under the explicit coherent-control contract: on any selected set of at most four orthogonal coordinate modes, starting from one basis state, one can prepare the normalized nonnegative integer count vector there; the prepared operation can be coherently applied in specified disjoint coordinate subspaces. This is stronger than the original binary operation and is not presumed native without a derivation.

By Lagrange's classical four-square theorem, any integer k≥2 equals r₁²+⋯+r_m² for some m≤4 positive integer counts. Allocate disjoint blocks of r_i² modes. Prepare their representative modes in one normalized count vector with amplitudes r_i/√k. Inductively prepare uniform r_i amplitudes (each r_i<k), then apply that uniform preparation twice in an r_i×r_i coordinate arrangement: first on row representatives, then inside each row. The resulting block has r_i² equal amplitudes each 1/r_i relative to its representative. Multiplying by r_i/√k makes every final amplitude exactly 1/√k. Induct from k=1, which needs no operation. Singleton and zero-count blocks are omitted.

Therefore arbitrary exact uniform finite superpositions are constructible with arity at most four under this explicit coherent-addressing/count contract. No use of heralding or supplied irrational amplitudes is required beyond the declared count normalization operation. We do **not** prove that four is necessary globally, or that the ternary mechanism always suffices. We isolate the first necessary departure from binary (three, for W₃) and a uniform sufficient upper arity (four).

## 3. Implication for Obelisk
The native two-input other and change words, coherent binary count sums, higher-arity fusion and actual physical operation are distinct. LXXVIII–LXXIX show an intrinsically arithmetic reason why finite binary coherent normalization is insufficient for exact maximal one-particle Gaussian entropy. This result identifies the minimal higher arity that removes its prime obstruction and an explicit general recursion once four-way count normalization is admitted. A research move on the actual algorithm should now ask whether the original relationship grammar can derive one of these genuinely multiway operations rather than merely compose binary observations. This is not a claim that ordinary binary logic lacks universal computation or approximation.

Replay core80-normalization-arity.py constructs ternary p-adic denominator witnesses for ten primes and verifies four-square partitions through k=256. The proofs are elementary save the explicitly invoked classical Lagrange four-square theorem. No native interpreter execution, Lean, physical experiment or novelty claim is made. Dependencies: LXXVIII 5e137a673a1daf4447978ea94df64959ffa096ee and LXXIX 74c74bbe9be11a4a6015b9aaa15296bc5c601fe4.
