# Recovering the entire observable future from a silent pair

[Ledger and precedent](LEDGER.md) · [Replay](Replay.md) · [Lab](index.html) · [Plates](plates/Field-notes.pdf)

## 1. What is forced

**The first positive comparison can be removed as an input.** One fixed scalar comparison and current-role turns suffice to acquire the exact all-futures state from every finite bank. The online bill is polynomial after size-only compilation. In a second contract, allowing ordered pair braids, the exact entire table can be learned uniformly with one bit per unordered pair. Neither experiment entails that the same individual returned. Even their combined observations admit complete replacement between commands.

### 1.1 The experiment, using F12–F14

| Field | Chosen formulation |
|---|---|
| X | $n=k+2$ current roles in a binary alternating space, including the tap pair $x=0,y=1$. Their initial comparison is zero (cold). Charge one additional read if initially unspecified. |
| S | Requested command stream and selected scalar tap readings. No hit flag, other output, ambient basis, source identifier, supplied connectivity or selected route. |
| T | First determine if any allowed continuation could ever make the pair positive. Ultimately predict the comparison after **every** finite word from the original cut. The empty word is included. |
| A | Total F18 turns $i\to j$ on distinct current roles. A miss leaves the recipient unchanged. The search uses only interior actors and recipient x. The later acquisition uses the full turn menu. Section 1.5 changes the menu explicitly. |
| C | Separate scalar readings, commands to the last reading, undo commands, classical synthesis, and physical premises. Restarts must restore the same original table. |
| Equality | Same answer on each allowed word. No supplied source equality. The comparison algebra is the binary one in the register. |

Write $G_{ij}=B(v_i,v_j)$, a symmetric matrix with zero diagonal. Every such table occurs, even using independent roles in the nonsingular space with matrix $\left(\begin{smallmatrix}G&I\\I&0\end{smallmatrix}\right)$. The second block is unavailable to the learner. F18 changes $v_j$ to $v_j+G_{ij}v_i$. Thus for $\ell\ne j$,

$$G'_{j\ell}=G_{j\ell}+G_{ij}G_{i\ell}.$$

All sums on profiles and tables are binary. The rule is involutive. No edge can cross an existing component cut and applying the inverse gives equality of component partitions. Hence the table on the common component of x and y, with everything else zero, suffices to execute all future comparisons. Use a single zero table $\bot$ when they are separate. Call this projection V. Sections 1.2–1.4 recover V from the permitted observations, proving its necessity as well. Two unequal projections yield a first differing bit in the deterministic procedure, hence a separating word. This gives an operational proof of the [parent quotient](../continuation/Proof.md) without its shortest-word theorem.

### 1.2 The exact criterion for a universal search

Index the k interiors locally by $0,\ldots,k-1$ (add two for actual addresses). Write M for their induced table and a,b for their initial columns against x,y. Let R be the union of components of M meeting the support of a. Then x reaches y exactly when $b|_R\ne0$. Indeed every simple path between them runs through such a component. Throughout search, y and the interior bank stay fixed.

Begin with $h=a,z=0$. For each letter i use the pre-update bit $h_i$ in both assignments

$$h\gets h+M_{:i}h_i,\qquad z\gets z+e_i h_i.$$

The first vector is the current comparison column against x. The latter records formal changes to x, so $v_x(t)=v_x(0)+\sum z_i(t)v_i$ and the tap equals $b^Tz(t)$. This identity survives dependencies among the actual profiles. Both vectors stay supported on R. Say i **fires** if addressed with $h_i=1$. This event is private.

**Sampled criterion.** For fixed M,a a given word and set J of reading times work for every b iff

$$\operatorname{span}\{z(t):t\in J\}=\mathbb F_2^R.$$

If the span is proper, take a nonzero annihilator on R and extend by zero. That b and the zero b have identical replies and opposite reachability. Conversely full span detects every b nonzero on R. This is also the zero-branch criterion for adaptive search. Before the first positive reading there is only one possible reply sequence.

