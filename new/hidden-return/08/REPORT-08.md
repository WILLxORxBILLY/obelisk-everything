# Obelisk 08 · Where does a computation begin?

**Hidden return · Eighth report**\
[Interactive atlas](atlas/index.html) · [Proof appendix](REDUCTION.md) · [Evidence](LEDGER.md)

**Exact finite realization is undecidable even when every wait returns to the same legal entrance.** One silent permutation, two fair binary answers and a compulsory undo between them suffice. The probe names, legal scripts and public guard can all stay fixed. The rational probabilities alone can encode a program input.

[Report 06](../06/REPORT-06.md) used an exceptional first date. [Report 07](../07/REPORT-07.md) removed it for a failure of finite truncation. That left open an algorithm that reads the numbers and decides how far to look. Theorem 08.1 rules out such an algorithm. The positive instances are recursively enumerable complete. Even on this family **every finite horizon passes**, including for negative instances.

![The same legal entrance on both sides. A step test is the only extra delay class.](atlas/05.png)

If all positive delays repeat from one, 06.2 compresses any solution to a computable period by lifting the second date through whole wait cycles. If delay one can stand alone, a constant tail from two already suffices for hardness. This class boundary holds under full entrance recurrence. The exceptional delay carries many comparisons. A single exceptional *pair* is a different question.

<!-- page -->

## 1 · Start every row without starting every date

A single initial draw supplies a persistent point. All actions are permutations and answers are deterministic on the pre-action point. For every legal pair of names the two answers of $W^i R_a\bar R_a W^j R_b$ are therefore $a_i,b_{i+j}$ on one table. The intervening undo is an actual command. Conditioning on the first answer changes the analyst's distribution. It does nothing to the point.

A pure public entry at every date would prevent departure. Instead a copy constraint from 07 forces **some** positive private mark $M_i$ in every finite solution (A5). Two alternative first probes agree positively on the mark and cancel elsewhere. Their separate joint laws against the same later test pin a probability inside the mark. Inside each positive mark, offset zero forces entry. Every later offset carries the next column of the machine (A6). No third release, sender identity or date input is available.

![A four-phase realization. At each date the mean is 15/32, while each diagonal entry is one.](atlas/01.png)

At first date one and second date two the [joint mass](data/sync.json) is $(1/4)(1/36)(1/2)=1/288$. The heatmap displays the last factor. The mark partitions this witness by phase. Necessity permits overlaps and unequal weights.

<!-- page -->

## 2 · How long can a false zero survive?

The old computation used one date to select a test and a further delay to verify it. A private start would consume a third index. Here the machine spends its **own transitions** verifying a decrement. It decrements the real register once, freezes it, then drains a scratch copy before continuing. Lemma 08.2 charges every premature exit even if later inflow tries to conceal it.

**Theorem 08.4.** In the local system of A2 at $C_n$ with $n\ge1$, exactly $n$ transitions suffice in the worst case to force zero initial exit. Count the endpoint inequality at the final date. Sufficiency follows by applying the score inequality $n$ times.

For sharpness propose $z=4^{-n-1}$ initially, no further exit and no inflow. At dates $1\le k\le n$,

$$c=1-z,\qquad x=2^{k-n}-2^kz,\qquad y=4^{k-n}-4^kz.$$

Both coordinates lie in $[0,c]$. The guard holds at each source $k<n$, including the initial proposal. The endpoint equals
$(1-2^{k-n})^2-(2^k-1)^2z$.
Before $n$ the square is at least $1/4$ and the loss below $1/16$. At $n$ it is strictly negative. This is a sharp local delay, without any assertion that the fake path extends to a whole program.

![Counter four. The negative score predicts the endpoint failure three dates in advance.](atlas/02.png)

<!-- page -->

## 3 · No computable stopping depth

**Corollary 08.5.** No total computable function of the entire rational specification bounds the first successful flat extension on realizable inputs. The same holds for minimum seed count, device size, wait order and rank of a realizing window including the constant. This holds even for the fixed menu of A8.

Recall the [07.2 certificate](../07/REPORT-07.md) at one public vertex. At depth $d\ge2$ use a law of complete $d$-date words satisfying three tests.

1. Match single, local and adjacent responses. Apply tail comparisons on every ordered pair of positions, even the same position. In any device adding a multiple of its period makes the delay legal without changing the endpoint.
2. Match the **whole** prefix and suffix laws of length $d-1$.
3. For each name separately its final bit is affine in its own earlier bits on positive words.

At fixed depth enumerate supports, check ranks and solve rational linear programs for strictly positive weights. A supported prefix determines its last extension. Balance makes the successor map onto, hence a permutation. Every translate obeys the same affine relation. Multiplying by the first indicator and averaging propagates a constant tail forever because the initial $d$ products already equal the required value. Conversely average over all shifts of a finite device. On $N$ points the span of each name's shifts and one stops growing by $d=N+1$. Dependence persists by composition. These operations may enlarge initial support.

