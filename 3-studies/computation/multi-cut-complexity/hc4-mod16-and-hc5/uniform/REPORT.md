# Constructing the counterexample from the program

[Interactive experiment](visual.html) · [Decision instance](splice.cnf) · [Model and trace](splice.json) · [Prefix instance](locked.cnf) · [Kernel log](lean.log)

**Result.** A two-way decision program rejects the satisfiable 33-variable, 136-clause instance in this folder. Its own runs on two unsatisfiable formulas determined which halves to join. A separate construction attacks a list of prefixes computed by a shared Boolean DAG, even when each slot still has direct access to the formula. Both results have explicit resource boundaries. Neither separates P and NP. No executable for a purported general SAT algorithm was supplied. I instantiated the two models below, including successful controls.

![Two forms of prefix search](overview.svg)

## 1. A decision error from two runs

Use formulas D(x,y) with d-bit x and y, d ≥ 3. The first 4d clauses pin x. The final 4d pin y. Between them a fixed circuit requires the OR of the d pairwise XORs to be 1. Each pin to a literal l uses the four clauses (l ∨ ±a ∨ ±b), one for each choice of signs. Two XOR equations on x determine the guards a,b uniquely. A two-input gate uses a clause for each input pair forbidding its wrong output. The final pin is on the OR wire. There are 4d+1 variables and 16d+8 clauses of three distinct literals. Thus the model count is exactly [x ≠ y]. The clause order places 8d+8 fixed clauses between the blocks.

Allow arbitrary deterministic local computation. At each node of a binary conversation tree either the x side or the y side computes a Boolean query on its own input. The entire prior history can determine the query, including who asks it. The record T(x) is the trace and verdict on D(x,x). A repeated record on x ≠ y gives the following attack.

1. If the diagonal verdict is YES, return D(x,x). It is unsatisfiable.
2. Otherwise return D(x,y). At every x query the answer agrees with the first run, and at every y query it agrees with the second. Induction keeps the entire transcript unchanged. The verdict is NO even though the formula has exactly one model.

This is the rectangle property proved directly by Splice.cross in [Probe.lean](Probe.lean). Splice.wrong and Splice.pigeon turn it into an error theorem. The guard is a strict bound on the number of realized diagonal transcripts. An upper bound R < 2^d yields an algorithm using at most R+1 diagonal runs, stopping earlier on an accepting diagonal. The search need not be polynomial when R is exponential. For a clocked deterministic implementation the finite tree can be obtained by unrolling its communication, with a fixed public schedule given the transcript and explicit termination messages if needed.

The fixed block allows a direct uniform machine consequence. Take a deterministic **one-tape, one-head** machine, initially storing the formula sequentially, with no other mutable memory except its finite control. At any tape edge in that block each side can simulate until a crossing or halt. Transmit the new state at a crossing, or one of two halt symbols. Head position on entry is known. Finite input length and a halting clock allow a finite protocol on the promised inputs. With Q states the alphabet has Q+2 symbols. The diagonal words must be distinct for a correct machine and are prefix-free because of the explicit halt. Under uniform x their entropy is d bits. The mean number of crossings at that edge is at least

    d / log₂(Q+2) − 1.

Indeed the sum of (Q+2) raised to minus each word length is at most one by disjointness of the corresponding cylinders. Applying the arithmetic-geometric mean bound proves the inequality. Sum across G fixed tape edges on the **same distribution**. A step crosses at most one edge, giving an average time lower bound G(d/log₂(Q+2) − 1) on the diagonal. For a smaller strict worst-case clock, simulate diagonal runs, store the words indexed by edge, and splice at the first duplicate. If there is no error on the diagonal, a duplicate is forced. This is a crossing-sequence argument. The sum uses physical movement, a premise that fails for general shared wires and random access. This bound is quadratic in d when G is proportional to d. It says nothing against larger polynomial clocks.

### Exact run

