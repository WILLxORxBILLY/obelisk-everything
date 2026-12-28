# Knowing a sign, producing its operator and reading a state

[All 151 selections](Results.md) · [Search the register](index.html) · [Verification and limits](Coverage.md)

Suppose a laboratory has a collection of 28 signed operators. It loses some of them. Can the surviving signs tell us what is missing? Can we actually produce the missing operators? Can we still distinguish the states the operators were meant to probe?

The family of studies behind RX14–20 answers all three questions in one finite model. **At exactly twelve lost operators, three disjoint kinds of failure appear.** They separate inference, production and observation even when the same operators survive.

## Four counts that should accompany the result

| Missing set of size 12 | Number of sets | Signs determined | Direct production completes | Every real state readable in one turn or less |
|---|---:|:---:|:---:|:---:|
| Ambiguous calibration | 63 | No | No | Yes |
| Unique calibration with stalled production | 168 | Yes | No | Yes |
| A hidden state direction | 3 | Yes | Yes | No |
| All three succeed | 30,421,521 | Yes | Yes | Yes |
| Total | 30,421,755 | | | |

The first two lines come from [the twelve-loss classification](../Foundation-01a28995/Twelve.md). The third is the [later extension to state readout](../Reduction-01a28995/Failure.md). The readout column assumes the surviving turns are calibrated. A regenerated operator is not automatically installed as a control. The three tests have explicit and different permissions.

## The common experiment

Write a six-bit label as x = (u,v), using two blocks of three bits. The number naming it is u + 8v when each block is read as an integer. Addition of labels is XOR. Write q(x) = u·v in the binary field and B for its polarization. The 28 labels with q(x) = 1 are called parents in the source studies. Their reference operators are P(x) = XᵘZᵛ on three real two-level cells. For y = (a,b),

    P(x) P(y) = (−1)^(v·a) P(x+y).

Each parent squares to −I. A calibration gives the signed lift L(x) = (−1)^f(x) P(x). The coherent calibrations used in the production experiment are the affine functions f on these 28 addresses. The [original model and census](../Grand-Return-01a28995/Census.md) specify the sign convention.

### 1. Seven sign readings

There are 315 four-element subsets of parents summing to zero. Of these, 105 commute pairwise. Exactly 28 of the commuting quartets have product −I, so any three members multiply to the fourth with the correct sign. Call these the elementary quartets.

For each family form one binary row per quartet, with a one at each of its four positions. The three row spaces are nested and each has rank 21. They are equal. There are 28−21 = 7 independent undetectable sign freedoms. Every affine sign change cancels on a quartet. The augmented labels (1,x) have rank seven, so these affine changes exhaust the freedom.

**Any affine basis of seven signs determines every coherent sign.** Six binary answers cannot distinguish 128 possibilities. For example, the two elementary relations on {11,30,41,60} and {18,30,37,41} cancel their shared unknowns and give f(60) = f(11) XOR f(18) XOR f(37). A calculation with equations can eliminate an operator that neither encounter can currently use.

### 2. Nine starting operators

Allow any three available members of an elementary quartet to produce its fourth. Retain each result. Allow no free sign correction. An independent enumeration in [population.py](population.py) applied the rules simultaneously to many starting subsets, representing each subset by one bit position in the calculation for each parent. Closure stops when no new parent appears.

| Initially available | Sets examined | Sets reaching all 28 |
|---|---:|---:|
| 8 | 3,108,105 | 0 |
| 9 | 6,906,900 | 2,822,904 |

Monotonicity excludes every smaller set. The nine addresses 9, 11, 13, 18, 19, 25, 29, 37 and 58 give a witness. If the sign of a commuting product may be repaired, the source gives two repairs from a seven-set. Supplying each repaired output at the beginning can only help. Thus the number of initial parents plus the number of repairs is at least nine. The demonstrated frontier is (7,2), (8,1), (9,0).

### 3. Eleven factors for one absent target

Now change the experiment. All other parents are available. The elementary rule has been forgotten, leaving only four-point incidence. The [geometry proof](../Grand-Return-01a28995/Geometry.md) gives 36 possible origins and 120 complementary splittings per origin. These produce 4,320 distinct elementary libraries. Every candidate quartet belongs to 384 libraries. In a reference library every pair leaves at least 18 possibilities, while 336 of the 3,276 triples identify the library. In particular no single elementary quartet works in every realization.

