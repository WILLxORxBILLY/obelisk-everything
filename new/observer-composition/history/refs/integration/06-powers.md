# 06 · Every rational power on finite partial control graphs

## Theorem 6

For **every rational** $0<a<1$ there is a fixed finite deterministic partial graph with two fixed distinct terminal states $A,B$, one request name, independent letters and a single root, with
$$
 \log_2 D_Q(T,e),\quad\log_2 D_C(T,e)=\Theta_{a,e,A,B}(T^a)
 \qquad (0<e<D_{\rm tr}(A,B)/2).
$$
Here the statement applies to each logarithm separately. The classical upper bound permits a mixed initial point and a terminal channel preparing the required state. One initial preparation, all coordinates charged, fixed unitary or permutation per letter, no intermediate answer, and worst trace error of the actual state at every required stop. Absent letters and requests are promises. A definite classical start still costs linear bits, as does zero error in either model for the original two pure rays. At the midpoint one point suffices.

The graphs below use no calendar promise. In particular the powers $1/3,2/5,3/5$ already escape the depth list in [07 §04](../report-07/04-geometry.md). This is an existence theorem. It does not classify an arbitrary input graph or decide the possibility of irrational powers.

### Two operations on a child graph

Use a base with two states and two unconditional overwrites labelled 0 and 1, root zero. Only immediately after an overwrite is its answer needed (a separate untested root works too). Both answers remain reachable by a word from the root. This has exponent 1 by binary Pinsker and a word log.

Both operations first have two upper vertices, two unconditional setters, and exit to a permanent side $s=0,1$ determined by the last upper bit, with position initially zero. Upper starts at zero. A running reset $c_i$ sets position $i$ unconditionally, preserving side. Call a command guarded when it requires position $s$. Every level uses fresh names, independent of side. Only child demands for $A$ on side zero and $B$ on side one are retained. The child has identical control language on both sides.

* **Filter each step**, denoted $F$. At exit begin at the child root. Resets leave the child unchanged. For every child letter use a guarded copy, also requiring child legality. It performs that one child step and sets position zero. Keep the filtered demands at the child state even after resets. This is a product of two sides, two positions and the child with the two upper vertices.
* **Restart at each launch**, denoted $J$. From a running position a guarded launch enters the child root. Inside the child run its own full control, with no extra guards. One extra return from any child state goes back to running position zero. No parent-only state has a demand. The child starts anew at the next launch. This is [06 §04](../report-06/04-nesting.md) with just one return.

The transfer laws are
$$
 F(a)=\frac{a}{1+a},\qquad J(a)=\frac1{2-a}.
$$
Write $a=u/(u+v)$ with coprime $u,v$. The two maps take $(u,v)$ to $(u,u+v)$ and $(u+v,v)$, respectively. Start at $(1,0)$ and apply $F$ to reach $(1,1)$. Subtracting the smaller positive coordinate from the larger recovers a unique path to $(1,1)$ for every interior rational. In particular $FJF$ in construction order gives $2/5$. The graphs do not grow with $T$.

## Entropy induction, including hidden delays

Strengthen the lower assertion. Permit a fixed random-unitary channel per input letter, with the same channel at every occurrence, allowing countable mixtures. This is a **converse relaxation**. For every fixed $B_*>0$ assume $\log_2 D\le T^{B_*}$. For any serving preparation $\rho$ the supremum $d$ of entropy gains over mixtures of legal word images of length at most $T$ is at least $cT^a$. Always $d\le\log_2 D-S(\rho)$. Entropies are in bits. A tree averaging such words has expected conditional entropy gain at most $d$ by concavity, even when different nodes choose different legal mixtures. The base follows by fair independent overwrites, since the two possible images at each step have trace distance at least $\gamma-2e$, with $\gamma=D_{\rm tr}(A,B)$.

We recall the needed estimates to make clear what survives the relaxation. Write $h(X,Y)=\|\sqrt X-\sqrt Y\|_2^2$. It is jointly convex, nonincreasing under common random-unitary channels, and $D_{\rm tr}^2\le h$. The squared distance of two states is at most $4\ln2$ times the entropy gain of mixing them fairly over their **mean entropy** by [05 §07](../report-05/07-stretched.md). Individual random-unitary images cannot decrease entropy. In $n$ fair upper setters choose one step of gain at most $d/n$. Following its two conditional images by exit gives two states with entropy at least $S(\rho)$ and $h_0\le 4\ln2\,d/n$.

Take a trial at a pair of opposite side states. With probability $p\le1/4$ use $c_0,c_1$ respectively, then the guarded step or launch. Otherwise on the two sides use the opposite pair with weight $p/(1-p)$ and a common fair reset with the remaining weight, mixing **within** each state. Let $G$ be the average over sides of the entropy increase under a fair reset mixture. With $h_f,h_o$ denoting distances just after the forced and opposite resets, the crossed square expansion for the four square roots gives
$$
 h_f+h_o\le2h+8\ln2\,G,\qquad
 E[h_{\rm next}\mid{\rm node}]\le h+8p\ln2\,G .
