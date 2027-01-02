# Explicit recovery at order n+2 with two available settings

**Theorem 2.** Suppose n≥2 and the increments r_{i+1}−r_i are positive and nonincreasing. This includes every increasing affine taper and the actual grid. With A=L(0), B=L(1)−L(0), the following pooled record has zero kernel:

    R,  RA,  RA²B,
    RA B^j,  RA B^j A      (j=1,…,n).                             (5)

This is a linear inverse on amounts with a constructive decoder below. Its largest total word length is n+2. It uses the same R at the end of every experiment. No internal meter, spectral simplicity or avoidance of special values of n is needed. The time order coincides with the conjectured passive saturation order but this is **a larger controlled record**. The distinctions in (5) are obtained by combining different histories.

## Extracting the partner differences

Write Z=im B, spanned by the opposite-amount vectors o_pq of [Theorem 1](FIXED.md). First solve for y=Bx in Z from RA B^l y for l=0,…,n−1 and RA²y. To see uniqueness, take all these reads zero. Form K((B+2I) B^l y), l=0,…,n−2, from adjacent read pairs. This kills diagonal pairs and keeps each off-diagonal coefficient a_pq with factor (2−b_pq)(−b_pq)^l. The cut map (1) then recovers the full zero-sum divergence vector of those coefficients. In each of these n−1 vectors, take the component at the largest vertex p=n−1. The n−1 incident b_pq are distinct by strict ascent for q<p. Their Vandermonde system is invertible, so all these edge coefficients vanish. Descend through p=n−2,…,1, subtracting previously recovered edges. Only p powers are needed at vertex p. This avoids any cost proportional to the number of distinct rates in a *global* interpolation degree. The number of edges to solve for is still n(n−1)/2.

The remaining zero K(y) gives y=c z with z=∑ r_i o_ii. It is detected by RA². Indeed RAz=0, and the radial marginal of Az is 4(f_{i−1}−f_i), with missing faces zero. Its diagonal difference is −2(f_{i−1}+f_i+deg(i)r_i), where deg counts adjacent faces. Thus

    K(Az)_0 / 2 = −3 f₀/r₀ − 1 + 3 f₀/r₁ − f₁/r₁ + deg(1) < 0.

For n=2 use f₁=0 and deg(1)=1. Otherwise f₁>r₁. This proves the first solve. Applying the same off-diagonal solve to B A x uses RA B^j A. It needs no diagonal read of B A x.

## The drift that determines a symmetric table

Subtract the recovered opposite-amount component of x by dividing each component of Bx by −b_pq. By linearity it suffices now to prove uniqueness when Bx=0. The densities are then a symmetric square X with the same diagonal value on the two halves. The radial marginal M=diag(r) X 1, the depth marginal Xr and the diagonal difference is zero. From Rx=RAx=0 and (1), zero-sum M is zero, so X1=Xr=0.

Write δ_i=(r_{i+1}−r_i)/2, let ∇u have entries u_{i+1}−u_i, Uu have entries u_i+u_{i+1}, and set

    F = diag(1/r) Uᵀ diag(δ) ∇.

Off the diagonal the E and I density equations agree on the ordinary two-dimensional reflecting Laplacian. Subtracting leaves the excess of the radial departures in the two coordinates. Thus the vanishing off-diagonal components of BAx state

    F X = X Fᵀ.

Indeed a step from i to i+1 adds δ_i/r_i to the ordinary depth rate and a step to i−1 subtracts δ_{i−1}/r_i. This verifies the equality even for cells next to the diagonal. Its diagonal entries agree automatically by symmetry. We have not presumed that AX remains symmetric on the diagonal.

**Cyclicity lemma.** No nonzero complex right eigenvector v of F has rᵀv=0. To prove it, write D=diag(r), Δ=diag(δ). The nonzero spectrum is that of

    Δ^(1/2) ∇ D^−1 Uᵀ Δ^(1/2).

This tridiagonal matrix has opposite off-diagonal entries and strictly negative diagonal δ_i(1/r_{i+1}−1/r_i). Taking real parts in a complex eigenvector gives Re λ<0. The zero eigenspace of F is just constants since Uᵀ is injective. Now Fv=λv and rᵀv=0 give

    0 = Σ δ_i(v_{i+1}−v_i) = Σ c_i v_i,
    Re(λ) v*D v = Σ δ_i(|v_{i+1}|²−|v_i|²) = Σ c_i |v_i|²,

with c₀=−δ₀, c_i=δ_{i−1}−δ_i in the interior, c_last=δ_lastFace. The last n−1 coefficients are nonnegative and sum to δ₀. Thus the last sum equals Σ_{i>0} c_i |v_i−v₀|²≥0, impossible at nonzero λ. This proves the lemma. In the affine case the entire contradiction reduces to equal endpoint values against strictly negative real drift spectrum.

Since image X is F-invariant and lies in r-perp, it must be zero. Constructively for nonzero data, after subtracting the known B-part, the cuts give M (its sum comes from Rx) and hence Xr. The off-diagonal solve gives J=FX−XFᵀ. Recover X(Fᵀ)^{k+1}r=FX(Fᵀ)^k r−J(Fᵀ)^k r. The vectors (Fᵀ)^k r for k=0,…,n−1 form a basis by the lemma, since the orthogonal complement of their span would be invariant by Cayley–Hamilton. This completes the decoder.

## What has to be measured

**Two settings, multiple histories.** Expand B as L(1)−L(0). A word R L(g_m)…L(g_1) x is the mixed right derivative, once in each dwell, of the final pooled output after those successive nonnegative time intervals. The settings 0 and 1 can be replaced by any two distinct available values with known affine recombination. There is no assumed physical flow of B alone. A literal expansion of (5) has at most 4(2^n−1)+4 word occurrences counting the two terms of RA²B. This is an upper bound before reuse. At fixed small h, replace each derivative by a forward difference using all 2^m subhistories, including zero intervals. The coefficient sum in absolute value for that word is (2/h)^m. This illustrates why exact injectivity does not price precision.

**Alternative with n+1 settings and one switch.** Use g=0,1/n,…,1. From polynomial interpolation of R L(g)^{j+1} extract the leading coefficient RA B^j, since RB=0. Similarly interpolate R L(g)^{j+1} A by prefixing one free derivative. To obtain RA²B use the linear coefficient of R L(g)^3 minus RABA. Static and prefixed jets through total order n+2 suffice. This requires two phases at most. Per setting it uses ≤(n+3)+(n+2) n-bin jet blocks, or ≤(n+3)² time pairs per setting if all partial derivatives are replaced by forward differences on a common mesh. A mesh produces approximations to the jets. Exact finite sampled injectivity for sufficiently small positive h follows from continuity of a full minor after differencing.

**Two settings, one trajectory if full traces are affordable.** There is also a deterministic finite schedule using settings 0 and 1 with selected end-of-dwell snapshots. Let W_i be the passively invisible subspace at each setting. At a switching time let S be the subspace of possible current differences agreeing on all past observations. A dwell of length t>0 reduces it to exp(tL(i))(S∩W_i). One cannot infer shrinkage just from S⊂W₀∩W₁. Instead, for any nonzero v∈S, (5) supplies a detecting word of length ≤n+2, hence a sequence of positive dwells of that length with nonzero final read by analyticity. Append that sequence. Invertibility of the propagators gives at least one dimension of shrinkage per sequence. Thus the proven bound is (N−n)(n+2) dwells after the initial R, with at most N−n additional n-bin snapshots. No reset is needed. The choices can be computed on the known subspaces without knowing the unknown state. Exact traces are unnecessary for this last bound.
