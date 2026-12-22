# When the best generator is expensive to run

## A separation between two minima

This is the strongest connection in this study. It combines the noisy-parity program (01), exact and approximate reversible memory (11, D10, J11), entropy (F03, F07) and the cost of deciding a question late (J17). Its central distinction is operational.

Take $n\ge2$ variables in a finite group of size $q\ge2$. A fraction $t$ of the time draw uniformly subject to their ordered product being the identity. Otherwise draw independent uniform symbols. Call the law $P_t$.

Choose a finite ensemble of product distributions $Q_w$ with positive weights $\pi_w$ averaging to $P_t$. Ask two questions of the very same ensemble.

**Generation.** Under these weights, how much mutual information about the common label is revealed by a joint output? Its minimum over ensembles is Wyner common information $C_W$.

**Execution.** An external controller now chooses any sequence of supported labels. Each label applies a fixed reversible operation. After any one stopping time the machine must produce a single joint sample with law $Q_{\rm last}$ up to vanishing worst-case total variation error. Charge every register, allow no intermediate discards, and optimize the logarithm of the number of memory states per update for long horizons.

This is a requirement on the label-conditioned distribution. If only the average law matters, the decoder can always ignore the commands and sample $P_t$. The execution result would then have no content. A perpetual stream of readouts is a different problem as well.

## The three prices

Work in nats for this section. Divide by $\ln2$ for bits. Define $f(r)$ as the entropy deficit relative to uniform of a draw that copies one fixed symbol with probability $r$ and redraws uniformly otherwise. Write

$$g(t)=f(t^{1/n}),\quad \phi=\operatorname{conv}_{\rm lower}g.$$

With $\tau$ the end of its linear segment, set $\tau=0$ when there is no such segment. The proofs later in this report give

$$C_W(P_t)=n\phi(t)-f(t).$$

For a fixed ensemble, the reversible execution rate is the Shannon capacity of $w\mapsto Q_w$,

$$ R(Q)=\max_\nu I_\nu(W;X). $$

This follows from the last-letter theorem using diagonal output states. A sample from a classical channel is equivalent to such a diagonal output by measuring or recording in the designated basis. The same rate holds with a quantum carrier. In the classical upper construction the capacity center and all output states are diagonal. Use random shifts instead of the phase-and-shift design on diagonal inputs, keep the initial seed in the carrier and complete injections to permutations.

Let $R_W$ be the execution cost of a Wyner-optimal ensemble and $R_*$ the minimum execution cost over **all** product ensembles for $P_t$. Then
$$
R_W(t)=
\begin{cases}
0 & t=0,\\
C_W(P_{\max(t,\tau)}) & t>0.
\end{cases}
$$
For $0<t<\tau$ we obtain the strict separation
$$
C_W(P_t)<R_*(t)\le n g(t)-f(t)<R_W(t).
$$
For $t\ge\tau$ the two optimizations agree. At $t=0$ both are zero. The formula for $R_W$ and strict inequalities are deductions here. No priority claim is attached to them.

## Proof of the separation

The positive-radius components of every Wyner minimizer use the same radius $r$ and all center tuples whose product is the identity. At $t<\tau$ there is an additional uniform component. The equality analysis in the group chapters proves this assertion.

For *any* distribution of active centers, each conditional law has deficit $nf(r)$ and probability $(1+(q-1)r^n)/q$ of the identity event. Given this event probability, entropy is maximized by making all outcomes inside each part of the event partition equiprobable. Uniform active centers attain that maximum. If an inactive component exists, give the active group total weight $\beta$. Its optimized mutual information is

$$\beta n f(r)-f(\beta r^n).$$

This is increasing on $[0,1]$ when $r^n=\tau$. Indeed the defining tangency $r f'(r)=nf(r)$ gives $nf(r)/r^n=f'(r)/r^{n-1}> f'(r^n)$. Therefore the execution adversary chooses only active centers. Their tiny probability in the original mixture provides no protection.

