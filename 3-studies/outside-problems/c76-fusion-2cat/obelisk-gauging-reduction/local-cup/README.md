# C76 from elementary vacuum loss

**The joint measurement can be removed.** Start with four elementary cups. Let each neighboring pair of cup ends interact locally. Apply the two moving returns. Repeat the local layer and close with the original four caps. A vacuum-selective sink on each pair suffices. The only success event is the final click. No coherent choice of wiring, helper register, intermediate measurement record, individual line label or prepared cyclic sum is used.

This is a construction in an extended physical model. It uses an irreversible vacuum coupling with a specified survival rule. The [old shared-wiring obstruction](../cyclic-preparation/README.md) still holds with its original assumptions. The new detector produces the interference where the return sees it. It need not produce the pure state N+D on the entire Hilbert space.

[Raw Lean proof](Bonds.lean) · [Channel and loss proof](Channels.lean) · [Guard](Probe.lean) · [Native results](verify.txt) · [Loss check](loss.txt) · [Audit](audit.log) · [SHA-256 manifest](SHA256SUMS)

![Cups and alternating neighboring bonds](layout.png)

## Physical operation

A block U = R R* consists of two elementary wires. Write a block as (a,b,m), with quaternion tags a,b and intermediate site m. Its source and target are Y(a),Y(b). The quaternion indices in order are 1,i,j,k,−1,−i,−j,−k. X and Y are the two low bits, respectively. All binary sums of sites and charges are modulo two. A block has 64 choices at a fixed source. Its dual interchanges a,b.

The initial vector T is the uniform sum of four blocks (a,a,m) with a common source, independently chosen at that site. There are two sites and eight choices per cup, giving squared norm 8192. Label the four blocks W,X,Y,Z around a ring. The four pair operations touch elementary wires (2,3), (4,5), (6,7), (8,1). They are disjoint. No operation here needs a Boolean function of two measurement outcomes.

At such a bond the normalized cap C acts on R* R. Its adjoint creates the normalized sum of the eight matched wire pairs at that site. Thus P = C†C is an orthogonal projector. On adjacent blocks (a,b,m),(c,d,r), it vanishes unless b=c and m=r. Otherwise P replaces b,c by a common new g and sums over all eight choices with coefficient 1/8. This preserves the other wires. All device parameters below apply equally to both sites.

### No meter

Let a jump with Kraus map √p C remove the pair into a sector with two fewer wires. The positive survival operator is forced by completeness and the positive square root,

    K†K = I − pP
    K = (I−P) + sP = I − (1−s)P,       s = √(1−p).

This is the no-jump evolution of a pure loss model with a single cap jump, no Hamiltonian and no recycling into the eight-wire sector. At rate γ over time τ the survival equation dK/dτ = −γPK/2 gives s = exp(−γτ/2). The apparatus need not tell the observer whether a jump happened. The final matched cap only accepts eight wires and the intervening dynamics cannot replace a lost pair. Hence an unconditional click comes entirely from K on every bond. There is no renormalization on survival.

Completeness alone fixes K†K. The assumption of a positive single survival operator is substantive. In particular one can add a relative phase or retain a private record. Below we analyze those variations separately. The old grammar cannot automatically implement this update simply because a cap is a morphism.

![Loss and the exact dependence on survival amplitude](loss.png)

For the eight space-time positions let aᵢ = 1−sᵢ. Write d for the product of the four aᵢ on bonds 1,3 at both ends, and n for the corresponding product on 2,4. Let t=0 denote the untwisted case and t=1 the C76 case. The joint probability of the return (i,j) and the final click is

    p_t(i,j) = (d + (−1)^t n)² / 2⁴².

The reference return (−1,j) has (d+n)² / 2⁴² in both worlds. Here −1 is the central quaternion. The eight changing draws give the same difference. With all draw labels erased, the exact difference is

    Pr(click | 0) − Pr(click | C76) = 2⁻³⁷ ∏ᵢ (1−√(1−pᵢ)).

