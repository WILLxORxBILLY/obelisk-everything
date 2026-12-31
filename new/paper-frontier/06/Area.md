# Z2 · A sharp entropy price for swept area

At a binary sign, [report 28, §1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/eb7f28180f018e5e8b059053a69194e41912d9c4/new/entropy-geometric-frontier-20261228/glue/Gauge.md#L5-L12) and [report 29, §1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/eb7f28180f018e5e8b059053a69194e41912d9c4/new/entropy-geometric-frontier-20261228/receipt/Gauge.md#L5-L17) identify an area loss with a weighted posterior square. Use the [meridian fold](../MAP.md#geometry-before-information), where the physical radius coordinate is $r$, depth $d=1-h$ and folded radius squared $s^2=r^2-d^2$. Take one positive law, a sign $T$, record $X$ and refinement $(X,Y)$. Write $b=E[T\mid X]$, $a=E[T\mid X,Y]$. Then the two folded areas are $\pi E(1-b^2)$ and $\pi E(1-a^2)$. Write their difference as $\pi v$. This gives $v=E(a-b)^2$. Zero mean uses the closure of the chart.

## Exact lower envelope

Use the redraw in [Cheng (47)](https://arxiv.org/pdf/2612.41194v1#page=28). In particular $Y=CD$, $T-Y-X$ and $a=E[T\mid Y]$. Write $g_0(z)=h((1+z)/2)$, in nats. For the full slack $S$ in their (38),
$$S\ge I(T;Y\mid X)\ge \log 2-g_0(\sqrt v).$$
The first inequality is [the slack identity](Cheng.md). For the second, use the convergent expansion
$$I(T;Y\mid X)=\sum_{\ell\ge1}\frac{E a^{2\ell}-E b^{2\ell}}{2\ell(2\ell-1)}.$$
Given $X$, put $w=E[(a-b)^2\mid X]$. The conditional moment difference is at least $(b^2+w)^\ell-b^{2\ell}\ge w^\ell$ by Jensen. Average and apply Jensen again. For $v>0$, equality in this second bound occurs precisely for $b=0$ and $|a|=\sqrt v$ almost surely. Necessity follows already from $\ell=2$ by constancy of $w$, vanishing $b^2w$ and conditional constancy of $a^2$. At $v=0$ the information term vanishes.

**Sharp including the first step.** For each $v$ take $C$ a fair sign, $D$ and all outputs constant and $E[T\mid C]=\sqrt v C$. Then every other slack term vanishes. Thus this is the best possible function of the area alone for binary mixture labels. At $T$ a conditional copy of binary $A$ this yields a valid strengthening of the four-variable inequality, without claiming that same optimality. With full support the paper's Cor. 4 additionally requires $A$ independent of $CD$ and of $B$ separately, and $C,D$ independent both unconditionally and given $B$.

**Local version.** For testing two events of total probability $m>0$ inside a common record, condition on their union and use actual posterior weights. A swept area $\pi v$ contributed by that pair to the original experiment costs at least $m(\log 2-g_0(\sqrt{v/m}))$ in the corresponding weighted conditional information. Indeed disintegrating on the union multiplies the normalized variance by $m$. This bounds the global information for a target that records union membership as well as sign by the chain rule. No such inference is made from two unrelated tables. The eight fair contexts at the [counted December crossing](../MAP.md#geometry-before-information) have total mass $4/147$. Revealing their signs with common reliability $(1+z)/2$ costs exactly $(4/147)(\log2-g_0(z))$ for normalized sweep $4z^2/147$ when the address is already known.

## A complementary constraint from the gauge test

For the [Li–Zou flip](Gauge.md), let a classical record select an ensemble and preserve the same anticommutation relation on each branch. If $b$ is conditional site parity bias, the probability of guessing a prescribed bond sign, even chosen by branch, is at most
$$\tfrac12(1+E\sqrt{1-b^2})\le\tfrac12(1+\sqrt{E(1-b^2)}).$$
The last square root is exactly the folded radius from those conditional means. For a single flip the bound is attained at fixed absolute bias by the real positive qubit superposition with probabilities $(1\pm b)/2$, measured by the swap. A record of definite parity leaves at most a fair prediction. This uses compatible conditioning or explicit state preparation. A disturbance changing the state between the two experiments has no such posterior interpretation.
