# 02 · How much of a receiver can act again?

**December 21 Blueprint · Retention and realization · Algorithmic and native construction**

[Offline instrument](visual/index.html) · [Sharp branching theorem](LIFT.md) · [Schedule theorem](SCHEDULE.md) · [Replay](REPLAY.md) · [Data](evidence/) · [Proofs](lean/) · [Native cases](native/README.md)

A checkpoint can predict the right number and still have no way to issue the right command. Even a command-correct checkpoint can forget the predecessor. The compiler separates three obligations. The **observer** transports all retained occurrences, the **controller** executes the prescribed command on one supplied live state, and the **inverse** restores its preceding code. None selects a hidden history from a distribution.

The main construction concerns a controller with several legal inputs. For a fixed input, all predecessor codes of a destination have to fit into its available pairs of next code and saved receipt. These capacity inequalities are also sufficient. The compiler finds the simultaneous least capacities, then packs the sources into intervals. It can execute and reverse an exponentially large minimal history machine with arithmetic on an index.

![A minimal phase failure and its reversible repair](visual/phase.svg)

## 1. What is allowed to survive?

Fix the legal interfaces before minimizing. A complete configuration includes clock phase, pending constraints, retained stops, actual controls and any history on which a future rule depends. A caller supplies the action. An action may be disabled. An enabled row lists finitely many labelled occurrences. Each has a slot, emitted symbol, prescribed command, next configuration and nonnegative integer weight. Rational experiments below use a known common denominator per action. Occurrences with weight zero still exist. A slot that does not exist cannot be used. The observer sums over hidden slots. The live receiver is handed the actual slot, or must work uniformly over indistinguishable slots. Neither system supplies a probability law by itself.

A query can inspect a declared terminal label. A filter keeps specified labels or emitted outcomes. A later query works on the retained record. A fresh draw is another supplied occurrence. Reusing a stop reads or acts on the stored stop. For example, the [two-port native turn](native/Reuse.obl) restores the displayed site with two turns. On starting weights 2 and 1, keeping the first write equal to one and reusing the same stop gives mass ratio 1. An independent fresh stop would give 1/3. The Rust [reuse test](tests/receiver.rs) actually executes the three steps.

**Pipeline**

    concrete histories with retained controls and enabled menus
        ├─ sum into checkpoint bins  →  split by legality  →  keep or advance
        │                                ↓                       ↓
        │                         disabled ledger        conditioned record ↺
        └─ given an actual state and letter  →  command  →  next code + receipt
                                                     ↑                  │
                                                     └── inverse lookup ┘

For a general proposed encoding $E$ of reachable records, an exact deterministic update exists precisely when equal codes have the same requested answers and legal domains, and for every common legal call and every retained outcome they give equal emitted readings and equal successor codes. Include any required branch evidence, impossibility indicators and private outputs. Necessity follows by running a single call. For sufficiency define each operation on the common fibre using any representative. Induct on the number of calls, including adaptive calls. If the input family is restricted, quantify on its reachable closure. This is the general criterion even for nonlinear summaries. It alone does not give a cheap implementation.

For a population, knowing a command distribution only implements that distribution. If a controller cannot read the actual point, the prescribed command and next live code must be constant over all points still possible for that controller on that input. If an interface supplies a set of acceptable moves, a deterministic uniform command with a specified successor code exists exactly when the compatible (command, code) sets intersect on each information fibre. Where choices have further consequences the codes must themselves obey this condition recursively. Our compiler uses only prescribed moves and explicit legal inputs. It introduces no tie breaker.

## 2. A constructive positivity test

Use row populations $x$ and a separate matrix $T_e$ for each action and observed outcome, including retained filters. Count uses occurrence multiplicities. Mass uses sums of weights. Parity reduces count modulo two. Support uses Boolean disjunction and conjunction on occurrence existence. Force is the four-way answer formed from support on both sides of a Boolean test. The empty fibre gives neither. Count and mass use independent addition and multiplication, with the consistency condition that zero count implies zero mass.

Let the proposed additive record be $xM$, with columns of $M$ nonnegative in the chosen arithmetic. Include both sides of queries, requested legality tests and totals among the terminal columns $F$ as needed. Then

