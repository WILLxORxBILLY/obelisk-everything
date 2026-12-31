# B · When the public record can continue

## B1 · Evidence for the comparison

Use the [ordered trace](source/words.json) and [phase packet](source/packet.csv) from Entropy. With cyclic indices on a fixed active name, write
$$
 X_i=(s_i,s_{i+4},s_{i+2},s_{i+8},s_{i+6},s_{i+10}),
 \qquad H(X_i)=s_i+s_{i+4}+s_{i+6}+s_{i+10}.
$$
The 512 starts visit every nine-bit window once. All 64 inputs occur. The eight active names have the same ordered distribution. The 286 flat names have no service in this calculation. This sampling requires paid access to one start and its translated taps. The construction in [Entropy 36](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2b2d9ef66a8a87ebc51878d7e3932691e4f7b202/new/entropy-geometric-frontier-20261228/marked/Bridge.md) uses ten 527-turn advances and ten inverse blocks, six selected bits and ingress preparation, before accounting for clearing tap scratch. A later phase shift requires its own instruction.

For a public transcript $v$, let $p_v,n_v$ count the positive and negative signs $(-1)^H$ in the cell. The normalized folded area is
$$
 \frac Uw=\frac1{512}\sum_v\frac{4p_v n_v}{p_v+n_v}
       =1-\frac1{512}\sum_v\frac{(p_v-n_v)^2}{p_v+n_v}.
$$
Sum over occupied cells. This is the conditional variance of the sign averaged over the name. It is also the mean square loss of projecting the sign onto transcript functions. With conditional projection $P_v$ and sign multiplication $T$, the operator is $L^*L=P_vT(I-P_v)TP_v$, $L=(I-P_v)TP_v$. Full conditional sign entropy and the original crossing both require exactly zero signed excess in every cell. No uniform law on the 64 input values has been substituted.

<!-- page -->

## B2 · An exact extension test

Suppose a finite family of actions $U$ on protected states is supplied with corresponding label permutations $\rho_U$. A public value $f(x)$ is prescribed on each clean entrance $jx$. Seek a decoder $b$ on reached physical states, including dirty turns, with
$$
 b(jx)=f(x),\qquad b(Uz)=\rho_U b(z).
$$

**Theorem 19.4.** A decoder without further persistent memory exists exactly when every pair of paths reaching the same point demands the same transported label. Necessity holds at the common point. For sufficiency define its label by any such path. Concatenation gives the action equation. More generally close the pairs of point and label under every generator. If the label itself is owed, the largest number of different labels at any one point is the sharp auxiliary alphabet. For finite permutation actions, rank within fibers and complete each induced partial injection on the product. This test applies to entire label tuples and to a larger logical obligation, as in A4.

For the present A and G take **the same** update $\pi$ with $f(Dx)=\pi f(x)$. Requiring both commands forces $\pi^2=I$ on all attained labels because $G^2=I$. Conversely this condition suffices. Use
$$
                         b(A^p jx)=\pi^p f(x).
$$
Lemma 19.2 makes the prescription unambiguous, including the 3,48 pair. Reflection sends $p$ to $1-p$, which also advances the label by $\pi$. Thus **all** descending records with involutive public update lift, even without a fairness premise. If a record is retained explicitly its own label register can simply apply the public permutation. The stronger construction reads the right label from the protected live point even after losing that register.

Public paths of these controllers carry no more information than the initial label and the declared controls. This assertion includes adaptive choices based only on the public past. Private-dependent control, response time, damage or refusal must be added to the transcript and tested again.

<!-- page -->

## B3 · All seventeen, and the sharp tap prices

![Naive and repaired releases](atlas/03.png)

