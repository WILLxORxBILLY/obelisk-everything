# Equal visits with every named swap used once

[Four-item program](Sweep.obl) · [Replay and full certificate](check.py) · [Exact results](check.log)

**Result.** Grant the [proposed visible exchange](../../weight/README.md#when-the-bounds-are-attained-by-turns) between any flat and any curved record. A fixed order of **all 2,288 exchanges, once each**, repeated, gives exactly 1,144 visits to every record in 147 periods, for every starting record. Reversing the 32 adjacent interchanges in our certificate destroys this equality while preserving the entire period permutation and each actor's successful exchange counts in each direction. The certificate below gives the sharp distance from a particular unbalanced order under one round of disjoint adjacent interchanges.

This is a quotient experiment. Each visit counts the record before a command, including commands silent at that record. A cycle in the quotient alone supplies no hidden rank or new glide. With the archived conditional sign law at each observation, equal visible mass gives the 512-to-one raw ratio. The [rank replay](lift.log) supplies the separate argument for an added modular matching and a divisibility obstruction for single turns.

## Can symmetry choose the sweep?

In the [packet instance](../../intrinsic/packet/README.md) the 269 aligned copies and 17 mixed copies can each be permuted freely when identifiers are relabeled along with their probes. Write $G=S_{269}\times S_{17}$. Keep the three parity columns fixed. A connected unordered cross menu invariant under this subgroup joins every aligned flat to the same $p$ curved centers and every mixed flat to the same $q$ centers of its type. The two neighbor sets must cover all eight and intersect. Thus $p,q\ge1$ and $p+q\ge9$. The minimum is

$$
269p+17q\ge269+17\cdot8=405.
$$

Connect every aligned copy to one center, every mixed copy to all eight. This attains 405. In particular **no spanning tree of named exchanges is invariant even as a set**. If all parity translations must also preserve the menu, the only connected invariant menu is the complete bipartite one. Parity translations are an additional symmetry requirement.

A deterministic equivariant selector facing a curved start fixed by $G$ cannot even name the first cross actor. More generally, any relabeling fixing the initial controller seed also fixes the sequence it produces, by induction on ticks. A sequence using every flat name forces that stabilizer to be trivial. The seed orbit must therefore contain $269!\,17!$ possibilities. This bound is sharp for starting information once a reference order of the eight centers and a phase convention are available. Supply a linear order in each copy family and use one of the constructions below. The minimum fixed-width capacity for this seed is **1,837 bits**. It measures the cost of choosing names while respecting relabeling. Already ordered external identifiers can supply that information.

The [Blueprint](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d/1-obl-language/20261222-repo-obelisk-obl-foundations/obl-complete-edition/Blueprint.md#L362) explicitly gives the fixed-by-symmetry test and alternatives when it fails. [D7](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/text.md#L25-L40) and [F20](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F20/text.md#L8) separate permission, selection and order. [Framework step 97](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9e2ebc5e9f491490d55e74263c7b9d357b3c11b7/framework-20261223/CHAIN.md#L438-L448) studies permissions and totality for a particular view. [Algorithm rows on direction and the fork](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9ea0203c592980a6cfab96628d921b46f5e56571/algorithm-20261223/ALGORITHM.md#L1118-L1125) distinguish a symmetric fork from information that breaks the tie. A [unique first question](https://github.com/WILLxORxBILLY/obelisk-everything/blob/956705d5f8894425615271b28532d746f2d50a26/new/open-exploration-20261228/README.md#L1-L9) can follow from additional reporting obligations. No such obligation is imposed here.

## An order for the minimum connected invariant menu

For $m\ge d$, take flat records $f_0,\ldots,f_{m-1}$ and centers $c_0,\ldots,c_{d-1}$. Process centers in ascending order. At each, swap with all flats in the same ascending order. Each block takes the center to the first flat, moves every flat up one position and takes the last to the center. The whole sweep rotates the following list by $+d$ positions.

$$
(f_0,\ldots,f_{m-1},c_{d-1},\ldots,c_0).
$$

Indeed an initial flat that overflows exits at the center of block $m-1-i$, while $c_j$ finishes at $f_{d-1-j}$. Thus there are $\gcd(m,d)$ equal cycles. For the 17 mixed copies and eight centers this gives one 25-cycle. Append the 269 remaining leaf exchanges at a single center. Each inserts a new point into the current cycle. The result has one 294-cycle. Every command phase applies a permutation to this cycle's starting points, so every record is visited 405 times in 294 sweeps.

For the full $286$ by $8$ rectangle, this order has two 147-cycles. It gives **143 versus 2,145** visits to alternating curved centers within one orbit. Any full once-per-edge order is even, whereas one 294-cycle would be odd. The next construction attains equal visits at the command clock with only two boundary cycles.

## Complete menu and the 32-interchange certificate

Number all flats $0,\ldots,285$ and the centers $0,\ldots,7$. In pass $r=0,\ldots,7$, issue the swaps

$$
(f_i,c_{(i-r)\bmod8}),\qquad i=0,\ldots,285.
$$

This is one period, repeated. The direct permutation calculation in [check.py](check.py) gives two boundary cycles of 147. At each phase the occupants of one boundary cycle are the possible records for a run traversing that cycle. Hence the phase counts for one cycle equal the actual visit counts from any start on it. The other cycle is complementary. Their visit histograms are

| Order | Every flat | Even centers | Odd centers |
|---|---|---|---|
| Original, start at flat 0 | 1,144 | 1,151 | 1,137 |
| Original, start at flat 1 | 1,144 | 1,137 | 1,151 |
| Repaired, either orbit | 1,144 | 1,144 | 1,144 |

Use these triples $(b,r,s)$ in the displayed order, expanding each multiplicity before indexing.

| Triple | Multiplicity |
|---|---|
| $(6,0,7)$ | 3 |
| $(6,1,2)$ | 3 |
| $(6,2,3)$ | 2 |
| $(6,4,5)$ | 2 |
| $(6,4,7)$ | 2 |
| $(6,5,6)$ | 2 |
| $(7,0,7)$ | 1 |
| $(7,2,5)$ | 1 |

For entry $t=0,\ldots,15$, interchange commands $16t+b$ and $16t+b+1$ in **both** passes $r,s$. Each pair of commands has disjoint supports. Its order cannot change the endpoint or which direction each command actually moves a record. It can change the intermediate observation. The native table checks this local distinction on four items. The original unbalanced tape still has the right total curved fraction. Its eight unequal curved occupation counts rule out a conditionally fair sign law in a single cycle. Mixing the two starting orbits equally would hide that failure. The full test replays all 336,336 command ticks per orbit, checks equal period maps, each directed hit count and all visit counts.

## Why fewer such interchanges cannot work

The allowed repair is one simultaneous set of non-overlapping adjacent interchanges on the original cyclic list. An interchange across the seam is allowed. In that case take a common period cut outside all interchanged pairs and transport the orbits to that cut. There is no minimality claim for arbitrary rearrangements.

Color the occupied positions from the boundary orbit of flat 0 by $+1$, the others by $-1$. On each original command the two colors differ, and before command $i$ of pass $r$ the flat color is $a_i(-1)^r$. The finite calculation verifies both facts directly for all positions. Equivalently $a_i=(-1)^{\lfloor i/8\rfloor+p-[p=7]}$ for $p=i\bmod8$.

Let $z_{ir}$ indicate interchanging the command at $(i,r)$ with its successor, and $Z_i=\sum_r(-1)^r z_{ir}$. Delaying the flat exchange by one tick adds its pre-command color to its positive visit count. Advancing subtracts that color. Equal flat visits require $Z_i=Z_{i-1}$ for $i>0$ and $Z_0=-Z_{285}$ at the seam. Thus all $Z_i=0$. For each $i$, pair all its selected interchanges in opposite-parity passes.

For a pair let $\Delta_j$ be the change in positive visits at center $j$ and put
$$
J_j=(-1)^{j+1}\Delta_j,\qquad H=\sum_j J_j,\qquad M=\sum_j(-1)^j jJ_j\pmod 8.
$$
An interchange beginning at $(i,r)$ delays the first exchange and advances the second. For $i<285$ its two center contributions to $\Delta$ are $-a_i(-1)^r$ and $a_{i+1}(-1)^r$ at $i-r$ and $i+1-r$ modulo eight. For $i=285$ use the next pass's initial flat for the second term. Substitution over 286 gaps and 16 opposite-parity pass pairs per gap gives precisely
$$
(H,M)\in\{(4,0),(0,2),(0,6),(-4,0),(-4,2),(-4,6)\}.
$$
The log gives multiplicities. For the target all $J_j=7$, so $(H,M)=(56,4)$. Fourteen pairs would all have to contribute $(4,0)$. Fifteen pairs would use fourteen such pairs and a single zero-gain pair, giving moment 2 or 6. Neither achieves 4. At least sixteen pairs are necessary, and the displayed 32 interchanges attain the bound. A mixed-integer search suggested the certificate. No solver is used for verification.

## Exact raw realization with a stronger lift

[Rank replay](lift.py) · [Exact counts](lift.log). Use the [nine-bit padding](../../weight/native/README.md#a-conditional-reversible-extension-and-a-failed-control) on flats and the packed free $z$ signs followed by the three $c$ signs as rank on curved records. Keep this rank unchanged at idle steps. Give each swapped edge an integer $b_e$. When going from a flat to a curved record add $b_e$ modulo 512 to the rank. Subtract it in reverse. Every lifted exchange is an involution.

**Odd total suffices.** In each of the two visible tours, every actor moves the record exactly once. Consequently the return shifts the rank by $D=\sum_e\pm b_e$. For odd $\sum_e b_e$, $D$ is odd in either tour, so all 512 residues are visited before returning. Addition commutes with every intermediate rank translation. Thus at each fixed tick of the visible tour, all ranks occur exactly once over 512 repetitions. This covers every initial state and every rotation of the command tape.

A single distinguished edge with $b_e=1$ already works. A choice that respects both copy families assigns 1 to the edges joining **a mixed cover to the curved profile 000**, and 0 elsewhere. The [mixed-cover predicate](../../intrinsic/packet/README.md#what-was-counted) identifies exactly 17 such edges. The marked subset uses a chosen parity origin. The construction also chooses the order of rank bits and a cyclic arithmetic on them. These are supplied operations.

The net shifts in the two tours for this choice are $-1,+1$. On the command clock the full return takes $147\cdot 2288\cdot512=172{,}204{,}032$ ticks. Every visible record occurs 1,144 times at each rank. Each curved profile and rank together identify one sign word. Erasing the flat pads therefore gives **585,728** visits per flat and **1,144** per curved word. The 512-to-one ratio and fair sign marginal follow for every start without imposing an invariant distribution. This does not give fresh independent draws across time.

**Single F18 turns cannot implement this outcome on this tape.** The [connected-graph theorem](../rank/README.md#what-follows-from-f18-itself) for one fixed F18 actor per visible transposition implies that each closed visible return has displacement of order at most two. For an arbitrary reversible lift, let $L$ be the period in the rank fibre after one visible tour. To make all 512 completions of even one curved profile equally frequent requires $512\mid1144L$, hence $64\mid L$. This excludes both possible single-turn lengths. The modular matching above is a stronger operation. In the complete comparison on 150,528 independent items it could be implemented by a product of 512 disjoint transpositions per command. These intermediate steps need not project to visible permutations, and counting them as separate ticks changes the problem.

Run `python3 -I lift.py | diff -u lift.log -`. The checker traverses both visible tours and tests all 512 rank offsets by arithmetic, without materializing the large period.

### A lower bound for every periodic order of single F18 swaps

In the same one-turn model take *any* period of $p$ commands, all projecting to cross swaps, and let $L$ be the length of a visible cycle of the period permutation. A trajectory starting there returns to its raw state and phase after $2pL$ ticks, possibly earlier. Equal marginal mass on the 294 visible records and fair signs on the curved history require each specified curved rank at one profile to get $1/(294\cdot512)$ of all ticks. Hence
$$
150528\mid 2pL.
$$
For $p=2288$ the gcd with 150,528 is 16. This would require $9408\mid 2L$, impossible since $L\le294$. **No order issuing every actor once works for even one initial state** under these single-turn hypotheses. For success from every initial state, sum the divisibilities over all visible cycles to get $256\mid p$. Thus the visible permutation is even and its number $c$ of cycles is even, at least two.

If every edge occurs the same number $t$ of times then $p=2288t$ and $16\mid t$. These tests leave the relative frequencies of the erased flat ranks unrestricted.

## Native control and replay

The [program](Sweep.obl) uses four one-hot states under the [complete comparison](../../weight/twins/README.md). For each actor the activation is XOR of the two endpoint coordinates. Adding that bit to both implements its turn. The first two disjoint exchanges commute. A third connects them in a spanning tree. Repeating that same tree word four times from flat 0 gives visit counts $(3,3,3,3)$. Alternating it with its reverse gives $(2,0,10,0)$ over the same twelve ticks. Each tree edge is serviced once per sweep in both controls.

With the [pinned environment](../../Verification.md#reproduce), reuse the evaluator of [the first native study](../../native/replay.py). From this directory run

~~~bash
python3 -I check.py "$WORKDIR/verified" | diff -u check.log -
~~~

The stand-in evaluator accepted all 25 judgments and rejected the 25 individual reversals. Raw certification exited 2 at the [missing import](../../native/README.md#additional-raw-import-attempt-with-the-full-mathlib-cache). Lean checked the copy with just that unused import removed. The larger schedules are independent Python checks, not native proofs.
