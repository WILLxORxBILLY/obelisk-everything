# Did the five answers ever hold together?

**Review Codex Sessions** · Assignment 11 · 2 January 2027

## 1. Scope and decision

**No.** A single positive turn of a single tracked case can give a five-bit report that never held on any case of the chart. Even the initial chart, terminal chart, exact actor counts and all future grade responses together can fail to settle whether the reported value ever occurred.

The distinction starts in the language. Dictionary entry 7 evaluates a read at the current aligned case snapshot. One formula evaluated at one valuation shares that valuation by definition. Entry 4 supplies an ordered domain. Neither rule binds five separately delivered values to a single evaluation. We therefore distinguish three questions.

1. **Possible value.** Is the tuple attained in some admissible model?
2. **Visited value.** Did the designated slot have that tuple at some cut in the specified acquisition interval?
3. **Common encounter.** Were these five replies obtained together at one cut from that slot?

The last implies the second, which implies the first. All three use truthful answers. The examples below separate the implications. Cuts denote places in a finite word, with no metric time or spontaneous update postulate.

**Formulation and stripping.** F12 takes the cases to be legal words with acquisition placements, retained view the actual delivered replies and declared side data, target one of the questions above. F14 preserves the slot and its order throughout each history. F15 requires constancy on each retained fibre. F16 calls an attained fibre with both answers undetermined. F17 permits Boolean reconstruction from jointly available queries. It cannot enforce joint availability. We remove the common valuation between calls and allow lawful F18 turns there. A comparison context has a single input and all its outputs refer to it. No unreported motion inside a context is allowed. That is a priced interface premise.

**Boundary.** A permitted interleaving suffices to defeat necessity. We do not infer that anything moves, that there is a scheduler or that real equipment performs an acquisition. The figures and the executable examples describe finite relations.

\newpage

## 2. The smallest obstruction, then the historical one

On an alternating binary plane take $B(a,b)=1$, $c=a+b$. The charged turn $T_c$ sends $b$ to $a$. Read against $a$ before and against $b$ after. The report is $(1,1)$, the actual responses are $(1,0)$ and $(0,1)$, and the static case $c$ gives $(1,1)$. This is Minimal.obl. One truthful scalar always has a witness at its own cut. Zero changes on a fixed slot make all answers simultaneous in value. An alternating space of dimension at most one admits no positive turn. Thus two independent probes, rank two, two occupied cuts and one positive turn are minimal for a new, attainable value in this fixed-reader linear model. Dependent binary probes are copies or zero and cannot give a new *attainable* pair.

**Historical bank.** Work in $V=\mathbb F_2^8$ with elementary masks $E=(1,2,4,8,16,32,64,128)$ and comparison matrix $B$ with row masks $(22,41,73,134,97,146,148,104)$. The ten covectors of the reference chart are

$$S=(24,72,88,96,132,144,152,205,219,242).$$

Write $x=Bv$ for a case, $[x,a]=x\cdot a$ for parity and $q(a)=\operatorname{wt}_S(a)/2\bmod 2$ for charge, counting rows positive on $a$. On a hit the dual F18 update is $x\mapsto x+Ba$, otherwise $x$ stays fixed. We apply it uniformly to the ordered chart. The probes $p=(4,1,2,32,8)$ stay fixed. Pack their replies in that order, first bit least significant, as $\pi(x)$. The reference support is $Y=\{0,1,8,12,16,19,22\}$.

Use the first case of $(26,102,106,126,158,164,180,201,223,240)$. The chart belongs to the orbit. Actor 2 hits and adds 41. With a divider marking the change of read source, the rows in probe order are

$$\begin{array}{c|cc|ccc|c}
x&4&1&2&32&8&\pi\\ \hline
26&0&0&1&0&1&20\\
51&0&1&1&1&0&14\\
\text{received}&0&0&1&1&0&12
\end{array}$$

Both real words trigger both previous alarms. The received word clears both and equals $\pi(242)$. No slot at either cut has word 12. In Split.obl the profiles for these three cases are 206, 204 and 38. The interpreter computes the turn, comparisons and both alarms. This invalidates one row witness. A chart verdict requires a separate test.

\newpage

## 3. Even the terminal state forgets the difference

Start at the actual ordered chart

$$Z=(57,72,96,121,132,147,186,205,241,249).$$

Follow the third slot, initially 96. Actors 32 and 64 compare silently to each other. Both compare positively to the case, so both orders consist entirely of hits there. Each toggles its own projected coordinate, respectively the third and first. The entire table evolves by commuting involutions.

