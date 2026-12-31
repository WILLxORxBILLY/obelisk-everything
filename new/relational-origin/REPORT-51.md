# 51 · The price depends on who moves first

[Rooted contract](REPORT-50.md) · [Exact schedules](pulse/prices.py) · [Lean reduction](pulse/Pulse.lean) · [Native experiments](REPORT-52.md)

Randomness buys **no zero-error reduction** for this finite interface. It buys two very different sharp bounded-error reductions. A router fixed before a random one-bit contact test can escape with probability just $1/409$ or $1/16064$ at one dimension below full rank. Permit one preselected stale pulse instead and hit-only tests can always be defeated. With the full difference reader and unrestricted preselected replacement the best miss probability is $2^{1-d}$ in a fixed $d$-dimensional carrier. This probability concerns false acceptance of a wrong physical delivery, even if the numerical answer happens to be correct.

## 1 · Order of information

Use the rooted cut, one attempt per source, $n$ attempts in total, pure local arithmetic and full coverage from 50. An honest run must always pass. Define an adversarial trial by a fixed, nonhonest return prescription chosen after seeing the roster, inputs and all previous trials. It may be randomized. **Conditional on that information** the apparatus now receives a new hidden setting. Neither the routing nor a committed replacement may be edited after seeing it. Output must be read from these actual changes before undo. The setting generator, distribution, protection through the commitment cut and synchronization of emission and checking are experimental resources. A hidden choice presented as a literal parameter by the native harness makes no such physical guarantee.

Charge the dimension $d$ of a fixed public subspace $W$ of allowed covectors. The actual write is by $J^{-1}w$ at the unmodified recipient $v_j$. We do not move the recipient into an independently changing secret chart. An adversary has no writer between the protected preimage and during image other than its allowed one attempt. Charging only the span of the realized batch when its containing space can secretly change is a different tariff. Every statement below concerns *one call*. Repeating the complete operation is another physical event.

**Zero error.** For a finite roster and finite fault menu, intersection of finitely many probability-one acceptance and rejection conditions still has probability one. A realized setting in it is a deterministic solution. For the two installed rosters, any lower bound for the worse single roster therefore survives. If the router sees the setting first it can choose a witness against any individually failing setting. Issuing many tests on different changing paths is no proof of the validity of the next path.

## 2 · One-bit hit at each root, route faults only

Let $C_n$ denote the number of labeled nontrivial simple directed cycles on $n$ roots, counting cyclic rotations once.

$$C_n=\sum_{k=2}^n {n\choose k}(k-1)!.$$

Every realized contact matrix of rank less than $n$ with diagonal ones has a positive alternative cycle by 50. Count just the elementary alternatives which rotate one cycle and fix every other root. Their miss probabilities sum to at least one for every distribution of the apparatus. Thus **some fixed bad routing passes with probability at least $1/C_n$**.

At dimension $n-1$ this is sharp. Choose one cycle $C$ uniformly. For each role $i$ in it let $b(i)$ be its successor. For every other role let $b(i)$ be one fixed member of $C$. Emit

$$w_i=v_i+v_{b(i)}.$$

These words are all even in the public chart, so the same fixed hyperplane works on both twins. Their sole positive destinations are $i,b(i)$. The off-diagonal functional graph has precisely one cycle. The only passing wrong prescription rotates that very cycle. Its columns span rank $n-1$, since the underlying undirected graph is connected and the edge sums along paths give every pair difference. This requires the ability to combine two particular actual source contributions before the router. It is a **more capable issuer** than the purely local word table in 50. The independently committed adversary controls only the route after this mixing. The operation can still recover $v_j$ from the receiving change. No hidden true-frame input is needed when actual source connections are available.

At six and eight the respective numbers are 409 and 16,064. These are sharp for the first dimension saved, without a claim of optimality at lower hit ranks. Equality in the counting bound requires exactly one alternative cycle almost surely and uniform choice of it. This costs at least $\log_2 C_n$ bits of private setting entropy. A uniform draw attains the entropy bound, with any implementation overhead for variable-length sampling charged separately. Constant rank under every challenge does not imply constant reliability against a challenge-aware router. Such a router follows the displayed cycle with certainty.

Even one old nonzero signal, freely directed to a chosen recipient in place of that recipient's own delivery, defeats the hit-only reader with certainty. Choose a target it hits and leave the remaining roles alone. The root values are known to the adversary and a basis. Changing the current signals cannot change that old signal's contact with the unmodified target.

## 3 · Full-word reader, active substitution

In addition to all current routings, allow the adversary to replace any number of individual attempts by arbitrary **preselected** actors, including a prior equal-valued actor. It can predict any allowed word and need not prove a previous source. This is a stronger menu than a bounded replay stock. An unobservable detour giving an unmodified current pulse right back to the same destination counts as the same edge. A separately synthesized equal pulse counts as a substitution.

**Theorem.** For $1\le d\le n$ on both peer pairs, the least worst-case probability of passing a fixed nonhonest prescription is exactly

$$\boxed{\epsilon_d=1/K,\quad K=2^{d-1}.}$$

