# 93 · A role becomes a route without a retained pointer

[Charge theorem](REPORT-92.md) · [Enumeration](bearing/orbit.py) · [Results](bearing/orbit.txt) · [Native E](bearing/RingE.obl) · [U](bearing/RingU.obl) · [Lean](bearing/Choice.lean)

**There is a single rule on the nine actual signed positions, without input names, that launches from either prepared bank, writes a role into one resident and keeps the original seven-actor circuit forever during service.** Its 91 effective service calls realize all 49 old decisions on decoded operands. The original charge of each whole resident stays one. No agreed first vertex, E/U selector, remembered role or instruction index is read. There is a single relative closure sign. Omitting it breaks selection. Deployment of this particular rule and continued activation are additional conditions.

## 1 · A signed transport lemma

As in 89 use seven cyclic sites and actors $A_i$ exchanging i with i+1. Use the unique cyclic direction of [92](REPORT-92.md) with ordered product −1. Give the sites formal anticommuting symbols $\gamma_i$ squaring to +1. Assign $A_i=\gamma_i\gamma_{i+1}$ except for the wrapping edge on which we put a minus sign. This is only a proof of the word identities. It matches squares, commutations and closure. Six independent edge grades have distinct subset sums, so the signed calculation on the even monomials is exact. No additional physical coordinate or metric is used.

Use the increasing monomial of an even occupied subset. A right step has sign +, a left step sign −. Indeed the suffix commutes with a pair, and the symbol to be removed either comes first or crosses its neighbor once. On the wrapping edge the extra minus cancels the odd number of other occupied sites. An exterior factor commutes with every pair. Thus the relative sign of routes with identical endpoints is determined by **parity of left steps**. This proves, among other things, why two paths arriving at the same row need not agree for future word use.

Independently label occupied and empty positions for the proof. Effective calls exchange unlike labels. On a path each class retains its linear order. On a ring each retains cyclic order. At a return, if net rightward crossings of the seam by occupied sites are w, the return permutation rotates the occupied list by w and the empty list by −w. The seam count is independent of seam by conservation. On a path the return permutation is the identity. In the ring model the net displacement is $7w$ and sign is $(-1)^{(L-7w)/2}$ for L hits.

## 2 · The recoding

Number the original oriented circuit for calculation by setting the X arc start to zero. A seven-bit integer has bit i equal to the comparison against $A_i$. Write $R_b$ for cyclic shift by b. The old rows are $R_{4r}77$ and $R_{4s}77$. At the entrances $(r,s)=(0,1),(0,5)$ respectively. X is selected by the even incoming gap rule of 92. Read 7 in a launch word as a hit by the opposite mobile. Digits below are zero based.

| Root | Effective writes into Y | Y rows before and after | Charged exterior first appears |
|---|---|---|---|
| E | 6 5 7 2 | 89 → 120 → 40 → 101 → 111 | Third hit |
| U | 7 3 | 102 → 43 → 63 | First hit |

At old checkpoints X still reads $R_{4r}77$. The new recipient V reads $R_{4s}126$. Its one missing comparison identifies the phase relative to X. It has four occupied positions. The difference d=r−s is determined up to no ambiguity since both rows shift equally under renumbering. In particular the physical rows at **all seven old diagonal cuts** have different weights.

* If d is outside ±1, use $A_{4r+3}$ on X, increasing r by one.
* At ±1 advance V with offsets **4,1,6,1** from 4s. Its normalized rows are 126 → 86 → 83 → 114 → 119. The last is $R_{-4}126$. Each of the first four has a different rotation class, so the intermediate choice is determined by the current row. At the next checkpoint s has decreased by one.

These are genuine hot turns. There are 35 X calls and 14 groups of four on V. The d update is +1 each completed decision. By 89 this is one 49-checkpoint orbit. Expanding its edges gives 91 distinct ordered row pairs. Each original actor is used on both sides. X has positive local return and V negative after seven of its logical moves. The full signed return is exact on both sides. The inverse needs the inverse word, including its direction. Launch joins a cycle and therefore the entire launch-plus-work map is not globally injective. Recovering a prelaunch state on demand requires distinguishing entry from a later return.

**Decoder.** Compute b by advancing current X through $(s-r)\bmod 7$ clean X steps in the word evaluation. This gives the X sign at the phase of the old Y. With $i=4s$ the old signed operand is exactly

$$Y=-V b A_i A_{i+3} A_{i+4}.$$