$$
  \boxed{\quad F=MH,\qquad T_eM=MU_e\quad\text{for every } e.\quad}
$$

The existence of $H,U_e$ over the same arithmetic is **necessary and sufficient for positive linear readout and update of this fixed record on every input**. Each point population forces one row of these equations. Conversely the coefficients compute the queries and new coordinates, and multiplication composes them. This is a column-generation test. Over the nonnegative reals each required column must belong to the cone generated by $M$. For exact natural-number counters use nonnegative integer combinations, for parity use the binary field, and for support use Boolean unions. A real cone certificate can leave fractional counts. An arbitrary nonlinear update is a different implementation class. For a normalized finite stochastic realization also require stochastic encoding and the specified action row sums, including any explicit failure output. Cone membership alone does not implement private controls.

For real signed linear prediction let $W$ be the span of all legal suffix columns including terminal questions and the requested constant. Set $r=\dim W$ on the full population space. A positive linear realization of dimension **exactly** $r$ exists iff there are $r$ independent nonnegative columns in $W$ whose cone contains $F$ and is invariant under every $T_e$. Indeed, any realization spans all suffix columns. At equality its columns are a basis of $W$ and the equations give the cone. Conversely use the generators as $M$ and their nonnegative expansion coefficients as the program. The dimension counts linear coordinates including a total, distinct from point-state labels and fixed-width bits.

### A sharp gap

Let $X,Y$ be two bits. Read either bit once, including both answer sides, then stop. Optional pre-read moves flip either bit or swap them. The response matrix has rows $(1-X,X,1-Y,Y)$ in order 00, 01, 10, 11. Its rank is three. A signed program stores $(1,X,Y)$ on points and updates a flip by subtraction. The following four positive cells are pairwise incompatible with sharing a nonnegative rank-one summand.

| Row | Marked column |
|---|---|
| 00 | X = 0 |
| 01 | Y = 1 |
| 11 | X = 1 |
| 10 | Y = 0 |

For each pair at least one crossed entry is zero. A nonnegative outer product positive on both markers would fill both crossed cells. Four coordinates are necessary, achieved by the four point counters and permutation updates. This is a readout obstruction even before demanding positive updates. For $q$ publicly labelled disjoint copies with label-specific questions, the block diagonal matrix has rank $3q$ and needs exactly $4q$ positive coordinates by the same markers. Complements add no signed dimension because the total is in the span. [Lean](lean/Positive.lean) proves the rectangle obstruction and four-cover witness. [Exact calculations](positive.py) check rank, markers and flip/swap closure.

![Square of separate answers](visual/square.svg)

Changing the menu matters. Keeping $X=1$ and then testing $Y$ on that same history adds the column $XY$, raising the rank to four on arbitrary populations. Diagonal and antidiagonal pairs have identical separate counts and opposite conditional Force. On independent inputs a nonlinear product formula can instead reconstruct the joint cell. The atlas uses product preparations to display all corners of the square. The four-marker obstruction uses only the four deterministic inputs.

## 3. From a positive update to an executable one

For a deterministic point code $q$ use one-hot encoding $M$. The coefficient test now has a direct construction. Start with the required current label and enabled flags. For each action collect the coefficient in each pair (emission, destination block), aggregated in the chosen arithmetic. Refine unequal signatures until stable. Equal rows in a block induce one quotient row. If any signature differs, point inputs witness the failure of this proposed block transport. Every compatible finer partition must split there because its destination totals coarsen to these totals. Induction proves the coarsest partition for **one-step block transport**. This can be finer than equivalence for answers alone.

To compile live execution, compare each slot's presence, output, required command, weight and successor block separately. Repeat splitting. Equal signatures are necessary and sufficient by the same induction, with the actual letter and slot supplied. This gives the coarsest deterministic live quotient. If a weight is never required by a controller, its interface can omit that field. Here the live machine has to report it. A missing command is never replaced with a draw.

For a fixed forward code, inverse from just letter and target exists iff every nonempty predecessor fibre consists of one source code. Reject targets outside the image. With $h$ possible predecessor codes at a target the sharp one-step receipt alphabet is $h$, by counting and assigning ranks. The worst-case alphabet is the maximum of these sizes, taking one for an empty machine of moves. A saved command is side information only when explicitly retained. When raw actions are partial injections and **raw inverse availability** is public, refine by each reverse slot's presence and predecessor code as well. This gives the coarsest two-way congruence by treating inverse calls as additional partial maps. The partial decoder on the forward image alone has a weaker domain obligation.

