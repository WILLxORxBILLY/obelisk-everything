# A return certificate without a supplied unit transfer

[Protocol and derivation](Return.md) · [Exact enumeration](no_unit.py) · [Instrument](index.html)

Keep the actual two-stage experiment in [Return](Return.md). Both phases are rank-minimal paired transfers with the same known $L$. Their installed frames $F,G$ are unknown. The same interstage linear XOR routing $D$ acts on the two copies in every call. Access to the before/during contributions and a repeatable complete batch are specified. There is no observation of $D$, no assumed $W=I$, and no request for an individual resident.

For this test only, forbid the constant selectors $0,u$. One challenge with selector $x$ compares the full operator sum
$$K_x=E_x+E_{u+x}\quad\text{to}\quad I.$$
This has a different baseline from the additivity residual $Z_x=K_x+E_u$. It requires the two complementary launches and a reference for the ordinary input. A direction and its complement count as one choice. The price unit is a whole comparison, which may require many calls.

## The exact panel criterion

For a nonempty panel $X$ assign to a profile $v$ the word $(g(v,x))_{x\in X}$. Let $\mathcal F$ be the actual allowed frame family in this chart, with arbitrary pairs of frames and arbitrary fixed binary routers. **Every passing system is a matching of equal profiles iff both conditions hold.**

1. No two different unordered frames in $\mathcal F$ have the same tuple of projections $(P^F_x)_{x\in X}$.
2. In every one of those frames, no two columns have complementary words.

**Proof.** In return-by-forward coordinates write $T=G^{-1}F$. For bits $a=g(h_j,x), b=g(f_i,x)$ the identity test says
$$D_{ji}(ab+(1+a)(1+b))=T_{ji},\quad\text{i.e.}\quad D_{ji}[a=b]=T_{ji}.$$
Consequently every nonzero entry of $T$ joins equal words. This is precisely the intertwining condition for equality of all selected projections. Equivalently $P^G_x K_x=K_x P^F_x$, which at $K_x=I$ yields $P^G_x=P^F_x$. Condition 1 forces the same unordered frame. Reorder it so $T=I$. Condition 2 exposes every entry of $D$ on at least one test, forcing $D=I$. Conversely, on a collision of different frames set $D=T$. If a complementary pair exists, use the same frame twice and add a single off-diagonal wire between those columns. The added route is invisible to all challenges, and this router is even invertible. Both failures are realized by the stated equipment. The first three entry lemmas at the end of [Return.lean](Return.lean) formalize the bit argument.

This necessity proof holds against adaptive policies receiving the summed operator or pass/fail, since the complete passing history is always the identity. Inspecting the two separate operators to adapt later inputs gives a different oracle. These are profile-level tests inside this implementation model. A duplicate physical endpoint of the same profile is still invisible.

## Exact general price

For unrestricted rank $r\ge5$ the minimum is
$$1+\lfloor(r-1)/2\rfloor.$$
Use the optimal paired directions from [Return, section 3](Return.md), then add the sum of the first two. The three rows have XOR zero, so a complementary pair is impossible on those rows. They are all nonconstant. Rank four takes three tests, for example the two first axes and their sum. To check the frame distinction in rank four, only the reference and its complementary triples exist up to order. The first axis separates them.

For the lower bound write $b=\lfloor(r-1)/2\rfloor$ and suppose at most $b$ selectors. If they are dependent then fewer than $b$ determine all their projections by linearity, contradicting condition 1. Otherwise the equations $g(x,v)=1$ for each selector have solutions. We require an even solution $v$, so include $g(u,v)=0$. If $u$ is in the span of the selectors, one selector is redundant for projection separation since $P_u=I$. Otherwise all equations are independent. Their solution space has at least two elements since $r-b-1\ge1$, and every solution differs from zero. Choose one different from $u$. An even nonzero proper word can be the sum of two orthonormal columns. Indeed start with a weight-two vector $w$ having exactly one coordinate in its support and one outside. If $w$ is already the target we are done. Otherwise $w+v$ is even with $(w+v)\cdot w=1$, so the orthogonal involution $I+(w+v)(w+v)^t$ takes $w$ to $v$. Those two columns have complementary words, violating condition 2. In any nontrivial rank, two nonconstant tests can never exclude every extra wire. Two-bit words avoiding complementary pairs lie on a single side of the binary square, making a selector constant on the whole basis. A single nonconstant test already has opposite bits. This proves the rank-four minimum too.

## The actual positive banks

Restrict $\mathcal F$ to frames generating the original positive bank, without high pins. For the positive selector menu also require **both** physical launches $L^{-1}x,L^{-1}(u+x)$ to be charge one. The data inputs for full-operator tests may be the positive axes. [no_unit.py](no_unit.py) enumerates precisely the two conditions by intersecting collision sets and opposite-word sets. All costs are after the phase hypotheses have been established.

| Reference | Legal frames | Prior $W=I$, unrestricted selectors | Prior $W=I$, positive selectors | Unknown router, nonconstant selectors | Unknown router, positive selectors |
|---|---:|---:|---:|---:|---:|
| Six sites | 2 | 1 | 1 | 3 | **4** |
| Cube | 176 | 1 | 2 | 3 | **3** |

At known $W=I$ only condition 1 remains and the comparison is $Z_x=0$. At rank eight the three individual separating selectors up to complementation are 60, 90 and 102. None has positive complementary physical launches. Among 28 positive pairs there are 186 separating two-test panels. With arbitrary routing **56** positive three-test panels work. One is $(3,68,71)$. Its first two already separate the 176 frames. The third is their XOR and excludes opposite words. In rank six none of the triples from its ten positive pairs works. There are 51 minimum sets of four. One uses $(1,2,4,8)$. [Counts and examples](data/coupling.json).

![An extra wire survives two challenges](plates/launches.png)

| Bank | Aggregated selectors | Physical complementary launch pairs |
|---|---|---|
| Six | 1, 2, 4, 8 | (32,47), (16,31), (8,7), (52,59) |
| Eight | 3, 68, 71 | (63,192), (221,34), (226,29) |

[Six.obl](native/Six.obl) and [Eight.obl](native/Eight.obl) include these panels. The `cert` expressions run both complementary launches on every physical axis. Each `bound` case takes the actual summed difference from the expected aggregate input and reads every fixed axis. The selected profile values are produced by legal positive additions in the public bank. For the cube's extra wire $1\to4$ the first two operator residuals vanish and the third fails. The controller need never request a named factor. The fixture necessarily specifies the internal installation that is being challenged.

With $r$ input axes and $q$ complementary tests the straightforward full audit uses $2qr$ three-turn batches, hence $6qr^2$ turns, $4qr^2$ local cancellations and $qr^2$ fixed scalar comparison positions. Both displayed panels take 48 batches, with 864 or 1,152 turns respectively. Combining the lane returns costs $r-1$ XORs per batch, the router adds its own wiring price, and comparison with the identity uses an additional two XORs per input pair apart from constructing constants. Excluded from these marginal counts are preparation, validation of the two phase lists, any physical restoration, the optional exploratory scans in the same files and the auditor's proof suffix. No completion guarantee comes from the arithmetic alone.
