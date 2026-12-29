# Each of the 293 cyclic tests can fail alone

[The original mask family](../../persistence/witness.py) · [Interruption theorem](../../persistence/README.md) · [Finite check](check.py) · [Output](check.log)

**Theorem.** For any one of the 293 tests in the explicit family, there is a blind, reversible controller passing the other 292 and failing just that test. Every machine uses the same manual menu and the same number of memory values. Every return in every machine has **exactly** the target weights. Even with all these counts supplied, the other 292 cyclic requirements cannot imply the missing one.

This is independence of these particular judgments. It gives no minimum over other possible questions and does not imply that 292 successful cyclic tests fail to force the weights. All our countermodels have the right weights by construction.

## Which tests?

Use the [reversible packet extension](../../persistence/README.md#what-can-move-and-what-a-clock-sees). Number the flats from 0 through 285 and the curves separately from 0 through 7. A question $(v,S)$ returns one exactly on the seven flats in $S$ and on profile $v$ except at rank zero. With $Z=\{0,\ldots,6\}$, the family is

$$
B_v=(v,Z),\quad
J_j=(0,(Z\setminus\{0\})\cup\{j\}),\quad
I_i=(0,(Z\setminus\{i\})\cup\{7\}),
$$

where $0\le v<8$, $7\le j<286$ and $1\le i\le6$. All are terminal words applied before the same any-minus question. For example send $v$ to profile zero, and the seven chosen flats to the other profiles, with zero shifts. Path swaps implement these permutations. Zero-shift swaps can be used since we grant the full menu of flat-to-curve transpositions with all nine-bit XOR displacements. It connects all physical states. Every actor is a single [F18 turn](../../sweep/rank/README.md#normal-form-when-all-completions-communicate).

For each question the report is its periodic binary answer up to rotation. Passing means the report determines its own value after any single permitted interruption. The comparisons for different tests have independent choices of phase.

## Two projected cycles

Choose the test to fail. Build two cycles $A,B$ on visible names and controller slots. Each consists of $N=21504=\mathrm{lcm}(6,7,1024)$ layers numbered by $t$, each of length $294H$ for $H=128$. The visible template inside a layer is the same everywhere except for one interval of $g$ ticks occupied by a flat. Its label repeats with period dividing $g$, according to the two lists below. An entry is one flat label, including when that label is the integer zero.

| Omitted test | List on A | List on B | Profiles delayed by one layer on B |
|---|---|---|---|
| $B_0$ | 0 0 7 8 8 8 | 7 0 0 8 8 8 | 1 through 7 |
| $B_v$, $v>0$ | 0 8 8 8 8 8 | 0 8 8 8 8 8 | $v$ |
| $J_7$ | 0 7 8 7 8 8 8 | 7 0 8 7 8 8 8 | none |
| $J_j$, $j>7$ | $0,b,j,j,j,j,j$ | $0,j,b,j,j,j,j$ | none |
| $I_i$ | $i,i,7,8,7,9,8$ | $i,i,8,7,8,9,7$ | none |

Here $b=8$ unless $j=8$, in which case take $b=9$. The list length $g$ is six or seven. Write $d=2$ or $1$ respectively, so $\gcd(g,512d)=d$. For every curve $v$, all its ticks in layer $t$ have reference rank
$$
r_v(t)=\left\lfloor(t-\epsilon_v)/d\right\rfloor\bmod512
$$
written as nine bits. The delay $\epsilon_v$ is one only in the last column's cases on cycle $B$. Elsewhere it is zero.

### Realizing the template

Every curve has $H$ ticks in every layer. If flat $f$ occurs $c_f$ times in one list, put $H-c_f$ fixed ticks of that flat in each layer. The two lists have the same histogram. Since the variable interval lasts $g$ ticks, over $g$ layers each name has $gH$ ticks.

For the omitted question $(v,S)$ choose a flat in $S$ absent from both lists and put all its $H$ ticks first. This is the timing marker. In increasing order of all other flat names, split the fixed quota of each into two nearly equal positive blocks. Finish with the variable interval. This gives $1+2\cdot285+1=572$ flat blocks. Insert a curve block after each flat block, including at the layer join. Assign the curves in order modulo eight, except that if the assignment is $v$ and either neighboring flat block belongs to $S$ or is the variable interval, use $(v+1)\bmod8$ instead. At most $2(1+2\cdot6+1)=28$ assignments change. Each profile has between 43 and 100 blocks, so its $H$ ticks can be distributed among them as evenly as possible with positive lengths at most three.

For the omitted question the timing marker is the only run of $H$ consecutive ones in each layer. No positive flat block touches a positive curve block. Every other block has length at most $H/2$. Thus any rotation equating two full answer strings must carry layer starts to layer starts. No artificial marker is read. A block of one of the seven already accepted flats provides this timing information.

### Executing the construction

For each name allocate $NH$ distinct slot numbers on cycle $A$ and the other $NH$ on $B$, once per occurrence of that name. Use the lower half on $A$ except at flat zero, where the halves are interchanged. Use the first available number in the chosen half at each successive occurrence. This names every projected address exactly once across the two lists. The shared memory alphabet has $2NH=5505024$ values.

Prescribe the preceding curve's reference rank throughout each flat block, including across the join from the preceding layer. On a hold choose a fixed idle actor. On a crossing use the flat-to-curve actor with displacement equal to the XOR of the two reference ranks. The table of commands and successor slots is determined entirely by the address. It is blind to actual rank. Over one projected lap every displacement telescopes, giving zero net XOR. The step is a permutation and every run is a rotation of a reference list with a fixed XOR added to the ranks throughout.

Each projected cycle takes 809,238,528 ticks. Each flat occurs $NH=2752512$ times and each signed word $NH/512=5376$ times on each run, including every translated start. Both cycles use the same number of layers. Comparing the full binary words up to rotation is therefore equivalent to comparing primitive periods up to rotation.

## Why one test fails and the others pass

For any question $(v,S)$ replace the flat labels on the two lists by their indicators of membership in $S$. Let $L$ be the set of shifts $k$ modulo $g$ matching list $A$ at $t$ to list $B$ at $t+k$. All fixed parts of the visible template already agree. On a translated run with excluded rank $w$ on $A$ and $w'$ on $B$, a match of curve answers by a layer shift $s$ requires and suffices for
$$
s\equiv d(w'-w)+\epsilon_v\pmod{512d}.
$$
Indeed the layers at which the rank is excluded form a single interval of $d$ consecutive residues with that change in its initial position. Thus simultaneous agreement with a list shift $k$ holds precisely when
$$
k\equiv\epsilon_v\pmod d.
$$
The two moduli divide $N$. The Chinese remainder theorem supplies a whole-layer rotation for every pair of ranks whenever some $k\in L$ passes. Within either projected cycle the zero list shift works since delays cancel. This proves constancy of the unphased answers for all the passing questions, hence their preservation after every manual word. For the omitted test a whole-layer rotation is necessary by the timing marker, so failure of this congruence establishes a genuine distinction.

The small lists give the following complete check.

* For omission of $B_0$, flat zero moves from positions $\{0,1\}$ to $\{1,2\}$, requiring odd shift. Only the other baseline profiles have odd delay. Flat 7 moves by an even shift, and the union of flats 0 and 7 is fixed.
* For omission of another $B_v$, the two lists coincide. Only the delayed profile needs an odd shift and the unique occurrence of zero prevents it.
* For omission of $J_7$, the union of 0 and 7 is fixed and 0 alone is a singleton. The positions of 7 change their shorter circular separation from two to three.
* For omission of $J_j$ with $j>7$, zero and $b$ are singletons. Only the omitted row sees the complement of their pair, whose shorter separation changes from one to two.
* For omission of $I_i$, the supports of $i$, of $\{i,7\}$, of $\{i,8\}$ and of $\{i,9\}$ agree after shifts $0,6,1,0$ modulo seven, respectively. Only $I_i$ sees 7 alone, whose separation changes from two to three.

Finally take two starts at slot zero, one at curve zero and one at curve one. Both lie on $A$, hence have the same report. The actor exchanging curve zero with flat zero sends the first to $B$ and fixes the second. For the omitted test the two reports now disagree. This single F15 witness works for every choice of the omitted test. It also shows that the two projected cycles communicate by permitted intervention.

## Arbitrarily long local records can still miss the failure

Fix any positive integer $h$. The 293 examples can be made to pass an extra test. In each example the histogram of all length-$h$ windows of the **entire raw output** is identical over all starting points. This includes the joint windows of every recoverable terminal answer. The one omitted cyclic report still fails.

First, even before modification, the raw one-tick and adjacent-pair histograms agree across all starts within a machine. At a fixed layer residue modulo $g$, incrementing the layer number by $g$ advances each curve rank by $g/d$ modulo 512. This is either 3 or 7, relatively prime to 512. Thus every curve position has uniform rank counts even at a prescribed list residue. Two adjacent raw ticks either repeat the same answer or cross between a flat and a curve. The flat erases its rank. On either side of the variable interval the list histogram is the same on the two cycles. These facts fix all pair counts, including the joins between layers.

Now replace each tick by $h$ ticks, taking $h-1$ idle turns at the same physical state before the prescribed turn. The controller includes a counter modulo $h$. Its tick is again a permutation, and manual interventions preserve the counter. Every new cyclic window of length $h$ uses just one old answer or a suffix and prefix of two successive old answers. Pair counts therefore determine its histogram. Stretching all answers by the same factor preserves their rotation equivalence in both directions. For nonconstant strings any matching rotation must line up change boundaries, hence shift by a multiple of $h$. Constants are immediate. The same single actor still exhibits the unique failed cyclic test.

This is a separate finite machine for each horizon. Agreement of all window histograms at once for a single finite machine would already reveal its entire cyclic output.

## Verification

Run `python3 -I check.py` in this directory. The [log](check.log) covers all 85,849 machine and question pairs. It checks list congruences, lengths, histograms, visible adjacency and the timing marker by finite periods. The formulas above justify the compression, permutation implementation, all ranks and manual witness. The computation does not enumerate hundreds of millions of ticks per construction.
