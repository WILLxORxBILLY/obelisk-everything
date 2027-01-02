# What one resident must receive

[Metric and compiler](metric.py) · [Exhaustive check](check.py) · [Run log](check.log) · [Antipodal words on every cut](witnesses.json)

**Restoring seven residents gives an exact, unbounded-history price for changing the eighth.** The 56 possible replacements have distances 0, 1, 2, 3 with shell sizes 1, 27, 27, 1. The unique minimum-rank scalar kernel preserved by common application of the seven ordinary offers and distinguishing antipodes is proportional to the matrix with entries $3-2d$. Positive diagonal forces positive semidefiniteness, in exactly seven dimensions. The corresponding 28 lines have absolute normalized inner product $1/3$ and meet the real absolute bound. The geometry is calculated from allowed changes. No inner product on the initial grades enters the price.

The costliest replacement preserves every comparison among the eight, including after any common word of later turns. In U it can be done in five effective turns. Minimizing contacts across the specified cut instead requires seven total turns if both minima are to be resolved in that order. The complete nondominated tradeoff between crossings and total turns is $(3,7),(4,6),(5,5)$. The E tradeoff has the single point $(3,3)$.

## 1 · Service and inputs

Fix one slot i and require exact return of the other seven grades to their original slots. Permit every directed F18 offer between different slots of this same stock. A positive offer $a\to b$ writes $v_a+v_b$ at b. A miss is stationary. A crossing is a positive offer touching i, in either direction. This is a promised physical cut for the calculation. The theorem does not assume these participants can be identified from messages, or that any request is compulsory. The terminal target is a grade in a common chart, a stronger demand than agreement of the current internal comparison table. All lower bounds allow any finite number of intermediate changes of either side, including reversals. Counts are effective offers. Every upper bound uses positive offers alone, so arbitrary extra misses cannot improve an attempt-count optimum.

Use the supplied alternating table B of [49](../../REPORT-49.md). Low bit first, the E coordinate row masks are $(22,41,73,134,97,146,148,104)$. The E opening consists of the binary unit vectors. U replaces the first four by $14,13,11,7$. Define

$$Q(x)=\sum_i x_i+\sum_{i<j} B(e_i,e_j)x_i x_j$$

over the binary field. This is the unique refinement taking value one on the E generators. The supplied U generators also have value one. No sign or energy is postulated. The set $Q=1$ is preserved by a positive update since $1+1+1=1$ in this field. An elementary shear preserves independence. Checking 256 vectors gives 120 with $Q=1$. The table is nonsingular. In either opening its Gram matrix G satisfies $G^2=I$.

Let $W$ be the span of the seven fixed grades. There is a unique nonzero u orthogonal to W, the polar dual of the omitted slot. In these openings

$$u=\sum_{j:\ G_{ij}=1}v_j,\qquad Q(u)=1.$$

The coordinate formula follows from $G^2=I$, and the charge is checked on the 16 cuts. Since B is alternating, $W=u^\perp$ contains u and its radical is exactly the line through u. Independence and charge imply every allowed replacement belongs to

$$S_u=\{x:Q(x)=B(x,u)=1\}.$$

These necessary conditions will suffice even with exact seven-slot restoration. We use the same cut distance from every $x\in S_u$ to every $y\in S_u$, always with the same seven grades. Reachability of every x from the opening follows below.

## 2 · What the seven can actually supply

With the seven acting only among themselves, every available grade belongs to

$$R_u=\{a\in W:Q(a)=1,\ a\ne u\}.$$

Indeed no opening grade in W equals u. A radical value cannot first arise as a positive sum $a+b$ because $B(a,a+b)=1$. The elementary action on a vector is the transvection $T_a(x)=x+B(a,x)a$, an involutive B-isometry. Starting from the seven grades, repeatedly apply their seven transvections to any value already obtained. For the two openings and each choice of i the search terminates on all 63 elements of $R_u$. This is a small finite input to the theorem. The checker stores an actual generator word and seed for every actor.