**Every rate may differ.** The fixed-device probability separates exactly when all eight pᵢ are positive. For unknown rates, comparing the two labeled events gives a zero test without calibrating those rates. With equal strengths within each layer, d=n, so C76 makes (i,j) dark even when source and readout strengths differ. With unequal strengths this zero can disappear. The reference difference still works. See [unequal-rate control and 256 layouts](loss.txt).

| Common survival s | Vacuum loss p | (i,j) untwisted | (i,j) C76 | Pooled gap |
|---|---:|---:|---:|---:|
| 0 | 1 | 2⁻⁴⁰ | 0 | 2⁻³⁷ |
| 1/2 | 3/4 | 2⁻⁴⁸ | 0 | 2⁻⁴⁵ |
| 3/4 | 7/16 | 2⁻⁵⁶ | 0 | 2⁻⁵³ |
| 1 | 0 | 0 | 0 | 0 |

All minima refer to exact probability records. These gaps are extremely small. The model provides no practical single-shot guarantee.

## Why two terms survive

Use the [prior two-return geometry](../moving-cuts/README.md). The first draw g has Y(g)=0 and translates WX. The second draw h translates and turns XY. Each compatible draw has amplitude 1/2, with rejection counted as zero. For u=(a,b,m), write

    e(u) = Y(a) XOR Y(b)
    A(u) = (Y(a) XOR m) X(a) XOR (Y(b) XOR m) X(b)
    gu = (ga,gb,m XOR Y(g)).

Require e(w)=e(x)=e(y)=Y(h). Closure gives the same bit on z. The output in rotated order is (hy,hgx,z,gw). The exponent of −1 is

    t [ X(g)(A(w)+A(x)) + X(h)(A(gx)+A(y)) ] mod 2.

Expanding each local operator in I,P gives a subset of the four bonds at each end. For (i,j), every block changes site. A block touched by neither selected bond still has equal tags, so cannot contribute. The only remaining subsets are the two alternating matchings, triples and the full ring.

* Bonds 1 and 3 produce D/64, where D sums (u,u*,v,v*) with equal sources. Bonds 2 and 4 produce N/64, where N sums (u,v,v*,u*) with compatible sources. Each admitted term has a unique original tag tuple.
* Three or more hits force equal middle sites and matched tags across every bond. This conflicts with the returned caps. In particular h flips two middle sites and multiplying by i has no fixed quaternion tag. Bonds.fault and Bonds.filter rule out these terms on either side.
* On N,D the remaining raw contraction matrix is diag(64(−1)^t,64), by Moving.components. The two projector factors per end contribute 1/64 each, the normalized source and cap contribute 1/8192 together and the draws give 1/4. This yields the displayed probability.

The excitation need only agree with a coherent combination **after contraction**. The extra terms elsewhere are real and were retained in the [32-draw census](draws.json). The changing draws have g in {i,−i} and h in {j,k,−j,−k}. The other 24 show no change.

## The exact local count

![All outcomes and all-label probability record](records.png)

For comparison, replace the sinks by sharp single-pair vacuum tests with both outcomes discarded, ρ ↦ PρP + (I−P)ρ(I−P). The normalized Gram matrix of the I,P coefficients is [[1,−1],[−1,2]]. Every off-diagonal contraction between alternating masks requires all four bonds at both ends. Disabling any one makes the two alternatives distinguishable in the expansion.

| Observable | Untwisted | C76 |
|---|---:|---:|
| (i,j), all eight complements | 1/2⁴⁰ | 0 |
| (i,j), local outcomes erased | 17/2⁴¹ | 15/2⁴¹ |
| All labels and outcomes erased | 3448021122205/2⁴² | 3448021122173/2⁴² |

Bonds.minimum proves the exact enablement criterion for the distinguished return. [All 255 incomplete layouts](ablate.json) collide there. At (i,j) only the all-complement outcome pair distinguishes, yet discarding all outcomes preserves the contrast.

