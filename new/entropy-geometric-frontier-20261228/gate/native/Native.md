# The price of losing the layout

[Native program](Nine.obl) · [Exact controls](gate.log) · [Interpreter comparison](execute.log) · [Input digests](pins.txt)

## Two cuts on the actual gate

This section uses the **pinned two routes** on each of the 270 installations. A refusal counts as an attempt. Let $x$ be the prepared target just before attempt 1 and $y$ its grade just after attempt 7, the first success in the variable suffix. The latter is accepted cut 6. Let $b_u(z)=B(u,z)$ and write $s=1$ for the minus word relative to grouped squares. A read means one binary comparison of the current target with a selected probe. The available cuts here are precisely $x,y$. Target access and the addressing of named grades are supplied separately. In the layout-hidden test the reader sees none of those addresses, the seed, the actor choice, the duration or the bank tag. All bounds are worst-case. There is no distribution on the layouts.

The pinned ordering labels the two initial hits $A,C$ in increasing order and the three initial nonhits $B,D,E$ in increasing order. Throughout this section $B$ in actor position is a label. After $A,B,C,D$, refusal by $E$ and the second $D$, the target is $x+A+B+C$. The two alternatives for $y$ are $x+B+C$ for minus and $x+A+B$ for plus. Their hit sets within $H$ are exactly $\{A,B\}$ and $\{B,C\}$. Consequently **one measurement $b_A(y)$** predicts the signed answer if the layout is known. No endpoint-only read can do so. Swapping the first and third prefix calls while keeping the second suffix gives a legal opposite sign at the same $y$ in the larger fibre. On the first pinned layout the modified target trace is
$$128,\ 195,\ 163,\ 135,\ 228,\ 228,\ 135,\ 196,\ 164,\ 128.$$
Thus these decoders cannot be extrapolated to the 16- or 44-history service.

## One fixed menu for variable layouts

Which probes separate $y$ with the layout retained for decoding? For an actor $u$ the answer changes between the two histories exactly if $b_u(A+C)=1$. In the seven actual types the unordered pairs $AC$ are
$$
(36,67), (36,96), (36,99), (67,100), (96,99), (96,100), (99,100).
$$
A probe from $H$ separates an edge exactly at its endpoints. Thus a fixed menu must cover the graph. Three probes are necessary, since removing 36 and 100 leaves the edge $(96,99)$, and covering the two triangles on 36,96,99 and 96,99,100 with only two vertices would force 96,99 and miss 36,67. Three suffice, for example 36,96,100. This is a menu size. A layout-aware reader can select just one member at runtime.

For arbitrary binary comparison probes the labels of each vertex across the probes must be a proper colouring. The requisite linear functionals exist for any chosen binary colouring up to complementing each coordinate. Indeed $H$ spans four dimensions with sole relation the sum of the five. Complementing a column if needed makes its sum even, after which it extends linearly to the bank. Nondegeneracy gives a probe. A triangle needs at least two binary coordinates. Two suffice, for instance probes 1 and 22. In general this price is the ceiling of the binary logarithm of the chromatic number for this one-relation odd family.

## If the decoder has no layout

Even the **full** grade $y$ has opposite-sign collisions. Grade 16 occurs in E seed 240 for plus and E seed 179 for minus. Grade 78 occurs in E seed 137 for plus and U seed 154 for minus. Thus some pre-read is necessary. The initial $x$ on its own never suffices. In particular any time-ordered reader needs at least two reads and must transmit at least two distinguishable states across the gap, including any routing choice that survives.

With fixed $H$ probes three post-reads and one pre-read are necessary by the graph bound and the collisions. They suffice. In binary arithmetic take
$$
 a=b_{96}(x),\quad b=b_{36}(y),\quad c=b_{99}(y),\quad d=b_{100}(y).
$$
Then $s=b(1-d)(1-ac)$. The rule checks all fourteen rows by the two hit sets above. The exhaustive [control](gate.py) also lists all four optimal fixed sets of time-labelled probes.

