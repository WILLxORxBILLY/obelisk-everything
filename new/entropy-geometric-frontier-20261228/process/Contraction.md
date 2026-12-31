# From every generating start to equal shares

[Convergence ``1–6](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4c8a1b9cabb044f55b690659be7d713e508e9aa0/deep-pass-20261222/open-questions/CONVERGENCE.md) · [Premises S0–S6](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4c8a1b9cabb044f55b690659be7d713e508e9aa0/deep-pass-20261222/PREMISE-LEDGER.md) · [Lean proof of strict contraction](pairlean/Lean.md)

## A.1 The process hypothesis

After identifying equal comparison rows, let $F$ be a finite family of binary vectors with alternating bilinear comparison $B$, closed under sums on positive edges $u\sim v$ where $B(u,v)=1$. Require distinct rows on $F$, a connected graph and $M=|F|>3$. For $a\in F$ the total turn $z\mapsto z+B(z,a)a$ preserves the form and permutes $F$ by closure and involutivity. Turning by $u+v$ interchanges neighbours $u,v$. Hence the graph is vertex transitive. Each $w$ has degree $2N$ since neighbours pair under adding $w$. Degree two gives isolated triangles, so $N\ge2$.

Define $Q_w(x)=\sum_{\{u,v\}:u\sim v,\ u+v=w}x_ux_v$. There are $N$ terms. For **every positive real start** normalized iterates converge to equal shares. The same holds for all integer inventories $b\ge0$ generating $F$ in either process
$$
 x_0=b,\qquad x_{t+1}=b+Q(x_t)\quad\text{or}\quad x_{t+1}=x_t+Q(x_t).
$$
These use all unordered positive individual pairs once, or every round respectively. Each product adds one enlisted individual. Inputs persist and round inputs are frozen. In the once process the new pairs number $Q(x_t)-Q(x_{t-1})$ by output, with $x_{-1}=0$. Telescope. This uses the session's counting and execution contract. No factorization of random arrivals occurs.

## A.2 The contracting quantity

Put $K(x)=\max_{w\sim z} x_w/x_z$ in both orientations and $R(x)=\max x/\min x$. Then $1\le K\le R\le K^\ell$ for diameter $\ell$. We claim
$$
 K(Qx)\le K(x),\qquad
 K(Q^2x)-1\le\left(1-\frac{N-1}{N^2 R(x)^4}\right)(K(x)-1).
$$
Fix an edge $w,z$, let $a=w+z$, $H=\{y:y\sim a\}$ and $fy=y+a$ on $H$, so $fw=z$. Every pair producing $w$ contains exactly one $y\in H$, because $B(w,a)=1$. The corresponding pair for $fw$ changes $y$ to $fy$ and leaves $w+y$ intact. Thus
$$
 \frac{Q_w(x)}{Q_{fw}(x)}
 =\frac{\sum_{y\in H:y\sim w}x_{w+y}x_y}
 {\sum_{y\in H:y\sim w}x_{w+y}x_{fy}} .
$$
This averages edge ratios. At two steps it averages $x_u/x_{fu}$ along paths $w\sim y\sim u$ in $H$, with weights $Q_{w+y}(x)x_{y+u}x_{fu}$. There are $N^2$ paths. Each normalized weight is at least $1/(N^2R^4)$.

$H$ spans $F$. If a point touches that span it touches a member $p$ of $H$. Either the point lies in $H$ or it equals $p+(p+\text{point})$ with both summands in $H$. Propagate along the connected graph. For **each** $u\in H$ adjacent to $w$, except $fw$, both endpoints $u,fu$ are reachable in two steps.

* The path via $fw$ reaches $fu$ because $f$ preserves comparison.
* Since $w\ne fu$, their rows differ somewhere on $H$. Replace that witness $v$ by $fv$ if needed. Both readings toggle, giving $B(w,v)=1$ and $B(fu,v)=0$. Then $B(u,v)=1$ and the path via $v$ reaches $u$.

