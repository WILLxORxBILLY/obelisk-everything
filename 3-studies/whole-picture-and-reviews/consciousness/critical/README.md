# What forces the critical binary exponential?

[Explore the two thresholds](index.html) · [The original self/other problem](../README.md) · [Lean and numerical verification](check.log)

**One bit can require a complete memory of the charge.** The essential condition is that the same record, made before the next interaction is chosen, must predict that bit under every permitted continuation. How much this requires depends on which possibilities can occur and which interactions can distinguish them.

In the original four-name case the critical binary width is already four when only **eleven** charges are reachable. The system's invisible combination A + B + C, made available as a turn, brings the reachable count to **sixteen**. The distinction between a necessary width and a filled alphabet matters.

## 1. One question, four coordinates

Use the [Obelisk binary comparison model](../../Obeliskal-Theory/Otherness.tex#L156). A charge is a response profile. Addition is disagreement of answers on the same probe. The pairing $B$ is alternating, symmetric and nondegenerate after identifying identical profiles. A permitted turn around $q$ applies

$$
T_q(x)=x+B(q,x)q.
$$

As in the [previous experiment](../README.md#1-three-probes-and-the-fourth), every two distinct original names compare positively. Fix the internal span $H=\langle A,B,C\rangle$. The charge $j=A+B+C$ compares to zero on all of $H$. Its answer on $D$ is one. Thus for $x=aA+bB+cC+dD$ the question “Do these readings require something beyond H?” is

$$
p(x)=B(j,x)=d.
$$

Here “beyond” rules out an internal explanation. It does not identify a physical cause.

Every turn with axis in $H$ preserves $p$. Allow a turn around $D$ and the situation changes. Read the following instructions from left to right.

| Turns before asking the very same question | Answer |
|---|---|
| None | $d$ |
| D | $a+b+c+d$ |
| A then D | $a$ |
| B then D | $b$ |
| C then D | $c$ |

A turn around a name replaces its coefficient by the old total parity and makes the new total parity the old coefficient. The table follows by applying that identity twice. [Lean, selected, after and route](Names.lean#L39)

For example, silence and $A+B$ both give zero now and after **any one** named turn. Turn around A and then D. Silence stays silent. The other input goes from $A+B$ to $B$ to $B+D$ and gives one. A record that merged these two inputs would now have to give opposite answers.

For any two different inputs, choose a coordinate where they differ. The corresponding row gives the same contradiction. This holds for any encoding of memory. On the full domain the exact counts at depths zero, one and two are **2, 4 and 16**. The four alternatives consisting of no turn and the three two-turn sequences already force all sixteen. If the experiment were chosen before storage and only its final answer were requested, two labels would suffice.

The choice of D is not unique. Of the sixteen possibilities for one extra axis alongside A, B and C, eight leave the answer unchanged forever. Two give the progression 2, 4, 16. Six give 2, 4, 8, 16. These last six touch just one of A, B and C directly.

## 2. Exact criterion for any set of turns

Let $V$ be a finite binary comparison space, $S$ the permitted axes, $j$ the single question and $h$ the greatest allowed number of turns. The empty continuation is included. Draw a graph on the axes with root $j$. Join two vertices precisely when their comparison is positive. Let $L_h$ be the linear span of all vertices within $h$ edges of $j$, including the root.

$$
\boxed{M_h=2^{\dim L_h}}
\qquad\text{on the full charge space.}
$$

Here $M_h$ is the minimum number of distinct records that must actually be used. Each additional independent direction doubles it. A dependent direction adds nothing. The [existing critical-cover problem](../../minimum-recovery/critical-cover/README.md#L7) asks which differences may be sent to zero. Here the operational question determines the required set itself.

**Proof.** After a turn, an answer obeys

$$
B(u,T_q x)=B(u,x)+B(u,q)B(q,x).
$$

If $u$ already matters, comparing the answers with and without the new first turn exposes $B(q,x)$ exactly when $B(u,q)=1$. Induction shows two inputs have identical answers on every permitted word of length at most $h$ precisely when their difference is in $L_h^\perp$. Thus the required differences are $W_h=V\setminus L_h^\perp$. The unique largest safe linear kernel is $L_h^\perp$. Even an arbitrary memory must separate distinct cosets. A coset label suffices and there are exactly $2^{\dim L_h}$ of them. This is the [Obelisk recovery test](../../../obelisk-v6/core/Obelisk/Recovery.lean#L7). The [Lean proof](Critical.lean#L32) includes the [all-words equivalence](Critical.lean#L87), [lower bound](Critical.lean#L140) and [attainment](Critical.lean#L152).

For a restricted input set $X$, count just the cosets meeting $X$. Full occupancy at the predicted dimension holds **if and only if** $X+L_h^\perp=V$. If memory itself must update under every named turn, equality of records has to survive each common turn. Induction gives the same bound at every depth. In the limit the exponent is the rank of the root's connected component.

### Why the binary alphabet fills

There are two steps to the [earlier saturation theorem](../../minimum-recovery/critical-cover/Saturation.lean). First, include only differences that some allowed experiment can expose. Second, require a shortest list of XOR-composable tests that detects all those differences. If a nonzero $d$-bit report $v$ never occurs, identify each report $z$ with $z+v$. The only reports identified with zero are zero and $v$. Every required difference stays detectable, and the quotient uses one fewer bit. This contradicts minimality. So all $2^d-1$ nonzero reports must occur, with silence completing the alphabet.

In the full-space problem above the first step is exactly what the turns supply. They determine $d=\dim L_h$. The counting proof through cosets then forces $2^d$ distinct input records even when the writer has no XOR constraint. For restricted inputs, difference reports and input records must be counted separately.

### The crucial control

In the previous construction with an internal memory, the available axes lay in the enlarged internal space. Its radical still contained $j$. The stored outside bit could be used while staying fixed. Those operations alone do **not** force the full exponential. The extra condition here is continued correctness when an exchange crossing the boundary becomes admissible. The theorem concerns the alternatives that a system must be ready for. It does not infer a clock or a repertoire of actions from the existence of otherness.

## 3. What brings the possible charges into existence?

Now specify how inputs are prepared. Take an even number $n\ge4$ of pairwise positive names. Admit silence and each individual name initially. Allow any number of named turns and at most $b$ turns around the one composite $j=A+B+C$. An available axis is a control. It need not have already appeared as a prepared input. If a control must itself first be prepared using only named turns, the triple is inaccessible.

The observable remains the question for $H=\langle A,B,C\rangle$. In every such dimension it reads the parity of the names outside that triple. At depth one every outside name is reached. At depth two all three internal names are reached as well. The ranks on the full space are $1,n-2,n$. Thus after two turns every distinct prepared input needs its own record, irrespective of $b$. The preparation budget and the later query depth are separate.

### Why the first effective composite has three names

Append the total parity to the $n$ coordinates of $x$. This is a bijection onto the even subsets of $n+1$ positions. The ordinary binary dot product there is exactly $B$, since

$$
B(x,y)=\sum_i x_i y_i + \left(\sum_i x_i\right)\left(\sum_i y_i\right).
$$

The pairing is nondegenerate since $n+1$ is odd and the all-ones vector has odd weight. A named turn interchanges its position with the appended parity position. These swaps generate every permutation. A two-name turn also merely swaps two positions. With only such turns, a nonzero seed always occupies exactly two positions. The reachable count including silence is $1+\binom{n+1}{2}$.

The previously invisible $j$ occupies four positions. By surrounding its turn with permutations we can use **any** four positions at a cost of one triple turn. If the overlap with the current word is zero, two or four, nothing happens. Overlap one increases weight by two, and overlap three decreases it by two. Every increase up to the maximum even weight $n$ is feasible, since at weight $k\le n-2$ at least three positions are vacant. Thus the reachable set in the original coordinates is exactly

$$
X_b=\{x:\operatorname{wt}(x)\le 2b+2\},\qquad
|X_b|=\sum_{i=0}^{\min(n,2b+2)}\binom ni .
$$

This step uses the ability to **execute** an internal sum. Closure of formal questions under XOR alone does not guarantee it. In particular $T_j$ preserves the outside verdict even as it creates the new charges. In four names, $T_j(D)=A+B+C+D$. Named turns then reach every triple.

### Two exact cutoffs

Let $k=2b+2$. Two admitted words differ in at most $2k$ positions. Conversely every set of at most $2k$ positions can be split into two sets of size at most $k$. So the exact set of required nonzero differences after two query turns is

$$
W_b=(X_b+X_b)\setminus\{0\}=\{v:1\le\operatorname{wt}(v)\le4b+4\}.
$$

For linear comparisons the [critical exponent](../../inevitability/critical.md#L3) is the least number of marks whose supports together cover all required differences. This is the full-support problem of [Johnsen, Shiromoto and Verdure](https://arxiv.org/pdf/1505.05628#page=2). In these coordinates it is

$$
d_b=n-\max\{\dim K:K\le V,\ K\cap W_b=\varnothing\}.
$$

Every nonzero difference is required exactly when $4b+4\ge n$. If even one difference is missing, the one-dimensional space it spans is a safe kernel. This argument forces the last bit without assuming that all input words occur.

For unrestricted exact encoding, $n$ bits are necessary precisely when $|X_b|>2^{n-1}$. Complementary words pair off. A ball of radius below $n/2$ omits the middle layer and covers less than half. A ball reaching $n/2$ includes all of that layer and covers more than half. Thus the two notions of width reach $n$ at exactly the same budget, even though they may differ earlier. [Lean, differences and half-space count](Threshold.lean#L14)

| First event | Minimum number of uses of A + B + C |
|---|---:|
| All $2^n-1$ nonzero differences occur and $n$ bits become necessary | $\lceil n/4\rceil-1$ |
| All $2^n$ charges occur | $n/2-1$ |

| Names | Reachable counts for successive budgets starting at zero | First full width | First full occupancy |
|---:|---|---:|---:|
| 4 | **11**, 16 | 0 | 1 |
| 6 | 22, **57**, 64 | 1 | 2 |
| 8 | 37, **163**, 247, 256 | 1 | 3 |
| 10 | 56, 386, **848**, 1,013, 1,024 | 2 | 4 |
| 12 | 79, 794, **2,510**, 3,797, 4,083, 4,096 | 2 | 5 |

For eight names, a single use already forces every possible **difference** while 93 of the possible **charges** are absent. At a fixed budget independent of $n$, the number of inputs grows only polynomially in $n$. The full-width threshold needs a budget growing linearly with $n$. The calculation specifies an exact coding cost, with no claim about growth in physical time.

**Check on the earlier regime.** At $b=0$, the linear width can exceed the unrestricted width. For $n=10$, 56 words fit into six arbitrary bits. A linear six-bit encoding would have a four-dimensional kernel of minimum distance at least five. Append parity. The fifteen nonzero words would each have weight at least six, yet any coordinate is nonzero on at most eight of the sixteen words. This would require $90\le88$. The corresponding pair-sum problem is the [binary Sidon problem](https://www.aimsciences.org/article/doi/10.3934/amc.2023054).

## 4. Does the choice of triple matter?

All triples are equivalent by permutation in this model. More generally add one repeatable axis that has even weight $w$ after appending parity. Keep all named turns free. The reachable extended weights, starting with silence and the single names, are as follows.

| Additional axis | Exact reachable weights |
|---|---|
| $w=2$ | 0 and 2 |
| $w=n$ | 0, 2 and $n$ |
| $4\le w<n$, $w=0\pmod4$ | Every even weight |
| $4\le w<n$, $w=2\pmod4$ | Zero and every weight congruent to 2 modulo 4 |

For $w=n$ the axis omits one position, so on an even input of weight $k$ it either does nothing or sends it to weight $n+2-k$. For interior $w$, start at 2 and overlap the axis once to reach $w$. Two $w$-sets can overlap at $w-3$ positions, an odd number, since their union needs only $w+3\le n+1$ positions. Conjugating one turn by the other supplies a weight-six turn, using $T_u T_v T_u=T_{T_u(v)}$. Weight six raises the input weight by four at overlap one and lowers it by four at overlap five. Both steps are possible whenever the target is between two and $n$. This fills the progression starting at two. If $w$ is a multiple of four the progression through $w$ supplies the other even weights. If $w$ is two modulo four the overlap rule preserves the residue, proving the obstruction. Silence requires its own seed because every turn fixes zero.

This classifies a single repeatable extra axis. It does not say that every theory of otherness must realize it.

## 5. When several internal directions are invisible

Let $J=H\cap H^\perp$ have dimension $t>0$ inside an arbitrary nondegenerate binary comparison space of dimension $n$. As [proved previously](../Perspective.lean#L44), the outside verdict is $p(x)=[x\notin N]$ for $N=J^\perp$. A fixed linear record deciding this one verdict must separate all cosets of $N$, since its kernel must lie inside $N$. It uses at least $2^t$ labels, attained by testing a basis of $J$. An unrestricted writer can precompute the single answer in one bit. With only internal turns that bit remains sufficient forever.

Now allow every outside charge to act as a turn. For the same one-bit question the exact minimum numbers of records are

$$
M_0=2,\quad M_1=2^{n-t}+(2^t-1)2^{n-2t+1},\quad M_2=2^n.
$$

* For $x\in N$, testing after a turn around any $q\notin N$ reads $B(q,x)$ directly. The complement of a proper subspace spans the full space, so all such inputs are distinguished at depth one.
* For $x\notin N$, choose $j\in J$ with $B(j,x)=1$. Then $q=x+j$ is outside and $T_q(x)=j\in N$. Any indistinguishable rival must also land inside after this same turn. One more turn separates the resulting inputs, and invertibility separates the originals. Choosing a witness in this proof does not require the experimenter to know the original input. The memory must support every choice. [Lean, forced](Outside.lean#L73)
* At depth one the return turns for an outside input are exactly the $q\in x+N$ with $B(x,q)=1$. This set is nonempty by the previous construction. Equal return sets identify the coset. Within it they coincide exactly when $x+y\in J$ and $B(x,x+y)=0$, by testing on $x+N$. [Lean, ambiguity](Outside.lean#L134) Hence each outside class has $2^{t-1}$ inputs. Counting these classes plus the inside singletons gives $M_1$.

One turn is enough for $t=1$. For $t>1$ a second is necessary. For example, $n=6,t=2$ gives 2, 40, 64 records. Forty is a useful check against assuming that every intermediate number of records must be a power of two.

## 6. Eight ports and the earlier exponent

The [earlier eight-port result](codex://threads/01a267c5-5c63-7a83-9d43-d949105ef3ca) uses a six-dimensional space, distinct from the eight independent names above. Represent its charges by even subsets of eight positions modulo complement. For a fixed nonzero root question, the elementary pair turns it sees are precisely the pairs crossing its partition. These form a complete bipartite graph with sides 2 and 6 or 4 and 4. It is connected. Edge sums along paths give every pair, which generate the full even-set quotient.

So one binary question, required after any one of the 28 elementary turns, forces **64** records. The previous width-three test needed eight possible labels to detect every individual exchange against silence. It placed a different demand on the record. [Local calculation](../../../../.codex/visualizations/2026/12/12/01a267c5-5c63-7a83-9d43-d949105ef3ca/critical.py)

## What belongs to the consciousness hypothesis

The same combination can be invisible as an input, informative as a question and consequential as an operation. Those are three distinct permissions. The exponential becomes compulsory when the available charges and the allowed interactions jointly make every possible difference consequential to the same record. A system may still use an ordinary one-bit response at each encounter.

The model does not select which encounters nature permits. The internally closed and expanded systems agree on the original comparison table. This is an explicit counterexample to deriving the exponential from the bare existence of a self/other distinction. Nothing here is a threshold for subjective experience.

## Verification

Run `bash check.sh /Users/will/Developer/obelisk-v6` with a built v6 checkout. The [log](check.log) records Lean 4.36.0, the checkout revision, axiom reports and the finite checks. The new modules are local research files. [Critical](Critical.lean) proves propagation and the exact unrestricted memory bound on full inputs. [Outside](Outside.lean) proves the two-turn separation and one-turn ambiguity. [Names](Names.lean) proves the parity exchange and coordinate identities. [Threshold](Threshold.lean) proves the difference and bit-width cutoffs for the weight ball. The general reachability argument, the single-extra-axis classification and the application to eight ports are written proofs.

[Python verification](verify.py) checks the original representation and reachability through 16 names, all 333 possible active extra axes for 4, 6 and 8 names, the weight recurrence through 100 names, and 125,249 exact integer threshold cases through 1,000 names. It also checks 105,060 graph and horizon cases, all 63 eight-port roots and outside-verdict counts through eight dimensions. [Viewer checks](test.cjs) use Playwright and Chrome. [Browser log](browser.log)