[The Rust compiler](src/machine.rs) implements both refinements, a protected disabled ledger, persistent filters, outcome-conditioned sums, dispatch and inverse. Its `Exact` mode keeps count and mass and derives the other answers. `Force` mode stores the Boolean support transport needed for both answer sides. A menu asking only a single final Force can sometimes compress further. `Mass` and `Parity` modes have no evidence of existence for zero coefficients. Use `Exact` or a simultaneous support ledger for actual path legality. A failed aggregate step on a nonzero disabled block leaves the prior record unchanged. `split_enabled` returns both sides explicitly. A legal empty successor list remains different from an absent action.

### Smallest native failures

1. Two silent self-loops have identical predictions and opposite required commands. [Selector.obl](native/Selector.obl) refutes command recovery from the display and checks the private bit. One point cannot have two different prescribed commands for the same supplied input. This is the smallest control obstruction.
2. For the sharper **pure inverse** question, assume injective partial raw actions, fixed input, uniform enabled domains and a forward-compatible code including controls. [Phase.obl](native/Phase.obl) has four points. From phase zero, two distinct visible sources move to distinct phase-one sinks with the same display and no legal forward move. Three forward classes are exact. Undo with no receipt requires splitting the sinks, giving four. If a noninjective raw operation were admitted, simply erasing a bit could already lose the source.

Why four? A collision needs two distinct sources and two distinct targets by raw injectivity. With at most three points a target must also be a source. Its block then has both targets enabled by uniform legality. The two targets map back into this same block by forward compatibility. A distinct outside source would give three distinct images in a block of size at most two. This is impossible. [Reversible.lean](lean/Reversible.lean) proves the general fixed-code iff, the small-case lower bound and four-point construction. Three and four labels both require two fixed-width bits.


## 4. When the controller needs additional history

Suppose different histories can arrive at different copies of the same forward block. This changes what can be built. For the supplied letter $a$ let $f_a$ be the partial successor on live blocks. With $R$ possible receipt values and independent access only to the current receipt during undo, the precise inequalities for implementation capacities $c_s$ are

$$
   c_s\ge1,\qquad \sum_{s:f_a(s)=t}c_s \le R c_t \quad\text{for every }a,t.
$$

Each incoming copy needs a distinct destination-copy and receipt pair. Conversely concatenate that letter's source intervals, divide the within-list index by $R$ and save the remainder. Undo multiplies, adds and looks up the interval. Iterating the ceiling constraints from one gives the simultaneous minimum if finite. A determinant bound supplies a proof of impossibility when exceeded. [Full proof, interface, and complexity](LIFT.md) · [Lean on interval packing](lean/Interval.lean).

With $m$ visible displays per phase, let each letter reset every source to its own display. The sharp width **per display** at the next stage is $\lceil mC_t/R\rceil$ with $C_0=1$. For two displays and no receipt bit it is $2^t$. At 256 moves a 256-bit index suffices for the required $2^{256}$ copies at each final display. There are 514 original blocks including phase, and the implementation stores 264,194 bits of capacity and boundary integers plus metadata. No expansion occurs. With one receipt bit per step, one live copy per display suffices. On an indefinite cycle, $m>R$ forbids any finite reversible live space by summing the inequalities for the reset letters.

![Moving bits between the live index and receipts](visual/lift.svg)

For a supplied nonbranching schedule [the companion compiler](SCHEDULE.md) works directly from visible and command suffixes. A fading display can shed a factor of $R$ in live width per step. Both constructions charge the receipt stream and assume the inverse knows its input. An input history that must also be stored has its own cost. The reverse does not authenticate a forged but valid receipt.

## 5. Shared controls and predictions

### The hidden cycle and same-trial Force

Use the supplied law $\mu_c(u,v,k)=(1+c(-1)^{u+v+k})/8$. The initial $(U,K)$ and $(V,K)$ margins are uniform for all $c$. The change is a circulation on the four-by-two table. One joint cell, $\mu(110)=(1+c)/8$, repairs this family. It cannot repair arbitrary tables with the same row and column margins.

