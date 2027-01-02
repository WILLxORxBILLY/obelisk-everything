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

### Nonzero data and the correction away from the dark kernel

In the constructive solve for X only, the right hand side of (1) needs a known correction when Rv≠0. Subtract 4((Rv)_i−(Rv)_{i+1})/(r_{i+1}−r_i) from the measured K_i before recovering M, and supply ∑ M_i=∑ (Rv)_i. This follows by substituting the depth marginal 2Rv−M in the current identity. For the edge solves the correction always vanishes. [decode.py](decode.py) implements the full inverse on every basis column, including nonzero totals.

## Theorem 3. Two ends give order 2n on every increasing profile

Drop the nonincreasing-increment hypothesis. For each k=0,…,n−1 acquire the first solve on A^k x, that is RA B^j A^k x (1≤j≤n) and RA² B A^k x. Also acquire Rx. Maximum order is 2n. If the record vanishes, all A^k x in that range have equal partner densities. Write X^k for the corresponding symmetric tables, with X^0 representing the initial density.

From the two equations at (0,0), equality of the next densities forces X^k_{10}=X^k_{00} and X^{k+1}_{00}=0 for k≤n−2. Let a=X^0_{00}. Subtract the stationary constant density a from X^0 only. All origin values are now zero. Inductively at layers i+j=l we obtain zero for every k≤n−1−l. Indeed to advance one layer use k≤n−2−l. At each current site both its present and next densities vanish and the lower layer vanishes. This gives exactly the two forward equations in §4 of [FIXED](FIXED.md), or the one equation on the diagonal. Thus X^0 is constant a on i+j≤n−1 before subtraction.

Repeat from (n−1,n−1) toward decreasing indices. The two inward coefficients f_{i−1}/r_i and f_{j−1}/r_j are now strictly below one, so their product minus one is strictly negative. When j=0 only the first inward neighbor remains. This proves constancy on i+j≥n−1 as well. The two halves agree on the middle layer, and total mass determines that constant. No drift cyclicity assumption was used. The argument proves that n successive tests of equal partner density alone, before adding the total, leave *exactly* the one-dimensional stationary constant family. This yields a selector without knowing the rings' concavity or the exceptional g.

## Theorem 4. A single additional scalar is optimal on the two-ring blind curve

At the bad setting g* of [PERSISTENCE](PERSISTENCE.md) the passive trace misses exactly one dimension. Replace order four in the six-row determinant there by the bin-zero component of RAB. In native hosts.py order [two.py](two.py) gives

    −(x−1)⁸ (x+1)² [(3g²−5g+2)(x−1)²+16x] / (512 x⁶).

This never vanishes on the blind curve. Otherwise 2/3<g<1 and t=16/((1−g)(3g−2))≥16. In the notation of PERSISTENCE, at≤−128 since g³−2g²+2g+4≥4. But b≤67 and c≤256, contradicting P=0. Since R L(h)²−R L(g)²=(h−g) RAB, after any change to h≠g* a single bin's second derivative detects the old blind line. The zeroth and first derivatives cannot, for any h. This is both the minimal extra scalar and the earliest possible order.

**Five snapshots with a single switch, no reset.** Record both bins at four distinct equally spaced times starting at zero under g*. On the zero-mass subspace only one bin is independent. The passive observable dimension there is four, and there are exactly four distinct visible rates by self-adjointness and the scalar read. Their exponential Vandermonde is invertible for any positive spacing. Thus only the invariant blind line survives. Switch at the fourth snapshot and take one more sufficiently soon. The first nonzero contrast is quadratic as just proved, so this fifth snapshot completes recovery. Fewer cannot work since the first gives at most two coordinates and every later one adds at most one by conservation. Outside the blind curve five equally spaced passive snapshots already suffice by the same argument with five visible rates, including a possible stationary contrast. These are exact statements, not error-tolerant sampling claims.

### A finite time and noise certificate on the actual grid

Take n=2, the actual host order in [schedule.json](schedule.json), and use the amount max norm and per-bin absolute noise. The first three intervals have duration 3/20 each, at nominal setting 0.18965452456, and the fourth has duration 2/5 at setting 4. Read both bins initially and bin zero after each interval. At the true root the first four snapshots cannot detect the blind direction. The last resolves it. The following stronger guarantee includes the root and does not require an algebraic setting to be dialed exactly.

**Allow independent absolute setting errors ≤10⁻⁶ and interval-length errors ≤10⁻⁷ in generator units per dwell** (piecewise constant settings, instantaneous switch). The six-row reading matrix has inverse infinity norm <14000 throughout. If the actual settings and durations are unknown, the nominal decoder G satisfies

    ‖G y − x‖∞ ≤ 8000 ε + 0.42 ‖x‖∞

for noise at most ε per recorded scalar. These are conservative engineering tolerances in the supplied mathematical model. No hardware accuracy is implied.

[window.py](window.py) computes a rational centre M for the measurement matrix. For each nominal exponential ‖tL‖₁<10. Sum through degree 80 and bound the remainder by (10⁸¹/81!)/(1−10/82). Rounding each entry toward zero to 24 decimal places keeps the total induced 1-norm error below k=10⁻²². Exact flows have norm one by column stochasticity. For at most four factors the product error is ≤4k(1+k)³<5k. The rational inverse G of M has infinity norm below 8000. Duhamel on the true stochastic flows gives a total additional 1-norm error at most 4·0.85·10⁻⁶+(3·9+25)·10⁻⁷ because ‖B‖₁=4, ‖A‖₁=8. Each sensor entry has magnitude ≤1. Convert to an infinity matrix norm bound by multiplying by six. The total times 8000 is below 0.42. The Neumann series now proves both estimates. This finite-sample max norm is a separate contract from the L² full-trace gain in the original report.