Here is why this search on individual vectors really gives a word on live grades. For a current actor in slot k, apply its turn to each other local slot it hits. No recipient can alter the actor or the untouched slots. The operation is the same transvection on the whole local list, since it fixes its actor and all misses. This also leaves its local Gram table unchanged. If the current common transform is F, the action at k changes F to

$$T_{Fv_k}F=FT_{v_k}.$$

Thus execute the generator indices from the vector search in **reverse** order. The desired seed slot now holds the requested actor. Offer it once into i when positive, then restore the seven by the reverse local word. The actor has stayed in place and the local reverse is still positive. No additional occupied grade was used. This argument charges the preparation and its undo separately from the single crossing.

**All 120 normal choices are accessible.** The same construction on all eight slots acts on u as well, by covariance of the polar dual. Search from the dual of slot zero by the eight opening transvections. Both banks reach all 120 charges. [The compiler](metric.py) returns an actual installation word and transformed roster for each choice. The largest construction uses 30 turns in E or 50 in U. These are upper bounds. Reversal restores the original chart. Transport by any such isometry carries the full local proof to the installed sector. These tests neither install several configurations at once nor furnish a mark identifying the current configuration.

## 3 · The sharp price

On $S_u$ define the antipode $\bar x=x+u$ and call x and y neighbors when $B(x,y)=1$ and $y\ne\bar x$. The antipode still belongs to $S_u$. For neighbors the sum $a=x+y$ lies in $R_u$ and hits x. Hence this entire neighbor graph is executable with one crossing per edge and exact local cleanup. Conversely a single positive crossing out of i changes the other side's span, which local actions preserve. Indeed its old recipient lies in W and the actor is outside W. With a single crossing the only alternative is a local actor offered into i, which implements precisely a neighbor step by §2.

If x and y are distinct and silent, they have ten common neighbors by §4. Hence their price is two. An antipodal pair has no common neighbor, since every $z\in S_u$ satisfies $B(\bar x,z)=1+B(x,z)$. Two crossings cannot do better by temporarily routing through the other side. With two outbound crossings i stays unchanged. With one outbound and one inbound the local span changes once and cannot be restored. With two inbound the local span stays fixed and the two successive changes of i must be neighbor steps. Three suffice by visiting any neighbor of x and then taking two steps to the antipode. In conclusion

$$
d_u(x,y)=
\begin{cases}
0 & x=y,\\
3 & y=\bar x,\\
1 & B(x,y)=1,\ y\ne\bar x,\\
2 & x\ne y,\ B(x,y)=0.
\end{cases}
$$

The price proof extends verbatim to any installed seven-grade presentation for which the local search covers $R_u$ and all its initial grades are nonradical. Coverage is checked here, not assumed for arbitrary other graphs. The immediate contact graph on the actual unprepared slots is generally smaller than the one-crossing graph.

## 4 · Algebra of the price shells

Let $P$ permute antipodes, J be the all-one matrix, and $H_{xy}=(-1)^{B(x,y)}$ for $x,y\in S_u$. These signs are numerical notation for the computed bits. For the ambient character sum write $N(a)=\sum_{Q(z)=1}(-1)^{B(a,z)}$. Nondegeneracy, the count of 120, and translating $z\mapsto z+a$ in the signed quadratic sum give

$$N(a)=128[a=0]-8(-1)^{Q(a)}.$$

The sum on $S_u$ is $(N(a)-N(a+u))/2$. At $a=0$ this gives 56. At $a=x+y$ with x and y in the sector, $B(a,u)=0$ and $Q(a)=B(x,y)$. Consequently

$$
HP=PH=-H,\quad HJ=0,\qquad H^2=64(I-P)-8H.
$$