Allow products to persist as intermediates even when they have no certification as parents. For target 9, one fixed ordered expression works without first identifying the library.

    L11 L15 L18 L19 L13 L22 L23 L26 L25 L29 L30 = L9.

The input addresses XOR to 9 and their number is odd. Consequently every affine change of signs cancels against the target. I evaluated the multiplication signs over all 4,320 cases and in both orders of each split.

Why eleven? Keep the addresses occurring an odd number of times, appending the target once. This support is nonempty because the target is absent from the input word. The [split variation argument](../Grand-Return-01a28995/Universal.md) forces its sums against all monomials of degree at most two to vanish in dimension six. The independent rank check leaves exactly 128 supports. Their weights are 0, 12, 16 and 28 with multiplicities 1, 63, 63 and 1. The smallest nonempty support has size 12, so at least 11 factors precede the target. The word attains the bound. The source treats larger dimensions separately.

The numbers 7, 9 and 11 count readings, initial resources and word length respectively. They answer different operational questions.

### 4. Equal information with unequal error tolerance

Allow arbitrary parent sign flips and report their parity on each named quartet. The target is the calibration modulo the seven affine freedoms. The three complete records agree on which changes they can identify. They differ sharply in resistance to damage.

| Report family | Named tests | Independent bits | Minimum distance | Known erasures tolerated | Unknown errors tolerated |
|---|---:|---:|---:|---:|---:|
| Elementary | 28 | 21 | 4 | 3 | 1 |
| Commuting | 105 | 21 | 15 | 14 | 7 |
| All zero-sum quartets | 315 | 21 | 45 | 44 | 22 |

For each family select 21 independent report columns. Traversing all their binary sums gives the minimum nonzero weight, which is the distance because the report is linear. The last two columns follow by deleting fewer than the distance in known positions, or requiring disjoint error balls. The source has a different [averaging argument](../Foundation-01a28995/Thresholds.md).

### 5. Why the three twelve-loss classes are exhaustive

A nonempty missing set stalls exactly when no elementary quartet meets it once. Starting from each potential missing label, whenever a quartet meets the current set once, at least one of its other three labels must also be missing in any stalled superset. Branch on these three choices and stop at size twelve. Any minimal stalled set of size at most twelve must occur on some branch. There are none below twelve, and 231 at twelve. Rank of the surviving augmented labels is six in 63 cases and seven in the other 168. All remaining twelve-loss sets regenerate because any failure would leave a nonempty stalled subset.

For the real-state test, the nine initially hidden symmetric words have two local J factors, where J = XZ. A surviving turn a moves the label h to h+B(a,h)a. The coefficient becomes visible exactly when that word is free of J. The three permutations of JJI have twelve revealing turns each. The other six hidden words have thirteen. Thus exactly three twelve-loss sets can hide a coefficient. None belongs to the 231 stalled sets. At one such loss, the missing addresses are

    11  15  19  23  25  26  29  30  43  51  57  58.

The states (I+Wₕ)/8 and (I−Wₕ)/8 give the collision for hidden word h. Two successive turns suffice for all three cases.

There is a second sharp threshold. Distinct hidden words have at most eleven common turns that miss them both. With at least twelve surviving turns, if a hidden direction still cannot be seen after up to two turns, every available turn must fix it. Otherwise its first hidden image would be a second direction missed by the same twelve turns. Exactly twelve turns fix each hidden direction. **Any fifteen losses therefore permit recovery in at most two turns. At sixteen losses, nine exceptional surviving sets keep a direction hidden forever.**

## Evidence and publication scope

[Independent incidence and product checks](parent_check.py) · [Output](parent-checks.txt) · [Population enumeration](population.py) · [Output](population.txt) · [Loss and distance calculation](lost_check.py) · [Output](lost.txt)

These checks use the stated binary model, standard Python and no project imports beyond the independent module in this folder. The mathematical articles supply the general arguments that connect the binary tests to operator realizations. I have not established literature priority for this family. The claim I would submit for comparison is the simultaneous, exact classification under the three operational tests on a common surviving set, together with the two-turn and permanent-obstruction thresholds.
