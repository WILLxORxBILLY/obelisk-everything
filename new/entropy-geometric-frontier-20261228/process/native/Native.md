# What the same input does on the next call

[Phase program](Step.obl) · [Pair program](Census.obl) · [Exact counts](physical.log) · [Native and Lean log](native.log) · [Independent judgments](independent.log)

## 1. A collision that the projected calibration cannot see

Use the tenth record in [Report 36’s ordered list](../../marked/descent.json). Its three labels have the public update $0\mapsto0,\ 1\leftrightarrow2$ when the next input is $DX$. Give the very same reader one advance of the [installed 512-cycle](../../cycle/native/Native.md) instead.

| Phase | Current $X$ | Colour | Minus bit $h$ | Next $X$ | Next colour | Next $h$ |
|---:|---:|---:|---:|---:|---:|---:|
| 0 | 36 | 2 | 1 | 50 | 1 | 1 |
| 8 | 36 | 2 | 1 | 12 | 2 | 0 |

Even the full current $X$ cannot settle either next reply. Across the 512 starts the cycle differs from the calibration on **506 inputs, 330 labels and 248 signs**. All 17 nonconstant fair descending partitions from Report 36 admit every ordered pair of their own labels across one cycle step. In particular none of them can update itself from its label alone under this step.

For the chosen record $C$, the counts from row $C_i$ to column $C_{i+1}$ are

$$
 \begin{pmatrix}
 32&50&44\\
 50&67&75\\
 44&75&75
 \end{pmatrix}.
$$

The matrix is symmetric. Still, on a uniform date the fraction of next zeros after $(0,1)$ is $27/50$, while after $(2,1)$ it is $7/75$. A Markov chain on the colour alone fitted to that matrix would miss the distinction. At length 41 the only colliding forward colour windows start at 338 and 378. Their initial signs are opposite. Length 42 distinguishes all 512 starts. Every shorter length fails by truncation. These are consecutive observations of one phase walk.

## 2. Which part runs in the language

The [source generator](emit.py) uses the original trace, turn word and colour function. Write $S$ for advance on the trace $s$ and $J_k=(1+S)^k s$ over the binary field. [Step.obl](Step.obl) takes the **current** $J_0,\ldots,J_{11}$ as 512-row readings. It computes $J'_k=J_k+J_{k+1}$ for $0\le k\le10$. The Pascal expansion $S^a=(1+(1+S))^a$ gives the taps from the differences. Read lags $0,4,2,8,6,10$ in that bit order, on $J$ and again on $J'$. The second read is independently checked against lags $1,5,3,9,7,11$ on $J$. No new successor or colour column is supplied.

For the other action the program evaluates the original 13 turns on each of the 64 possible inputs, then wires those profiles in chronological order. It tests each wired input bit against the tap calculation. The six projected output bits read $DX$. Probe $p_7$ on the lifted profile reads the low tag bit, $3\cdot X$. The two contact readings against the lifted unit and its base projection differ by $51\cdot X=h$. The same two Boolean polynomials of six variables compute $C$ on the current, calibrated and advanced inputs. The calibrated outputs exchange their bits and retain $h$. The native program gives phases 0 and 8 as witnesses against both next replies. A supplied column of ones lets each positive test take the OR of its discrepancies, so errors cannot cancel in pairs.

The native program implements the part of a single step needed by these taps. Iteration requires the remaining live coordinates. [Direct replay](physical.py) starts at each of the eight full profiles in [the original actor file](../../cycle/native/words.json). At each boundary it applies the 527 prescribed turns in order and checks their inverse on a separate copy. It reconstructs the twelve differences from the nine public coordinates and three private leaves, checks their update, recovers all 4,096 active words and checks the 286 inert rows against [the packet](../../marked/packet.csv). Neither the native input columns nor the full arithmetic walk derive a command to start, a rule to keep calling or a distribution of addresses.

## 3. Same lap, different durations

Write $(a,b)$ for positive and negative counts in a colour. On a lap of $T$ ticks the conditional mixing is $U/w=\sum 4ab/[T(a+b)]$ over occupied colours. Keep equal mass per name, so that $w=8/294$ is unchanged. With the [original flat signs](../../marked/Bridge.md), the active mean $m$ gives depth $d=(252+8m)/294$. The crossing requires $64U=3(d^2+U)^2$. Expose the colour at a tick, with the clock state private. The duration $1+g$ at a phase is a supplied choice. Add the one and the guard bit as integers. The first tick either advances or holds the current colour and sign. If held, the second tick advances. The program checks the exit in both branches. Arithmetic expands every visited state $(i,\mathrm{age})$ around the closed lap.