A computable depth bound would decide 08.1. A wait order bound allows direct enumeration of the word laws in A1. With $m$ binary names the certificate uses at most $2^{m(d-1)}$ prefixes. If their column rank with one is $r$, a basis with $r-1$ bits distinguishes them, giving at most $2^{r-1}$ points. This rank belongs to a joint plan. The public cylinder graphs have uniformly bounded dimension in A8.

**Seeds before averaging.** If first halt is at physical offset $H$, one positive mark of mass $w$ gives elapsed events within it of masses $w/(K2^j)$ for $0\le j\le H$. Each outweighs the union of all later events. Pick a new seed in each difference, plus one outside their union since $K\ge4$. Thus at least $H+2$ are needed without assuming nesting. A computable support bound would bound the number of program instructions to simulate on every halting input, deciding halting.

<!-- page -->

## 4 · Even exact finite horizons cannot reject

**Proposition 08.6.** All instances produced in A1–A8 pass every finite horizon. They belong to every balanced outer polytope of 07.3 and have distance zero from finite devices in the maximum cell norm.

Take the open words of [07 A3–A4](../07/RECURRENCE.md) beyond the last date tested. They have the required local products, copies on the interior and cross products in both temporal orders. Set the mark empty throughout. Use the last partition class everywhere, with empty unit and entry. Choose arbitrary consistent local bits, disjoint copies and fillers empty wherever free, and honest next-bit copies. The conditional half tests vanish against the two opposite spare signs. The unconditional input bits of A8 retain their actual residue laws. No equality of conditional masses is needed on an empty mark. Symmetrize and repeat beyond the horizon.

Average the length-$d$ subwindows over a much longer interior. Whole prefix and suffix distributions differ only by boundary terms. A convergent subsequence gives exact balance, retaining every ordered tail comparison. Closing each such word and randomizing its phase preserves local and all-delay cells. Only the step crosses an uncontrolled join, with probability $1/d$. This approximation permits changes to step zeros.

![The reset is legal only after halt. On the right a forced return replaces 1/512 by one.](atlas/04.png)

Thus even a promise of zero distance leaves exact membership undecidable. Empty marks work on open windows. An infinite sequence of open witnesses does not specify one finite permutation.

<!-- page -->

## 5 · How much of the specification must vary?

Fix a universal counter program with input $n$. Write $t=2^{-n}$. The entry needs $t,t^2$ in logical units. Merely prescribing a bit's mean need not give that mean inside a mark. A8 couples two equal frequencies by a bounded difference and checks their product across all delays. Zero variance then pins the frequency on every positive seed. Constancy of conditional means through time imports it into each mark.

![Two ways to lose the pin. Both controls preserve the ordinary means.](atlas/03.png)

At $q=1/4$, permanent independent Bernoulli bits give the desired product but the first frequency has variance $3/16$. Tying the permanent bits restores balance while making their product $1/4$. Thus neither check suffices alone.

**Corollary 08.7.** For some fixed menu the real finite-device region is not semialgebraic. Its trace even on rational inputs cannot agree with any semialgebraic set. Substitution of the degree-four polynomial family into finitely many polynomial tests gives eventually constant answers as $t$ decreases to zero, even with real coefficients. Universal acceptance on $2^{-n}$ is neither finite nor cofinite. This is compatible with convexity by disjoint union.

Alternatively, blank programs need only a fixed probability list with growing names. Fixing both the list and all names and guards leaves finitely many tables. No claim of uniform decidability over growing menus follows from that observation.

<!-- page -->

## 6 · Exact wait order for the universal family

**Theorem 08.8.** On the A8 instance for a halting input $n$, let $H$ be the physical offset of first halt, including the jump and verification dates. Put $L=H+1$ and $b=K4^n$. The achievable orders of the wait permutation are exactly the positive multiples of

$$P_{\min}=\operatorname{lcm}(L,b).$$

Every device needs **at least $\max(H+2,b^2)$ positive seeds**, before stationary averaging. The separate private frequency experiment with $q=1/b$ has sharp minima $b$ for order and $b^2$ for both points and seeds. The full compiled device can cost more.

**Necessity.** In a positive marked row the machine reaches pure halt. Flow then forces a full reset to the same pure entry. Its initial register values are pinned again, so the same deterministic simulation restarts. By induction the elapsed value is $2^{-(j\bmod L)}$. Any physical order restores value one and is divisible by $L$.

In the second input test of A8 the frequency is $1/b$ on **each occupied cycle**. Thus every such cycle has length divisible by $b$. The claim about $L$ only needs the order on the union of occupied cycles.

