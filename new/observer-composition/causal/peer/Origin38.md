# 38 · Can persistent otherness force the return?

[Where 35–37 stopped](ENACTMENT.md) · [General Lean proof](causal/Tree.lean) · [Turn proof](causal/Live.lean) · [Ordered productions](causal/Panel.lean) · [Exact checks](evidence/causal-check.txt) · [Survey](heads-44.tsv)

**On a finite tree of reversible moves there is a strictly local test for compulsory recurrence.** At every vertex look at the permitted exits from each incoming arm. They must form one cycle through all the arms. This criterion follows from the demand on all walks. It does not assume the demand. Even if nondeterministic exits are allowed initially, the criterion forces uniqueness. On two live F18 contacts the test reduces to a binary choice at the middle. Reversibility, anonymity and just **one actual passage** can settle that choice everywhere.

Persistence by itself fails. Also the recurrence established here can be perfectly regular on the wrong operands. Section 5 gives two such runs with identical local evidence forever.

## 1 · What is being assumed?

In [35](REPORT-35.md) the conclusion concerns every positive ordered pair of retained items. For one positive triangle with stable profile identities these are six demands. For free growing term identities the six demands are only a projection. Throughout this report a physical encounter means a specified directed interaction with particular operands. A Boolean computed from possible moves does not discharge it.

Work conditionally on **continuing activity** in the network under study. A move traverses one allowed edge. Equivalently one can quantify over maximal walks of a serial relation, with no separate idle move. There is no time unit, probability, bound on delays or assumption that any individual link will be visited. This condition is substantive. If the actual world may refuse every move, the empty execution satisfies all the persistence and safety tests below. If the network is one of two independent components, endless activity of their union can leave the first untouched.

Two persistent other items suffice for independence under repeated production. Keep $1,2$ and issue just $1\to 2$ forever. The product is always 3. Every enabled comparison remains fixed, all issued calls hit, and $2\to 1$ never happens. If repeated calls are disallowed, [37](REPORT-37.md) gives the two nonrepeating infinite histories. For destructive turns a fixed 1 on a recipient alternating between 2 and 3 keeps the very same link positive forever. Neither return order acts. One item cannot furnish a hit. The stronger example below even keeps **two** incident links active and permits passages to the other link.

## 2 · The local theorem

Let $G$ be the connected simple undirected graph of viable configurations and individual reversible moves. This graph need not be the graph of comparison values. Each edge can be followed in either direction before imposing the reuse rule. A live incidence $(a,v)$ records which neighboring configuration the incoming move came from. The rule at $v$ is a stationary nonempty set of allowed exits $R_v(a)\subseteq N(v)$. No other controller state or future promise filters the walks. Every incoming incidence may be a starting condition. Charge the incidence if the present configuration fails to determine it. Consider a nontrivial **finite tree**.

**Theorem.** The following are equivalent.

1. Every continuing walk takes every directed edge, at least once after its initial incidence.
2. Every such walk takes every directed edge infinitely often.
3. At no vertex is there a nonempty proper set $S$ of arms for which **each** $a\in S$ has **some** permitted exit in $S$.
4. Each $R_v$ is exactly a single cyclic permutation of $N(v)$.

When these hold the update on incoming incidences is bijective and forms one orbit of length $2|E|$. The worst wait to see a particular directed move is exactly $2|E|$ further moves when starting just after it. A leaf reflects. At degree two the only solution is through passage. At degree $d$ there are $(d-1)!$ possible local cycles. Beginning with degree three there is no permutation of that kind invariant under all neighbor exchanges, since the center of the symmetric group is trivial. Requiring a cycle supplies local routing information in that case.

**Proof.** An infinite tail is another allowed walk, giving 1 ⇒ 2. If a forbidden $S$ exists, start at $v$ by departing along an arm in $S$. Whenever at $v$ again, choose a permitted exit within $S$. The tree cut at that arm ensures that any return comes through it. No point on the other sides of $v$ can be visited. An excursion that never returns already witnesses failure. These choices construct a counterexample among the allowed walks, without installing a selector. This proves necessity even on infinite trees.

For sufficiency at least one oriented edge recurs by finiteness. Removing its underlying edge gives a cut, so the reverse recurs too. At any visited vertex take the nonempty set of recurrent incoming arms. For each, some permitted exit is taken infinitely often and by the cut argument its reverse recurs. Condition 3 forces every arm there to recur. Propagation along the connected tree proves 2.

