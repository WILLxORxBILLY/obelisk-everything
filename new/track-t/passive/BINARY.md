# First lost derivative in characteristic two

Use the passive density matrix and the integral sensor Y of [STAIRS](STAIRS.md), with K=n−1. Keep all n readings at order zero and discard just the last bin at each positive order. Put b equal to the odd part of n, s=(b−1)/2.

**Theorem.** The last order L at which all retained rows are independent modulo two is

| n | L |
|---|---|
| 2 | 1 |
| odd, smallest prime factor p | n−(n/p−1)/2 |
| even, at least 4 | n−max(2,s) |

Consequently the actual rational staircase is maximal through L, in particular through **n−2 for every power of two ≥4** and for odd part 3 or 5 at even sizes. The first failed binary test supplies no upper bound in characteristic zero. All changes of basis below act on a single passive record.

## Relations on the split paths

Use the two invariant spaces in STAIRS §1. A relation through order l has coefficients p₀,…,p_l, the positive ones taken modulo constants. On the fast subspace it reads

    cᵀ y + Σ_{j<l} (fʲ)ᵀ m Tʲ = 0,
    fʲ = Σ_{a>j} D^{a−j} p_a,       c = p₀ + f⁰.

Here D is the reflecting depth difference, y and m are the fast pooled read and radial sums. The positive coefficients map bijectively onto vectors fʲ of sum zero, by triangularity. Write f_i(X)=Σ_j fʲ_i Xʲ. On the slow space only p₀ acts. It must vanish for odd n. For even n precisely the following are required

    p₀,₀ = p₀,K = 0,         p₀,k−1 = p₀,k   (k even, 2≤k≤K).

Write U₋₁=0, U₀=1, U_{i+1}=X U_i+U_{i−1}, Q_i=U_i+U_{i−1}. As in STAIRS §2, for given c the row i path tests prescribe f_i modulo H_i=lcm(Q_i,Q_{K−i}) of degree K−s_i, where s_i=(gcd(2i+1,n)−1)/2. Both prescriptions are compatible for symmetric c. Indeed the shared reflecting mode is symmetric with sum zero, so its pairing with c vanishes (at odd n the middle entry of that mode is zero).

For odd n the lower bound is STAIRS §3. At fast order L choose a noncentral reflected pair attaining the largest noncentral s_i, take f_i=H_i at both, all other polynomials zero, c=0. These polynomials have degree L−1. Convert to p and shift the relation by one order. This kills the slow subspace and gives a nontrivial relation through L+1. For n=2 the two fast paths are identical singletons with identical sensor column, and the slow reading has rank two. Hence the rank is three from order one onwards.

## Even size, failure at L+1

For s≥2, choose rows s and K−s, taking f_i=X H_i there, zero elsewhere, c=0. Their degrees are K−s+1=L, and p₀=0. For s≤1 use l=K. Take symmetric c modulo constants, giving n/2−1 parameters. Choose the unique degree below deg H_i interpolation in each row. The reflected polynomials coincide so their sum is zero. The resulting p₀ is symmetric and can be shifted by a constant to make both endpoints zero. Among its even cuts at most floor((n/2−1)/2) tests remain independent since they reflect in pairs and a fixed cut is automatic. This leaves a nonconstant c. In both cases the relation is nonzero.

## Even size, reduction to a reciprocal span

Let n=2m=2bh, h a power of two, t=max(1,s−1), l=L=K−t. If any nonzero relation exists, one is fixed by reversal. Indeed reversal acts on the relation space by the reflected path description and slow tests. Add the reflected relation if the original is not fixed. Then p₀ and every fʲ are symmetric as actual vectors, hence c is symmetric too.

Use the cyclic basis e_i=Q_i(D)e₀, identifying vectors with polynomials modulo X U_K (the endpoint relation). The all-ones vector is U_K by telescoping. Reversal acts by Q_K. Let C represent c. Delete index i from D to get the direct sum T_i of its two paths. On the remaining sites the fast test says c+c_i 1=f_i(T_i)1. Extend by zero at i. For j=0 the extended vector from 1 is 1+e_i. For j≥1 the extension of T_iʲ1 is a polynomial of degree at most j in D applied to e_i, since D kills constants and deletion just adds a multiple of e_i after each step. Hence

    C + p₀,i U_K ≡ Q_i P_i  mod X U_K,       deg P_i < l.                 (1)

Use the substitution X=z+1/z. Then Q_i=(z^{i+1}+z^{−i})/(z+1) and

    Z = z^b+z^{−b} = X Q_s²,      V = Z^h = X U_{m−1},      X U_K = V².

The gcd of Q_K+1 with V² is V. In fact for even M with odd part b,

    Q_{M−1}+1 = (z^M+1)(z^M+z) / (z^M(z+1)).

