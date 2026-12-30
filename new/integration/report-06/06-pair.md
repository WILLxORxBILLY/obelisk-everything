# 06 · How incompatible must the hidden-origin decisions be?

## Theorem 6 · Four tests and a quantitative tradeoff

At a fixed readable destination use the exact two-qubit problem and notation of [Report 05 §04](../report-05/04-selector.md). The predecessor $i$ is hidden, the two independent sign bits form command $z$, and $M_z$ is the fair mixture of its two orthogonally encoded origins. Write $Y$ for the terminal output and $M$ for all the encoder memory. Use the uniform information diagnostic, without supplying the decoder with these inputs. Let
$$
 C=1+I(z;M),\quad B_0=I(z;Y)=S(b\otimes b)-S(m),\quad g=C-1-B_0.
$$
Here $b=(I+X/5)/2$, $u_\pm=b\pm 2Z/5$, and $m=(u_+\otimes b+b\otimes u_+)/2$. Each command has outputs $u_a\otimes b$ and $b\otimes u_c$ for its two origins. Put $\Delta=S(b)-S(u_+)$ and $J=S(m)-S(u_+)-S(b)$.

Choose **any** two distinct commands $z,w$. Let a proof measurement know this unordered pair but not which command was used. Its task is to guess $F=i$ or, in the flipped test, $F=i\oplus\mathbf1_{\{w\}}$. Take the best binary POVM and denote its fair error by $p$. Define $X$ to be the average command Holevo information at output given $F$ on this pair, and $Y_2$ the command Holevo information at output when the origin is forgotten. Then
$$
 \boxed{h_2(p)\ge X-Y_2-2g.}
$$
At $C\le 1.270541306944$ this forces the following strict lower bounds, in **every** dimension.

| Pair | Label | $X$ | $Y_2$ | $p$ exceeds | $C$ exceeds if $p=0$ |
|---|---|---|---|---:|---:|
| One sign differs | same | $\Delta/2$ | $E$ | 0.016434 | 1.33100166 |
| One sign differs | flipped | $J$ | $E$ | 0.016552 | 1.33135074 |
| Both differ | same | $\Delta$ | $B_0$ | 0.046555 | 1.40633130 |
| Both differ | flipped | $J$ | $B_0$ | 0.000076 | 1.27112026 |

Here $E=S((b+Z/5)\otimes b)-S(m)$. No two commands can share a selector even on their occupied supports, in either orientation. Moreover they cannot approximate that structure arbitrarily well. Equivalently if $H_z=\tau_{0z}-\tau_{1z}$, both $\|H_z\pm H_w\|_1$ must be below $4(1-2p_{\rm table})$ for the corresponding test, by Helstrom. A common measurement with different arbitrary postprocessings for each command is a different hypothesis.

### Proof

The two-selector pinching test previously excluded a small disturbance of the **overall mean** on two commands. Instead keep their common decision problem and charge the information loss **within** that pair. Partition the four commands into it and the complementary pair. The chain rule and data processing on the partition and both conditional terms give
$$
 2g\ge I(z;M\mid\text{chosen pair})-Y_2 .
$$
Here and below the command variable within the pair is fair. On that pair $F$ is fair and independent of the command. The same-command support separation gives $I(F;M\mid z)=1$. Expand joint information in the other order, apply data processing to each conditional output and the binary Fano inequality to the optimal guess,
$$
 1+I(z;M)=I(F;M)+I(z;M\mid F)\ge 1-h_2(p)+X .
$$
Combining proves the bound. The two inequalities may use different comparisons on the same input. No nondisturbing joint measurement is assumed. A sign change is a local bit flip fixing $b$. In the same-label case each changed coordinate contributes $\Delta/2$. In the flipped case the two means conditional on the label are each unitarily equivalent to $m$. The pair output mean is a product with one field halved for adjacent commands and is $b\otimes b$ for opposite ones. These computations give the table. [Arb verification](pairs.py) encloses its constants and the binary entropies at the displayed rational thresholds in [integer brackets](certificates/pairs.json).

The summed version is stronger when both pairs are constrained. For any fixed partition and either orientation per pair,
$$
 2g\ge\sum_{\rm pairs}[X-Y_2-h_2(p)]_+.
$$
In particular the lower bounds on $p$ also hold for **averages** of the local optimal errors over times and readable destinations in a competitive sequential device, in the liminf sense, by concavity of $h_2$ and the entropy telescope of Report 03. For that use average the local inequalities with the uniform diagnostic after the first update. The mean cost has limsup at most the rate and the same fixed tests are used in every ensemble. Vanishing-error statements refer to the corrected exact ensembles as in Report 05. This is a constraint on candidate optimizers and their limits. The unrestricted zero-price interval $1.270450366546<R<1.270541306944$ remains open. The argument neither bounds the environment dimension nor changes the classical balanced-flow penalty $I(I;A\mid J,Y)$.
