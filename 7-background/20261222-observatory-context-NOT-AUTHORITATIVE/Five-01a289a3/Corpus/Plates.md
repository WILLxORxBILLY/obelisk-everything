# One calculation from the origin to the executor

Consider the following test of the synthesis. Keep the same participants throughout. Change what the contact can ask, what it can enact and what the implementation must preserve. Compute every price again. If any two purportedly identical notions have different costs, the calculation shows exactly which extra assumption separated them.

The restoration, cut parity and halfway translation below are instances of the earlier mathematical models. The coupling and control menu are **specified here**. They demonstrate a consistent common realization. They are not claimed to be consequences of a bare relation or microscopic derivations of the bulk phase.

## 1. Build the participants from positive comparisons

Take $k=3$ in the [positive-third construction](../Derivations/Cuts.md), with basis $e_i,d_i,a,b$, $B(e_i,d_j)=[i=j]$ and $B(a,b)=1$. Extend symmetrically with all other basis pairings zero. The quadratic function in those coordinates is
$$ Q(u,v,c)=\sum_i u_i+u\cdot v+[c\ne0] $$
over the binary field. Its polar form is $B$. At $u=0$ there are 24 charges of value one. For each of seven nonzero $u$ and four colors $c$, exactly four values of $v$ work. Thus the population has 136 charges. A pair with positive comparison has a positive third by $Q(x+y)=Q(x)+Q(y)+B(x,y)$.

Fix $a,b,a+d_i$. Their span has perpendicular $\langle d_1,d_2,d_3\rangle$. Restorations preserving their named comparisons replace $e_i$ by $e_i+\sum_jd_jX_{ji}$. The quadratic values force $X_{ii}=0$, and the old mutual pairings force $X_{ij}=X_{ji}$. Conversely each such shear fixes the survivors and preserves $Q$, and hence transports every positive formation step. The common construction proves generation, so the eight choices really do generate the same completed population. Use a calibrated second preparation to read relative coordinates $x=(X_{12},X_{13},X_{23})$. This is the first explicit reference assumption.

A singleton cut summed modulo two reads one vertex degree. Only two degrees are independent. Write
$$u=x_0+x_1,\qquad v=x_0+x_2,\qquad g=x_0.$$
The third degree is $u+v$. At each fixed $(u,v)$ both values of $g$ are possible, related by flipping the whole triangle. In the separate-edge version of COPY two cuts can directly read all three bits. Here the parity electronics discards exactly one bit. The [sparse law theorem](Support.md) treats still another experiment in which we know whole histograms of separate cut replies.

## 2. Attach a relative clock

Let $h=p+2z\in\mathbb Z/4$ with $p,z\in\{0,1\}$. The geometric label $p$ forgets a half-return. The three public bits are $r=(p,u,v)$. Now let a relative comparison supply $t=z+g$ modulo two. This is invariant under the simultaneous half-return and triangle flip. Fixing $(r,t,g)$ specifies $h=p+2(t+g\bmod2)$ and $x=(g,u+g,v+g)$, a bijective parametrization of the 32 cases. No absolute half-return detector is assumed.

Consider the following total command maps. All keep $r$ unchanged.

| Command | $(t,g)$ after update | Operation in the original coordinates |
|---|---|---|
| $I$ | $(t,g)$ | wait |
| $A$ | $(t,g+1)$ | simultaneous triangle flip and half-return |
| $R$ | $(t,0)$ | replace both hidden labels by their representative with $g=0$ |
| $F$ | $(t+g,g)$ | apply a half-return precisely when $x_0=1$ |

$F$ is an added coupling. Availability of the formula for $x_0$ in the analyst's coordinates does not give an internal controller this operation. It is a hypothesis on the actuator, and there is no instruction permitting a direct read of its control line. This is the distinction the conditional transfer and permission tests of J055–J063 and C024–C032 require us to retain.

## 3. Compute the quotient exactly

Public readout $r$ always has eight classes. Every command leaves it unchanged. Appending any word gives no new test. Reading $(r,t)$ with only $I,A,R$ gives sixteen classes by the same argument. Even perfect implementation of the nontrivial involution $A$ is observationally silent there. Admitting $F$ yields
$$ g=t_{\rm before}+t_{\rm after},\qquad z=t_{\rm after}. $$
With both readout and coupling there are exactly 32 classes. Thus granting either resource in isolation and granting them jointly have different effects. [The native results](receipts/joint.json) compute the four class counts $8,8,16,32$ from the unreduced tables.

