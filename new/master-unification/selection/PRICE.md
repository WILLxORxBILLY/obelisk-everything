# Exactly what a returned record costs

[Native derivation](privacy.py) · [Fibre counts](logs/privacy.log) · [Calculator data](data/privacy.json) · [Sharp selection bound](product/README.md) · [Panels and frame uncertainty](PANELS.md) · [Actual repeated contact](parity/README.md) · [Occurrence experiment](TWIN.md)

## 1. A common experiment

Use the [repeated contact](parity/README.md#2-the-same-calibrated-contact). The following coordinates are adjacent mathematical language for the returned comparisons. The dimension is d=2ᵐ, the actual signed fixture has m=4. With u the four shift signs and v the four phase signs, the net address b=(u,v) is uniform on V of size d² and independent of the initial input including spectators. Up to phase the branch action is J_b=ZᵛXᵘ on the payload. This particular contact has h=f=1, ε=0 and mixes in a single completed call.

Give a downstream selector one answer q(b)=u·v. This is a **single binary record**. It is the symmetry bit of J_b, equivalently the charge of b. It has the same nonsingular polar form as the comparison, with majority at zero. For N contacts the label is the XOR of N addresses. Computing the charge of this XOR includes the cross-comparisons, not only the N individual charges.

Here is one way to physically encode that answer in a history. A trusted local controller having the full private net address executes A or B from [the paired experiment](TWIN.md#1-what-is-forced) according to q. Both have the same G, which can be inverted on the output. This extra operation leaves the nominal reset unchanged. An interior meter reads the program choice and restores G even on an entangled input. The meter record, if forwarded, allows selection. All other label, program and storage records must stay out of reach. In this experiment the controller computes q and chooses the pairing. A word's integral sign need not equal the charge of an arbitrary payload. No laboratory occurrence is assumed.

Withhold delivery on one answer, deliver identically on the other. In XI this can be done by refusing every slot on failure and transmitting normally on success. No live error term is necessary. The resulting channels are exactly [the two transpose-depolarizing channels](intake/SELECTION.md#the-same-filter-on-the-calibrated-higher-order-source). A Bell input yields conditional trace distances 15/32 and 17/32 from tracial replacement. Even a perfect XI wire operation on every success cannot rule this out.

**The task.** Keep the *unconditional* service channel exactly the same and guarantee tracial replacement against the **accepted spectator** for every selector on the declared record, on every positive-probability branch. This allows an additional randomized correction at the receiving end, before conditional delivery decisions have any other access to the data. It forbids a shortcut that changes the service to a known pure output. It does not require conditional recovery of the old input, which is a different target.

## 2. Exact criterion for any accessible record

Suppose that, given b, the only new record exposed to the selector has quantum state ρ_b. This model includes classical histories, the orthogonal waste sectors, and the result of any specified processing of those sectors. It assumes a classical random-unitary decomposition with fresh b. A coherent purification of the actuator before formation of such a record can be more powerful. Use the [general product bound](product/README.md) in that case.

Let a trusted controller choose output address y via a stochastic matrix P(y|b), implementing J_y J_b⁻¹ on the live data. All its private records are isolated. The complete target holds for **every** effect on the accessible record iff

    Σ_b P(y|b) ρ_b = ρ̄       for every y,    ρ̄ = (1/d²) Σ_b ρ_b.        (1)

Indeed the unnormalized weight on y under effect F is tr[F Σ_b P(y|b)ρ_b]/d². A Bell input makes the d² alternatives orthogonal. Its conditioned law must be uniform. This proves necessity by separation of matrices by effects. Conversely (1) gives uniform addressing and factorization from the record. It works even if the selector also holds an initially correlated side system independent of b and of the conditional recording channel. The uniform action factors off I/d before its effect on that side system, allowing the spectator marginal to change.

For an effect on the displayed record alone of probability p>0, the exact worst conditional trace distance, attained by the Bell input, is

    Σ_y |tr F(Σ_b P(y|b)ρ_b − ρ̄)| / (2 d² p).

The triangle inequality gives the upper bound. Without a lower limit on p the supremum is the largest eigenvalue, maximized over subsets S of addresses, of

    ρ̄^(−1/2) [Σ_{y∈S}(Σ_b P(y|b)ρ_b−ρ̄)] ρ̄^(−1/2) / d²

on its support. This follows from the subset formula for total variation and the Rayleigh quotient, with an effect proportional to a rank-one projector after whitening. It is an exact criterion, potentially exponential in the number of addresses. The classical special case is a weighted version of the native fibre question. Mere nonempty support on both sides is insufficient.

## 3. Three prices of the same charge

### No private access to b

Allow an independent **unreversed** random grade z on the output, with law μ. Then y=b+z. Write χ_a(b)=(−1)^B(a,b). Orthogonality gives the exact criterion from (1),

    (Σ_z μ(z) χ_a(z)) (Σ_b χ_a(b) ρ_b) = 0   for every a≠0.

If the record is r independent linear signs, precisely the nonzero characters in their span must vanish in the first factor. The projection of z onto those signs must be uniform. It takes r fair bits, achieved by a linear right inverse. If the record is q, its difference of two indicator functions has every character sum equal to ±d. Sum first over v to see this, or translate the quadratic. Thus a single charge bit forces the **full uniform d² masks**, costing 2m bits.

There is a stronger statement. Even allowing any postprocessing channel that sees only the quantum payload, either charge-conditioned channel Φ_± is invertible as a linear map. On traceless matrices it is ±transpose/(d±1) and it fixes I. Postprocessing must take it to the tracial replacement D. Since D Φ_±=D, the **only** solution is D itself, even if one chooses the postprocessor based on the charge. D has Choi rank d². Eight random signs at d=16 are necessary in a random-unitary implementation and sufficient by XI's common mask stock. This lower bound concerns the size of a unitary mixture or pure dilation. A fresh tracial register and a swap use another contract. The endpoint-preserving XI wire masks are undone on receipt and cannot be counted toward this irreversible averaging.

### Full private b and reversible recoding

Allow s independent fair binary readings and k distinct paid product nodes in an XOR and AND circuit mapping (b,seed) to a new address y. Include the constant one. The old charge q may even be made available free. Require y uniform conditional on each q, exactly the operational target (1). For each seed the construction below is a permutation of b. The lower bound needs no permutation premise.

**The sharp region in this circuit model is**

    s ≥ m+1,                  s+k ≥ 2m.                                  (2)

In particular the actual 256 cases give the four nondominated costs below. The product count prices forward recoding with raw bits. Computing q, applying the pulses and removing scratch have distinct costs.

| Fresh signs s | Products k | Preimages per output with q=0 | With q=1 |
|---:|---:|---:|---:|
| 5 | 3 | 17 | 15 |
| 6 | 2 | 34 | 30 |
| 7 | 1 | 68 | 60 |
| 8 | 0 | 136 | 120 |

**Necessity.** There are 2^(m−1)(2ᵐ±1) labels of each kind. The number of seeds times either count must be divisible by 2^(2m). The odd factor forces s≥m+1. Next express every output bit as an affine combination of b, q, the s seeds and the k gate values. If s+k<2m, some nonzero output parity cancels all seed and gate coefficients. It equals an affine function of b possibly plus q. On each charge cell it is either constant or unbalanced, by the nonzero character sum. This contradicts uniformity. This proof counts all nonlinear control including any table whose output depends on the address. A free arbitrary dispatch table would change the bound.

The failed parity implies a quantitative obstruction. With s+k<2m, on the minority branch the Bell distance is at least 1/[2(d−1)] and on the majority branch at least 1/[2(d+1)]. The corresponding character has magnitude at least 1/(d∓1) under conditioning. With 2m−1 fresh signs added on a fixed hyperplane and no products only one character remains, attaining both floors.

**Sufficiency.** Take 0≤r≤m−1. Retain the r answers

    w_i = v_{i+1} + u_i + u_i v_i,                  i=1,…,r.

Write the other 2m−r coordinates as (u₁,…,u_m,v₁,v_{r+2},…,v_m). Add independent fair signs to those coordinates only. Concatenate them with w to make y. At a fixed seed undo the additive shifts and recover v₂,…,v_{r+1} in increasing order from w. Thus the map is a permutation at every seed.

The w's are uniform, since this change of coordinates is invertible. For any nonempty subset S of retained coordinates, the sign sum of q+Σ_{i∈S}w_i vanishes. Pick any i in S. The term u_i v_i cancels and u_i occurs linearly exactly once. Flipping u_i pairs opposite signs. Therefore all nonconstant characters of w vanish even conditioned on q. Adding the fresh signs to the remaining coordinates proves (1). This uses r products and 2m−r signs as claimed.

The construction is uniform in m. A forward circuit uses O(m) Boolean operations and r products. Compute the w's in descending order in place by reversible XOR and Toffoli updates on the v registers. The inverse uses r products in increasing order. A copied control address, old keys, raw labels and waste from the physical actuators require separate isolation. For m=4 the correction grade is y+b, by XOR after chart conversion. [XI's 256-entry table](../matching/data/mask.json) supplies it up to scalar by two squared actors, four positive pulses. A supplied private lookup for this **physical dispatch** is outside the recoding count. Five signs can use nine reads and 56 intervening turns on [VIII's protected detector](../reset/SENSOR.md), with the first four outcomes isolated. Any leakage of the remaining carrier invalidates the private seed assumption.

### Arbitrary classical record sizes

If the exposed record is any deterministic partition with nonempty fibre counts n_j and the controller has unrestricted private access to b, the exact fixed number of fresh fair signs is

    2m − log₂ gcd(n₁,…,n_l).

Indeed 2^(2m) must divide 2^s n_j for every j. The gcd g divides 2^(2m). Divide each fibre into g equal packets. Form g groups, each taking the corresponding packet from every fibre. Keep the group and cyclically rotate each position inside its group by the same fresh uniform shift among 2^(2m)/g offsets. Every seed gives a permutation. At each output the fractions are exactly n_j/2^(2m). This establishes the claim even against general stochastic circuits driven by a fixed fair seed. It does not price the arbitrary packet lookup. For q, g=2^(m−1), and the triangular circuit computes these groups with the minimum nonlinear work. For a linear syndrome of rank r the result is r. Thus equal output widths alone cannot price the repair.

### Restriction to affine action preserving the comparison

Even with access to b, if each seed is only allowed an affine symplectic permutation of b, the full 2m signs are required. In output coordinates the transported charge has the same polar form, hence equals q(y)+B(a,y)+c for a unique a. Majority at zero fixes c=q(a) by the sign sum. The transported charge is q(y+a). Independence requires a mixture of these translates with constant mean sign at every y. The nonzero Walsh coefficients force the translation addresses a to be uniform. Translations attain the bound. This establishes the precise advantage of the nonlinear freedom over this menu.

## 4. Native derivation, controls and limits

[The actual program](privacy.py) consumes the terminal readings and their four-turn repair in E and U. It dualizes the two returned frames exactly as in [the parity contact](parity/README.md). The X and Z address coordinates come from those comparison rows. The [cell experiment](data/CellsE.obl) issues charge as an XOR of four products, asks for force and tests seven-coordinate coverage. The least collision is (1,254) in both charts. The host tries all eight local rules v_{i+1} + a u_i + b v_i + c u_i v_i, ordered by a+2b+4c. Both answers occur behind every retained three-bit record in this menu. Actual counts reject all four linear rules. For the first, the 136 majority cases split 24,16,16,16,16,16,16,16. Rules 5,6,7 split them 17 each. The [paid-choice bank](data/ChoiceE.obl) proves all unpaid choices fail and that paid choices can give either outcome. The host selects rule 5, the first success in the declared order. Its cancellation explains the general argument. The probabilities above follow from counting given the uniform label source.

[The native inverse](data/Inverse.obl) checks all 8,192 least-sign input/seed pairs by reconstructing all eight input coordinates. The [full replay](logs/privacy.log) checks 122,880 input and seed pairs per chart across the four costs, not 122,880 hardware trials. [Lean](Dispatch.lean) covers scalar and Boolean components. The all-rank proof is written. No in-place access to an unknown quantum address is inferred. The controller must retain the classical address privately, and the selector must get exactly the priced record. Sending a second correlated record, even one that is individually independent of the payload, requires retesting (1) on their joint state.

For a perfect recoded source and the [XI guarded wire](../matching/WIRE.md), all good accepted terms factor as I/d times their own spectator marginal under this ingress contract. With p>0 and b_bad the accepted nonidentity mass, the conditional distance to replacement against the accepted spectator is at most b_bad/p ≤ min(1,(1−p)/(112p)). If the actual record cannot be characterized, use the [arbitrary-exposure and last-discard bounds](product/README.md#2-imperfect-mixing-and-the-last-exposed-discard). No result turns one accepted sample into a lower bound on p.