Finally a finite total relation contains a directed simple cycle. Its arms meet the internal-exit test. Thus the cycle must span. Any additional arrow closes a strictly shorter cycle with part of the spanning cycle. Conversely a single cycle has no proper set of this kind. This proves 3 ⇔ 4. The induced map $(a,v)\mapsto(v,R_v(a))$ now has a unique predecessor and visits every incidence. This proves the period and deadline.

[Tree.lean](causal/Tree.lean) proves necessity and sufficiency of 3 for 2, with a single-edge cut hypothesis and a finite edge list for sufficiency. Choice in the proof constructs mathematical witnesses. There is no choice oracle in the mechanism. The test only inspects the available ports of one junction. It never tests a global future or assigns a next move from a list of outstanding obligations.

**Limits.** A triangle with through passage has two circulating orientations and misses the reverse. This is the smallest simple cycle. An infinite ray with through passage escapes at infinity. Even a finite tree fails if the local relation offers an extra reversal. A three-vertex path with both choices at the center permits every desired finite passage and also endless bouncing on one edge. Existence of a covering walk establishes less than 1. If the observable obligation is coarser than the directed moves, conditions 3–4 suffice for every label attained on some move. Necessity need not survive a many-to-one labelling. On any finite graph the exact coarser test deletes all transitions paying the specified label and looks for an avoiding cycle, with unpaid terminals treated separately as in [36](REPORT-36.md).

## 3 · The smallest live chain

Install slots $(x,y,p)$ with $B(x,y)=B(y,p)=1$. Allow only one of the **two** directed contacts in a move. Both links must stay positive.

* $A$ acts by $x$ on $y$ and replaces $y$ by $z=x+y$. It is viable exactly when $B(x,p)=0$.
* $C$ acts by $y$ on $p$ and replaces $p$ by $p+y$. It is always viable and flips $B(x,p)$.

These facts follow by additivity. Both individual moves are their own inverses. From any inner state $(x,y,p)$ with $B(x,p)=0$ the entire viable component is

$$
 (x,z,p+z)\ \xleftrightarrow{C}\ (x,z,p)\
 \xleftrightarrow{A}\ (x,y,p)\ \xleftrightarrow{C}\ (x,y,p+y).
$$

All four states differ. Every outer state has exactly one inner neighbor. Thus the graph is a path on four vertices, at every rank. The three undirected moves and their reversals carry six different ordered payments. At $p=x$ they are exactly all six encounters on the positive triangle. With $x=1,y=2,p=1$ the walk from the inner state after an incoming $C$ pays

$$
 (1,2),\ (3,1),\ (3,2),\ (1,3),\ (2,1),\ (2,3).
$$

The theorem gives the **unique** universally serving table among the $3^4=81$ nonempty stationary tables on incoming incidences. Equivalently, an exact undo is allowed only where no alternative keeps both contacts positive. This is a safety restriction on two neighboring moves. A particular link is never commanded to fire eventually. Requiring persistent otherness alone admits all 81 tables including a run repeating $A$ forever.

**A smaller empirical premise.** Suppose the update is deterministic and bijective on the six incoming incidences, with no other state. Its action at each inner vertex is either reflection of both arms or exchange of both. Suppose also that it commutes with the simultaneous turn $T_x$. That turn fixes $x,p$ at the inner vertices and exchanges $y,z$, interchanging the two vertices with their arms. A single observed or legally possible switch from one contact to the other therefore forces both exchanges, hence the whole tour. Conversely the tour gives such a switch. Without bijectivity both arrivals can be sent to the same arm. Without symmetry one inner vertex can reflect. Without the switch, reflection at both is reversible and equivariant. These controls isolate the assumptions behind the reduction from one finite passage to a statement about every future.

**Sharp length.** One live link only alternates its two effective turns with a fixed actor. For three links the four viable states
$1212\to1312\to1313\to1213\to1212$
give a cycle using only actor 1, never immediately reversing. Digits denote successive slots. Additional alternating slots can be prefixed, with the neighbor of the first 1 equal to 2. The same activity remains possible. In particular preserving every active link plus the same restriction on undo ceases to suffice at exactly three links. Another view is to orient the three meanings around a triangle. Each adjacent difference is a sign. An internal viable turn exchanges adjacent opposite signs and the final turn flips the last sign. With $n$ links and fixed first meaning there are $2^n$ configurations and $(n+1)2^{n-2}$ undirected edges. These counts explain the first cycle at three links.

## 4 · An actual result can carry the incidence

