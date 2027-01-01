# Report 23 · What can the next legal comparison distinguish?

[Interactive atlas](explorer.html) · [Verification ledger](README.md) · [Source derivation](SOURCES.md) · [Previous report](../controller22/REPORT.md)

**The continuing quotient does not bound cut rank under synchronized composition.** Two actual accepted histories already generate the obstruction. With b independently varying lanes and a fixed last lane, a receiver can need $b^2/4+O(1)$ bits between blocks, even though every local signed controller finishes in the same state. If the very same past can be followed only by a prescribed sequence of lane choices, b bits suffice and are necessary at that cut. The possible future columns still span the entire variable space.

This answers priority A of the [January 1 board](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c4f1af4340be98dc23e78de0009e1bb60e258caf/new/joint-acquisition-frontier/WHOLE-BOARD-RECONCILIATION-20270101.md) for a declared composition of the actual service. The extra question is whether the latest acquired column increases the binary rank of previous columns. A rank increase means the new reading cannot be formed by XOR of those earlier readings. The question specifies what to preserve. It creates neither a new primitive nor an occurrence. All proofs concern histories admitted by the given interface.

## 1. Find the collision before designing the record

[Derivation and sources](SOURCES.md) · [Finite proof](finite/README.md) · [First collision plate](atlas/plate.png) · [Moving actor plate](moving.png)

Start with the original 44 successful words and 231 live prefixes. A–D are paid actions, E is stationary. An offer without a successful extension is refused and holds. Retain the signed service F of Report 22. The [quota theorem](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c4f1af4340be98dc23e78de0009e1bb60e258caf/new/joint-acquisition-frontier/NATIVE-QUOTA-SPAN-20270101.md) already settles fixed actors and the visited grades including the root. We derive a new column **after each paid hit**, by comparing all eight roots against a product involving the actual post-hit grade. All arithmetic is binary. The initial grade is 128 and the rank monitor starts empty.

| Extra demand on top of F | First Core collision | Distinguishing continuation | Least states | Minimum private bits given grade | Executable products per offer |
|---|---|---|---:|---:|---:|
| None | No split | — | 85 | 4 | 44 |
| Gain from `produce(A,g_post)` | AACB and CBAA | EBDDC, last hit | 121 | 4 | 99 |
| Gain from `produce(turn(root,u),g_post)` | AACBEB and ABBAEC | D, first hit | 125 | 5 | 105 |

The 44 is an attained upper bound. The 99 and 105 are sharp for their stated banks and separated tails. Each covers the whole signed service with update, denial and the new answer. No unrestricted optimum is claimed. Four bits in the second row require a different naming. Carrying the old state unchanged instead requires a three-valued supplement for either refinement.

In each case the old collision gives both truth values on a nonempty fibre. Split by all immediate answers and close under all five successor maps until stable. Equality at depth j means agreement on all length-at-most-j tests in addition to F. This proves necessity of every split and sufficiency at stability. The historical finite solver independently runs minimum repair and compiles decision graphs. The executable circuits run from grade, private bits and the next offer alone. They carry no table of planned transitions or membership answers.

## 2. What must cross a cut?

[General proof, counterexample and sharp chain theorem](MOVING.md)

For a deterministic F-labelled contact process, write W for the past span and U(s) for the span on a legal future prefix s. The additional minimal distinction is exactly the list of $\dim(W\cap U(s))$ for the **attainable prefixes**. Each entry determines the cumulative gain and successive differences determine individual answers. Thus keeping W intersected with the whole future span suffices, and is exact precisely when these tests distinguish all attained intersections. This specializes and tests the free-subset premise of [Continuation Matroid Price](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c4f1af4340be98dc23e78de0009e1bb60e258caf/new/joint-acquisition-frontier/CONTINUATION-MATROID-PRICE-20270101.md).

The two native services diverge on this point. In the first, 121 states coincide with keeping the intersection. In the turned service that rule gives 137 states. At F 21, two different lines survive. The only successful next column is 160 and only then can 67 arrive. Both lines give gains 1,0. The apparently decisive earlier C is denied. Dimension two is the smallest possible failure. The unique minimum fixed membership menu retains 133 states. A decoder can merge some but no sufficient menu of those raw tests is exactly the least partition.

## 3. Scale the actual collision

[All-size proof and output machine](STREAM.md) · [Pair theorem](PAIRS.md) · [Lean scope](formal/README.md) · [Block plate](growth.png) · [Pair plate](pairs.png)