![Signed change in the initial table](visual/cycle.svg)

For the same-trial query keep $K=0$ and $U=1$, then read $V$. The remaining raw rows are 100 and 110. The following are unnormalized evidence values.

| c | Admission | Count V=0 / 1 | Mass V=0 / 1 | Parity V=0 / 1 | Force |
|---|---|---|---|---|---|
| +1 | positive cells | 0 / 1 | 0 / 1/4 | 0 / 1 | 1 |
| −1 | positive cells | 1 / 0 | 1/4 / 0 | 1 / 0 | 0 |
| +1 | all occurrences | 1 / 1 | 0 / 1/4 | 1 / 1 | both |
| −1 | all occurrences | 1 / 1 | 1/4 / 0 | 1 / 1 | both |
| 0 | either | 1 / 1 | 1/8 / 1/8 | 1 / 1 | both |

The conditional probability for the third row is one. The contrary history still exists. [Cycle.obl](native/Cycle.obl) supplies the finite constraints. [Rust](examples/pulse.rs) checks both admission policies.

### Eight-state dispatch

Index states by $4U+2V+K$. Observe before updating. A pulse request $a$ gives $K^*=K\oplus aU$. Rotate to $(U',V')=(V,U\oplus V)$. The match flag $M$ and visitor bit $B$ give $D=M(K^*\oplus B)$ and $K'=K^*\oplus D$. The live command is $(aU,D)$. The observer does not receive these controls. The [native dispatch](native/Dispatch.obl) evaluates every six-bit input. The [compiler adapter](examples/pulse.rs) reads the resulting [actual wire columns](evidence/dispatch.json) and independently checks them against the equations before use.

![Local factor graph for dispatch](visual/graph.svg)

For retention $\rho=p/q$ the observer admits one miss and two match occurrences, with integer weights $2p,q-p,q-p$ and common denominator $2q$. The two native miss rows differ only in an inert bit. They implement one logical miss here. Counting both would change occurrence answers. Even weight-zero slots stay callable in this ledger. For each fixed step sequence divide mass by the product of the supplied denominators to obtain actual probabilities from normalized starting weights. The compiler itself always returns unnormalized totals.

Passive service preserves the initial correlation only on a miss, so $P(V'K'=1)=(1+c\rho)/4$. At $\rho=3/4$ the two extreme preparations give 7/16 and 1/16. The difference is absent from both initial marginal tables. [The replay data](evidence/pulse.csv) match all 35 weighted block partitions from [the pinned peer table](fixtures/classes.csv). Every case also runs 48 conditioned or unconditioned steps against a separate raw factor, with all four visible equality tests before every step. The following entries count **stable transport blocks**, not counters in a general linear representation.

| Reading | ρ | Mass | Count | Parity | Support and full Force transport | Exact | Live |
|---|---|---:|---:|---:|---:|---:|---:|
| blind | any tested | 1 | 1 | 1 | 1 | 1 | 2 |
| K | any tested | 2 | 2 | 2 | 2 | 2 | 2 |
| VK | 1 | 4 | 7 | 7 | 6 | 7 | 8 |
| VK | 3/4 | 7 | 7 | 7 | 6 | 7 | 8 |
| VK | 0 | 6 | 7 | 7 | 6 | 7 | 8 |
| V,K | any tested | 8 | 8 | 8 | 8 | 8 | 8 |
| K with hold or pulse | 0 | 2 | 8 | 8 | 2 | 8 | 8 |
| K with hold or pulse | 3/4 | 8 | 8 | 8 | 2 | 8 | 8 |

In the switch case at full refresh every future observed sign after the first is fresh under the weighted law. An actual pulse still requires $U$. A later pulse can require $V$. The count ledger still includes the miss. Support sees all next sign choices regardless of the pulse. These are different operational tasks. At a match, knowing the slot and target still leaves two old stop values. The true move $D$ restores $K^*$, then the inverse rotor gives $U$ for undoing the pulse. Re-evaluating the service condition after a match gives idle. [Receipts.obl](native/Receipts.obl) checks the eight valid tuples among sixteen proposals. The compiler uses the source rank as an equivalent one-bit inverse key wherever needed.

