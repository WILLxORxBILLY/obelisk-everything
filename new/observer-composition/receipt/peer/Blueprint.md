# 11 · Restoring a literal junction

[Explorer](visual/index.html) · [Proof components](lean/README.md) · [Port and resource ledger](ACCESS.md) · [Run the files](REPLAY.md) · [Native turns](native/turns) · [Original specification](peers/LITERAL.md)

**One parent packet of 68 bits suffices. Both children can be physically cleared, and the same packet recovers both again.** On the historical interpreter the faster 68-bit layout took 1,208,572 live or fixed F18 turns for Join and the same number for Split. A role-specific readout has to be available at the boundary. A turn cannot convert a profile into a port name.

## 1. A collision you can run

![Two routes](visual/geometry.svg)

With the common end visible only through the composite line, both routes give $E_{10,15}$. Actors 1 and 4 commute on their common guard. Their complete guarded translation and duration agree. The reversible experiment instead asks for the *two incoming values*. At the first possible split the answers already differ.

| Installed path | Dense left | Dense right | Dense parent | After eight further left joins by 4 |
|---|---:|---:|---:|---:|
| 10 → 11 → 15 | 356 | 390 | 11,089 | 44,022,719,825,636,581,393 |
| 10 → 14 → 15 | 358 | 486 | 11,090 | 44,022,719,825,636,581,394 |

Start with [the named ports](peers/Literal.obl), [the shape tests](evidence/triangles.json) and [the full physical run](evidence/whole.log). The first long parent is also in the [streamed run](evidence/live-dense.json). The two long traces use a legal **left fold**. Grouping two adjacent 4s as siblings fails. The separate [cold test](evidence/named-replay.json) also recovers two more balanced ten-leaf specimens, whose paths continue through 62, 63, 61, 57, 60, 59, 58 and 54. These are different fixtures.

* Both bracketings of 1,1,1 fail. The nearest sibling pair returns to its start. At 10, ((1 1) 4) fails despite distinct final ends, while (1 (1 4)) gives 664433. A final diagonal test alone would be wrong.
* Both bracketings of 1,4,1 are legal. Dense codes 664945 and 664434 split to (11089,518) and (356,12082). The outer ends, leaf order, duration and starting profile all agree.
* Empty starts 0–62 in Dense represent names 1–63. No empty may be a child. Numeric zero is both a successful empty Load at start 1 and an all-zero response field on failure. Validity stays separate. A repeated positive packet cannot join itself, since matching its two ends would contradict noncollapse. Two equal words in distinct banks are ordinary inputs. Physically aliasing the banks violates the interface.
* The sole-parent experiment supplies blank child banks. A successful Join clears precisely the two input banks. A successful Split clears the parent. A refusal holds the incoming packet or packets, leaves the empty destination blank and returns status zero. A malformed address is never treated as a legal empty.

## 2. Exactly which population is represented

Use the adjacent-pair alternating form $B$ on six bits. All nonzero vectors are installed **as named ports**. A positive leaf has endpoints $x,z$, $B(x,z)=1$, actor $x+z$. A pair of positive children must agree at the junction, have distinct outer endpoints and fit the horizon. There is no extra hit test on the outer ends of a composite. Trees are ordered. Execution order between disjoint operations and past identities of executors are outside the record. Split is recursive on both outputs.

At each length, count the off-diagonal entries by $t=B(x,z)$. Starting at $C_1=(0,1)$, set

$$
C_n(t)=\sum_{i=1}^{n-1}\sum_{u,v=0}^1
  \big(16-[u=v=0]-[u=0,v=t]-[u=t,v=0]\big)\ C_i(u)C_{n-i}(v).
$$

Two independent rows specify 16 ambient solutions for the middle. Remove $0,x,z$ exactly when they fit. For one fixed start there are 30 distinct nonzero non-hitting ends and 32 hitting ends. Thus

$$
M=63+63\sum_{n=1}^{10}(30 C_n(0)+32 C_n(1))
=288\,860\,735\,533\,098\,613\,311,\quad 2^{67}<M<2^{68}.
$$

[Full matrix check](triangles.py) evaluates all 63 by 63 cells at each depth from child products with the diagonal explicitly suppressed. It agrees with the [compressed recurrence](evidence/counts.csv). Induct on a demanded readout. A common packet must have the same kind, and at a terminal the same endpoints. At a pair, both child outputs must match and the induction recovers both subtrees. Hence even highly correlated supports require as many distinguishable packet values as the reachable trees. Conversely every tree in the recurrence is constructible by its two children, since all installed links exist, and the following codecs are injections. This proves exactness on the declared diagram. Merely preserving the exterior line would define a coarser task.

