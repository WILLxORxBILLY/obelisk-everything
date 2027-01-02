# A single terminal query and a sharp clock bound

## What is being read

Use [Gates](GATES.md) on the eight-site path at accepted hits, as in [VII](../local/TIME.md). The seven displacements $H_i=e_i+e_{i+1}$ swap unequal occupations. Consider even $m\ge2$ hits from the alternating subset $O=85$ back to itself. A hit is always required, with no copies or hidden parallel edges. A legal move's new grade, given the old grade and address, is the actual F18 result. The interpreter checks all 1,792 addressed updates.

Keep one view throughout. Count modulo two the changes of the four product outputs **attributed to refreshing their first arguments**, whatever the order of refresh. Altering the order at product $j$ changes this reading by exactly

$$[a_j(x+h)+a_j(x)][b_j(x+h)+b_j(x)]=a_j(h)b_j(h).$$

This is independent of the starting grade. For each displacement let $c(h)$ be the four-bit vector of these differences. Its parity is $Q(h)=1$ at every hit and every frame letter, using the four-product zero-bypass optimum. Thus its first three bits $C(h)$ suffice, including for differences between two histories of equal length. A change on all four products together adds one per hit and gives no history information.

The [native circuit](data/Edges.obl) gives the following codes, in decimal with the first bit least significant.

| Edge | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---:|---:|---:|---:|---:|---:|---:|
| Full code | 1 | 2 | 13 | 8 | 11 | 4 | 7 |
| Three bits | 1 | 2 | 5 | 0 | 3 | 4 | 7 |

If two edge codes coincide, bouncing twice on either edge gives indistinguishable returns under every such schedule. The alternative gate basis in [Audit](audit.py) demonstrates that optimal product count alone does not select a separating circuit.

## Why static timing forgets every return

For the baseline with all first arguments refreshed first, the increment is $D(x,H_i)$. Subtract $x_{i+1}$ (addition in the binary field). The resulting edge increment has zero sum under a double toggle, since $D(H_i,H_i)=1$. Its two orders agree on every pair of toggles. Indeed the correction has commutation bit one precisely for neighboring edges, exactly $B(H_i,H_j)$. These equalities hold on the entire displacement cube, even at intermediate grades unavailable as hits. Sorting and cancelling repetitions therefore show that the corrected sum depends only on endpoints, since the $H_i$ are independent.

On legal hits $x_{i+1}$ counts left moves. With $R(x)=\sum_i i x_i$ as an integer, their count is $(m-R(X_m)+R(X_0))/2$. On the return fibre the uncorrected sum is consequently $m/2$ modulo two. Every edge is used evenly by independence. Any fixed per-gate order gives this same answer. **A live signed distinction on free words can coexist with total blindness to hit order.**

## The difference-set theorem

Let $L_m$ be the set of code strings of legal returns. For **any injective labeling** of the seven edges by three-bit symbols, for every positive even $m$,

$$L_m+L_m=\{(d_1,\ldots,d_m)\in(\mathbb F_2^3)^m:\sum_t d_t=0\}=:E_m.$$

The sum on the left means all pairwise XORs. Each return is in $E_m$ since each edge is used evenly. The converse is a finite inductive proof with a [machine-checkable certificate](cert.json). It is stronger than showing the differences span this space.

**Proof of sufficiency of the certificate.** Follow two walkers from $(85,85)$. A requested symbol $a$ is met by any pair of hits whose codes differ by $a$. Exchange the two walkers freely in the representation of a pair, since their transition relation is symmetric. For an unordered set $S$ of pairs write $N_a(S)$ for all resulting pairs. Store a family of nonempty sets under each key $(r,p)$, the running three-bit XOR and length parity. Check the following finite facts.

1. The singleton initial pair occurs under $(0,0)$.
2. Every set under $(0,0)$ contains the initial pair.
3. For every stored $S$ and symbol $a$, $N_a(S)$ contains some stored set under $(r+a,1-p)$.

Inductively the actually reachable pair set contains a stored set at its key, by monotonicity of $N_a$. At the desired final key the two walkers can return jointly to 85. Tracing a witness backwards recovers ordered paths by orienting each predecessor edge consistently. This proves all lengths at once.

An invertible affine recoding of three bits preserves the property, as constants cancel on differences. [Builder](build.py) searches by retaining inclusion-minimal sets. [Verifier](verify.py) independently enumerates the affine group and all 40,320 assignments, validates orbit coverage by 30 representatives and checks every containment using bitsets and an independently calculated hit graph. It uses no termination assumption about the search. This is a computer-assisted finite lemma, with the unbounded step given above.

