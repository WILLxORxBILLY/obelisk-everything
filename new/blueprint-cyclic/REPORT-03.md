# 03 · Can the controller keep undoing its moves?

**Obelisk · December 21 Blueprint · Cyclic compilation**

[Interactive atlas](visual/index.html) · [Run the compiler](REPLAY.md) · [Verification](evidence/verification.log) · [Exact data](evidence/)

**Yes for finite feasibility and optimal receipt radix. The simultaneous least integer capacities cross a different computational boundary.** A positive integer lift exists exactly when a rational LP accepts. Its witness or impossibility certificate has polynomial bit length. Testing whether one coordinate of the least vector is at most a given binary bound is NP-complete, even with three or fewer predecessors per fibre and a known optimal radix of two. These results concern an explicitly given control graph.

| Question | Result | Proof |
|---|---|---|
| Does any finite implementation exist? | Polynomial bit complexity by rational linear programming | [03A](CERTIFICATES.md) |
| What is the least feasible receipt alphabet? | Binary search with neighboring positive and negative certificates | [03A](CERTIFICATES.md) |
| What is the least real vector? | A minimum-sum LP point is simultaneously least | [03A](CERTIFICATES.md) |
| Does the least integer vector satisfy $c_X\le K$? | NP-complete, including feasible cyclic instances | [03B](INTEGER.md) |
| What happens without a finite lift? | Critical polynomial growth or exponential growth, distinguished by component LPs | [03C](GROWTH.md) |
| How fast must the live index grow? | $t\log_2\lambda+d\log_2(t+1)+O(1)$ bits | [03C](GROWTH.md) |
| How do paired controllers compose? | Product spectral radius and an exact equality test. Integer minima can fail to factor | [03D](PRODUCT.md) |

## 1. A compiler principle

Begin with the [live controller of report 02](../blueprint-realization/REPORT-02.md). An equal code must preserve the required display, exact legal inputs, mandatory private controls, outputs and next code. When a weight is a required output it must agree too. All starts considered here are initializable. A letter includes its actual supplied occurrence slot. A controller can use earlier history only through its stored live code. A reverse step receives the same letter, the current code and its own saved digit of radix $R\ge1$. It must restore the preceding code and reject unassigned combinations. Earlier digits cannot be inspected to choose the next command. The public experiment supplies the letter. Nothing here chooses a history, a move or a law.

Write $S_{a,t}=\{s:f_a(s)=t\}$ for the sources of one target under one supplied letter. Count the copies of each live block. The exact capacity constraints from [02A](../blueprint-realization/LIFT.md) are

$$
      c_s\ge1,\qquad \sum_{s\in S_{a,t}}c_s\le R c_t.
$$

Distinct old codes in that fibre must occupy distinct pairs (next copy, digit). Conversely, concatenate the source intervals separately in each fibre. Let $k$ be the starting offset plus the old copy index. Send it to copy $\lfloor k/R\rfloor$ with digit $k\bmod R$. Undo computes $Rj+d$, rejects padding and finds the unique containing interval. Thus a feasible capacity vector is a **program construction**. The reference [interval implementation](src/lib.rs) needs only the original dependency rows, capacities, offsets and right endpoints. Its lookup is independent of the number of represented copies except for index bit length. The mandatory actuator commands remain those of the live controller.

The compiler first checks the letter table for ambiguous or split fibres. It obtains a finite vector or a separating combination of rows. It checks this evidence with integer arithmetic. A feasible fractional minimum immediately gives an executable integer upper bound after clearing a common denominator. Take the coordinate ceilings as a lower bound. If feasible, they are already the exact minimum. Otherwise the [Rust compiler](src/main.rs) offers the [report 02 scan](../blueprint-realization/LIFT.md) from this improved bound, with a caller-controlled budget. An exhausted search still returns the certified finite vector and reports the minimum as pending.

The [LP backend](CERTIFICATES.md) uses exact fraction-free simplex pivots and Bland's rule. The polynomial bit complexity assertion uses the established rational LP theorem. This particular pivot rule has no polynomial guarantee. Likewise, the spectral formula below characterizes exact exponents without claiming that exhaustive policy enumeration is efficient.

## 2. Where the same arrows give opposite answers

![Separate and shared input fibres](visual/critical.svg)

