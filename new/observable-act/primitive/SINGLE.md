# 03 · A single reversible grade carries service and sign

## 1. What is forced

The earlier implementation updated two independent operands under the same command. Delete that operation entirely. There is a realization with **one changing grade in the original eight-dimensional form**, no shared write, no sign register outside that grade, no dissipation, and one F18 state transition per command. The actuator profiles are changed. This is a construction within F12, an alternative to requiring the unchanged physical X itself as the entire state.

[Derivation](single.py) · [All 44 paths, 40 attained grades and 184 commands](data/live.json) · [Lean](Single.lean) · [Native variable actor A](data/LiveA.obl) · [Native literal E](data/LiteralE.obl)

**How the original algorithm found it.** Start with every productive paid prefix, asking for X and inversion parity. Identify the ten grade vertices. Pick one root path per vertex. For each of 24 directed edges compare the two histories reaching its far endpoint via the edge or the chosen root path. Demand that a sum of conditional toggles leave the same residual as inversion parity across each pair. Try every zero-, one- and two-term sum of the twelve ordered features “on hitting i, toggle if j is open”. The first feasible size is two, with twelve solutions. Choose B open on A and D open on C. This is synthesis on conflicts before the native run. The following proof removes the horizon.

Let p denote the four parity bits of productive paid calls in A,B,C,D order. Set K=9 and L=97. The single physical profile is

    Z = 128 XOR p_A A XOR p_B B XOR p_C C XOR p_D D XOR r K XOR b L.

The six coefficients relative to 128 are read directly by comparisons with 40,4,46,7,134,216. Each reads zero at 128. The displayed variables are decoded observables. Only Z is updated.

| Request | Profile for one turn of Z |
|---|---|
| A | A XOR p_B L |
| B | B |
| C | C XOR p_D L |
| D | D |
| E when silent on the logical X | K |

K and L are orthogonal to all four paid actors and each other. K compares positively with the initial 128, L compares negatively. Consequently each paid profile hits exactly when its logical actor does, flipping its own p bit and the specified conditional b term. E always toggles r when admitted. This is one positive turn, stationary on the logical projection. Since no profile selection bit is modified by its own turn, every command is an involution. The observer reads X by discarding the last two coordinates.

**Parity identity.** At every prefix r equals the parity of E calls. The inversion parity of the productive paid sequence equals

    b XOR (p_B AND NOT p_A).

The within-pair inversions BA and DC give b. The remaining inversions count prior C or D on each A or B. At every productive A hit the number of all prior other hits is even, at every B hit it is odd, by the guard. Subtract within-AB pairs counted once in either order to obtain p_B XOR p_A p_B. This also covers misses, arbitrary repeated contacts and every ordering. [Kernel proof](Single.lean) checks the six-bit recurrence, reversibility and all-length readback. [LiveA through LiveE](data) check all admitted edges in actual eight-bit native expressions. To synthesize a conditional profile in native words use other(turn(v,z),z), which is B(v,z)v. Repeat on a hot intermediary then on L. Intermediate terms compute the actor and cost expression work. Only the final turn updates the resident.

**Literal actor 100.** Change basis by the fixed isometry S = T₁₁₇ after T₂₄. It carries K to 100, the initial 128 to 152 and L to 12. Conjugation carries each turn to a turn by the transformed actor, so the alternative code uses the original E profile literally. [LiteralE.obl](data/LiteralE.obl) replays all 44 nine-letter paths with precomputed actor choices. All positive executions end at 252, all negative at 240. The direct state-dependent formulas are tested separately before conjugation. This does not keep the initial physical grade and all other physical actors simultaneously unchanged.

## 2. What is supplied

There is no law requiring a command, no progress clock and no observer following the trace. The initial profile, logical decoding and request-to-actor construction are installed. E is admitted at any cut where it fixes logical X. Issuing it twice erases its bit. Distinguishing even one stationary E with unchanged full physical state remains impossible. Rewiring one grade to change internally is the explicit repair. At a closed logical return the four unrotated outcomes are 128 (empty is possible), 137 (odd E), 225 (negative) and 232 (negative with odd E). Even without quotas or timing, **232 forces at least seven actual state changes**. ABCABCE attains it. Breadth-first saturation certifies minimality. A cold paid issuance cannot be certified.

## 3. Minimum repair and all-size extension

Every one of the ten logical grades admits all four combinations of service parity and paid sign, by reachability saturation. Hence four distinguishable alternatives per logical value are necessary, so six binary coordinates are optimal for the joint 40-state record. [Core](data/tags.core.json) also selects two existing probe readings given logical X.

For n mutually hot distinct paid profiles, consider closed productive words with even multiplicities, 2≤p≤n−1 initially hot, and no quotas. Count costs in **distinct extra actor variants** with a single resident, one effective F18 hit per productive letter, fixed physical grade for a fixed variant, no other updates, separate names per logical letter, exact final sign readback. At least n−2 paid letters must have variants. If three letters i,j,k have just one profile each, the star construction allows access to a cut where i,k are hot and j cold. Arrange the extra slot empty, i,k occupied and j empty, then place p−2 other occupied slots. Run ijkijk. All six are productive, the logical grade returns and inversion is odd. The physical XOR is zero because every fixed actor acts twice. Retrace the access letters in reverse. Both histories with and without the triangle reach the same physical record before return and can use the same continuation, although the sign differs. This assumes the state alone suffices to service every such continuation. The common retrace cancels in the sign comparison.

For sufficiency in spaces admitting a silent auxiliary direction like L, split the labels into two nonempty consecutive blocks. On a hit use the L variant if the parity of open higher labels within its block is one. Block maxima never need variants. This computes within-block inversions. For a closed word the cross-block count vanishes by the same guard argument as above. For prefixes the correction is the sum of open initially cold bits in the first block plus the sum of all pair products of open bits there. This proves sufficiency with n−2 variants. In the linear toggle class the minimum number of individual control terms is also sharp. Every triangle needs an odd number of its three unordered pairs marked, counting directed terms modulo two. Fix one vertex and apply this identity to every triple through it. The marked graph is two disjoint cliques, one possibly empty. Balanced block sizes minimize the sum of the two binomial edge counts. For n=4 this gives two terms, as found by the search.

## 4. Next irreducible reduction

Can a single actual endpoint compel every original letter in order, including E, even with unlimited backtracking? Sign and service alone cannot. A stronger observation must preserve more history inside the changing grade. It still cannot imply a first act before any such observation.