These $N-1$ endpoint pairs are disjoint since exactly one of each touches $w$. Each contributes at least one path with ratio at most one. Bounding every other ratio by $K$ proves the estimate. This gives geometric decay every two steps using $R\le K(x_0)^\ell$. The only interior invariant probability on normalized shares is the point mass at equal shares, by bounded convergence against continuous tests.

## A.3 Actual cumulative counts

Both processes increase coordinatewise by monotonicity and reach full support in finite time. Start estimates there with $m_t=\min x_t\ge1$. Then $m_{t+1}\ge Nm_t^2$. For repeat rounds a ratio of sums lies between the two ratios, so $K_t$ cannot grow. For once rounds
$$
 K_{t+1}\le K_t(1+\|b\|_\infty/(Nm_t^2)).
$$
The product converges. Hence $K_t,R_t$ have a common finite bound $C_0$. In either case
$$
 Qx_t\le x_{t+1}\le(1+\epsilon_t)Qx_t,\quad
 \epsilon_t=\frac{\|b\|_\infty}{Nm_t^2}\ \text{(once)},\quad
 \epsilon_t=\frac{C_0}{Nm_t}\ \text{(repeat)} .
$$
By homogeneity and monotonicity the two-step upper multiplier against $Q^2$ is $(1+\epsilon_t)^2(1+\epsilon_{t+1})\to1$, the lower multiplier one. Taking limsup gives $L\le(1-(N-1)/(N^2 C_0^4))L$ for $L=\limsup(K_t-1)$. Thus $L=0$. The perturbations decay doubly exponentially, giving geometric convergence on each parity by summing the forced linear inequality. Vanishing relative errors suffice whenever the shares stay in a compact interior set. Summable log-ratio inflation guarantees that condition.

Since $\|x_t\|_1/\|x_{t+1}\|_1\to0$, new cohorts have the same limit. For each positive pair type the latest contact count is asymptotic to the product of its two current counts, even for once rounds. Thus operand pairs have a derived joint law, equal on positive unordered types and zero on incompatible types. Independent operands would include impossible pairs.

## A.4 Boundaries

A triangle has $N=1$. The pure map on shares takes reciprocals and normalizes. For integer processes with generating seeds, all counts eventually exceed one by positivity and growth. Thereafter $m_{t+1}\ge m_t^2$. The same bounds on $K$ hold. Log ratios follow negation with summable errors, hence converge by parity to opposite limits.

For repeat rounds $(x_i-x_j)/(x_i+x_j)$ is multiplied by $(1-x_k)/(1+x_k)$ on the third coordinate. Unless it reaches zero finitely, its limiting magnitude is positive by summability of $1/m_t$. For once rounds, if $\delta=b_i-b_j\ne0$ then $x_i-x_j=\delta u_t$ where $u_0=1$, $u_{t+1}=1-x_k u_t$ is integral. Once $x_k\ge2$, at most one further zero can occur. Eventually the relative magnitude is multiplied by
$$
 \frac{|1-1/(x_k u_t)|}{1+(b_i+b_j)/(x_k(x_i+x_j))},
$$
whose tail product is positive by the same summability. Thus unequal seeds force a genuine two-phase limit for once rounds. Equal seeds stay equal. The seed $(100,200,400)$ separates phases under both rules.

For a connected component satisfying A.1 write $s_t=\sum x_t$, $a_t=s_{t+1}/s_t^2\to N/M$. Then
$$
 \gamma=\lim_t 2^{-t}\log s_t=\log s_0+\sum_{j\ge0}2^{-j-1}\log a_j>0,\quad
 s_t e^{-\gamma 2^t}\to M/N .
$$
The first identity telescopes and the minimum growth proves positivity. The second follows by subtracting the tail and taking its geometric average in logs. Among such disconnected components only ties at the largest exponent survive, with masses proportional to $M/N$. Isolated seeds stay finite. No universal law on bank labels follows.
