# Can an acquired distinction go permanently silent?

An acquisition is witnessed by two otherwise matched alternatives that can now give different answers to an available comparison. In the quantum model this means unequal probabilities for a fixed effect. An actual single outcome need not identify the preparation. We compare possible future tests on undisturbed branches. Consecutive destructive measurements on one specimen are a different protocol.

## The Future Comparison Theorem

Declare x and y equivalent if every permitted future experiment has the same outcome law on them. Assume the menu permits prefixing any allowed common update F to an experiment. Then equivalence of x and y implies equivalence of Fx and Fy. Thus F induces a map on future answer profiles. Every currently detectable distinction survives F in some available future test exactly when this induced map is injective. If a permitted continuation undoes F on profiles, the condition holds. Moreover if F is onto on all preparations and the set of profiles is finite, the induced map is onto and hence injective. No assumption of a full state tomography menu is needed.

For an acquired binary answer, recovery by the complete profile means every pair giving different acquired answers is separable by some future test. This does not guarantee one common single-shot decoder. The profile is defined by possible experiments and equality of profiles need not be experimentally decidable.

## The Escaping Record Theorem

Let each site of an integer line carry a bit. The update T sends x to the sequence whose entry i is x(i+1). It is reversible. At the instant of acquisition the alternatives are an all-zero sequence and a single one at zero. They can be produced from an initially empty local site by a preceding shift from site one. The local observer at zero can compare its bit with any fresh reference there. Allow only forward shifts and local readings. At each strictly positive time n, the pulse is at −n. Every future local answer agrees with the empty history. The difference is globally recoverable. The same construction works for binary responses of charge labels to a fixed internal probe.

A finite version uses an initial swap into a departing register, then permanently denies the observer access to that register. This violates the repeatable closed dynamics hypothesis below. Even a finite register exposed to a one-time irreversible reset can lose its record. Charge and otherness alone guarantee neither access nor recurrence.

## The Finite Return Theorem

Let V be a finite-dimensional vector space over any field, U invertible linear and q linear. If q(x) is nonzero, q(U^n x) is nonzero for arbitrarily large n. Indeed the subspace W invisible at every nonnegative time is mapped into itself by U. Injectivity in finite dimension gives UW=W. No state outside W can enter W. Apply this to a difference of states.

The sharp universal waiting bound for this linear model is dim V. For the first dependence of x,Ux,...,U^r x the coefficient of x is nonzero by invertibility. Thus the initial value is a fixed linear combination of the next r values, also after any time shift. A block of r zeros propagates backward to contradict the initial difference. A cyclic shift of d coordinates with a single pulse and a fixed coordinate probe attains d. For d=2m the binary construction even preserves an alternating nondegenerate comparison pairing coordinates opposite each other on the ring. Each coordinate probe is comparison against the opposite basis vector.

## The Sharp Quantum Return Theorem

Let D ≥ 2 be the dimension of the entire closed system. Let two states have difference A, let E be a fixed effect with 0 ≤ E ≤ I, and let U be one repeatedly applied unitary. Write

    f(n) = tr(E U^n A U^(−n)),    L = D² − D + 1.

If f(0) ≠ 0, every L consecutive subsequent steps include a nonzero answer difference. In an eigenbasis with eigenvalues z_i on the unit circle,

    f(n) = Σ_ij E_ji A_ij (z_i/z_j)^n.

The D diagonal entries all use frequency 1. There are at most L distinct frequencies. Let P(z) = Σ_(k=0)^r p_k z^k be the product of (z−λ) over all distinct ratios, r ≤ L. Then |p_0|=1 and Σ p_k f(n+k)=0 at every integer n. Hence no r consecutive zeros are possible by backward substitution. This includes a local comparison E_local ⊗ I with D counting the environment as well. The sharpness construction allows unrestricted E on the D-dimensional system.