![Length and population](visual/growth.svg)

## 3. Three numbering schemes, one tree language

[Source](src/codec.rs) · [Pivot circuits](src/chart.rs) · [Gate generator](src/net.rs) · [Lean arithmetic](lean/Arithmetic.lean)

**Dense, 68 bits.** This is the [Observer ordering](peers/literal.py). At length $n$ let $S_n=30C_n(0)+32C_n(1)$ and $A_n=63+63\sum_{j<n,\ j\ge1}S_j$. Store $x-1$ for an empty. Otherwise store

$$
A_n+(x-1)S_n+30tC_n(0)+d_z C_n(t)+r .
$$

Here $d_z$ indexes the allowed end names and $0\le r<C_n(t)$. Length comparison, then six and five restoring quotient digits, recover these fields. Reject $c\ge M$. The empty row has artificial stride one and a dedicated end override. The circuit is total on all bit strings. Only a successful branch is interpreted.

**Root digit.** Group by $(i,u,v)$ in lexicographic order, omitting empty products. Let $L=C_i(u)$, $R=C_{n-i}(v)$, and $o$ be the size of all earlier blocks at $(n,t)$. If $d_y$ indexes the middle, then

$$
r=o+d_y LR+\ell R+r_R.
$$

Disjointness, completeness and the inverse follow from successive Euclidean division by $LR$ and $R$. This same proof works with the child radices interchanged when their digit positions are interchanged too. A valid block removes exactly the prohibited middle names. Thus the reconstructed child sizes and types are actual allowed instances. Applying the argument to each child proves noncollapse even at internal nodes hidden by later joins. This accounts for every tree once.

**Coordinates.** The first pivot is the lowest set bit of the paired row of $x$. Eliminate it from the paired row of $z$ for the second equation. The pivot may now precede the first. Delete pivot columns in descending index order. Rank a solution by subtracting the number of lower deleted holes from its compressed raw value. For inverse selection, insert the sorted holes as the running digit reaches them, restore zero columns in ascending index order and back-substitute the second row before the first. Independent elimination makes the free digits bijective. The [chart tests](src/chart.rs) compare all 3,906 endpoint pairs and 238,266 triples of distinct nonzero names against direct order checks.

**Stride, 68 bits.** Concatenate each fixed pair's length blocks locally. Write $h=\sum_{j=1}^{n-1}C_j(t)+r$. Its largest population is 74,666,645,798,952,208. Map $z=63$ to the vacated slot $x$ and leave other $z$ unchanged. With this replacement $z'$,

$$
p=62(x-1)+z'-1,\qquad D=67\cdot2^{50},\qquad c=pD+h .
$$

The inverse maps $z'=x$ back to 63. A valid $x=63$ never has $z'=63$. Reserve $3906D+x-1$ for the empty, reject the rest of the tail and every local gap. Only the upper 18 address bits enter the first division, by 67. Divide its quotient by 62 to recover the start and end slot. The first remainder supplies the high local bits. The other 50 bits pass through unchanged. The comparison for the local length handles coincident thresholds when $C_1(0)=0$.

This alignment is **sharp** among equal contiguous pair slots. Any pitch $d$ must satisfy $\max_t\sum C_j(t)\le d$ and $3906d+63\le2^{68}$. Dividing through by $2^{50}$ leaves exactly one integer, 67. No multiple of $2^{51}$ works. The proof is in `alignment` and `impossible51`. This argument concerns the equal-pitch layout only.

**Wide, 69 bits.** Store $x$ and $z$ explicitly above a 57-bit local ordinal. Accept the diagonal only for a nonzero name with zero ordinal, denoting an empty. Reject zero names and all excess local ranks. This additional bit buys cheaper arithmetic on the same literal population. It carries no unrestricted-tree mode.

In both local layouts put the **shorter child's** rank in the quotient position, using the left on ties. When $i>n-i$ use $r_R L+\ell$ inside the middle block. The decoder already knows $i$ and $n$, so this costs no marker. At ten leaves the shorter rank is below $2^{23}$, versus a possible 50-bit left rank in Dense. End names and actor bits use little-endian pins throughout. Schemes are separately compiled. Reinterpreting a packet between them is invalid.

## 4. Circuit construction and proof obligations

