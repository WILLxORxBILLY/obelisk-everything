# How many exchanges does one actual trajectory need?

An unknown four-bit state can be identified from answers to a single question after alternative exchanges of depth at most two. If only one copy is available and every exchange changes it, the exact cost rises to **five exchanges**. The difference is calculable from the growth of the space of questions. This is a derivation for the present pass, motivated by [01a26d65 L587, L1129](codex://threads/01a26d65-8136-7410-ad7c-189ec6e04926), [01a26759 L7799](codex://threads/01a26759-4efe-76b1-b0b8-2292d8568d7c) and [01a26d94 L877](codex://threads/01a26d94-688b-7700-8e5d-44e09b985e2b).

## The experiment

Let V be a finite binary vector space of dimension d with a nondegenerate alternating pairing B. Fix a nonzero probe p. Read B(p,x) without altering the state, initially and after each exchange. At each step choose one label a from a fixed menu A of nonzero vectors, with repetitions permitted. Its unit-cost action is

$$S_a x=x+B(a,x)a.$$

An exchange preserves B and is its own inverse. Both statements follow by expansion using B(a,a)=0 and symmetry in characteristic two. The controller knows all the labels, can remember all answers and has access only to those actions. All initial states are possible. No restart or copy is available along one trajectory.

Join two labels in A ∪ {p} when B evaluates to one. Measure graph distance from p, with infinite distance for a disconnected label. Write

$$L_h=\operatorname{span}\left(\{p\}\cup\{a\in A:\operatorname{dist}(p,a)\le h\}\right),\quad r_h=\dim L_h,\quad r=\lim_h r_h.$$

## The alternative futures

The pullbacks of the probe through all words of length at most h span exactly $L_h$. Indeed, if the previous span is U, the next span is U plus every a with $B(a,U)\ne0$. Prepending an exchange to a word acts by $S_a$ on its probe label. Taking the difference adds a precisely when it pairs with an existing label. This is the graph expansion by one edge.

Two inputs agree on every such query exactly when their difference lies in $L_h^\perp$. Thus the smallest alphabet supporting every later query through depth h has $2^{r_h}$ labels. Each quotient class needs a different symbol and the class itself suffices. Full recovery eventually requires r=d. A depth-h promise allows the future choice of any word of that length or shorter.

## The exact cost for one trajectory

For $1\le s\le r$, let $C_s$ be the minimum worst-case number of exchanges required to distinguish at least $2^s$ possible traces. Strategies can depend on earlier answers. There is an optimum fixed in advance.

$$\boxed{C_s=\sum_{h\ge0}(s-r_h)_+}$$

In particular, recording enough to answer **every** future query costs

$$\boxed{C_r=\sum_{h\ge1} h(r_h-r_{h-1}).}$$

The second equality counts each additional independent label once for every shallower level. When r=d the same cost identifies the initial state. For r<d no strategy can identify it in general.

**Lower bound.** On any particular branch let $P_t=S_{a_t}\cdots S_{a_1}$ with $P_0=I$. The answer at t is the initial state paired with $P_t^{-1}p$. For a fixed $h\ge1$ every such label at t lies in the transported space $P_t^{-1}L_{h-1}$. This space starts with dimension $r_{h-1}$. At each step, the space being transported is first acted on by $S_{a_t}$, then by $P_{t-1}^{-1}$.

- A label nearer than h belongs to $L_{h-1}$, so the space is unchanged.
- A label farther than h is orthogonal to $L_{h-1}$, so it acts trivially on that space.
- A label exactly h away can add at most one dimension to the span of all spaces visited so far, since $S_a-I$ has rank one.

A branch whose observed linear labels span s dimensions must therefore use at least $(s-r_{h-1})_+$ controls at distance h. Each step belongs to at most one such layer. Summing proves the lower bound along that branch.

For adaptive decisions each realizable terminal trace has a fibre of size $2^{d-k}$, where k is its own branch rank. Every initial state satisfying its linear answers follows those same decisions by induction. If all ranks were less than s, the disjoint fibres could yield at most $2^{s-1}$ traces. Thus some branch pays the bound. For complete recovery of the future profile every branch must have rank r.

**Attainment.** Start with p and extend a basis in order of increasing distance. To acquire a new basis label a at distance h, take a shortest path $p,a_1,\ldots,a_h=a$. Execute $a_h,a_{h-1},\ldots,a_1$ in that order. The block's final probe, pulled back to its start, is

$$S_{a_h}\cdots S_{a_1}p=p+a_1+\cdots+a_h.$$

Each new path vertex pairs with the immediately preceding vertex and none earlier, since a chord would shorten the path. Every earlier path vertex is already spanned by the previous basis labels. Every control in all previous blocks also belongs to that span W. Their product and its inverse preserve W and act as the identity on V/W. The newly observed label at the original start is therefore a modulo W. It raises the rank. Stopping after the first s basis labels costs the sum of their distances, exactly $C_s$. This realizes s independent linear bits even without adapting to any answer.

## Three tests

**Four names.** Take A,B,C,D as basis, with distinct names pairing to one. Set p=A+B+C and let the initial coordinates be a,b,c,d. With only A,B,C as controllers the sole bit is d forever. Adding D gives $r_0,r_1,r_2=1,2,4$, so the counterfactual alphabet grows from 2 to 4 to 16. A single trajectory needs $(4-1)+(4-2)=5$ exchanges. Write $s=a\oplus b\oplus c\oplus d$.

| Step | 0 | 1 | 2 | 3 | 4 | 5 |
|---|---|---|---|---|---|---|
| Exchange | initial | D | A | D | B | D |
| Answer | d | s | s | a | a | b |

The missing c is $s\oplus a\oplus b\oplus d$. Two repeated answers are unavoidable at this optimum, although their placement can vary.

**Path.** Use an even number d of basis labels and pair only neighbors on a path. Its adjacency matrix is nonsingular by the determinant recursion $D_d=D_{d-2}$ over the binary field with $D_0=1$. For the endpoint probe, $r_h=\min(h+1,d)$. The depth to full alternative coverage is d−1, while the cost of a single trajectory is $d(d-1)/2$. These exchanges cost 1, 6, 15 and 28 steps at 2, 4, 6 and 8 bits.

**All labels.** Every nonzero p sees the affine hyperplane $B(p,a)=1$ at the first step. Its differences span the kernel of that functional and one point completes a basis. Thus $r_1=d$ and $C_d=d-1$. Including the initial answer there are exactly d readings. Each individual exchange is still an involution. Access to selectable controls provides no requirement that one autonomous update be irreducible.

## Finite check

[reach.py](reach.py) checks its formula against a shortest-path search on **actual sets of state differences**. Initialize $K=p^\perp$. For a control a the successor is $S_a K\cap p^\perp$ in the current state coordinates. This search uses neither the graph ranks nor the claimed lower bound. A second search expands the probe orbit directly. The script compares both with the graph construction and replays the selected controls. Run `python3 -B reach.py` to reproduce [reach.log](reach.log).

It tested every menu, including the empty one, and every nonzero probe for the fixed path forms in dimensions two and four. All 24 and 491,520 cases passed at every attainable rank. Of the four-bit pairs, 362,880 reached full recovery in three exchanges, 97,200 in four, 11,520 in five and 6,480 in six. The remaining 13,440 stopped short of full rank. Larger paths and the four-name example were checked separately. This is a written general proof and finite Python cross-check.
