# 2 · Exact minimax signal under adversarial asynchronous work

## What is forced

A local receiver can preserve a nonzero signal for **every** legal order and every admitted disturbance iff two independent prices are finite. The same criterion works with the full four-gain return menu. A binary controller attains the **exact best guaranteed floor for its two scripts**, even against controllers with arbitrary history and perfect sensing.

### Contract

Use [the site windows](WINDOWS.md) with one root service per root rise, finite prefixes included. Until a service, each nonroot event at site d can attenuate the one live positive radius by any factor in [exp(−λ_d),1], independently. This is a stress model in units of productive work. No time, metric or measure follows from binary comparisons. A service is one **completed**, serialized two-product return on Report 47's reference ray, with fresh, reusable unit sides as required. It selects exactly one multiplier, subject to radius ≤1. Neither idling at the service nor refreshing from a copy is available. Arbitrary idle time between events causes no loss here. Substituting wall time changes the result.

Write b=8/21, g one of 128/21, 8 or 200/21. The binary menu is b,g. An unavailable expansion forces b. For each n let f(n) be the largest possible number of unavailable expansions in n consecutive services, f(0)=0. Assume every extremal finite block can be placed after arbitrarily many available services **at any sufficiently late index**, independently of order and loss, with a legal continuation. In particular all-available is possible. Sliding quotas and minimum spacing satisfy this. In the full menu all expansions fail together, g=200/21 bounds any gain. Start at R₀=√(16/21).

For S=Σλ_d, M=Σ(d−b_d)λ_d, let

    D = M + sup_{n≥0} [ n(S−log g) + f(n) log(g/b) ].

Use D=∞ if M diverges. Natural logarithms. Then

* A common positive lower bound on radius at every cut exists iff D<∞.
* With the binary menu the largest such lower bound is **(b/g) exp(−D)**. The gain test is local. Expand iff available and gR≤1, otherwise use b. This needs no count, global phase or history. The same positive-floor criterion holds with the full menu. Its precise optimum can be larger.
* For the full menu even the best available command cannot repair D=∞. The adverse witnesses can be finite. In fact unbounded losses or deficit blocks can be concatenated for the usual separated-fault contract by waiting for a later visit, then driving to the small past of a much later root and repeating. Every prior finite ideal is contained in that past eventually.

### Independent gain audit

Use the signed triples P,Y,Z of the coordinate axes and the cyclic shifts of (20,5,−4)/21. Put m(x)ᵢ=Σx−xᵢ, K(x,y)=2 m(x)×m(y), radius squared (Σx)²−3Σ_{i<j}xᵢxⱼ and depth Σx. Start with K(P,Q), Q the unshifted triple. Accept products of positive depth at most radius and radius at most one. [Enumeration](scale.py) generates all 144 choices of two sequential sides and orders, checking actual signed collinearity. The [ten returning scripts](scale.json) have multiplicities 2,2,4,2 in increasing gain order. For each, intermediate radius lies between start and finish by the squared-ratio test. This checks the menu used here, without assuming a wider product closure. Granting other side preparations, erasing a compulsory contraction or allowing simultaneous rescaling can change the bound.

### Proof of sufficiency

At a service where the cap bars expansion and it is available, the new radius is strictly greater than b/g. Call this a restart in the **proof only**. The initial radius already exceeds b/g. Elsewhere the gain is g or, on denial, b. From the last restart or initialization, take n further services and any intervening work up to the next one. Nonroot log loss is at most n S+M by the window theorem. Service log gain is at least n log g−f(n)log(g/b). This proves the floor. Intermediate products are covered by the endpoint test. An unavailable expansion is charged even when the cap would also have barred it.

### Necessity, including controllers with more information

Start a window just after k services with radius at most one. The simultaneous witness of the window theorem can be preceded by the least past at k. Put in a worst n-service denial block and take maximum loss. The final log loss measured from radius one is at least

    Σ λ_d U_d(k,n) − n log g + f(n)log(g/b).

