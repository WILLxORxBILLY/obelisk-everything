# Certifying the return path

This section supplies a conditional way to establish sameness without giving the caller an identity oracle. It separates correspondence inside an installed bank from the bank's attachment to an intended source.

## The installation assumption

Fix distinct actual residents with profiles $v_i$ and aggregate $Lx=\sum_i B(v_i,x)v_i$. A launch t reaches each exactly once. The same continuing signal in each lane goes from that first contact, through a common middle operation, to a second contact at $w_i=v_{\pi(i)}$. The sole routing fault is a fixed unknown permutation of these same residents. The same permutation and input apply to the paired jobs and all later uses. The recipient versions, order, no replacement, complete XOR capture, known L and pairings, and actual opportunity to complete each job are explicit assumptions. These premises allow cross-wiring. They require neither knowing the permutation nor reading an individual name. With duplicate profiles the conclusion cannot identify their occurrences.

For a question t issue two jobs. Both start with signal t. Use middle actor t in one and zero in the other. Let $R(a,t)$ be the sum of output differences to t after $T_{w_i}T_aT_{v_i}$. Read the **normalized vector**
$$
 D(t)=R(t,t)+R(0,t)+B(t,Lt)t+Lt.
$$
Only this combined vector is released in the panel model. Prices below count such questions. Access to separate raw echoes, internal tap order or individual hit bits changes the lower-bound problem.

## The missed set identity

Put $b=B(v_i,t)$, $d=B(w_i,t)$ and $h=B(w_i,v_i)$. After the first turn the signal is $t+bv_i$. The middle adds $bt$, so the final additions with and without the middle are $(d+bh+bd)w_i$ and $(d+bh)w_i$. Their difference cancels h. Summing, $\sum b=B(t,Lt)$ and $\sum d w_i=Lt$. Hence
$$
 \boxed{D(t)=\sum_{i:\ B(v_i,t)=0,\ B(w_i,t)=1}w_i.}
$$
This uses F18 before aggregation. The middle-zero control removes contamination from contacts between different residents.

Let $H_t$ be the subset hit by t. The exact indistinguishability test for a permutation is that every $H_t\setminus\pi H_t$ sums to zero. Thus **if each hit set is linearly independent**, passing all questions forces $\pi H_t=H_t$ by equal cardinalities. The surviving permutations are exactly those preserving every hit signature. Without independence use the subset-sum criterion itself. For independent residents and nonsingular B the optimal worst-case normalized question count with free launch choice is $\lceil\log_2 m\rceil$ on m residents. Duality assigns arbitrary signatures. Conversely on the all-zero path equal signatures admit a transposition. This lower bound holds also for dependent distinct residents, adaptivity and any restriction of launch choice.

## Four positive launches suffice even for ten residents

In the [common bank](Bank.md) one panel works simultaneously for the three bases and the ten-list. All launches belong to K. The following hit sets refer to the ten-list.

| t | $Bt$ | Hit set | Swap escaping the other three |
|---|---|---|---|
| 7 | 53 | 11, 37, 42, 49 | 11 with 19 |
| 11 | 57 | 7, 38, 41, 49 | 7 with 19 |
| 35 | 62 | 38, 42, 50 | 38 with 7 |
| 50 | 30 | 35, 37, 41, 49 | 35 with 19 |

Every subset XOR test and signature separation is checked in [Lean](Law.lean) and [independently](route/check.json). The ten-list signatures in increasing mask order, first bit least significant, are $2,1,0,8,9,6,10,5,11,4$. Three binary launch signatures cannot separate ten positions. Four normalized questions, eight issued jobs, are sharp for this family in the declared question currency. A scalar read against t catches each indicated transposition in its designated question. Full separation for arbitrary permutations uses vector equality. The theorem does not claim those four scalar bits certify it.

After passing this panel the **same** fixed routing must be diagonal. Thus the actual normalized cubic on that installation is determined by the echo formula. For our four tables, the one scalar comparing the first and second application of mask 5 at input 8 in bit 1 distinguishes the only nonreusable candidate. Zero such additional observations cannot suffice on the all-pass normalized record since all four are straight. This claim assumes the local menu is already certified. Comparing to a private simulated frame could change the tested operation.

## Native realization and limits of the inference

[Switch.obl](Switch.obl) declares six ports, computes all other positive profiles by 30 productions, and computes remaining launch and reader profiles by XOR. It evaluates the same body on specified lists. The first selection uses middle actor 56 and signal 20. The known correction is mask 5. For the second selection, the program feeds the first output z through
$$
 B^{-1}z=\sum_j (T_{B^{-1}e_j}z+z).
$$
The identity follows by symmetry of $B^{-1}$. No branch on z or lookup of the next answer is required. The final correction directions are 56 and 5, both invisible at bit 1. Green and Triple give the same first bit but different second bits. Routing the last read to Green instead makes this test fail to identify the Triple fault. The program also compares the nested two-turn and three-turn readings. These use the [original turn and force meanings](../MAP.md), with ambient profile arithmetic allowed. The residents are positive, while intermediate signals and feedback arithmetic need not be positive actors in a more restrictive device.

[Route.obl](route/Route.obl) computes the normalized differences on the straight and four crossed paths. Its sixth case repeats the straight output as the equal-copy control. The external authenticity label is deliberately supplied for a negative coverage judgment only. It is never computed from a profile. Source-level counts in Switch and Route respectively are 360 and 1,200 turn occurrences, 408 and 875 other occurrences, 30 productions each and 8 and 4 case comparison declarations. These counts include controls. They are neither physical tick counts nor a compiler optimization bound.

**Remaining operational premise.** A second isomorphic bank serving all jobs with the same internal routing returns every normalized and ordinary comparison, including every continuation. With arbitrary substitution even at a single later call, prior passing tests cannot certify it. An anchor to the intended bank and stability of the tested wires through their use must come from the installation or distinct evidence. See [Observer 39](https://github.com/WILLxORxBILLY/obelisk-everything/blob/abd3a7d3d65eac298974608e56de9ce0b42f23f3/new/observer-composition/REPORT-39.md#L3-L28) and [Blueprint 16](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3ebb042b4303d85f4844d60bca62f845ef3e2ec1/new/blueprint-aperture/ACCESS.md#L3-L14). [Origin 44](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c9462f7ec07d00487893bb1cd5bac5a8f4581716/new/relational-origin/REPORT-44.md#L18-L32) presupposes rank-minimal transfer and verified single omissions. Ten residents at rank six do not have that minimality. No step here infers the installed relation from a value-only reading or compels issuance.