The neighbor matrix is $A=(J-H)/2-P$. It has row sum 27. Its square is $13J+17I-16P-3H$. Reading the four types of entries gives 27, 16, 10, 0 common neighbors, respectively for prices 0, 1, 2, 3. The price-two matrix is $PA$. Each row of the distance matrix D thus has multiplicities $1,27,27,1$.

**The price shells are exactly the ordered-pair orbits of the seven literal offers.** Apply the same offered slot $a\to i$ to each of two possible states x,y of the singleton, allowing silence independently on each. This means a comparison between two cases of a single action. It does not require a copy of either resident. These seven maps, one for each other occupant, keep the local list literally fixed and act on S by $T_a$. Each fixes u and preserves B, hence preserves price.

Conversely, their generated group contains $T_b$ for every $b\in R_u$, since the orbit calculation of §2 gives $b=Fa$ for a word F in those generators and $T_b=FT_aF^{-1}$. Thus the group can follow any neighbor path and is transitive on S. Fix x. Within its 27 neighbors each vertex has 16 neighbors, so any two vertices have a common neighbor there. If y,z are adjacent within that neighborhood, $T_{y+z}$ interchanges them while fixing x because $B(x,y+z)=0$. The stabilizer of x therefore acts transitively on its neighbors. It also acts transitively on the antipodes of those neighbors and fixes the antipode of x. This proves the assertion. The exact orbit sizes on ordered pairs are $56,1512,1512,56$.

In particular the seven conditions $M(T_a x,T_a y)=M(x,y)$ already imply the shell rule for a scalar table M. These conditions are a preservation premise on the proposed read, not a requirement that an arbitrary physical instrument obey it. For the optimal crossing price the preservation follows from the formula just proved.

**Every generator matters.** Omit any one of the seven. Relative to a fixed $x_0\in S_u$ let $b(x)$ be the omitted basis coordinate of $x+x_0\in W$. Every remaining move preserves it. This bit takes both values. Indeed the omitted actor a is nonradical and charged, so the sector character sum at a equals 8. Hence 24 states in S pair positively with it. The move at a flips this bit there. More generally the differences of S span W, so fewer than seven fixed grade transvections do not act transitively. For the omitted-generator test put $g(x)=(-1)^{b(x)}$. If the missing coordinate of u is one then $g(x)g(y)$ already separates antipodes in rank one. If that coordinate is zero, multiplying the kernel K below by $g(x)g(y)$ gives a second rank-seven positive semidefinite kernel distinguishing antipodes and preserving all remaining moves. It differs from K even after normalization because K has no zero entries and g is nonconstant. Thus the full minimum-rank rigidity statement fails when any one offer constraint is dropped.

**Rank rigidity without a metric premise.** Consider real scalar tables M depending only on this price, so $M_{xy}=f(d_u(x,y))$. Require antipodes distinguishable, for example $f(0)\ne f(3)$. No monotonicity, positivity or normalization is assumed. The four shell matrices span exactly $I,P,J,H$. On P-even vectors H vanishes. J is nonzero only on constants. On the 28-dimensional P-odd space, J vanishes and H satisfies $H^2+8H=128I$. Its eigenvalues there are $-16$ and $8$. Their multiplicities are seven and 21 by $\operatorname{tr}H=56$. These direct-sum identities need only the factorization into distinct linear factors.

On each odd eigenspace M acts as a scalar. It cannot vanish on both because then columns for x and $\bar x$ agree. Thus $\operatorname{rank}M\ge7$. Equality forces M to vanish everywhere except the seven-dimensional summand, and it must be scalar there. The price itself furnishes this unique line of minimum-rank tables:

$$K=3J-2D=4(I-P)-H,\qquad K^2=24K.$$

Hence K has rank seven and $K=K^\mathsf{T}K/24$ is positive semidefinite. Positive diagonal alone fixes the sign of the scalar multiple in this minimum-rank class. Rank here is the minimum real linear factorization width of the full table, not an inference about physical register cost. Preservation under the seven moves is a meaningful extra requirement, as is minimizing rank. Without the latter, even the identity table can distinguish antipodes.