[splice.py](splice.py) uses five adaptive rounds. X transmits a masked bit of a nonlinear transformation of x, Y returns the mismatch bit for the same test on y. Any mismatch accepts. The next mask is a function of the prior answers. The algorithm chooses its adversary by inserting diagonal transcripts in a dictionary, starting at x=0. It does not query SAT to find a collision.

| Left | Right | X messages | Y messages | Verdict | Native model count |
|---:|---:|:---:|:---:|:---:|---:|
|3|3|01101|00000|NO|0|
|2|2|01101|00000|NO|0|
|3|2|01101|00000|NO|1|
|2|3|01101|00000|NO|1|

The last two formulas are literal splices of the first two. The code checks the stored model clause by clause. Across 65,536 pairs the program falsely rejects **2,920** satisfiable instances. For this comparator the error count is exactly Σ c(c−1) over diagonal classes of sizes c. For any protocol rejecting all diagonals it is at least this quantity, since every off-diagonal pair in a class is forced. With R classes the bound is at least 2^(2d)/R − 2^d by Cauchy-Schwarz. Sending x in full is the escaping control.

## 2. A prefix error even when the solver can read both blocks

Let n=2d+k−1 and z=(x,y) with d bits of x and d+k−1 of y. Define the k-bit prefix

    Hⱼ(z) = ⊕ᵢ xᵢ yᵢ₊ⱼ       (0 ≤ i < d, 0 ≤ j < k).

[attack.py](attack.py) builds a 3-CNF F(z) with the k output variables first, followed by the pinned inputs, guards, products and partial parities. Only the signs of pins vary. The construction above forces a unique model, hence exactly one live prefix H. Codes use the first prefix bit as the low bit. The promise allows the solver to read every bit of z from clause signs. F(z) is always satisfiable. The error is fatal for irrevocable list pruning followed by search only inside the retained prefixes. A decision algorithm can answer YES immediately on this promise.

### Exact cost for moving lists

**Theorem.** Fix 0 ≤ b < k and b ≤ d. Suppose the program asks adaptive affine questions of z. At a terminal transcript it can output 2^b arbitrary, independently moving affine functions of the entire z, each with k bits. To retain the live prefix everywhere it needs worst-case query rank exactly **d−b**. In fact every nonempty terminal cell of a correct program has rank at least d−b. Repeated or dependent questions are free in this accounting.

For a nonzero k-bit character c, the coefficient vector of y in c·H is the ordinary polynomial product c(T)x(T) over the binary field, with no truncation. It is injective in x by the leading coefficient rule. Adding an affine bit changes the required coefficient vector by a constant. In the full signed sum over z, summing over y kills all but at most one x, so the magnitude is at most 2^(n−d). The same unnormalized bound holds on every affine cell S. Expand its indicator as the average of signed characters from its normal space and use the triangle inequality. On a rank-q cell every nonconstant character of H+A, for any affine A, therefore has bias at most 2^(q−d).

Fourier inversion gives a per-slot match probability at most

    2^(−k) + (1 − 2^(−k)) 2^(q−d).

For q ≤ d−b−1, multiplying by 2^b gives at most 2^(b−k) + (1−2^(−k))/2 < 1. This union bound already forces an omitted prefix. Conversely read d−b bits of x. For each setting of the remaining b bits, H is linear in y. These slots cover every input. This proves both directions without any decoder complexity assumption beyond the stated affine form per slot.

For slots sharing one translation A and differing by fixed offsets, every label of H+A has probability between 2^(−k)(1 ± (2^k−1)2^(q−d)). Thus q ≤ d−k gives full support and conditional min-entropy at least k−log₂(1+(2^k−1)2^(q−d)) on this cell. Full support alone suffices against any proper fixed list of offsets. It need not suffice against independently moving slots.

### Constructing z from actual wires