At each b-th root the multiplicity is exactly M/b, including at 1 where the second numerator factor cancels the denominator's simple zero. This is the multiplicity of Z^{M/(2b)} in z there. Apply this with M=n. Symmetry forces C=V C₀, deg C₀<m. Also g_i=gcd(Q_i,V)=Q_{s_i}, since Q_i has simple roots parametrized by nontrivial (2i+1)-st roots modulo inversion. Put B_i=Q_i/g_i and u_i=1/B_i modulo V. From (1), U_{m−1}/g_i divides P_i. Cancelling U_{m−1} gives

    X C₀ + p₀,i V ≡ B_i [P_i/(U_{m−1}/g_i)]  mod X V,
    deg [P_i/(U_{m−1}/g_i)] < m−t+s_i.

For d modulo V set λ(d)=[X^{m−1}](C₀d mod V). Multiply the last congruence by the inverse of B_i modulo XV and then by Xʲ for 0≤j≤t−s_i. The degree m coefficient on the right after cancellation vanishes. Since B_i(0)=1, the V term survives exactly at j=0. Thus

    p₀,i=λ(u_i) if s_i≤t,       λ(Xʲ u_i)=0 for 1≤j≤t−s_i.            (2)

We prove below that these zeros and the even cuts imply λ vanishes on the ideal (X) modulo V. The top-coefficient pairing is perfect (multiply any nonzero polynomial up to degree m−1). Therefore X C₀=0 modulo V and c is constant. Every f_i is now divisible by H_i. Only s_i>t could contribute, and then s_i=s=t+1, so only scalar multiples occur at i≡s mod b. The endpoint tests force c=0 and each such isolated index is paired at an even cut with a nonsingular neighbor. Since H_i(0)=1, all those scalars vanish. This proves independence.

## Spanning the ideal

Work modulo V=Z^h using indices 0≤i<m. Call i regular if s_i=0. We use the identity

    Q_{m−1−i} ≡ Q_{m−1} Q_i  mod V,      Q_{m−1}² ≡ 1  mod V.

These are the reversal identities on a reflecting path of size m. For h≥2 write Δ=Q_{m−1}+1. By the multiplicities above Δ is Z^{h/2} times a unit modulo V.

**Odd part 1 or ≥7.** The regular reciprocals Xʲ u_i, 0≤j<t, span the whole ring. Doubling h preserves this assertion. The first half of the indices spans modulo Z^{h/2} by induction. Adding reflected partners multiplies each generator by Δ, hence spans the entire upper ideal (Z^{h/2}). At h=1 and b=1 the claim is immediate. For b≥7, Q_{b−1}+1 has gcd X Q_s with Z by the same Laurent formula (simple at nontrivial b-th roots and vanishing at X=0). Use indices 0 and s−1, both regular, and their mirrors. The first two families span modulo X Q_s and modulo Q_s separately. Indeed for either modulus of degree d, a top-pairing annihilator G would have both G and G/Q_{s−1} reduced to degrees <d−t by the first t coefficient tests, starting at the top. Since deg Q_{s−1}=t, their defining congruence is an equality before reduction, impossible for nonzero G as d−t≤2≤t. Reflected sums thus fill the ideal (X Q_s), which is a copy of the quotient modulo Q_s. Multiplying the resulting span by X proves the desired vanishing by (2).

**Odd part 3 or 5.** Here t=1. Use X u_i at regular indices, together with u_{k−1}+u_k at even cuts 2≤k<m whose two indices have s_i≤1. All are killed by λ by (2). For h=1,2 the following bases of (X) are subsets of these generators. Encode Σ a_j Xʲ by Σ a_j 2ʲ. The entries in each row are independent by binary addition.

| b | h | V | basis |
|---|---|---|---|
| 3 | 1 | 10 | 2,4 |
| 3 | 2 | 68 | 2,26,14,42,46 |
| 5 | 1 | 42 | 2,24,22,16 |
| 5 | 2 | 1092 | 2,962,694,110,58,326,414,674,364 |

For h≥4 the lower half spans (X) modulo Z^{h/2}. Adding mirrors generates Δ times each lower generator, with one qualification. When b=3, at i=3j+1 we have B_i=Q_j(Z) by the Laurent formula, so the reflection multiplier there is Q_{h−1}(Z) instead of Q_{m−1}(X). Their sum is V/(X+1) by substitution. Multiplying this correction by u_i leaves it unchanged since u_i(1)=1. The correction already lies in the span of regular X u_i alone. At h=1 it is 6=2 xor 4. Doubling h and adding mirrors multiplies the previous correction by Δ, yielding V/(X+1) modulo V since Δ/Z^{h/2} is a unit, thus 1 at X=1. This proves the correction claim inductively.

We now have the ideal (X Z^{h/2}). The central cut k=m/2 is even, both sides regular, and its sum equals Δ times a unit. It supplies the one missing dimension of (Z^{h/2}) modulo (X Z^{h/2}). This finishes the induction and the theorem.
