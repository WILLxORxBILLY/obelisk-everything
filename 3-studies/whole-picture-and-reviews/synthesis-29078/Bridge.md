# When the actor becomes invisible to an optimal observer

[PLAN test](../house-29203/network/Network.md) · [contact system](../seam-29078/Read.md) · [class refinement](compare.py) · [Core log](compare.log) · [family checks](general.log)

Use PLAN's observation contract on the four fixed 3 × 5 systems. A request names one of U₀,U₁,U₂,V₀,…,V₄,H. A refused request leaves the graph unchanged. Select a fixed subset of permission bits and observe them after every possible request word, including the empty word. No firing receipt, graph label, time or phase is supplied. The nine named requests are independent of the chosen sensors. In the watch-only variant there are eight requests and H permission can still be read. Refusal as a silent self-loop is part of this comparison. The original partial language alone does not specify refusal behavior.

A sufficient menu gives the same equivalence on the specified starting states as reading all nine bits. Depth counts requests before the last observation. Thus depth 10 here corresponds to 11 sender letters in the original study. These results concern counterfactual profiles over all words, with reset to the same initial state if physically probing several words. They do not promise one nondisturbing experiment.

| Allowed requests | Possible starts | Full classes | Unique minimal permission set | First sufficient depth with that set | Sufficient subsets of 512 |
|---|---|---:|---|---:|---:|
| U,V | 120 pre-send | 30 | H | 8 | 256 |
| U,V,H | 120 pre-send | 120 | V₂,V₃ | 12 | 128 |
| U,V,H | 144 including descendants | 136 | U₂,V₁,V₂,V₃ | 10 | 32 |

The two sensors on the middle row resolve only 126 of the 136 classes when arbitrary descendants are possible starts. Knowing the initial future class still lets you simulate any specified subsequent word. Starting after an unknown intervention is a different demand. No impossibility of maintaining an initialized record follows.

## Proof for every n ≥ 5, pre-send starts

For the exact family in the linked contact study, all k=1,…,n−1 are possible. Without H requests, every ordinary permission is independent of h at all horizons. H alone separates all 6n phase-sheet positions.

To prove the H-only statement, consider words of V requests followed by an arbitrary number of U requests. The minimum V count allowing any subsequent U word to light H is the forward distance of j to 0. Indeed U cannot change j, and at j=0 the pair (i,h) runs on one directed six-cycle under successful U sends. Once j is known, use the same shortest V word to reach 0. The minimum U count to light H then identifies the point on that six-cycle, including the sheet. The intervening V toggles are known. This argument works with silent refusals because they cannot shorten either distance.

With H executable, exactly the permission bits V₂ through Vₙ₋₂ are necessary and sufficient on pre-send starts, a total of n−3.

**Necessity.** Compare attachment k in 2,…,n−2 against n−1 from the same origin. Before H the full menus agree. After H both offer U₂ once. The first offers Vₖ once independently of U₂. The second has no V offer. After taking Vₖ the first agrees on every remaining observable. With Vₖ hidden all request words give identical remaining permissions. This supplies a separate indispensable pair for each k.

**Sufficiency.** The forward distance to V₂ permission identifies j using V requests alone. Align j to zero. At any such point an H request that fails leaves V₂ off, then V₀,V₁ requests make V₂ available. A successful H request with k=2 immediately exposes V₂. For all other k, V₂ is off after H and stays off through V₀,V₁. For k=1 only V₁ fires and turns off V₂'s contact. Thus watching V₂ now simulates the test of H permission at j=0 using future experiments. This recovers the six-cycle position by the same distance argument. Finally, when H fires the visible V permissions immediately identify each intermediate k. To separate k=1 from n−1, request V₁ then V₀ after H. Only the first exposes V₃. This completes the proof. The ability to try the hidden H request is essential.

## How the calculation was checked

For each of nine sensors, iteratively refine states by current reading and successor classes for all requests until stable. Two states are separated by a sensor set iff some member separates them. For each pair separated by the full menu record the mask of separating sensors. Discard supersets of another mask. A sufficient set must meet every remaining mask. The Core finite problem has the zero mask as a negative case, each minimal mask as a positive one, and sensor coordinates as probes. This reduction is exact because the targets differ only across zero versus nonzero. Python checks every subset, independently refines the selected sets, and Core computes the optimum and number of optimal sets with digest replay. Native .obl checks sufficiency and individual omission failures on those reduced tables. Core does not establish reachability or the infinite-family proof. The graph data come from the prior experiment. [General checks](general.py) verify the separating sequences and small branches for n=5 through 17.

[Watch](WatchReport.json) · [Live](LiveReport.json) · [Whole](WholeReport.json) · [Native pre-send test](LiveTest.obl) · [Native full test](WholeTest.obl)
