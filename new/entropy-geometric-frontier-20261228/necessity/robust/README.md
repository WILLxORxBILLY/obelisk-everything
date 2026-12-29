# How hard is it to erase a witness of nonconstancy?

[Experiment](../../execution/README.md) · [Terminal probes](../../sweep/README.md#one-recoverable-question-forces-the-ratio) · [Controller check](check.py) · [Results](check.log)

There is a single operational optimization that forces the weights without a prescribed memory cost, block length, target frequency or cyclic report. It tests the weakest possible retained reading, the constant. Its extra premise is that this particular test must resist as much adversarial damage as possible. The [Pareto version](#pareto-comparison-for-all-raw-f15-questions) compares all raw F15 questions at once over equal durations.

## A finite decision problem

Use the reversible experiment on $S$ with $N=294\cdot512=150528$ physical states and a controller memory set of size $K$. A tick permutes $S$ times the memory set. Every start is admitted, and holds count as ticks. The examples are blind controllers using the full menu of single flat-to-profile exchanges, each adding a chosen XOR on crossing. The upper bound needs only the permutation and the product domain.

At each tick a box emits one bit. The box is either stuck at some fixed bit, or it applies a fixed but undisclosed permitted word $W$ on a copy and reads whether any early sign is negative. For the second case allow exactly the final answers recoverable from the raw read $D$. The tester sees the stream alone. Its task is to decide whether the constant record suffices for this box on the full physical domain. This is the [F15](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F15/text.md) question $0\vdash B$ under the stated promise.

The answer is yes for a stuck box. For a working box it is no. Indeed the possible working bits are exactly

$$
B_{A,w}(s)=[i(s)\in A]-[s=w],
$$

where $A$ contains eight names and $w$ is a signed word at a profile in $A$. All such bits are nonconstant. A word permutes names and transports the one all-positive exception. An exception on a flat would split an erased fibre. Conversely one can send $w$ to the all-positive exception and permute the remaining names fixing that fibre pointwise, using [endpoint exchanges](../../sweep/README.md#what-the-terminal-words-can-and-cannot-see). Each working bit has 4,095 positive **physical states**. This counts a truth table, without assigning frequencies to runs.

Choose any controller and any finite length $T>0$. Maximize the smallest fraction of coordinates an adversary must erase to make two opposite answers to the decision problem indistinguishable. The adversary can choose the start, working word, stuck value and damaged positions. The detector must work without knowing any of them. No step requires that a retained stream predict anything after an interruption.

## The sharp distance

Write $y(x,B)$ for the number of ones in the block starting at $x$ with working box $B$. The distance in coordinates between the two decision classes is

$$
d_T=\min_{x,B}\min\{y(x,B),T-y(x,B)\}.
$$

A working block can be confused with a constant exactly when every coordinate showing the opposite value has been erased. With up to $e$ flagged erasures and $s$ unflagged bit flips, exact decision is possible iff $e+2s<d_T$. For sufficiency, no two opposite-class words can yield the same received string. For necessity, erase as many differing coordinates of a closest pair as allowed and split the remaining differences between the two corruption budgets.

**Theorem.** The largest possible $d_T/T$ is $4095/N=195/7168$. Equality holds iff every length-$T$ block from every start has the target raw histogram. In particular $N$ divides $T$. The first optimal length is $N$, with resistance to 4,094 erasures or 2,047 flips.

**Proof.** For any single fixed working box, every tick prefix permutes the augmented domain, so

$$
NKd_T \le \sum_x y(x,B)=TK\cdot4095 .
$$

This finite array identity uses no law of initial conditions. Equality of the bound forces equality of every summand with $d_T$, for each box separately.

Fix one block. Changing the exception within one profile shows that signed counts are equal there. Fix a profile and swap two arbitrary other names in and out of the eight-name set, leaving the exception fixed. Their counts agree. There is a profile outside any given pair, hence all 294 names have common count $T/294$. Each signed count is therefore $T/N$, proving divisibility and the target weights. Conversely those counts give $y=4095T/N$ in every block and the zeros are more numerous. That distance is attained by the first construction below.

Taking the difference of two consecutive length-$T$ histograms shows that the raw word at $t+T$ equals the one at $t$. Thus the requirement also forces the weights on each least return. Periodicity is a consequence of optimality. A machine can have the correct weights on a longer return while missing the optimum at a shorter block length.

## Pareto comparison for all raw F15 questions

The previous task uses one particular binary question and its substitutions. There is a version which does not select a question, a tradeoff between questions, or even a common cost per unit time.

For **each** pair of finite readings $R,Y$ obtainable from $D$, present the sampled rows $(R,Y)$ to the F15 test. How many individual rows must an adversary delete to make the surviving rows satisfy $R\vdash Y$? A surviving row set is consistent exactly when some decoder $f$ has $Y=f(R)$ throughout it. For a block from $x$, write $D_t(x)$ for the raw word at tick $t$. The least number of deletions is

$$
c_x(R,Y)=\min_f\sum_{t<T}[Y(D_t(x))\ne f(R(D_t(x)))] .
$$

Indeed each disagreement with the surviving decoder must be deleted, and deleting precisely those disagreements suffices. Empty decoder fibres may be filled arbitrarily. Equivalently keep the largest equal-answer group in each attained record fibre. The guarantee is $c(R,Y)=\min_x c_x(R,Y)$. A genuine factorization has cost zero.

Compare two finite reversible controllers over **the same number of ticks**, any positive common multiple of their permutation periods. Each guarantee scales by the same factor if the comparison duration is multiplied by an integer. The pairwise ordering is therefore independent of which common multiple was used. Prefer a controller only when it is at least as resistant for every question and strictly more resistant for some question. Assume the class of alternatives includes the reference controller below.

**Theorem.** The undominated controllers are exactly those with the target raw histogram proportions on every orbit. The comparison does not charge hardware, controller memory or the number of distinct turns.

**Proof.** Put $b_f(s)=[Y(D(s))\ne f(R(D(s)))]$. For each fixed decoder, every block has at least $c(R,Y)$ disagreements with it. The prefix bound gives

$$
N c(R,Y)\le T\min_f\sum_{s\in S} b_f(s).
$$

The [formal bound](Detector.lean) holds even when the adversary changes the decoder with the start. On any duration divisible by $N$, the reference machine meets every bound simultaneously. Every block repeats the raw histogram of the full physical truth table $T/N$ times, which multiplies every decoder's disagreement count by the same factor. This also proves simultaneous optimality for every controller having the target proportions on each orbit when compared over common periods.

Conversely, compare an undominated machine to the reference over a common period. Every bound must be saturated. Take the constant $R$ and the indicator $Y$ of each single raw word $u$. Each indicator is an ordinary finite question on $D$. Its physical support size $a_u$ is one on signed words and 512 on flats, always below $N/2$. The bound is thus $Ta_u/N$ after division by $N$. On each start the number of occurrences of $u$ must be at least that large, since deleting all its occurrences makes the remaining answer constant. These lower bounds sum to $T$. Every count is exact, on every start. Dividing by the number of repetitions gives the assertion on each orbit.

**Fixed horizon.** For any preassigned duration divisible by $N$ the same argument works without waiting for common periods. Undominated guarantees at that horizon force the target counts in every block. At other durations the exact integer counts are impossible. Already at $T=1$ every question passes on the one sampled row, so all controllers tie at zero deletion cost. Also, keeping just whether a conflict occurs over a common period makes every machine with full raw coverage tie. Resistance to deletions is an additional requirement beyond the truth condition of F15.

## The same detector can lose the flat weights

Suppose the tester must also identify which distinct working function is present. Give it the controller and the aligned start. Otherwise two different rank exclusions with the same eight names can be exactly offset by changing the initial rank in a blind controller, even without damage.

**Theorem.** The maximum relative minimum Hamming distance for this enlarged identification problem is $2/N$. At equality the following are necessary and sufficient on each block.

* Every signed word occurs $T/N$ times.
* The count of any two distinct flat names together is at least $2T/N$.

For any two distinct signed words choose an eight-name mask containing both profiles. Changing just the exception makes the two streams disagree exactly at those two words. Prefix counting bounds the relative distance by $2/N$. At saturation each such pair has count $2T/N$ in each block. Comparing pairs with a common member makes every signed count $T/N$. Swapping one flat for another with the exception unchanged gives the second condition.

Conversely for equal masks and unequal exceptions the distance is $2T/N$. When the masks differ on any curve, that curve alone gives at least $511T/N$ disagreements. Masks differing only on flats differ on at least two, sufficient by the second condition. Each working mask also differs from both constants on at least $2T/N$ ticks, since the curve supplies $511T/N$ ones and some other curve can supply zeros. If all eight curves are inside the mask, the 286 flats supply the zeros. The two constants differ everywhere. This proves the assertion. The third example below attains the bound with unequal flats.

Hence changing the F15 task from deciding recoverability to identifying the actual truth table changes what optimality forces. Even perfect, fast access to every raw singleton does not select the weights. One signed singleton requires a worst-case block of at least $N$ ticks by the same prefix count. The third example sees every raw word within $N$ ticks from every start.

## Three controllers checked on every block

For a projected cycle with $L$ layers, visit the eight profiles in order per layer and insert one flat block immediately after each visit. Blocks 0 and 1 use flats 0 and 1, both aligned. The rest cycle over flats 2 through 285. Give each flat a total of $L$ ticks unless specified otherwise. Put all but one tick per later block into its first block. Each projected cycle has $294L$ ticks.

Give the profile visits in layer $j$ reference rank $j$ unless specified otherwise. Each flat keeps the preceding rank. Use an idle turn during holds. On crossings add the XOR between consecutive reference ranks. The last exit targets the initial rank translated by a chosen nonzero lap shift. Label each name's visits by successive memory values across the projected cycles. The next memory and the actor then depend only on the current name and memory. This table is reversible because the projected cycles partition all addresses and the shifts are bijections. A full return takes two laps. Different initial ranks translate all ranks by one common XOR.

**Optimum.** Take one $L=256$ cycle with lap shift 256. Here $K=256$. Every length-$N$ block contains each signed word once and each flat 512 times.

**One fewer erasure.** Take one $L=512$ cycle with lap shift 1. Only at profile zero change layer 4's reference rank from 4 to 2. An $N$-tick block contains every projected position once. For each profile its ranks are a suffix of the list followed by the prefix with low bit toggled, up to a common translation. For each ordinary pair of ranks matched by this toggle there are two positions in total. The exceptional pair $2,3$ has three positions in the order $2,3,2$. Toggling any prefix leaves both symbols present, so no rank occurs more than twice. The pair $4,5$ has only one position. Each name still occurs 512 times. Therefore $d_N=4094$, attained by excluding a doubled word, and the box test survives 4,093 erasures.

On the full $2N$ return, counts at profile zero are three for ranks 2 and 3, one for 4 and 5, two for the others, up to translation. All signed words occur. The altered ranks agree on the historical comparison, which uses only the three high rank bits at a fixed profile. The crossing survives.

**Optimal identification, unequal flats.** Take two $L=256$ cycles, each with lap shift 256. On one, replace the quotas of flats 0 and 1 by 511 and 1, and on the other by 1 and 511. Each name uses $K=512$ slots over both cycles. Every $N$-tick block contains each signed word once. The two flat counts are **1,022 and 2**, in either order. All other flat counts are 512. This preserves the crossing as well as the optimal identification distance. The distance to the stuck boxes alone falls to 3,585.

[Run the check](check.py) with Python 3.12.14 using the command below. It replays every projected address, both laps, and every possible aligned length-$N$ window on the reference returns. It uses the extremal seven other names and the largest and smallest excluded counts, avoiding enumeration of every composition. Common XOR translation gives all remaining starts by the argument above. [Recorded output](check.log).

~~~bash
python3 -I check.py | diff -u check.log -
~~~

The constant-record question uses Obelisk's judgment. Its promised box family, sample access, adversarial channel and choice to maximize robustness remain operational specifications. The proof gives a sufficient task with an exact failure boundary. It does not make the task necessary for Obelisk itself.

## Formal checks

[Detector.lean](Detector.lean) proves the prefix total, the constant total, the all-size detector bound and its equality condition for any nonnegative integer read. Two further lemmas check the bound for arbitrary decoders and attainment given replication of the raw histogram. Use the indicator of a working box or the indicator of a disagreement between two boxes. The channel interpretation, recovery of counts from the substituted masks, and realizations are written proofs. [Lean output](lean.log) records the toolchain, input digest, command, axiom dependencies and exit code. Set absolute MATHLIB and WORKDIR paths as in the [study instructions](../../Verification.md#reproduce), then replay from this directory.

~~~bash
set -eo pipefail
export MATHLIB WORKDIR
bash replay.sh | diff -u lean.log -
~~~
