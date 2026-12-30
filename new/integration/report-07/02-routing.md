# 02 · A reversible amplifier that also uses the uncollected component

The old tape made each unused excitation a permanent expense. Here an excitation left behind by a position reset also **increases the distinguishability of the side** in that sector. Its time is still charged. This produces a finite worst-case count even when an uncollected branch of very small norm may never be abandoned.

## One local isometry

Use side bits $s=0,1$ for left and right. Write $\phi_s(h)$ for two unit vectors with real inner product $1-h$, for example
$$
 \phi_s(h)=\sqrt{1-h/2}\,|0\rangle+(-1)^s\sqrt{h/2}\,|1\rangle .
$$
In a slot with side separation $h$, the just-supplied position $i$ is encoded by
$$
 \Psi_{s,i}=\sqrt{1-z}\,\phi_s(h_0)\oplus(-1)^i\sqrt z\,\phi_s(h_1).
$$
For fixed $i$ this is an isometric encoding of the side pair when $h=(1-z)h_0+zh_1$. On the two inputs of a legal gate, $i=s$, the separation is instead $h_g=h+2z(1-h_1)$. A gate therefore transports those two vectors isometrically to one pair of separation $h_g$. On a position reset the two orthogonal summands can be sent separately to new pairs with separations $h_0,h_1$. The sign on the second summand is retained as a phase. No branch is measured.

Choose $h_0<h<h_g$ and put
$$
 d=h-h_0,\qquad z=\frac{h_g-h+2d}{2(1-h_0)},\qquad h_1=h_0+d/z .
$$
The two inner product identities are exact. If $h_g\le1$, then $0<z<1$ and $h_0<h_1<1$. The choice of the next position $j$ just specifies the next fixed-position encoding isometry. Choosing independent phase vectors without satisfying the second identity would fail on a legal gate.

## Clock and update law

Let $t$ be the time of the most recent position write, including the exit. Use $\alpha_t=(1-1/(4T))^t\ge3/4$ through the horizon. Write $h=\alpha_t H$ and freeze a sector when $H\ge1/2$. On freezing, $h\ge3/8>1-1/\sqrt2$. The two sides now have overlap at most $1/\sqrt2$, so one terminal isometry produces the two requested pure states with environment overlap $\sqrt2(1-h)$, tracing the environment only at the stop. Leave frozen data unchanged except for the clock.

For $H<1/2$, choose a function $F$ below. Set
$$
 h_0=\alpha_{t+1}H,\qquad h_g=\alpha_{t+1}F(H).
$$
A reset in the first summand leaves $H$ unchanged. A gate changes it to $F(H)$. A reset in the second summand records an event and changes it to
$$
 J_t(H)=H+\frac{H}{4T(1-1/(4T))z}.
$$
Call this last transition a marked reset. All formulas are at the **previous** position write. At the horizon a final pair needs no further position encoding. Until freeze, retain every gate bank in order and answer from the latest one, default zero. This gives a valid response whenever there is a demand. The frozen alternative needs only the side.

**There is no side oracle.** In a proof comparison at $x$ take the appropriate side vector with $H=\varepsilon^2/4$. Upper steps in the actual device keep just one point per layer. The actual exit writes the same left vector for both upper vertices. Its trace distance from either comparison vector is at most $\sqrt{2h}\le\varepsilon$. For each fixed word the rest consists of the same physical unitaries and terminal channel, so the discrepancy never increases. The comparison succeeds exactly by the routing identities. The actual input can have components outside the compared legal spans, where any fixed unitary completion is used. No test on these components or branch-dependent promise is assumed.

## Why the maps really extend

Use a slot label consisting of exit time, the gate bank string, an ordered list of marked reset times with the number of gates already used at each, and freeze time or an active flag. Together with the clock these reconstruct $H$ exactly. Ordinary resets leave it unchanged, each intervening gate applies the same $F$ irrespective of its date, and a marked reset uses the known date. Real-valued parameters specify fixed isometries on these finitely many slots. No register storing a real number is needed.