This is an expression on retained operands, not a new authorized port. A finite proof uses the rows above, the specified two launch products and right multiplication. The calculation in `run_orbit` checks this equality at all 49 cuts on both roots with a 256-bit sign truth table for each word. The four-step product has negative sevenfold lap. A shortest two-step route (4,6) has the same row endpoint but positive lap. At the next repeated phase the latter cannot decode both signs. The [Lean check](bearing/Choice.lean) reduces both products in ascending actor order.

**Full anonymity.** The kernel of the nine-by-nine comparison table has a single nonzero vector supported on precisely the actors. This follows from rank eight, preserved throughout. Reconstruct its cycle and signed direction, without privileging its cap. The two other positions are initially interchangeable as input arguments. Close the above launch and service decisions under seven rotations and both argument orders. On all 266 ordered inputs each output is single-valued. Thus no memory of a chosen rotation or of which opening is in progress is needed. Equivalently, there are 19 signed classes of fully unnumbered states, including the six launch inputs. [All labelings attaining the canonical comparison graph](bearing/anonymous.py) check the result, and also show the bare reversal failures. Names in the trace are proof coordinates. The chosen word policy remains a design choice.

## 3 · Scope of the optima

Hold X fixed in launch, permit ring calls on Y and one hit by X. Require a common reference-free encoding with a fixed base row g for V shifted by 4s, X unchanged and one common signed decoder of the displayed form with an arbitrary fixed actor product and sign. Require the sevenfold sign of Y, a fixed translated hot word per Y decision and selection from the current ordered ring rows modulo rotations and resident exchange. These are restrictions on the compiler.

* The recipient has 35 weight-four projections in five cyclic classes. For each representative enumerate every hot word of length 1 through 4 ending at the −4 shift, even with repeated intermediate classes. Across these representatives there are exactly three two-step words, all clean, no one- or three-step words, and 80 four-step words, all dirty. Thus four is optimal here. A general one-physical-step-per-side solution under the independent-cycle, coverage and shared-bit test of 89 is also impossible. Its odd-ring classification forces equal projected charges.
* At four hits per logical Y move, minimize worst launch length then sum across the two roots. The optimum is (4,5) if the full pair can identify the interior stage. The shorter launch is E 4 0 7 3 and U 7, base 86, offsets 2 6 0 2, decoder tail $-A_i A_{i+3}$. It requires joint information inside the word. Requiring distinct local rotation classes yields (4,6), attained by the displayed default. The search ranges over opening histories of length at most four, rejects repeated or exchange-fixed preterminal views, reduces every candidate decoder tail in the independent six generators, and checks joint consistency including the openings. A repeated **ordered** input class during launch with a fixed X anchor would make a deterministic loop. A swapped repeat would require writing the other side. Neither can help a shorter launch. This is a finite minimum for those stated implementations only.

## 4 · No simultaneous remote snapshot required

After the fixed signed ring is accessible, let each side know its own current row. Read the remote row one actual bit at a time under [90](REPORT-90.md)'s serial local polls and one-use committed issue contract. Allow arbitrary pauses. Initial preparation and binding are paid. There is no shared step register.

For each own row let P be the still possible positive *constant* inputs and D all possible current inputs, including negative ones. Filter both by each answer, then close D along any number of remote moves stopping at a local grant. A retry is allowed if P is empty. An issue is allowed if all D prescribe the same actual actor and grant. Minimize worst branch depth over next probes. These tests are necessary since every surviving path can be realized by pausing and delivering quiescent remote decisions. They suffice by induction on a tree and the fact that a grant freezes remote movement. The local tree may retry forever without activation.

[Exact program](bearing/polling.py) gives **four frozen versus five delay-safe remote reads** in the worst case including both launches. Of 49 possible own rows the live minima 0,1,3,5 occur on 28,7,7,7 respectively. It transports the trees under rotations and checks every answer-and-delay path. Temporary poll progress is still storage. One straightforward bound is six independent local bits and a current binary prefix of length at most five (63 nodes, six bits), plus the fixed program, active contact mechanism and ring preparation. This does not include communications to obtain the local row, the relative sign, or a signed logical decoder if requested.

## 5 · What changed in the geometry

The actual 56-call V return has order three on queries. It fixes 216 of the 12,096 ten-case charts. Across the 49 bases the two actual returns have 16, 66 or 216 common charts. Both old answers occur at 16. [Direct chart replay](bearing/returns.txt). The old order-five Y map is impossible for **any** effective returning ring word on four occupied and three empty sites by the transport lemma. Logical decoding preserves the decisions of 89, but cannot identify the new physical returns with those of 91. [94](REPORT-94.md) keeps the residents themselves and prices that distinction.
