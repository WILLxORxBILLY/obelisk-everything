## 22.14 · The entire reachable set

![Positive distances and exact counts of competing signed paths.](atlas/05.png)

**Theorem.** Suppose the target graph on $N\ge2$ vertices is connected and satisfies 22.11. Lift each enabled edge by at least one fixed odd signed actor. With unlimited work the target has $2N$ signed states. A child with $h$ initial hits among the vertices has one state if $h=0$ and otherwise
$$
              2\left[\binom Nh+\binom N{h-1}\right]
$$
signed states. All choices are jointly attainable.

**Proof.** For one child let $S$ be the subset of vertices tapped oddly so far and $b$ its initial comparison vector. Set $r=b+\mathbf1_S$. The current hit bit at $i$ is $r_i+|S|\bmod 2$ in the bit field. An even step count therefore permits removing any one from $r$, and an odd count permits adding any zero. The two possible weights are $h,h-1$.

<!-- page -->

## 22.15 · Reachability versus chronology

Any weight-$h$ set is reachable by successive exchanges, each a removal and an addition. Each weight-$(h-1)$ set follows by removal. The subset recovers the grade uniquely by independence. When $h=0$ no first tap exists. Connected target walks allow the desired tap sequences on different children to be interleaved freely. They also allow any final target vertex.

At any enabled edge two identical hits restore grades and negate the destination. To toggle a mobile child at an arbitrary cut, travel to an available tap, repeat it twice and retrace the travel by triples of positive offers. Central signs commute through this transport. The target can likewise be negated independently. This proves the product formula.

Here both children have $h=2$ and $N=4$, giving
$$
               4(6+4)^2=400\text{ grade triples},\qquad
               400\cdot8=3200\text{ signed states}.
$$
Both menus have maximum shortest distance fourteen from the given start. The labelled effective graphs have 13,440 and 16,640 directed edges respectively. These counts describe possibility. They require no sampling law.

For the canonical signed goal $t=0,a=1,b=0$, let $c_j(s)$ count effective paths from entry to $s$. Initialize a unit count at entry. Add $c_j(s)$ once along each enabled address to obtain $c_{j+1}$. Restrict the first edge for first-selection counts. This [integer calculation](data/routes.json) gives two goal words at eight in either menu. In the square every arrival has even length because target returns are even and each child requires even total tap parity. Thus a nine-write bound on that graph still suffices if the actual terminal grades are known. The six-read refusal theorem used the smaller domain.

<!-- page -->

## 22.16 · No unrestricted reversible authentication

**Theorem.** Let a finite observer accompany this experiment. It may see the whole action and current bank on every hit. For each such transition let its memory update be a permutation. It cannot veto an enabled write. If only the terminal joint state is released, even this observer cannot enforce a bound on work or recover the first selection in arbitrary words.

**Proof.** At entry the $U$ and $V$ hits on $X$ are both available. Four repetitions of either restore the entire signed bank. Each four-step loop therefore induces a permutation on observer memory. Raise each loop to a positive power restoring that memory too. Prefix a valid service by the two powered loops in opposite orders. Both extended runs have identical length and address counts, opposite first hits and exactly the original terminal state. Any actual successful front service segment can similarly be followed by a positive inverse spelling to make a loop before taking powers. The argument also applies to finite injective reversible updates on the full persistent state if the repetitions remain enabled indefinitely.

A passive reversible ledger can thus be defeated even when informative per-event inputs are granted. Blocking moves, supplying a live transcript or consuming a nonrenewable resource changes the premise. Arbitrarily large memory used **only after** the common terminal cut is equally helpless.

**Bearer obstruction.** Duplicate the entire installation and give the second copy identical values. In one implementation the designated material stock executes every contact. In the other, route the corresponding requests and responses through the duplicate, leaving the designated stock still. Induction on calls, including resets, gives identical answer trees. Any alleged derivation of bearer identity from just those answers fails on one implementation. The construction does not allow copy substitution in the continuing-position theorem. It tests whether that stronger identification follows from the values.

<!-- page -->

## 22.17 · Where the actual signed guarantee breaks