$$\begin{array}{c|ccc|ccc}
\text{order}&x_0&x_1&x_2&\pi_0&\pi_1&\pi_2\\\hline
32,64&96&242&102&8&12&13\\
64,32&96&244&102&8&9&13
\end{array}$$

Read the first two bits at the start and the other three at the end in **both** runs. The report is 12. The upper path visits 12. On the lower path even the other nine slots avoid 12 at every cut. This remains true if exactly which cut supplied each reading is disclosed. There are no substitutes or failed calls. Two different orders of one fixed multiset need at least two letters, so this example is shortest in that class.

Now move all five upper acquisitions to its middle cut, withholding their placements. The answers remain the same. This gives a genuine one-valuation counterpart to the split lower history. Keep the upper history fixed and vary only those placements. Even knowing the entire word of turns cannot distinguish actual joint delivery from equal answers assembled across cuts if placements are hidden.

**F20–22.** The two ordered terminal charts coincide pointwise. Every later experiment depending only on that state and common controls therefore agrees by induction, including adaptive choices. A retrospective visit question can distinguish these histories. If it is placed in the future service, the sufficient state must refine the terminal chart. A one-bit record of the order suffices for this two-case visit service and zero bits fail. No claim is made about a different service exposing history, phase or acquisition placements.

**Transport control.** Acting on case and probes together preserves every comparison. With known bound transports one can also pull readings back to an initial reference, subject to sufficient linear rank. Recovering a reference value still does not certify that five separate calls were one event.

\newpage

## 4. An exact price for retaining a past encounter

Take $m$ labelled pairwise orthogonal charged actors. Each hits a fixed initial case. Execute each once in an unknown order, a restriction for this theorem. Orthogonality keeps every hit positive. Let $D$ have columns $\pi(Ba_i)$ for a linear panel $\pi$. After the set $J$ of actors has acted the value is

$$y(J)=y_0+D\mathbf{1}_J.$$

Every permutation reaches the same final chart. A visit to $t$ occurs exactly when the chain of prefix sets meets the fibre of $t$. Thus it is forced by the multiset exactly when removing that fibre disconnects the empty set from the full set in the directed subset lattice. Reachability in subset order gives the answer in $O(m2^m)$ edges with $2^m$ flags, plus evaluation of values. This is an exact test, without a claim of optimal computation.

**Archive theorem.** Let the permitted later queries be $t\in L$. Define $C(w)$ to be the set of visited words of order $w$ intersected with $L$. An exact terminal record independent of the later question costs

$$\left\lceil\log_2|\{C(w):w\text{ allowed}\}|\right\rceil$$

fixed bits. Two different sets disagree on a question, so their records must differ by F15. The index of the set attains the bound. This prices retained information. Building a general index by enumerating orders can take factorial work.

If $D$ has full column rank and all values can be asked, each set recovers its chain. Invert $D$ on the image of $y+y_0$, then order the preimages by cardinality. Consecutive differences recover the permutation. Exactly $\lceil\log_2(m!)\rceil$ bits are necessary and sufficient. A permutation rank attains it. Successive choices among unused actors give mixed radices $m,m-1,\ldots,1$. Recording their digits needs an observed actor stream, a working set of unused actors and control of the step. Simple ranking and decoding use $O(m^2)$ label comparisons, $O(m)$ operations on integers of up to $\lceil\log_2(m!)\rceil+1$ bits and linear label storage. Price panel inversion separately. A predeclared single nonconstant question needs just one retained bit if actual visits are observed.

\newpage

## 5. An attained 24-way collision and the general test

Use case 100 in $(24,100,108,120,154,165,179,204,220,244)$. The four charged actors

$$ (64,22,32,134) \qquad\text{give displacements}\qquad (1,2,4,16). $$

The initial word is 9. All 24 paths reach word 30 and the same ordered final chart. Four independent commuting actors are maximal here since an isotropic subspace for nondegenerate alternating $B$ has dimension at most four. Actors 22 and 134 use the charged composite menu. Orders.obl computes all 96 turns and 480 projected bits after those turns.

Every subset question can even be phrased as a common report across all orders. Read coordinates outside that subset at the start and the selected coordinates at the end. The resulting word is $y(J)$ independent of order. Determining whether it occurred still requires knowing if $J$ was a prefix. The archive price concerns a record fixed before the question is chosen. A recorder told the requested report during acquisition could behave differently.

