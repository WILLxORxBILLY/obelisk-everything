# Eight occupied grades reproduce the two support bits

[Constructions and finite lower bounds](search.py) · [Cost evidence](costs.json) · [Compiler and exact replay](generate.py) · [All traces](traces.json) · [E](E11110.obl) · [U](U11110.obl) · [Wrong source](EWrongSource.obl)

This is a countermodel for an observation boundary. The observer can set two shutters and request the support of either a tagged or untagged output. Each answer is two bits saying which outputs are nonzero. One reversible grade computation reproduces all the following answers without a signed word, an additive amplitude, a branch record or a coherent encounter.

| Open left | Open right | Untagged | Tagged |
|---|---|---|---|
| 0 | 0 | 00 | 00 |
| 1 | 0 | 11 | 11 |
| 0 | 1 | 11 | 11 |
| 1 | 1 | $(g,1-g)$ | 11 |

Here $g=ab$ on the four settings $u=a\,87$, $v=b\,143$, $a,b\in\{0,1\}$. In [Report 44](../../REPORT-44.md), the pair ABCDEBCDA and CBADEBADC returns opposite products at zero and equal products at one. When the same two complete products are placed in distinguishable output records, both formal sum and difference have support. With either arm blocked a single nonzero product has both outputs present. These are predictions of that algebraic model. The control experiment reproduces only the displayed support, without a promise that closing a shutter is a local intervention on one path. It gives a rival when the implementation has access to the shutter settings. It would fail an inspection of the full returned maps or of the intervening transfers.

## Obtaining the operands

Let $B$ be the original eight-bit comparison. Packing rows with bit zero first gives $22,41,73,134,97,146,148,104$. Use the grade function

$$
 c(x)=\sum_i x_i + \sum_{i<j}B(e_i,e_j)x_i x_j \pmod2 .
$$

This polynomial is an invariant computed from the original bank for this argument. No signed multiplication is assumed. It satisfies $c(T_a x)=c(x)+B(a,x)(1+c(a))$ by expansion. All eight initial grades have value one for E and U. Replacing a slot by a turn by any other slot preserves that property. A positive production from two such inputs does too. Both 87 and 143 have value zero, so neither can occupy a fresh slot through this menu. The zero grade is likewise unavailable.

However, the four grades $71,16,4,139$ have value one and realize

$$
 U_a=71+a\,87,\qquad V_b=4+b\,143,\qquad B(U_a,V_b)=ab .
$$

Indeed 71 and 4 are mutually silent, both perpendicular to 87 and 143, and $B(87,143)=1$. The offsets can be occupied simultaneously with the two carriers $X=32$ and $Y=1$ on E or $14$ on U. In the installation words below the first digit is the acting index and the second digit the updated index, starting at zero. Every installation step hits. All eight grades remain a basis throughout the computation, since a successful update adds one basis column to a different column.

| Bank | Installation | Result in slot order |
|---|---|---|
| E | 01 13 21 16 73 | 1,7,4,139,16,32,71,128 |
| U | 01 31 36 72 | 14,4,139,7,16,32,71,128 |

**Minimal installation within the offset code.** Demand distinct occupied $U_0,U_0+87,V_0,V_0+143,X$, with $B(U_a,V_b)=ab$, $B(X,U_a)=1$, $B(X,V_b)=0$. Charge one positive update on any two distinct occupied slots. Requiring both versions of an operand to have charge one forces its offset perpendicular to that difference. The other perpendicularities follow by testing the four input settings. So $U_0,V_0,X$ must lie in the charge-one subset of $\langle87,143\rangle^\perp$. These tests and the displayed pairings suffice. The search ignores ancillary requirements on Y and readout, giving a lower bound even with those choices relaxed.

Express 87 and 143 by their current basis masks $m,n$. To reach the desired five grades, their support sizes must both be two and the union size four. A column update $j\gets j+i$ toggles bit $i$ of a coordinate mask exactly when bit $j$ was set. In one step each size can decrease by at most one. Prune if any deficit exceeds remaining depth. Enumerate every positive step otherwise. Cache unordered occupied sets at the largest remaining depth, since the masks are uniquely determined up to this same reordering, every next address pair is available and the goal is order independent. No solution exists in four steps on E or three on U. The witnesses attain five and four respectively.

## Three isolated reversible circuits

The six held actor grades are $71,16,4,139,7,128$. Every occurrence below is one F18 attempt on a single recipient including when the guard misses. Write $s[i,j]$ for the route selecting actor $i$ at input bit $s=0$ and $j$ at $s=1$. Each route has access to just one externally specified bit. The compiler receives a bank and individual input settings. There is no assumption that these settings reflect an actual lift. The controls are explicit actor addresses wired into generated programs. The program does not inspect the result to select the next actor.

1. **Response on X.** Apply $U_a,V_b,U_a$ to 32. The first guard hits and the second guard returns $g$. The third guard is $1+g$. The result is $32+g(U_a+V_b)$, exactly 32 or 187. This computes the toggle by unsigned turns. A single direct comparison of $U_a,V_b$ would also answer the scalar question if a separate moving result were unnecessary.
2. **Shutters on that same X.** Apply $L[139,128],R[71,16],L[7,4]$.
3. **Separate support channel on Y.** Apply $L[139,71],R[7,16],R[71,7],L[128,139]$.

