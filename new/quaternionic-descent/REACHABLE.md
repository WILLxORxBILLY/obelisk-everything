# Remove the hidden dimension cap with nine positive masks

[Native affine test](nine.obl) · [Exact twists](nine.py) · [Horizon program](reachable.obl) · [Replay](reachable.py) · [Lean](Reachable.lean) · [Interactive](ground.html)

**The original eight positives fail. Adding the very first positive production suffices.** There is no need to bound the number of hidden levels. On the reachable specimen an exact forward echo forces a genuine second matrix factor and an exchange. A residual evolution is unavoidable. A separate construction in [Ground](GROUND.md) removes the assumption of a calibrated local bank.

## 1. Protocol and claim

Keep the [previous Bell echo](EMERGENT.md) with one installed bank A on S of dimension d=16, one fixed unitary T on S⊗E, private intermediate command and isolated Bell input and test. Allow **any finite m=dim E**, unknown. All participating memory counts. The initial E state σ is arbitrary. We use [the formulation protocol](../../algorithm-20261223/ALGORITHM.md#41-the-protocol) with cases (T,σ), pass as record, exchange on the reachable space as target, and depth and mask support as costs.

Before making the Bell pair, draw N independently with positive mass at each nonnegative integer. Repeat N times the step that completely randomizes S by the native bank, then calls T. A fresh tracial S also works. Do not hand T a schedule, flag or prefix label. Replace S by half of the fresh Bell pair. Call T, issue one mask J_x chosen independently from a menu M with all its weights positive, call T again, then test Bell return. The prefix uses full randomization. The **intermediate** mask need not randomize S.

Let R be the least hidden space containing supp σ such that T preserves S⊗R. Exact pass probability one forces, in a single hidden choice of coordinates,

    R = S′ ⊗ K,       T|_{S⊗R} = SWAP_{S,S′} ⊗ U_K,

for every deployment **if and only if** the affine span of M is all eight grade bits. Thus 16 divides dim R. The conclusion holds for every state on S⊗R including states the protocol did not prepare. When the initial hidden state is already faithful, N=0 suffices for the whole specimen. T, a chosen original word, T implements that word on S′ with U_K² on the residual. T,T gives the same residual movement. Requiring T² scalar would rule out a free clock that the experiment cannot see.

### Why the reachable space is covered

In visible matrix blocks T_ab the hidden update is Ψ(ρ)=Σ_ab T_ab ρ T_ab†/d. The average state at the Bell input is Σ p_n Ψⁿ(σ). Its support is precisely the span of all finite products of blocks applied to supp σ. Positivity gives both inclusions by testing a vector in the kernel. That span is R by induction, since invariance under all blocks is equivalent to invariance under T on the tensor product. In finite dimension unitarity makes the invariant sector reducing. The resulting mixture is faithful on R, even if a fixed depth would cycle forever. Actual access need only sample one finite depth at a time. A geometric law p_n=2^(-n−1) costs one prefix call on average.

### Why the first production matters

On R each tested V_x=T(J_x⊗I)T returns a pure Bell state with probability one. For every hidden input eigenvector of positive weight this forces V_x to map each visible basis vector to itself with one common hidden output vector, by comparing the Bell coefficients. The hidden eigenvectors span R. Hence V_x=I⊗W_x there. The products V_x V_y† put T(J_{x+y}⊗I)T† in the commutant of A, up to a scalar. If the differences span all grades, multiplication gives this for every grade. Factoring any V_x then puts T² in the commutant too.

Consequently T exchanges A and the commuting algebra D=T A T†. Its images of visible matrix units act as matrix units on R. The equal-rank diagonal ranges identify R with S′⊗K by transporting a basis of the first range through the off-diagonal units. In that identification conjugation by T exchanges the two sets of matrix units in **both** directions. Removing SWAP commutes with both full matrix factors, hence is I⊗I⊗U_K. Conversely that form passes every mask.

Eight points have affine dimension at most seven. For the original axes e_i the differences span the even weights exactly. The [actual production](nine.obl) of grades 1 and 2 gives grade 3 because these two compare positively. This ninth point has even weight and completes the affine span. The Rust program evaluates the 512 possible affine signs b(t,x)+c on the nine probes. The full panel covers every case and every single deletion fails. Dropping 3 specifically leaves (t,c)=(255,1) invisible against zero. This is a statement about the **number of different settings**, with no positive Shannon entropy infimum if arbitrarily unequal probabilities are allowed.

### Exact counterexamples for every deficient menu

Pick a nonzero t and bit c with b(t,x)=c on the menu. Work at m=16 with H=i^q(t) J_t a traceless Hermitian involution. Let C apply minus on the tensor product of its two negative eigenspaces and plus elsewhere. Set

    T=(H^c ⊗ I) C SWAP.

Since J_x flips the H eigenvalue bit by b(t,x), two calls with J_x between give H^(b(t,x)+c) on the visible factor and J_x H^c on the hidden one. The replay checks all eigenvalue blocks and the underlying signed commutations. Thus this T passes exactly the masks on the indicated affine hyperplane, for any initial state. It entangles some product inputs, which rules out an exchange in any hidden basis. Even a full-support initial state and arbitrary prefixes cannot repair that omission.

## 2. Sharp statistical penalty of sparse masks

With tracial hidden input write ε_M for the mean Bell failure under the chosen mask law and ε for the mean with all 256 masks uniformly. Put

    δ = min_{t≠0, c=0,1} Pr_M[b(t,x)≠c].

Then ε ≤ ε_M/(2δ) for δ>0, with the **best possible multiplier** for each distribution. In particular it is 9/2 for the uniform minimal menu, 15/14 for the uniform 120 charged actors, and 1 for the uniform full bank. Uniform weights minimize this price at nine settings since each singleton is an affine failure set on an affine basis. Feed this bound into [the dimension-independent approximation theorem](TRACIAL.md). If σ≥β I/m the bound on tracial failure costs a further factor 1/β using positivity. An unsized faithful population cannot give a uniform β.

**Proof.** Use the normalized Hilbert–Schmidt norm and A_a=J_a⊗I. The failure for one x equals

    ½ mean_a ‖ Ad_{A_x}(T A_a T†) − T† A_a T ‖₂².

Expand the square. Both vectors have norm one and the real cross term is the normalized superoperator trace of the induced visible channel by the Bell identity. Expand each vector by visible grades z. Conjugation of a coefficient multiplies it by (−1)^b(x,z). Thus each squared norm splits orthogonally into nonnegative costs for the two character values. For nonzero z each value occurs half the time under the full bank and at least δ of the time under the sparse menu. The z=0 cost is constant. This proves the inequality. The controlled sign example attaining δ has uniform failure 1/2 and sparse failure δ. These unequal costs arise even though the underlying bank is unchanged.

## 3. Why the horizon matters

Put a 16-level slot and a clock of L≥2 positions in E. Each T exchanges the slot and S except at the last clock position, where it leaves them alone. Advance the clock modulo L after every call. The map is one fixed unitary. Start at zero. From the actual signed columns the echo has probability one if neither call skips, and 1/256 if one skips, independently of the hidden slot state. The latter follows because the returned S is independent of the Bell reference. Every clock position is reachable.

If N≤K choose L=K+3. All tested echoes pass, and the next depth reaches a failure. More generally any bounded total-call interaction on S is imitated up to that horizon by choosing a longer clock. A test terminating almost surely on ideal exchange has arbitrarily small distinguishing advantage against some such delayed implementation by coupling through the first L−1 calls. No uniformly positive worst-case statistical gap follows from exact identifiability. Arbitrarily many wholly unused sectors may also be appended with no effect on any permitted history.

For p_n=(1−r)rⁿ the probability of hitting a skip is (1−r²)r^(L−2)/(1−r^L). [The explorer](ground.html) compares a cutoff and a dyadic law of the same mean as the half-geometric. For another explicit choice take p_n=4/((n+1)(n+2)(n+3)), with tail 2/((n+1)(n+2)) and mean one. For any η>0 the normalized power law proportional to (n+1)^(-2−η) has finite mean and skip probability at least a constant times L^(-2−η) from n=L−2 alone.

No finite-mean law can guarantee a positive constant times L⁻² for **every** L. Let b_L be its skip probability. For fixed n and M≤L<2M a skip requires L to divide n+1 or n+2. Each has at most (n+2)/M such divisors by counting quotients and none if n+2<M. Thus Σ_{M≤L<2M} b_L ≤ 2 E[(N+2) 1_{N+2≥M}]/M = o(1/M). In particular liminf L² b_L=0. This is an exact exponent boundary for this family of delayed faults.

[Lean](Reachable.lean) checks reachability induction, the explicit delayed clock and propagation of the two exchange relations to arbitrary words. [Native clock program](reachable.obl) checks the actual turn refinement and separately the supplied clock columns. [Replay](reachable.py) checks the full Bell effects including off-diagonals. The probability and operator arguments are written proofs. No detector was physically sampled.
