# The five actors have a blind direction

The [first correction](Repair.md) used coordinate probes on the eight-port chart. What if the controller sees only the five actors' own hit readings and the stable trit? Grant unlimited present-time otherness and change. The answer is still negative. A single existing comparison, confined to the unique place where **all five** can act, suffices if proposals remain locked until the controller expressly settles. This result concerns the monitor's own state. The trit must still register the actual use.

## The exact subset geometry

Reorder the same actor indices as $2,0,1,5,7$. Their restricted comparison matrix is the adjacency of a path. Label grade 46 by $011100$. Toggling actor at position i toggles adjacent digits $i,i+1$. This is an injective affine map of the five changing bits into the even-difference slice because the five consecutive difference vectors are independent. At grade 46 the five hit bits are exactly the consecutive digit differences. On toggling coordinate i both descriptions change precisely the two neighboring differences, or one at an endpoint. Thus the identity holds everywhere. A total turn swaps adjacent digits, including the null case when equal. The component is exactly the 20 weight-three words, since adjacent swaps generate all permutations.

This realizes the [Report 43 subset action](../fibres/Theorem.md) on the **actual** veto monitor. All five hit readings together identify the word up to complement. In grade coordinates complement is $x\mapsto x+134$, the radical $p_2+p_1+p_7$ of the actor span, with addition by otherness. It commutes with every turn. No amount of composing their readings, even adaptively, can break this symmetry. The boundary-pair probe of [Repair](Repair.md) is in their span. It sees ten future classes for each h, whereas actual membership in the corresponding settled pair sees twenty.

More generally for the adjacent swap bank on length n, consecutive differences recover a binary string by integrating from either initial bit. On a fixed weight slice only the middle layer admits both. Any nonconstant extra reading that separates even **one** complementary pair then separates all remaining pairs under future reuse, by transitivity and commutation. A reading equal on all complements cannot help. Thus on the even middle layer the least reusable size with the hit readings jumps from $\binom{n}{n/2}/2$ to $\binom{n}{n/2}$ exactly at that separation.

## A cut proof that the hidden orientation matters

Fix $h=1$. All six grades are admissible starts. A memoryless controller using only their five actor readings must give complementary grades the same command. Even a choice of several buttons guaranteed to work under every selection can be reduced to a deterministic one by fixing a common tie rule. Holding represents stopping. Every visited grade must eventually settle at 138 or 173. These grades are individually fixed and are not complements of one another. Two successful grades therefore cannot be complements. Iterate both for the larger of the two settlement times.

In particular 10,12,141 are excluded as mates of 140,138,11. The start 8 must reach 173. Its only effective neighbors are 10,12,136. So 136 must succeed. The only entrances to $\{173,175\}$ from outside are via 141 or 172, so 172 must succeed. But the start 46 must move and has only neighbors 14 and 42. These are the mates of 136 and 172. Contradiction. This argument permits detours, visits to other boundaries and arbitrary Boolean logic. [Lean](lean/Corner.lean) proves this obstruction. Extend a rule on the component by holding outside it. [The graph check](corner.py) verifies the finite neighborhood premises from the actual turns.

## A one-place repair

Only grades 10 and 140 have all five hits. They are the two alternating triples. Probe $p_3$ there, obtaining one on 10 and zero on 140. The monitor already has this probe for veto at a settled boundary. The usable extra column is
$$
          b(x)=B(p_3,x)\prod_{i\in A}B(p_i,x).
$$
The expression uses five changes. Conditional access to the physical probe requires a guard. Unconditional evaluation of this expression alone need not save any physical reads.

Here is a witness derived by searching the actual turn graph. Each line is a path of grades. Equal consecutive entries are unnecessary. A singleton means hold, and any last grade stops. The successive XOR differences identify the unique actor at each step.

~~~
h = 0     140              173 172 140
          8 10 14 46       46             138 10 14 46
h = 1     140 172 173      173            8 136 140 172 173
          46 14 10 138     138            11 10 138
h = 2     173 172 140 136 8                8
          46 42 10 8       138 139 11     11
~~~

On each h all repeated grade occurrences prescribe the same suffix. Complementary visited grades prescribe the same next button except at 10 and 140. Thus the local rule depends only on the five readings, h and b. At most one visit to the all-hit pair occurs per path, counting the stop test. Every path has minimum length and all together use twelve grades. The grade 140 can be passed while h is 1 or 2. Keep proposals locked. The ability to distinguish release from a raw boundary visit is essential for this version.

The [native program](Corner.obl) derives all fifteen button columns for the three h values. It extends unvisited reading classes by hold. Removing b produces collisions. On the **unrestricted** turn bank the five readings alone satisfy `reuse`, with ten classes. Adding b gives eleven instantaneous classes, then 16,19,20 at future depths one to three. The extra column by itself gives 2,7,13,17,19,20. Native `compile` tests the final counts. A reader adequate for the restricted feedback therefore need not predict its own future under arbitrary moves. The controller is a constructed option, with no claim that it is selected by the language.

## Exact price of a stricter barrier

Without any persistent controller bit, price one external binary comparison each time the current five-bit reading needs a distinction. Count one uninterrupted repair, including its final decision and excluding the later X proposal test. Repeated polls can repeat the cost. The exact worst-case prices at the three trits are **1,1,1** with a release barrier and **1,2,1** when no path may pass another boundary. In the latter case even a different location for the one extra test does not suffice at h equal to one. The same probe $p_3$ distinguishes any complementary pair.

For a reproducible finite lower bound, enumerate one path for each start in ascending true old balance. Forbid cycles, stop at its required goal, reject a different destination at a visited node and require identical buttons on shared suffixes. This enumerates every possible terminating memoryless rule up to unused rows. For the stricter version also reject each wrong boundary entry. There are respectively $208,574,267$ and $36,118,14$ forests. For each forest mark exactly the complementary pairs having different commands, including stop. Every such visit needs a separating read, and no other visit does. Minimize the maximum marked visits on one path. [Exact enumeration](corner.py) reports the prices and gives both witnesses. Enumeration can require exponential work in the component size. Once compiled, a step reads five hit bits, optionally the existing veto bit, and applies at most one turn. A separate hidden control register, initial calibration outside the component or simultaneous operation changes the problem.