For each fixed $(n,t)$ there are at most 32 nonempty root blocks through length ten. Split maintains one active interval across all those lists. At each round every candidate nonsingleton supplies its middle offset under its own flag. XOR of the masked constants selects one bound. One comparison with the unchanged rank refines the active interval. Completed singleton intervals persist. Five such comparisons suffice because each surviving nonsingleton at least halves up to rounding. The interval invariant is “the true block lies in the flagged interval”. At equality choose the upper half. The final flags select offset, step, child radix, chart types and sizes. Inactive or impossible cases are suppressed by validity. Join selects constants directly from its two input sizes and endpoint readings. There are 290 feasible public root blocks across lengths and types.

Four restoring subtraction stages recover the middle digit. For the longer division, start with the prefix above the $w$ low bits, where $w=50$ or 23. That prefix is below the divisor $b$ because the quotient fits. With the next digit $a$ update the signed remainder by $2s+a-b$ for $s\ge0$, or $2s+a+b$ otherwise. Emit one if the new remainder is nonnegative. Adding $b$ to a negative representative makes this exactly ordinary division of the prefix. The invariant is $-b\le s<b$. Correct the final negative representative once. A 52-bit signed lane suffices for the at-most-50-bit divisors, including the shifted intermediate. The restoring shifts also fit, since $32S_n$, $16C_n(t)$ and eight times a child product fit 68 bits. The write-side accumulations are monotone and bounded by their final legal ranks. Fixed-width intermediate subtraction and the truncated high columns do not change the relevant low bits. The empty branch overrides unused arithmetic. Divisor zero in an inactive branch does not trap a Boolean circuit.

The code unrolls a public-size circuit using AND and XOR. Identical subexpressions share wires, unused high columns are eliminated and final payloads are masked on rejection. It neither enumerates trees nor stores an incoming rank interval per history. For fixed six-dimensional geometry and horizon $H$, address width $W=O(H)$ by the Catalan upper bound. There are $O(H^2)$ blocks. A straightforward compiler uses $O(H^2 W\log(H+1)+W^2)$ elementary gates including flags, grouped constant selection, comparisons and ordinary multiplication/division. Precomputation by schoolbook arithmetic takes $O(H^2 W^2)$ bit operations plus polynomial indexing. Physical lowering has constant turns per gate and linear direct workspace. Even restoring adjacent routing is polynomial by the quadratic bound in gate count. This is polynomial in the **horizon**, not its binary encoding length. [The access ledger](ACCESS.md) covers physical access. The emitted Rust generator is specialized to ten and uses `u128` for public constants. Dense extends by increasing widths. For larger horizons a local layout must recompute its pitch or fall back to Dense. No general ten-call pitch assumption enters the proof.

## 5. Exact physical exchange

Write $J(A,B)$ for the masked Join payload and $S(P)$ for the masked Split payload. Apply the two shears

$$
 P\gets P\oplus J(A,B), \qquad (A,B)\gets (A,B)\oplus S(P).
$$

Each is an involution on the whole data cube. Use the displayed order for Join and the opposite order for Split. A legal input makes the second XOR clear the submitted data by the inverse proof. On refusal, $S(0)=(0,0)$ and $J(0,0)=0$ make the second shear harmless on the declared blank destination. These equations permit a completely fixed schedule. No split position, path, witness, duration, previous cut or control history is read. A single clean status is toggled only by the *first* oracle. It can be observed separately. The raw data shears are inverse permutations. Each full instruction including status has its literal inverse by reverse issue. Calling the opposite command with a **new blank status** is a different interface. In particular, a malformed request can leave a noncanonical held packet and should be undone by reversing its actual command. Load and Open retain their inputs, toggle their outputs and can erase the readout by reissue with those inputs present.

