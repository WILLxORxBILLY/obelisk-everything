# Closing the wall comparison at even sizes

Use the [odd-grid repair calculation](REPAIR.md) and the same path notation. Suppose n≥4 is even, K=n−1, a=v₂(n), B=2^a, b=n/B, s=(b−1)/2. Let π pair 0 with 1, 2 with 3, and so forth, including the final pair. Put

    J=max_{0≤i<K} min(s_{π(i)},s_{π(i+1)}),      s_i=(gcd(2i+1,n)−1)/2.
    r=min(2+s ceil((a+3)/3), max(8,J+4)).

**Theorem.** On the fast summand, orders zero through K+r generate the complete integral row lattice. In particular r≤max(8,4+(√(3n)−1)/2). For b=1 the last required order for this lattice is exactly K+2=n+1. These are 2-adic lattice statements. A rational basis can require fewer rows.

For the square-root estimate, consecutive mates differ by one or three. The odd gcds divide n and their common divisor divides three. Their product is therefore at most 3n.

## 1. Characteristic two

If a fast state is invisible through K+2 in residue, its common sequence c of row sums has length K+2, and H_i(X)c=0 on all available shifts, with X the forward shift. Thus P_i=Q_i Q_{K−i} kills c on shifts zero and one. Write K=2l−1. The products for 0≤i<l are U_K+U_{K−2i−1}. Thus at each of these shifts all even U₀,…,U_{K−1} evaluate alike. Their constant terms are 1. By triangularity,

    c₂=…=c_K=0,     c₀=(l mod 2)c₁,     c_{K+1}=c₁.

Indeed the linear coefficient of U_K is l in residue. If b>1 take i with s_i≥1. Then H_i has degree at most K−1 and constant one. Its shift-one equation forces c₁=0. The extra calculation for b=1 appears below. At K+3 the even-U test at shift two alone already gives c_{K+1}=0 and then c_{K+2}=0. With c zero each row's sums vanish forever by recurrence, and the pooled readings do too by YT=D(Y+m).

Consequently for b>1 the complementary fast sector is injective in residue by K+2, using [SHARP](SHARP.md). Its annihilator argument there, applied to the overlapping sector with q^{ceil((a+3)/3)}, gives the first bound K+2+s ceil((a+3)/3) for detection of primitive states modulo 2^{a+3}. Below we also check that the finite row lattice is already complete, even at smaller valuations.

## 2. The wall digit and finite-window induction

Take a window through L=K+r' with r'≥3. Through precision a+2, an invisible fast state on this window is invisible forever at the same precision. Induct from residue. If true modulo 2^j, 1≤j<a+2, use the exact completion isomorphism of SHARP to write the state as a completed trajectory plus 2^j times an ordinary fast correction. Lift the exterior parameters integrally. The completion intertwines modulo 2^{a+2}, its radial marginal vanishes there, and its depth marginal, divided by 2^j and reduced, evolves by the reflecting depth difference D. Indeed weighted radial summation kills the radial operator. The divided output equations therefore again force a common sequence for the ordinary correction alone. The calculation at K+3 in §1 gives zero row sums and propagates invisibility forever. This proves the induction. The ordinary correction is fast in residue because the completion projects to zero on the slow summand modulo 2^{a+2}.

At the next digit use the same decomposition modulo 2^{a+2}. Suppose a primitive state survives. The leading exterior data α are the matched-path residues with zero sum per root. Divide by 4n (an odd unit times 2^{a+2}). The wall term and radial reading h are as in (1) of REPAIR, since the power calculation uses division by 4n. At K,K the mate K−1 can be active, so the corner needs care. The discrepancy at the I half-diagonal is doubled, hence zero after reduction. At row K the forced depth path is empty. In the pooled recursion the omitted injection would have contributed h_K twice in the same bin, also zero. At the origin the completed diagonal agrees with the E value exactly. As before the divided discrepancy is fast in residue, so the completion has zero slow projection even modulo 2^{a+3}.

There can now be a depth marginal after division, denoted d^j. Unlike a free trajectory it has a possible reflecting-wall error in the last bin. That error is zero in residue because Σ_i h_i^j=0 by (1), including the corner before splitting. Hence d^{j+1}=D d^j. It cancels out of the comparison of successive readings, giving exactly m_i^j+h_i^j=c_j. Equation (3) of REPAIR remains valid at the empty path since Q₀=1. Equation (4) follows unchanged.

## 3. Propagating through long and short sets of rates

Write z_i for the r'-term sequences of (4). Here reflection alone gives no reduction in support size. Instead put w=U_K(X)c. For 1≤i≤K−1 the products give

    z_{i−1}^j + z_{i+1}^j + z_i^{j+2}=w_{j+2},      0≤j<r'−2.             (6)