| Duration | Ticks | Sign counts | Colour 0 | Colour 1 | Colour 2 | $U/w$ |
|---|---:|---:|---:|---:|---:|---:|
| $1$ | 512 | 256, 256 | 63, 63 | 96, 96 | 97, 97 | $1$ |
| $1+3\cdot X$ | 768 | 384, 384 | 63, 95 | 176, 192 | 145, 97 | $10323697/10553136$ |
| $1+h$ | 768 | 256, 512 | 63, 126 | 96, 192 | 97, 194 | $8/9$ |

For the tag clock the overall depth stays $6/7$. The colour-conditioned crossing fails. For the sign clock the active mean becomes $-1/3$ and depth becomes $374/441$. Each colour still has the parent ratio, now biased. With unit durations, keeping both successive colours gives $U/w=56063213/56601600$ for the initial sign and $224541397/226406400$ for the next. A single colour at its own observation time gives one. These are elapsed counts or explicitly specified records. Public timestamps, a visible hold or a different normalization call for their own conditioning.

## 4. A census and a repeated guard

Now change the experiment. Initialize type counts $b_x$ from the 512 phase occurrences of $X$. Issue one total production on every unordered pair of distinct types, counting $b_x b_y$ individual pairs. The alternating form makes every pair within a type silent. For a proposed child $w\ne0$, group the pairs as $x<y=x\oplus w$. There are 32 such pairs, and $B(x,y)=B(w,x)$. [Census.obl](Census.obl) executes all **2,016** productions. Six dual probes read each resulting profile. They test $z=B(w,x)w$ on every pair, including the zero result on a miss. There are 16 hits per group. The host sums multiplicities on hits, independently scans the pairs in lexicographic order and also checks
$$
 2Q_w(b)=\sum_{x:\,B(w,x)=1} b_x b_{x\oplus w}.
$$
The first offspring total is 62,216. This is $Q$ alone. Keeping the original inventory also would add $b$. Count type zero at ingress. Its 14 copies contribute no hits, and it has zero offspring. The final row below uses [the equal-share theorem](../Contraction.md) on the nonzero component. No convergence is inferred from the first round.

| Inventory | Sign counts | On $B(63,X)=1$ | On that hit, by colour in order |
|---|---:|---:|---|
| Ingress | 256, 256 | 128, 128 | (40,30), (38,45), (50,53) |
| First offspring | 30450, 31766 | 16792, 15966 | (4194,4050), (6454,5850), (6144,6066) |
| Uniform nonzero | 31, 32 | 16, 16 | (4,4), (6,6), (6,6) |

Over all 63 nonzero dot masks $m$, require equal sign counts within every occupied colour after conditioning on $m\cdot X=1$. None qualifies at ingress or on the first offspring. The uniform nonzero law admits precisely $7,12,15,55,56,59,60,63$. This enumeration concerns the chosen three-colour record.

There is a sharp difference between testing each guard alone and keeping its earlier hits. Apply the projected calibration repeatedly to **one** nonzero-uniform input. Symmetry of $D$ pulls the guard $g_j=B(63,D^j X)$ back to mask $D^j(60)$. Applying $D$ gives the orbit $60,63,15,12,60$. Each qualifies by itself. Two consecutive positive hits starting at $j=0$ leave counts $(4,2),(2,0),(2,6)$ by initial colour. Their total is eight to eight, yet the conditional mixing is $17/24$. Three positive hits force $h=0$. Indeed $g_0+g_2=g_1+g_3=h$ in binary arithmetic. The program tests both identities, the freedom after two hits and the forced answer after three. These statements condition on hits. They give no permission to erase refused trials from an unconditional law.

## 5. Replay and scope

Run `bash verify.sh` here to compare the two regenerated sources byte for byte and replay [the arithmetic](physical.log). Use `python3 -I emit.py --build` to rewrite the two sources. For `bash verify.sh --full`, use [the pinned setup](../../native/README.md#reproducing-the-checks) with `WORKDIR` pointing to the scratch parent of `verified`. The full run also needs the historical Git object named in [verify.sh](verify.sh). The recorded versions are Python 3.12.14 and Lean 4.36.0.

The [driver](native.py) checks 14 phase and 12 census judgments with the archived compiler and its explicit stand-in core. It reverses each in isolation, requiring exit 2 on that judgment alone. Twelve additional single-operation faults change a wire, an advance, a projected bit, a tag, the two clock exits or one silent pair per output axis. Each fails exactly its predicted test. The [second interpreter](independent.log) agrees on all judgments without skips. The two evaluators and the independent arithmetic agree on all 79 phase and 829 census read columns.

The unmodified certifier writes its files and exits 2 on the missing `StandardComplexity` import. Scratch copies remove only that unused import. Lean checks the emitted judgments with warnings fatal. The [axiom audit](native.log) lists only `propext` and `Classical.choice`. The finite certificates test the emitted tables. Source generation, the complete clock walk, the count arithmetic and the link between the evaluator and those tables have separate executable checks. Physical mounting is outside this test.
