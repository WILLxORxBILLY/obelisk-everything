# Disclosed turns, selected histories and the price of one hit

[Report 13](REPORT.md) · [Lean](Ports.lean) · [Dependency reports](Ports.log) · [Independent executable checks](ports.py) · [Exact data](ports.json) · [Replay log](ports.log)

## 1. A support condition with no supplied classes

Here is a search theorem in the programming model suggested by [Blueprint 12](https://github.com/WILLxORxBILLY/obelisk-everything/tree/ae659876a92f942581d010b879958375b08ca7ce/new/blueprint-contact). The original fixed words and physical service are Blueprint's. The search by affine splitting, its success bound and the compiler obstruction below are new deductions in this study.

* Inputs are $n$ raw bits. Supply the binary coordinates and alternating bilinear comparison $B$ of the profile space. Each initial slot is a disclosed affine map of the bits with at most two values. Constants, repeated controls and complementing an input are allowed. Every profile sum and every turn $T_a y=y+B(a,y)a$ has fixed addresses. The program can keep old versions. A miss costs an instruction. Record each declared hit $B(a,y)$ on the **actual pre-turn operands**, including misses. An arbitrary passive comparison of two variable profiles is a different operation.
* Acceptance is a conjunction of disclosed affine equations on raw bits, profile coordinates at specified cuts and these hit receipts. A single requested hit suffices for the lower results. Any nonlinear final computation, control, receiver, verifier or initialization has to be implemented and charged inside the program to use this theorem. The schedule and equations are explicit in total bit length $H$, with $n$ at most polynomial in $H$. A uniform reduction to this model must construct all of them in polynomial time.
* For a set $U$ of tapes, its **peak** is the largest number of distinct values of one profile slot at one fixed cut over $U$. Include all intermediate steps and the initial state. Values in different slots or cuts need not use the same two profiles. Call a subset of successful tapes with peak at most two a class. Overlaps are allowed. No chart, membership test, selector or sample from such a class is supplied.

**Theorem.** For every $d\ge0$ one deterministic inspection visits at most $(4^{d+1}-1)/3$ affine cells, with polynomial work per cell. It returns an explicit disjoint union of affine sets consisting of verified successes, a count of these and a witness if nonempty. For **each** class the fraction of all tapes belonging to it and missed by this inspection is at most $(3/4)^d$.

Thus even one unknown class of inverse-polynomial mass suffices for uniform search with a known inverse-polynomial lower bound. For a half-dense successful set with peak two, choose $d=3$ and inspect at most 85 nodes. If $K$ classes suffice to cover all successes, the count divided by $2^n$ approximates the true fraction from below within $K(3/4)^d$. The same guarantee holds on **every** nonempty affine input restriction, relative to its own size, since intersecting a class cannot increase its peak. Empty successful sets are allowed. For polynomial $K$ and inverse-polynomial precision the whole calculation is polynomial, with no exclusion or counting oracle.

### Proof and implementation

Within an affine cell use a base point and a linearly independent list of directions. Starting from the disclosed input, scan the instructions, maintaining the exact affine map for every slot over this cell. A binary instruction sees a joint affine image of size one, two or four because each input has at most two values. Compute the image from the base and the span of its direction differences. At most four different input pairs need evaluation.

If the result has at most two values it is again affine. This is immediate for sums. For a turn on at most two pairs every table on that affine set is affine. On four pairs, both actor and recipient have two values and all pairs occur. A fixed actor acts injectively since its turn is an involution. Both rows must therefore permute the same two outputs. In binary codes the new value is the recipient bit plus a function of one actor bit, hence affine. A hit bit also stays affine. Choose a linear functional equal to one on all nonzero values of the actor. There are at most two, linearly independent when distinct. Applying this functional to the XOR of old and new recipient gives precisely the hit, including the zero actor case. [IssuedPorts.rectangle](Ports.lean) checks the four-pair parity for the movement receipt directly using involutivity. The algebra above identifies movement with a hit.

If no violation occurs, solve the acceptance equations by Gaussian elimination. On consistency the solution is one affine set, giving a point and its cardinality by nullity. Use the first available pivot in fixed order and put all free coordinates at zero. Re-evaluate a returned tape on the original disclosure. If a violation first occurs, there must be four input pairs giving at least three output profiles. Partition the cell by the four pairs. These are equal-size affine subcells of codimension two in their parent. Inspect **all four** recursively, restarting the scan on their restricted inputs. At depth $d$ leave violating cells unresolved. A failed cell is never presumed empty.

Fix a class only for the analysis. At least one child of each violating cell has no member of this class. Otherwise the offending slot already has three values on the class. So at most $3^d$ unresolved cells of relative size $4^{-d}$ can meet it. This proves the bound. [IssuedPorts.residual and positive](Ports.lean) check the recurrence and the depth-three comparison. Different classes may avoid different children. The algorithm does not infer which children they avoid.

For a concrete cost, let $b$ be profile dimension, $s$ initial slots, $L$ instructions and $e$ equations. Use at most $(s+L)b(n+1)$ bits for affine profile tables plus $L(n+1)$ hit bits, the original equations, cell basis and elimination work. With the tables stored as base and direction samples, image generation and computing new samples cost $O((n+1)b^2)$ bit operations per instruction using direct matrix comparison. Form each affine equation by XORing the referenced samples. A loose per-node bound is
$$
 O\big((s+L)(n+1)b^2+(n+1)H+(e+n+1)(n+1)^2+b(n+1)^3\big)
$$
on indexed bits, before logarithmic indexing overhead. This includes solving the acceptance system and permits elimination for each projected bit at a split. Samples on basis points are used only after the image test, which proves they interpolate the actual wire on the entire cell. [ports.py](ports.py) implements the turn and single-hit case. Its finite truth-table audit is separate from the extractor.

### Consequence for Report 12

Use a disclosed predicate $F$ marking all leaks, with sufficiently small total marked mass as in [C2–C3](../repair/CAPACITY.md). Suppose its acceptance is implemented as above with a known polynomial bound $K$ on the number of successful classes. At each prefix take the exact resolved fraction $p'$ with $K(3/4)^d\le1/(2D)$, choosing $d$ by integer comparison. Round $Dp'$ to a nearest integer, ties downward. This gives the required error at most one unit from $Dp$. At leaves evaluate $F$ directly. C3's depth cushion and complementary free slots then give conservative capacities and an involution whenever the root bound holds. This uses polynomial time in $H,D,K$ and does not test membership in a hidden class.

There is also a version without access to the true colour. For fixed $a=m+1,q$ suppose each predicate $[g(x)=j]$ on the **actual** printed solver circuit has such a representation and bound. Use C3's $D_0=8aq$ to mark all classes of colours whose root estimate is at most two. Sum their resolved fractions at each prefix, using depth with $aK(3/4)^d\le1/(2D)$. The labels are disjoint, even if the witnessing classes overlap internally. The same rounding applies. For sufficiently large inputs the true leak class is included and the root capacity fits by C3. Unrolling a solver uses its actual clock and literal inputs. No premise about the distribution of answers to illegal calls enters here. $D_m$ by itself supplies no such compilation in this argument.

## 2. A sharp threshold for the interface

### Three values suffice for arbitrary dense search

Use two adjacent hyperbolic pairs with little-endian basis bits. A Boolean wire is profile 1 for false and 2 for true. Supply fixed actors 3, 5 and 8. As in [Rails.lean, lines 7–45](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ae659876a92f942581d010b879958375b08ca7ce/new/blueprint-contact/lean/Rails.lean#L7-L45), each letter in a word turns the same recipient, initially 1. Letters $x,y$ select the corresponding live wire. Digits denote the fixed actors.

| Operation | Actor sequence | Turns | Largest number of values of this slot at a cut |
|---|---|---:|---:|
| NOT | x35x5x | 6 | 2 |
| AND | 3x5y585x5y385 | 13 | 3 |

The word bodies, reverse words and widths are independently checked in [Lean](Ports.lean) and [Python](ports.py). For a Boolean enable circuit on $n$ bits with $A$ AND and $T$ NOT gates, allocate each gate one fresh destination. Preserve all controls. Turn a separate profile 1 twice by the enable signal. The **first** movement is the answer. The second returns the probe. Reverse all gate words in reverse gate order. Every slot is now restored and the recorded first hit remains available. A user requiring the old and new probe contents to be compared must retain them or compute the hit at that cut. There is no answer in the restored probe alone.

An explicit layout has $M=n+A+T+6$ slots including two constants, three actors and the probe, and $L=2(13A+6T)+2$ turns. Store $4M$ profile bits, $2L\lceil\log_2 M\rceil$ bits of address ROM, $\lceil\log_2(L+1)\rceil$ position bits and one answer bit. Allow a further position field for the probe index and self-delimiting dimensions. Initialization sets constants and blanks and writes each input as its signal by the stated bit convention. The comparison form is fixed. The ROM is built by copying input wire indices into the fixed words and reversing the list. No writable slot is selected by data. If using an immutable version for every update, allow $L$ additional profile slots and adjust reference widths. If all hits are kept, charge $L$ bits instead of one. These are direct schedules on binary-profile rails. Expanding every seed as a separate native case would take exponential space.

Thus deterministic extraction at half density for peak at most three, even with full cleanup and a single requested hit, implies general [dense search $S$](../guard/ONE.md). Conversely uniformly simulate the explicit schedules and acceptance on a Boolean circuit and apply $S$. This is an equivalence of tasks, with no assertion of a separation. The model's fixed commands still need an issuer.

### Why inspecting a few tapes is insufficient

On NAND the first four AND turns take the destination on $00,01,10,11$ to $7,6,6,5$. The fourth case alone introduces the third value. All cuts over the three successes have peak at most two. Testing the origin and the two basis tapes would incorrectly extrapolate constant success to the missing corner. Our image check splits first.

For a larger example conjoin the NANDs of $x_0$ with every other bit. On the $2^{n-1}+1$ successes every NAND accepts, so every such intermediate has peak at most two there. The combining ANDs have fixed operands on these tapes. This family has an easy separate solution. At $n=128$ the actual inspection at depth one resolves $2^{127}$ successes without expanding the cube. A single inspection of a solved part does not certify that all remaining tapes fail.

### Exponential obstruction even to syntax-aware recompilation

Let $x,y$ be $n$ bits each and require $z=x\cdot y$ over the binary field. Accept exactly these original tapes. A circuit of linear gate count suffices. The set has $2^{2n}$ members. **Every** schedule of §1 computing this exact predicate needs at least
$$
 \left\lceil\frac14(4/3)^{\lfloor(n-1)/2\rfloor}\right\rceil
$$
classes of peak at most two to cover its successes, irrespective of program size.

Indeed an affine subspace inside this graph projects injectively to $(x,y)$, and $x\cdot y$ is affine on that projection. Its second differences vanish there. The direction space is therefore isotropic for the nondegenerate form $u_x\cdot v_y+v_x\cdot u_y$. It is contained in its orthogonal complement, so has dimension at most $n$. Every solved leaf of §1 contributes at most $2^n$ successes. At depth $d=\lfloor(n-1)/2\rfloor$ there are at most $4^d$ such leaves, covering at most half the successful tapes. The remaining relative mass is at least $1/4$. Apply §1 and sum over classes. [IssuedPorts.cover](Ports.lean) checks the last counting inequality.

In particular for a polynomial-bit disclosure a uniform polynomial-size compiler preserving this full support cannot guarantee polynomially many such classes. The argument permits arbitrary changes of gate structure. The input bits and accepted set remain fixed. A nonlinear recoding outside the schedule, extra nondeterministic input coordinates or a route required to find just one witness has a different contract. This very example admits the all-zero witness. In the original full-cube problem the bit $z$ itself can be formed with $n$ shared products and affine postprocessing. Over all $x,y$ its sign matrix has orthogonal rows by character cancellation, hence full real rank $2^n$. Neither that rank nor the class bound rules out witness extraction, or gives a general shared-product lower bound.

No single inverse-polynomial class exists here either. Its mass is at most $2^{2d-n-1}+(3/4)^d$ by summing the solved leaves and the remaining mass. Take $d=\lfloor n/3\rfloor$. Both terms are exponentially small. The same reasoning holds on a partial schedule whose successes all belong to the graph.

### Put the obstruction on the actual exclusions

In [Report 12 G1](../repair/GRID.md) take $k=2n+1$, arity $N=k^2$, field size four for binary exclusion and $h=2\lfloor(N-k-2)/2\rfloor$ prefix bits. Use the predicate
$$
 B(w,x,y,z)=[w=0^{h-k}]\,[z=x\cdot y].
$$
The disclosed source emits one exactly when this predicate holds and the remaining $N-h$ suffix bits are all zero. The G1 two-tape wrapper makes its leak predicate exactly $B$. A hypothesized binary solver suffices to extend the wrapper off this family. The two-tape test on the family needs no solver. There are $2^{2n}<2^k$ exceptional tapes. Gate count is $O(N+n)$ by a linear XOR bank and literal checks. The [serialization](../exclusion/PROMISES.md#32-uniform-circuits-and-serialization) costs $O(N\log N)$ bits. Rounding $h$ down to the corresponding field width and using colours zero and one extends the example to fixed $m$.

A support-preserving implementation of this **exact** leak predicate by a polynomial cover as in §1 would give such a cover on fixing $w=0$, a contradiction. Yet all leaks already lie in the leading-zero slice. A conservative mark may accept that entire slice and ignore the dot product. The counterexample distinguishes exact simulation from sufficient upper capacities.

## 3. Cross-checks on access and literal execution

### What the executable port does

Blueprint 12 [Bridge.criterion](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ae659876a92f942581d010b879958375b08ca7ce/new/blueprint-contact/lean/Bridge.lean#L14-L58) takes a typed tree, the three displayed comparison rules and a six-bit start. Literal validity is equivalent to the successive leaf hits. With an alternating bilinear form and leaf actors $a_i$ these read $B(s,a_i)=1+B(\sum_{j<i}a_j,a_i)$. The names must be installed. The [typed tree](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ae659876a92f942581d010b879958375b08ca7ce/new/blueprint-contact/REPORT-12.md#L96-L114) $((1,2),(1,15))$ needs both $B(s,1)=1$ and $B(s+3,1)=1$, impossible under standard adjacent pairing. Our independent enumeration confirms 560 cherries with 16 starts each and 6,720 / 120,960 / 6,720 typed four-leaf trees admitting respectively 0 / 4 / 8 starts. Separate standard banks for pair $(1,2)$ admit starts $2+4i$ for $0\le i<16$. Affine conditions on these starts reduce to elimination. A separately specified half-dense Boolean guard on the free bits already carries all of $S$ using $\lceil n/4\rceil$ such banks. Ignore at most three spare bits. No such guard comes from the bridge itself.

[Echo.complete](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ae659876a92f942581d010b879958375b08ca7ce/new/blueprint-contact/lean/Echo.lean#L61-L121) assumes a hitting neighbour and establishes a change on the indicated strobe, restoration and a bypass comparison. [Our independent check](ports.py) tests all 4,032 choices of nonzero site, hitting neighbour and strobe in the standard chart. The [private-data operation](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ae659876a92f942581d010b879958375b08ca7ce/new/blueprint-contact/echo.py#L16-L65) is a separate conditional XOR of supplied private bits. Packet 11,089 opens site 15. Swapping its local data flips the answer. The [source ledger](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ae659876a92f942581d010b879958375b08ca7ce/new/blueprint-contact/ACCESS.md#L52-L58) charges 420,025 turns and 2,965 sums including setup. Private bits, work, two Open passes, dispatch and wiring remain necessary inputs to this implementation. We checked the six-turn identities only. [Contact.obstruction](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ae659876a92f942581d010b879958375b08ca7ce/new/blueprint-contact/lean/Rails.lean#L114-L151) precludes a dynamic line endpoint in the specified fixed syntax.

### What the 32 words buy

The [language comparison at 8204ef355](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8204ef355c01dd855ddbfafc664d49d472e13877/obl-20261223/WORDS.md) juxtaposes three versions. The register cost column is distinct from a bit-time estimate.

| Words in dictionary order | Limit relevant here |
|---|---|
| model, port, line, case, word | Scope, incidence, aligned order and signed operations. Enumerating cases or changing their order can carry information. |
| bit, read, compare, other, change, branch | Use supplied constants and reads. XOR and product have different formation prices. A branch needs a control. |
| turn, braid, produce, witness, compose, compile, enact | Keep operands and junction explicit. The witness token tests lines. A quotient compiler takes view and transition data. Neither chooses a raw seed. |
| covers, force, switch, perp, cancel, derive, reuse, reversible | Finite judgments and synthesis use explicit rows and actions. A switch or exact decoder is not supplied for a succinct fibre at unit cost. |
| build, encode, decide, perp_inf | Shared formation cost, width and free final decoding differ from a uniform clock on serialized inputs. |
| prove, refute | Failure to find a witness before timeout proves neither verdict. |

[Rust eval_force](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8204ef355c01dd855ddbfafc664d49d472e13877/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/dictionary.rs#L964-L1028) scans matching rows in order, keeping least witnesses. No matches gives Infeasible. One supported value gives ForcedFalse or ForcedTrue. Both give Free. The [engine](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8204ef355c01dd855ddbfafc664d49d472e13877/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/engine.rs#L2160-L2181) tests either fixed value in the three-argument judgment or the specified fourth argument. An unresolved tail in §1 can still contain a counterexample to a proposed Force verdict.

[F20](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8204ef355c01dd855ddbfafc664d49d472e13877/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F20/text.md) retains an enacted sequence and leaves permission and selection open. Origin [Occurrence.no_current_witness](https://github.com/WILLxORxBILLY/obelisk-everything/blob/abee4abf4163173bb34f3970cf8d37a7c98df32e/new/relational-origin/Occurrence.lean#L55) separates a repeated effective turn from the identical final target without those calls. Our restored probe has the same property. In [Origin 37](https://github.com/WILLxORxBILLY/obelisk-everything/blob/abee4abf4163173bb34f3970cf8d37a7c98df32e/new/relational-origin/REPORT-37.md) third calls $(0,1)$ and $(3,1)$ have equal profile receipts but different operand identities. [Erasure.lean](https://github.com/WILLxORxBILLY/obelisk-everything/blob/abee4abf4163173bb34f3970cf8d37a7c98df32e/new/relational-origin/enact/Erasure.lean#L5-L59) proves identical scan states from equal inputs and common initialization and lifts paths assuming every base step can be realized from every corresponding extended state. The path lift uses mathematical choice. It supplies no efficient procedure to issue a particular history.
