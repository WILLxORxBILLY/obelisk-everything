# 37.5 · A sharp joint comparison on the actual register

## What is forced

**Theorem 5.** On the complete two-factor experiment one additional relative bit is necessary and sufficient to recover the joint address. With access to the specified oriented inputs exactly one native change is necessary and sufficient to compute the canonical repair. For $m$ labeled factors the worst additional record is $m-1$ bits. With only pair comparisons available the sharp adaptive price is $m-1$ and the sharp fixed price is $\binom m2$. Producing the entire pair-answer vector from the oriented inputs costs exactly $\binom m2$ distinct changes.

## What is supplied

Apply the [original §4.1](inputs/Algorithm4.1.md) at the sufficiency and representation layers. The [32-word dictionary](inputs/Dictionary.md), [D1–D7 and F1–F22](inputs/spec) are pinned. The experiment is F12 on the proof register. For two copies, keep the $E$ links crossed and $Q$ links straight. A case is a pair of such factors numbered $9i+j$ where $i,j$ run from 0 through 8 as in §37.1. Store each factor up to separate exchange. The target is its joint four-copy contraction address, hence the signed coefficient in the actual 26-level cut. The F14 substitution must preserve that reading. We allow joint binary probes or, for gate cost, the oriented inputs below. They are **different** access premises. Neither is an additional device input.

## Minimum repair and proof

[force.py](force.py) obtains the addresses from the matching code. All 27 distinct addresses have distinct coefficients in the 26-level cut. Of 36 separate records, 27 have one target and nine have two. The least collision is cases 10 and 12, with shadow 7 and addresses 208 and 3160. The relative answer at 7 is Both. At 0 it is forced zero. The full 81 cases are exhausted. [TwoPairs.obl](TwoPairs.obl) runs covers, force, derive and the explicit circuit, including negative claims. The one-bit lower bound follows from the collision. No function of the existing record repairs it.

For a factor with ordered local choices $a,b$ set $u=[a\ne b]$, $o=[a>b]$. The unordered factor determines $u$. A pair's relative bit is zero if either factor is inactive, otherwise it is the XOR of the two orientations. It is exactly
$$
 d_{ij}=o_i u_j+o_j u_i
       =(o_i+o_j)+(o_i+o_j)(u_i+u_j)
$$
over the binary field since $o_i u_i=o_i$. The last expression uses other and one F9 change. It repairs all nine collisions. On states with $u_i=1$ vary $o_i$, and independently vary $u_j$ with $o_j=0$. The result is their product. No affine rule on the individual inputs supplies it.

For composition preserve **labeled** factors up to a simultaneous slot exchange. If $h>0$ factors are active, the fibre contains $2^{h-1}$ joint orientations. Pick the first active factor and compare it against the others. The count is exact by the fibre bound, including zero comparisons for $h=0$. A fixed pair list must contain every edge since just its endpoints might be active. For the circuit bound take mixed binary differences on the two varying inputs above. They pick out that edge alone among the outputs. Thus all pair answers are linearly independent modulo sums of single-factor functions. Each paid gate increases the span of available functions by at most one even when its inputs are computed. One gate per pair attains the bound. This repeated test addresses composition with labels retained. Further quotienting by permutations of whole components can change the target.

## Next irreducible reduction

The one-bit repair is a statement about evaluation of the proof. In particular independently discarding both orientations and then allowing arbitrary classical postprocessing fails. Nothing in the computation supplies an uncharged orientation to a sender, path owner, or decoder.
