# What can two GHZ records tell us about order?

[Unordered networks, circular order and distance](Network.md) · [First calculation](README.md) · [Full six-qubit check](history.py) · [Standalone Lean proof](OneLink.lean) · [No-signalling comparison](Retained.md)

Maudlin uses four of eight settings in [The Great Rift in Physics, pp. 23–27](https://arxiv.org/pdf/2503.20067). The other four supply a second observable. Correlate it with one local answer in another experiment. The order of those two readings can matter even when each three-qubit density matrix is exactly the same.

This study adds two labeled triples, a joint preparation, fixed local Pauli measurements, the Born rule and independent settings. It asks what the joint record retains. The experiment can equally be made on two spatial registers. Calling the labels earlier and later requires an emission order. A preferred foliation does not follow.

## Result

For the worked example, reversing the registers gives the following two records. Each entry is an expectation over repeated preparations, except the win probability.

| Reading | Forward | Swapped |
|---|---:|---:|
| Win probability in either GHZ test | 43/44 | 43/44 |
| Local Z mean at Bob in either register | 0 | 0 |
| Odd-setting score D in either register | 0 | 0 |
| Bob first, D second | −8/33 | +8/33 |
| D first, Bob second | +8/33 | −8/33 |
| Difference, D first minus Bob first | +16/33 | −16/33 |

The two preparations have identical reduced states. Any test on just one register fails to distinguish them. A single additional correlation separates their probability laws. Individual trials remain random.

* In the classical simulation below a single register needs exactly one directed setting bit. After free sharing of the first history, the second register needs exactly two fresh setting bits, in either order. Every choice of final receiver works at this point.
* In quantum sequential preparation with a single memory crossing the cut, the optimal joint state needs exactly **three coherent levels**. A classical label alongside a qubit is insufficient. This cost concerns preparing the state with trusted measurements. The classical bits above count communication between labs within a round.
* At perfect GHZ score the quantum signal vanishes. At arbitrarily small positive loss the optimal signal beats the one-link bound.

These are written deductions with exact finite checks. The deterministic inequality also has a standalone Lean proof. No literature priority or live WALL entry is claimed.

## From the signed words to the probe

Use Z for setting 0 and X for 1, with outcomes ±1. The
[existing GHZ module](../../../core/ObeliskV6/Bridges/Games/GHZ.lean) exchanges the names X and Z relative to this game. Write

    M = (ZZZ − ZXX − XZX − XXZ)/4
    D = (ZZX + ZXZ + XZZ − XXX)/4
    B = IZI
    H = (M ⊗ I + I ⊗ M)/2
    Ω = D ⊗ B − B ⊗ D.

M and D are the real and imaginary coefficients of (Z+iX) tensor-cubed divided by four. To sample D choose uniformly among the four odd settings and multiply the three answers, reversing the sign at XXX. To sample B use ZZZ and keep Bob's answer. Estimate the two ordered correlations on different copies. This requires no collective six-qubit measurement.

Let m = ⟨H⟩ and w = ⟨Ω⟩. The mean GHZ loss over the two registers is (1−m)/2. For the fixed Pauli measurements the sharp upper boundary for 1/4 ≤ m ≤ 1 is

    |w| ≤ (4/3) √((1−m)(1+2m)).

### Construction

Write g = (|000⟩−|011⟩−|101⟩−|110⟩)/2, h = ZZX g, and e = B g. The three are orthonormal. On the plane P spanned by g,h, M has eigenvalues +1,−1 respectively, and D exchanges the two vectors. Both operators vanish on its orthogonal complement. This follows immediately from Z+iX = 2 |+Y⟩⟨−Y|. B carries P onto an orthogonal plane, as direct multiplication shows.

For s = ±1 and 0 ≤ t ≤ 1/√2 prepare

    ψ_s(t) = [g⊗g + s t (h⊗e − e⊗h)] / √(1+2t²).

Swapping registers changes s. Tracing out either register gives the same diagonal weights (1,t²,t²)/(1+2t²) on g,h,e. Both registers have zero B and D means. Direct multiplication gives

    m = (1−t²)/(1+2t²),     w = 4 s t/(1+2t²).

The two terms in w are opposite and equal in magnitude. Setting t = 1/8 gives the table. Destroying coherence between the three displayed product vectors leaves both marginals unchanged and sets w to zero. Independent copies of the marginal give the same null. Thus persistence of the individual statistics alone does not orient the pair.

### Why this is optimal

For λ > 0 maximize λH + Ω. For i,j ∈ {+1,−1} let u₊ = g, u₋ = h. The four mutually orthogonal triples

    u_i ⊗ u_j,   D u_i ⊗ B u_j,   B u_i ⊗ D u_j

are invariant. Their diagonal entries are λ(i+j)/2, −λi/2, −λj/2. The first vector couples to the other two with entries +1 and −1, with no other couplings. Outside these triples Ω vanishes and H ≤ 1/2. In the ++ triple the top eigenvalue is

    L = λ/4 + √(9λ²/16 + 2).

For any triple, L exceeds both leaf entries. By the Schur complement its block is bounded above by L exactly when

    λ(i+j)/2 + 1/(L+λi/2) + 1/(L+λj/2) ≤ L.

The ++ block gives equality. Replacing a minus by a plus increases the left side by λ[1−1/(L²−λ²/4)] > 0. Hence the top eigenvector is unique. It is ψ₊(t) with λ = 2(1−2t²)/(3t). Swap gives the opposite sign. These supporting lines prove the bound throughout the open interval. At λ = 0 the norm is √2. At m = 1 both registers must be g, so the state factors. In a longer history of fixed triples each perfect register likewise factors from everything else. For background on going beyond trusted Pauli measurements see [Miller and Shi, appendices B–C](https://arxiv.org/abs/1207.1819). The derivation here uses the specified operators.

For the rational example the entire certificate reduces to

    65 I − 62 H ∓ 12 Ω ≥ 0,     rank 63.

[history.py](history.py) verifies both signs by exact Schur complements on the original 64 coordinates. Each one-dimensional kernel is the corresponding state. The eigenvalue gap above the rest for 62H + 12Ω is at least 17: outside the ++ block H ≤ 1/2 and the norm of Ω is √2, giving 31+12√2 < 48. The other two eigenvalues in that block are negative. The same argument works for the other sign. Thus a measured value S = 62m + 12|w| implies fidelity with the appropriate pure state of at least 1 − (65−S)/17 (squared-overlap convention).

### The memory cut

Assume a source emits one triple, keeps only a register of dimension r plus optional classical randomness, and later emits the second triple. No other entanglement crosses the cut. Every pure branch has Schmidt rank at most r, by expanding that register in a basis. Local discards give a mixture of such branches by refining the discarded indices. For t > 0 the displayed state has three nonzero Schmidt coefficients, and at the interior optimum uniqueness forces that pure state. Three levels suffice by emitting g,h,e correlated with three orthogonal labels and mapping the labels isometrically to g,s e,−s h with the displayed weights in the first emission.

Even allowing mixtures, two levels have squared overlap at most 65/66 at t = 1/8. Project the first register onto the branch's at most two-dimensional support and sum the largest two marginal eigenvalues. Thus S > 65−17/66 already rules out this smaller memory. This is a state preparation bound. A pre-existing entangled pair of registers would itself supply a resource across the cut.

## What the classical simulation must communicate

Before each round allow all earlier results, settings and arbitrary shared randomness to be available everywhere. Current settings are fresh and independent. Within the round allow one simultaneous layer of directed raw setting bits with routes fixed before seeing those settings. Count worst-case bits, with no information encoded in silence or timing. The simulator must match the joint distribution for every setting string. This extends the [one-round model](README.md).

**Lower bound.** With at most one arrow, label its endpoints A,B and spectator C. Condition on the past and the random tapes. The product of the first two signs is some table T(a,b) and C returns V(c). Flipping c from the even to the odd context multiplies the product by the same sign V(0)V(1) for all four pairs. In the order 00,01,10,11 let r be the four even products multiplied by their target signs. Then

    4D = V(0)V(1) [r₀₀ − r₀₁ − r₁₀ + r₁₁].

Perfect play cancels. Each failed setting changes the bracket by at most two. Permutations preserve the definition of D. Thus for any recorded sign R from an earlier fixed context,

    |⟨R ⊗ D⟩| ≤ 2 Pr(second GHZ loss).

The inequality survives averaging because current choices are independent and the second marginal in the target is independent of the first setting. [OneLink.lean](OneLink.lean) checks the deterministic bound with either earlier sign. At t = 1/8 the measured absolute correlation is 8/33 against a ceiling 1/22. For general t the comparison is 2t versus 3t² after clearing the denominator. It excludes one arrow in either temporal order throughout 0 < t < 2/3. This is a statement about the chosen simulator, not a communication requirement on quantum labs.

**First round.** The marginal mixture g,h,e can be sampled with one arrow. Use the original GHZ simulator for g, flip one fixed output for h, or flip Bob's output on X for e. The win probability exceeds 3/4 for 0 < t < 1/2. The four-equation contradiction excludes zero arrows there. At t = 1/2 the score equals 3/4, so this argument only gives the upper bound there.

**Second round.** After any nonzero first result the conditional state has real coordinates αg + βh + γe. Put N = α²+β²+γ². For the two senders A,C their individual means vanish and the pair correlation matrix is

    [[p,q],[q,−p]],     p = 2αγ/N,    q = 2βγ/N.

For a first even context at least one of α,β vanishes because g and h have opposite parities. For an odd context the absolute coordinates are proportional to (1,t,t). Thus |p|+|q| ≤ 1 whenever t ≤ 1/2. This gives an explicit local sampler. With weight |p| assign fair signs with the required relative sign to the two diagonal setting pairs independently, with opposite relative signs on the two diagonals. With weight |q| do the same for the two off-diagonal pairs, with equal relative signs. Use independent fair outputs for the remainder. Either pair involving Bob has zero pair correlations and a fair non-Bob output, so independent single-site samples suffice. These formulas follow by applying X and Z to g,h,e. The checker independently evaluates every conditional measurement at t = 1/8.

All labs know the shared tapes. Each sender transmits only its setting. The receiver can reconstruct both sampled answers and draw the final answer from its exact conditional distribution. This realizes the whole law with two bits. Either register can come first and any lab can be last within that construction. The asymmetry distinguishes preparation order relative to a calibrated sign. It does not choose a unique within-round causal order.

## Replay

From this directory run `lean OneLink.lean`, `python3 history.py`, `python3 retained.py` and `python3 check.py`. The native run uses the local frozen executable or an explicit path. Obelisk Core checks the compression to gg, he, eh with a padding coordinate, using effects (I+H)/2 and I/2+Ω/4. It returns (43/44,41/66) and (43/44,25/66). Its finite operation finds a collision on the first reading and a minimum repair of one added probe. Receipt `f70eee0fb64c28e513fb64c08b24a80525f737e0fb446110a6b26814f36651f8`. The independent Python check uses integer Pauli permutations, rational elimination and all 128 nonzero conditioned states across the two orientations.