For $0<t<\tau$, instead use all uniform constrained centers at the smaller radius $r=t^{1/n}$ with no inactive component. The maximum mutual information is $ng(t)-f(t)$ by the same event argument. This is strictly increasing in $t$ up to the join since $f'(r)/r^{n-1}> f'(r^n)$. Thus the competing implementation is strictly cheaper to run.

Every ensemble has capacity at least its mutual information under the specified weights. Equality at the optimum $R_*=C_W$ would therefore force a Wyner minimizer. This implication requires attainment. Keep at most $q^n$ components by Carathéodory applied to the probability vectors, since pruning cannot increase capacity. Pad shorter lists by duplicates. The fixed-size tuples of product laws and weights satisfying the mixture constraint form a compact set. Channel capacity is continuous in the tuple. Zero-weight entries of a minimizing list can be removed. This proves attainment and the strict left inequality.

## Sharp order at weak signal

A second deduction gives the small-$t$ order even without a closed form for $R_*$. For fixed $q,n$,

$$R_*(t)=\Theta_{q,n}(t^{2/n})\quad(t\downarrow0).$$

The upper bound follows from $f(r)=(q-1)r^2/2+O_q(r^3)$. For a lower bound write the $i$th conditional marginal as $U+\delta_{wi}$. The product-event probability minus $1/q$ for component $w$ is the sum of $\prod_i\delta_{wi}(x_i)$ over identity tuples. All other terms cancel by uniformity and zero total mass. Since its average is $t(q-1)/q$, some component has some marginal with

$$\|\delta_{wi}\|_1\ge [t(q-1)/q]^{1/n}.$$

The unconditional marginal is uniform. By convexity this component has a partner at least this far away in marginal norm. Using them with equal prior and applying Pinsker to each relative entropy to their midpoint yields
$$R_*(t)\ge \tfrac18[t(q-1)/q]^{2/n}.$$

For binary parity one can use $\mathbb E\prod_i\mathbb E[(-1)^{X_i}|W]=t$ to replace $t(q-1)/q$ by $t$ in this bound.

For $n\ge3$ the three rates thus have different orders as $t$ decreases to zero. Wyner information is linear in $t$, the best worst-case execution grows like $t^{2/n}$, and every Wyner optimizer has a nonzero limiting execution cost. This is a statement about the order of limits. First take long horizons at fixed positive $t$, then decrease $t$.

## Three ways to pay for noisy parity

OBELISKCHART

The horizontal axis is the probability of enforcing even parity instead of drawing three independent bits. The vertical axis uses bits throughout. The lower curve measures source information. The other two curves measure memory growth per reversible update. The optimum for execution lies between the lower and middle curves. At zero correlation a single uniform component suffices. The plateau is open at zero.

## A three-bit experiment

For three binary terminals the switch is $\tau=0.85213103\ldots$. The following figures are in bits. The middle column gives a feasible competing rate, an upper bound on $R_*$. It is not asserted to be optimal.

| $t$ | Wyner | Competing | Wyner-optimal execution |
|---:|---:|---:|---:|
| 0 | 0 | 0 | 0 |
| 0.0001 | 0.000291 | 0.004664 | 1.859151 |
| 0.001 | 0.002908 | 0.021676 | 1.859151 |
| 0.01 | 0.029016 | 0.101166 | 1.859151 |
| 0.1 | 0.283658 | 0.477380 | 1.859151 |
| 0.5 | 1.265698 | 1.374574 | 1.859151 |

At $t=0.001$ the alternative costs less than one eighty-fifth as much to execute, while revealing more information under the source law. The exact optimization of $R_*$ below the transition is open in this work. Restricting to symmetric ensembles would beg the key question, since adjoining symmetry images can increase channel capacity.

**Practical consequence.** Before selecting a representation, specify who gets to select rare commands, whether a history can be discarded and which statistic the machine must return. The same probability distribution supports sharply different costs under these choices.