For all reachable words there are 24 classes and the price is five bits. For $L=Y$, the visit sets $\varnothing,\{8\},\{12\},\{8,12\}$ occur respectively 16, 4, 2, 2 times. Two bits suffice and are necessary. For larger abstract banks, $m$ orthogonal copies of the two-port plane with one active actor and one varying comparison per copy give independent displacements. That extension supplies the product installation.

**General test under unobserved reversible motion.** Fix a finite state graph, target set $G$, unrestricted starting vertex and arbitrarily many unobserved edges between read-only contexts. A transcript $(c_i,r_i)$ has a realization missing $G$ throughout exactly when one component of the graph with $G$ deleted meets every answer fibre $c_i^{-1}(r_i)$. Necessity follows by staying in that component. For sufficiency choose witnesses in sequence and concatenate paths inside it. Call boundaries may be separated by zero steps.

For a given stationary target, even adaptive checking fails if one avoiding component can supply its answer to each available context. Follow the stationary branch and answer one context at a time. Conversely, if each component misses a context, asking one such context per component certifies a visit on matching answers. This is a visit certificate complete on the stationary example, with no guarantee of detecting a transient visit. A movement bound, forced transitions or an exposed log change the test.

\newpage

## 6. Even arbitrary off-panel comparisons fail at four

**Theorem.** Fix any $t\in Y$ and a stationary case $x_*$ of that word. Against unobserved motion, the exact simultaneous linear rank needed for a sound certificate of visiting $t$ that accepts this stationary case is five. The observer may choose any binary linear comparisons on the designated slot, even outside the panel. Repetition, adaptivity and arbitrary postprocessing do not help. The counterhistory can avoid $t$ on **all ten slots**.

**Geometry.** Generate the 12,096 charts by closing $S$ under $E$. Their rows are precisely the 135 nonzero points of $Q(x)=q(B^{-1}x)=0$. The polar form of $q$ is $B$ by overlap parity. Each charged turn preserves $q$ by polarization. Thus $Q$ is quadratic. Direct evaluation of the 256 masks gives the following counts for fibres $F_t$ of $\pi$ on those rows.

$$\begin{array}{c|rrrr}
|F_t|&1&2&4&6\\\hline
\text{number of words}&1&5&16&10
\end{array}$$

Every fibre has XOR 144. For $Y$ the sizes in ascending word order are $1,2,2,2,4,2,2$. These small identities are checked directly in verify.py.

**Why four cannot work.** The answers to at most four independent forms cut out an affine flat containing a four-flat through $x_*$. On it $1+Q$ has degree at most two. Its support has even cardinality and zero vector sum. Indeed each coordinate times that indicator has degree at most three, so each monomial sums to zero on four free bits. A nonempty such set has at least four points, since two distinct points cannot sum to zero.

If all its nonzero points had word $t$, there would be at most five points including zero. Exactly four are possible by counting. Four from the same size-four fibre sum to 144. Three plus zero sum to a vector projecting to $t\ne0$, since the zero-word fibre has size one. Both contradict zero sum. Some non-target case therefore gives the identical entire answer. The argument also covers a decision tree within a context by following its stationary branch.

\newpage

## 7. Positive paths, nonlinear cost and the ten exceptions

For each $t\in Y$, start from the root chart listed in the replay certificate. Search on pairs (sorted chart, tracked covector). Use an elementary turn only on a positive hit of the tracked slot and discard a successor if any row would have word $t$. Save a path to each new tracked value. Replay on ordered charts without sorting. Every non-target value is reached. The maximum saved lengths, in the same order of $t$, are $8,10,9,11,8,11,11$. These are upper bounds from the chosen roots. Reversing a path restores the entire ordered chart. At most 22 elementary turns per request, plus observation, suffice for a repeatable simulation from the root. No randomness is needed. The adversary here may react to the requested context before it is bound. For a fixed deterministic stationary transcript all placements can be compiled in advance.

Five simultaneous readings attain the upper bound. More generally, allow one atomic Boolean circuit per context with free affine wiring, $m$ binary products and $r\ge1$ output bits. At the stationary input, success requires some context with $m+r\ge5$. To see this, proceed in topological order. Fix one affine input of each product to its current value. Each restriction costs at most one dimension and makes the product affine on the remaining flat. Finally fix the $r$ affine outputs. If $m+r\le4$, section 6 and the path replay give an alternative answer source for each context. Conversely, group the five literals testing equality to $t$ into $r$ nonempty blocks and report their products. This uses exactly $5-r$ products for $1\le r\le5$. The five inputs must be available within the evaluation. Paying four products on five separately collected bits cannot repair their acquisition.