![Two different service routes with the very same signed address counts.](atlas/04.png)

Fix the canonical signed goal from 22.15. Look for two equal-length arrivals beginning with $U$ and $V$ respectively. In the stronger demand, deleting child taps must leave first two and last two actors $U,-P$ and $Q,V$ on one path, $V,-Q$ and $P,U$ on the other. Thus the first and last service segments are themselves the intended opposite factorizations. Each middle excursion returns to the same signed $xC$, by cancellation of the fixed final segment.

| Additional constraint | Square | Complete |
|---|---:|---:|
| Opposite first actors | 10 | 10 |
| Also equal address counts | 12 | 11 |
| Opposite first and last segments | 12 | 11 |
| Also equal address counts | 12 | 12 |

These are first collision lengths for those demands. A first move by $C$ already reaches the signed goal in nine on the complete graph.

<!-- page -->

## 22.18 · Finite certificates of the thresholds

Use index order $U,V,P,-P,Q,-Q,C,D,Y,Z$ from zero, with the last two denoting $X$ sent into the named destination. The following two effective lists witness the bottom row in both menus.
$$
\begin{aligned}
 &0,8,3,9,8,5,5,2,2,4,9,1\\
 &1,5,2,8,3,8,9,4,9,5,2,0 .
\end{aligned}
$$
Their common multiplicities are $(1,1,2,1,1,2,0,0,2,2)$. The second history acquires its first $Y$ factor only after a further target change. Its final grade and sign would pass the tight terminal checks.

For the lower bounds compute exact directed distances to the goal using reversed edges. An inverse is a reverse search instruction here. The forward words cost only positive hits. [Python](bypass.py) enumerates at each length through twelve, discarding a prefix only if the remaining length is strictly less than that distance. Compare the accepted paths by their sorted address lists.

Independently [Rust](checks/audit.rs) propagates finite records containing current signed triple, multiplicity by address and first and last two target actors. One nibble per count suffices through twelve. These fields determine all four predicates. Induction on the prefix proves merging equal records exact. Intersect histogram sets between the demanded classes at each candidate length. [Explicit words](data/bypass.json) and [expanded target grades](checks/bypass.log) permit direct checks.

Every installation has the same word identities relative to its four signed generators. Indeed a product can be sorted into a central sign and a subset of the four, using only squares and pairings. Independence makes those normal forms distinct. This transports both the witnesses and the lower bounds.

<!-- page -->

## 22.19 · Can a blind clock replace the work promise?

Grant exactly one reliable, anonymous pulse per effective write, with no actor, timestamp or intermediate read. A unary monitor advances by the same permutation each time. At a supplied stop inspect the clock and bank. Require acceptance of precisely the length-eight arrivals at the canonical signed goal. Let $H\ge8$ be a supplied upper bound and $d=H-8$.

**Sharp reversible sizes.** The complete graph needs $d+1$ states. The square needs the smallest odd integer strictly greater than $\lfloor d/2\rfloor$.

**Proof.** On the square the goal occurs exactly at $8,10,12,\ldots$. Parity excludes odd lengths. The eight and ten examples extended by four repeated $U$ hits at entry supply all even lengths. In the complete menu the counts at eight through eleven are $2,13,138,1233$. The same padding supplies every length from eight. Nothing shorter works.

If the initial clock lies on a cycle of length $p$, the next indistinguishable arrival is at $8+p$ on the complete graph or $8+\mathrm{lcm}(2,p)$ on the square. These must exceed $H$ and the corresponding cycle suffices by exact terminal comparison. On the square any admissible even $p$ exceeds $d$, so cannot improve the indicated odd minimum. See [257 horizons](data/clocks.csv).

**Unlimited horizon.** No finite reversible period suffices. A deterministic irreversible unary monitor needs exactly ten states in either menu. The states after zero through nine pulses must all differ. Any repetition there would make the state at eight recurrent and hence repeat at some later even offset. Counting to nine and saturating works. Clearing that overflow state without a record loses information. The positive construction in 22.6 needs no such pulses under the work premise. The primitives do not supply the pulses or enforce a deadline.