**Every-prefix criterion.** When J contains every step, successive differences of z give exactly the fired unit vectors and zero. Thus all of R must fire. For fixed M, let $C_j$ be the component of j and take the pre-command linear forms $a\mapsto h_j$ at all occurrences of j. Those rows vanish off $C_j$. Search works for **all** a,b iff each such row family has rank $|C_j|$. A missing direction a in that component makes $b=e_j$ invisible. Conversely any a nonzero on that component fires j at least once under full rank.

Consequently on any connected M, even known to the compiler, a universally correct one-sided zero branch requires **at least $k^2$ commands**. Each of k actors needs k rows. At least k scalar samples are necessary by the first criterion with any nonzero a. Both lower bounds still hold with restored trials since their rows simply stack. For k from one to three the minimum number of commands with full sampling is 1, 4, 13. [Exhaustion](verify.py) orders symbols by first appearance, prunes only by the k-per-letter bound and includes immediate repeats. These bounds concern the one-sided menu.

### 1.3 A polynomial-length word exists at every size

Here is a deterministic finite counting construction. It needs no physical randomness, mixing hypothesis, outside identifier or sign choice. The estimates use real numbers to count finite strings. For $k\ge1$ put

$$L=2k^3\left(\binom{k}{2}+k+\lceil\log_2 k\rceil+1\right).$$

**Claim.** Some word of length at most L passes the every-prefix test simultaneously on every M,a,b. For $k=0$ a cold pair is already disconnected.

Fix M,j, let $c=|C_j|$ and let $\Omega$ contain all h nonzero somewhere on $C_j$. Each $S_i h=h+M_{:i}h_i$ is an involution preserving this set. On real functions with the counting inner product let $P_if(h)=f(S_i h)$ and $Df(h)=1_{h_j=0} f(h)$. Use the symmetric nonnegative matrix

$$K=\frac{D+\sum_{i\ne j}P_i}{k}.$$

When j is requested on a lit j, discard the word. At a dark j its action is identity. Thus $k^d(K^d\mathbf1)(h)$ counts surviving length-d words from h, by induction. Its energy obeys

$$k\langle f,(I-K)f\rangle=\sum_{h_j=1} f(h)^2+
\tfrac12\sum_{i\ne j,h}(f(h)-f(S_i h))^2.$$

**The essential estimate.** For each h choose a lit vertex u of minimum distance to j in $C_j$, breaking ties by label. Preselect one shortest path from each u to j, depending only on u. Follow it, pulsing each vertex up to but excluding j. Every next vertex was initially dark by minimality, and no earlier nonconsecutive pulse can touch it because a shortest path has no chord. Inductively j ends lit. This argument includes the zero-step case $u=j$.

Telescope $f(h)$ as differences along this path and the final value. Cauchy–Schwarz costs at most c terms. For **one fixed u**, a given directed difference indexed by (i,state) occurs at most once among all starting h assigned to u. Indeed i has one position and the prefix to that position is a bijection. The same injection holds at the final value. Summing over at most c choices of u costs another factor c. Therefore

$$\|f\|^2\le 2kc^2\langle f,(I-K)f\rangle.$$

Entrywise nonnegativity gives $|\langle f,Kf\rangle|\le\langle |f|,K|f|\rangle$. Symmetry then bounds the absolute operator norm by $1-1/(2kc^2)$, including negative eigenvalues. For fixed M,j the fraction of words that miss j for **some** eligible h is at most

$$\langle\mathbf1,K^L\mathbf1\rangle\le 2^k\exp(-L/(2k^3)).$$

Sum over $k2^{\binom{k}2}$ choices of M,j. The resulting bound is strictly below one since $e>2$. Adding $\lambda\ge0$ integral units inside the parentheses defining L gives a bad fraction below $2^{-\lambda}$. This is a counting bound over candidate command strings. No distribution on hidden tables or encounters is involved.

**Synthesis cost.** Store for each (M,j,h) the integer numbers of surviving suffixes at depths zero through L, using the k successors above and zero for discarded states. Maintain the live multiset of initial triples through the prefix. Choose the letter minimizing the sum of surviving suffix counts from its resulting triples, breaking ties by label. If the total before selection is below $k^d$, some letter leaves less than $k^{d-1}$ by addition. With zero remaining letters the total is zero. Stop earlier if the multiset empties. This constructs one word from size alone. With $N\le k2^{\binom{k}2+k}$ triples, dynamic programming takes $O(LkN)$ integer additions after transition tabulation, $O(LN+kN)$ stored entries and $O(1+\log N+L\log k)$ bits per count. [Integer implementation](verify.py) exercises this construction through k=3. **The general guarantee is polynomial online with exponential offline synthesis.** The much shorter supplied tapes are separately certified.

