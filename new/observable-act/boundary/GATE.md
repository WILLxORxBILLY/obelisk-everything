# 02 · Two moving grades force either sign on the original bank

## 1. What is forced

**No word, step counter, quotas, pending flag, saved sign, RNG or ordered actor list is used by the online rule.** Supply a desired final sign bit g. With free resolution of the granted alternatives, every path that keeps taking granted transitions makes exactly nine commitments. It issues E once at the fifth, returns X to 128 and has paid inversion parity g. No commitment is silent on the pair. Each of the two rules permits eight distinct words, the maximum possible in the stated model. Reachability under waiting is a separate question addressed by the drive model.

[Lean expansion](Gate.lean) · [Kernel log](gate.log) · [Swift and finite synthesis](synthesis.py) · [Native positive](data/GatePlus.obl) · [Native negative](data/GateMinus.obl) · [Readback](data/ReadBack.obl)

**Derive, then compress.** Start with the 44 legal targets. Restrict the state to any fixed number of registers acted on diagonally by the same F18 turns, with no other changing state. Require the same menu at every visit to a state, and robustness to every enabled choice. Two identical successive letters would return *every* such register to its starting value. An adversary could repeat these two letters forever. Delete every such route. The independent [enumerator](synthesis.py) finds 16 survivors, eight for each sign. Build the union of allowed next letters on each sign's prefix tree. Evaluate the co-turned pair X,W at each prefix and check that identical pairs give identical menus. They do. It follows by induction that the union introduces no additional paths. A monotone energy source that powers transitions is not an extra sensor for this menu.

**Closed rule.** Write p for the four coefficients of X⊕128 on A,B,C,D. They are computed by comparison with E⊕actor and subtracting the known start comparison. Set r=Q(W). Initially X=128, W=64 and p=0. At every state:

1. If p=1111 and r=0, grant E. On the reached bank no paid action is then granted.
2. For each paid i grant it when B(i,X)=1 and pᵢ=r.
3. If r=1 and both A,C are granted, narrow those two to C when B(E,W)=g and to A otherwise.
4. If no grant remains the mechanism is finished. Each issued actor u changes the pair by (TᵤX,TᵤW).

The four p bits describe the live grade difference. The comparison function and two products read r from W, with no need to trust a supplied assertion that E was attempted. See [the invariant and its controls](SHADOW.md). The only sign supplied is the desired outcome. The implementation never consults predicted final answers online.

**Why it works.** Before service each paid hit changes a zero coefficient to one. By the guard the first four alternate P,N,P,N, with P={A,C}, N={B,D}, in some order within each type. Then E is silent on X, changes W, and changes r to one. After service each paid hit clears a one. Paid types now alternate N,P,N,P. Only the first P in the return leg is controlled. Write the outbound order as i j k l. Returning in reverse order gives positive sign. Swapping either pair in that return flips sign. The four possible outbound words followed by E and one N reduce to these cases.

| Outbound | W after E | W after B | W after D | Negative requires after B / D |
|---|---:|---:|---:|---|
| ABCD or CDAB | 96 | 96 | 3 | C / A |
| ADCB or CBAD | 99 | 3 | 99 | A / C |

B(E,W) is one for 96 and 99, zero for 3. This derives rule 3. After the last hit B(64,W)=1 for positive and zero for negative. There need not be a second stored 64 for that read: 64=E⊕A gives the XOR of two installed comparisons. This is a sign witness for these 16 routes only, conditional on the initial calibration and co-turn model. It does not establish a physical phase outside the model.

## 2. What is supplied

A standing grant restricts which next transitions may occur. The boolean menu is a combinational network with fixed masks, constants and a target parameter. Actual resolution of competing grants must be exclusive. There is no claim that producing 64, loading 128, granting the actor profiles, arranging shared writes or preventing races follows from the form alone. This construction replaces the earlier grammar as the online guard, not the externally specified task used in synthesis.

This maximum is for the given 44-word task and static menus over co-turned operands. Counters, evolving permission bits or a measured reservoir would defeat the two-step no-repeat argument. Restoring the full set of 44 requires leaving this model. For the related count-based solution see [the original controller](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9482c83c9a6ad3cfd634c27f2df10d38a773f95f/new/joint-acquisition-frontier/ALGORITHM-DERIVED-CONTROLLER-20270101.md).

## 3. Minimum repair

X alone cannot distinguish either side of E. Under waiting-free semantics a static grant allowing E at that fixed point enables an infinite all-E path. One further moving grade is both sufficient and necessary in this model. For each sign the maximal controller has 51 prefixes, 29 attained pairs and eight menus.

The minimum fixed number of **joint linear sensor bits** needed to reproduce these exact menus on the attained pairs is five for each sign. Restricting to eight individual actor comparisons on X or W costs seven by [Core](data/gate1.core.json). A code with arbitrary precomputed menu labels would take three bits, but that is a different acquisition permission.

Here is the independent lower bound for joint linear probes. Encode (p,w) in eight bits with p low. Every distinct-menu difference is forbidden in a sensor kernel. Enumerate every subspace disjoint from these differences by adjoining one coset at a time from the zero space, deduplicating spans. The numbers of feasible kernels in dimensions 0 through 3 are 1,136,514,64 for positive and 1,59,92,6 for negative. Neither has a dimension-four kernel. A five-row basis of the annihilator of one maximum kernel gives the displayed answer. [Bases and exact states](data/policy.json) · [Core decoding](data/linear1.core.json). On off-path inputs a compressed decoder need not equal the full law.

## 4. Next reduction

The sign cannot identify the particular early partner. Each outcome admits eight histories and two possible terminal W values. Four histories share each terminal pair at fixed sign, so recovering that word in addition to the final operands costs four supplemental symbols, or two bits. A decision rule based only on the eventual pair cannot provide those bits. This is distinct from determining which authorized outcomes must occur.