### Original signed return and the available origin

[Return.obl](fixtures/Return.obl) is the entropy session's reconstructed December expression, byte-identical to its publication. With $s=a\oplus b$, $t=c\oplus d$, $f=(1-s)(1-t)(a\oplus c)$, compute $y=((1-st)uv)\oplus f$ and $Y=(-1)^y$. The [native receipt](evidence/signed.json) and [Rust compiler](examples/signed.rs) agree on all 64 equal-weight starts. There are 48 positive and 16 negative signs. Keeping $v=1$ before projection gives 20 and 12. Hence $M=1/2$ and $Z=1/4$.

One terminal sign needs two labels. A mask on $v$ after loading requires retaining that distinction, or applying the mask earlier. Joint $(v,y)$ has four values. As an interface sensitivity check, the four-sign prefix gives three truth tables on external auxiliary bits. If the bits instead live inside the state and the caller explicitly supplies reversible flips of either one, the future words distinguish nine classes. There is a constant function and two nonconstant functions with four translates each. This last menu is an explicit test using XOR. It is not inferred from the original terminal program.

The integration comparison changes the measured response. For fair origin and plus probabilities $9/10,1/2$ the conditional sign means are $4/5,0$. Pooling gives variance $21/25$ and retaining the origin gives mean conditional variance $17/25$. The difference is $4/25$. Two independent conditional pairs give the double-split statistic $441/2500$ under the coarse preparation. [Exact check](positive.py). This example uses the classical reading only. A readable destination or a correct forecast of it grants no access to the previous origin. The entropy service objective and the integration experiment impose their own supplied interfaces.

## 6. When a factorization is smaller

Take $b$ independent three-bit blocks with arbitrary internal dependence and a product of local count and mass ledgers. Allow local questions, persistent local masks, pulses and supplied local transition kernels. Each question can see an arbitrary local bit. Every two different point configurations differ on such a test, so there are exactly $8^b$ distinguishable starting points. All are reached under the positive full product. A full dense distribution over this point quotient allocates $8^b$ bins. A product distribution needs only $8b$ bins. This compares two ways of storing an ensemble. A single known configuration needs only $3b$ bits.

For a local event, sum its entries and multiply by the totals of the remaining factors, separately for count and mass. For an update substitute the new local table. Distributivity proves the product invariant, including zero-mass occurrences. Repeated local filters act on the same updated factor. Conditional choices driven by an observed transcript preserve this invariant per retained branch. Mixing transcripts or keeping a joint equality across two independent fair bits can break it. The latter leaves a diagonal with dependent coordinates. The code accepts already factored inputs and never infers independence.

| Seven blocks | Explicit | Factored |
|---|---:|---:|
| Entries | 2,097,152 | 56 |
| Serialized JSON bytes | 23,085,057 | 575 |
| Coefficient bits | 14,696,448 | 140 |
| Build ns | 176,706,409 | 2,839 |
| Query ns | 46,338,177 | 4,922 |
| Pulse ns | 21,160,197 | 1,432 |

[Scaling data](evidence/scaling.csv) are five-run release medians on this host. The dense comparator explicitly constructs the full minimal point-state table. It is not a comparison to every possible symbolic representation or to a previous sweep on a different menu. Build includes generation, query asks for the first K, and the update toggles that K by its own U. Compilation and serialization are excluded. Bytes include JSON structure and omit allocator overhead. Bit totals sum bit lengths with zero contributing zero. Timings vary.

![Memory](visual/bytes.svg)
![Bits](visual/bits.svg)
![Construction](visual/build.svg)
![Query](visual/query.svg)
![Update](visual/update.svg)

The [giant replay](examples/giant.rs) uses count 1 and weight 3 for even parity, 1 for odd. Every local block has total count 8 and mass 16. The 256-block prior stores 2,048 entries, 5,120 coefficient bits and 20,993 JSON bytes. It queries $2^{768}$ possible points without materializing them. Pulse, keep K=1, then pulse again in every block. The first K=1 query after these filters gives count $2^{511}$ and mass $2^{767}$, with equal opposite totals.

## 7. Cost ledger and limits