### 1.4 Acquiring the original state and returning the bank

Read along the compiled word until a 1 or exhaustion. On exhaustion return $\bot$ and undo the requests. On a 1 keep that current bank and use the following hot procedure, implemented by [the unchanged parent learner](parent.py).

* For each interior i, classify $(G_{ix},G_{iy})$. Trying $i\to x$ flips the tap precisely for 11. Prepending $x\to y$ or $y\to x$ tests 10 or 01 respectively. Undo every test. Place the nonzero patterns on a queue, leaving the others outside.
* For a queued i and a later queued j, use at most two tap turns to put i adjacent to x and j adjacent to y. The two elementary shears permute the three nonzero patterns. For a direct verification test the empty word, either single shear and both orders of two distinct shears. These cover all nine input pairs. Then $i\to x,j\to y$ flip the bit by $G_{iy}+G_{jx}+G_{ij}$ in that tap basis. Undo and recover $G_{ij}$.
* For an outsider j, temporarily do $i\to j$. Its pattern is now either 00 or the known pattern of i, testable in one read by the first rule. Undo. On a hit record the edge, then commit $i\to j$ and append j. Earlier processed vertices had known zero links to this outsider, so those new links are computable. Its links to later unprocessed vertices are deferred. No other unknown becomes necessary for the processed rows.

Every interior pair is tested at most once. When the queue empties there is no edge to the outside. Component invariance now proves completeness. Undo committed admissions in reverse on the physical model and on the learned table. Finally undo the search prefix on both. The projection commutes with these updates, including any command wholly off the common component. No initial hot witness was needed.

Writing $m=\binom n2$, $Q=3k+\binom k2=m+n-3$, the cold upper bound is $L+Q$ scalar reads and $2L+8Q+2k$ commands with restoration. Each hot test costs at most four forward and four inverse commands. Replace L in the read bound by the number of selected samples for any verified sparse tape. For n=8 this gives **at most 93 readings and 800 turns** on every cold input. For an initially unspecified pair first read once and enter the appropriate branch. A known cold $n=2$ needs no calls.

### 1.5 A uniform optimal scan under the ordered braid menu

Remove the cold promise for this theorem. On an ordered pair allow the native profile operation

$$R_{ij}:(v_i,v_j)\mapsto(T_{v_i}v_j,v_i),\qquad T_a b=b+B(a,b)a.$$

Since $T_a^2=1$, $R_{ji}$ undoes $R_{ij}$. It is a turn followed by exchange, **including exchange on a miss**. It acts at current slots and observes only the same tap. No output names or permutation trace are read.

Read slot 0 against the fixed slot 1. For $i=2,\ldots,n-1$ apply $R_{i0}$ then read. Each previously untouched i arrives unchanged at 0. These $n-1$ readings are exactly the original row of 1. When $n=2$, stop. Otherwise apply $R_{n-1,1}$. Its actor enters 1 unchanged, ejecting the old pivot in transformed form outside the active prefix. Recurse on slots $0,\ldots,n-2$ starting with that immediate reading.

**Decoder.** By induction recover the entire smaller table. Rename its slot 1 back to $n-1$. This is precisely the table on the old nonpivot slots after the first scan. Invert that scan with the reversed list of $R_{0i}$ using only this smaller table. This works because none of those operations uses the old pivot. Insert the original measured row. Induction starts with the one comparison. In particular the method applies to singular, empty and disconnected banks. Undo the complete request word on the bank as well.

The recurrence gives m readings and $m-1$ intervening braids, or $2(m-1)$ with restoration. The command plan is fixed. Row-by-row updates cost $O(n^3)$ binary operations with straightforward dense bookkeeping, using a mutable table with $O(n^2)$ space. No size-specific search. All $2^m$ possible answers occur, so any exact deterministic binary observation protocol needs m readings in the worst case. A decision tree with at most $m-2$ state changes per branch has at most $m-1$ informative tap readings there, since rereading an unchanged state is redundant. Thus the forward count is optimal too. For a known cold first pair omit its reading. The bit count decreases by one. No optimality claim for the restoring command count.

