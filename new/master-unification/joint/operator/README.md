# Two more returning shares can turn a tiny meter error into full selection

[Native derivation](issue.py) · [Reader results](native.log) · [Matrix and rational checks](check.py) · [Lean components](Operator.lean) · [Contact](../../selection/parity/README.md#2-the-same-calibrated-contact) · [Original criterion](../../selection/PRICE.md#2-exact-criterion-for-any-accessible-record)

A proper subset of the 2N Bell shares in Master XII is always tracial, even conditional on the net address b. Suppose an occurrence bit also returns. Its error frequency is certified **at every b**. The full Bell waste, before the occurrence bit is seen, still has exactly the earlier state at each b. How much may the two records jointly reveal?

For d=16 and k shares returned with the meter the sharp noise amplification in the experiment below is

| k, restricted to k < 2N | Effective alphabet r | Error at which any single address can be isolated |
|---|---:|---:|
| 0 or 1 | 1 | impossible in this bank |
| 2 or 3 | 256 | 1/256 |
| 4 or 5 | 65,536 | 1/65,536 |
| 6 or 7 | 16,777,216 | 1/16,777,216 |

Here isolation means choosing a positive-probability event specific to a chosen address, allowing a different admissible coupling for each target. Even above threshold, the maximum probability of guessing the whole uniform address without abstaining, optimized over admissible couplings at d=16, is only 2/256. The two tests measure different resources.

## 1. Native derivation before the operator lift

Use [§4.1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/algorithm-20261223/ALGORITHM.md#L1143-L1190). Reissue [E](data/FibreE.obl) and [U](data/FibreU.obl) on all 256 addresses, producing charged actors by hits and deriving q from four products and three otherness operations. The question h is whether the three retained rule-5 comparisons of [Master XII](../../selection/PRICE.md#full-private-b-and-reversible-recoding) are zero. On the five-sign construction this is the indicator of one of eight disjoint groups of 32 possible output addresses. The charge alone has the least twin (0,9) in both charts. Counts by q=0,1 are 119,105 on h=0 and 17,15 on h=1. Thus all four types occur and h is balanced *across charges* in the sense that either charge gives probability 1/8 of h.

Now offer one independent uniform Bell label z among 256. Keep the meter separately calibrated by allowing exactly one flipped reading per address. Seek an event that selects h on the same occurrence. The [native policy bank](data/PairFlag.obl) tensors the four occupied types with all 256 labels. Permit the flip at z=0 or z=1 as a function of type. Read zero and one indicators and the imperfect meter. The host asks the reader for coverage of q, h and [z=0]h under each of the sixteen policies. It reissues the resulting judgments and their inversions. The reply is

* Rules 0 and 15 force q.
* No rule forces h.
* Exactly 6 and 9 force the gated question [z=0]h.

Here the four rule bits are indexed by 2q+h and a set bit places the flip at zero. Rule 6 sets this bit to q XOR h, so at z=0 the meter **is h**. At z≥2 it is q and the h twin (2,258) survives. Restoring the original multiplicities gives 32 successes among 65,536 pairs on the event z=0 and meter one. Every address still flips exactly once. A Bell input on this event has distance **7/8** from replacement after the five-sign recoding. The comparison uses the chosen classical address group and actual retained label. The derivation makes no assumption that physical meter noise necessarily depends on it.

The price of this example includes access to one complete Bell pair, its label or an equivalent measurement, and a conditional flip actuator. For N≥2 the first contact label is uniform even after conditioning on the net b. A late meter can use a retained copy, then release the meter and the pair while withholding every other record. No backward influence on a previous physical contact is necessary. The delayed record is an allowed implementation within the uncertainty class below. A meter known to have committed before such dependence was possible would have a smaller class.

## 2. Physical and mathematical hypotheses

Let d=2ᵐ≥2 and D=d². At each b in the uniform D-address bank the live memory acts by J_b=ZᵛXᵘ on the input, also for entangled inputs. In the installed d=16 example the binary fact q(b)=u·v is encoded by which of [two calibrated programs](../../selection/TWIN.md) was executed. After restoration only its imperfect classical report M may meet the waste. Equivalently use any occurrence bank whose fact agrees with this partition. This is a *supplied binding*. Equal gates do not enforce it. No assumption about the relative frequencies of candidate devices is made.

At b the **entire** 2N-share state is required to be

    ω_b = Π_b / d^(2N−2),     Π_b = D⁻¹ Σ_a (−1)^B(a,b) J_a^⊗2N .

These projectors arise from the [repeated contact](../../selection/parity/README.md). Each consists of the product Bell labels with XOR b, for **any pairing** of the shares, because the defining tensor powers are permutation-invariant. Every proper reduction is tracial, by tracing a missing factor. The marginal of M at b equals q(b) with probability 1−ε, with 0≤ε≤1/2. Allow every classical-quantum extension of these two specified marginals at each b independently. In particular the unnormalized block on M=1 may be any operator 0≤G_b≤ω_b with mass p_b=Pr(M=1|b). The conditional actuator record and the live input are separate given b. The private recoder y has law P(y|b) independent of this extension given b. Expose only M and k<2N designated shares. Effects may be quantum joint effects on these returns. Do not supply the actuator purification to the receiver.

These are finite-dimensional real or complex experiments. States, probabilities and event fidelity enter here, after the discrete comparison. They are additional structure. If the calibrated state is only the marginal of the k returned shares and no parent ω_b is imposed, the odd-share gain in the following theorem need not hold.

## 3. Exact response theorem

Set r=d^(2⌊k/2⌋). The **set of all acceptance vectors** t_b achievable by an allowed coupling and a single common effect is precisely

    t_b = (1/r) Σ_{z=1}^r [ f_1(z) x_b(z) + f_0(z)(1−x_b(z)) ],
    0≤f_i(z), x_b(z)≤1,           Σ_z x_b(z) = r p_b.

This equality concerns one common binary decision at a time. It does not require simultaneous simulation of incompatible positive operator-valued measurements.

**Upper bound.** On the 2N-share sector each J_a tensor power is scalar. Thus G_b is invariant under collective conjugation. Its k-share reduction is invariant under J_a^⊗k, and lies between zero and I/dᵏ. Write X_b for dᵏ times that reduction. Twirl both blocks of the decision effect by the same collective conjugations without changing the probabilities. For odd k every invariant operator is I_d tensor a matrix on d^(k−1) dimensions, in the same coordinates for all operators. Indeed on the k computational indices take their XOR as the first index and their k−1 differences from the last index as the rest. This is a bijection for odd k. Collective shifts act only on the XOR, as do collective phases. Commutation with phases forces block diagonality, and shifts equate all blocks. For even k use the whole dᵏ-dimensional space. In either case X_b and the effects reduce to positive contractions on r dimensions, with normalized trace p_b for X_b. Diagonalize the difference of the two effects. In that basis only their diagonal entries f_i(z) and the diagonals x_b(z) enter the acceptance vector. This proves necessity, including k=0.

**Attainment.** Pair off 2⌊k/2⌋ selected shares and complete to a pairing of the full waste. At least one pair remains outside the paired selection. The Bell label tuple z of the selected pairs is uniform over r possibilities given b. Assign report one with probability x_b(z) and leave the full Bell ensemble otherwise unchanged. Reading z and the meter and accepting with probability f_M(z) implements the formula. This is a classical mixture over orthogonal sectors, with permitted private controlled preparation. On the original chronological pairing, if only classical dependence on its labels is allowed, the exact same proof gives r=Dᶜ with c the number of *intact* returned pairs. An isolated half then carries a tracial factor under every such extension. The larger formula allows arbitrary couplings preserving ω_b, including re-pairing.

**Consequences.** With k=0 or 1, x_b is fixed at p_b. With k≥2 the largest normalized response in one meter block in any one direction is min(1,r p_b), the smallest max(0,1−r(1−p_b)). These follow by filling the other r−1 slots. They are jointly attainable over b at the same distinguished z, distributing the remainder uniformly elsewhere.

## 4. Sharp heralding threshold, including calibrated correlation

Take any nonempty target set H whose complement contains both charges. A herald is a positive acceptance event possible only at b in H. Optionally impose a separate calibration at **each b** that the trace distance of the full meter and waste from their product is at most δ. Set δ=1 if no such bound is supplied. Then the largest unconditional mass of a herald, allowing zero if none exists, is exactly

    2u |H|/(rD),       u = floor( min( r ε, r δ/[2(1−ε)] ) ).

**Proof.** The additional calibration in §3 is precisely the restriction Σ_z |x_b(z)−p_b|≤rδ for the effective model. Necessity follows by contraction under reduction and pinching. The factor of two from the two classical meter blocks cancels the one-half in trace distance. The Bell construction realizes this distance even on the *whole* waste because the z sectors are orthogonal.

Let A be the slots where f_1 is positive and B those where f_0 is positive. At every excluded address the variables x are zero on A and one on B. The sets are disjoint. Use an excluded q=1 address. Its total deficit available from one is rε, so |A|≤rε. Its total negative deviation from p_b is at least |A|(1−ε), which must be at most rδ/2 by the trace constraint and preservation of mass. An excluded q=0 gives the same bounds on B. Thus the conditional acceptance probability is at most 2u/r.

Conversely choose disjoint A,B of size u. On H set x equal to one on A and zero on B. On its complement interchange the assignments. In both cases set the remaining slots uniformly to (r p_b−u)/(r−2u), possible since ε≤p_b≤1−ε. When 2u=r no remaining slots are needed and p_b=1/2. The sum of absolute deviations is exactly 2u(1−ε). Accept on M=1 in A or M=0 in B. This attains the formula. ∎

For ε=1/256 and one intact pair the direct native rule 6 already achieves both directions. Use z=0 with M=1 **or** z=1 with M=0. Both identify h=1. The mass is 1/1024, twice the one-slot demonstration in §1. At these parameters even the full-state tolerance δ=510/65,536 suffices. Calibration below this threshold forbids this *exact* group herald. Bias on a more frequent event can remain.

## 5. Exact postselected bias

Write U for the uniform law on D outputs, P_b for the recoder row. For an attack restricted to the records above, Bell-input conditional trace distance is exactly the total variation of the mixture of P_b with weights proportional to t_b from U. By convexity this is also the worst over all input states with a spectator. This uses [orthogonality of the signed Bell outputs](../../selection/PRICE.md#2-exact-criterion-for-any-accessible-record) and positive acceptance.

Assume k≥2 and δ=1. Set α=min(1,r ε) and β=1−α. The worst conditional bias over all couplings, tests and positive-probability events is

    max over i=0,1 and H⊆V of
    TV( [β Σ_{q(b)=i} P_b + α Σ_{b∈H} P_b] / [β n_i + α |H|], U ),

omitting a zero denominator, where n_i counts charge i. In fact a test is a nonnegative mixture of individual meter-slot responses. Conditioning converts this to a convex mixture, so one slot suffices for the supremum. In meter block i its responses, up to the common factor 1/r, are exactly β [q(b)=i]+α h_b for arbitrary 0≤h_b≤1. This follows from the interval in §3 since r≥2. A mixture of vertices of this box is again a mixture after conditioning. Each displayed candidate has acceptance (β n_i+α |H|)/(rD). A demanded acceptance floor may exclude the maximizer. The exact §3 model remains applicable with that constraint.

At rε≥1 the answer is max_b TV(P_b,U), by taking H a singleton. Thus the optimum over all recoders using s fresh fair signs is

    max(0, 1−2ˢ/D).

A row has at most 2ˢ possible outputs. Independent addition of a uniform 2ˢ-element subset (or all D when s≥2m) meets the bound with reversible operations at fixed seed. This is an exact minimax statement about the worst conditional bias. The adversary's optimal event can be rare.

For the [triangular Master XII recoders](../../selection/PRICE.md#full-private-b-and-reversible-recoding), let L=2ˢ, g=D/L and m+1≤s≤2m. Each of g input groups of size L produces a uniform distribution on its own disjoint L-element output group. Charge-conditioned addressing is uniform. In this menu the preceding formula reduces at every noise level to

    max_{1≤j≤g}  α j L (1−j/g) / ( β min(n₀,n₁) + α j L ).

Indeed each mixture is uniform inside each output group. For fixed j output groups the excess probability on them is maximized by including exactly the addresses feeding those groups in H, and using the smaller charge cell for the uniform background. This is an exact interpolation for these recoders. At any ε>0, even below the herald threshold, **exact protection** against all couplings forces every P_b=U. Apply the general formula first with H empty if β>0, then with each singleton. Conversely constant uniform rows always suffice. Even imposing any positive δ at every b leaves this exact-protection lower bound unchanged. Indeed take x_b(z)=p_b for every slot. At any single b perturb the first two slots by opposite nonzero amounts at most min(ε,rδ/2), leaving the other addresses unchanged. Comparing the one-slot tests before and after perturbation forces P_b=U. The variable here is the admissible joint state, so exact protection must use the same recoder throughout. For k≤1 only the meter can matter and the charge-private recoders remain exact.

## 6. What is actually readable without abstaining?

Take δ=1 here. A support question is forced when one physical read reports its answer exactly on every admissible address. With k<2N and ε<1/2, a nonconstant bit can be forced by *some* coupling only if it equals q up to complement, and that possibility occurs iff r ε is integral. More precisely, the smallest error for q over allowed couplings and reads, with equal priors on the two charges, is

    distance(r ε, integers) / r.

Use the §3 reduction and write s=r ε. For a q=0 case the vector x has entries in [0,1] summing to s. For a q=1 case the corresponding vector y sums to r−s. Group averages obey the same constraints. The total variation distinguishing these two meter-slot laws is Σ |x−y|/r. For a set of l coordinates, the maximum sum of x−y over the set is min(l,s)−max(0,l−s). Twice that quantity minus the total 2s−r is r−2|l−s|. Fill x from the front with ones and at most one fractional coordinate, and take y=1−x. This realizes the optimum. Equal-prior binary testing gives the formula. To force a different bit some two addresses of the same q must have disjoint meter-slot laws. That requires every x coordinate to be zero or one, with complementary assignments at these addresses. Equal total mass then forces ε=1/2. At that endpoint and even r any chosen bit can be encoded by complementary halves. The k≤1 case still has r=1.

Moreover no coupling can give unconditional guessing probability above 2/D for the full uniform address. Each conditioned record is bounded as an operator by I₂⊗I/dᵏ, so summing its success against the guessing measurement gives at most 2/D. At d=16, k≥2, this is attained even at fractional rε. Choose two distinct addresses in each charge class whose error probabilities on z are supported on disjoint halves of the alphabet, using value 2ε on the appropriate half. For each z and reported charge choose a corresponding address whose error is zero there. Each (z,M) thus has a guess achieving the upper contribution 1/(rD). Other addresses can obey any allowed schedule. Here δ=1. Full heralding freedom and full address recovery are therefore very different tasks.

## 7. Arbitrary separately calibrated supports

Outside the Bell model suppose only the two separate conditional states μ_b and τ_b of meter and return are fixed, with arbitrary joint density at each b independently. Let W_b be the tensor product of the real spaces of traceless Hermitian matrices on their supports (for a classical factor, use the diagonal subspace). For fully real symmetric bipartite matrices use local traceless symmetric spaces and include also the tensor products of local skew-symmetric spaces when both ports are quantum. There are no such skew terms for a classical meter. In the space of allowed matrices W_b is precisely the direction space of fixed-marginal perturbations. Positivity first confines all extensions to the product support. Expansion in local trace and traceless bases gives the kernel of both partial traces, and the product state is strictly positive there, admitting sufficiently small perturbations in either direction.

A recoder protects conditional replacement for all joint extensions iff for every y

    Σ_b (P(y|b)−1/D) μ_b⊗τ_b = 0,
    P(y|b)=1/D at every b with W_b nonzero.

Take the product baseline in the Master XII criterion and perturb one address at a time. Conversely subtracting the baseline kills every allowed perturbation. Thus **one address with two mixed marginals already costs all 2m fresh signs** for exact protection under a fixed fair seed model, even with arbitrarily small positive perturbation tolerance at that address. If the available measurements are restricted, intersect the conclusion with their actual separating power. For example if the whole Bell parent is fixed, a one-share return is protected by the collective constraint in §3 and this unrestricted coupling result cannot be applied to the reduced marginals in isolation.

For additional exact linear joint calibrations preserving the product baseline, write L for their map on the direct sum of the W_b. Then for each output y the linear map (H_b) ↦ Σ_b (P(y|b)−1/D) H_b must vanish on ker L, equivalently its adjoint range must lie in the range of L*. This is necessary by two-sided perturbation and sufficient by subtraction. If a feasible non-product reference replaces that baseline, restrict each factor-pair perturbation to the support of a feasible tuple of jointly maximal total rank and use its actual matrices in the baseline equation. Such a tuple contains the support of every feasible tuple, since otherwise averaging two feasible tuples increases total rank. The restricted kernel must include the partial-trace constraints explicitly. These criteria give algebraic tests when the calibration map and admitted supports are known.

## 8. Verification and cost

Run `bash replay.sh /path/to/obelisk-lang` here with Python, NumPy and Lean 4.36 on PATH. The [replay](replay.sh) regenerates all reader receipts, checks the opposite polarities twice, and compares [operator controls](check.log) and [eight Lean components](lean.log). Lean covers individual Boolean, scalar and perturbation steps. The operator representation, herald thresholds and minimax proofs are written. [Matrix checks](check.py) independently test every proper prefix size on d=2 sectors through six shares, including non-diagonal positive operators, and rational examples of the formulas. Permutation symmetry gives the same bounds for other designated subsets. The direct finite native bank uses both d=16 charts. No hardware result is claimed.

A fixed policy above needs the net classical address, access to the paired labels during calibration and a report path. For the actual chronological realization, reading each paired label can use the inverse Bell preparation of [Master XII](../../selection/parity/README.md#2-the-same-calibrated-contact) then 2m classical bit reads. A predicate on a designated label tuple can be tested with O(km) Boolean operations and a running match bit, assuming the labels and required detector access. A general table of x costs D r real entries before precision choices. Arbitrary non-dyadic conditional probabilities require a corresponding preparation resource. The explicit one-error example is deterministic given the label. The general conditional-bias formula has 2·2ᴰ candidate vertices before exploiting symmetry, while the displayed group formula needs g rational evaluations. Standard results of quantum binary testing, trace-distance contraction and signed Bell algebra are used as existing tools. No general literature priority claim is made.
