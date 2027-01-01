# Blueprint 31 · Computation without replaying a choice

**What changed.** The previous compiler could ask to use a saved stop again. Delete that whole facility. Make every choice fresh and independent. The line itself and the requirement that earlier readings stay true suffice to encode an arbitrary Boolean circuit. The gap between two-site and four-site intervals is sharp for the original positive-even menu. On two sites the same experiment has three very different costs depending on whether we ask for existence, oddness, or the full integer.

[Interactive atlas](atlas/index.html) · [Pulse plate](atlas/addition.svg) · [Counting plate](atlas/precision.svg) · [Replay](REPLAY.md) · [Dependency ledger](SOURCES.md)

## 1 · What is forced

### 1.1 The precise experiment

Start at the all-zero word on an explicit line. One command at $\ell$ of width $w$ contributes a **fresh** prefix of length $j\in\{0,\ldots,w\}$, by XOR. Another command reads one current site and requires its value to agree with a prescribed bit. A list of these requirements at one instant may be printed as a bit mask. Every call and every requested bit is fixed before the experiment. There is no read of the name or length of an earlier draw. A history is the ordered string of the fresh lengths. All lengths are legal. A mismatch removes the history from the conditioned population. Unit weights unless stated otherwise.

We ask separate questions. Is the population nonempty? How many histories are there? Is that number odd? What is the sum of their products of supplied nonnegative integer weights? Under a fixed conditioning, which sides of a further question have a witness? The last pair of bits gives Is, Isn't, Both or Neither, with Neither reserved for an empty fibre. Zero mass can coexist with support. A fixed true or false answer requires a nonempty fibre.

| Observable, growing line | Every draw width two | Every draw width four |
|---|---|---|
| Existence | Spanning forest and explicit witness in polynomial time | NP-complete |
| Odd count | Binary determinant in polynomial time | $\oplus$P-complete |
| Fixed low $k$ bits of count or integer mass | $N^{O(k)}$ for explicit input length $N$ | Even one bit of unit count is $\oplus$P-complete |
| Exact count | #P-complete, even simple three-incidence windows | #P-complete by a one-to-one witness map |
| Conditional Force of a terminal conjunction | Polynomial | Includes tautology and satisfiability tests on a promised live fibre |

These are class memberships and reductions. No separation of complexity classes follows. Width refers to the reach of one draw. There can be unboundedly many draws, taps, and sites. Width three is outside the positive-even premise. For a fixed total number of sites an ordinary population table always suffices.

### 1.2 Where the computation resides

At width two subtract consecutive tap values **on the same site**. A draw contributes only to the next tap of each endpoint. Toggle its left contribution in the demand. Then 00,10,11 become 10,00,01. Each edge can serve its left demand, neither demand, or its right demand. A tree of solely odd, constrained vertices is impossible by shortage of edges. All other components admit a witness by rooting at a spare or even vertex or reserving one extra cycle edge. This is the obstruction for **every** finite schedule. The [first proof](two/README.md) includes terminal queries, zero weights, restart rules and precision lifting.

The restartable support record consists of disjoint forbidden patterns in noncrossing blocks. It costs between $n$ and $4n+1$ bits on $n\ge2$ sites. Parity has a different geometry. The [last-tap theorem](two/PinTheorem.md) gives its exact attainable space and a constructive converse. Nonzero parity is described by an $n$-dimensional isotropic subspace on $n$ pairs of binary coordinates. The only obstruction to preparing such a space is the absence of a local relation involving a site and its immediate neighbours, in precisely the form specified there. A single mobile helper is enough. Exact parity memory is
$$
 \lceil\log_2 R_n\rceil=\tfrac12 n(n-1)+\log_2 n+O(1).
$$
The compiler calculates $R_n$ in polynomial time, then uses within one bit of the optimal packed size at every $n$. It can recompile a key into a fresh schedule preserving **every future parity answer**. It need not reproduce counts. For example draw twice on one pair without taps. The parity vector returns to the starting vector because the three XOR translations square to the identity in characteristic two. Yet nine histories survive, reaching all four words. The empty program has one history reaching one word.

At fixed precision, writing $t=z-1$ with $z^2=1$ gives $t^2=-2t$. Modulo $2^k$, fewer than $k$ excess repetitions can contribute. Isolate the repeated windows and reduce the remainder to signed weighted matching with a recursion dropping precision on every branching correction. This proves a polynomial bound for each fixed $k$ and explains its failure as a uniform bound for growing precision.

At full precision the same line can encode grid sums. At each edge use an even number $h$ of identical **commands**, each with its own fresh choice. Make all taps zero. With $v$ grid vertices and count $C$,
$$
 2^v C=\sum_{S\subseteq V}3^{h|E[S]|}.
