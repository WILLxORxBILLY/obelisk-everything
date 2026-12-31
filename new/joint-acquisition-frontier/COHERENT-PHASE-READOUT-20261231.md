# Exact phase-only readout for composed Pauli carriers

31 December 2026. Cross-proof continuation of [Pauli composition quotients](PAULI-COMPOSITION-QUOTIENT-20261231.md), the common K4 handoff and the [parent-conditioned signed lift](PARENT-CONDITIONED-F18-20261231.md). Initial K4 computation independently reproduced; general parity-dependent query laws and sharp fixed-schedule asymptotic derived in this pass. The representation-support method for group discrimination is standard; this is its explicit conditional resource application to the Obelisk fixture, with no claim of worldwide first priority.

## Interface and phase group

Use m≥3 coherent mobile resident positions. An installed effect may be queried repeatedly; known unsigned action and known tensor-channel label effect can be cancelled by a known representative. This cancellation, stable root, reusable effect, coherent routing and Fourier readout are stipulated capabilities for this theorem and separately priced in the native task. The remaining central labels i^(a_j) obey Σ a_j=0 mod2 in the signed kernel, where a_j∈Z₄. Set a root position to phase 0 projectively by writing x_j=a_j−a_root∈Z₄ for the d=m−1 other positions. If m is even, Σx_j is even; if m is odd, any x occurs by selecting the appropriate parity of a_root. In the latter case only even common global phases were elements of the original kernel; subtracting arbitrary root phase is a coordinate presentation of the channel rather than a physical operator in that kernel.

The relative phase groups are therefore A_d={(x_1,…,x_d) in Z₄^d : Σx even} for even m, and Z₄^d for odd m. They have 2^(2m−3) and 2^(2m−2) elements respectively, matching the exact hidden relative phase fibre of the earlier Pauli composition theorem. The mobile phase oracle is diag(1,i^x₁,…,i^x_d) in this chosen root presentation. Tensor-register local channels carry no information at all about this relative phase fibre. The ability to use this diagonal representative coherently (including a common root for all branches) must be demonstrated in .obl, not inferred from knowing a channel only up to phase.

In the even case the characters indexed by w∈Z₄^d are identical for w and w+h, h=(2,…,2), since h annihilates A_d and its annihilator has size two. In the odd case all 4^d characters are distinct.

## Exact representation-support criterion

A forward use can shift a character index by 0 or a positive standard basis vector; an inverse use by 0 or a negative standard basis vector. The zero is the calibrated root route. For a fixed use schedule expand any output pure state, allowing arbitrary x-independent interleaving and ancilla, in the site paths: the dependence on x is a linear combination of characters whose indices are reachable as sums of the allowed steps. Thus the entire family of final state vectors is in the span of at most the number of distinct reachable characters. Perfect discrimination of all |A_d| phase labels requires at least |A_d| dimensions (for mixed outputs, use a purification; in a fixed schedule, deferring measurement can only enlarge the available model). Conversely if every character is reachable, choose one path per character, coherently prepare a uniform superposition of those paths, use the installed effect on the appropriate routed positions, and implement the inverse Fourier transform on the path labels. The output states are exactly orthogonal by character orthogonality. All paths have the same number of declared uses via the root route. This is a concrete executable algebraic construction in the promised coherent model; x-independent gates and routing are not free physical resources outside that model.

Coherent direction choice means the actual oracle can apply the forward or inverse installed operation under coherent path control, with a common phase reference. A callable classical inverse alone does not establish this stronger interface. The fixed-schedule result below allows x-independent intermediate processing, not classical adaptive feedforward choosing the next direction; the coherent extended oracle gives a lower bound for more flexible models only when they are properly embeddable.

## Exact K4 controls (m=4,d=3,32 phase labels)

| access contract | shortest exact number of installed uses |
|---|---:|
| Forward only | 5 |
| Fixed mixed schedule | 4, with 3 forward and 1 inverse or the reverse |
| Coherent direction choice | 3 |

Forward-only character counts for 1..5: 4,10,20,29,32. Fixed total 3, p forward 0..3: 20,28,28,20. Fixed total 4, p forward 0..4: 29,32,31,32,29; the balanced 2+2 route fails by one character. Coherent ± direction counts at 1..3 are 7,22,32. All checked with direct finite reachability and separately with the residue-count minimax below. These are installed-effect queries, not the nine elementary K4 rooted receipt crossings, and not a substitute for the phase reference.

## Closed form for forward and coherent choice, arbitrary site count

With forward only, the shortest route to a residue character w has length Σ w_j in standard residues 0,1,2,3. With coherent forward/inverse it is Σ min(w_j,4−w_j) (Lee length). For even m minimize each cost over w and w+h. For odd m no quotient exists.

- **Even m (odd d)**: forward query count 2d−1=2m−3, exactly. The two forward costs sum to at most 4d. If any coordinate is even the sum loses at least 2, giving min≤2d−1. If all coordinates are odd both costs are odd, so their min≤2d−1 as well. A balanced number of 1 and 3 residues (counts differing by one) attains it. For coherent ± the two Lee costs sum exactly to 2d, so min≤d, and any all-odd word forces d. Hence coherent query count d=m−1.
- **Odd m (even d)**: forward query count 3d=3(m−1), attained by all-3 character; coherent ± query count 2d=2(m−1), attained by all-2 character.