## Exact consequence for sensing

For any fixed binary linear tests on the three-bit string, with arbitrary mixing across times and channels, their joint map $A$ identifies all returns **iff** its restriction to $E_m$ has rank $3(m-1)$. A kernel element gives an actual colliding pair by the difference theorem. Conversely the rank condition separates the full space. An affine constant does not affect this criterion. This sharpens [VII](../local/READINGS.md) beyond a prescribed temporal basis, for the fixed edge encoding here. It does not cover changing the labeling between tests, adaptive or nonlinear coding, or measurements on some other carrier.

For $m=18$ the 207,251,920,759 paths need 38 unrestricted fixed storage bits. Every linear encoding of these three-bit edge streams needs 51 bits, even though it can disregard many strings. Prefix storage, lookup and decoding work have separate costs.

## One terminal view with ordinary future appends

Fix once and for all a binary three-channel sequence $s_0,s_1,\ldots$. At a stopping length $M$, the mask $s_{M-t}$ specifies which of the first three products refresh their second argument first at hit $t$. The fourth stays in baseline order. Ask only for the first-argument count modulo two of this program. This is one time law indexed by **age from the end**. It is an added F12 outcome. It can be implemented by replay or by retaining the requisite future responses. It does not demand that the device actually revisit the past.

Two $m$-hit returns followed by any identical $r$ hits have the same baseline and identical suffix contributions. Their sole answer difference is

$$y_r=\sum_{t=1}^m s_{r+m-t}\cdot d_t.$$

Every $r$ is available by bouncing on the first edge. Thus the rank criterion gives the exact F21 equality on this fibre. No independent reference history, address query on a previous cut or choice of program is involved. The different futures need only different ordinary lengths. An anchored clock from the **start** makes all the old weights fixed, giving at most a single difference bit no matter how many suffixes are available.

**Sharp periodic threshold.** With a period $P$ the $P$ future bits sum to zero on differences, because $\sum d_t=0$. Hence $P\ge3(m-1)+1$ is necessary for full distinction. It is sufficient. Write $T=m-1$ and choose one pulse on each channel at positions $0,T,2T$ in the period $3T+1$. With age-indexed differences, encode channel $j$ as a polynomial of degree at most $T$ with coefficient sum zero. Using negative age exponents in the cyclic convolution, the three contributions occupy three arcs of $T+1$ successive positions ending at $0,T,2T$. On the cycle of length $3T+1$ the first and last arcs do not overlap, and each meets the middle at one endpoint. If the sum vanishes, the outer contributions can only be supported on a single endpoint apiece, impossible at even parity unless zero. Then the middle vanishes too. This proves sufficiency, including $T=1$. There are $P-1$ independent rows, so any $P-1$ phases suffice. At 18 hits the minimum period is **52**, using only three exceptional orders per cycle. At most 50 extra hits give the 51 rows from lengths 0 through 50. Each shorter prefix of rows fails.

**Online consequence across all lengths.** Put $g_j(r)=s_j(r)+s_j(r+1)$ and let $L$ advance the sequence argument by one. For a fixed even $m$ the columns on $E_m$ are exactly $L^k g_j$, $0\le k<m-1$, $1\le j\le3$, in the adjacent-pair basis of even strings. Thus full history at every even horizon is equivalent to

$$\sum_{j=1}^3 p_j(L)g_j=0\quad\Longrightarrow\quad p_1=p_2=p_3=0$$

for binary polynomials. This is the weakest exact condition for these terminal schedules and this separating gate code. If it fails, pad the relation to any sufficiently large even horizon and use the difference-set theorem. All eventually periodic clocks fail, including any autonomous deterministic finite-state clock without inputs. Mere aperiodicity also fails if two channels coincide.

A single sparse schedule attains the condition. At ages $2^k$ for $k=0,1,\ldots$, pulse channel $1+(k\bmod3)$, and otherwise use zero. For each channel choose one such age $a\ge2m$ among the first three powers starting at or above $2m$. Then $a<16m$. Every window of $m$ ages containing that pulse contains no other pulse. As $r$ ranges from $a-(m-1)$ through $a$, the readings expose the individual differences in that channel. Hence fewer than $16m$ continuation hits suffice. The schedule uses an unbounded age index, with only logarithmically many pulses up to any finite age. The clock, memory, address and execution work are real costs.

**What has been removed.** A single scalar response and ordinary F21 futures replace the iterated filtering permission of VII. Holding the output and computation fixed while changing the clock origin loses the conclusion. The proof identifies which time dependence forces retention. It supplies no reason why a physical implementation must demand an end-relative response.
