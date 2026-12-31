# What an authenticated choice discloses

[Report 29](README.md) · [Source pins](peers.txt) · [Independent controls](peer.py) · [Exact results](peer.log)

A disclosure has a recipient. A controller may know every earlier probe and its reply. A later recipient may see only the addresses of selected hits. For a deterministic policy acting on that complete earlier tape, the next address adds zero information **to the controller**. The same address may identify a law **to the recipient**. All the sign budgets below use a specified binary target and a stated experimental law. None supplies probabilities to the 4,382 starts.

## 1. A law in five choices and a chart in one

Use [Observer 33](https://github.com/WILLxORxBILLY/obelisk-everything/blob/910784a0/new/observer-composition/REPORT-33.md) and [34](https://github.com/WILLxORxBILLY/obelisk-everything/blob/910784a0/new/observer-composition/REPORT-34.md) at the fixed specimen cut. The authenticated scalar probes read an alternating nondegenerate binary comparison $B$ or its compatible plus quadratic chart $Q$. Actual activation and calibrated access are hypotheses. Consider the [mixed acquisition](https://github.com/WILLxORxBILLY/obelisk-everything/blob/910784a0/new/observer-composition/internal/mixed/README.md). Release the pivot hit and four residual hits **only**, with their original addresses. Other opening hits are excluded. All five response bits are one.

The [first published example](https://github.com/WILLxORxBILLY/obelisk-everything/blob/910784a0/new/observer-composition/internal/mixed/examples.json) has upper triangular mask 656 and singleton mask zero. Its released addresses are
$$
 (1,32),\ (4,8),\ (10,16),\ (6,10),\ (4,26).
$$
They admit 424 bare laws, including 657. Authenticate the issuer's guarantee that the final four pairs are in the orthogonal complement of the first plane. Only 656 survives. Indeed those endpoints span the four-dimensional complement, the four equations fix its nondegenerate restriction, and the remaining cross entries vanish. The [general proof](https://github.com/WILLxORxBILLY/obelisk-everything/blob/910784a0/new/observer-composition/releases/Leakage.md) covers every run. Our checker independently filters all 13,888 laws on four published runs. The first pivot of the fourth run, law 657, is $(1,2)$. A recipient promised just these first and fourth worlds can tell them apart by pivot alone. The bare positive equations of the first delivery cannot justify that exclusion. No posterior follows from the count 424 alone.

Hold the law at 656. Chart masks 3 and 45 have identical released lists. Their third pair is $(6,8)$, separating both from mask zero. With equal prior on 0 and 3 the released list consequently drops the chart sign's conditional variance by one and reveals one bit. With equal prior on 3 and 45 both drops are zero. In the latter experiment call 17 reads $Q(32)$ as zero versus one, and **the address alone** at call 18 is 38 versus 50. Expose either reading to resolve the ambiguity. Exposing the other afterward costs zero further uncertainty. The selected-list recipient sees neither. These are disclosures of recorded contacts, with no claim that 28 abstract probes have a 28-turn physical implementation.

[Observer 35](https://github.com/WILLxORxBILLY/obelisk-everything/blob/910784a0/new/observer-composition/REPORT-35.md) also gives a physical countercheck. For standard adjacent pairing and zero initial chart mask, start at payload 10. Actors $(1,4)$ pass through (payload, mask) $(11,2)$ and actors $(4,1)$ through $(14,8)$. Both reach $(15,10)$. All hit bits are one, all carried roles zero since $Q'=Q\circ T_a$ and $T_a^2=I$. A fixed reader gives one at **both** middle payloads. It detects a role change here but still misses the order. The first reverse command differs, so the cut needs one further bit for undo if neither actor is retained. The middle payload's low bit attains the bound. Authenticating either actual command also suffices. The 19-bit rank-six operating register distinguishes current pairs, with no general provision for this history.

## 2. An exact selection and delay theorem for Origin

[Origin 32](https://github.com/WILLxORxBILLY/obelisk-everything/blob/abee4abf/new/relational-origin/REPORT-32.md) supplies the following family. On a plus space of dimension $2m$ put $s=2^m\ge4$. There are $F=(s^2+s-2)/2$ fresh nonzero values and $k=(s^2+2s)/4$ ordered fresh makers per marked output $z$. Let $L$ be a known maximal totally singular plane of dimension $m$. Sample each parent independently from a mixture of uniform fresh mass and uniform mass on $L$ minus zero, with mixing fraction $\tau$ on the latter, $0\le\tau<1$.

**Extra experiment.** Issue independent trials to each next hit, hiding all failed operands. Observe the number of failures, the mark and the ordered successful makers. Stop after a fixed $b\ge1$ successes. For inference on the entire family the minimal sufficient statistic is exactly

* $n$, total failures,
* $c$, number of successful pairs having a maker in $L$.

No positions within the sequence are required. If only the successful marks and waiting times are disclosed, just $n$ remains. If the waits disappear but successful makers survive, just $c$ remains. Marks alone give nothing about $\tau$.

**Proof.** Two members of $L$ cannot hit. Each mark is outside $L=L^\perp$, so precisely $s/2$ members of $L$ hit it and exactly $s$ of its ordered makers have one endpoint in $L$. Given a hit, every mark has the same probability. Put $h=s/k$. The hit probability and the conditional probability of a maker in $L$ are
$$
 G_\tau=(1-\tau^2)s^2/(4F),\qquad
 E_\tau=h\,\frac{1+s\tau/2}{1+\tau}
       =h+(1-h)\frac{2\tau}{1+\tau}.
$$
Indeed the uniform term gives hit rate $s^2/(4F)$, either cross term gives the same rate, and the all-plane term vanishes. Relative to a uniform ordered maker conditional on a mark, the likelihood factors for one and zero endpoints in $L$ are $(1+s\tau/2)/(1+\tau)$ and $(1-\tau)/(1+\tau)$. Positions within each group are therefore ancillary conditional on the group. Up to a factor independent of the parameter, the full likelihood is
$$
 G_\tau^b(1-G_\tau)^n E_\tau^c(1-E_\tau)^{b-c}.
$$
Two histories can share a sufficient cell exactly when their likelihood ratio is constant throughout this positive family. Necessity follows by conditioning on that cell, sufficiency by normalizing proportional rows. As $\tau$ tends to one the failure factor tends to one while $E_\tau/(1-E_\tau)$ diverges. Thus the counts $c$ must agree. Varying $G_\tau$ then forces equal $n$. Marginalizing the undelivered observations gives the two reduced claims.

In particular, through $n\le K$ the histories already require $(K+1)(b+1)$ distinguishable terminal codes for exact inference on all these parameters. Storing the two totals attains this at the cut. No bounded register handles arbitrary waits. This is a statistical bound with hidden miss operands, independent of how much more must survive to reverse the experiment. Replacing true opportunities by a chosen subset, or starting from a randomly selected successful event, changes the likelihood.

**Geometric price.** Take rank four, $L$ minus zero equal to $\{1,4,5\}$ and an equal prior on $\tau=0$ (positive sign) and $1/2$ (negative sign). Wait for one success in each world, keeping the wait private. Each mark is uniform and each mark-specific erasure probability for an independent actor of the same law is $2/3$ in both worlds. Disclosing the successful selection class gives event probabilities $2/3$ and $8/9$. The resulting conditional means are $-1/7$ and $1/2$ with masses $7/9,2/9$. Thus forgetting this single class at the mark reintroduces exactly
$$
 \Delta U=\frac79\frac29\left(-\frac17-\frac12\right)^2
          =\frac1{14},\qquad
 \Delta H=H_2(7/9)-\tfrac12[H_2(2/3)+H_2(8/9)].
$$
Here $H_2$ is binary entropy in bits. With the December 21 conditional-sign construction applied to this **preparation sign**, the folded area grows by $\pi/14$. Releasing instead just whether the first trial hit gives probabilities $4/9,1/3$, means $1/7,-1/11$, and variance drop $1/77$. The joint variance drop is $113/1365$. The four (mass, mean) pairs in order (in plane, immediate hit), (in plane, later hit), (outside, immediate), (outside, later) are
$$
 (8/27,0),\quad (13/27,-3/13),\quad
 (5/54,3/5),\quad (7/54,3/7).
$$
The delay bit after the class pays $31/2730$ in variance. Adding the two marginal drops overstates the answer by $7/4290$.

**A return to maximum entropy on one branch.** This cancellation holds in every stated rank for a unique nontrivial mixture. Write $D$ for an immediate hit and $C$ for a successful pair with a maker in $L$. Given the world, the waiting time is independent of the successful pair by the likelihood factorization. Compare zero with $\tau>0$. Then
$$
 \frac{\Pr_\tau(D,C)}{\Pr_0(D,C)}
 =\frac{G_\tau E_\tau}{G_0 E_0}
 =(1-\tau)(1+s\tau/2).
$$
Both events separately distinguish the worlds in law, in opposite directions. Their joint occurrence restores the prior odds exactly at $\tau=1-2/s$. With equal prior the two single-event signed means there are $\pm\tau^2/(2-\tau^2)$, yet observing both returns the conditional sign to mean zero, maximal entropy, unit defect and orthogonality to the constant on that cell. Conditioning on the actual mark and successful pair within it cannot disturb this return. Other branches account for the strict decrease of expected uncertainty. This is a return of a conditional prediction to the December 21 locus, without a claim of packet crossing or physical replay.

**Every exact delay has its own return.** Still for a single success, let $j$ failures precede it, retain $C$, and put $a=G_0/(1-G_0)$, $v=s/2$, $t_0=1-1/v$. The likelihood ratio on that branch is
$$
 (1+a\tau^2)^j(1-\tau)(1+v\tau).
$$
For each $j>0$ exactly one nonzero $\tau_j$ restores the prior. Below or at $t_0$ the ratio is strictly above one for positive $\tau$. Above $t_0$ solve
$$
 j=\frac{-\log(1-z)}{\log(1+a\tau^2)},\qquad z=v\tau(\tau-t_0).
$$
The right side increases continuously from zero to infinity. Divide both numerator and denominator by $\tau^2$. The numerator becomes $[-\log(1-z)/z]v(1-t_0/\tau)$, strictly increasing by the logarithm series, and the denominator decreases by strict concavity. Consequently $\tau_j$ increases to one. In fact $1-\tau_j\sim(1-G_0)^j/(1+v)$. The ratio equation first bounds $1-\tau_j$ by $(1+a t_0^2)^{-j}$, so $j(1-\tau_j)$ vanishes and $(1+a\tau_j^2)^j/(1+a)^j$ tends to one. This sequence parameterizes distinct preparations under a supplied trial clock. It asserts no compulsory waiting.

## 3. Authenticity of occurrence and the private response

[Origin 35](https://github.com/WILLxORxBILLY/obelisk-everything/blob/abee4abf/new/relational-origin/REPORT-35.md) and [36](https://github.com/WILLxORxBILLY/obelisk-everything/blob/abee4abf/new/relational-origin/REPORT-36.md) distinguish enabled edges from actual service. [37](https://github.com/WILLxORxBILLY/obelisk-everything/blob/abee4abf/new/relational-origin/REPORT-37.md) sharpens this to whole streams. Begin with identities 0 and 1 of meanings 1 and 2. Issue $(1,0),(1,2)$ to create identities 2 and 3 with meanings 3 and 1. The third ordered identity pair may be $(0,1)$ or $(3,1)$. Both receipts read $1,2\to3$. This is the earliest collision since there was no duplicated profile before call two. Origin extends these to identical profile streams despite one missing ordered encounter. Every deterministic carried update driven only by that stream agrees inductively. An authenticated first operand **identity** at call three separates the specified runs. A comparison address giving only its meaning cannot. Even perfect discrimination of those two paths entails no obligation to choose one.

[Blueprint 12](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ae659876/new/blueprint-contact/REPORT-12.md) supplies the opposite test. The same 68-bit packet 11,089 opens site 15. The issued schedule visits all 63 sites, one effective change is restored, and the [returned signals](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ae659876/new/blueprint-contact/ACCESS.md) control
$$
 o\longleftarrow o\oplus\bigoplus_i s_i b_i .
$$
Change only the independently wired bit $b_{15}$. All choices and geometry agree, while the answer flips. Under a fair two-world prior and known old output, selection gains zero and the answer gains one bit. An independent fair hidden old output masks that answer completely. The [19-bit calibration](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ae659876/new/blueprint-contact/CONTEXT.md) carries neither the site data nor the initial destination. The physical service prices 418,956 armed turns plus setup. Our control checks the six-turn identity at all 63 sites with both strobe values, suppresses the reply turn, and tests each private-bit flip at every address including all-off. It tests the response interface independently of the peer compiler and assumes the disclosed opening.

For the original merger this gives the boundary condition. A choice of pool, a report of its contents and a receipt authenticating its provenance are different observations. A zero-cost erasure relative to one recipient's current record need not be free after any of these disclosures. To impose equality after them all, verify the posterior equality in **each attained conditioning cell**. None of these source contracts requires that equality for an arbitrary hiding of the flat and active cells.

## 4. Follow-up at the new reference handoff

The later [Blueprint consumer](https://github.com/WILLxORxBILLY/obelisk-everything/blob/431045e0/new/blueprint-reference/CONSUMER.md) accepts $J+\delta e$, $0\le J<64$. It produces a tag, private reply and pure successor $J+y_J$ with off mapped to zero. Here $y_J$ is the least binary axis hitting $J$. [Independent control](follow.py) checks the two pulses, response and successor on all 63 sites and both private replies. It uses the peer's specified common aperture. It does not recompile that entire study.

A useful extra test at this cut is to release only the successor. In the lowest nonzero adjacent pair the states 01 and 10 both go to 11, and 11 goes to 10. The higher pairs are unchanged. There are $16+4+1=21$ triples, hence 21 double fibres and 22 singleton fibres including off. Further pure successors never separate a collision. Undo of $J$ needs exactly one extra binary code in the worst case, or $42/64$ bit of conditional entropy under a uniform public address law. Retaining the selected tag decodes $J$ directly by projection. Under independent fair private bits the reply alone cannot distinguish the collided addresses. With fixed known opposite bits on such a pair, it can. Only the public address is priced here. The lift bit also needs preservation for inversion of the entire input if both lifts are possible. The emitted nominal incidence has identity semantics separate from profile equality.

## 5. Which record can certify an actual transition?

[Origin 38](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b8dcd68c/new/relational-origin/REPORT-38.md) derives tours under a specific local rule on continuing finite trees. Its incoming-arm transitions must cycle through the arms. An identified orbit can then have a determined edge count. The packet bank has disconnected invariant blocks and supplies no such tour across them. [Origin 39](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b8dcd68c/new/relational-origin/REPORT-39.md) distinguishes the actor's binding, an authenticated firing and permanent evidence of completion. In its hidden shift experiment $x$ and $x+h$ differ on available tests $C$ by $B(v,h)$ for $v\in C$. The exact separating condition on allowed shifts is $D\cap\langle C\rangle^\perp=\{0\}$. With a fair prior on zero and a surviving nonzero shift, every local prefix has zero variance and bit gain about that alternative. One exterior row hitting the shift gives both gains one. It need not certify firing. A bypass returning the same row value is a separate alternative.

A two-world test makes the connection precise. On any finite table a target is decodable at a cut iff **every** pair of worlds with different targets has disjoint possible records there. If two share a record, the uniform prior on just that pair leaves positive conditional entropy on it. Conversely disjointness gives the decoder. Thus a zero-residual demand over pair priors exactly recovers the algorithm's deterministic distinction test. This differs from zero *extra* loss in hiding a branch. A constant record can have zero extra loss and still leave the entire question open.

[Integration 14](https://github.com/WILLxORxBILLY/obelisk-everything/blob/53e8ec60/new/integration/report-14/03-context.md) prices a label required sharply after every appendable service word by a direct sum of the per-label service dimensions. In the local merger, for pure delay service, the separated class survives advances. If the receiver must recover that class and the current exact sign after every delay, a closed deterministic realization on the merged support needs exactly **514 states**. Both flat signs are distinct constant streams. All 512 active phase starts have different streams by the exact period. Their cyclic advance and the two fixed points attain the bound. The same lower bound holds for a unitary device with perfect terminal read since a distinguishing delay sends any two alternatives to orthogonal supports. The permutation realizes it. Even if the class is omitted from the demand, exact sign streams already separate all 514 states. Hence the conditional one-bit class price cannot simply be added on top of a complete stream implementation. The one-bit price in Appendix F is for matching the split predictions after one answer.