The columns divided by $\sqrt{24}$ have Gram matrix K. They are opposite on each pair, have squared norm three, and have squared separation $4d_u(x,y)$. The 28 resulting unoriented lines have absolute normalized overlap $1/3$. The 28 projectors onto unit representatives are independent: their trace-pairing matrix is $(8I+J)/9$, invertible. Since real symmetric $7\times7$ matrices have dimension 28, this also proves saturation of the real equiangular-line bound by elementary linear algebra. The same independence proof with any common squared overlap below one gives the bound. The 56-point metric has the familiar Gosset graph parameters. No classification result about those graphs is needed here.

## 5 · A transfer invisible even after every comparison continuation

Starting from its actual opening, make $x\mapsto x+u$ at i and leave the other seven unchanged. The entire ordered roster is transformed by the common isometry $T_u$. Every ordered sequence of future offers gives identical internal comparisons and identical hit or miss decisions on the unchanged and transformed rosters, by equivariance. Any decision rule based solely on these replies makes the same requests in both worlds. Even an indefinitely extended terminal interrogation cannot certify the hidden transfer. Pairing with the original x would expose it, but access to that old operand is an additional resource.

**Exact two-price law.** Let d denote the opening degree of i only in this paragraph, k the crossings, and L the total effective turns of an arbitrary implementation of the specified grade change. Write r and s for the numbers of crossings into and out of i. First $k\ge3$ by §3. Each of the d neighbors contributes its independent original coordinate to the final x, so each must appear as an actor at least once. In fact before the first activation of a resident as actor, its independent coordinate exists only in that resident. It follows that $L\ge d+s$.

If $s=0$, at least $d-k$ of those neighbors never act directly into i. Each such neighbor must act internally at least twice. After its sole internal act its original coordinate appears at another local slot. On the remaining six slots this nonzero column of bits cannot become zero through elementary operations unless the neighbor acts again. Writes into the neighbor do not alter this column on the six slots. Outgoing local actions into i do not alter it either. Exact restoration is therefore impossible with just one internal use. Thus $L\ge k+2(d-k)=2d-k$ in this case. The case $s=1$ is impossible by the span argument. When $s\ge2$, $L\ge d+2$, which also implies $L\ge2d-k$ here since $d\le5$ and $k\ge3$.

The following witnesses for slot zero attain the lower envelope. Each pair denotes actor then recipient, in chronological order. The checker transports each to all slots by an opening permutation preserving the table and replays all turns on the actual grades.

| Bank | k | L | Positive offers |
|---|---:|---:|---|
| E | 3 | 3 | 10 20 40 |
| U | 3 | 7 | 17 27 50 60 70 27 17 |
| U | 4 | 6 | 17 20 60 70 50 17 |
| U | 5 | 5 | 10 20 70 50 60 |

The lower bounds $L\ge k$ and $L\ge2d-k$ together with $k\ge3$ exclude every dominating alternative. For higher crossing counts the displayed witnesses already dominate. Thus even though a particular encounter may admit many respellings, there are compulsory participants and exact operational costs **conditional on the specified grade output**. Nothing forces an interaction without that condition.

## 6 · Replay

Run the standard-library command below from this directory and compare the result with [check.log](check.log).

~~~sh
python3 -B check.py
~~~

In addition to the formula checks for every charged normal, it replays 50,176 ordered pairs across 16 physical cuts, including all internal preparations and restorations, totaling 1,093,688 positive offers for those witnesses. Each is tested directly against the current B before use. The largest paths found by the fixed actor compiler are 40 offers in E and 82 in U. Only their crossing counts are asserted minimal. The exact antipodal tradeoff of §5 is independently replayed. [Machine-readable schedules](witnesses.json) include all 16 slots. These are deterministic finite computations and written proofs. Evaluation by a particular native interpreter and any physical acquisition claim are separate matters.