**Attainment.** Choose z_j = exp(2πi 2^j/(2^D+1)), j=0,...,D−1. All ordered nonzero phase differences are distinct modulo the denominator. The integer differences lie in an interval of width less than the modulus. For positive differences the power of two dividing the difference identifies the smaller exponent and then the larger one is fixed. Thus r=L. The square Vandermonde matrix with rows n=0,...,L−1 and columns λ has nonzero determinant. Prescribe values 1,0,...,0. Its unique frequency coefficients satisfy conjugate symmetry by complex conjugation and uniqueness. The recurrence gives |f(L)|=1 before physical scaling.

**Physical realization of any real target list.** Let w be the normalized vector (2,1,...,1) and E=ww*. For i≠j set A_ij equal to the coefficient for z_i/z_j divided by E_ji. Set A_11=−A_22 equal to the constant coefficient divided by E_11−E_22 (indices starting at one), with all remaining diagonal entries zero. This makes A Hermitian and traceless with exactly the wanted frequency coefficients. For nonzero A choose s=1/(D ||A||op). The states I/D ± sA/2 are positive and trace one. Their difference scales the entire list by s, preserving the first nonzero return time. These states need not be perfectly distinguishable. For D=2 a 120° rotation around (1,1,1) cycles opposite X states through opposite Y and Z and back to X. The positive X projector gives 1,0,0,1 in probability difference, with perfect initial and final distinction.

## The Relative Signal Theorem

The best universal lower bound on the largest relative difference in the first L steps is

    max_(1≤k≤L) |f(k)| / |f(0)| ≥ 1/(2^L−1).

Expansion of P gives |p_k| ≤ binomial(r,k) since the roots have modulus one. Move p_0 f(0) to the other side and apply the triangle inequality. This gives the stronger denominator 2^r−1 when there are fewer ratios.

For sharpness at fixed D choose phases δ 2^j with δ positive tending to zero and all ratios distinct except the diagonal. The polynomial is real by conjugate symmetry, and tends to (z−1)^L. Put S=Σ_(k=1)^L |p_k|. For sufficiently small δ all coefficients are nonzero. Set f(0)=1, f(k)=−p_0 sign(p_k)/S for k=1,...,L. The list satisfies the recurrence at zero. Realize its first L entries by the Vandermonde construction. The last is then forced. Scaling to physical states preserves the ratio 1/S, which tends to 1/(2^L−1). This is an infimum over nonzero starting gaps. The physical initial difference can become very small. There is no claim of optimality for a fixed initial gap or a specified detector resolution.

## The Time Reflection Theorem

Exchanging U with its inverse leaves the set of frequency ratios unchanged. The return and relative signal bounds hold in both directions. For the full rank waiting example the zeros at steps 1 through L−1 already suffice to disprove any shorter universal deadline in the chosen direction. The bounds do not imply identical forward and backward signals for a particular preparation.

In a finite closed recurrent model, future comparisons can retain all distinctions even as the current observer stores no growing archive. In a system with escape the direction of loss depends on preparation and access. A thermodynamic orientation is not deduced by either case. The earlier archive result needs additional distinctions that were genuinely undecidable from the earlier report. If that report is already the complete profile of deterministic future answers, evaluating one of those answers supplies no such novelty.

## Verification

Run ./check.sh /path/to/built/obelisk-v6 for the Lean environment recorded in check.log. Return.lean proves the invariant subspace argument, arbitrarily late linear returns, absence of long zero blocks given a backward recurrence, and the escape example. The quantum spectral argument, sharpness and amplitude estimates are paper proofs. Run python3 verify.py with NumPy for independent numerical checks. The tests use finite phase grids with exact integer residue coverage for D=2 through 6, the general phase construction for D=2 through 5, and the relative bound limit for D=2. Floating point outputs are checks only. Open qubit.html offline. Optional test.cjs uses Playwright with macOS Chrome to check the display and generate qubit.png.