Take visible labels $x,y,z$. Letter 0 takes $x,y$ to $x$, and letter 1 takes $x,y$ to $y$. It is disabled on $z$. Give $z$ a move to $x$. At radix two, if that move uses a distinct letter 2, one copy per label suffices. If it uses letter 0 the inequalities become

$$ x+y+z\le 2x,\qquad x+y\le 2y. $$

Their sum forces $z\le0$. Initialization requires $z\ge1$. The complete dual certificate is the pair of multipliers $(1,1)$. At radix three the all-ones vector works, certifying optimality. The union graph is identical in the two controls. Undo knows which letter occurred. The competition for predecessor space is different.

[Pack.obl](native/Pack.obl) and [Unpack.obl](native/Unpack.obl) execute the stage-wise arithmetic with the actual legal flags and control bits. [Separate.obl](native/Separate.obl) checks the changed letter. [Rust](examples/controls.rs) reads the evaluated columns and checks both directions against the interval computation. Of 60 proposed inverses, 21 are in the legal image, 3 have padding digits and 36 use wrong endpoints. The independent native checker also reverses 35 legal words.

![Packing, receipt and reversal](visual/packing.svg)

## 3. An exact critical boundary

For each target form the maximum of the incoming sums divided by $R$ and the old width. Call this map $F$. The old-width term records previous obligations. It adds no legal operation. Begin at one and iterate $c(t+1)=\lceil F(c(t))\rceil$. This is the capacity closure through $t$ steps. It gives exact widths for public phases with fresh admissible starts at every phase, and a cumulative lower bound for a stationary device. Starting all histories only once at phase zero under an external clock can require less. In particular the example's $z$ has no incoming edge.

In dependency orientation each target points to its possible sources. For each block choose one row of the maximum independently. Let $\lambda$ be the largest matrix spectral radius among these choices. Among maximizing choices let $d+1$ be the greatest number of radius-$\lambda$ strongly connected components encountered on a single dependency path. These choices are mathematical witnesses only. Then

$$
 \max_s c_s(t)=\Theta((t+1)^d\lambda^t).
$$

[Proof 03C](GROWTH.md) uses a discounted positive resolvent, the poles along connected components, and an integral polynomial supersolution at the critical radius. The last step matters because an additive rounding error at every tick could otherwise appear to add a false power of time.

For an efficient three-way decision solve the global LP and the LP restricted internally to each strongly connected component of the union graph. A global feasible point gives bounded memory. A failing internal component forces exponential growth. If every internal test passes and the global one fails, growth is unbounded but polynomial. [Independent sparse checks](check.py) reconstruct the components and verify the component witnesses, including examples with degrees one through five.

| Controller | Radix | Total codes through $t$ in this convention | Regime |
|---|---:|---:|---|
| Separate letter | 2 | 3 | bounded |
| Shared letter | 2 | $t+3$ | critical |
| Shared letter | 1 | $3\cdot 2^t$ | exponential |

![Three regimes](visual/growth.svg)

## 4. Why the integer answer is harder

Whole copies can enforce modular restrictions around a cycle. At radix two a row with predecessors $W,U$ into $W$ means $W\ge U$. Adding $V$ gives $W\ge U+V$. A single predecessor means $W\ge\lceil U/2\rceil$. Distinct auxiliary lower copies handle repeated operands. These are ordinary partial legal inputs with bounded fibres.

Combining those rows can exclude any one residue of a proposed capacity within a controlled interval. In the example below take $a\ge\lceil250X/256\rceil$, $b\ge\lceil a/5\rceil$ and $X\ge5b+3$. At $X=257$ the least $a,b$ are 251 and 51, requiring at least 258 copies. Continuous slack cannot pay this whole-copy cost.

![Integer arithmetic obstruction](visual/integer.svg)

[Proof 03B](INTEGER.md) uses distinct odd primes for Boolean coordinates, one excluded residue for each falsifying local clause pattern and a common interval covering every assignment. It proves the designated threshold decision NP-complete. Every constructed instance already has a finite lift at radix two. Thus this is a complexity obstruction even given a feasibility promise. There is no unconditional claim separating P and NP. The proof uses a growing letter alphabet. [Lean](lean/Residues.lean) checks the exclusion calculation and auxiliary equivalence. The global reduction is a mathematical proof.

## 5. Correlations under reuse and the shared experiments