Now ask whether $A$ actually fired. The histories $I$ and $A$ beginning at a common state have the same $(r,t)$ forever under the restricted menu. With $F$ admitted and the initial $g$ known, the final $g$ detects the difference. With an unknown initial $g$, the histories starting at $(r,t,0)$ and $(r,t,1)$ and executing $I$ and $A$ respectively have identical **full** endpoints. Even the 32-class experiment fails to distinguish that pair. One binary occurrence label suffices under this two-route promise. Replace the target by the parity of arbitrarily many flips and a running parity bit suffices. Asking for the entire length-$n$ choice sequence costs $n$ bits from unknown starts because every sequence reaches any proposed endpoint from a suitable start. This is the same quantifier behind P041's erased decision strings.

## 4. Use a noisy instrument and charge a common preparation

Retain $r$ exactly. Each read of $t$ reports the wrong bit with probability $1/4$, independently conditional on the current case and the prior transcript. The read is nondisturbing at the level of these labels. The physical condition is one input system of dimension $D$ with all later apparatus independent of the start. No outside register may retain a start-dependent copy. The experiment reads $n$ times, executes $F$ once, and reads $n$ more times. Take odd $n$. The decoder takes majorities for $t$ and $t+g$. From the two majority answers it reconstructs a proposed full label. Its success probability for each start is
$$ P_n^2,\qquad P_n=4^{-n}\sum_{j=0}^{(n-1)/2}\binom nj3^{n-j}. $$
This particular finite protocol has a sharp implication even for quantum memory. Pull the decoder's 32 possible guesses back to effects $E_i$ on the initial system. The adjoints of the common instruments propagate a positive effect to a positive effect, and the complete outcome sum is identity. Hence
$$32P_n^2=\sum_i\operatorname{Tr}(\rho_i E_i)\le\sum_i\operatorname{Tr}E_i=D.$$
For $n=17$ the left side is $31.2122823666\ldots$. An integer dimension therefore satisfies $D\ge32$. A register of 32 basis states implements every map here and the noisy readout, with fresh independent noise. In particular for a deterministic command $f$ use the Kraus operators $|f(i)\rangle\langle i|$ over the input basis, and for a read use diagonal square roots of the conditional response probabilities. The normalization follows column by column. Thus **32 is exact for this experiment even with a quarter error on each hidden-bit response**. The 17 choice is a sufficient block length, not a lower bound on all protocols.

A weaker promise of correct single-read marginals fails. Give both blocks the same persistent fair-or-flipped flag, with flip probability $1/4$. All marginal error rates are correct and the two outputs reveal $g$ exactly by cancellation, yet the absolute $t$ receives just one noisy observation no matter how often it is read. Independent start-dependent systems for the two blocks would also invalidate the dimension argument. The [carrier proof](Carrier.md) identifies where the common-cut requirement enters.

## 5. Charge the executor instead of the observer

Require a fixed permutation per command on a finite collection of slots, a surjective projection onto the 32 labels, one chosen launch slot per label, and correctness through $T$ actions. Here the output is the exact logical label. This replaces the noisy observer by an explicit reversible simulation task.

Let $m_j(y)$ be the minimum demands from states reached through at most $j$ actions. Initially they are one. A permutation must send distinct input slots to distinct output slots. For each command $f$, all slots at its logical predecessors need space above $y$. Keeping the old slots as well gives
$$m_{j+1}(y)=\max\left(m_j(y),\max_f\sum_{x:f(x)=y}m_j(x)\right).$$
The maximum over commands, rather than a sum, is justified because they act by different permutations. To attain the counts reserve nested initial segments in every output fibre. At stage $j+1$, for each command extend its already defined injection on the previous segments to the newly required domain slots. Old images already lie in the new target segments and the recurrence counts all needed images, so unused target positions suffice. Finally complete each partial injection to a permutation of the total slots by bijecting the two complements. This proves attainability with fixed actions at every time.

By symmetry the demands depend only on $g$, written $(a,b)$ for zero and one. $F$ permutes each stratum. Adding only $R$ to $I,F$ gives $(a+b,b)$, hence $16(T+2)$ slots. Adding $A$ as well gives $(a+b,\max(a,b))$. Starting at $(1,1)$ keeps $a\ge b$ and yields
$$
\begin{array}{c|c|c}
\text{commands}&\text{exact slots at }T& T=17\\ \hline
 I,F &32&32\\
 I,F,R &16(T+2)&304\\
 I,F,R,A &16\,\mathrm{Fib}_{T+3}&108240
\end{array}
$$
with $\mathrm{Fib}_1=\mathrm{Fib}_2=1$. The fully distinguishable predictive machine has 32 states in all three cases. The reset collapses histories, the simultaneous flip moves demand back into the resetting input, and the controlled half-return exposes the triangle bit to the comparison. Those are three distinct causal roles.

[Executable construction](joint.py) · [Independent recurrence and probability checks](joint.log) · [Native receipt](receipts/joint.json) · [General reversible growth proof](../Derivations/Growth.md)
