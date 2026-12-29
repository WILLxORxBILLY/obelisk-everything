# The fourth flat bit reverses the minimum-memory conclusion

[The main study](../../README.md) · [Previous execution task](../../execution/README.md) · [Predictive states](../../obligation/README.md#a-single-immediate-question-already-forces-the-full-fibre) · [Exact replays](check.log)

One exceptional-word question already distinguishes all 150,528 physical states under future manual probing. Would a controller that autonomously inspects every one of these distinctions force the weights? **At minimum memory it makes the weights impossible.** We can locate the precise change of answer as progressively more flat information must be inspected.

## Operational specification

Use the [blind reversible experiment](../../execution/README.md#the-intervention-and-the-autonomous-tick). The 286 flats and eight profiles are names. The rank is in $A=\mathbb F_2^9$. The full menu contains the exchange of any flat with any profile with any fixed XOR shift on crossing. Other names are fixed. The controller sees the name and its own slot. Each tick selects one actor and a next slot. The combined step is a permutation. Each occurring slot is possible at every physical state, as required by manual resumption with frozen memory. Count every autonomous tick including holds.

Fix $d$ from zero to nine. Here $d$ counts inspected pad bits, unrelated to geometric depth. On each uninterrupted return require the following from every start.

* Reach every signed word at every profile.
* At every flat reach all answers to the same $d$ specified rank bits. At $d=0$ this just means visiting the flat.

Equivalently one may require reaching **one fixed answer per name** from every start. Translating the initial rank translates every subsequent rank while leaving every controller decision unchanged. This converts the fixed-target version into the full-coverage version. The bit choices can be any common rank-$d$ linear projection, by change of basis. The observer can recover the bits by future manual probes on copies. The controller has no such feedback.

This is a family of operational tasks. Preservation of the ability to distinguish two states by admitted words does not itself require that an uninterrupted run visit them both.

## Exact memory spectrum

Put $h=2^{\max(0,d-1)}$. With the full menu, the minimum number of slots and the minimum allowing the exact raw ratio are respectively
$$
K_d=\max\!\left(256,\left\lceil\frac{286h}{8}\right\rceil\right),
\qquad
K_d^*=256\left\lceil\frac{K_d}{256}\right\rceil .
$$

| Inspected bits $d$ | Required flat blocks per projected lap | $K_d$ | $K_d^*$ | Ratio at $K_d$ |
|---|---:|---:|---:|---|
| 0 or 1 | 286 | 256 | 256 | Forced |
| 2 | 572 | 256 | 256 | Forced |
| 3 | 1,144 | 256 | 256 | Forced |
| 4 | 2,288 | 286 | 512 | Impossible |
| 5 | 4,576 | 572 | 768 | Impossible |
| 6 | 9,152 | 1,144 | 1,280 | Impossible |
| 7 | 18,304 | 2,288 | 2,304 | Impossible |
| 8 | 36,608 | 4,576 | 4,608 | Impossible |
| 9 | 73,216 | 9,152 | 9,216 | Impossible |

### Necessity

Project onto the name and slot. The tick is a permutation there because each address maps its whole rank fibre bijectively onto another fibre. Each projected cycle closes with a displacement $\delta$ independent of initial rank. The physical return requires one or two laps.

At least 256 slots per profile are needed in each projected cycle for its 512 distinct ranks. A flat block is a maximal cyclic string of ticks on the same flat. Its rank never changes, since every hold is an idle act. Each flat must have at least $h$ blocks per projected cycle. Every such block requires a distinct preceding profile tick, of which only $8K$ are available. These two counts give $K_d$ as a lower bound.

At $K=256$ there is just one projected cycle since each cycle consumes all slots of each profile. Each signed word occurs once and each flat 512 times on a two-lap return. At any $K$ giving the exact ratio on every return, let a projected cycle use $n_f$ slots of a flat $f$ and take $t\in\{1,2\}$ laps per return. Then $512\mid t n_f$, so $256\mid n_f$. Summing over projected cycles gives $256\mid K$. This proves the second lower bound and every impossibility in the table. The bounds apply to any permitted sub-menu.

### Construction for every $K\ge K_d$

For $d>0$ use bit 8 and the lowest $d-1$ bits as the inspected coordinates. Take $8K$ segments numbered $t=0,\ldots,8K-1$. A segment consists of one tick at profile $t\bmod8$ with reference rank $\lfloor t/8\rfloor\bmod256$, then a positive block at flat $t\bmod286$ with reference rank $\lfloor t/286\rfloor\bmod h$.

Each flat has between $h$ and $K$ blocks. Give it exactly $K$ ticks, splitting the ticks as evenly as possible across the $h$ reference ranks and then within each rank across its blocks. This is possible because the number of blocks assigned to each reference rank is bounded by its tick quota. In detail, if a flat has $q$ blocks, the ranks cycle from zero in both allocations. Rank $b<h$ receives $\lceil(q-b)/h\rceil$ blocks and $\lceil(K-b)/h\rceil$ ticks.

Number the visits to each name by their order of occurrence, filling every name-slot address exactly once. On a crossing choose the shift taking the current reference rank to the next, except on the final exit add 256 as well. Within flat blocks use any idle actor. The next slot is the one at the following visit. These rules give a fixed table indexed by name and slot alone. The table traverses one projected cycle, the next lap adds 256 throughout, and a second lap closes. All starts are rotations and common rank translations. Every required answer occurs.

If $256\mid K$, each signed word occurs $K/256$ times and each flat $2K$ times as required. For $d=9$ every flat pad then also occurs $K/256$ times. The construction does not presume which multiplicities a minimizing controller must have.

## Full physical inspection at its optimum

Take $d=9$ and $K=9152$. There are exactly $286\cdot256=8K$ flat blocks in a projected cycle. They use every available profile tick as a predecessor. Hence there is one projected cycle, every profile visit lasts one tick, and every flat has exactly 256 blocks. Its two laps must have nonzero displacement $\delta$ to realize all 512 ranks. There are 5,381,376 ticks and 292,864 actual moves in every return.

**Complete count classification.** For a fixed nonzero $\delta$, the count at any name is constant on each pair $\{u,u+\delta\}$. The 256 per-rank counts, one taken per pair, can be **any positive integers summing to 9,152**, independently at every name.

Necessity follows from the two laps and coverage. Conversely, use the same segment order. At each profile distribute the 9,152 one-tick visits among pair representatives according to the desired counts. At each flat put one pair representative on each of its 256 blocks and use its desired count as the block length. Choose shifts as before, with $\delta$ on wrapping. This constructs a reference return with all the specified counts. Other starts translate the entire array together.

### Sharp changes in weight and entropy at one crossing

For each profile the most even counts are 35 on 128 ranks and 36 on 384. The other extreme puts 8,897 on two ranks and one on each of the other 510. This is the largest possible ratio at this memory. If $n_j$ are the 256 counts, the empirical entropy in bits of the rank conditional on this profile is
$$
1-\sum_{j=1}^{256}\frac{n_j}{K}\log_2\frac{n_j}{K}.
$$
The two displayed patterns maximize and minimize it respectively by strict concavity, transferring units between two entries until as equal or as concentrated as possible.

Let $\mu$ be the raw return law with flat pads erased and $\mu_*$ the desired 512-to-one law. For the entire raw law the sharp bounds are
$$
\frac1{7007}\ \le\ \|\mu-\mu_*\|_{\rm TV}\ \le\
\frac{11815}{448448}.
$$
Indeed flats have the correct weights and each profile has mass $1/294$. Its conditional distance is $\sum_j |n_j-K/256|/(2K)$. Equalizing two counts differing by at least two cannot increase this convex sum. Concentrating all the excess above one into one coordinate maximizes it by convexity. With $r=K\bmod256=192$, multiply the resulting extrema $r(256-r)/(256K)$ and $255(K-256)/(256K)$ by $8/294$.

Both bounds can be reached with the **same historical comparison throughout arbitrary interventions**. Choose $\delta=256$, which toggles the observed parity $h_c(u)$ of bits 6, 7 and 8. For the concentrated program, on the first 256 visits per profile retain the even program's rank. On the remaining visits use zero or 256 according to the even program's $h_c$. Leave the flat blocks unchanged. Every selected shift differs from its counterpart by a vector in $\ker h_c$. Manual acts are common to the two programs. Induction on any sequence of ticks and interventions gives identical names and comparison bits from identical starts. The [given response](../../intrinsic/packet/README.md#what-the-sign-readings-preserve) is fair on each profile by the second-lap toggle. Both extrema consequently give geometric depth $6/7$, $U=4/147$ and $r^2=16/21$, with the supplied pointwise pivotality.

## Even the first feasible exact memory does not force the ratio

At $K=9216$ full inspection and the desired weights coexist by the construction. Now replace the reference rank 1 at just the second visit to profile zero by 0. Adjust the two incident shifts accordingly. The rank change cancels after the visit. Every physical state still occurs, every flat pad still occurs 36 times, but two signed words have count 35 and two have 37. The entire observed comparison remains unchanged. The same edit works at every feasible multiple of 256 above 256, since each signed rank originally occurs at least twice.

## Verification

Run `python3 -I check.py` here with Python 3.12.14. The [program](check.py) checks the block construction at all ten minima and the corresponding exact budgets. It then compiles four complete selector tables for full inspection and replays both laps of each by addressing each selected actor and computing its action. It checks return, every projected address, all rank counts, both comparison-preserving changes, the total number of moves and the two altered instructions at 9,216. [Output](check.log). The constructions, all-start reduction of the simulation, count classification, divisibility argument and entropy bounds have written proofs.


[Physical.lean](Physical.lean) imports the earlier [policy proof](../../execution/Force.lean). Starting from a surjective additive read of the pad, fixed-target access at every flat, preservation of rank on flat holds and a reversible blind controller, it proves for arbitrary finite sizes that the number of flat answers across names is at most twice the number of profile-slot addresses. It derives a distinct preceding profile tick for each answer directly from the dynamics. The two-lap capacity inequality supplies the stated flat lower bound for positive $d$. At $d=0$ the separate profile bound already controls the minimum. The last lemmas check the 9,152 bound, the 9,216 threshold given divisibility, and the peak of 8,897 given the positive pair counts and total.

With the [parent environment](../../Verification.md#reproduce) prepared, run `bash replay.sh | diff -u lean.log -` with Bash pipefail enabled. The [log](lean.log) includes the original 12 reports from the imported policy proof and four new dependency reports. Warnings are errors. The only listed axioms are propext, Classical.choice and Quot.sound.
