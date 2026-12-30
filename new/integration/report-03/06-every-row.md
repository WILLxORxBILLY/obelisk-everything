# 06 · Even one tied predictive row is expensive

The earlier [stability obstruction](../report-02/04-refinement.md) constrained an average over four rows. An encoder could in principle spend that allowance entirely on three rows. We now exclude this at competitive rates, even when the least split row can change with time and destination.

## Theorem 5 · Four separate inequalities on the same ensemble

At a fixed destination write $e_r=I(L;M\mid I=i,S=s)$ at row $r=(i,s)$ under the independent uniform law. The sign $L$ is still uniform at each row. Use $B=b\otimes b$, $m_{ac}=B+(ad\otimes b+c b\otimes d)/2$, and define
$$
 L_0=1+S(B)-S(m_{++}),\qquad g=S(B+d\otimes b/2)-S(m_{++}),\qquad
 \kappa=\Delta/2-g=0.12115913855628\ldots .
$$
Here $L_0$ is the averaged-state information lower bound, not the stronger polynomial certificate. For **every** row of the same exact ensemble,
$$
 \boxed{C\ge L_0+\tfrac12\,[\kappa+e_r/2-\sqrt{2e_r}]_+.}
$$
In particular a single zero gives $C\ge1.33100166149823\ldots$. Any uniform cost at most 1.270541306944 requires **every** $e_r>0.00778944$ bit. No symmetry of the encoder or dimension restriction is assumed.

**Proof.** It suffices to explain row $(0,+)$, since inputs and outputs can be relabelled before applying the proof. Decompose the uniform information by the first sign $A$. Let $C_a=I(I,c;M\mid A=a)$, with $c$ the second sign. The average output given $A=a$ is $B+ad\otimes b/2$. Data processing gives
$$
 I(A;M)\ge L_0-1-g,\qquad C_a\ge 1+g.
$$
Indeed within fixed $a$ first take information about $c$ via the joint output. Given both signs, orthogonality supplies the entire origin bit. Both sign-conditioned bounds hold simultaneously and $C=I(A;M)+(C_++C_-)/2$.

For $A=+$ take the other chain order. The origin-zero states $X_t=\tau_{0,+t}$, $t=\pm$, give $e_r$ about $t$ and have average $X$. The origin-one states $Y_t=\tau_{1,+t}$ give at least $\Delta$ about $t$ via the decoded second qubit and have average $Y$. Thus
$$C_+\ge I(I;M\mid A=+)+(e_r+\Delta)/2.$$
At each $t$ the support projector of $Y_t$ annihilates $X_t$. On $X$ its yes probability is at most $e_r$ because yes identifies the fair bit as $-t$, so the mutual information of this binary test is at least its yes probability. Root fidelity is nondecreasing under the test, giving $F(X,Y_t)\le\sqrt{e_r}$. Concatenating the two rectangular square roots of $Y_t/2$ and using the trace norm triangle inequality gives
$$F(X,Y)\le [F(X,Y_+)+F(X,Y_-)]/\sqrt2\le\sqrt{2e_r}.$$
The fair binary Holevo bound $I(I;M\mid A=+)\ge1-F(X,Y)$ was proved in [Report 02 §04](../report-02/04-refinement.md). Combine the two estimates of $C_+$ and the unaffected bounds for $C_-$ and $I(A;M)$. The test uses $t$ as a proof index, never as input to the real decoder. If $X_+=X_-$ the entire common support is orthogonal to both $Y_t$ and the bound on the origin term is exact.

## Sequential consequences

Let $m_{tj}=\min_r e_{tjr}$ on the physical memory averaged over the earlier uniform histories as in [03](03-information.md). This is a different minimization at each time and destination. By the projection, correction and dimension-independent continuity argument there, each inequality survives with a uniform $o(1)$ loss in the physical ensemble. Write $f(x)=[\kappa+x/2-\sqrt{2x}]_+$, decreasing and convex on $[0,1]$. Telescoping gives
$$
 \frac{\log_2 D_T}{T-1}\ge L_0+\frac12\operatorname{avg}_{t,j} f(m_{tj})-o(1)
 \ge L_0+\frac12 f(\operatorname{avg}_{t,j}m_{tj})-o(1).
$$
Consequently at limsup rate at most $U=1.270541306944$,

* the liminf of the mean of the **minimum** split is at least $2(1-\sqrt{1-\kappa+2(U-L_0)})^2>0.00778944$ bit,
* for each individual destination its time mean has liminf above 0.00775773 bit by keeping only its contribution and replacing 2 by 4 in that formula,
* the upper limiting fraction of time-destination pairs with even one tied row is at most $2(U-L_0)/\kappa<0.001968$. The same bound holds if tied means $m_{tj}\le\epsilon_T$ for any sequence $\epsilon_T\to0$. More generally use $f(\epsilon)$ in the denominator when positive.

In particular a scheme tying some row at a fixed destination at every update needs at least $L_0+\kappa/4>1.300711876859$ bits per update. Tying one at both destinations costs at least $L_0+\kappa/2$. These are converse bounds, with no claim that equality is attained. They apply to the actual physical memory, including registers inaccessible to the decoder. A small time-average does not imply an individual bound at every time.

[Source and interval checks](rows.py) · [Outward brackets](certificates/rows.json). Only the two- and four-dimensional output spectra and the preceding inequalities enter these figures. At the unrestricted 48-dimensional witness all four rows exceed the new thresholds. This obstruction does not close the unrestricted 90.940398-microbit gap.
