# Two tests for a reusable receipt

[Fixed starting weights](Cells.lean) · [Directed walks](Paths.lean) · [Entropy limits](Process.lean) · [Replay](replay.sh) · [Lean output](lean.log)

The same signed excess answers two different questions. With an ensemble of starts, sum over the starts behind each visible label. With one continuing run, sum over the visits carrying that label. For example, give two states opposite signs and one common label. With equally weighted starts, allowing both a swap and a hold preserves fairness after every public action word. Holding on one state forever fails the visit test. With only the swap and starting weights three to one, the initial label fails the first test and every trajectory visits both signs equally in the limit.

## 1. Keep the original starts

Give the finite starts $i$ nonnegative weights $w_i$, a public label $R(i)$ and a bit $Y(i)$ with sign $s_i=(-1)^{Y(i)}$. Let $M_l$ and $D_l$ be the mass and signed mass behind label $l$. For $H(t)=\operatorname{binEntropy}((1+t)/2)$, **maximum_iff**, **defect_maximum** and **fair_quarter** identify the same condition $D_l=0$ for every $l$ in three ways.

* The conditional entropy times total mass is $\sum_l M_l H(D_l/M_l)=(\sum_i w_i)\log 2$.
* The defect is $U=\sum_l M_l(1-(D_l/M_l)^2)=\sum_i w_i$.
* On every occupied label the square of $(2P-I)T$ is minus identity on the span of the constant and the sign, using the [weighted operators](../../marked/lean/Lean.md).

Zero-mass terms contribute zero. The entropy is in nats. Division by $\log 2$ gives bits. In **packet_crossing**, use the active starts with total mass $4/147$, retain their old names as part of $R$, and keep the known flat cells separate. At the [fixed depth](../../marked/Geometry.md) $6/7$, Lean checks
$$
3((6/7)^2+U)^2=64U
\quad\Longleftrightarrow\quad
\sum_l M_l H(D_l/M_l)=(4/147)\log 2.
$$
The polynomial after subtraction factors as $(U-4/147)(3U-2916/49)$. The second root exceeds the available mass. The packet masses and depth are inputs.

For arbitrary deterministic actions $T_a$, **descent_iff** says an update $R(T_a i)=u(R(i),a)$ exists exactly when equality of labels survives each action. No linear structure is required. A public policy can read every earlier action and label, plus the current label. **public_history** and **history_iff** prove that the full transcript at any finite horizon is determined by its initial label and retains precisely the initial fairness test for a fixed target.

For a moving target, **all_words_iff** tests each common word $v$ by the signs at $T_v i$, still weighted on the original starts and grouped by the initial label. This is equivalent to allowing a separate word, even a separate length, for each label. **adaptive_future** applies this test to the terminal sign given the whole transcript. By **conserved_iff** the test reduces to initial fairness if each action preserves the sign. A private choice of action or an extra observed status can refine the record further.

## 2. Count visits on every legal walk

Take a finite directed graph with a nonempty strongly connected vertex set. Each edge $e$ specifies its source, destination, public receipt $R(e)$, sign $s(e)$ and nonnegative exposure $w(e)$. Parallel actions are allowed. Include the state needed for legality and observation in the graph. For each label form
$$
r_l(e)=\mathbf 1_{R(e)=l}w(e)s(e).
$$
The criterion **Balanced** asks for one function $P_l$ per label satisfying $r_l(e)=P_l(\mathrm{dst}(e))-P_l(\mathrm{src}(e))$. The following are equivalent.

1. These potentials exist.
2. Every closed walk has maximal conditional entropy under its weighted edge counts.
3. Every stationary edge law $\mu$ has maximal conditional entropy with weights $\mu(e)w(e)$.
4. Along any sequence of finite walks, each label whose exposure tends to infinity has entropy tending to $\log 2$.
5. Along any sequence with total exposure tending to infinity, the aggregate conditional entropy per unit exposure tends to $\log 2$.

The proofs are **closed_iff**, **loop_maximum**, **stationary_maximum**, **receipt_limit_iff** and **aggregate_iff**. The statements about zero total exposure use equality of entropy times mass to zero. **local_balance** identifies stationarity with equal incoming and outgoing mass at each vertex. **stationary_iff** obtains necessity from normalized counts on a single loop at a time. Testing just one stationary law can miss a bad loop.

**root_tests** needs at most $|V|+|E|$ closed walks. Pick paths $A_x$ from a root to $x$ and $B_x$ back. Test $A_xB_x$ for each vertex, then $A_x e B_y$ for each edge $e:x\to y$. Subtraction gives the potential $P_l(x)=\sum_{A_x}r_l$. This argument can be run separately inside each strongly connected component.

## 3. Finite records and rates

For a walk $p:x\to y$, let $M_l,D_l$ now count weighted visits. By **Walk.telescope** and **sharp**,
$$
D_l=P_l(y)-P_l(x),\qquad |D_l|\le K_l=\max P_l-\min P_l .
$$
Each bound is attained on some walk. A nonzero loop sum grows linearly on repetition, and its signed mean stays fixed. For an arbitrary target mean $a$, **Walk.ratio_bound** and **mean_limit_iff** apply the same argument with $s-a$ in place of $s$, giving error at most $K_l/M_l$ when $M_l>0$.

The entropy chord from a fair sign to a pure sign gives **cell_gap**. Summing it in **Walk.gap_estimate** yields, for total exposure $M>0$,
$$
0\le\log 2-\frac1M\sum_l M_l H(D_l/M_l)
\le\frac{\log 2}{M}\sum_l |D_l|
\le\frac{\log 2}{M}\sum_l K_l.
$$
This explains why the aggregate limit allows rare labels. Exact equality on closed walks need not hold on open prefixes. The entropy describes the weighted histogram of sign and receipt. A deterministic alternation on a two-cycle with one label already attains one bit per visit in this histogram while its next sign is predictable from the previous sign.

## Replay

Set `MATHLIB` to a prepared checkout of `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. Optionally set `WORKDIR` to an existing directory for temporary builds. Run `bash replay.sh` from this directory. It rebuilds [Bridge.lean](../../marked/lean/Bridge.lean) and all three sources under Lean 4.36.0 with warnings treated as errors. All 51 new theorems report only dependencies from `propext`, `Classical.choice` and `Quot.sound`. The calculation requires neither a randomizer nor an assumption of independent visits.