Take an arbitrary seed, follow its path and record the affine equations. For a straight-line XOR, AND, 1 DAG with arbitrary fan-out, process ANDs in order. On the current cell both operands are affine by induction. Fix one to its seed value by one linear equation. The gate becomes zero or the other operand. Previous equations and reused wires remain valid. This costs at most one rank per gate. The [circuit implementation](circuit.py) prefers a redundant constraint when available. This applies also to the joint path and gate count when control is explicitly accounted for. A low-rank path is enough regardless of cost elsewhere.

The signed sums are computable. On a basis of the cell find two directions u,v with polar pairing one, orthogonalize the others against this pair and multiply the remaining sum by 2 times the sign (−1)^(Q(u)Q(v)), where Q is the shifted quadratic with its constant removed. A radical direction gives 0 or 2 according to its linear bit. Restore the constant sign. Inverting these sums gives exact counts. Define deficit as cell size minus the sum of slot match counts. It is additive under each binary split, even when slots coincide. Choose a child with strictly positive deficit, one input bit at a time. At a singleton the supplied circuit misses. This constructs the formula in polynomial time for k=O(log n) using explicit circuit descriptions and polynomial-time path queries. No truth table is required.

**Leaving gates unexamined.** For straight-line circuits with b < d a stronger lower bound is **d+k−2b−1 ANDs**. Leave r=k−b−1 final ANDs completely arbitrary. Freeze all earlier products as above. With at most d+k−2b−2 gates the cell has q ≤ d−b−1 when d>b. A slot now lies in an affine translate of a fixed space of dimension at most r, spanned by the output directions of the free wires. Project onto the quotient of dimension ℓ ≥ k−r=b+1. Every nonzero character pulls back to a nonzero character. The same match bound with ℓ in place of k gives a strict union deficit. When there are fewer than r gates, leave all of them free. This argument assumes **b < d** for the stronger bound. The script [extend.py](extend.py) checks the enlarged cosets for five six-gate DAGs at d=6,k=4,b=1. Their guaranteed misses on the chosen cells range from 992 to 1,232. Even omniscient replacement of the two final wire values cannot repair the selected input while the output directions stay fixed.

For a list containing all low-bit choices and a single predicted high bit, the exact AND cost is d. At q<d the nonconstant high-bit character has bias strictly below one, so no affine prediction works on the cell. Computing that inner product directly costs d products. The exact query theorem and this gate theorem concern different readouts.

### Measured instances

* [locked.cnf](locked.cnf) has 37 variables and 148 clauses. The seeded strategy asks three dense adaptive parities, computes two further affine readout bits and retains the readout code and its low-bit flip. Locking all five answers to zero leaves 256 formulas. Codes 0,1,2,3 occur 60,68,68,60 times. This last fact is an exact count, beyond the full-support guarantee for q=5. The compiler obtains z=5152 for code 2. Codes 0,1 survive, so the only model is lost. The native solver checks the four representatives and all sixteen prefix pins, giving the identity viability matrix.
* [attack.cnf](attack.cnf) fixes just the adaptive history. At z=1024 the readout moves, retaining 2,3 when 0 is required. Across all 8,192 sign settings the solver misses 4,128. Shannon entropy of H plus the affine readout conditioned on the query history is 1.998248 bits, computed by enumerating the eight transcript histograms. On the locked formula the balanced pair of candidates 0 and 2 has one bit of conditional viability entropy given the low bit. The uniform distribution on all four candidates gives half a bit.
* [batch.json](batch.json) records 40 more adaptive strategies. [scale.json](scale.json) includes 52 raw signs, 19 queries and 31 of 32 slots. Even the rarest translated code has 268,394,496 completions in that cell. [circuits.json](circuits.json) checks 32 independently moving two-slot DAGs with four products against all points in the chosen cells. Each has at least 264 actual misses. [sharp.json](sharp.json) shows the partial high-bit predictor losing 2,048 of 8,192 inputs at five products and zero at six. Five adaptive queries suffice for the more flexible two-slot problem.

## 3. Remove affine preprocessing under an explicit timing constraint