$$
Indeed the same-letter terms are at most $h$ each, and the cross term is at most the sum of the same-side squared distances. Any common continuation on the forced branch contracts $h_f$. The expected conditional entropy gain averaged over sides is at least $(1-2p)G$. Hence up to any bounded stopping rule within budget, $\sum E G\le 2d$ and the expected final squared distance is at most $(4/n+16p)\ln2\,d$. Stopped branches are held fixed in the proof, with no physical idle requirement.

### F. A geometric waiting experiment as a single effective child channel

Let $\beta=a/(1+a)$, $n=\lfloor(T-1)/4\rfloor$, $p=n^{-\beta}$, $m=\lfloor np/2\rfloor$. Fix **any** legal child word of length $j\le m$. On each forced trial advance one letter of this word. Stop on the $j$th success or after $n$ trials. Length is at most $n+1+2n$. Equivalently one can run without truncation, with independent geometric waits up to each next success. On a given side the untruncated update for each child letter is a fixed mixture of compositions of random-unitary channels. It is the same channel at every call. The resets in the wait affect no child state.

For $j>0$ the chance of truncation is $\tau\le e^{-np/8}$ by the binomial tail. The two untruncated output mixtures for the word have trace distance at most
$$
 \sqrt{(4/n+16p)\ln2\,d}+2\tau
$$
by coupling to the stopped proof. For $j=0$ use the initial bound. The untruncated side with the appropriate demand is accurate within $e+\tau$, by split into successful and long words. The long words need no correctness assumption. If $d<c_0/p$ for a sufficiently small constant, the left preparation and its **one fixed family** of effective channels serve the entire child through $m$ at a fixed $e'<\gamma/2$. In particular it also serves right-only demands, by this estimate for each tested word. Longer trials and the stopping coin are proof devices. They are never supplied to the actual decoder.

The child lower induction gives a mixture gaining at least $c m^a$. Its extension by the upper prefix on the left is a mixture of original words, with some too long. Here the polynomial bound on log dimension controls even the long words.

