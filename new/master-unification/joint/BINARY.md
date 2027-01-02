# When reading the occurrence protects the output

[Native search and exact checks](binary.py) · [Reissued judgments](logs/binary.log) · [Nine-frame score](ACCESS.md) · [Bell parent](operator/README.md) · [Audited recoding](AUDIT.md)

Here is a case in which the two certification problems **do** compose. A single classical bit meeting a return with an address-independent marginal has a sharp constraint. If together they report the occurrence perfectly, they cannot distinguish any other addresses within its fibres. At small error the price of losing this conclusion changes from linear to square root when a third Bell share can return. A third *meter outcome* has a different effect. It can destroy the conclusion even at zero decoding error.

## 1. The native search

Use [§4.1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/algorithm-20261223/ALGORITHM.md#L1143-L1190) on the produced [E](data/RulesE.obl) and [U](data/RulesU.obl) banks. Write q for the one versus three packet choice and h for the low bit of the first balanced repair. Counting all 256 cases gives 68,60,68,60 in q+2h order. Thus all four cases occur, and both h values remain equally frequent inside each charge. On a fresh three-valued mark z=0,1,2 the initial report is M=q XOR [z=2]. All 12 cases are admitted. The target beyond q is the gate h [z=0][M=0]. The [reader](data/Outcome.obl) recovers q, yet the gate has least twin (0,2) on the joint record. No function of the current record can repair that pair.

Offer as one more distinction a split of report zero. With ordered inputs (z,h), enumerate the 64 local binary predicates. Form their firing cells by otherness and change, apply the zero-report gate and ask for joint coverage. Retain only rules with the same detail counts at h=0 and h=1 within each q. The first of four successful masks 6,9,54,57 is 6. It marks (z,h)=(0,1) or (1,0) when M=0. Thus one outcome split suffices. On a uniform independent z the meter has error 1/3 before decoding. Its entire refined marginal still depends only on q, and z alone is independent of b. Together they recover q exactly **and** can select h=1 inside q=0, by accepting z=0 with the new detail. With the five-sign recoder this yields distance 1/2 at probability 17/192. The mark is supplied, e.g. by a private uniform three-way choice. A finite fixed number of fair signs alone cannot sample it exactly. The theorem below proves minimality of three outcomes for this phenomenon, allowing even quantum side records.

To test a second repair, keep M binary. Search the 120 actually produced charged profiles for a comparison hit B(a,c)=1 and another profile t≠a with B(t,c)=0. Fold the replies by otherness on the shared positions of two two-site tests. The two-site overlap always cancels. The [three-site E bank](data/OverlapE.obl) and [its U counterpart](data/OverlapU.obl) return (a,c,t)=(1,2,2) and distinguish the one-site overlap, with twin (0,1) on the commuting control. This produces a candidate pair of incompatible readings in the signed installation. The host supplied the menu of supports. The algebra below determines what this new distinction buys.

## 2. A binary rigidity and stability theorem

Take any finite address bank with positive weights and both q values. The response at b has one **classical** bit and a remaining finite quantum register with joint state

    ρ_b = diag(X_b, τ_b−X_b),      0≤X_b≤τ_b,      tr τ_b=1.

Every available side record must be included. For exact rigidity assume τ_b=τ throughout. The proper reductions of the fixed Bell parent in the operator paper meet this hypothesis. No independence between M and the register is needed. A private recoder has output law P_b conditional on b, independent of the records there, with the same uniform average conditional on each q. The action and spectator assumptions are those of [XII](../selection/PRICE.md). An acceptance effect with blocks F₀,F₁ has probability p>0. Let V be the variation of the accepted output address law from uniform, equivalently the largest trace distance from replacement over payloads with a spectator, by the orthogonal Bell test.

Consider any complementary decoder. At M=0 it guesses q=0 by the effect (I+H)/2 and at M=1 by (I−H)/2, for a single Hermitian contraction H. Let R be its actual average error. The decoder and selector are alternative experiments on the same state. Running a destructive decoder first would change the problem.

**Quantum bound and exact consequence.** With the common marginal,

    p V ≤ √(R(1−R))/2.                                             (1)

If any measurement reads q perfectly, a complementary one does too, and the entire joint state is constant inside each q. In particular every selection is harmless after charge-private recoding.

**Classical bound.** If the states are diagonal in one basis, with g equal retained groups feeding disjoint uniform output blocks,

    p V ≤ (1−1/g) R.                                                (2)

The two coefficients are sharp as uniform inequalities. The square-root order remains necessary even for a meter whose own error is fixed at 1/4. These are bounds on the joint mass of bias and acceptance. Dividing by p without controlling p gives no uniform stability as p tends to zero.

**Proof of (1), allowing drift.** Write s_b=(−1)^q, D_b=2X_b−τ_b=√τ_b K_b √τ_b on the support with K_b a Hermitian contraction. Let c=1−2R=E_b s_b tr H D_b, and use the real Hilbert–Schmidt inner product. Put U_b=K_b √τ_b, A_b=√τ_b H. Each has norm at most one. Expansion gives

    E ‖U_b−c s_b A_b‖² ≤ 1−c².

For any output subset J of uniform mass u, set w_b=P_b(J)−u. Then E(w|q)=0 and E w²≤u(1−u)≤1/4. Write L=F₀−F₁ and S=F₀+F₁−I. The acceptance response is

    t_b = [1+tr S τ_b + ⟨U_b,√τ_b L⟩]/2.

Subtract the response with U_b replaced by c s_b A_b and τ_b replaced by τ throughout. This expression depends only on q, so its w moment vanishes. For τ_b=τ only the residual inner product remains. Cauchy–Schwarz and ‖√τ_b L‖≤1 give |E w t|≤√(1−c²)/4. Maximizing over J gives (1).

More generally if every trace distance T(τ_b,τ)≤δ, the extra term is bounded by √(1+c²) δ/2. Indeed the changed baseline operator is S+c s_b (HL+LH)/2. Its norm is at most √(1+c²) by testing unit vectors, using S²+L²≤I from the two effect bounds. Apply trace duality and E|w|≤1/2. This additive drift estimate is sufficient. Optimality of its constant is open.

If a general perfect decoder has q=0 effects E₀,E₁, compare the two equally weighted q classes with their original within-class weights. Their average joint-state difference is diag(Δ,−Δ) since τ is common. The same success follows with H=E₀−E₁, by direct substitution. A zero average error therefore gives a complementary decoder perfect at every address. At c=1 the residual vanishes separately at each b. Thus U_b=s_b √τ H and D_b=s_b τ H. The latter is Hermitian, so H commutes with τ on its support. In particular ρ_b depends only on q. This argument also gives a complementary decoder from an imperfect general one at no loss under **equal class priors**. For unequal priors evaluate the actual R of the chosen complementary decoder.

**Proof of (2) and equality.** Diagonalize the states, discarding off-diagonal entries of the effects. A complementary decoder is a mixture of deterministic rules q̂=M XOR f(z) using independent private coins. For each rule compare to the ideal joint experiment with M=q XOR f(z). Its selection response depends only on q. On each actual decoding error the event probability changes by at most one, and |w|≤1−1/g. Take the weighted mean and then average over rules. For equality, use an independent uniform 256-label z with a mark f=1 on 64 labels. Set M=q XOR f. At q=0 in group zero only, toggle M on i marked and i unmarked labels, 1≤i≤64. The separate meter error stays 1/4 at every b. Accept exactly when M XOR f=1. The excess mass all lands in group zero. Thus p=120/256+R and pV=(7/8)R on the native eight groups.

**Observable certificate.** Test the complementary decoder on the same joint path with the unconditional and nine null pools of [ACCESS](ACCESS.md). For G≤1/2 its measured score bounds (1) by √(G(1−G))/2 and (2) by (1−1/g)G. For G>1/2 use the trivial maximum 1/4 for (1). At G=0 there is no need to audit the eight private groups if the common marginal and binary interface are independently guaranteed. The 270-panel counterexample uses an interior product reference with **positive** decoding error. This is why the two conclusions coexist.

## 3. The first genuinely coherent return

Use the full Bell parent ω_b of [the response theorem](operator/README.md#3-exact-response-theorem), N≥2 contacts, and allow all its joint extensions by M. For k=0 or 1 returned shares the meter can add no correlations at fixed b. For k=2 the reduced meter blocks commute with every J_a⊗J_a. This follows because the full sector is a common eigenspace of the collective words. On two shares these operators have a complete joint Bell basis with distinct comparison characters. Every reduced block is diagonal there and (2) applies. The response theorem for any one effect alone would not prove this simultaneous assertion.

With k=3, use the native choices above in

    X=J_a⊗J_a⊗I,      Z=I⊗J_c⊗J_c,      T=J_t⊗J_t⊗I.

They are real symmetric involutions and commute with all collective words. The single shared position makes XZ=−ZX. T commutes with both. X,Z,T,TX,TZ all have zero trace by the signed basis and the chosen grades. Put Π=I or Π=(I+T)/2, with respective normalized ranks λ=1 or 1/2. Let h be the balanced group bit of §1. Choose C,S≥0 with C²+S²=1 and put

    K_b = s_b (I−Π) + Π [s_b C Z + (−1)^h S X].

This is a symmetric involution. To realize the return, use meter-zero block ω_b [(I+K_b)/2 ⊗ I_rest] on the full parent and the complementary block for meter one. Collective invariance ensures commutation with ω_b, hence positivity. Their sum recovers ω_b. Tracing the other shares gives (I±K_b)/(2d³), since the three-share marginal is tracial. This is an admissible joint preparation or an attached nondemolition sector measurement under the declared operator menu. Unobserved preparation and purification records remain inaccessible. A restriction to merely copying the chronological Bell labels can forbid this realization.

The separate meter error is λ/2 at every address. With H=I−Π+ΠZ the occurrence error is R=λ(1−C)/2. Instead use F₀=(I+X)/2 and F₁=(I−X)/2. Then t_b=[1+(−1)^h λS]/2, giving

    p=1/2,            V=λS/2,             pV=√(R(λ−R))/2.

At λ=1 this attains (1) throughout 0≤R≤1/2. With λ=1/2 and C=99/101, S=20/101 it gives R=1/202 and V=5/101. Even the sharp two-share bound at the same p,R allows at most 7/808. More generally S/(1−C) diverges as C approaches one, so no fixed linear coefficient survives at this informative meter error. Any larger proper return can ignore the extra shares. This establishes a sharp minimum of **three shares** for the failure of a universal linear law. It does not optimize the coefficient at each fixed informative meter error.

## 4. Cost, controls and existing results

A classical bit and the stated proper return are essential. An extra emitted detail, access to preparation records, a substituted source or undisclosed memory changes the algebra. A charge-private recoder still pays its private signs, products, and actual address access. The example needs three waste shares, the private b and the generated h, a coherent two-outcome measurement controlled by q,h with the displayed coefficients, and a separate pair comparison for each alternative read (plus the commuting T test for the sector-dependent decoder). No minimal pulse count or timing law for these operations is inferred. The measured choice that extracts h need not preserve the occurrence read for reuse.

[Replay](logs/binary.log) evaluates all 64 local splits, checks both native overlap banks, reconstructs the three signed permutations on each of 4,096 basis vectors in both charts, checks commutation against all eight generators and tests the rational circle family at 18 parameters and both ranks. It uses O(d³) entries per permutation, in contrast to a dense operator with d⁶ entries. The all-dimensional estimates above are written proofs.

One-bit assisted correlations and quadratic bias budgets have important precedent. [Pawłowski and Winter, Appendix B, (B6)–(B9)](https://arxiv.org/abs/1106.2409) sum squared optimal biases over orthogonal sign queries for a vector encoding. The unit-circle equality here is related to the two-query case. The argument here uses the actual binary block constraint directly. It handles a nonuniform occurrence question, a recoder with arbitrary conditionally balanced outputs, a postselected Bell distance and marginal drift. It then locates the first noncommuting pair inside the specified repeated contact. No general priority claim for a quadratic bias tradeoff is intended.