For each fixed command on a clock layer, distinct active input slots have disjoint output slots. A gate appends its bit, a new mark records the current time, and a new freeze is dated. Earlier frozen inputs are disjoint by date. At a given active slot a reset uses the direct sum isometry above, while a gate acts on just the two-vector legal span. Multiple histories with the same label need not have the same position. Both positions are covered by the reset map, and the gate guard gives exactly the stated legal pair. A fixed letter never needs to carry both the gate and reset maps. At most four dimensions per slot suffice. Completing on unused dimensions across disjoint layers gives one unitary per command. At a stop a block-diagonal channel discards sector coherences. Every occupied sector of the comparison vector answers every applicable demand. The actual preparation is pure.

If $G,W$ bound gate appends and marks on any branch, counting arbitrary dates for marks and nondecreasing gate counts gives
$$
 \ln D\le O(\ln T+G+W)+ W\ln(\mathrm e T/W)
$$
for $W\le T/2$, with the last term zero at $W=0$. Indeed there are at most $\binom{G+W}W$ lists of counts for fixed length $W$, plus the bank words, time fields and choice of length. No time field per gate appears. This distinction determines the leading coefficient.

## Quantitative schedule

All estimates below are for sufficiently large $T$. Let $0<p\le1/2$, $p^{-1}=O(\ln T)$, and put
$$
 F(H)=
 \begin{cases}
 H^{1-p}, & -\ln H>4\ln T/p,\\
 (\sqrt H+a)^2,&\text{otherwise},
 \end{cases}\qquad
 a=1/(16\sqrt{T\ln T}).
$$
In the first range $F/H>T^4$. In the second $F-H\ge2a\sqrt H$ and $H<1/2$. Thus $h_g>h$ and $h_g\le1$ in both. Marked resets also strictly increase $H$.

**First range.** Let $v=-\ln H$. Gates multiply $v$ by $1-p$. For a mark, $z\le2F(H)$ by the displayed formulas. Therefore $J_t(H)\ge H^p/(8T)$ and $v_{\rm new}\le pv+\ln(8T)\le2pv$. If $2p<1$, the total counts in this range obey
$$
 G_1\le1+\frac{r+O(1)}{-\ln(1-p)},\qquad
 W_1\le1+\frac{r+O(1)}{\ln(1/(2p))},
$$
since $v_{\rm initial}=2L+\ln4$. At $p=1/4$ the same estimates suffice for small $r$.

**Second range.** Gates add $a$ to $\sqrt H$. For a mark $z\le C(a\sqrt H+a^2)$ for an absolute constant $C$, since $H/T=O(a\sqrt H)$ here. For $H\le a^2$, a mark therefore multiplies $H$ by at least $1+c_1/(Ta^2)$, eventually at least two. There are $O(1+\ln T/p)$ such marks by the entrance threshold. For $H\ge a^2$, a mark increases $H$ by at least $c_2\sqrt H/(Ta)$. If it more than doubles $H$, the increase of $\sqrt H$ is at least $(\sqrt2-1)\sqrt H$. Otherwise it is at least $c_3/(Ta)$. The doubling steps number $O(\ln T)$, and the other steps number $O(Ta)$. This proves
$$
 G_2=O(\sqrt{T\ln T}),\qquad W_2=O(\sqrt{T/\ln T}+\ln T/p).
$$
All these bounds are pathwise, without a probability cutoff.

For $r=O(\ln T)$ use $p=1/4$. For $\ln T\ll r\ll T$, take $p=(\ln\ln X)^2/\ln X$ once this is below $1/4$. Then $G_1=o(M)$, $W_1\le(1+o(1))r/\ln\ln X$, and the charge $W_1\ln(\mathrm e T/W_1)$ is at most $(1+o(1))M$. The charge for the second range is $O(\sqrt{T\ln T})$. Add these using subadditivity of $w\ln(\mathrm e T/w)$. This proves the upper part of Theorem 1. In particular the logarithm of the accuracy logarithm can enter the resource cost even though no history of the supplied positions is available at the decoder.
