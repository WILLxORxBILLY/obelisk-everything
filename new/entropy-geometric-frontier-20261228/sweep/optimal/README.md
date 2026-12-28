# A shortest repeated cross-swap word

[Command list](commands.txt) · [Independent replay](check.py) · [Replay results](check.log) · [Construction](build.py) · [Construction checks](build.log) · [Half-word data](flat.txt)

**Theorem.** In the model below the least period of a repeated actor list giving every original raw path positive time frequency from **every** start is **4,096 commands**. At this minimum the desired exact frequencies can also be attained. The supplied list visits each flat word 4,096 times and each curved sign word eight times in a return of 1,204,224 ticks. The ratio is 512. All frequencies are derived by counting ticks of one orbit, with no randomness or geometric equation used.

### Model and scope

Use the [294 visible records](../../intrinsic/packet/README.md) with one fibre of size 512 over each, including the [additional flat memory](../../weight/native/README.md#a-conditional-reversible-extension-and-a-failed-control). At an early profile, a rank represents the six free $z$ signs followed by the three $c$ signs. Together with that profile it specifies a unique signed word. Report every flat rank as the same empty word of that flat. There are 286 original flat words and 4,096 original curved words.

Each command is a fixed [F18 turn](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md), legal on the entire extended set and inducing one visible flat-to-curved transposition. Distinct commands can induce the same visible swap. The controller repeats a predetermined nonempty list, independent of its initial phase and the state. Count the state immediately before **every** command, including a silent one. The period being minimized is the length of the command list. Program description length, the number of distinct actors, the size of the reachable set and the time for a whole orbit to return are different quantities.

This is a conditional construction. The legal swaps, the padded memory, their comparison table and the schedule are supplied. An all-start requirement is imposed. No claim is made that the packet counters select these interactions or that the full padded state is uniformly sampled.

## Why no shorter list can work

Let $T$ be the list length. Its visible product is a permutation $P$. Positive coverage from every start requires the visible swap graph to be connected. The [single-turn theorem](../rank/README.md#normal-form-when-all-completions-communicate) then applies. Indeed full coverage along even one trajectory together with the tree paths reaches the full extended state space under the menu. That trajectory visits all 512 ranks of one curved record. A path of bijections takes those to all ranks of any other record.

Consider one cycle $J$ of $P$ with length $l$. Over $l$ repetitions of the list every starting record in $J$ returns, and its rank is translated by the XOR of the shifts it encountered. The total shift is the same from every point on the cycle because the periods are cyclically reordered. Thus it takes at most $2l$ periods to return exactly.

Fix a position in the command list. Starting from one record of $J$, the $l$ occurrences of this position over those periods see as inputs the prefix images of the members of $J$, each once. Over all cycles these images partition the 294 records. Exactly one occurrence is an arrival at the curved end, since the letter has just one flat endpoint. Thus the total number of curved arrivals over these separate $l$-period tests, summed over cycles, is $T$.

Each cycle needs at least 4,096 curved arrivals over its full return. A curved rank can only be entered through its flat endpoint, and every silent step fixes the raw state. Count cyclically so an initially occupied block also has an arrival. Hence $T\ge 2048$ times the number of cycles. If there is only one cycle, both endpoints appear once at every command position over the 294 periods. Their identical translations cancel. The return takes just 294 periods, giving $T\ge4096$ in this case too.

**Rigidity at the exact target.** A one-cycle product would have odd sign, impossible with 4,096 transpositions. There must be two cycles, both with nonzero rank shift and exactly one arrival per curved word over the full return. For equal flat-to-word ratio 512 and equal curved word frequencies, the number of visits per curved word in a return of $2l$ periods is
$$
\frac{2l\cdot4096}{294\cdot512}=\frac{8l}{147}.
$$
Integrality forces both cycles to have length 147. Each curved rank occurs in one block of eight consecutive ticks. Every command position gives a curved arrival for some start, so the next command touching its curved endpoint is exactly eight ticks later. The curved endpoint sequence must repeat one ordering of the eight records. This explains the form of the construction.

## Building a list at equality

Number the flats 0 through 285 in any fixed order, for example the indexed copies of $012$ then $015$. Number curved profiles 286 through 293 by treating the three parity bits as a little-endian integer. A row $(i,v,d)$ of [commands.txt](commands.txt) exchanges $i$ and $v$, adding $d$ by bitwise XOR to the rank on either crossing. It fixes the other records and their ranks. In the [312-dimensional comparison](../rank/README.md#normal-form-when-all-completions-communicate) this is a single turn by $r_i+r_v+\sum_j d_jp_j$. The list has 1,359 visible edges and 4,000 distinct actors.

### Two half-words and two colors

In the first 2,048 slots, slot $t$ touches curved vertex $286+(t\bmod 8)$ and flat $f_t$ from [flat.txt](flat.txt). The table is a finite witness found by search. It is the eleventh successive batch of 2,048 calls to Python 3.12.14 `randrange(286)` from one `random.Random(40057)` stream. The table alone suffices for all checks and for execution.

Let $A$ be the first half's visible product in forward order. It has cycles of lengths 196 and 98. Color each cycle alternately 0 and 1 starting at its smallest index. Each starting point carries its color along the swaps. At the end of the half all positions have the opposite color. Flats 127 and 168 have the same starting color, belong to different cycles, and are occupied for 306 ticks each by color 1, before commands. These facts are checked by [build.py](build.py).

In the second half use the same list with those two flat names interchanged by $s$. Thus the full product is
$$
P=sAsA=s(AsA^{-1})A^2.
$$
The two transpositions merge the two same-color cycle pairs of $A^2$, giving two 147-cycles, one for each color. At corresponding phases of the halves, colors are opposite after relabeling by $s$. At every unswapped position the color-1 count is exactly 2,048. At the two swapped flats the equality of the half-word counts yields the same result. Following any start around its 147 periods samples at each slot exactly the tokens of its color. Every record therefore occurs 2,048 times per visible lap.

### The nine rank bits

Use a reference token on every visible vertex. Specify the desired low byte $h_t$ immediately **after** the crossing into the curve at slot $t$. In each half start with $h_t=\lfloor t/8\rfloor$ using the local slot number and exchange entries 563 and 571. The two slots touch the same curve. For each curve the bytes in a half run through all 256 values, and the second half repeats the same target bytes.

Initialize each flat byte $q_i$ to zero and each curve to its last target byte, using cyclic indices. At a slot with flat $i$, the incoming curved byte is $h_{t-8}$. Choose the low-byte translation $q_i\oplus h_t$. The outgoing curved byte is then $h_t$, and the new flat byte is
$$
q_i\gets q_i\oplus h_t\oplus h_{t-8}.
$$
The changes over both halves cancel on each untouched flat name. For the two interchanged flats cancellation requires equality of their first-half accumulated changes. Their XOR is one before exchanging entries 563 and 571 and zero after. This is checked exactly. All reference low bytes return after one list, as a configuration indexed by positions.

In the two matching slots of opposite halves each entering color is the complement of the other. A color therefore contributes each of the 256 bytes once per curved profile over its visible lap. Any other initial byte differs from its reference token by a constant XOR, since crossing adds the same shift. The same coverage holds.

Toggle the ninth translation bit only in slot zero of the first half. The endpoints carry opposite colors there. Consequently each color crosses that slot actively exactly once per 147 periods. A second lap supplies the complementary ninth bit for every sampled byte. Each curved rank is entered once per 294 periods and remains for eight ticks. Every flat has twice its visible-lap count, or 4,096 ticks. The ninth bit is the negative sign of $c_2$. Thus a shift of 147 periods preserves the visible record and flips the hidden $c$ parity whenever curved.

## Replay and limits

From this directory `python3 -I build.py` reconstructs `commands.txt`, and `python3 -I check.py` reads only that file. The latter independently computes the visible return and rank offsets from all 294 positions. It simulates every tick from representatives 0 and 3 of the two cycles, with initial rank zero. Every other phase-zero start in a cycle is a whole-period rotation of its representative trajectory followed by a constant XOR of rank. This merely permutes the 512 completions at each curved record. Every other starting phase is reached by a bijective prefix. These arguments cover all initial states and phases.

The stated 512-to-one weights hold on the original raw paths **after erasing flat padding**. Only 2 to 22 distinct pad ranks occur at a given flat in these orbits. The empirical sign law conditional on the early history is uniform over the twelve-bit cube. Knowledge of the starting state and clock position makes the entire run deterministic, and uniform sampling of the active commands alone would give a different law.

## Sharpness does not select the weights

Keep the first half, the 256-byte target ordering, the ninth-bit modification and the same 4,096-tick command clock. In the second half change which two flat names are interchanged, recomputing the shifts by the same rule. Both pairs below have equal byte syndromes and unequal color-1 tick counts. The two 147-cycles and their ninth-bit reversals persist. At the two special flats the difference in first-half color counts now appears with opposite signs in the full color counts. The subsequent complementary lap doubles that discrepancy. [Control program](control.py) · [Complete replay](control.log).

* For flats **24 and 123**, both aligned, one representative gives 858 and 7,334 visits and the other reverses them. All remaining flats have 4,096. Every signed word still gets eight visits. Hence the two exceptional ratios are $429/4$ and $3667/4$, despite full coverage from every start, minimal command period and uniform conditional signs. The aligned total is unchanged. The earlier pivotality identity and even $d=6/7$, $U=4/147$, $r^2=16/21$ all survive. Those scalars cannot detect the redistribution.
* For flats **270 and 208**, one mixed and one aligned, the visits instead split as 2,054 and 6,138, again in opposite orders. The curved word counts and $U$ survive, but $d$ becomes $259069/301056$ or $257027/301056$. Both miss the crossing.

Run `python3 -I control.py` for both independent trajectory replays. As before, a whole-period rotation and a constant XOR cover all starts on each visible cycle.