[Proof 03D](PRODUCT.md) gives an exact composition law when the full product of legal letters is available and the inverse knows both inputs. With unscaled incoming radii $\gamma_1,\gamma_2$ (no identity floor), the joint radius is their product. At equality with a positive receipt radix, feasibility is equivalent to the existence of strictly positive supervectors for **each** factor at its own radius. A positive product witness suffices. Projecting an arbitrary joint witness on a left Perron vector of the other factor proves necessity. An arbitrary restricted synchronization of letters has to be checked on its own graph.

Two local controllers each resetting a bit need two local receipt values apiece. Their combined reset can share one binary receipt. Its least joint capacity table is $((3,1),(1,1))$, which has nonzero determinant. It cannot be stored as the product of two one-bit capacity vectors. This distinguishes a factored feasibility witness from the least integer allocation.

An ensemble of hidden configurations is another object. [Couple.obl](native/Couple.obl) performs a genuine two-port turn and its reverse. Acting by the same retained bit can create joint dependence while separate readings remain unchanged. The [conditional receiver](src/hub.rs) stores a shared actor and locally independent target tables conditioned on it. [Differential replay](examples/hub.rs) checks the native wires against a dense population for one through seven targets. Two targets with initial local masses $(3,1)$, both toggled by one fair actor, give the second target masses $(6,10)$ after keeping the first equal to one.

![Conditional reuse and missing joint information](visual/correlation.svg)

For 256 targets with supplied masses $(3,0)$ and count one on each local possibility, the same experiment gives the following last-target ledger. The kept histories on both sides are reachable.

| Last target | Count | Mass | Count parity | Support |
|---|---:|---:|---|---|
| 0 | $2^{255}$ | 0 | even | yes |
| 1 | $2^{255}$ | $3^{256}$ | even | yes |

Mass conditioning gives probability one for the second outcome. Force is **both**. The receiver keeps $2+4b$ local count/mass pairs for $b$ targets. It never splits a zero-weight occurrence out of existence. This efficient representation depends on retaining a sufficient separator across operations. Closing a general correlated network requires a separate width or representation argument.

### Cross-session checks

The [19 machine-readable cases](evidence/controllers.jsonl) include the following interfaces. The tested incidence rows come from [actual evaluated programs](examples/controls.rs) and the report-02 receipts. The growth column concerns the tested radix. The least integer capacities in the file are evaluated at each case's minimum feasible radix.

| Fixture | Tested input | Result |
|---|---|---|
| Four-state phase | supplied legal move | Four raw labels at radix one. Three forward blocks need capacities $(1,1,2)$ at radix one. |
| Four-by-two hidden cycle | private stop retained, rotor only | Eight labels, one copy each, radix one. The pulse comparison below additionally includes service. |
| Eight-state pulse | miss-only and pulse setting supplied | Permutations, radix one. |
| Eight-state pulse | actual match/visitor slot and pulse setting supplied | Radix one has exponential growth. Radix two accepts all ones. No assumption about the slot's probability is needed. |
| Signed return | output and the two explicitly requested auxiliary XOR flips | All 64 original rows yield nine distinct translation profiles. Each flip permutes these, so radix one suffices. |
| Paired critical and balanced controls | full paired letters, one pooled digit | At four values the product is critical. Five values suffice. Two balanced factors already work at four. |

