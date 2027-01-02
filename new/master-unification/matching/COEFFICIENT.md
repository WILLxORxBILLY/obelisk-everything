# An explicit quadratic coefficient through the transient crossing

[Exact obstruction](../stability/sharp/README.md) · [Master X power theorem](../stability/POWER.md) · [Native derivation](native.py) · [Directed calculation](coefficient.py) · [Eight-space estimate](FILL.md)

## 1. What is forced

A completed contact uses a fresh uniform visible label i on 16 orthogonal rays. Eight labels use each of two programs σ₀,σ₁. Conditional on the label, the tag is independent of the incoming memory and spectator. A common channel D consumes memory and program, giving Fⱼ(X)=D(X⊗σⱼ). One joint unitary U acts on label and result. Discard the old visible output. The complete participating hidden memory has at most 16 levels. No other wire can subsequently influence the claimed output. For a reduced claim one can instead certify this action on all allowed continuations including correlated inputs. See [the physical cut](SOURCE.md). The update is

    Ψ(X) = tr_visible U [diagᵢ Fⱼ₍ᵢ₎(X)] U† / 16.

Require clean visible rank-one success at least h>15/16 with feedback bypassed, the same U, fresh tracial visible input and some hidden preparation. This forces 16 hidden levels since the pass projection has rank dim E and the input norm is at most 1/16. A pure hidden vector e suffices by linearity. Require ‖Fⱼ(I)−I‖∞≤ε on the **unnormalized** identity for both j, with 0≤ε<1/4. Take f≤‖√σ₀√σ₁‖₁. The bounds may be uniform over any prescribed sequence of such contacts. Choosing a later map using an old record would add a return wire.

    m=1−ε,  c=2√(h(1−h)),  b=1−m(1−c)/8,
    B=b                            if ε<1/5,
    B=max(b,√(2/3+ε))              if ε≥1/5,
    δ=f−B>0.                       In particular δ≤1/8.

**Theorem.** Compute the following positive factors.

    Dₚ=min(p,|8−p|,16−p),    gₚ=(√(Dₚ/16)−√(1−h))²/2     (1≤p≤15, p≠8)
    g=g₁,                    g₈=1/2
    L=(1/16) ∏_{k=1}^5 [(1−(k−1)ε)gₖ/(16−k)]
    r_z=g(1−zε)/(32z)                                      (z=1,2,3,4)
    a₁₁=1/4,                 a₁₀=a₁₁ min(r₁,2⁻³³)
    a₆=a₁₀ r₄ r₃ r₂ r₁
    J=min(1/4,32(1/5−ε)) if ε<1/5, otherwise J=1/4
    K=L a₆ g₆ J.

Every twelve consecutive calls contract trace distance by a factor at most **1−Kδ²**. At N completed calls, half diamond distance to the comparison replacement is bounded by

    min(1,16 exp(−Kδ² ⌊N/12⌋)).

The comparison uses the unique stationary output for a fixed device, possibly biased. For a prescribed sequence it uses that sequence's output on any fixed input. The estimate includes entangled spectators. For target τ∈(0,1), 12⌈log(16/τ)/(Kδ²)⌉ calls suffice. K is conservative. The power is optimal by [the two explicit slow families](../stability/POWER.md#1-perturb-exactly-the-free-native-row). The proof needs no margin between the two critical overlaps.

The older full-range explicit estimate used a threshold proportional to δ² raised to power 96 near the boundary. The sharp power used subsequences with unspecified gaps. Here only the final comparison spends δ². The price of reaching it depends only on h and ε. Keep [the earlier weighted method](../stability/RATE.md) wherever it gives a better count.

## 2. What is supplied and where the algorithm intervenes