The two readouts on each carrier $s$ are $(B(s,139),B(s,128))$. The final grades are shown below. The eight comparisons per row across the four entries give the required table directly.

| $LR$ | X for $g=0$ | X for $g=1$ | Y on E | Y on U |
|---|---:|---:|---:|---:|
| 00 | 103 | 112 | 202 | 73 |
| 10 | 160 | 252 | 138 | 197 |
| 01 | 48 | 39 | 13 | 142 |
| 11 | 176 | 187 | 157 | 197 |

Two scalar indexed reads on the offered tag bit choose which pair to export. Undo every attempt in reverse order through installation. Each turn is self-inverse and its actor still has its prior value at the reverse call. This returns each original grade exactly. Printed outputs, harness expressions, frame and supplied routes remain outside that restoration.

**Sharp stage lengths.** For each stage independently use the six held grades and a common ordered circuit for both banks. Each attempt selects between two of the six actors by one of the two relevant input bits, with constants allowed. The carrier may start in any specified member of the stage input list. The output is only required to match the two stated comparisons for every input and setting. A state is the tuple of current carrier grades across these $4k$ scenarios, where $k$ is the size of the input list. Start at the input tuple. Extend every state by each of the 66 choices of actor selection ($6+2\cdot6\cdot5$), deduplicating identical tuples. Every admissible circuit of length $d$ is covered at depth $d$ by induction. Acceptance is tested by all pairs of readings. Reachable tuple counts at each strictly shorter depth follow.

| Stage | Inputs | Counts from depth zero | Minimum |
|---|---|---|---:|
| Response | 32 | 1,45,1188 | 3 |
| Shutters | 32,187 | 1,66,2489 | 3 |
| Tagged, same word | 1,14 | 1,66,2323,69747 | 4 |
| Tagged, separate E | 1 | 1,28,660 | 3 |
| Tagged, separate U | 14 | 1,28 | 2 |

For the separate E word use $L[16,71],R[71,7],L[71,139]$. For U use $L[4,128],R[71,7]$. The native service uses the common four-step stage. These minima concern the factorized tariff. Global optimization allowing fused stages, different probes, additional controller functions or arbitrary joint readout is a different problem.

## What is and is not authenticated

The signals $a,b$ are offer bits, not physical measurements of the hidden grades. In one interpretation the true orientation differences are $(0,0)$, and in another they are $(87,143)$ while the offered actors correspond to $(0,0)$. The entire program and every computed value agree, including both shutter settings and every returned grade. The actual desired tables differ for both-open untagged readout. No policy depending only on these program observations can distinguish the interpretations, even if it repeats tests adaptively. This argument assumes both offsets can be detached, as allowed in the question. It does not grant a comparison of the external orientations. [E wrong source](EWrongSource.obl) and [U wrong source](UWrongSource.obl) explicitly demand the second interpretation's predictions of the first program. Both judgments fail. This rejection requires the independent demand. A correctly functioning program cannot infer that demand from the detached actor inputs.

The significance of the two extra readouts is that even a complete support test over the declared shutters can be passed by ordinary controlled updates of occupied grades. The settings reach one shared device. Actual arm-local changes, independent superposition tests, unknown inputs, retained route records and authenticated path identity would all enlarge this experiment. This circuit supplies none of them.

## Bill and replay

Run `B=/absolute/path/to/obelisk-lang bash verify.sh` in this directory. File names encode bank then $a,b,L,R,t$ where $t=1$ requests the tagged pair. [E both open](E11110.obl) · [U one shutter](U11010.obl) · [U tagged](U11111.obl) · [E closed](E11000.obl) · [U zero](U00110.obl). Each generated model supplies an ordered eight-position comparison matrix. The evaluator runs 30 attempts on E or 28 on U, including 10 control-dependent forward attempts and their actual reverse, plus four comparisons, two indexed output selections, two singleton output declarations and two verdicts. Installation and teardown account for the other 10 or 8 attempts. The respective hit counts span 18 to 26 or 16 to 22. Silent steps still count. The model keeps two target slots and six actor slots. It adds no occupied scratch grades, signed words or extra header positions. The five bits of control, disclosed frame and role wiring, fixed schedule, output storage and issuer of each call must be supplied. No free controller or physical audit is inferred. The interpreter retains every expression version.

[Replay](generate.py) reconstructs all 64 cases and records every attempt as actor index, recipient index, actor grade, recipient grade before, guard and recipient grade after. It checks every resulting profile against all eight original columns exposed by the evaluator and reverses all 128 positive judgments individually. Each reverse must fail only at that index. The two wrong-source panels fail as above. [NoRoute](NoRoute.obl) tests the exact type refusal when an indexed reading of a port list is used as a live profile actor. This type check concerns that spelling alone. Files regenerated for the representative cases and the full numerical traces must match byte for byte.
