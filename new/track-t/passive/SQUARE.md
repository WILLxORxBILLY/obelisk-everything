# A smaller fixed point test at every odd prime square

Set n=p² with p an odd prime, s=(p−1)/2, g=Q_s. Use C_d(w+w⁻¹)=w^d+w^(−d) in characteristic two. Choose b_j inverse to 2j+1 modulo p, 0≤j<s. For s polynomials P_j of degree below s define

    R_j = X Q_{s−1} P_j mod g,
    L_kj = C_{(2k+1)b_j}/C_{b_j} mod g,
    (A P)_k = Σ_j [L_kj² R_j / g]₊ mod g.                              (1)

The L values in this formula use representatives of degree below s. Then **η₀=dim ker(I+A)** for the exact normalized fast obstruction of [TRANSFER](TRANSFER.md). In particular a zero-dimensional fixed space certifies the passive staircase. Here only s² coefficients enter and the first output polynomial vanishes identically. No numerical root extraction is required.

## Reduction

Let Z=C_p=Xg² and M=Q_{(n−1)/2}=g Q_s(Z). All active noncentral rows have indices i=s+pj and their reflections. Their mates have no common nodes. Hence (3) in TRANSFER forces reflected inputs equal, so P_m=0. Write their common polynomial as P_j. For row i, Q_i=g Q_j(Z), B_i=Q_j(Z). The center sequence is F/M.

For a root λ of g, the common row tests become

    P_k(λ)=Σ_μ F(μ) Q_{s+pk}(μ)² / ((μ+λ) M'(μ)),                      (2)

where μ ranges over the primitive p² layer. Indeed the first s negative coefficients of H_i F/M must agree with P_k/g, since B_i=1 modulo g. Multiply by g, take polynomial parts and reduce modulo g. The proper part of Q_i Q_{K−i} F/M has no poles on g and its remaining residues give (2).

At such μ put u=Z(μ). For a fixed input j put x=C_{2j+1}(√u), a root of g. The contribution of that input to F(μ) is

    μ² Q_j(u) R_j(μ)/(μ+x)².                                             (3)

To check this use (2) in TRANSFER. The two active rows give equal terms since on g both B factors are one and at μ they agree. Their mates have Q values at μ equal to Q_{i−1},Q_{i+1} in some order, and the common remainder on division of the mate numerator by g is R_j. This uses Q_{i±1}(λ)=√λ. The two quotients together thus contribute

    (R_j/g)(1/Q_{i−1}+1/Q_{i+1}).

Now Q_{i−1}+Q_{i+1}=XQ_i and Q_{i−1}Q_{i+1}=Q_i²+X. The latter equals (μ+x)²/μ at μ. This proves (3). No value of a quotient at a root of g is needed.

## The trace over one fiber

For a fixed u there are p distinct μ with Z(μ)=u, all on the primitive layer, since Z'=g² and u≠0. Let H_λ=g/(X+λ). Use 1/M'(μ)=μ^(3/2), √u=√μ g(μ) and x=√u Q_j(u). Substitution in (2) gives the contribution

    x Q_k(u)² Σ_{Z(μ)=u} Y(μ)/(Z'(μ)(μ+x)²),
    Y(X)=u X² H_λ(X) R_j(X).

Here deg Y≤p−1. Differentiating the partial fractions of Y/(Z+u) at x gives the sum as Y'(x)/u, since Z(x)=Z'(x)=0. Thus we obtain x³ Q_k(u)² (H_λ R_j)'(x). As u ranges over the roots of g, x permutes them and Q_k(u)=L_kj(x) by inversion of the exponent 2j+1.

Finally, for any polynomial W the coefficient of X⁻¹ in H_λ W/g² equals the sum of its finite residues

    Σ_{g(x)=0} x³ (H_λ W)'(x),

because g'(x)²=x⁻³. By cancellation of H_λ the same coefficient equals [W/g]₊(λ). Apply this with W=L_kj² R_j. Its differentiated square contributes zero. This gives (1) exactly. The verifier compares the two transfer calculations at p=3,5,7,11.

As an additional check, [layers.py](layers.py) evaluates the two maps in [LAYERS](LAYERS.md) in the opposite order, keeping the original polynomial M of degree (p²−1)/2. This computes each column of (1) independently of the differentiated trace. All columns agree at every odd prime through 37, including the 324 columns at 37².