We also checked other planar starting and closing cups for this same return. The 14 noncrossing pairings on eight wires give only two nonzero entries in the entire 14 × 14 contraction matrix, N→N and D→D. For each location an elementary contraction reconnects its two neighboring strands. Allow both interfering paths independently to keep their pairing or reconnect there. This relaxes amplitude cancellation. Starting from any common pairing, the numbers of reachable ordered pairs after 0 to 4 gates are 14, 70, 150, 192 and 196. N,D first coexist at four. This proves a lower bound by finite enumeration for adjacent elementary tests applied before and after the fixed return, even when the positions can repeat. The displayed protocol attains four per end in one parallel layer each. [Search](search.py) · [Check](tests.py) · [Counts](tests.txt)

This count excludes gates between the returns, added wires, arbitrary two-pair predicates and changes to the return geometry. A prior joint measurement used a different resource.

## Noisy devices and arbitrary unknown phases

Assume independent memoryless uses. First take a trace-preserving device fixing every pure state within each of the two sectors. Each Kraus map must send each such vector to a multiple of itself because the output has rank one. Applying linearity to two vectors and their sum makes that multiple constant within each sector. Consequently each Kraus map is αⱼ(I−P)+βⱼP. The coefficient vectors α,β both have norm one. The channel acts on a cross-sector matrix entry by c = Σ βⱼ conjugate(αⱼ), with |c| ≤ 1. This includes irrelevant outcome-dependent global phases. It excludes arbitrary noise within the complement.

Set z=1−c. In the I,P expansion the cross coefficient is −z or its conjugate. The P diagonal is u=2 Re z and the I diagonal is 1. If there is a loss sector with norm squared p for vacuum, the surviving β has norm squared 1−p. Then u=2 Re z−p and |c|²≤1−p. This changes the background and preserves the cross coefficient. Positive loss forces z≠0 under these sector assumptions.

When each end uses one common channel across its four bonds, the two ends can differ. For the trace-preserving case the (i,j) probability is

    [2 u_L² u_R² + (−1)^t 2 |z_L|⁴ |z_R|⁴] / 2⁴².

The phase cancels within each layer. Any nonidentity channel at both ends works. For pure phase rotations |c|=1 the C76 click vanishes exactly. Local evolution exp(iθP) is one example. Its strength need not be tuned, except that a full period acts trivially. This supplies a local Hamiltonian coupling.

### Eight unrelated devices

Use oriented zᵢ, conjugating when the projector occurs on the bra instead of the ket. The difference of the reference and signal probabilities is

    p_t(−1,j) − p_t(i,j) = t Re(∏ᵢ zᵢ) / 2⁴⁰.

The two labels remain available for this self-calibration test. A nonzero fixed-device pooled gap and a decoder robust to unknown devices are distinct statements. Eight nonidentity devices can still collide. Two oriented values 1+i and the other six equal to 1 give a purely imaginary product.

![The exact minimum in the single repeat menu](repair.png)

Repeating device i once more in sequence changes cᵢ to cᵢ², hence multiplies the product by 2−zᵢ. If the baseline contrast vanishes, the product is nonzero purely imaginary. Every failed repeat therefore forces its zᵢ to be real. Seven failed repeats would leave at most one complex factor. All have strictly positive real part, so this contradicts the baseline failure.

**The baseline and any seven single repeats are necessary and sufficient in this menu.** A missing baseline collides when all eight zᵢ=2. Two missing repeats collide by putting the 1+i pair at those locations. These 29 adversaries establish the lower bound. The [native engines](verify.txt) found eight optimal subsets of size eight. Channels.minimal gives the universal complex result. Each setting uses at most nine local calls. The zero test of the sum of squared reference differences is one scalar derived from these settings.

### One randomized setting, with an unbounded cost

![Fair-coin recursion, phase bounds and the tail of the stopping time](coin.png)

For a memoryless channel X, define W(X) by flipping a fair coin. Heads runs X once. Tails runs two independent W(X) procedures in sequence. Only classical scheduling is needed. Nest the rule three times independently at every position. No repeat count needs to be observed.

The termination probability q satisfies 2q = 1+q², so q=1. A finite mean m would satisfy 2m = 1+2m, impossible. If x and y are the old and wrapped coherences, independence gives 2y = x+y², so

    (1−y)² = 1−x.

