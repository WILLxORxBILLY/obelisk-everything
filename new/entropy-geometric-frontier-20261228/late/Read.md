# The cost of measuring before the question

[Underlying law](../reuse/Cycle.md) · [Premeasurement result](unread/Unread.md) · [Certificates](joint.py) · [Bounds](joint.log)

## 1. A sharp obstruction only one ten-thousandth wide

Take the same covariant optimum on the 512 phases, and now require the singleton reader to use **only the published symbol** and fresh private randomness. A deterministic postprocessing rule is more restrictive. For a specified channel $p_{iy}$ the exact frontier is a linear test, independently for each target $i$. Choose $0\le h_y\le1$ with
$$
 \sum_y p_{iy} h_y\ge 1-\delta,\qquad
 \sum_y p_{ky} h_y\le\delta\quad(k\ne i).
$$
These are actual conditional probabilities of answering yes. For Report 34's clean optima no further distinguishing quantum direction survives inside any fixed column with the same payload. On the rational optimum the minimax error is exactly $1/5$. Vertical mates share all ambiguous mass $2/5$. Use the singletons accurately and guess fairly on the ambiguous branch.

The real optimum with exactly 1,024 published labels has an unexpected gap. Use types $j=75,76$, node errors $x_j$ and interpolation weights $\lambda_j$ of [the unread study](unread/Unread.md). Write
$$
 b_j=x_j/3,\quad a_j=1-3b_j,\quad
 k=\max_j b_j/a_j,\qquad B=\sum_j\frac{2b_j}{1-2b_j}.
$$
Here $a_j,b_j$ are **probabilities**. At each node one label names each guess. Among all such covariant optima the exact minimum is
$$
 \delta_0=\frac{3/10+k/10}{1+k+(1-k)B}
 \in (0.200100275695,\ 0.200100275696).
$$
In particular the original per-comparison error budget fails on a later membership question. It succeeds on every installed linear test. A singleton is outside that bank.

**Proof.** Fix a target and call its vertical mate the rival. The only useful labels at each node name the target, rival or one of two lifts of the predecessor low point. Divide the true yes probability accordingly into $7/10-d$, a contribution from the rival's label, and $T$ from predecessors. Here $d\ge0$ since $\sum\lambda_j a_j=7/10$. The rival's false yes probability gets at least $1/10-kd$ from target labels, exactly $T$ from predecessors and some $Z$ from its own labels. The target gains at most $k Z$ from those last labels.

At node $j$ add the two false probabilities of the predecessor lifts. Each predecessor label contributes its acceptance times $\lambda_j(a_j+b_j)$ to that sum, capped in total by $2\delta$. The target gets the same acceptances times $\lambda_j b_j$. Thus $T\le B\delta$, even if other candidates overlap. Consequently
$$
 1-\delta\le 7/10-d+k(\delta-1/10+kd-T)+T
 \le 7/10+k(\delta-1/10)+(1-k)B\delta.
$$
This gives the lower bound.

Take directed gaps 32 and 96. Accept all target labels. Accept either predecessor at node $j$ with probability $\delta_0/[\lambda_j(1-2b_j)]$. Accept the rival only at 76 with probability $(\delta_0-1/10-B\delta_0)/(\lambda_{76}a_{76})$. All lie in the unit interval by [integer enclosures](joint.log). The rival and both predecessor pairs saturate their error constraints. The two successor pairs are distinct from them and incur only $\lambda_j b_j$ times one plus the rival acceptance there, strictly less than $\delta_0$. Others never answer yes. Translation covers every target. The two gaps have the same valuation, so the [minimum-width return](Service.md) is available on the unmeasured continuing branch.

## 2. The exact price of getting back to one fifth

At each real optimum, regardless of the symbol count, the two vertical mates have total variation $3/5$. Indeed only the labels naming one of them have different probabilities, and their total excess is $\sum_j\lambda_j(a_j-b_j)$. Thus even a randomized singleton reader has error at least $1/5$. Under covariance every label orbit has size divisible by 512 since the deterministic guess advances by one. Between 1,024 and 1,536 labels no new size is possible.

Use gap 16 at 75 and split 76 equally between gaps 48 and 80. Accept target labels, decline the rival and take probability $1/2$ at all predecessor lifts. All six low predecessor and successor points are distinct. The target and rival errors are $1/5$. For each gap branch of weight $s$ the predecessor risk is $s(1-2b_j)/2$ and the successor risk $s b_j$, both below the cap. This proves the **exact minimum of 1,536 labels**. These three gaps again have the same valuation. The initial coherent span and the continuing width do not increase. An apparatus permanently retaining a readable record before continuing has a different cost.

Issuing the record cannot be reversed by pretending it was never measured. For example, at clean optimality different inputs sharing a column have identical residual directions. No further apparatus-only decoder can separate them exactly from that column. A genuine subsequent suffix that separates every shared column provides the missing information. The [issued width theorem](lean/Lean.md) prices general residual spaces when they are allowed.