**Smallest separating example.** Three roles with only edge 1–2, versus three isolated roles. All turn-only replies are identically zero. One $R_{20}$ exposes the differing edge. There is no difference left for a two-role table once its sole bit is fixed. This also explains why a scan cannot be silently compiled into the weaker menu. A controller free to retarget the tap to arbitrary roles would have a different resource bill.

## 2. What is supplied

Commands are admitted, addresses have their current-slot meaning, comparisons are exact, and each later request receives the specified successor relation. A known finite size, a stable menu, and the ability to read at chosen positions are operational premises. No physical source, renewal mechanism, occurrence scheduler or independent probability law follows from the proof. Search can follow one trajectory. A restored trial means that inverse commands really act on the reached state. Neither the initial cut nor faithful enactment is inferred from successful replay.

**The individual question, including both menus.** Starting with any table G, execute one requested successor on G and realize the resulting table afresh using the enlargement in 1.1. Repeat after every step. Another realization holds all roles in one fixed space and performs the stated operations there throughout. By induction on adaptive histories every tap bit and therefore every subsequent request agrees. The two models can assign opposite truth values to retention through reuse. Even a perfect table scan at every cut cannot separate them. One can also replace a single occupant by another copy of its current profile before a particular comparison, with all else fixed.

The absolute comparison-only countermodel uses two calls and two addressable roles, the minimum for reuse of a distinct-role pair. With binary symplectic generators a,b of pairing one, compare (a,b) twice, with a distinct individual carrying a on the second call in the replacement run. Only two simultaneous roles are needed. This uses a physical interpretation of copies, outside the algebra. With **two different literal source ports** and a fixed, separate, positive partner, the smallest native witness has three ports. Rows 0 and 1 are $(0,0,1)$ and row 2 is $(1,1,0)$. The second request uses port 0 again or uses 1. Both comparisons yield one. [Individuals.obl](native/Individuals.obl) keeps their literal IDs distinct and the two retention labels supplied. The comparison fibre is mixed. If observed requests already expose which literal source was used, that extra record resolves the literal question. An observed literal name alone still admits fresh physical realizations of its value.

**The smallest failure of a tempting periodic substitute.** With three interiors take the two edges 0–1 and 0–2, $a=(0,1,1)$ and $b=(1,0,0)$. In the sweep 0,1,2, actor 0 starts dark. Both leaves fire and toggle the center twice. It is dark again at the next sweep. After two sweeps z also returns. The connected pair stays silent forever. With one interior the only connected case fires immediately. With two interiors and no edge their syndromes stay fixed. With one edge the nonzero syndromes 10, 01, 11 cycle under a two-letter sweep and both actors fire. Hence three is minimal for repeating a fixed permutation with every step read. This differs from an end-to-end simple path on all roles.

**Implementation boundary.** The [native fixtures](native/) are evaluator executions. Seek trials recompute the exact growing expression prefix and feed just its last scalar to the learner. Scan trials evaluate their predetermined prefix in batch. The interpreter exposes the two returned braid profiles as a pair. To continue in scalar expressions, the harness writes its first projection as `turn` and the second as the previous actor, verifying both against each native `braid` result. These additional expressions and the final full-row audits are verification work. [Run ledger](evidence/replay.txt) charges prefix reexecution separately. No hardware retention claim is made.

## 3. Minimum repair and a sharp depth boundary

### 3.1 A particular missing reading

Choose the k=6 tape in [tapes](tapes.json), with [60 sample positions](samples.json). Bit r of the interior mask indicates the r-th lexicographic unordered pair, starting at bit zero. The two inputs

$$ (M,a,b)=(5267,22,24)\qquad\text{and}\qquad(5267,22,0) $$

agree at the first 59 samples and separate at command 262. See [Omission.obl](native/Omission.obl), with two alternative fixed right columns in a single ambient space. In that two-case fibre the joint question is free until the final measurement. A single distinguishing bit is necessary and sufficient. More generally, [certificates](data/cert.json) supply for **each** retained sample a connected input whose only positive selected reading occurs there. Zeroing b supplies its disconnected mate. Hence no proper subset of these samples covers this tape. This is inclusion minimality with fixed commands and positions, without a global optimality claim.