Adaptive $H$ queries reduce the cost to three. If $b_{36}(x)=1$, use $b_{36}(y)$. Otherwise test $b_{96}(x)$, using $b_{96}(y)$ on one and $1-b_{100}(y)$ on zero. This works by inspection of the seven edges. With two reads the pre-read could select at most two post-probes, below the vertex-cover minimum. More generally, to finish with **one** $H$ read after $x$, the decoder must carry at least three distinct states to select the post-probe. This policy meets the bound. The four-read fixed policy instead only needs to carry $a$ over that interval.

Allow ambient probes. The Origin square values 35 and 32 give
$$
 s=\begin{cases}
 b_{35}(y)&b_{35}(x)=1,\\
 b_{32}(y)&b_{35}(x)=0 .
 \end{cases}
$$
Indeed 35 sums 67 and 96, while 32 sums 67 and 99. Thus both readings are XORs of hit-set memberships. Substitution into the seven edges and the two possible post-hit sets proves the formula. All eight patterns of these three comparisons occur. This attains two adaptive reads, one bit across the interval and three nonadaptive reads, the last optimal by the two-coordinate colouring bound plus a pre-read.

## Without a tenth role

Neither 35 nor 32 is held at installation end in any of the 270 layouts. There is a different two-read decoder using one temporary positive turn and its inverse. Read $b_{96}(x)$. On one use probe 35 at $y$, on zero use 64. Again the hit-set proof applies since $64=36+100$. The [log](gate.log) lists every case.

At $y$ the named $H$ actors are unchanged. Turn 67 by 96 to obtain 35 or 36 by 100 to obtain 64. Compare the result with the target, then undo that same turn. The target remains fixed throughout the readout and the original $H$ roles return. The extra grade-write bill is **two**, sharp in the contract permitting temporary modification of the five $H$ probes only and requiring exact restoration before continuing. With no modification two reads are impossible, and one successful write alone cannot restore a changed slot. This gives 20–30 total successful writes including the excursion. A contract requiring untouched actors at every instant excludes it. No sign for the extra physical pulse sequence is assumed. The predicted sign is that of the specified eight calls alone.

## Exact replay and limits

The program uses immutable versions of each slot. The 560 rows consist of the ten simultaneous layouts in both orders, then the 270 labelled paths in both orders. These are two audits with overlap. There are 360 and 12,756 successful writes respectively, plus one refusal on each row. The 13,676 principal turn expressions include those refusals. Four additional expressions demonstrate both alternative probe changes and inverses at their common grades. The software computes both branches. The two-write claim is the conditional single-branch construction, checked on each actual role list by arithmetic. Profile probes in the program use the named values. Binding them to live residents and exposing only the promised output require a separate mechanism.

The symbolic sign uses `word` and `enact`. [The generator](gate.py) splits the actual Gram matrix into the four hyperbolic pairs $(1,2),(6,33),(9,18),(104,148)$. For a pair $u,v$ encode a grade $g$ by the formal swap and mark exponents $(B(g,v),B(g,u))$. The commutation sign is checked on all 65,536 grade pairs. The words for sorted $H$ are `JJII`, `JZXX`, `XIXX`, `ZIXX` and `JXXX`. Divide the successful product by its sorted product to cancel square conventions. The interpreter finds zero final formal grade and phase 0 or 2. This source computation uses the same schedule as the versioned grade test. It supplies a prediction under faithful execution, without observing a physical phase.

Run `bash verify.sh` for regeneration and arithmetic, or `bash verify.sh --full` for the pinned Node replay, native executable and independent interpreter. [The driver](execute.py) compares 110 read columns, all 13,676 principal updates and twelve judgments. It reverses each judgment separately. An equal-profile actor alias preserves every interpreted value. Omitting the silent fifth call also preserves every value. A changed-state observation alone cannot certify an attempted refusal. Suppressing the first positive test call instead leaves 128 in place of 164 and fails four judgments. Reversing the static decoder fails just its own check. The files give no physical authentication, mandatory issue, free sign reference or occurrence law.
