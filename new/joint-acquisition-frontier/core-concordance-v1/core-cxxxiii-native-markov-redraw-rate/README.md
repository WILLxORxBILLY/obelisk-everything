# CXXXIII — Exact finite-rank mixing rate for the original F18 independent-redraw process

The pre-cutoff [U1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8de022d471f67a481a2bd96e3844c7040e960a61/20261222-repo-obelisk-research-20261220/programs/U1.md) states an orbit-entropy limit under independent current-law redraw on quandles; its finite full-support transvection case had Lean replay and its general countable extension needed review. It identifies a general rate theorem as a remaining opportunity. Here is an all-size explicit convergence bound and exact local rate for the original full nonzero symplectic bank. This is one rigorously scoped solution to that historical physical/stochastic reading, not a claim that the primitive act forces the redraw law.

## Bank and exact uniform transition

Let V=F₂^{2n} with n≥1 and nondegenerate alternating B, M=2^{2n}, K=M−1. A nonzero actor a operates by F18, T_a(x)=x+B(a,x)a. Each is a permutation/involution of the K nonzero grades. The zero grade remains separate. Take a distribution p_t on all nonzero grades with full support and independently redraw actor and target from that same current law. Then

    p_(t+1)=P_(p_t) p_t,     P_p=∑_a p(a) T_a,

where T_a is the permutation matrix, not an externally supplied stochastic kernel. Every resulting P_p is symmetric and doubly stochastic; the nonlinear dependence on p is retained.

For uniform actors define A_xy=1[B(x,y)=1] on the nonzero grades. Exactly M/2−1 nonzero actors fix any x; each y with B(x,y)=1 arises from the unique actor x+y. Hence

    P_π = [(M/2−1)I+A]/K,    π=uniform on K.

Two distinct nonzero binary grades are linearly independent, and nondegeneracy gives exactly M/4 simultaneous positive comparisons. Each grade has M/2 positive comparisons. Thus

    A²=(M/4)(I+all-ones matrix).

On the orthogonal complement of constants the eigenvalues of A are ±2^{n−1} (for n=1 only the negative eigenspace occurs: A=J_all−I on three vertices). For n≥2 both signs occur; trace A=0 and the constant eigenvalue M/2 determine the multiplicities. The exact local maximum absolute nonconstant eigenvalue of P_π is

    λ_n = (M/2−1+2^{n−1})/K   for n≥2,
    λ_1 = 0                         for n=1.

For n=1 P_π is exactly the uniform averaging matrix. The second eigenvalue for n≥2 is (M/2−1−2^{n−1})/K and nonnegative.

## All-time exact contraction from the installed full-support state

Since each P_p is stochastic, min_x p_(t+1)(x)≥min_x p_t(x)≥m₀>0. Put θ=K m₀≤1. Every actor distribution is a mixture of θ uniform plus a residual law. Each component transition fixes π and has ℓ₂ operator norm at most one; the uniform one contracts differences by λ_n. Thus directly for the nonlinear redraw,

    ||p_t−π||₂ ≤ [1−θ(1−λ_n)]^t ||p_0−π||₂.

This proves a uniform-in-time, explicit rate for every fixed full-support initial law, no arbitrary transition floor supplied over and above its actual m₀. The entropy gap in nats obeys

    log K−H(p_t)=D_KL(p_t||π) ≤ K ||p_t−π||₂²

by log z≤z−1. This gives an explicit physical Markov/entropy convergence bound from the original critical binary grade cardinality, distinguishing the actual nonlinear redraw from the fixed-controller dynamics that the original U1 excluded.

The local linearization is exact: for p=π+δ, P_(π+δ)π=π, so p'−π=P_πδ+∑_a δ(a)T_aδ. The final term is O(||δ||₂²). Thus for n≥2 the sharp infinitesimal ℓ₂ contraction ratio at uniform is λ_n (attain by a small positive/negative perturbation along a λ_n eigenvector). Along any full-support trajectory, min p_t→1/K by the bound just proved, so for any ε>0 the later contraction factor is ≤λ_n+ε and limsup_t ||p_t−π||₂^(1/t)≤λ_n. The lower bound on the *local* factor does not assert every nonlinear trajectory attains the same asymptotic exponent. For n=1 the derivative vanishes and the quadratic remainder controls local convergence.

For an independently preserved zero-grade mass w<1 and normalized full-support nonzero conditional law, the target stays zero iff already zero and zero actors are identities. The effective update is w id + (1−w)P_p, so replace the rate by w+(1−w)[1−θ(1−λ_n)] and the asymptotic local factor by w+(1−w)λ_n. The total entropy decomposition includes the binary orbit-label term and (1−w) times within-orbit entropy. An absent or partial support can yield smaller invariant orbits and slower transients; the general U1 countable theorem is not replaced by this scoped full-support result.

## Exact checks and limits

Integer matrix replay uses the original finite turn definition and verifies A² and the transition counts through rank ten, including explicit native-formula permutation summation through rank six. Standard symplectic graphs and entropy inequalities are known mathematics; this result supplies the explicit quantitative U1 special-case rate and its exact local distinction, not global novelty. No new Lean compilation, native Rust rerun, physical clocks or probability derivation are claimed. To claim actual expression dynamics, the independent redraw interaction law must be established for the intended physical interface, rather than selected because its entropy limit is attractive.