**Other words.** On the single-slot graph, deleting a target fibre leaves one component, except at 23 where case 9 is isolated additionally. For every size-six fibre, four comparisons suffice for each specified stationary case by the explicit flats in the certificate. Three fail. On a five-flat a nonzero degree-two indicator has weight at least eight by the binary polynomial weight bound. Splitting on one coordinate proves this by induction, doubling a repeated restriction or bounding by the weight of the difference of the restrictions. Six plus zero cannot cover eight points. At 23 adding case 9 still gives nonzero XOR $144+9$ in binary vector addition. For every smaller fibre the four-flat argument applies. This last classification concerns a slot, with no all-chart avoidance claim for the extra words.

\newpage

## 8. Whole columns change the attainable theorem

Now grant each panel column all ten faithful labelled slots at one cut. Suppose there is **at most one** unobserved charged turn between the first and last column. The switch is between whole columns. The earlier block in acquisition order may be any specified subset in panel order.

The column of a grade $a$ is $C(a)=(x\cdot a)_x$. Its overlap parity with $C(b)$ is $B(a,b)$, first by direct computation on $S$, then by transport. For a turn of grade $h$ set $d_i=B(p_i,h)$. Put $u,v$ equal to $d$ restricted to the early and late blocks respectively. The late columns are $C(p_i)+v_i C(h)$. The error in the assembled overlap matrix is

$$\Delta=dv^T+vd^T=uv^T+vu^T.$$

The self term vanishes by alternation. The disjoint supports show that $\Delta$ is nonzero exactly when both restrictions are nonzero. In that event at least one column differs from each endpoint and no valid common chart gives the assembled matrix. Otherwise all answers equal an endpoint. The result certifies a visited table, with no conclusion about actual acquisition placements.

**Sharp native compression.** For masks $i,j$ on the five column positions, XOR columns by each mask, multiply pointwise with change, then use cancel on the ten outputs. Subtract the expected overlap by XOR. The error bit is

$$ (i\cdot u)(j\cdot v)+(j\cdot u)(i\cdot v). $$

The four mask pairs $(30,19),(27,21),(25,22),(28,23)$ have expected parities $(0,0,0,1)$. Their error vector is nonzero on all 90 unordered disjoint nonempty splits. The elementary menu needs only $(31,17),(26,18)$ with expected parities $(0,0)$. Lean checks all pairs of five-bit masks and the interpreter checks all 90 and seven relevant splits respectively.

This costs five whole columns, 50 delivered values, and four or two product columns, respectively 40 or 20 scalar products. Each parity can be reduced with nine binary sums. The four literal mask pairs use 19 ten-bit XORs before the products, the two pairs use eight. Affine routing, table access and the bound on movement require separate provision.

\newpage

## 9. Optimality and exact failure after two turns

For a fixed split with $u$ supported on the first position alone, $v$ can be any nonzero four-bit suffix. The 120 charged actors realize all 32 footprints. Each linear test of the overlap error gives one linear bit of $v$. Fewer than four have a nonzero joint kernel. Even an adaptive parity strategy follows its all-clear branch there. For elementary actors the second position alone on the early side can occur with a nonzero suffix on positions four and five. To justify a two-bit lower bound one must check which suffixes actually occur, rather than assume unrestricted footprints.

**Elementary menu.** The possible footprints in mask order are $5,26,18,5,10,4,1,24$. Early mask 2 admits the three late masks 8, 16 and 24 by actors 16, 4 and 2 respectively. The same kernel proof gives two. These lower bounds concern tests using scalar linear combinations of the overlap error. They do not price an unrestricted predicate on a free raw table.

**General panel.** For $n\ge2$ and unrestricted footprints the parity dimension is exactly $n-1$. Choose $n-1$ binary basis elements of the field with $2^{n-1}$ elements and append their sum to obtain $w_i$. The only nonempty zero-sum subset is the entire set. Evaluate

$$\sum_{i<j} w_i w_j\Delta_{ij}
 =\left(\sum_i u_iw_i\right)\left(\sum_j v_jw_j\right).$$

It is nonzero precisely on a split hit. Expansion in the field basis gives $n-1$ linear parity tests, matching the singleton lower bound. General tests can require many pointwise products. The four explicit decomposable tests in section 8 avoid this overhead at five.

