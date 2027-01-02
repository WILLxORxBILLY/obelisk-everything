# C · One fixed return station per charge costs exactly 384 transitions

## 1. What is forced

**Theorem 19.4.** Ask to reconstruct the unknown active connection on both charges up to specified tree gauges, from whole maps of closed walks, based at one chosen grade per charge. Arbitrary valid real maps are allowed in any fixed feasible dimension, with access to all sign variants. One observation reads the whole return in a stable frame, including sign. Then the following minima are attained **simultaneously**.

| Charge | Station | Triangles | Four-step returns | Whole-map reads | Transitions |
|---|---:|---:|---:|---:|---:|
| 0 | 52 | 61 | 1 | 62 | 187 |
| 1 | 2 | 63 | 2 | 65 | 197 |
| Total | two | 124 | 3 | 127 | 384 |

These four-step returns are **not commissioned squares**. Those are known in advance. At 52 the indispensable fourth-order test is $52,6,223,255,52$. At 2 the two are $2,5,4,17,2$ and $2,185,134,187,2$. Exact [inputs](roots.json), [walks and decoding waves](loops.json), [algorithm](roots.py), [verification](roots.log).

**Lower bound.** Apply the sign-family argument of [B](Price.md) to paths. On any run the answer to each path query on this family is one bit, the sum of traversed edge changes. On every successful branch these rows must span the full sign space. Otherwise an orthogonal nonzero change takes the same branch by induction and differs on a normalized edge. The argument prices adaptive schedules too. Backtracking and length zero yield no distinction. Every informative walk costs at least three moves. Enumerating all triangles at each possible station gives the following ranks. Computation uses the unrestricted seed basis of flat sign changes from the simultaneous three-side decoder, then XORs the three masks and eliminates by highest bit.

| Charge | Triangle rank and number of stations | All stations together |
|---|---|---:|
| 0 | 28 at 2, 54 at 3, 61 at 130 | 61 |
| 1 | 61 at 60, 62 at 6, 63 at 54 | 64 |

If the dimension is $n$ and the available triangle rank is $r$, any independent basis extracted along that run costs at least $3n+(n-r)$. This lower bound also rules out a cheaper route using more calls. The two components have independent signs, and a return path cannot cross charge.

**Upper bound for genuinely noncommuting maps.** Take the spanning trees and chords in the first three fields of each [row](roots.json). Follow the tree from the root to the lower endpoint of each chord, execute it and return along the tree. In root-normalized coordinates this is the literal unknown chord action. Keep the entire matrix, without projecting to a trace or estimating a commutator. The three-side completion now fills every edge in 21 and 19 simultaneous waves. Check the 9,633 and 5,394 remaining square equations if validity was not promised. The construction was found by varying breadth-first trees, exposing triangles first, retaining linearly independent sign rows and checking full noncommutative closure. Independence alone would not justify that last step. Replay evaluates every walk by multiplying signed maps from [the 980-bit program](../17/Construction.md) before reconstruction and compares against **all 4,473 active normalized maps**. The extra chords give unit sign changes invisible to every triangle at the respective root.

### One more station saves exactly one transition

With independently selectable sites in already aligned tree frames the lower bound becomes 383. It is attained by keeping charge zero unchanged, doing the first 64 walks at grade 2 and replacing only the final length-four walk by the triangle $3,1,4,3$ at grade 3. The 64 observations recover 1,404 edges by three-side closure. These include $3,1$ and $4,3$. In path order the measured product is $M_{13}^{-1}M_{14}M_{34}^{-1}$, so left and right multiplication recover $M_{14}$. This fills the remaining 556 edges including that one. The triangle cannot be moved to grade 2 at cost three. One can transport there and back, but that costs five moves. The single-site bound excludes two stations total at cost 383, so three stations are necessary and sufficient.

There is also a separate many-site witness with exactly 125 triangles and two four-step returns. The fourth field in each input row is used with [the original trees](seeds.json). Read a closing edge from the return around it and an already known shortest path. Complete all newly determined faces before the next read. The witness spells out the walks. The three-station optimum above uses fewer installations.

## 2. What is supplied

Access is an exact signed *map* after a controlled sequence, with no view into its intermediate states. Stations are indexed by grade. One frame per root is stable through all runs. The satellite at 3 requires the identification along the tree edge $2,3$. A single free change of vertex frame cannot be silently used when the data come from different uncalibrated instruments. No algorithm for obtaining real matrices from grade comparison alone is assumed. The target is the normalized connection in the experiment's base frames. It distinguishes all future words and all input vectors. Conjugacy-only outputs, projective outputs and an observation of a single random trajectory are different tasks.

A new read of an intermediate state, parking an extra branch with no cost, and injecting a new unknown action are outside this contract. All observed walks here are scheduled in advance and may be read in any order. No promise of autonomous selection is needed. If departure and return are required at the same station, the satellite has to pay its own setup or the two connecting moves.

## 3. Minimum repair and price

With nonnegative unit setup price $s$ per installed site, read cost $r$, transition cost $t$ and extra cost $c$ for calibrated access to the additional station, the two exact schedules give the minimum
$$127r+2s+\min(384t,383t+s+c).$$
Here $c$ is paid once whenever extra sites are enabled. Common initial calibration, frame stabilization, per-run preparation or a refusal branch must be added if required by the apparatus. The comparison is conditional on all 127 reads being returned as specified. The extra station is strictly preferable exactly for $s+c<t$. With synchronized whole-map calls the worst walk length is four and cannot be three even with arbitrary stations. For a four-dimensional basis-vector implementation from independent launches, multiply the path counts and moves by four. Thus 508 launches and 1,536 moves implement the fixed-site rule before paying for reset and signed output. This is an implementation price, not a lower bound against collective physical measurement.

One independent sign bit behind each seed is necessary and sufficient on the calibrated sign family. For the unrestricted problem, tree gauges plus a literal array of 127 whole matrices suffice. In the chosen tree coordinates, if each orthogonal return estimate has operator error at most $\epsilon$, inverse and negation preserve the error. Each recovery adds the three prior error bounds. Propagating coefficients with tree 0 and seed 1 gives maxima **10,828 and 4,240**, so $\min(2,10828\epsilon)$ bounds the maximum reconstruction error for both fixed-root schedules. These are conservative coefficients for this decoder. For exact frame arithmetic and requested tolerance $\delta<2$, it suffices to ensure $\epsilon\le\delta/10828$. Rounding entries of a four-dimensional orthogonal matrix within $2^{-b}$ then choosing a nearest orthogonal matrix in Frobenius norm costs at most $8\cdot 2^{-b}$ in operator norm by the triangle inequality. This does not price estimation from noisy draws.

## 4. Remaining reduction

The [native control](Axis.obl) tests the four sign variants of the two last charge-one chords. Erasing them leaves every grade-2 triangle unchanged. Even keeping the first quadrilateral leaves rows 0 and 2 indistinguishable. The satellite gives exactly the missing sign on this fibre, with no products required in the binary decoder. Whole-map recovery is proved separately above. This is an observation and reuse theorem for an existing controller. Whether the required returns can be generated in four real dimensions still depends on [the two residual feasibility tests](Price.md).