**Lower bound.** At a fixed target $j$ the honest signal must satisfy $v_j^tw=1$. This leaves exactly $K$ words of $W$ whenever honest service is possible. Choosing its most probable word for a replacement while keeping all other roles honest passes with probability at least $1/K$. The same reasoning works after every disclosed history, using the actual conditional distribution. The [Lean counting lemma](evidence/pu-Pulse.txt) gives the integer averaging step for finite equally weighted settings, and the probability proof uses the sum of the $K$ masses.

**Attainment.** The projections in 50 have every signature nonzero. Independently at each root choose a uniform word in its hitting half, and hold that setting through the receiving comparison. If the prescription empties any root it fails. Otherwise every root has exactly one attempt. At a target with a replacement, success requires guessing its word, with probability at most $1/K$. At a target receiving another current role, condition on that other role's word. Independence gives the same bound for equality. Any wrong prescription contains at least one such target. No independence of the *failure events* is needed. This realization uses $n(d-1)$ fresh private bits and local retention or reproducibility until pickup.

**Sharp setting price when $2^d-1\ge n$.** On both twins, the short signatures can be chosen distinct and nonzero within each frame, as in 50. Use the bipartite graph on two copies of the nonzero $d$-words, with edge $s\sim c$ iff $s^tc=1$. It is $K$-regular. Counting incident edges proves the neighborhood inequality, hence the graph has a perfect matching. Remove it and repeat. A single uniform draw among the $K$ disjoint matchings gives each role a uniform legal word $S^tc$, with **no** two roles ever assigned the same word. Thus $d-1$ shared private bits suffice and are necessary, since the lower bound is attained only if every marginal is uniform on all $K$ alternatives. Distribution to all sites and the matching table are paid resources. [Exact verification](evidence/pu-prices.txt) factors the full graphs through 255 vertices per side and checks both frames. It does not grant a public random beacon secrecy. When $2^d-1<n$, independent choices still attain the error formula against a committed router, with possible collisions on an individual setting.

| Root rank | Minimum $d$ for all current routes to be caught with certainty | Committed replacement miss there | Miss at full $d=n$ |
|---:|---:|---:|---:|
| 6 | 3 | 1/4 | 1/32 |
| 8 | 4 | 1/8 | 1/128 |

Thus for a tolerated committed-replacement miss $0<\epsilon\le1$ the exact minimum is $1+\lceil\log_2(1/\epsilon)\rceil$ when within the bank. Require also deterministic exclusion of every wrong current routing and take the maximum with $\lceil\log_2(n+1)\rceil$. If an attacker can pick a **fixed target** and prepare $h$ arbitrary candidates before seeing the draw but choose among them afterward, the optimum for that substitution is $\min(1,h/K)$, by summing the largest masses and by uniformity. For unrestricted responsive copying the miss is one. Committing to a route while allowing a live substitution is insufficient.

The bound prices a single exposed write. To obtain $\epsilon^t$ by $t$ draws, the same prohibited alternative must be tested in all $t$ protected components, with the appropriate conditional upper bound on every one. A single wrong delivery among $t$ separately mutable operations need only defeat one test. For repeated attempts at obtaining *any* false acceptance the relevant upper bound is $1-(1-\epsilon)^t$ under the conditional guarantee, with equality for repeated optimal independent trials. Exact exclusion by the disjoint-history schedule in 50 uses the narrower, finite stale menu.

## 4 · What can be commissioned

Every access above is relative to the positions carrying the held versions. If an isomorphism moves every writable root, reader, challenge distributor, stored version and return link, fix the same random draws in both worlds. Induction through each operation gives the same accessible records. A rule accepting the commissioned world with certainty also accepts its completely moved copy with certainty. This countermodel has only two candidate installations and survives arbitrarily many trials.

For a precise commissioning tariff suppose there are two interchangeable instances at each of several roles. Faults can independently flip roles subject only to actual relative comparisons on an undirected graph. The genuine assignment has all lane bits zero. A passing comparison imposes equality of the two bits. The surviving assignments are exactly one bit per connected component. Anchoring a single actual endpoint in every component carrying an obligation is necessary and sufficient, since an unanchored component can flip as a whole. Thus connected roles need one physical boundary to the designated instance, and $c$ independent components need $c$. A connected network on $m$ roles needs at least $m-1$ relative links if each is a single comparison. This is the anchor model of [Observer 39](https://github.com/WILLxORxBILLY/obelisk-everything/blob/abd3a7d3d65eac298974608e56de9ce0b42f23f3/new/observer-composition/REPORT-39.md). The new cost here is the simultaneous return and replay price **after** fixing those components. Static equality of stored names does not install these links.

A different-frame swap is distinct from complete relocation. On the E/U promise $g(M_1 2,4)=0,1$ respectively. A single comparison on the same held roster, or a prior commissioning bit plus justified continuity, can pin the frame type. It cannot pin the particular physical instance. Without continuity an adversary can use $U$ for the first application at $(17,2)$ and $E$ for the next on 12, giving $12$ then 0 even with perfect per-call delivery. Preserving a commissioned frame across a chain is an additional condition. A separate pilot on the previous call does not supply it.

The [executable audit](REPORT-52.md) checks the peer error laws and adversarial cases. The arithmetic lemmas, native executions and diagrams certify no external anchor, issuer or hidden source of entropy.
