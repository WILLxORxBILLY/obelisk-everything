# 101 · An odd cut changes the attained Finster price

[32 frames and the 15-setting threshold](../../assembly/six/README.md) · [Bank](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a2818a12e0a5b9ebb993f1898b7a674d18d72cc6/new/paper-frontier/10/Bank.md) · [Network](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a2818a12e0a5b9ebb993f1898b7a674d18d72cc6/new/paper-frontier/10/Network.md) · [Information](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a2818a12e0a5b9ebb993f1898b7a674d18d72cc6/new/paper-frontier/10/Information.md)

**Result.** There are positive scalar marginals on the switch of Review Symmetry and Entropy Papers checkpoint 10 with all of the following properties, for every odd $r\ge3$.

* Each vertex has a common law on its entire rank-six table. Every restriction to fewer than r vertices has a shared law satisfying all internal wires.
* The pooled geometric readout has the uniform sixteen-tag price $47/50$.
* The graph itself **does** admit a reusable implementation with exact wires. Every such implementation has price $313/200$, a sharp increase of $5/8$.

The wire constraints exclude the proposed marginals. The local price comes from an honest Finster population if wires are dropped. This example quantifies how assembly changes a constrained minimum, without challenging the unrestricted price. The following minimum with imperfect wiring gives an exact dual certificate too.

## 1. From actual switch to matrix

Use checkpoint 10's positive list model, including its seven zero coefficients and odd selector constraint. Each reusable local choice is a one-hot slot R, G or B. Slot names are only indices in the construction. Repeated use at a vertex refers to that same choice. The allowed cubic tables before reuse are the three singleton masks and their XOR. Indeed the unit determines the coefficients on the sixth coordinate and diagonal calibration fixes all repeated indices. The three bases replace four axes on the sets $\{0,1,5,j\}$ for $j=2,3,4$ by their complements within each set. Contracting the cubic with three distinct axes among the first five gives exactly the indicators of $(0,1,j)$. Thus in the [Report 98 convention](../../assembly/six/isolation.csv) the defects and tags are

| Slot | Defect code | Tag, in bits of weights 1,2,4,8,16 |
|---|---:|---:|
| R | 1 | 3 |
| G | 2 | 5 |
| B | 4 | 6 |

The XOR has defect code 7 outside the 32 products. In the [native switch](Switch.obl) it has $M_5(8)=34$ and $M_5^2(8)=0$. It cannot be priced as one more reusable frame.

Use this **declared preparation** throughout. Draw one whole selector configuration, a uniform vertex and an independent uniform even five-bit word h with bit of weight 4 zero. Emit the physical matrix
$$
 \frac14\left(I+\frac1{\sqrt2}\sum_{i=0}^4 (-1)^{(a\oplus h)_i}\Gamma_{i+1}\right)
$$
for the selected tag a. These eight alignments are fixed sign changes of even parity, implemented geometrically by products of half-turns. This choice of alignment distribution is supplied in the experiment. No native slot is assumed to generate a random alignment. Every draw is an actual trace-one demicube matrix. Use fresh independent draws in both slots of the action, including the entire configuration.

Let p be the probability of Red at the sampled vertex. The eight alignments spread Red uniformly on one coset and Green and Blue uniformly on the other, because of the indicated bit. Thus the two per-tag masses are $p/8$ and $(1-p)/8$. Using the actual star cost matrix of [96](../../assembly/bridge/README.md), with $z=2p-1$,
$$
 L=63/200+10\frac{p^2+(1-p)^2}{8}
   =47/50+\frac58 z^2 .
$$
Of the fifteen nonconstant Walsh means only the single sign on the bit of weight 4 can survive. Clifford alignment here acts on the geometric output. It need not preserve the local positive bank as an operation on binary actors. On the unrestricted frame fibre of 98, each pair imbalance can still range independently from minus to plus its tag mass. The specific bank can disallow the complementary actor list. Geometry does not determine which source was used.

## 2. The graph and the sharp gap

Join the two attachment vertices 0 of two disjoint r-cycles by a bridge. In each cycle number vertices modulo r, and let edge j go from j to $j+1$. Give both ends of the bridge and both ends of each odd-indexed cycle edge the Red slot. Each vertex now has exactly one incident Red slot. Inject remaining incident edges into the other slots at each end. Unused slots are forbidden.

Each reusable vertex chooses one neighbor. Exact agreement of the two bits on each edge means a perfect matching. The odd cut of either cycle forces the bridge. The remaining two even paths then force all odd-indexed edges. This gives precisely one matching, entirely Red.

For equal **marginals** at the two ends of every edge, let x denote the bridge probability. Degree one in expectation forces probabilities
$$
 q_{\rm even}=(1-x)/2,\qquad q_{\rm odd}=(1+x)/2,\qquad
 p=\frac{x+(r-1)(1+x)/2}{r}.