**Two turns defeat the entire table.** Start at $T_8S$, then apply 16 and 8, ending at $T_{16}S$. Here $T$ denotes dual action. The actors commute and the changed coordinate masks 134 and 97 are disjoint. Read the coordinates outside mask 134 initially and those inside it at the end. This gives $S$ in exact slot order, all 80 bits. The three cuts all lack case 24 and all fail the old chart test. One intervening turn cannot do this by section 8 applied to the eight-column panel. The two-turn minimum allows the indicated order of the columns. The earlier whole-row bound of four elementary turns used a different acquisition rule.

\newpage

## 10. How many columns have to agree at once?

Allow any finite amount of hidden elementary movement between contexts, now on ordered charts. The target is a visit to the reference chart as a set. The positive example is stationary $S$.

**Four simultaneous whole columns suffice, even with multiplicities alone.** At probes $4,1,2,32$ count all-zero rows. Five occur in $S$. At most three occur in each rival. The orbit calculation checks all 12,095 alternatives. If even multiplicities are removed, the previous common-chart theorem gives a five-column support certificate.

**Three fail even with persistent slot labels.** For any three linear probes their $B$-orthogonal kernel contains a five-space. Enumerating every five-space once by reduced echelon bases gives 97,155 possibilities. Each contains at least three of the 100 actors of weight six on $S$. Any such actor $a$ sends $S$ to a different chart while keeping all three columns fixed pointwise. Distinct actors in this list give distinct charts. This is a finite calculation with no sampled subspaces.

To combine these individual witnesses we need paths avoiding $S$ in the **ordered** orbit. The eight elementary generators reach every charged actor from 8 by conjugation, as checked by closure on 120 masks. Thus $T_a$ is a word of elementary turns. Between any two witnesses begin with any word path. Remove each excursion through the set of orderings of $S$ as follows.

The four outward labels are $8,16,64,128$. At a given ordering, outward neighbors are linked avoiding $S$ by the commuting chain $64,8,16,128$. For each adjacent pair $i,j$ pass through $T_iT_jS$, a rival since the single-turn charts differ. An edge inside the orderings uses one of $1,2,4,32$. Each has a commuting outward label, respectively $8,16,16,8$. Shift the inside edge through that label. Its endpoints are outward neighbors. Joining these detours replaces the entire excursion without changing its ordered endpoints. This proves connectivity where needed. Section 5 now defeats even adaptive repetition.

With support only, each unsuccessful lower-rank panel in the parent theorem has a matching rival. The same detour connects ordered representatives of all rivals. Thus the support threshold stays five in this moving model. All thresholds concern certificates accepting a stationary positive example. None supplies joint occurrence.


\newpage

## 11. Exactly when can a trace force one encounter?

**Positive test with a supplied path.** Suppose the actual ordered sequence of slot states $x_0,\ldots,x_n$ is known, possibly up to a symmetry preserving all comparisons. Let $k\ge2$ replies occur in a specified order. Let $L_i$ be the set of cuts allowed for reply $i$ by the external evidence and by its value. Suppose the only remaining constraint is nondecreasing placement. For the basic question each set includes exactly the cuts matching its own comparison. An encounter here means one shared cut. Two physical event tokens at an unchanged state require separate evidence even to count.

Check feasibility greedily. Place each reply at its first allowed index weakly after its predecessor. This succeeds exactly when a placement exists, since every greedy index is at most the corresponding index of any possible placement, by induction. Failure is infeasibility. Given success, the complete test is

$$\begin{aligned}
\text{common placement possible} &\iff \bigcap_i L_i\ne\varnothing,\\
\text{common placement forced} &\iff \min L_1=\max L_k.
\end{aligned}$$

The first equivalence follows by assigning a common index. To prove the second, take any feasible sequence. Its first index can be lowered to the first allowed cut and its last raised to the last allowed cut simultaneously, preserving order. A strict gap witnesses a split. Equality pins all indices. With a known finite family of paths, discard the infeasible ones and require the second equality on every survivor, with at least one survivor. Without a path or certified restrictions this criterion cannot manufacture its own inputs.

Checking one explicit table costs $O(k(n+1))$ membership tests. Scanning in cut order suffices with the greedy progress counter, the two extrema, and flags for feasibility and intersection. Working indices take $O(\log(k+1)+\log(n+2))$ bits beyond inputs. The replay compares the criterion with all placements for 2,048 choices of path and per-reply windows.

**Consequence.** Thus a known history can sometimes certify its own placement through the variation of the answers. On the upper diamond the word 12 is possible at the middle cut, yet the extreme cuts still fit a split. Even that full history leaves joint delivery undetermined. No regularity of a clock, memory field or automatically granted action is needed anywhere in the obstruction.
