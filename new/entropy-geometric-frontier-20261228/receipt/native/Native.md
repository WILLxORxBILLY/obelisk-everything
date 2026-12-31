# What a reused answer forces

[Report 29](../README.md) · [Program](Receipt.obl) · [Independent packet replay](physical.py) · [Data](physical.log)

## Reversibility leaves the prior free

Use the [32-word dictionary](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md) and [installed four-slide reader](../../mass/native/Native.md) $h(i)$ on active starts. Bit one means minus. Keep the flat signs unchanged. Grant the [advance and three controlled address translations](../../glue/Merge.md) on retained inputs. Let $B$ consist of flats 0 and 269 and $A$ of active address zero. In count units move one from positive flat 1 to positive flat 0. Each generator permutes the 4,382 words and preserves **each** of the two full-support laws. The original signed depth $6/7$, defect $4/147$ and crossing survive every word. The changed $B$ has bias $1/1025$. Merging it with $A$ now adds $1/463174950$ to the unconditional defect.

Even requiring that commands act on a reusable public partition leaves a counterexample. Merge $B$ with **all** active words, leaving the remaining flats singleton. Every command fixes every public cell and has a reversible implementation on the retained start. The additional defect becomes $4/771606675$ instead of zero. Here public command evolution is closed. Demanding that the same cell predict sign replies as well as the split record is an additional hypothesis.

## A sharp price after reading once

Condition on the original counted $B\cup A$ and keep the first sign. At every individual delay the unconditioned merge costs zero. At lag one, active two-bit counts are $(132,124,124,132)$ while each flat contributes 512 to a constant pair. The **next** answer therefore exhibits a positive gap. More generally let $D_j$ count phases changing answer at lag $j$. Within either initial sign the active posterior is $1/3$ and the signed conditional means differ in magnitude by $D_j/256$. The additional variance is
$$
 G_j=\frac{2}{9}(D_j/256)^2.
$$
It equals $961/4608$ at lag one, has maximum $22201/73728$ at lags 133 and 379 and vanishes only at lag zero modulo 512. Multiply by $1/98$ for the contribution on the whole packet. For **any** strictly positive prior, at each nonzero lag both sign branches have positive gap because balanced shifts disagree in both directions.

More strongly, allow any receipt fixed before the next delay choice, retaining the first sign. Evaluate all delays on that same conditional start, with no receipt-dependent sampling of the delay in the comparison. On a receipt and first-sign fibre let $w$ be the posterior active probability, $y$ the first sign and $m_j$ the active conditional mean. For $0<w<1$ the extra variance is $w(1-w)(y-m_j)^2$. Since $m_0=y$ and $\sum_jm_j=0$ by balance at every phase, summing squares, with $G_j$ now averaged over the receipt and sign, gives
$$
 \frac{1}{512}\sum_j G_j\ \ge\ \frac{512}{511} E[w(1-w)]
$$
for the receipt-conditioned, then averaged gaps. The slack is exactly the average over fibres of $w(1-w)$ times $511/512$ times the variance of $m_j$ over the 511 nonzero delays, counted as zero on pure fibres. This follows by centering those means at $-y/511$. This average enumerates tests without selecting a clock. Thus preserving the split prediction after every delay is **equivalent to retaining the class**. One binary value suffices if available. Its minimum extra conditional entropy at count is $h_2(1/3)$ bits by decodability. This prices the lost class alone.

## Four readings recover the class

Suppose only answer bits from a fixed reader on one start are available, with chosen cumulative phase delays, no class-dependent selection or side channel. Exactly four readings suffice in the worst case, even allowing adaptation. Translate the first offset to zero. On either constant-answer branch at least 38 active phases match **any** three distinct readings. Repeats cannot help. The complete four-reading separating sets on either branch are
$$
 \{0,j,256,j+256\},\qquad 2\le j<256,\quad j\equiv2\pmod4 .
$$
For the finite proof the [checker](physical.py) constructs the phase masks for each polarity. For each $0<i<k<512$ it intersects the matches at $0,i,k$. For every surviving phase it intersects the candidate fourth offsets above $k$ with that phase's disagreement mask. Exactly the displayed 64 triples after zero survive on each polarity. This tests every possible constant branch of a deterministic adaptive strategy. A zero-error randomized strategy on this finite support cannot improve the bound.

Each such panel returns the eight odd parity strings 64 times each on an active address. Flats are constant. Thus XOR recovers the class. The parity also follows from the [Pascal trace](../../mass/Ambiguity.md). With $S$ the unit shift, $(1+S^2)(1+S^{256})h=(1+S)^{258}h=1$. For $j=2$ modulo four the identity $1+S^j=(1+S^2)(1+S^2+\cdots+S^{j-2})$ replaces the constant by an odd sum of its translates. Stopping at the first discrepancy gives mean $11/4$ readings on active starts and four on flats, optimal among worst-case-four policies since every constant branch is one of these panels with uniform proper marginals on active starts. At the fourth step a constant prefix has total probability $3/4$ and active posterior $1/9$. On it the two classes predict opposite deterministic signs. The overall fourth-step variance and entropy gaps within the merged cell are $8/27$ and $(3/4)h_2(1/9)$. These statements require access to multiple answers on the **same** start.

## Operations, ports and masks

On the alternating plane put $c=a+b$. Both turns on $c$ hit and undo exactly. With reader $a$ carried through the selected turn both answers equal one by preservation of pairing. With reader fixed the answers are one and zero. An authenticated choice between the turns discloses the selector itself even if success and the carried reply disclose nothing. A hidden bit choosing that actor is a supplied policy. The program checks the carried value by the bilinear correction to the fixed reading and the replay independently transforms both inputs.

At active count take the low address bit $X$, $R=h(i)$ and $S=h(i+2)$. Every triple occurs 512 times. Replies $(R,X+R)$ disclose $X$ exactly. Replies $(R,X+S)$ leave it fair. At delay $j$ in place of two, $R$ and the disagreement are independent by balance, so the residual variance is $4e(1-e)$ and entropy $h_2(e)$ for $e=D_j/512$. There are 159 independent offsets. This realizes independence **in distribution** without assuming separate physical randomness. Each address, delay and reply disclosed elsewhere must still be conditioned on.

Finally take the prescribed raw code $w$ with bit zero least significant. With active unit supplied, use binary arithmetic to form
$$
 M=w_4(1+w_5)(1+w_6)(1+w_3+w_3w_2w_1w_0).
$$
Its support modulo 128 is 16 through 23 and 31. Dropping the last product misses four words per address. Native replay checks all 128 residues with the actual answer on their lowest representatives. Independent replay checks all 512 words at every address. For $f=h(i)$ the joint counts of $(f,f+M)$ are $(238,18,18,238)$ at each address, giving opposite signed means of magnitude $55/64$. Keeping the mark too recovers the sign exactly.

## Verification

Run `bash verify.sh` here or `bash verify.sh --full` with the [native setup](../../native/README.md#reproducing-the-checks). The [historical evaluator](native.log) verifies 34 judgments and rejects each isolated reversal. The [second evaluator](independent.log) checks all without skips. Historical certification exits 2 for the missing StandardComplexity module. Lean accepts a scratch copy dropping only that unused import. The general proofs and probability calculations above are separate from these Boolean judgments.