Use [§4.1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/algorithm-20261223/ALGORITHM.md#L1143-L1190) and [the original register](../native/README.md). Otherness on comparison bits is XOR. A change is a paid product. Coverage requires every admitted pair orthogonal to the record to agree on the target. The finite construction selects which losses have to be priced. Matrix inequalities, measurement and the rank relaxation are separate.

* Reissue occurrence, both positive cycles, both terminal profiles and the address reversal. The shared axis is 10. The [suffix search](data/Ranks.obl) issues 15 comparisons against 15 nested targets. Only mask 8 at weight eight passes. Its possible decoder weights 0,8,16 give Dₚ by taking a nearest set of the desired size. The count is invariant under simultaneous relabeling. Fourteen interior ranks require a miss.
* At cut six both extreme ranks are at least six. The [surplus problem](data/Surplus.obl) asks whether their total exceeds twelve given their individual surplus bits u,v. Either marginal and their XOR fail on least pairs (0,1), (0,5), (0,6). All four corners occur. One joint bit u⊕v⊕uv and one product are sufficient and minimal in this two-bit grammar. This is a proof decision. The apparatus need not measure the eigenvectors.
* On the larger branch [the capacity program](data/Capacity.obl) constructs the allowed successor sets from both rank tests. The host composes the **returned** sets and asks again after every step. The bank sizes are 14,42,29,15,1. [Step three](data/Future3.obl) still leaves a collision. [Step four](data/Future4.obl) forces complementary eights. This minimum concerns the sum-only relaxation. Surviving abstract paths need not be physical devices. Its successive minimum sums determine the four prices r₄,r₃,r₂,r₁.
* On the smaller branch [the stall test](data/Stall.obl) removes one group constraint at a time. Both are needed in its bank. Only opposite 5,6 and 6,5 incidences survive with order free. [Replay](logs/native.log) includes the opposite judgments.

## 3. The price of a missing direction

For projection P at input and rank-p projection P′ at output write ℓ=tr[(I−P′)Ψ(P)]. Let W=U†(I⊗P′)U. Let A₀,A₁ be intermediate projections and Z their direct sum repeated in the two groups. If their ranks sum to 2p then

    tr[(I−W)Z]/16 ≥ gₚ     for p≠8.

Indeed put N=I⊗|e⟩⟨e| and let e(Y) be the minimum of ‖YN−T‖₂²/16 over rank-p subprojections T of N. The 2-norm is Hilbert–Schmidt. The [clean projection proof](../stability/RATE.md#31-transfer-the-miss-count) gives e(W)≤1−h because the pulled-back pass splits into ranks p,16−p on W and its complement. The eigenvalues of NZN on N are two repeated numbers. The optimal miss is a minimum of affine functions, hence at least the minimum corner cost Dₚ/16. Apply the triangle inequality and ‖W−Z‖₂²=2 tr[(I−W)Z]. If the two ranks instead total 2p+1 the normalized leakage is at least 1/2 by rank alone.

1. **Forward floor.** For rank k≤5 at both ends, ℓ≥[1−(k−1)ε]gₖ. Diagonalize the mean label block of W in each group. The diagonal of Fⱼ(P) has sum k and entries at most 1+ε. Minimizing the miss fills k−1 slots then pays at least 1−(k−1)ε on the kth. Hence the miss dominates this coefficient times that of the top k projection in each group. Apply the preceding bound. For any density with kth eigenvalue λₖ, its output has mass at least λₖ[1−(k−1)ε]gₖ outside its top k. Its next eigenvalue is at least this divided by 16−k. Since λ₁≥1/16, every state after at least five calls has λ₆≥L by using its last five calls.
2. **Omitted eigenvalue.** Across F₀(P),F₁(P) retain the combined largest Cₚ=2p−1+[p=8] eigenvalues with their respective lines, breaking ties arbitrarily. Every omitted eigenvalue is at most **ℓ/gₚ**. Apply the rank estimate to the first Cₚ+1 lines, multiplying their miss by the smallest weight in this enlarged list. The p=8 case uses the extra rank.

## 4. The local transient charge

Suppose both input and both destination projections have rank six with the populations orthogonal at each end. Write ℓ for the larger leakage and y=ℓ/g₆. We claim

    ℓ ≥ g₆ J δ².

Only y<1/32 needs proof since δ≤1/8. Retain eleven lines per population by §3. Each group has at least five for each population, since four eigenvalues bounded by 5/4 and twelve tails at most y cannot carry trace six. In a group with at most ten retained lines, at least six unused directions cost the transient image at least 6(m−2y)>4 by Fⱼ(I)≥mI. Only four transient units are available. Thus each group has exactly eleven retained lines and the two populations have opposite 5,6 ranks. Five unused directions require 5(m−2y)≤4. For ε<1/5 this gives y≥(1/5−ε)/2≥Jδ².

For ε≥1/5 let H span the eleven lines in a group. The six-direction contradiction forces dim H=11. Form V from those unit columns scaled by square roots of their retained eigenvalues. The transient image spends at least 5(m−2y) outside H, so its compression to H has norm at most 4−5(m−2y). The discarded tails have combined norm at most 2y. Hence

    VV†|H ≥ (2−6ε−12y) I_H.

The square column map into H has the same squared singular values on either side. Every diagonal of V†V is thus at least 2−6ε−12y. This avoids estimating angles between the retained populations.

Feed the first population divided by six into the processor. Measure membership in its five-line space from the smaller group. That group's miss is at most 11y/6. In the other group at least one unit of the six-line projection is missed in trace, so the hit is at most 2/3+ε+2y. Root fidelity cannot decrease under this experiment. Consequently

    f ≤ √(2/3+ε+2y)+√(11y/6) ≤ √(2/3+ε)+2√y.

The last inequality follows by rationalizing the first difference and using y<1/32. This proves the claim, including ε=1/5.

## 5. Matching by backward thresholds

Take any two inputs whose outputs after twelve calls have trace distance 1−E. Pull back a final Helstrom projection M₁₂ by the adjoint channels to effects Mᵢ. Each of the two nonnegative errors tr[(I−Mᵢ)ρᵢ], tr[Mᵢσᵢ] is at most E. Suppose E<Kδ². For i=6,…,11 set

    Pᵢ = 1[Mᵢ≥1−aᵢ],     Qᵢ = 1[Mᵢ≤aᵢ],
    aᵢ/aᵢ₊₁ = r_{10−i}    for i=6,…,9.

Each forward state has mass outside its respective space at most E/aᵢ < L g₆ J δ² ≤ L/4096. Thus each rank is at least six by §3. The projections are orthogonal. Write sᵢ for their rank sum. The sum of their two projection leakages into the next pair is at most sᵢ aᵢ/aᵢ₊₁ by the adjoint identity, since outside the next extreme cluster the corresponding error effect costs at least aᵢ₊₁.

**If s₆=12**, take the top and bottom six eigenvectors of M₅. The total error on either such rank-six projection is at most E/L by the eigenvalue minimum principle applied to the corresponding forward state, which dominates L times a rank-six projection. Thus each leakage into cut six is at most E/(L a₆)<g₆Jδ². This contradicts §4.

**If s₆≥13**, consider a step starting at total s≥13, with destination ranks p,q. If Cₚ+C_q<2s, then in some group at most s−1 lines are retained in total. On z=17−s unused dimensions the transient input of trace 16−s must supply at least z(m−(ℓ₁+ℓ₂)/g) by §3. Hence

    ℓ₁+ℓ₂ ≥ g(1−zε)/z.

But aᵢ/aᵢ₊₁≤r_z whenever s≥13+(i−6) for i=6,…,9, since r_z decreases with z. At i=10 use s=16 and a₁₀/a₁₁≤r₁. The leakage upper bound is at most half the required amount. Therefore Cₚ+C_q≥2s. The [returned integer relation](data/rank.json) forces growth by at least one until total 16. From total 16 it forces both ranks eight. Thus cuts ten and eleven are complementary eights.

## 6. Pay once for the final measurement

At step 10→11 both leakages are at most 8a₁₀/a₁₁≤2⁻³⁰. By [the filling estimate](FILL.md) every rank-six subprojection R of P₁₀ has

    P₁₁ Ψ(R) P₁₁ ≥ P₁₁/100

and likewise on Q. For either forward state ρ at ten write P and P′ for its corresponding spaces. Put u=tr[(I−P)ρ]<L/4096. Then PρP has sixth eigenvalue at least L−u, by comparing √ρP√ρ with ρ in operator norm. For any unit v in P′ set G=Ψ*(|v⟩⟨v|). The triangle inequality gives

    √tr(Gρ) ≥ ‖√G P√ρ‖₂ − √u ≥ √((L−u)/100) − √u ≥ √(L/256).

This proves λ₈≥L/256 at cut eleven for both states. Both extreme eights of M₁₁ therefore have total respective error at most 256E/L by the minimum principle. At twelve the final projection and its complement must also have rank eight. To see this, apply the preceding sum test from s=16 with total leakage ≤512E/L<g m. This excludes every pair except (8,8). A zero final rank is impossible since E<1.

At the last step set t=√(256E/L). Then t<δ/4 and t≤2⁻¹⁵ since a₆≤2⁻³⁵, g₆≤1/16 and J≤1/4. The [complementary estimate](FILL.md) gives f≤b+4t<B+δ, impossible. Thus E≥Kδ².

Jordan decomposition of a traceless Hermitian input into equal masses on two states proves contraction in trace norm. Iterate over full blocks. For a fixed device a stationary state exists by compactness and Cesàro averaging and is unique by contraction. For a prescribed sequence compare to its output on a fixed density. For a pure joint input expand over at most sixteen Schmidt terms. The difference from replacement on a diagonal matrix unit has trace norm at most twice the block factor, and likewise on an off-diagonal unit by splitting it into two traceless Hermitian parts of trace norm one. The squared sum of Schmidt amplitudes is at most sixteen. Purification and convexity prove the half diamond estimate.

## 7. Next irreducible cost

The selector took one change. The five rank factors, four growth prices and the saturation step are analytical losses. Computing the formula uses constant many scalar operations in dimension sixteen, with bit cost for directed roots, rational products and logarithms in [the calculator](coefficient.py). No diagonalization of an unknown device is part of service. One ordinary call requires [eight completed grade-six reads, 49 turns](../reset/SENSOR.md), tag formation, D, U and disposal. The bound gives no clock speed or reverse disposal. Improving K requires pricing eigenvalue growth jointly with backward survival, rather than independently taking every rank worst case.