$$
The lowest digit in base $3^h>2^v$ is the number of independent sets. The six-vertex example has count 8,177,307,520,622,448,660,605,081 with $h=8$, and the digit is 17. Support and parity are both true on every such grid. The [stronger reduction](pairs/README.md) removes large multiplicities and gives its own planar circuit source. At most two contributions per tap window permit exact polynomial path and cycle contraction, including binary-encoded weights. Three suffice for #P-hardness even with no repeated segment pair. Prescribed targets permit a single-call metric reduction. Simultaneously requiring all-zero targets and simplicity uses a nonadaptive polynomial list of calls. The reduction's formal signs occur only in the algebra and output transducer.

### 1.3 Width four realizes arbitrary circuits

The [local search](four/README.md) distinguishes a singleton history by its input and marks all collisions irrevocably. It searches draws and taps, with no prescribed intermediate truth table. This yields transport, docking and addition. [The compiler proof](compiler/README.md) extends them using only full four-site menus. In particular two ordered data bits admit controlled XOR in either direction and a destructive test $y\le x$, always with one completion per allowed row. Routing by swaps lets a single line implement arbitrary connections.

To compute AND, draw a free bit $c$ and test three pairs on clean temporary wires,
$$
 (a,c),\quad(b,c),\quad(1\oplus a\oplus c,b\oplus c).
$$
The first two force $c\le a,b$. If $c=0$ the last test excludes $a=b=1$. If $c=1$ that is the only pair left and it passes. Thus the admitted $c$ is unique. A known complement changes later tap constants. It is explicitly removed at closure. All scratch tests, moves and releases have unique surviving histories. By induction each input assignment has exactly one unpinned completion, including clearing **every** site. An extra tap on the logical output before clearing retains precisely the desired assignments. The output tap can instead be the question posed on an always-live population before clearing. This proves the width-four entries of the table by the ordinary Boolean circuit witness definitions. A length uses three witness bits with codes 5,6,7 rejected, so no witness is counted twice.

### 1.4 The exact product cost of a complete history

Fix the strict unpinned compiler. Let $x$ denote the input, $g_j(x)$ the successive AND outputs, and $H(x)$ the entire unique accepted length tuple in three-bit digits. The reconstruction problem here supplies $x$. For **any** nonempty declared set of inputs $D$, take column spans on $D$ over the binary field. Then
$$
 \operatorname{span}(1,H)=\operatorname{span}(1,x_1,\ldots,x_s,g_1,\ldots,g_p).
$$
The identity also holds if each length is represented by its four prefix thresholds, or if all successive physical words are retained. This is stronger than recovering the final answer.

**Proof.** The four rows of each routed linear operation give unique paths. For every step of right addition, left addition and swap the XOR of the four values of each ordinal bit and each threshold is zero. This finite certificate is constructed by [local](compiler/barrier.py) from the underlying pulse lists by exhaustive aggregation with integer multiplicities. Equivalently the raw columns are affine in the two data bits, since the fourth value is the XOR of the first three. For order, the three admitted inputs 00,10,11 are affinely independent, so every column on them has an affine extension. No assertion of legality is made on the fourth row. Ancillary sites and known frame shifts have fixed deviations. Free and clear use only 0 or 1. The reset steps are predetermined. Therefore every physical column of every block is affine in the incoming data and the growing list of input and candidate bits. Composition preserves this assertion. Unique extension of the three tests makes each candidate the corresponding actual gate value. Conversely the first draw on every input or candidate is that very bit, available by projection. Consecutive words expose the same bit by taking their XOR at the starting site. This proves both inclusions.

A compiler can now issue an entire history **without enumerating input cases or surviving populations**. First evaluate the original circuit, then apply the resulting affine masks. The implementation propagates masks on the formal variables $(1,x,g)$ and checks every tap and terminal zero symbolically. A false product assignment can produce digits or threshold patterns that do not describe a legal prefix. The proof uses each local transfer on its admitted rows.

When only the unit, input bits and XORs are free, and every distinct scalar Boolean product costs one, the **minimum** for issuing the entire fixed history on $D$ equals
$$
 \Delta_D=\operatorname{rank}_D[1,x,g]-\operatorname{rank}_D[1,x].
$$
Each product adds at most one column direction. Conversely process products in circuit order. If a column is in the preceding span use its linear expression. Otherwise compute that product once from previously available wires. All declared history bits then follow by XOR. This works even when inputs themselves are dependent. Ordinary elimination computes this minimum in polynomial time in an **explicit** case list. The [native generator](compiler/emit.py) emits both versions.