## Fixed mixed schedule: exact finite algorithm and asymptotic optimality

For p forward, q inverse calls, let a,b,c,z count residues 1,2,3,0 in a character, so z+a+b+c=d. A coordinate can be realized by a forward positive residue or its shortest all-inverse representative, as any cancelling steps are unnecessary. Starting with only inverse costs, converting a 1 to forward consumes 1 and saves 3 inverse uses; a 2 consumes 2 and saves 2; a 3 consumes 3 and saves 1. Thus greedily convert 1s first, then 2s, then 3s. This is exact by exchange: if a feasible unused cheaper conversion remains and a more expensive conversion is used, swap the latter for the former to decrease cost and increase savings; leftover forward calls can be routed through the calibrated root.

Define r=min(a,p), s=min(b,floor((p−r)/2)), t=min(c,floor((p−r−2s)/3)), and
B_p(a,b,c)=3(a−r)+2(b−s)+(c−t).
This is the minimum inverse budget for that representative at forward budget p. For even m the exact required inverse budget at p is
max over nonnegative z+a+b+c=d of min(B_p(a,b,c), B_p(c,z,a)).
For odd m omit the min with the complementary representative. Minimize p+that budget over 0≤p≤3d. All these are finite integer counts; this is an exact polynomial-sized computation using the four count types, not expansion of exponentially many character words.

In the odd-m case a fixed schedule p=q=d already reaches all characters with shortest representatives. Convert residue 1 forward, 3 inverse, and split 2s between budgets in blocks of two. Since d even, floor((d−a)/2)+floor((d−c)/2)≥b for all a+b+c≤d (the cases a+c=0 and 1 are immediate, and for larger a+c the bound follows by losing at most one in the floors). The all-2 character forces total 2d, so the exact fixed optimum is 2d.

In the even-m case the fixed optimum is asymptotic to 9d/7, up to an additive constant. This is intermediate between 2d−1 and d.

For the upper bound use the continuous relaxation p=3d/7,q=6d/7. The relaxed greedy inverse budget is the maximum of
0, 3a+2b+c−3p, a+2b+c−p, (a+2b+3c−p)/3.
The last term is ≤q. If the original representative fails then either 2a+b−z>8d/7 or b−z>2d/7. For its complementary representative failure similarly requires 2c+z−b>8d/7 or z−b>2d/7. Both cannot fail: the two first inequalities add to 2(a+c)>16d/7, impossible; the two second are disjoint; and each mixed case forces one count >5d/7 and another >2d/7. Round p up to an integer; the greedy fractional-to-integer loss in required inverse calls is at most one by the only last partial conversion (remainder <2 or <3), so q=ceil(6d/7)+1 suffices. This gives ≤9d/7+3.

For the lower bound use symmetry p≤q. If p≥3d/4 the total is already ≥1.5d. Otherwise the all-1/all-3 character forces q≥d−p/3 (the competing representative has budget 3(d−p) which is at least d−p/3 in this range). If p≥d/2 this gives p+q≥4d/3. If p≤d/2, choose a=0,z=0,b nearest to (d−p)/2,c=d−b. At the continuous exact value b=(d−p)/2, both representative budgets are 3(d−p)/2: in the original, use some 2s forward, and in the complement use some 1s forward. Integer rounding loses at most a constant (the slopes are bounded by 3; continuous optimum lower bounds integer feasibility). Thus q≥3(d−p)/2−O(1). Minimizing max(d+2p/3,3d/2−p/2−O(1)) gives ≥9d/7−O(1), with the intersection at p=3d/7. The exact discrete optima are computed by the displayed minimax, not claimed equal to a single rounding formula.

Illustrative exact counts:
| m sites | phase bits | forward | fixed | coherent |
|---:|---:|---:|---:|---:|
| 4 | 5 | 5 | 4 | 3 |
| 6 | 9 | 9 | 7 | 5 |
| 8 | 13 | 13 | 9 | 7 |
| 10 | 17 | 17 | 12 | 9 |
| 12 | 21 | 21 | 14 | 11 |
| 16 | 29 | 29 | 19 | 15 |

Thus phase-bit count, accessible signed action, fixed direction word cost and coherent-direction query cost are demonstrably different. This is a sharply priced native target: derive the calibrated root, cancellation, routing and controlled forward/inverse from the same positive-parent F18 contact implementation or record precisely which extra capability they require.

Exact replay `phase-query-replay.js`: verifies the K4 counts by character reachability, general analytic regimes by enumeration through m=7, exact fixed-schedule minimax through m=16. Representation support as a query discrimination method is established (see [Copeland–Pommersheim, Quantum query complexity of symmetric oracle problems (2021)](https://quantum-journal.org/papers/q-2021-03-07-403/)); no world-priority claim. No Lean or native hardware replay.