Let $N$ be explicit raw states, $A$ action columns, $E$ occupied slots, $L$ stable blocks and $E'$ compiled edges. Put $S=N(1+A)+E$. We count arbitrary-precision operations separately from words.

| Stage | Work and storage |
|---|---|
| Finite compiler | At most $N$ refinement scans including stability. Ordered maps give a conservative $O(NS\log(S+1))$ key-word or coefficient comparisons and additions, including comparisons of variable signatures charged to their lengths. $O(S)$ temporary cells. The compiled initialization map uses $N$ indices. Program storage is $O(L(1+A)+E')$ cells beyond that map. |
| Population | Loading uses $N$ pair additions. A query, legality split or mask scans $L$ bins. A step uses $O(L+E'_a)$ pair operations, with a fresh $L$-bin record. Live and exact modes also carry the summed kernels. |
| Actual control | No posterior scan. One block index, constant-time indexed label and action access and logarithmic ordered slot lookup. Inverse uses an ordered destination lookup and receipt index. For history refinement include all interval and receipt costs in [02A](LIFT.md). |
| Product | Build and store $8b$ pairs. An uncached marginal query takes $O(8b)$ additions and $O(b)$ multiplications. Local mask or pulse touches at most eight entries. A local kernel with $d$ edges costs $O(8+d)$ pair operations. Dense materialization, scan and block-zero permutation take $\Theta(8^b)$ pair or movement operations. |

For nonnegative ledgers with initial totals $C,W$, per-step maximum outdegree $d$ and maximum row weight sum $w$, totals after $t$ steps are bounded by $C\max(1,d)^t$ and $W\max(1,w)^t$. Zero totals stay zero. Bit lengths therefore grow at most linearly in the accumulated logarithms. Products add the corresponding per-factor bit bounds. For $B$-bit operands charge $O(B)$ per addition or comparison and the actual multiplication cost $\mathcal M(B)$ per product. Denominator bits add along rational action sequences. Parity and Boolean kernels use one logical bit per coefficient although the Rust transport shares a big-integer type.

These costs are polynomial in the **explicit** finite input, or in the stated independent factor input under closed local operations. History lifting is polynomial for the acyclic class. General cyclic iteration has a proof cap and a separate inconclusive budget status. No bound here constructs a small initial factorization for arbitrary correlations, optimizes all nonlinear positive encodings, or solves unrestricted exact weighted mass. The permanent-based weighted-mass frontier remains a separate mathematical obligation.

## 8. Reproducibility and provenance

[Replay guide](REPLAY.md) · [Recorded full verification](evidence/verification.log) · [Exact peer receipt](evidence/peers.tsv)

The parent is [afdf6468](https://github.com/WILLxORxBILLY/obelisk-everything/tree/afdf646838a887b51d47c240601bdad01da5d24e/new/blueprint-memory). The compiler consumes finite tables and evaluated native columns, using the existing Blueprint answer types. No grammar, original compiler or foundational file changes are required.

- [Hidden return 65d657a7](https://github.com/WILLxORxBILLY/obelisk-everything/blob/65d657a7bc8a9b8d0fe5a093a2ea88cd8d0d67e3/new/hidden-return/02/REPORT-02.md) supplies the four-by-two and eight-state laws, predictive rank and partitions. The present contribution constructs the legal control and inverse interfaces.
- [Integration 21d17ee4](https://github.com/WILLxORxBILLY/obelisk-everything/blob/21d17ee462247f2cff4dffbb3fa15c48facf5784/new/integration/report-01/06-records.md) distinguishes readable state, origin, supplied control and measurement.
- [Entropy 1267ab1f](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1267ab1fb5d67a372cd48b40bf315b8fb4088438/new/entropy-geometric-frontier-20261228/fork/README.md) supplies the reconstructed sign and auxiliary conditioning test.

Lean checks the fixed-code criterion, the four-state minimum, the rectangle obstruction and interval arithmetic. The capacity and cone theorems above have mathematical proofs and executable checks. The Rust compiler has differential and exhaustive small tests. The seven native programs use the archived evaluator with the documented replacement core. All 70 judgments replay, including 14 expected refutations. Raw certification encounters the missing unused `StandardComplexity` import. Both versions and diagnostics are preserved. The adjusted proof checks certify evaluated columns. They do not constitute a compiler correctness proof.