Since |y|≤1, this selects the root with positive real part whenever x≠1. Three wrappers transform each oriented deficit into its principal eighth root. Its angle has absolute value strictly less than π/16. The product of eight such factors has strictly positive real part. The reference comparison therefore detects C76 without knowing any of the eight phases. Lean proves positivity by pairing factors and using positivity of their successive squares, without trigonometric approximations.

Three wrappers are minimal among uniform iterations of this rule. At depth k=0,1,2 take 2^(k+1) deficits equal to (1+i)/2 and the rest 1. The final product is i/2 and its real part vanishes. At depth three, the probability generating function of the number of uses is 1−(1−x)^(1/8). The chance of exceeding n uses per device is the product over j=1,…,n of (1−1/(8j)). At 1024 uses this is about 38.58% for one bond and 97.98% for at least one of eight. [Exact coefficient checks and tails](tests.txt)

There is a reason for the long tail. For independent nonnegative integer repeat counts of finite mean, a single averaged reference difference cannot work for all complex devices. With all cᵢ=0 each factor 1−E[cᵢ^N] is positive provided that bond can be used. Now put two oriented cᵢ=e^(iε). Their deficits are −iε E[N]+o(ε) by dominated convergence, since |1−e^(inε)|≤n|ε|. The real product is negative for small positive ε. Continuously move those two coherences from zero to these values inside the disk while avoiding 1. The real product must vanish somewhere. A bond never used gives a collision immediately. This argument concerns independent repeat schedules, discarded counts and the single linear reference difference. It does not constrain nonlinear combinations of multiple settings.

## Verification boundaries

Run `bash audit.sh` for the local checks. Run `bash replay.sh` for full fixture replay, individual Lean checks, exact arithmetic and charts on this host. All generated files remain here. No builds are needed.

* [Bonds.lean](Bonds.lean#L182) includes the guarded multiplier and the required moving-return definitions from the earlier proof. It checks the surviving histories, contraction and fixed-layout minimum. [Kernel log](bonds.txt)
* [Channels.lean](Channels.lean) checks the complex score criterion, the exact single-repeat menu, the fair-coin fixed-point algebra, positivity of the eight-factor product and the survival criterion. In lossMinimum the two complementary amplitude factors and their product relation are explicit inputs. [Kernel log](channels.txt)
* [Probe.lean](Probe.lean) retains the guarded bridge checks. [Guard log](probe.txt)
* [verify.py](verify.py) constructs all 16 raw masks, checks all 64 elementary extensions and all 8192 return/outcome entries, then invokes both native engines. [loss.py](loss.py) contracts the loss amplitudes against the same raw data. The arbitrary planar search, full census, probability normalization, stochastic interpretation of the recursion, physical channel reduction and finite-mean argument are separate from the kernel proofs.
* The [audit](audit.log) checks all 76 theorem declarations, the prior fixture log and [native receipt](checked.json). The prior guarded model supplies the interpretation of t. No theorem here derives a laboratory Hamiltonian or a Lindblad generator from C76.

## What the record forced

A local vacuum coupling can reveal C76 without preparing N+D, measuring a joint predicate or retaining the intermediate outcomes. Ordinary positive vacuum loss suffices. The contrast survives erasure of the return labels for fixed devices.

## What it did NOT force

Shared wiring alone remains blind. The loss coupling, its dynamics, the absence of replacement wires and stability across runs are supplied. An identical loss probability can accompany a different survival operation. Two independent phase shifts already give a collision in the uncalibrated single setting. A calibrated comparison needs access to the indicated return events.

## Exact minimum repair

Within the fixed geometry, four disjoint elementary bonds per endpoint attain the detector. Positive survival loss requires all eight strengths to be nonzero. Independent unknown complex channels require eight settings in the baseline plus single-repeat menu. One averaged setting suffices with three levels of fair-coin recursion at infinite expected cost.

## Next foundational reduction

Remove the irreversible sink. Test whether a closed, energy-conserving local dilation built from the allowed boundary dynamics can realize the required survival operation without a prepared vacuum reservoir. A dilation that simply assumes coherent coupling between wire-number sectors would reintroduce the missing input.