Suppose an arbitrary summary M(x) is formed before y can be seen. The decoder gets M and all of y and may do unlimited computation. For B=2^b slots with b<d and 2^k > binom(B+1,2), **exactly d−b summary bits are necessary and sufficient** in the worst case.

If the budget is smaller, find B+1 different x values with the same message by pigeonhole. For each pair the event H(x,y)=H(x′,y) has probability 2^(−k) under uniform y. The k shifts of the nonzero difference x+x′ are independent by polynomial multiplication. Thus the union of these bad sets misses a y. Construct it by eliminating one y bit at a time using the sum of the pairwise collision counts from binary linear systems. On this y there are B+1 distinct required prefixes. Run the actual decoder and select one missing code. The search for the overloaded message may take exponentially many x evaluations, while constructing y after that search is polynomial in d,k,B. The earlier d−b-bit message giving all but b bits of x attains the bound. Under uniform x on the selected B+1 points at this fixed y the conditional entropy of the required prefix is exactly log₂(B+1).

For the nonlinear hash in [extend.py](extend.py), six bits summarize ten x bits. Nine x values send message 1. The compiler chooses y=1056, producing codes 32,28,50,63,25,45,47,20,17. Its sample decoder has eight slots and misses 32. Even a replacement decoder choosing its best eight codes loses one. A decoder allowed to re-read x is outside this model.

## 4. Rival records and scope

**Propagation trap.** A prefix p selects a seven-edge cycle of equations sᵢ + sᵢ₊₁ = tᵢ over F₂. Each guarded equation uses two 3-clauses. An odd total twist is inconsistent by summing around the cycle. Even twist gives exactly two models, one for either first bit. Choose the odd side at the representative a record-only tie rule would keep. Both residuals have fourteen binary clauses, no unit, and each literal occurs twice. In the anonymous incidence graph with separate literal nodes, complement links and clause nodes, uniform initial colors within each node kind stay uniform at every synchronous neighbor-color refinement. Each literal has two clause neighbors and its complement, each clause has two literal neighbors. This claim excludes initial polarity labels and variable IDs. The native counts [0,2,2,0] check both orientations. Retaining the total twist bit repairs this collision. A general binary-clause solver can handle it.

**Shape overflow.** For prefix variable pᵢ use clauses pᵢ ∨ aᵢ ∨ bᵢⱼ with i+2 private leaves indexed by j, starting at i=0. An assigned zero leaves a binary star, a one deletes the block. The multiset of sizes of binary connected components determines every assigned zero, even under variable renaming. At depth t in this order a search retaining one representative per exact shape reaches 2^t records. All prefixes extend by setting every center to one. The exact run reaches 4,096 records at depth twelve with just one viability class. This defeats an explicit width budget on that search rule only.

**Why uniformity alone cannot force this particular collision.** Any deterministic one-tape program can be wrapped in a copying pass. On a separate track carry each input symbol, in order, rightward in a marked control state to a reserved region beyond the right end. Use distinguishable control states for the returns. Preserve the original input and restore the initial head position before running the program. This takes O(N²) steps on N symbols. At each internal separation, the marked rightward crossings include a lossless copy of the left prefix, in order. For any D split separating x from y this already makes every diagonal transcript distinct, even for a program that later answers incorrectly on every diagonal. Thus low transcript entropy cannot be deduced from polynomial runtime. This is a simultaneous counterexample over all the contiguous separations, using one wrapper for all cuts. The wrapper also shows why arbitrary future observations matter. If the record is allowed to consult intact input later, merging a current summary is reversible.

The orthogonality used here is cancellation of explicit binary characters on a solver-dependent affine cell. No premise of orthogonality between complexity classes is assumed. The immediate source of error is either unalterable transcript agreement **across a splice**, or an actual omission of all viable choices **before an irrevocable discard**. A large cover, a mixed class with a second surviving witness, or an image with many elements does not imply a wrong answer. The signature-count rival in the Obelisk record motivates the all-live control. The SAT families here have simple polynomial algorithms.

