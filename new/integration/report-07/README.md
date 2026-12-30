# Obelisk 07 · Identified ports and quantum precision

[Interactive atlas](index.html) · [Contact and inverse](figures/01-joins7.png) · [Guard geometry](figures/02-guards7.png) · [Precision and rate](figures/03-scale7.png) · [Selector obstruction](figures/04-decide7.png) · [Legal graph](figures/08-banks.png) · [Bloch channel](figures/19-experiment.png) · [Open interval](figures/20-proof.png) · [Parallel and sequential](figures/21-parallel.png)

Continuation of ef1402f45a116c960ba42bbe35e7c62300e22e96. The closed device receives legal letters one at a time. One initial preparation, one fixed permutation or unitary per letter, and one common decoder per terminal request. All persistent coordinates count. There is no fresh randomness, released symbol, free receipt, supplied history or extra inverse command. The horizon may be built into the device. Accuracy is worst-case trace distance on the actual prepared state at every demanded stop. A missing command is a promise. The new constructions use independent generators. No foundational rule has changed.

## The result on the original ten vertices

Let $D_Q$ be quantum dimension, $T$ the horizon, $L=\ln(1/\varepsilon)$ and $r=\ln L$, with tolerance below a fixed ceiling strictly inside $1/\sqrt8$. **Natural logs** are used here. Divide log dimension by $\ln 2$ for bits. With $r/T\to c\ge0$, the exact rate is
$$
 \lim\frac{\ln D_Q}T=
 \min\left\{\ln(4/3),\ \inf_{s\ge1}\left(sc+\ln(1+p_s^s)\right)\right\},
 \qquad 1+p_s^s=2(1-p_s)^s,\quad 0<p_s<1/2 .
$$
The rate reaches its zero-error value exactly for $c\ge c_*$, with **$0.109445<c_*<0.109446$**. Linear memory bits begin already at any fixed positive $c$. A constant-factor dimension law $D_Q=\Theta((4/3)^T)$ is proved when $L=\Omega((4/3)^T)$ and at zero error. The rate theorem alone does not bound the prefactor. At or above the midpoint one state suffices.

The mechanism is that the two components left by a position reset carry different side separations. A legal gate acts on a different span. Both letters can use the same slots in their image. The lower proof pays for the same sharing by pairing intervals of log precision of the actual future tests. Neither internal recoverability hypothesis of Report 06 is assumed.

* **Sublinear bits** occur exactly when $r=o(T)$. If $r=T^b$ with $0\le b<1$, the exact power of $\ln D_Q$ is $\max(1/2,b)$. For $1/2\le b<1$ the sharp equivalent is $(1-b)T^b\ln T/\ln\ln T$. More general schedules are in 01. A logarithmic gap remains in some lower precision regimes. At fixed interior tolerance $\log D_Q=\Theta(\sqrt T)$.
* Mixed classical memory still requires $\Theta(\min(T,\sqrt{TL}))$ bits. Definite classical memory costs $\Theta((4/3)^T)$ **points** below the midpoint. No storage for a commanded classical history is given to the terminal decoder.
* **Non-nested guards.** In the finite presentations of 04 each watch can be invalidated by several overlapping writes. At fixed positive interior error an acyclic ancestor graph of depth $d$ gives $\Theta(T^{d/(d+1)})$ bits. Feedback reaching the bank gives linear bits. Irrational powers are demonstrated only with an external nonregular calendar. Classification on arbitrary finite graphs remains open.
* **Identified ports.** The joint relation is a join over the shared value. Common answers, a Hall matching and cross-inner-product consistency address different physical questions. Two locally fair ends can carry just the latest parity while a literal reversible implementation on both possible seeds needs $2^{T+1}$ dimensions. The global relation need not contain any historical proposition.
* **Bloch.** Under the competitive cost ceiling every unused-sign row has Holevo information above $0.0487$ bit. Two projections suffice to prove this without a dimension bound. The unrestricted hidden-predecessor interval remains $1.270450366546<R<1.270541306944$ bits per update. The classical balanced-flow penalty $I(I;A\mid J,Y)$, conditioning results, dimension obstructions, and grouped versus sequential separations remain as stated in the [ledger](../capacity/Ledger.md).

## Numbered proofs

1. [Schedules and powers](01-crossover.md) states the unrestricted transition and interior equivalent.
2. [Adaptive pairs](02-routing.md) gives the reversible construction, including the actual side-independent launch.
3. [Cropped volume](03-volume.md) gives the matching leading constant at high sublinear precision.
4. [Overlapping writes](04-geometry.md) classifies a family with crossing guard sets and feedback.
5. [Gluing and carriers](05-junction.md) gives support, permutation and unitary tests, with [first](../pins/50.tsv) and [second](../pins/51.tsv) branch observations.
6. [Two selectors](06-jordan.md) solves the relaxed ambiguity problem and applies it to each row.
7. [Full volume](07-base.md) controls the exact dimension prefactor at very high precision.
8. [Exact rate and achievability](08-rate.md) shares slots across letters by ordering their precision requests.
9. [Paired interval converse](09-converse.md) proves the same variational rate without prescribing an internal code.
10. [Threshold certificate](10-certificate.md) checks the whole real half-line and 61 rate samples.

## Evidence and replay

The general theorems are written proofs. [Rational routing](precision.py), [graph and transport controls](controls.py) and [matrix interval checks](intervals.py) exercise finite specializations. [Arb threshold checks](rate.py) enclose the rate curve and [Arb supporting lines](jordan.py) certify 2,675 selector cells. [Lean](Boundary.lean) proves 14 finite lemmas. [Native Obelisk](Boundary.obl) evaluates 12 finite judgments, each also tested after reversal for its sole rejection. [Control receipt](certificates/finite.log). The analytic results have not been formalized end to end.

The [builder](build.py) embeds the data without a network dependency. The [browser checks](render.py) cover every displayed guard menu and inverse fibre, all new slider values, earlier fixtures and four viewport widths. Curves of powers show asymptotic exponents. The rate panel displays certified point intervals with interpolated lines. The earlier precision grid retains its finite Report 06 budgets. [Render receipt](certificates/render.log) · [Complete replay](certificates/replay.log) · [Verifier](verify.sh). With the bundled engine built and B set as in the archive, run

~~~sh
bash new/integration/report-07/verify.sh --render
~~~