On an implicit full cube, deciding if the last product adds a direction is NP-complete. A certificate is a subset of at most one more than the number of preceding columns of input rows. Their XOR annihilates the previous columns and gives one on the new column. Such rows exist exactly on independence by taking a basis of the augmented row space. Given a satisfiability instance $f(x)$ append $u=f(x)y$ and $v=uz$ with fresh $y,z$. Unsatisfiability makes $v=0$. Otherwise $u$ takes both values, whereas every prior linear combination has constant difference in $z$ and $v$ has difference $u$. Hence deciding redundancy is coNP-complete. This concerns exact incremental optimization. The structural compiler always costs at most the source product count.

For an AND chain on $s$ distinct inputs the $s-1$ prefix monomials are independent modulo constants and inputs. Evaluate at zero, all singletons and successively longer initial segments of ones to obtain a triangular witness. The [64-input run](evidence/barrier.log) therefore needs exactly 63 products for all 1,989,358 draws. It checks 3,932,546 formal tap identities and replays three full assignments. The all-input statement follows from the proof.

**Consequence for circuit choice.** If allowed to choose the source implementation of a Boolean function, the least product price of any complete trace generated this way equals the ordinary XOR/AND multiplicative complexity of the function. For this corollary allow an XOR in the source description, expanded as two already available routed additions into a clean wire, with no candidate. The same affine proof holds. An optimum source circuit gives the upper bound. The answer is an affine projection of the complete trace, giving the converse. This is a mathematical extension of the source syntax. The JSON interface currently accepts NOT and AND. No new line operation is involved.

## 2 · What is supplied

The case bank, rights to perform the ordered fresh draws and intermediate taps, binary unit, initial word, program and chosen query are supplied. These are the independent [interval contract](../blueprint-dec21/INDEPENDENT.md) and the intermediate observation interface in [Gaps](../blueprint-dec21/GAPS.md), restricted to no reuse. The archived 10:42 final inquiry has a polynomial pairing and determinant decoder. Without intermediate taps that theorem still applies. A growing line matters too. At $n$ fixed, keep $2^n$ bins and update each by at most five destinations. Earlier [Report 30](../blueprint-reuse29/REPORT-30.md) permitted a growing bank of saved labels. No such bank occurs here. Old choices can affect the present through the actual accumulated word and the retained observation conditions.

**Obelisk protocol.** In the notation of [§4.1](../blueprint-derive/pins/ALGORITHM.md), cases $X$ are ordered histories or explicitly declared input rows, readings $S$ are the specified cuts, and targets $T$ are the particular continuation answers or issued bit columns. Constructions $\mathcal A$ are the given comparisons and scalar `other` and `change` terms. Cost $C$ counts shared products, with separate physical and serialization accounts below. Equivalence for a population means equality of the chosen observable after every legal suffix. Equivalence for emitted traces means literal equality of every coordinate. The claims concern sufficiency, transition and memory. Initial access and invocation remain supplied.

* [Core finite](evidence/core.json) receives the composition table generated from actual successful two-bit operations. Closure has six maps. One probe collides on maps 0 and 2. Adding the image of input 2 is sufficient and minimal. Core generates the decision program for composition and `applyDecision` replays all 36 ordered pairs.
* [DeriveStop](native/DeriveStop.obl) uses all eight length codes, derives four prefix bits and validity, and checks `perp`. [ApplyStop](native/ApplyStop.obl) evaluates the resulting shared terms. [Issue](native/Issue.obl) uses `derive`, `force` and `covers` over the four inputs. Neither individual input determines the AND result. The compiler runs the actual Swift Core and pinned Rust interpreter.
* [FusedE](native/FusedE.obl) and [FusedU](native/FusedU.obl) obtain two comparisons from prepared offered cases on the original charts. Their emitted wires feed the literal checker in the same program. At zero-based draws 87 and 357 a controlled double substitution changes 0 to 1 at site 14. Every terminal bit still vanishes. On each bank the alarm is false on all four genuine paths, true on all four altered paths. The final word fails `covers` for this distinction. Conditioning the two cases separately forces opposite alarm results.
* A returned answer does not invoke itself. A stopped process and a continuing process with the same data satisfy exactly the same present read equations. A case bank with copied comparisons can produce the same results. No physical source identity, autonomous selection, authentication or scheduling is inferred. A history in these theorems is a string meeting the specified tests, without a claim that external physical contacts took place.

## 3 · Minimum repairs and cost

