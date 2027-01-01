# No local choice of sign convention repairs the full bank

## A unique positive control

Use the interior guarded subset kernel of [Report 43](../fibres/Loops.md), $2\le p\le N-2$, counting **hits**. Keep both signs over each grade and every elementary continuation. The bipartition bit is star membership, equivalently parity of the odd-hit mask. Each successful call changes it. The hit graph on grades is connected by exchanges. It has a six-hit circuit changing the sign, hence the signed graph is connected too. Indeed with two of three ordinary positions occupied, say A and B, issue ACBACB. Every letter hits, each pair of letters projects to the pattern XYXY up to renaming, and each pair contributes one inversion modulo two. The initial mask contributes twice per letter. The final grade agrees and sign reverses. At AC one can use ABCABC.

By the two-edge test, **every** cancelling departure reading on this signed graph is a constant vector times the bipartition sign. Multiply the reading by that sign. The product is constant across every edge, hence constant everywhere. Conversely this form suffices. In particular any nowhere-zero signed cell charge needs a constant label, and any reading odd under sheet reversal must vanish if it cancels. An active opposition can therefore survive and cancel, but only by forgetting the very sign of the lift. This is the [formal obstruction](lean/Turns.lean) instantiated on an actual nonempty menu. Every binary reader distinguishing the two sheets at each grade admits a repeated two-hit return with absolute mean **one**, even after any local renaming and ignoring all refusals. A path from the opening to its start costs only a finite prefix.

## Count the unavoidable failures

Write $n=N-1$. The base hit graph joins an ordinary $p$-set $U$ to each $(p-1)$-face $V$ (star added). It has $e=p\binom np$ undirected edges. With $j$ the removed actor, the multiplier is
$$
 \tau_{UV}=(-1)^{\#\{i\in U:i>j\}}
$$
up to vertex renaming. Indeed the initial mask term is a constant bit per actor, absorbed by multiplying each vertex sign by the product of these constants in sign form over its ordinary members. The same observation handles complementation of the whole grade including star, which adds the parity of all higher positions. Allow any sign $a_U,b_V$ at each grade. An edge fails iff $a_U\tau_{UV}b_V=+1$. Both orientation choices and both starting signs then yield a charged two-step return.

For fixed face signs let $j_U$ count positive $\tau_{UV}b_V$ over its faces. The **exact polynomial counting all conventions by number of failures** is
$$
             \sum_b \prod_U (t^{j_U}+t^{p-j_U}).
$$
The two choices are independent at each $U$. Its lowest degree is the minimum number of edges one must delete in a symmetric restriction after optimizing the reader. Deleting all failing edges works. Keeping even one admits its backtrack when all starts are required. Complementation lets one sum over the smaller side.

For $p=2$ choose $k$ of the $n$ face signs positive. Each ordinary pair joining opposite signs allows either zero or two bad edges. A like pair always costs one. With $d=\binom n2$, $a=k(n-k)$ the polynomial reduces to
$$
 \sum_{k=0}^n\binom nk (2t)^{d-a}(1+t^2)^a.
$$
The minimum is $L(n)=\lfloor(n-1)^2/4\rfloor$. At $n=4$ the [actual 12 edges](gauge.json) give ten failures in the installed convention. The minimum is two, attained by exactly 24 of 1,024 possible conventions. Grade mask 30 is the first, with the least significant bit indexing grade zero. The [native test](Gauge.obl) uses ten supplied grade bits on the complete calibration cube and the actual multipliers. It tests each opposite-sign predicate, then the product of every eleven of them. All twelve products are identically zero. This uses the declared constant one. No calibration is installed by this calculation.

## All layers and a second sharp family

Fix a common background of $p-2$ ordinary positions. The remaining two-position subgraph has $m=N-p+1$ free vertices. Higher background bits again give only vertex renaming. Each original edge lies in exactly $p-1$ such subgraphs by choosing a background in its smaller face. Averaging the failure fraction, then also using complementation, yields
$$
 \frac{\#\text{bad edges}}{e}\ \ge\
 \max_{m\in\{N-p+1,p+1\}}\frac{L(m)}{m(m-1)} .
$$
This is an inventory fraction with no sampling hypothesis.

For $p=3$ orient each pair by its face sign $t_{ij}$ for $i<j$ and extend antisymmetrically. The sum over the faces of $i<j<k$ is $t_{ij}-t_{ik}+t_{jk}$. Its magnitude is three on a directed triangle and one on a transitive triple. Optimizing each triple thus costs exactly the number of transitive triples. Each has a unique source, so this count is $\sum_i\binom{d_i}2$ for outdegrees $d_i$. Since their sum is fixed, the minimum requires differences at most one. Orient towards the next half of the cyclic order with any orientation on diametrically opposite pairs for even $n$. This attains the bound
$$
             \min \#\text{bad edges} = n L(n-1)/2.
$$
It realizes the background bound for all such sizes. The [replay](gauge.py) checks 122 layers through $N=35$, comparing with exhaustive face optimization at the smaller sizes. For wider layers the polynomial is exact. No claim of general equality in the background bound is needed.

There is a complementary bound for wide layers. Write $B$ for the signed incidence matrix $\tau$ (rows indexed by $U$). Let $C$ be the analogous next matrix from $p$ to $p+1$. Then $BB^\top+C^\top C=nI$. Diagonal entries add to $p+n-p$. Off-diagonal terms occur only on two sets differing by one exchange and cancel, since removing the two differing positions in opposite orders reverses parity. In ordinary real arithmetic Cauchy gives $|a^\top B b|\le\sqrt{n\binom np\binom n{p-1}}$. Thus at least
$$
              \frac12\left(1-\sqrt{\frac{N-1}{p(N-p)}}\right)
$$
of all edges fail. In growing layers with both sides tending to infinity the best fraction tends to one half, since globally flipping one side complements the failing set. This norm is a calculation on an incidence table, independent of any physical metric.