### Reproduction and proof boundary

Run `sh replay.sh > replay.log 2>&1`, then `python3.12 -B verify.py > verification.log`, then `shasum -a 256 -c receipts.sha256` in this directory with TMPDIR and HOME set to this directory and PYTHONDONTWRITEBYTECODE=1. The scripts use the installed core and local packages read-only. [canon.log](canon.log) contains the initial register checks. [controls.json](controls.json) records the 173 native replays and examples, including the expected digest checks. [native/](native/) contains all requests and replies, with core expected hashes embedded. Both engines checked recovery. The Boolean engine checked four code outputs. The SAT counts used the entire formulas. The force graph and phase fold each used a **reduced one-bit constraint** after substituting the known values. Both give forced for the impossible prefix and unforced for the live one. Their phase counts 768 and 4224 are internal graph counts, distinct from model counts. The earlier four-clause graph attempt exceeded the engine limit. No full-formula graph verdict is claimed.

[Probe.lean](Probe.lean) imports Obelisk and PanelEntropy. Lean 4.36.0 checked the general finite splicing proof, the character-sum implication assuming orthogonality and bias hypotheses, the lost-representative lemma, recovery obstruction, concrete pair entropy and the continuation specialization. [lean.log](lean.log) lists the axioms. The formula compilation, Walsh estimates, resource bounds, crossing argument, count algorithms and minimum repairs above are written proofs with finite replays where listed. No machine-to-tree compiler or SAT encoder is formalized. [verification.log](verification.log) covers independent DIMACS model checks and the repaired comparator. [visual.html](visual.html) is self-contained, with script tests in [view-test.js](view-test.js). The replay checks all eight preceding manifests before and after.

## What the record forced

On the decision benchmark, the identical reject transcript forces the crossed rejection for all two-sided programs in the stated model. The actual program's 28 diagonal classes force at least 2,920 wrong answers. It attains this error count exactly. On the list benchmark the affine rank deficit forces a positive count of formulas whose live prefix the program omits. The constructed inputs are replayable without assuming a generic failure of SAT search.

## What it did NOT force

No argument here bounds every polynomial program by fewer than 2^d diagonal transcripts, or makes it commit to the selected prefix order. The formula layout, split, accessible history, tie rule and irreversible pruning are supplied choices. A program can transmit the full block, read signs again or compute the needed inner product. A copying pass alone eliminates the proposed low-entropy obstruction at polynomial cost.

## Exact minimum repair

With the original five tests fixed, diagonal inputs 2 and 3 collide. The largest class contains 23 inputs. Any additional fixed-length binary exchange that restores exact decisions on that class needs at least five bits by the same diagonal argument. Five bits suffice. Number each x in increasing order within its class and transmit the index from X to Y if all original checks agreed. Y compares that number with its own. [verify.py](verify.py) checks all 65,536 comparisons. This is a cost of refining the existing test. Starting over, eight one-way bits suffice and fewer than eight binary transcript bits in the worst case cannot distinguish the 256 diagonals.

On the locked F example the low-bit record joins 0 with 2. One more high bit separates viability on the four candidates. For exact prefix recovery across the four locked representatives, two bits are necessary and sufficient. To cover those four codes with two fixed slots per refined record, one extra bit selecting the appropriate half suffices and zero fails. These are information costs. Generating the high-bit prediction in the direct shared-wire model costs exactly d ANDs.

## Next foundational reduction

A usable progress measure must discount reversible copies while still charging the joint computation that chooses a surviving branch. The free final wire directions in §2 supply one concrete test. After fixing earlier products, grant the last wires arbitrary values and see whether the output directions can even cover the required prefix. The six-gate examples fail this stronger test. Once the allowed directions span the entire output, this relaxation is vacuous. A general extension would have to restrict which combinations of the final wires can occur together under the same computation. I have no superpolynomial lower bound on that joint computation.