This holds for arbitrary lawful decisions, even with advance knowledge. Take k large for each fixed n, then take the supremum. Infinite D rules out any positive floor.

### Sharpness of the binary controller

There is a further unavoidable b/g factor. For the first k services take zero loss and no denials. Measured in negative log radius, both increments are equal modulo L=log(g/b). Thus the residue after k is prescribed independently of **every** decision. The rotation step log(1/b)/L is irrational for each of the three expansions by prime factorization (the ratios are 16, 21 and 25, while 1/b=21/8). Multiples of an irrational rotation visit every open interval at arbitrarily late indices. For instance pigeonhole differences give arbitrarily small nonzero circle steps, whose successive multiples form arbitrarily fine nets, also after any finite prefix.

Choose such k with residue just below L. The cap makes negative log radius nonnegative. Hence even the best controller starts that window at radius at most (b/g) exp(ε). This k can simultaneously be large enough for the sum in the preceding proof to approximate n S+M. Select its least past, then the same adverse continuation. Taking ε to zero and optimizing n proves the asserted minimax value. This is an infimum of finite measurements. No exact tie, averaging or stochastic stationarity is needed.

## Supplied assumptions and minimum repair

For any single-return menu omitting b, every no-loss execution eventually violates the cap. For b alone every no-loss execution contracts to zero. Thus two distinct gains are necessary here. The **best two-script menu** is obtained by taking the maximum of the three explicit floors. When some λ_d>0, a scale-blind controller cannot succeed uniformly even with all four gains, a perfect progress count and unbounded memory. Replay identical events and availability with zero and with maximum loss. Without any scale-sensitive outcome the same gains apply, and the ratio tends to zero because that site recurs. A silent illegal attempt is not available. One scale bit plus the availability bit suffices. A calibrated guard that only approves gR≤1 and always approves gR≤1/Γ still guarantees the displayed floor divided by Γ for finite Γ≥1. False approvals can break safety immediately. These two sensor promises are external.

If two external inputs are already known to a single reader, Boolean AND is standard. The [local comparison construction](GATE.md) asks a different question about separated, independently loaded operands and a persistent accumulator. Its comparison can initiate the selected return only under a supplied coupling law.

## Further consequences and controls

With one denial at most in any q consecutive services, q≥2, f(n)=⌈n/q⌉. The exact boundary is

    exp(q S) ≤ b g^(q−1),    M finite.

Equality is safe. In the safe case the largest deficit occurs at n=1, giving D=M+S−log b. With no failures the boundary is S≤log g and D=M. A long-run fraction alone allows arbitrary initial denial bursts, hence no uniform floor. On one ray suppose only site 1 attenuates by up to a factor two. Then S=M=log 2. For g=200/21 spacing 3 works with exact floor 2/525, spacing 2 fails. At a finite prefix of 787 undisturbed services followed by one maximum-loss gap, a denial and a second maximum-loss gap, the squared ratio to the floor is below 1.000126 for the greedy rule. The [test](scale.py) enumerates 61,440 ten-service extreme histories. The inequalities cover continuous loss choices.

[Lean](Debt.lean) verifies the all-length last-restart bound, necessary window condition and local cap choice for integer log ticks. It does not formalize irrational rotation or real logarithms. The signs, growth and scale variables are distinct. The phase-only collapse in [Entropy 47](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b672bc98c769fbef5eec3056d6d7aa177929dfd8/new/entropy-geometric-frontier-20261228/recurrence47/Hex.md) uses another product menu. The ideal four-gain optimum 1024/9261 from [Floor](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b672bc98c769fbef5eec3056d6d7aa177929dfd8/new/entropy-geometric-frontier-20261228/recurrence47/Floor.md) exceeds the no-loss optimum 1/16 of the best binary menu. Nothing in the proof grants scale through direct reduction to an F18 grade.