Write $B_*$ for the exterior exponent. For the original dimension conclusion it suffices to take $B_*=2$, since above that the desired lower bound is automatic. This proof uses the dimension parameter throughout, with **no auxiliary counter**. At the child $m\asymp n^{1-\beta}$, choose any fixed $B'>(B_*+1)/(1-\beta)$. This is a valid induction on graph construction, simultaneously for every fixed $B_*$. The entropy of the untruncated mixture on the left is at most
$$
 S(\rho)+d+h_2(\tau')+\tau'\log_2 D ,
$$
where $\tau'\le\tau$ is its actual total failure probability. This follows by the entropy of a binary mixture and the legality of all successful prefixes. The last two terms are $o(1)$, even through any fixed finite nesting. Since $m^a\asymp n^\beta$, this and the alternative $d\ge c_0/p$ prove the transfer.

### J. Repeated child episodes

Put $\beta=1/(2-a)$, $n=\lfloor(T-1)/16\rfloor$, $p=n^{-\beta}$, $m=\lfloor1/p\rfloor$. Perform $n$ trials stopped after $\lceil4np\rceil$ launches. Each launch gets a common mixture of at most $m$ child letters on the two sides, followed by return. Total length fits as in [06 §04](../report-06/04-nesting.md). Only apply $J$ to $a<1$. The chance a trial is still active is at least $3/4$. The active $h_f$ averaged over trial dates with inactive terms zero is at most $(24/n+32p)\ln2\,d$ by the two estimates. Either $d\ge c_0/p$ or on at least half the trials in expectation an active forced reset would give two states within $(\gamma/2-e)/2$ in trace distance. At each such node, after launch the left state serves the full child menu with this much slack added to $e$. Apply the inductive mixture on both sides. One can take any fixed $B'>(B_*+1)/\beta$. Expected gain is at least $c np m^a/4$ by conditioning on the trial coin and averaging over sides. This is of order $n^\beta$. Choices at earlier nodes never require the child state to be revealed.

## Upper induction on total available calls

For at most $M$ episodes with total length at most $N$ use a single persistent machine with explicit delimiters, episode roots supplied by its own initialization at each start. These delimiters stand for the parent's actual launch and return, or for initializing and ending its filtered child locally. Charge all working registers including frozen ones. The budget for a fixed construction is
$$
 O\big(M(N/M)^a\big)
$$
when $N/M$ grows at least as a positive power of the original horizon. Constants can depend on that power and the accuracy slack. Only finitely many such applications will occur. The base logs all bank bits with the current episode's start and count, for $O(N+M\log(T+2))$ bits.

Write $H=N/M$. For $F$ set $K=\lceil H^{1/(1+a)}\rceil$ and for $J$ set $K=\lceil H^{(1-a)/(2-a)}\rceil$. At the present level sample a uniform subset of $O_e(N/K)$ dates of its **local input clock** (cap at $N$). Record the position written on each of them in a blank bit. Exit, resets, returns and guarded child steps as applicable all write a position. A hit on the preceding date of a guarded call reveals the permanent side. Freeze this episode with that side, giving the correct answer for every later demand. Otherwise run at most $K$ guarded calls before freezing in failure. The failure marker can be set on the $K$th miss, with the answer then arbitrary. Ignore remaining inner work in frozen episodes. An unfinished nested call may be left inert with its entry recorded if the fallback occurs. In $J$ a processed launch through its return can instead be completed before freezing, using the current count.

Before truncation, on any fixed word with $K$ such calls in an episode, their preceding dates are distinct. Failure probability is at most $\exp(-qK/N)$ for $q$ sampled dates. With separate independent schedules by level, condition on all ancestor plans. They determine the filtered input word and the episode of the present level for the fixed stop. Earlier sibling failures at the same level do not change this level's input clock, which includes ignored letters. Only the one ancestry of the terminal request matters. A union bound over the fixed depth and a fixed positive slack suffice. A uniform list of $O(T+1)$ joint plans works for every word by Hoeffding and a union bound over all stop words. This list is compiled into the update maps. Only its index is stored, with logarithmic seed entropy or a coherent pure start.

Here are details of reversibility. Each level retains its input count, sample bits, and an append-only episode table with start, exit, freeze and final dates and flags, plus count of processed guarded calls and a saved side on success. Use local timestamps for updates that mark events. Nested letters and returns have their own disjoint names. At $F$ the child clock advances only on forwarded child letters. At $J$ it covers the actual letters inside forwarded episodes, with launch and return recorded as episode delimiters. If a parent ends an episode early it can mark the end of every still active descendant, a bounded number. The information whether this happened is recorded in the same episode tables. A guarded input with no new freeze is either ignored by a previously frozen episode or forwarded. In the latter case decrement the count and invert the corresponding child input recursively. A new freeze is distinguished by its date and flag. A return or launch opening or closing a table entry can be reversed by its letter and recorded dates. A sampled write is undone at its known index. The base undoes an append by the supplied letter. Thus a prior record is uniquely recovered on each fixed input, giving permutation completion on clock layers. No duration is recorded per ordinary child step.

In $F$ at most $M$ child episodes consume at most $MK$ letters. In $J$ at most $MK$ child episodes consume at most $N$ letters. Empty episodes cost their delimiters only. Their table charges are included, and the ratios $K$ or $H/K$ remain positive powers. Substitution gives respectively
$$
 O(N/K+M K^a+M\log(T+2)),\qquad
 O(N/K+MK(H/K)^a+M\log(T+2)).
$$
These are the asserted powers. At the top take $M=1,N=T$.

## Zero tolerance and point implementations

Use just monotonicity and supermodularity on intersecting sets, immediate conflicts and rule 3 of the [discounted rank test](../report-05/06-rank.md). Denote its variables by $y_S$ and multiplier by $\lambda$. The variables measure simultaneous obligations on the intersection of reached spans. At any fixed $1<\lambda<2$ infeasibility implies exponential dimension by the discounted sum and finite linear separation proof there. The immediate conflict rule holds for zero-error outputs with trivial intersection of supports. It also holds for definite classical registers at any error below the midpoint, by disjointness of the answer balls.

For clarity the only transport inequality used below is
$$
 \lambda y_U\ge y_S+y_T-y_{S\cup T}
 \quad(\varnothing\ne U\subseteq f(S)\cap f(T))
$$
and the one-source version. Images omit illegal members. It holds by applying one isometry to a sum of intersections. For two profiles sharing resets to each of them, write $d$ for the smaller rank and $w$ for the union rank. Thus $w\ge(2-\lambda)d$. Applied to the upper pair this gives a strictly positive union, and exit followed by a reset gives strictly positive ranks for both sides simultaneously at either position.

For $F$ let $S_i$ stand for child subset $S$ on both sides at position $i$, and set $z_S=y_{S_0\cup S_1}$. Then
$$
 z_S\ge(2-\lambda)\min_i y_{S_i}\ge(2-\lambda)y_{S_0}/\lambda
$$
by the two resets. A guarded child action on the enlarged profile includes both sides of every resulting child obligation at position zero. Therefore the $z$ variables satisfy the child's transport inequalities with multiplier $\lambda^2/(2-\lambda)$. They inherit set inequalities and immediate conflicts. The root has positive rank, so after propagation to every reachable singleton and rescaling they satisfy all the reduced child tests. For the base, the two incompatible states share a reset and require multiplier at least 2. Inductively the child fails its test on an open neighborhood of 1 from above. Hence so does $F$.

For $J$ let $d,w$ apply to the two running profiles with both sides. The union launches to both sides of the child. Two fixed child words of length at most $l$ reach opposite answers, giving two profiles each of rank at least $w/\lambda^{1+l}$, with union rank zero. The same return maps both to running position zero. A reset can take that to either position. Consequently $\lambda^{3+l}d\ge 2w\ge 2(2-\lambda)d$, impossible close to 1. This completes both inductions. A counted word log supplies the matching linear-bit upper bound.