#### The exact price of the next distinction when M,a are given

Keep the one-sided menu. Supply M and a to the controller, leaving b unrestricted. At a cut **just sampled**, let U be the span of all sampled changes including the current z, let $r=|R|$ and $q=\dim U$. An all-zero record forces reachability false exactly when $q=r$. If $q<r$, its minimum worst-case repair to decide reachability is exactly $r-q$ additional scalar readings. The same price recovers $b|_R$ on any consistent record if that full column is the target.

The reason is stronger than an information bound on a binary question. Each reading is one linear functional of b. On the all-zero branch fewer than $r-q$ further readings leave a nonzero annihilator supported on R, hence opposite answers. For full recovery any consistent affine fibre has $2^{r-q}$ possible restrictions.

**Exact waiting time.** Let $D_U=\{i\in R:e_i\notin U\}$. At positive deficit, the shortest number of one-sided turns to **any** new independent reading is

$$1+\operatorname{dist}_M(\operatorname{supp}h,D_U).$$

Every component of R still has a lit vertex by invertibility. The first departure of z from U must fire an actor in $D_U$. A vertex can first become lit only from an already lit neighbor. Thus the distance to that set is a lower bound on preparatory commands. Take a shortest path from a lit vertex to the set, pulsing in order **including** its endpoint. All earlier pulses are in U, every successive vertex fires by the chordless path argument of 1.3, and the last step leaves U. Read once, enlarge U and repeat. Each waiting period costs at most k turns. The construction uses polynomial arithmetic, and all forward requests can be inverted at the end. The result is an exact next-read delay and an exact total read count. Greedy shortest waits need not be presumed globally time optimal.

For the recorded witness the 59th reading is at command 258, with $q=5,r=6,h=8,z=24$. Local actor 3, current role 5, fires immediately, producing $z=16$. An informed controller can therefore charge one more turn and one read at **259**. The universal schedule also uses that pulse, but samples at **262**. A controller told the initial M,a could have found a positive on this particular input by trying role 6 at entry. These three deadlines answer different questions. [Check](repair.py)


### 3.2 The promised path family

Promise either disconnection or a path $x,P_1,\ldots,P_k,y$ with all k interiors in an unknown order P. Interior profiles remain fixed. A trial may direct an interior at either endpoint. Direct turns between the two endpoints are harmless up to the first positive comparison. Each trial starts at the original bank. Charge **forward deadline** D per trial, with return charged separately.

**Theorem.** Two restored trials with
$$D=\lfloor(k^2+1)/2\rfloor$$
and at most $2\lceil D/k\rceil$ total reads suffice for discovery. For every fixed $0<\varepsilon<1/2$, deadline at most $(1/2-\varepsilon)k^2$ requires $\exp(\Omega_\varepsilon(k))$ trials, even with both recipients and every step observed. Thus the leading deadline constant for polynomially many trials is exactly one half in this menu.

**Construction.** Move only x. Represent the syndrome by adjacent differences $h_{P_i}=s_{i-1}+s_i$ of $k+1$ binary cells, initially $(1,0,\ldots,0)$. A pulse at $P_i$ just swaps cells $i-1,i$. Indeed the difference at that edge is unchanged and its neighbors toggle by the difference. The tap equals the final cell $s_k$ by the same update at the last edge. Thus one token moves on a line.

Repeat one permutation of all letters. Once an edge moves the token forward, the next required edge arrives before the old edge repeats. Thus the first entry to the last cell occurs at the greedy subsequence completion of P. It stays there until at least the end of that sweep. Use an order and its reverse on separately restored starts. If $p_i$ is the position of $P_i$ in the first order, the two completion times sum to

$$p_1+(k+1-p_1)+\sum_{i=1}^{k-1}[(p_{i+1}-p_i)\bmod k+(p_i-p_{i+1})\bmod k]=k^2+1.$$

The residues are positive for successive distinct letters. Read at sweep ends and the deadline if it cuts a sweep short. On success one may invoke the hot learner before reversing. The discovery-only budget is at most $4D$ turns including inverses. [Enumeration](data/paths.json) verifies every permutation through k=8.