Across the middle the same identity holds since U₋₂=U₀ in residue. We have z₁=0 because its mate is 0. Hence w_{j+2}=z₀^j+z₂^j and

    z₃^j=z₀^j+z₂^j+z₂^{j+2}.

The only possible orders of rates here (orders of the corresponding roots of unity) are 5,3,7 respectively, from mates 2,1,3. For n=4 all are absent. Their node sets are disjoint, with at most 2+1+3=6 nodes. The multiplier 1+λ² is nonzero at order 7. Thus if r'≥8 Vandermonde forces all three sequences zero, and the right side of (6) vanishes. This reasoning needs no assumption that the odd part is square-free.

Take r'≥max(8,J+4). Suppose all sequences before i vanish. Then z_i has r'−2 initial zeros. If s_{π(i)}≤J this suffices. Otherwise z_{i+1} has at most J rates and r'−4 initial zeros by (6), so it vanishes. Using (6) once more recovers the last two entries of z_i. The right endpoint is already zero by reflection of z₀. This proves z=0. The calculation with even U in §1 now gives c=0, using three shifts and then extending the recurrence. In each matched pair one index has at most J rates. Equation (4) detects its parameters on its mate. Equation (3) then kills the other parameters. This contradicts primitivity.

Thus either of the two stated windows suffices to detect primitive states at precision a+3. At smaller precisions §2 proves equality of finite and full kernels. At precision a+3 any surviving state is even, and division by two reduces to the earlier equality. Equality of the integral row lattices follows by Smith reduction, since all valuations are at most a+2.

## 4. The sharp power-of-two case

Suppose b=1. Now H_i=P_i, D is nilpotent with characteristic polynomial X^n, e_i=Q_i(D)e₀ and 1=U_K(D)e₀=D^K e₀. Write v_i for the whole depth vector in row i with zero inserted at its diagonal. The row recurrence gives

    T_i^j v_i = D^j v_i + Σ_{u=1}^j D^{j−u} e_i c_u

in extended coordinates whenever the row sums equal c. Here T_i denotes D with site i deleted. For the candidate c₁=1 at K+2, §1 gives c₀=0, c₂ through c_K zero. Applying P_i(T_i)=0 implies

    v_i = ((1+1/P_i(X))/X)(D) e_i.

Indeed the constant coefficient of P_i is one and P_i(D) is invertible. Hence the total depth column is represented in the cyclic basis by

    (U_K + Σ_{i=0}^K 1/Q_i)/X     mod X^n.

We prove below that this equals X^K, so the initial pooled reading cannot vanish. Conversely at K+1 choose common sums c₀=1, c₁ through c_{K−1} zero. Each row has a unique solution since the two paths have disjoint simple nodes and nonzero sums on every eigenvector. The recurrence gives c_K=1. The same calculation now gives v_i=P_i(D)⁻¹ e_i. The depth total is Σ 1/Q_i≡X^K modulo X^n, so the initial pooled reading is zero. The common sums give continued silence through K+1 by the pooled recursion. This is a genuine last-step witness over the binary field.

**Reciprocal identity.** For n=2h a power of two ≥4,

    Σ_{i<n} 1/Q_i ≡ X^{n−1}+X^n  mod X^{n+1}.

Pair 2j with 2j+1. The numerator of the reciprocal sum is X Q_j² and the denominator is 1+X Q_j⁴ by the path recurrences. Thus the sum is

    Σ_{k≥1} X^k (Σ_{j<h} Q_j^{2k−1})².

Only k≤n matters. For d=2k−1 expand (t^{2j+1}+t^{−2j−1})^d with X=(t+1/t)². The surviving exponents are signed sums u of the distinct binary powers in d. Pair u and −u, taking one representative per pair. Summing the geometric progression over j<h yields exactly

    Σ_{j<h} Q_j^d = X^{h−k} Σ_{u mod ±} Q_{(|u|−1)/2}(X^{2h}) / Q_{(|u|−1)/2}(X).

This uses (t^{2hu}+t^{−2hu})/(t^u+t^{−u}) for the paired sum. In the inner sum the numerators can be replaced by one modulo X^{2h}. Call the resulting sum of reciprocals A_k. The k-th contribution through degree n is X^{n−k} A_k². We have A₁=1 and A₂=1+1/(X+1), giving the two displayed terms.

For k≥3 let P be the highest binary power in d. Choose representatives with the sign of 1 fixed and pair terms differing in the sign of P. Their signed exponents differ by 2P. The two reciprocals sum to X^{P/2} times a unit of constant coefficient one. Indeed the numerator difference before dividing by t+t⁻¹ factors as (t^P+t^{−P})(t^v+t^{−v}) with v the odd midpoint. Since P≥k this suffices when P>k. If P=k then d=2P−1 has at least three set bits, hence the leading coefficients cancel in an even number of pairs. In either case A_k² has order strictly greater than k. This proves the identity.