For each positive seed choose a date $i$ witnessing $E$ there and a date $i+j$ witnessing $H$ there, using the two bits of A8. Both hits exist by positive frequency. The choice may depend on the seed. The corresponding joint event has unconditional mass $1/b^2$, bounding the weight of this seed. Summation and §3 give the lower bounds. These are proof witnesses among already prescribed comparisons. They require no ability to learn the seed or choose the script from it.

**Attainment.** Any proposed multiple is at least four. Use exactly that period in A5 and A7 and repeat the run as necessary. Both residue denominators $K2^n,b$ divide it. All grids and permutations of colors stay fixed under the wait. The phase alone enforces exact order. For the private frequency clauses alone, independent residues advancing by one realize all three minima. This last count excludes color encoding and machine obligations.

[Order arithmetic](proof/Order.lean) · [Finite checks](data/order.json)

<!-- page -->

## 7 · A complete small run with large execution cost

The [exact compiler](device.py) exercises the new initialization and both positive-test transitions. The four labels already have an entry without ordinary predecessor and exits outside the test group, so no extra jumps are necessary.

| Date from mark | Label | Register | Scratch | Elapsed | Edge |
|---|---|---:|---:|---:|---|
| 0 | Entry | 0 | absent | 1 | increment |
| 1 | Test | 1 | 1 | 1/2 | decrement |
| 2 | Drain | 0 | 0 | 1/4 | leave |
| 3 | Halt | 0 | absent | 1/8 | reset |

The [linear rows](data/linear.json) use $K=36$. A [four-date device](data/device.json) stores the phase, one of 2,304 grid positions, one of 1,664 weighted words, a spare sign, one of six palette permutations and one global sign. All choices besides the word are uniform and independent. The words have the rational weights of 07. This gives **368,050,176 points** as a construction bound. The sole clock advances the phase. Rotate the calendar of A7 to put the join at phase zero.

The [guard](data/guard.json) has 27,471 ternary names with 60,363 local, 15 next-date and 3,235 all-delay rows. Binary conversion gives 82,414 names and emits 737,344 rows before coalescing repeated requirements. Only two answers are released per complete script. None of these counts estimates the smallest hard menu.

Python and [Rust](checks/independent.rs) check the control and calendar factors. They share the phase, palette and identical mark pointwise. Every required comparison lies in a factor before the universal sign conversion. Rust checks 292,832 ordered control comparisons and 456 calendar comparisons. Advancing the phase in the undo slot breaks 106,560 and 296 respectively. The count is over comparisons, not distinct scripts.

The four-date run is a concrete witness for one program. The input construction of A8 has separate exact carry and moment tests. No resource estimate for a universal interpreter is inferred from this example.

<!-- page -->

## 8 · Evidence and boundaries

**Proof status.** The appendix gives a mathematical reduction. Its first [published increment](https://github.com/WILLxORxBILLY/obelisk-everything/commit/8eb3536d70d30d2a444b7be4fd7d5dc0f58a963f) includes the first fourteen of eighteen Lean theorem checks.

* [Drain](proof/Drain.lean) checks the score argument with unrestricted admissible inflow.
* [Simulation](proof/Simulation.lean) derives the halt implication from rational group laws and the consequences of pure sources, using the instruction semantics of 06.
* [Frequency](proof/Frequency.lean) checks the residue update and rigidity from moments.
* [Order](proof/Order.lean) adds divisibility at a reset and a support bound from a covering family of joint tests.

The passage from all pair laws to those hypotheses, universal simulation and the general witness construction are written proofs. The [native fixtures](native/Anchor.obl) contribute twenty finite judgments. The historical certifier exits 2 at its unavailable StandardComplexity import. Raw artifacts are preserved. Lean checks the generated declarations after removing just that line. The [ledger](LEDGER.md) distinguishes these tests from the general result.

**What is retained.** In the witness, knowledge of the current point and current legal command suffices. A mathematical shift through a positive multiple of the wait order justifies a comparison. It creates no new legal command. The [observer's total production test](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c5c26865f4dfee2ea725520668237290b7dbd9a2/new/observer-composition/REPORT-09.md) asks whether a given reading factors every original action, including silent failures. Our public vertex specifies permission alone. Two points with the same permission can have different continuations. The proof supplies no extra port, physical time reversal, state selection rule or native implementation of arbitrary finite permutations.

**Next boundary.** Two names with full fair pair cells and a constant tail admit the small construction of 07.4. A8 proves hardness at some fixed finite number. The least such number remains open. A direct test for a proposed small-menu reduction is whether it can impose the coordinate equalities, entry and actual neighbor comparison simultaneously on one point. An aggregate rank plateau alone fails the [pooled test](../07/checks/pooled.py).
