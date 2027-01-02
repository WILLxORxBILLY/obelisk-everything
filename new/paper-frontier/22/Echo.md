# One read, two uses, or no finite guarantee

## A calibration-free test for the trace sector

This is a different resource from grade comparison. Assume ordinary black-box calls to a channel on the full nondegenerate extension, without a controlled invocation or access to its environment. Keep the [same source convention](Access.md#apply-the-recovered-algorithm). Suppose the promised grade action is either $I$ or $T_r$ and the channel is an in-bank signed word. The desired bit is $t=0,1$ respectively. The exact form is
$$
 \Phi_{b,t}=\operatorname{Ad}(J_b R_r^t),\quad b\in V,\quad
 R_r=(1+J_r)/\sqrt2 .
$$
Indeed the character correction in [the extension argument](Access.md#where-the-quadratic-cost-survives) gives this form, and all corrections are obtainable by actor squares once both sectors occur. The promise concerns the map, independent of how the black box is compiled. The minimax lower bounds allow arbitrary hidden corrections, with no promised length filter on $b$.

**One use is useless in the worst case.** Merely allowing both $b$ and $b+r$ suffices. Average those two possibilities equally. Their relative action is $Z=\operatorname{Ad}J_r$. The map $(I+Z)/2$ projects onto the commutant of $J_r$, where $\operatorname{Ad}R_r$ is the identity. The averaged channels coincide exactly, even on an entangled input. For every test the average success over the four alternatives under equal weights is $1/2$, hence the minimum is at most $1/2$. A random guess attains it if randomness is supplied. This is a mathematical hard distribution, not a derived physical probability.

**Exactly two stable uses suffice with one binary readout.** All $J_b$ commute with $J_r$ and square to scalars. Thus
$$\Phi_{b,t}^2=Z^t.$$
Supply a self-adjoint Pauli involution $P$ anticommuting with $J_r$. For instance take a singular off-sheet lift by declaring $Q(e)=0$ on the extension, or multiply a skew lift by the complex phase $i$ in the complex model. Prepare $(I+P)/D$, reuse the box on the same system, and read $P$. The outcome is deterministically $(-1)^t$. No entangled ancilla or numerical estimation is required. The price is two invocations, the re-used system, preparation of a definite off-sheet observable and its terminal read, plus stability of the operation. If a word of length $m$ is the box, this consumes $2m$ elementary rotations. It is not a shortcut for compiling the first application.

There is no separation on the in-bank operator algebra alone even with stable uses, because $R_r$ acts identically there. If the calibration may be chosen anew adversarially each time, no finite number of ordinary adaptive calls suffices in the worst case. Independent fair flips along $r$ give identical averaged channels at every step, so induction preserves equality of any retained laboratory state. This is the source-binding issue in the old order-of-products experiment in a concrete supplied representation.

## Sharp one-shot and drift laws

For a known nonempty possible set $A\subseteq V$ with the same promise under either bit, the exact one-use worst-case success under the complex model is
$$
 \begin{cases}
 1/2 & A\cap(A+r)\ne\varnothing,\\
 (1+1/\sqrt2)/2 & A\cap(A+r)=\varnothing.
 \end{cases}
$$
The first line is the preceding obstruction. Otherwise use a maximally entangled pair and vectorize unitaries with normalization $D^{-1/2}$. Distinct $J_b$ give orthonormal vectors by nondegeneracy (conjugation negates any nonidentity grade for some axis). Distinct possible $b$ occupy mutually orthogonal planes with bases $J_b,J_bJ_r$. Inside a plane the candidates are $(1,0)$ and $(1,1)/\sqrt2$. The positive and negative eigenspaces of the difference of their projectors give equal conditional success $(1+1/\sqrt2)/2$. Take the direct sum of those binary measurements, extending arbitrarily on unused space. Holding even one $b$ fixed gives the matching upper bound by the deterministic channel distance. This uses a reference system of dimension $D$ and a calibrated joint measurement. The result does not price constructing that measurement.

Allow exactly two uses with initial $b$ unrestricted and the second calibration $b+\delta r$, where $\Pr(\delta=1)=p$ is now **supplied**, independent of the initial case. The optimum, even among adaptive two-call tests, is
$$P_{\rm worst}=\max(p,1-p).$$
Sequential composition gives $Z^{t+\delta}$, so correct the observed bit by the more likely value of $\delta$. For the upper bound randomize the first calibration by a fair radical flip. Decompose the drift into a fair flip of weight $2\min(p,1-p)$ and the majority deterministic value otherwise. On that fair component the flips at the two invocations are independent and fair, hence there is no information even adaptively. On the remainder success cannot exceed one. This proves sharpness including $p=0,1/2,1$.

The prior-art ingredients are Pauli twirling, two pure-state discrimination and repeated-unitary discrimination (compare [Acín, Statistical distinguishability between unitary operations](https://doi.org/10.1103/PhysRevLett.87.177901)). The contribution here is the calibration-set criterion and the exact persistent-versus-refreshed resource law for this radical extension. A deterministic F18 call or a native proof certificate does not itself supply a quantum channel, preparation, or a temporal correlation.

## Executable scope

[Echo.lean](Echo.lean) checks the signed two-coordinate dynamics, unknown sign cancellation, fresh drift and the arithmetic of the mixture. [Log](echo.log). [Native replay](echo/Echo.obl) specializes the always-hit off-sheet plane to X and J, with both initial sign calibrations in each sector. It multiplies signed words, tests the stable and flipped readouts and exhibits the occupied record collision under unknown drift. [Judgments](echo/native.json) · [Certificate](echo/Echo.cert.lean) · [Axioms](echo/cert.log). The channel minimax proof is written mathematics. The native source does not enact the channel.