[The compiler](machine.py) parses the emitted source. It recognizes $x\oplus y\oplus xy$ as OR, prunes unused gates and assigns prepared fresh rails in dependency order. For every fresh assignment the loaded selector addresses are real, distinct from the recipient, and have values 1 or 2. [Observer's peak-three words](peers/B29) produce the intended rail from 1, as checked on every local input by [Lean](lean/Rails.lean). A controlled addition handles an arbitrary response target. Run the fresh computation backwards after transfer. The controls are unchanged and every reversed target is on its specified image. Induction over the definitions, then over the two oracles, proves the physical computation including restoration. Reversing an initialization word on an arbitrary dirty target has no such guarantee. [Full turn costs and access proof](ACCESS.md) specify the wiring, slots and scheduling assumptions.

![Machine comparison](visual/machine.svg)

## 6. Why two simultaneous values fail on legal histories

Measure the greatest number of different values of **one slot at one step across permitted runs**. The input rails have fixed binary encodings. The schedule and addresses are fixed. A recipient update is injective at each fixed selector. At peak two, choose stage-specific binary encodings. Each fixed-selector partial injection extends to a permutation of two points, a translation by a constant depending on that selector bit. Therefore the new bit equals the old bit XOR an affine function of one selector. By induction every direct binary readout is affine on the reached support. This extension needs no independent input cube.

**Four accepted joins.** Fix middle 11. Vary the start between 10 and 2 and the end between 15 and 9. The two left packets 356 and 100 and the two right packets 390 and 387 each occur twice. The parent rows 11089, 11553, 3665 and 3617 XOR to 1536. That is impossible under an affine map. The three-to-one refusal rectangle using ends 10 and 15 also prevents an arbitrary relabeling with a success flag.

**Successful Split alone, any common deterministic labeling.** For a fixed hitting pair let $D_H$ denote the dimension of the span of differences among codes for all positive trees through $H$. At two leaves, one leaf plus 16 pairs forces dimension at least five. At a larger horizon pick a middle hitting both ends, for example their XOR. Vary every left tree through $H-1$ against the fixed right leaf. Then reverse roles. Both families consist entirely of legal parents. The linear parts of the affine child readouts send the parent difference space onto subspaces containing the entire left difference space times zero and zero times the right difference space. These subspaces form a direct sum. Thus the minimum across hitting pairs satisfies

$$D_H\ge2D_{H-1}\ge5\cdot2^{H-2}.$$

At ten, **at least 1,280 bits** would be necessary at peak two even if refusals were removed. There is no claim of sufficiency at that width. This uses separate exact child outputs on which recursive Split remains available. It does not require joining two children of length nine. The binary obstruction applies to clean reversible Join by inversion on a fixed successful image. Extra source-dependent routing, an external joint decoder or side information would alter the statement. [Width.lean](lean/Width.lean) proves the counting implication on the recursive arm hypotheses. [Peak.lean](lean/Peak.lean) checks the rectangle independently. Hence three is **exact at 68** on initialized packet rails.

## 7. Which distinctions actually survive

With two unordered arms $E_{jx},E_{jy}$ and $x\ne y$, endpoint probes at $q$ give $u,v$. The identity $[j=q]=uv$ follows by intersection. On the full [Origin 26](peers/O26) four-row support, disagreement $u\oplus v=1$ forces the negative answer. Agreement leaves 00 and 11, so the verdict is free. [Live.obl](peers/Live.obl) exercises the December 21 TwoBits/Force mechanism. The never-attained cell cannot be treated as a witnessed conclusion. No weights, selector or choice of future action follow from this calculation.

A direct example of [Observer 27](peers/B27) is the uniform 16-middle fibre at (10,15). Four free coordinate bits separate the names. Their centered columns span four dimensions, so the count $1+\mathrm{tr}(\Sigma^+\Sigma_Z)$ at the identity cut is only five. Exact saturation at 16 requires the span of all 15 centered cell contrasts. A panel of all endpoint-incidence indicators of one retained arm provides it. In general the covariance expression equals $1+\mathrm{tr}(P_H P_L)$, where $H$ is the centered panel span and $L$ the centered cut span, under the same full-support population. Equality with the cell count requires $L\subseteq H$. Neither the trace nor packet cardinality proves availability of that panel. The reversible tree diagram here supplies separation by recursive reports and the constructions supply common codes. Claiming that least forced and greatest permitted identifications coincide on a larger installation diagram would require the extra joint saturation test of Observer 27.

[Origin 24](peers/O24) shows the danger of losing the connecting arms. A marked line with a public head can test the feasible tails reachable by future right commands, leaving all unreachable ones together. [Bypass.obl](peers/Bypass.obl) consumes the shared contact along a permitted shortcut and strands the ambiguity. For unmarked arms a reversed pair can survive every test if all available departures return to the tail, as in [Trap.obl](peers/Trap.obl). Origin 25's divisor descent concerns repeated equal blocks and unbounded reuse. The finite tree encoder needs no infinite-history principle. It stores the actual cut recursively because these operations demand it. It stores neither a hidden executor identity nor the chronology of constructing disjoint children. Dropping Split changes that demand. Dropping the packet and keeping the outer line loses the junction even with unlimited computation.

The [56-bit chronological exchange and 57-bit trajectory precedent](peers/B28) operate on other populations and commands. Here the additional bit in Wide buys endpoint access on exactly the same population as Stride. The 69-bit unrestricted pointed tree of Report 10 allows different trees. None of the three layouts in this report accepts those extra collapses.

