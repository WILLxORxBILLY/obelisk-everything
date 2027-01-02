# The averaged-face conjecture fails first at three rings

**Theorem (real weights, g = 0).** There exist strictly increasing positive rings with arithmetic mean faces at each of n = 3, 4, 5, 6 for which the two sheets have exactly one jointly invisible dimension. It is a shared nonzero eigenmode with *nonzero* readings on each sheet. Every block through order n+1 attains the conjectured staircase. The very last predicted increment, one, never occurs. At n = 2 every strictly increasing pair with mean face is observable with that staircase. At n = 1 there is only a stationary ambiguity and no nonzero eigenvalue. These examples refute the proposed universal lemma in [OPEN §T](https://github.com/WILLxORxBILLY/obelisk-v6/blob/5ef91bb9c3c6b99046c3fd0d788605ac82b76e89/OPEN.md#L2100). They do not decide the arithmetic grid, affine taper family or all rational rings.

The smallest example has rings approximately (1, 4.368125066122963, 24.21758396152215), faces approximately (2.684062533061481, 14.29285451382256), λ ≈ −3.515432424440874. **Use the isolated root, never the printed decimals as an exact collision.** The exact definition is the unique zero in the rational box below. A rational approximation need not have any blind dimension.

## Equations and first certificate

Use amounts in order E then I. Enumerate (p,q) by p increasing then q=0,…,p. Physical (radius,depth) is (p,q) for E and (q,p) for I. Volume is r_i off the diagonal and r_i/2 on it. Adjacent links stay on the same sheet. Conductance is r_i in depth and (r_i+r_{i+1})/2 in radius. The column generator adds conductance divided by source volume to the neighbour and subtracts it at the source. R sends half the amount to each endpoint, both halves to the same bin on the diagonal. This agrees with the half-diagonal arena up to common scaling of volumes and links.

Set N=n(n+1). In [boxes.json](boxes.json) take the listed decimal strings as rationals c, in order u (N amounts), x (n−1 successive ring ratios), λ, y (n−1 inverse ratios). Use radius 10⁻⁵⁵ in max norm and r₀=1. Define L with outgoing radial rates (1+x_i)/2 upward in radius, (1+y_{i−1})/2 downward, depth rate one, doubling on diagonal sources. Define

    F = ((L−λI)u, (Ru)[0:n−1], uᵀu−1, (x_i y_i−1)_i).

Column conservation and λ≠0 give the omitted final reading. Normalization only fixes the scale of a mathematical witness. No probability postulate enters. The code [certify.py](certify.py) uses rational arithmetic to verify the following inequalities for an approximate inverse H, with J = DF, ρ the box radius and B an upper bound for the maximum absolute row sum of all Jacobian coefficients (including constants).

    ‖H F(c)‖∞ < ρ/2
    ‖I−H J(c)‖∞ + ρ ‖H‖∞ B < 1/2.

J is affine. Hence z ↦ z−HF(z) maps the closed box into itself and contracts. H is invertible by the second inequality. Banach gives one exact zero there. The code bounds all ratios away from 1, λ away from 0, every amount and the E bin-0 reading away from zero. Floating point only proposes rationals. For discovery we paired nearby modes by sensor correlation and solved the coupled eigenvector/readout equations locally, without polynomial elimination. The saved starts and optional --find reproduce refinement.

Now stack R and the first n−1 rows of R(L/64)^k for k=1,…,n+1. There are N−1 rows. Discard the first column to get M. In this box the scaled generator has induced infinity norm below 1 and varies from its centre by at most 4ρ/64 (two incoming and two outgoing radial terms). Telescoping the powers bounds M's variation by δ=‖R‖∞(n+1)4ρ/64. The exact check ‖I−GM(c)‖∞+‖G‖∞δ < 1/2 proves invertibility throughout. Thus all prefixes are independent after the one conservation redundancy per positive order. The certified eigenvector kills every subsequent row. This proves the rank statement and isolates the whole invisible line. One more scalar channel nonzero on this line is necessary and sufficient for full recovery, e.g. E(0,0) amount at time zero. For just two alternatives a single separating bit suffices. For arbitrary amplitudes a bit does not suffice.

## Independent three-variable proof

[Independent checker](independent.py) works in densities with the symmetric pencil A = conductance generator − λ diag(vol). Reverse both axes and interchange them to construct I as E on reversed rings, reversing the sensor bins too. On (1,a,b) and (b,a,1) take the two determinants and the 0,1 sensor minor of the first adjugate columns after conversion back to amounts. The resulting three polynomials in (a,b,λ) have a common real zero. The checker proves this independently with a rational Newton centre, exact inverse and radius 10⁻⁵². For any polynomial, summing absolute coefficients times 26 to the corresponding total degree bounds its absolute value throughout the box. Applied to second partials this gives the contraction test above. Applied to first partials it proves both bin-0 readings nonzero. Thus each adjugate column is a genuine null vector and the two readings are proportional since both sum to zero. This proof needs neither a rank count nor a spectral resultant.

## Minimality and repair

At n=2 let x=r₁/r₀>1. E is a three-site chain with outgoing rates (1+x), ((1+1/x)/2,1), 2. I reverses it with x replaced by 1/x. The only possible single-sheet blind direction is (1,−2,1). Its two endpoint derivatives are −2−x−1/x and −4, unequal. The two monic nonzero spectral factors are

    p_x(λ) = λ² + (9/2+x+1/(2x))λ + 4+3x+1/x,   p_{1/x}(λ).

Their difference is (x−1/x)(λ+4)/2, and p_x(−4)=2−x−1/x<0. Stationary readings at n=2 are proportional respectively to (1+x,2x) and (2,1+x), with determinant (x−1)². Thus the pair is fully observable by the invariant-kernel eigenvector criterion. Since each positive order adds at most one and a stall is permanent, its staircase follows.