| Item | Quantity | What it pays for |
|---|---:|---|
| Mixed MOVE, DOCK, CNOT | 3, 4, 7 draws | Exact minima in the [specified small windows](four/README.md). Five-site docking in that contract is impossible |
| Four-only pitch four | 27 / 41 / 11 | Routed adjacent addition / swap / order |
| Four-only pitch three | 21 / 35 or 41 / 8 | [Compact layout](four/PITCH.md) including spectator handling |
| AND pinned, baseline | 26 sites, 1,080 draws, 2,181 bit taps | Includes final literal zero. Unpinned subtracts one tap |
| AND pinned, compact | 22 sites, 998 draws, 1,988 taps | Same two counts 3 and 1 for pins 0 and 1 |
| Baseline graph discovery | 79,865 trials, peak 64 words, 19,312 arcs, 4,300 live | Finite reference generation for the unpinned AND |
| Native reference issuer | 31 products, 56 XORs | 3,240 digit wires from the two inputs |
| Basis issuer | 1 product, 11 basis XORs | Optimal products for these digits. Also supply unit, zero, inputs, fault channel and wiring |
| Literal checker | 13,003 products, 29,144 XORs | Separate shared gate network for prefix decoding, legality, 2,180 tap tests, alarm and terminal outputs |
| Local parity library | 48 transfer matrices, 753 XOR nodes as written, zero products | Computes two-site parity maps on four coefficient cases. No claim of minimal XOR count |

For the reference issuer, `derive` on one stop uses 17 product occurrences before sharing and nine distinct products after sharing. In the fused program the issuer feeds the checker by lexical wire substitution. Its written scalar product calls therefore total 13,004. There are also two profile expressions using `other`, two `compare` readings, the zero construction, literal case and fault setup, output copies and judgment evaluation. The library and generator use zero `produce` calls. This ledger counts textual scalar calls or shared nodes as indicated. Neither a line draw nor a scalar product is being equated to a physical F18 action. Program bytes, cases and interpreter work are real costs.

With $s$ inputs and $h$ gates put $m=s+h+2$. The strict line uses $4m+6$ sites. Each fixed-arity gate uses constantly many routed additions, each requiring $O(m)$ adjacent transfers. Total commands and individual tap bits are $O(m^2)$. A raw sparse command needs $O(\log m)$ address bits per constant-size local action. The current dense hexadecimal masks and formal coefficient masks can cost $O(m^3)$ bits overall. The forward structural compiler uses polynomial bit work, with $O(m)$ bits per affine column and a straightforward $O(m)$ bit operations per column after the gate values are available. Streaming the rows allows $O(m)$ mutable data bits in addition to read-only schedules and masks. Materializing outputs costs three bits per ordinal before wire indexing. The Python reference retains the lists. Exact elimination on an explicit domain with $d$ rows adds polynomial work, for example $O(dm^2)$ binary operations for ordinary column reduction plus bookkeeping. Precomputing all $2^s$ rows is unnecessary for structural compilation.

The ordinary population dynamic program takes at most $5\cdot 2^n$ transitions per instruction, with $O(1+D)$ count bits after $D$ draws and additional bits for weights. A trellis can improve that by limiting the number of reachable words. The Rust cross-check sees peak 128 on 120 compiled cases. This finite number has no force as a uniform bound. The width-two support and parity codes instead use polynomial space in the line length indefinitely, and the count contraction also works with $r$ high-degree windows in $2^r$ times polynomial work.

**Reversal.** Reversing a surviving XOR schedule with preconditions and postconditions interchanged gives a conditioned inverse for its bijective transfer blocks. On an explicitly supplied path, the Rust check retains every digit, tests the intervening masks again, and undoes the XORs in reverse order. On a complete unpinned strict program, the cleared destination alone has a fibre of $2^s$ histories. Exactly $s$ additional bits are necessary and sufficient to identify the path when the program is known and recomputation is allowed. Retain the inputs and regenerate. Recomputing forward up to each required step also permits backward streaming with polynomial time. For an arbitrary restricted domain the information lower bound is $\lceil\log_2|D|\rceil$, attainable with a paid explicit enumeration. A support or parity update which discards information cannot be inverted for free.

## 4 · Next irreducible reduction

For each line length $n$, the exact number $R_n$ is computable, and the uniform constructive parity codec pays at most one extra bit. Is there a uniform polynomial-time encoding and decoding onto exactly $\{0,\ldots,R_n-1\}$ for every $n$? Last-pin labels overlap. Computing their union size does not give efficient ranking within that union. A separate question is whether the fixed-precision algorithm can have dependence $f(k)N^c$ for a constant $c$ independent of $k$. Neither issue is required for the current results.

The substantive change is the removal of saved choice identity. With no replay at all, timing of permitted observations and spatial reach can already determine whether the same receiver solves an elementary graph problem, carries a quadratic parity record or expresses a general circuit. This establishes a boundary of the declared Obelisk receiver. It gives no inference that every physical expression must perform a next interaction.