The [integration theorem at dbb59105](https://github.com/WILLxORxBILLY/obelisk-everything/blob/dbb591059736ef0b4bbbfcfa6093f62923e438c3/new/integration/report-02/01-representation.md) gives a closed reversible test on the predictive polytope. For finite, total deterministic labels at radix one our condition agrees. Summing the capacities over targets for one letter gives equality everywhere, making the induced map surjective and therefore a permutation. Integration's [terminal pulse theorem](https://github.com/WILLxORxBILLY/obelisk-everything/blob/dbb591059736ef0b4bbbfcfa6093f62923e438c3/new/integration/report-02/02-pulse.md) instead withholds the visitor and intermediate readings and requires an exact terminal law. Its classical closed dimension grows between $T+1$ and $8(T+1)$ for fixed retention below one. A supplied slot and a retained digit change that contract. The [later partial-menu comparison](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8a64dfdcaea3154d0f2048e3cbd9075a84ee11cd/new/integration/report-03/01-partial.md) permits compatible profiles when unavailable questions impose no obligation. Here the declared legal domains and required controls must be reproduced. No completion of a partial transition makes an unavailable letter legal.

The [independent result at aca20c47](https://github.com/WILLxORxBILLY/obelisk-everything/blob/aca20c4785271d04a463319d147df7dd2f5d7c24/new/fork-beal/after/witness/blueprint/README.md) identifies the labelled full-word weighted mass with a permanent while the occurrence count is $n!$. It addresses population evaluation. Our certificate LP concerns explicit live fibres only. No inference about tractability of that weighted sum, count parity, Support or Force follows from finite lift feasibility. [Source receipts](evidence/peers.tsv) identify the seven peer inputs used here.

## 6. What to charge

| Resource | Cost in the implemented contract |
|---|---|
| Controller construction | Build the explicit live graph first. LP feasibility and radix have polynomial bit algorithms. The reference exact simplex uses a dense tableau. Each proof can be checked by sparse integer arithmetic. The SCC reference implementation uses cubic Boolean reachability work and quadratic space. |
| Exact integer refinement | In the integral or feasible-ceiling case there are zero extra sweeps. Otherwise each round performs a sum and ceiling division per incoming fibre. On exhaustion the minimum remains undecided. |
| Live index | One of $\sum_s c_s$ pairs of block and copy. A fixed-width global index needs $\lceil\log_2\sum_s c_s\rceil$ bits. The interval implementation carries the two fields separately. |
| Program and arithmetic | One source offset and one exclusive end per listed edge plus capacities and map keys. With $B$-bit indices and fixed word radix, dispatch takes map lookup and $O(B)$ bit arithmetic. Undo also searches the incoming ends with $O(B\log(n+1))$ worst-case comparison work. |
| Saved receipts | Up to $T\lceil\log_2 R\rceil$ packed bits for a length-$T$ reverse path. Finite live capacity does not bound the entire tape. |
| Retained input history | The inverse receives the original input including the actual slot. If it must be stored, charge up to $T\lceil\log_2 A\rceil$ fixed-width bits for $A$ possible inputs, separately from receipts. A public phase or program counter has its own cost. |
| Population | Conditional target tables take linear storage in the number of targets for the demonstrated shared binary actor. A mask or toggle touches one table. An uncached marginal scans all tables. Charge count and mass additions by bit length and products by the actual multiplication cost. |

The [slow family](GROWTH.md) has $k+2$ labels and least maximum capacity $2^k+1$. The old scan needs at least $2^k$ strict rounds but the LP minimum is already integral. At $k=20$ we observed **3,303,736** strict rounds, 423 stored capacity bits and 1,048,577 copies at the largest label. The indexed implementation executes one move without constructing that many rows.

![Strict rounds](visual/rounds.svg)
![Capacity bits](visual/bits.svg)
![Construction time](visual/solve.svg)
![Operational times](visual/dispatch.svg)

[Measurements](evidence/scaling.csv) are medians of seven release trials. The LP includes certificate verification. The exact column independently times that solve plus integer verification. Dispatch and undo use per-call averages over batches of 1,000. These are recorded wall times, excluding compilation and assuming the graph already exists. They vary across runs.

## 7. Verification scope

[Replay guide](REPLAY.md) · [Exact run log](evidence/verification.log) · [Native controls](native/README.md) · [Rust differential tests](tests/controller.rs)

The integrated replay runs the Rust tests, checks the four new native programs and the shared fixtures, compiles [Dual](lean/Dual.lean) and [Residues](lean/Residues.lean) with strict Lean 4.36, checks the generated certificates and regenerates the atlas. The 40 new judgments include ten expected refutations. The archived evaluator uses the inherited replacement core. The raw proofs still fail on the unavailable unused `StandardComplexity` import. The [raw files, diagnostics and checked copies](evidence/cert/) document the one-line removal. These certificates prove evaluated judgments. The general growth, composition and NP-completeness arguments are mathematical proofs with finite controls. The Rust backend and the full mathematical report have no end-to-end formal correctness proof.

The [instrument](visual/index.html) is self-contained. Offline Chromium tested every three-state three-letter partial controller at radices one through three (786,432 combinations), checking each displayed feasible vector or separating ray. It also checks 84 native rows, six display widths, 257 horizons, the rounding example and the frozen benchmark series. The Rust differential suite independently checks the two-letter case against report 02.

The base is [c4efcd5c](https://github.com/WILLxORxBILLY/obelisk-everything/tree/c4efcd5ce3e97d15ea0769f9d176a7630a1e3cf9/new/blueprint-realization). All changes are isolated under `new/blueprint-cyclic/`. No original compiler or foundational file is changed.