An [independent reconstruction](continuation.py) partitions the twelve D cycles into possible public cycles. For each union of cycles, try a period dividing their lengths, fix one offset to zero and enumerate the others. Retain only assignments having zero signed sum at each label. Cover the input cycles disjointly, starting with the first uncovered one. Every descending fair record occurs by following its public cycles. After identifying label permutations there are 18, including the constant. All updates have order dividing two, as in [Entropy's census](source/descent.json).

On $A^2 jx$, naive release $f(PA^2jx)$ alone has nonzero excess for all 17. For record 10 the excesses are $-13,16,-3$ and 195 starts get the wrong label. On G alone low reading works forever by the alternation of clean and graph points.

Give the decoder the low six private bits and a fixed linear measurement of the high four. For each pair with equal lows and unequal lifted labels forbid the XOR of their highs in the measurement kernel. This condition is necessary and sufficient by equality of readings. Enumerating the 67 subspaces of the four-bit space yields exactly two records needing two taps, seven needing three and eight needing four. Records 3 and 7 attain two. Record 10 forbids every nonzero kernel vector. A tap bank able to handle every record needs all four. These taps stay private.

<!-- page -->

## B4 · Release of a numerical answer changes the contract

The full corrected unit response equals the input. An unrestricted public menu therefore includes the sign itself. Even on one role, publishing both middle flags from the lifted and serial experiments reveals $H$. No amount of private storage repairs disclosure to a continuing observer.

More finely, issue the same public nonzero reader $Z$ on $X,DX,\ldots$, retaining the initial label. Count signed excess on the joint cells of label and answer word. Exactly seven of the 17 records have **any** safe first reader, and none allows two consecutive replies with a fixed nonzero reader. In record order the complete positive list is

| Record | Safe first masks |
|---|---|
| 3 | 1, 33 |
| 5 | 41 |
| 6 | 49 |
| 7 | 23, 49 |
| 8 | 50 |
| 16 | 13 |
| 17 | 38, 43, 52, 57 |

This finite proof uses every one of the 63 masks and actual integer weights. The [quiet arrays](data/continuation.json) are indexed from mask 1. In particular the best static phase record 10 cannot also publish even one nonzero linear reader. A fixed zero reader with clean status is safe. No adaptive masking or randomized channel is included here.

Now drop the first lift's auxiliary part before inverse. The original ten-bit point can be restored exactly when $Fx=0$ by injectivity. At entry the passing set $\{0,3,48,51\}$ has 28 positive and zero negative starts. The rejected set has 228 positive and 256 negative. Status alone gives $U/w=114/121$, matching Entropy's negative control. A trusted missing-event marker need not be safe either. At a previously balanced transcript the next public symbol preserves balance exactly when its conditional laws on the two signs agree. Apply this test at every history, including refusals and observed delays. A symbol can be physically honest and still disclose the sign.

<!-- page -->

## B5 · A real slide is a different action

![Memory and slide discrepancy](atlas/06.png)

One actual shift of the sampling window already spoils balance for **every** nonconstant record when both successive labels are retained and the original sign is owed. For record 10 the signed counts at ordered label pairs are
$$
 \begin{pmatrix}4&-2&-2\\8&1&-9\\2&7&-9\end{pmatrix}.
$$
Each row sums to zero. The first release is safe. The second splits those rows. For every record the [check](continuation.py) also exhibits disagreement with a translate by 256 in its 512-label cycle. Any proper period dividing 512 divides 256. Hence the full periodic label sequence identifies all 512 starts by shifts. No hidden implementation can suppress this inference while releasing the requested exact sequence.

This distinguishes recalibrating the same operand, continuing the previous full physical signal and revisiting an advancing source. A stationary name does not pin a phase. Conversely a schedule of observations of one frozen value cannot certify any actual advance. If an unreported advance versus no advance is legally possible, a model that assigns the next label without checking the event can report the wrong history.

<!-- page -->

## B6 · The phase register has a dynamic price

In this paragraph require the clean projected service $x\mapsto Dx$ and all future numerical answers. The physical ten-bit witness of A4 is optional and omitted. Each original phase must be recoverable. No external phase tap remains. Let $m_x$ count starts giving $x$. A retained public label is available to the decoder. Write $O$ for an orbit of D.

**Theorem 19.5.** If the original phase is owed on actual return with the inverse commands supplied, the minimum number of reached states is
$$
             \sum_O |O|\max_{x\in O}m_x=911.
$$
If it must be decodable immediately at any cut without a clock, the price becomes
$$
             \sum_O |O|\sum_{x\in O}m_x=3505.
$$
For the first statement a permutation must carry the states above $x$ bijectively to those above $Dx$, since the present numerical readers distinguish the base. The largest initial multiplicity on the orbit must fit everywhere. Number each entrance fiber locally, carry that index around the orbit and on actual return decode in the restored fiber. For the second demand every phase of the orbit can be present at each base point at some age and must remain distinct. Carry the actual phase instead. Both constructions use only finite permutations. They cannot infer the actual number of laps.

For a separate fixed-width private register total these required counts over the inputs of each public label and take the maximum. Among the 17 alternatives the minimum capacities are respectively **354 and 1,409**, attained by records 9 and 10. In contrast, at entry alone the minimum is 194 phases for record 10, or 25 alternatives for just the six-bit input. All numerical values follow by the twelve orbit sums. If the private register is allowed to be an arbitrary integrated allocation, count the sums above rather than the product of rectangular socket sizes.
<!-- page -->

## B7 · The original phase with a live auxiliary signal

Restore the requirement of the physical point and all numerical responses. Apply B6 to the action on **pairs** in A4. For each orbit $O$ of the installed commands define $I_O=\{x:(jx,x)\in O\}$. Write
$$
         r_O=\max_{x\in I_O}m_x,\qquad s_O=\sum_{x\in I_O}m_x .
$$
Every reached pair in $O$ now costs $r_O$ addresses for recovery under the actual inverse stream, $s_O$ for immediate access. The fiber argument needs no commutativity. A permutation between fibers forces the same capacity along every edge, and every entrance reaches every point of its orbit. Carry the local ordinal or the original phase as in B6. For a partial side reading group the required addresses by that reading and take the largest sum. This last encoding assumes private decoding of the reading and the address together.

| Phase and both current signals | Inverse supplied | Immediate |
|---|---:|---:|
| G or A alone, integrated | 3,503 | 3,505 |
| Mixed, integrated | 10,399 | 10,401 |
| Mixed, public label available, best of 17 | 4,020 | 4,021 |
| Mixed, entire physical point available | 60 | 60 |
| Mixed, physical and numerical pair available | 15 | 15 |

There are 63 entrance orbits in each case. Only 3 and 48 share one. Their entrance counts are four and one in an orbit of length two. This explains the difference of just two integrated states, compared with 2,594 for projection alone. Records 9 and 10 attain both mixed public minima. Input 21 has 15 starts, physical period two and numerical period eight. It forces $4\cdot15=60$ additional alternatives above one physical point. No other fiber needs more by A4.

[Exact computation](joint.py) follows the physical words, partitions their reached pairs and checks the two ordinal constructions by explicit traversal. These are continuing controller prices. Replacing the 1,300 contexts in D6 by the corresponding integrated row gives the joint active price with independent terminal monitoring. Keeping the entire event word changes the answer again in D7.