$$
To see this, the two incident cycle probabilities sum to one except at the root where they sum to $1-x$. Alternation around the odd cycle determines both. Conversely all $0\le x\le1$ give lawful local probabilities. At $x=1/(r+1)$ they are strictly positive on used slots, $p=1/2$ and $L=47/50$. Every induced forest admits an exact joint choice on its vertices with these probabilities. At each tree root draw the local choice and proceed to children by conditional sampling on the equal bit of the incoming edge. The matching marginal ensures each child recovers its law. Edges exiting the restriction are left unconstrained. All subgraphs on fewer than r vertices are forests. At r vertices one complete cycle already forces its boundary probability to one, a contradiction. Thus r is the first failing restriction size. A local check at any number of scalar settings, including all fifteen-setting tests within a vertex, cannot replace the odd cut.

## 3. Exact repair at a price

Let d bound the expected number of mismatched wires. In the first experiment endpoint marginals must still agree. The sharp price is
$$
 L_{\rm equal}(d)=\frac{47}{50}
   +\frac58\left[1-\frac{r+1}{2r}d\right]_+^2 .
$$
Indeed each realization in which a root does not select the bridge needs an internal mismatch on its odd cycle by counting selected endpoints. The expected sum of internal mismatches is at least $2(1-x)$. The bound is attainable at every x. With probability x use the all-Red matching. Otherwise neither root selects the bridge. On each cycle choose left or right at successive vertices in alternating order, so there is exactly one conflicting edge. Mix this pattern equally with its reversal of every answer. Each incidence then has the required probability $1/2$ on the cycle conditional on this branch. Rotating the pattern locates the mismatch on any prescribed edge. Consequently for arbitrary nonnegative wire costs the minimum expected loss at fixed x is exactly $(1-x)$ times the sum of the two minimum internal edge costs, regardless of the bridge price. For unit costs take $x=\max\{1/(r+1),1-d/2\}$ to minimize $z^2$.

If the endpoint means are free as well, the sharp price drops to
$$
 L_{\rm free}(d)=\frac{47}{50}+\frac58[1-d]_+^2.
$$
Every configuration other than the perfect matching has at least two mismatches by even total incidence. The probability of the perfect matching is bounded above by p, so $d\ge2(1-p)$. There is a configuration without any Red slots with just two mismatches. On each cycle vertices 1 and $r-1$ select the root, which chooses one of them. Pair the remaining path by its even-indexed edges. Mix this configuration with the all-Red matching of probability $\max(1/2,1-d/2)$.

Both proofs have explicit supporting prices. Write $\alpha=(r+1)/(2r)$ or 1 respectively. For every $t\ge0$,
$$
 L\ge47/50+t(1-\alpha d)-2t^2/5.
$$
Indeed $z\ge1-\alpha d$ and the unused square is $2(t-5z/4)^2/5$. Taking $t=5[1-\alpha d]_+/4$ gives the displayed sharp laws. Hence this experiment needs only one signed geometric mode in its price dual.

## 4. Where the T-join enters

Checkpoint 10 identifies triples and broken wires jointly with a T-join on subdivided edges plus one apex. The present experiment requires one-hot choices even when wires may break. Its linear dual subproblems still have an exact T-join implementation. To see this, write a linear charge as the sum of arbitrary incidence prices $a_{ve}$ on selected endpoint bits and edge prices $c_e$ on disagreements. Equal-marginal multipliers simply add opposite incidence prices at the two ends. Use subdivided incidence prices $a_{ve}+b$ and midpoint-to-apex prices $c_e$ with the same parity requirements as checkpoint 10. The join then costs the desired charge plus $2rb+2bT_3$ with $T_3$ the number of triple vertices. Taking $b>\sum|a_{ve}|+\sum|c_e|$ forces $T_3=0$ because a one-hot choice exists when all mismatches are allowed. Negative edge prices in a join can be handled by first toggling all negative edges, toggling the prescribed boundary by their boundary and adding their signed cost as a constant. This leaves nonnegative absolute prices on the symmetric difference. The geometric square is priced only after forming the occupation law. Averaging the prices of separately fixed configurations would retain hidden common information between draws.

## 5. Checks

[Exact generator](check.py) · [Output](check.log) · [Independent reader](replay.py) · [Output](replay.log) · [Frontiers](frontier.csv) · [Lean arithmetic](Petals.lean) · [Dependencies](lean.log)

The native file is the exact [checkpoint 10 source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a2818a12e0a5b9ebb993f1898b7a674d18d72cc6/new/paper-frontier/10/Switch.obl), hash checked and run with all 13 judgments also inverted separately. The native evaluator uses the comparison stand-in described in the enclosing replay. The new ledgers check 488 rational budgets. The reader rebuilds the actual bases from orthogonality, tests binary contractions, supplies independent attaining patterns and checks all dual equalities. The graph arguments and the experimental interpretation are written proofs. These checks attest neither real wiring nor execution.