Let $q$ be a live copy of the most recent output value. At an inner vertex it equals $p$ after $C$, or $y$ after $A$. At an outer vertex it equals the current third value. The exit is $A$ if $B(x,q)=0$, otherwise $C$. The bit is obtained by a comparison on a real value. At either inner vertex two possible pasts have identical current triple and require opposite exits. Hence one further distinction is necessary there. A six-state realization is minimal over the four specified configurations, with two states over each inner vertex and one over each outer vertex. The actual output suffices. Six also attains the global bound for one ordered payment per step and six distinct payments per period.

Here is a fixed local expression using zero as an inactive **profile**. Put

$$
 d=q+T_xq,\quad a=x+d,\quad c=d+T_y d,\qquad
 Y=T_a y,\quad P=T_c p,\quad R=\mathrm{produce}(a,y)+\mathrm{produce}(c,p).
$$

Exactly one of $(a,c)=(x,0),(0,y)$ holds. Its live payment is effective. The next configuration is $(x,Y,P,R)$. The two `produce` evaluations read out the result of the gated operations in this value calculation. There is no imported index, counter, phase table or endpoint search. The internal masking turns, blank domains, access to the operands and simultaneous retention of the output are real costs. If *all* internal calls are counted as encounters the payment interface changes. The theorem counts the effective payload contact at the two designated links. The unrolled [native](causal/Chain4.obl) controls test the expression on issued inputs. Native evaluation itself supplies no autonomous stepping law.

For the inverse, at a returned boundary $q=y$ iff the last contact was $A$, equivalently $B(y,q)=0$. Then the old triple is $(x,x+y,p)$ and the old copy is $p$. Otherwise the last contact was $C$. Restore $p_0=p+y$. The old copy is $p_0$ if $B(x,p_0)=1$ and $y$ otherwise. This proves exact reuse on the six states. [Live.lean](causal/Live.lean) checks the unshifted orbit, left inverse and opposite required exits on the original frame. The shifted calculations are checked independently [here](causal/check.py).

**Initialization is separate.** At an outer configuration the only incidence is forced and the available third value supplies the copy. At an inner configuration both presentations are allowed. Neither a prepared initial copy nor the inverse of a transition proves an act already happened. If inverse moves of the entire six-state device may be freely interspersed as forward choices, going out and back forever is allowed again. Both directions are mathematically available. A single consistent update law is needed.

**Ordered products are a different experiment.** [Panel.lean](causal/Panel.lean) checks a second minimal guard. Pay an ordered `produce` at two fixed input positions, replace either position by the result, and retain which position received the previous result. The output at the next encounter equals the dropped input. Two adjacent lines of successive outputs compose precisely when that dropped input differs from the previous result. This forces alternating replacement, visits all six ordered input pairs, and has an inverse. A name-independent stationary guard permitting replacement of the same position again permits a two-cycle. A generated value still needs an installed name for literal `line`. Moreover implementing the overwrite by having the *surviving* slot act on the other visits only three directed actor orders. The live-chain result above resolves this difference on the specified two-link interface.

## 5 · The hidden shift

Write $H=\langle x,y\rangle$ and $p=x+h$ at an inner state. Then $h\in H^\perp$, and conversely every such $h$ works. The six payments, in order from the same incoming incidence, are

$$
 (x,y),\ (z,x+h),\ (z,y+h),\ (x,z),\ (y,x+h),\ (y,z+h).
$$

They give the original six exactly when $h=0$. In particular the required reverse $y\to x$ never occurs for any nonzero shift. All internal comparisons, including comparisons with the retained result, agree for the entire trajectory since every corresponding value differs by zero or $h$, orthogonal to all present values. With a quadratic reader the same holds iff $Q(h)=0$. All input Gram matrices then agree even with that reader in the lifted presentation. Additive expressions, turns, productions and shared transports preserve agreement by induction. Disclosing literal identity, arbitrary coordinate equality, or a probe outside the local span changes the interface. In separated rank two the complement vanishes. In rank four $x=1,y=2,h=4$ is the smallest separated example, preserving even the standard charge readings.

**Consequence for 35.** From an authenticated diagonal preparation $p=x$, activity plus one junction test can compel actual reciprocal participation on a closed profile triangle. A loop of apparent complementary responses alone cannot authenticate the preparation. Nor does this certify service of new expression identities. For instance after producing $[x,y]$ the following production has a new compound identity even if its profile equals the dropped $y$. Under free identities every repeated six-profile loop can grow new terms, and the reverse between the original two may disappear. Permanently retaining all old terms elsewhere does not compel selecting them. This is a counterexample to any extension of the six-payment conclusion to all enabled identity pairs without a binding assumption.

[39](REPORT-39.md) gives the cost of authenticating the boundary and preserving a completed result.