Use CBAAEBDDC and AACBEBDDC. They coincide after four offers and at completion. With A as the comparison, their first paid readings differ. Stack lanes at matching paid positions and identify their comparison coordinates over repeated fresh blocks. One initial all-zero choice block is executed and charged. The eight columns of another block are forced to be
$$ x,\ d,\ d+x,\ d,\ 0,\ d,\ 0,\ d, $$
where d is all ones and x is the actual first reading with the fixed lane zero. This is the entire list, including obligatory extra columns. Reading **all eight roots** gives twice the variable rank and four common dimensions, with exactly the same continuing classes. No incidence matrix is supplied.

| Future grammar | Cut consequence in the variable coordinates | Attainment |
|---|---|---|
| All simultaneous lane choices | After at least b variable blocks the least alphabet is the number G(b) of binary subspaces. Variable overlap can reach b. | Rank and unrank using the exact counting recurrence. A triangular projection gives a simple executable update. |
| One slot per unordered pair, choose both or neither | Every order has a cut of overlap at least $\lfloor b/3\rfloor$ and at least $\mathrm{Bell}(\lfloor b/3\rfloor+1)$ classes. | Component labels use $O(b\log b)$ bits and paid products per step. This is sharp in memory order. |
| Full past, future fixed to the coordinate chain | The menu spans the same b directions. Only $2^b$ classes remain. A single class can contain $2^{\lfloor b^2/4\rfloor}$ intersections. | Retain the b reverse-elimination diagonal bits and shift. With membership queries alone even an adaptive algorithm may need $2^b-1$ tests. |

Free choices separate W by a single actual next block. Pair slots realize graph incidence through paid contacts and enforce growth even after reordering blocks. The prescribed chain distinguishes only pivot positions. If comparison coordinates are fresh and disjoint between blocks, the past cannot affect the new gains. If all lanes agree, the variable span vanishes modulo d. The large family needs synchronized acquisition and repeated identification, and separate local quota instances. It does not extend one fixed nine-step execution by fiat.

## 4. Cost is a separate question

For all lane choices and a canonical output label of the next W, any injection and any shared Boolean product circuit on separate old-state and input banks need at least $\lceil\log_2 G(b)\rceil$ products. Absorption at the top space and connectivity by insertions rule out any nonconstant separable linear combination of next-state bits. The [emitted circuit](stream.py) uses $(3b^2+b-2)/2$ products, $b(b+1)/2$ stored bits, and no rank oracle. This matches the quadratic order. Its direct scan has $O(L+(t+1)b^2)$ indexed bit work and $O(b^2)$ working bits on $L=(b+1)(1+45(t+1))$ input bits. It outputs $1+16(t+1)+b(b+1)/2$ bits on success. [23.2](STREAM.md) prices the separate local evaluation, packing and conservative tape implementation.

On a distinct **independent signed payload** contract, [23.3](PAIRS.md) transfers exact early-alphabet #P-completeness to the mandatory native pair tape by cancelling unavoidable columns with two legal queries per interpolation point. On repeated pairs the worst conditional history alphabet has a polynomial-time formula. The [joint panel theorem](PANEL.md) gives an exact free-decoder price for a lane difference with already exposed signs and address comparisons. It also prices a single gain when W is known. These are different input and output contracts. None makes each rank update #P-hard.

The [standard complexity audit](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c4f1af4340be98dc23e78de0009e1bb60e258caf/new/joint-acquisition-frontier/STANDARD-COMPLEXITY-RESTORATION-20270101.md) motivates writing the transducers explicitly. Classical ingredients here include finite right congruences, binary matroid connectivity, reduced echelon cells and Tutte evaluation. The claims concern their exact realization or obstruction on this grammar. No complexity separation, actuator, clock, physical provenance or automatic discovery of such a grammar from arbitrary syntax follows.

## 5. Evidence and remaining boundary

[Verification ledger](README.md) · [SHA-256](SHA256SUMS) · [Replay](replay.sh)

Lean checks the literal event profiles and one-comparison subspace and width theorems. Native execution, original Swift decisions, finite search, mathematical proofs and browser checks are distinguished in the ledger. An exact unrestricted product constant, an unrestricted optimum for the two finite machines, and an efficient general minimizer of legal-prefix profiles for succinct grammars remain open here.