**Necessity of a subsequence.** Consider a fixed all-zero trial. Let A list letters acting on x and C those acting on y. Write $T_A$ in chronological application order. Each action is a bilinear isometry and its own inverse, so
$$B(T_A x,T_C y)=B(T_C^{-1}T_A x,y).$$
If positivity occurs at any prefix, take its first occurrence. Every direct endpoint command through that occurrence acted trivially. The token must have crossed all edges in order, even if it retreated along the way. Thus P is a subsequence of the full zero-branch string $A\,\mathrm{reverse}(C)$, whose length is at most D. The corresponding prefix string is a subsequence of this full string. This argument handles intermediate positives that were never read.

**Counting short strings.** Fix an arbitrary word of length D. For counting only, give the $k!$ orders equal weight. Append periodic full sweeps to define every next occurrence. For every offset through D record the order of first future appearances of all k symbols. Greedy subsequence matching incurs a waiting time at least the rank of the next letter in that order, ranks starting at one. Beyond D use a fixed ranking for all further estimates, since no such run completes in time.

Take $\delta=\varepsilon/4$, $m_0=\lfloor(1-\delta)k\rfloor$. After revealing the first $i-1$ letters of P, the remaining set has size $r=k-i+1$. At each fixed i it is a uniform r-subset. For **each fixed offset** the chance that its mean rank falls below $(1/2-\delta)k$ is at most $\exp(-\delta^2 r/2)$. To see this, reveal r distinct ranks in order and track the conditional expectation of their final sum. Each increment has mean zero conditional on the past and absolute value at most k. Indeed after the next draw the change is the deviation from the previous mean multiplied by the fraction of the other available positions left unselected, with deterministic last draw costing zero. For any such centered increment X bounded by k, convexity bounds the conditional exponential moment by $\cosh(\lambda k)\le\exp(\lambda^2k^2/2)$. Multiplying and optimizing gives lower-tail bound $\exp(-u^2/(2rk^2))$ for deficit u. Use $u=\delta kr$.

Union bound over the first $m_0$ steps and **all** $D+1$ offsets costs at most $k(D+1)\exp(-\delta^3k/2)$. This avoids conditioning on a biased, path-dependent offset. Outside that event the actual conditional mean rank at every such step before completion exceeds or equals the chosen threshold. The actual rank minus its conditional mean is another centered increment bounded by k, regardless of whether the bad event occurs. The same bound makes a total deficit exceeding $\delta k^2$ cost at most $\exp(-\delta^2 k/2)$. On the remaining completed words, elapsed time is at least

$$m_0(1/2-\delta)k-\delta k^2>(1/2-\varepsilon)k^2$$

for sufficiently large k, a contradiction. Hence each short word covers an exponentially small fraction. Adaptive exact tests have a fixed list of zero-branch trials on a disconnected input, and those trials must cover all P. This proves the claim. The counting proof places no law on physical inputs. Internal mutations would invalidate the fixed-edge reduction.

### 3.3 What repair can mean

For a mixed binary target on the two-run retention fibre, at least one independently varying bit is necessary. Its truth value is sufficient as a record. Any such one-bit record on that pair equals the answer up to complement. This prices information only. No sequence of the tested value operations produces it. A physical law excluding one history, or an independent occurrence-sensitive record, changes the input. For learning V no independent positive reference is required. For recovering an arbitrary table, allowing the ordered exchange removes even the component obstruction with the exact price in 1.5. These are distinct targets.

## 4. Next irreducible reduction

Does a deterministic algorithm running in time polynomial in k, **including compilation**, print a polynomial-length one-sided word satisfying the simultaneous component rank criterion for every M? Equivalently, can it build a polynomial-cost deterministic one-sided cold decision tree with polynomial zero-branch computation? Run such a tree against all zeros for the converse, keeping inverse requests if it restores. A fixed word already gives the forward direction. The spectral argument resolves existence and the online question only. Open quantitative gaps include the optimal length between $k^2$ and $O(k^5)$, the minimum sparse read count over all tapes, and the effect of allowing mutable interiors on the path deadline. No novelty claim against the literature is needed for these conditional results.
