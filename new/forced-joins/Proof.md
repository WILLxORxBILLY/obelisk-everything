# What makes a relation continue?

**A test of compulsory reuse in the binary Obelisk algebra**\
Review Codex Sessions · Source 7d0803f7 · Mathematical report

## 1. What is forced

**The primitives do not force passage of the relation from one separately enacted call to the next.** Even an exactly retained output can leave every possible comparison table open. There is nevertheless a rigidity law. On a connected bank it suffices to preserve certain equalities of successful turn recipes in one direction and rule out complete collapse. This forces every comparison, including all silences. We also compile a specified table into one native scalar test with the minimum possible number of internal pairings. One intervening positive turn can make this test succeed on a changing bank that never had the specified table.

### 1.1 Formulation and the logical distinction

Use the original algorithm, part 4, with source pins in the accompanying ledger. Let $v_0,\dots,v_{n-1}$ be profiles in a binary alternating space. Write $G_{ij}=B(v_i,v_j)$, $m=\binom n2$. A role is an argument position. One current bank generates a labeled simple graph of hits. Equality of profiles uses all probes in the declared ambient space. We may quotient its radical. Every binary alternating table is admissible on a selected bank. For example, use the first generators of the nonsingular form with blocks $(G,I)$ over $(I,0)$. F2 requires a positive distinction in the whole model. A selected subbank can be silent.

| F12 | Test |
|---|---|
| X | Actual call inputs and outputs, with alternatives for the next binding. At a handoff G denotes the predicted table **after** the requested update. H denotes the table actually offered at the next cut. |
| S | Named requests and specified readings. The strongest negative example also supplies the exact first output. Later tests separately grant access to one coherent value expression, or to equalities of repeated recipes. |
| T | Is $H=G$? Also ask whether the entire sequence of such equalities holds. Numerical agreement at the final cut, actual events and individual identity are different targets. |
| A | Local `other`, `turn`, `produce` and `compare` with current argument slots. Extra requests, reassignment, shared expression arguments and continuation tests are distinguished below. |
| C | Count pairing evaluations, XOR preparations, terminal readings, distinct roles per equation and surviving table alternatives separately. |
| F14 | Profile, table and all-word equality are specified separately. No equality here silently identifies traces or individuals. |

For $x\star y=T_x y=y+B(x,y)x$, the directed turn $i\to j$ changes only j. For $\ell\ne j$,

$$G'_{j\ell}=G_{j\ell}+G_{ij}G_{i\ell}.$$

This follows from F8 and F18. The operation is involutive and preserves the partition into components. It cannot create an edge across an existing component cut, and the inverse gives the converse. Two evaluations starting with the same G predict the same table after any common word by induction. F19 adds the permitted ordered exchange, when included. The induction uses the previous output as the next input.

The identity $Q_{ha}(t)=Q_h(at)$ of F22 follows by associativity for an actual trace and a fixed observation rule. It does not identify the successor on the quotient of **that** trace system with a different proposed transition on G. Similarly `reuse` checks a supplied transition, and F15 requires the record to determine a requested answer **if that service is required**. A named binding in a single F11 program has fixed semantics. Rebinding that name arbitrarily inside the expression would violate those semantics. Our countermodels use different explicit argument lists or a larger actual trace. They do not falsify substitution inside a well-formed expression.

### 1.2 The entire next table can be free

Suppose the one actual output carried forward is a specified nonzero profile $a$. Keep it at role zero. All other inputs may be offered anew. In a nonsingular ambient space of even dimension N, **every** n-role table can occur with this same a iff

$$N\ \ge\ 2+2\lfloor(n-1)/2\rfloor.$$

This is a worst-case statement over target tables with unrestricted dependencies between roles. Section 3.1 gives the full extension theorem. For necessity take a silent first row and maximal rank on the other roles. In $a^\perp/\langle a\rangle$ there are only $N-2$ dimensions. For sufficiency choose a hyperbolic partner b of a and realize the remaining alternating subtable on the complement of their plane. Add $H_{0j}b$ to the j-th realized vector. This installs the missing row without changing that subtable.

In particular N=8 permits every one of the $2^{28}$ tables on eight roles even with the actual output fixed. On the smallest distinct-role interface take $B(a,b)=1$, form $c=T_a b$, then compare a with c or c with c. The first output c really participates on both branches. The two second replies are 1 and 0. The latter case uses two roles carrying the same profile. This is `Two.obl`. Two calls are needed for reuse, two roles for a variable pair, and rank two for witnessed positivity. With a single role the diagonal is always zero. If distinct nonzero profiles are required, orthogonal distinct nonzero alternatives need rank at least four.

### 1.3 Rigidity from agreements of successful recipes

A recipe here is a binary tree of $\star$ operations on named roles. Count leaf roles as recipes. A recipe is **positive at the reference** if every internal turn there hits. Re-evaluate those same trees with the offered profiles W, using the total F18 rule even on a miss. We do not assume a linear map, an injective map, or that any particular hit remains a hit.

**Theorem A.** On each connected component there is an explicit finite list of equations between positive recipes. The list holds on W iff either its comparison table on that component is exactly the reference table, or every role in the component has become the same profile. There is no constraint between distinct components. For a connected bank of at least three roles, the least possible maximum number of distinct roles in such an equation is

$$\max(3,\operatorname{diameter}(G)+1).$$

The two-role connected case needs width two. For a component with n roles and g edges, $m+g-1$ equations suffice when $g>0$. The assertion concerns the width optimum, without claiming minimum list length.

**Proof.** For each edge xy use

$$x\star y=y\star x.$$

On the offered bank this says exactly that the profiles hit or coincide. Indeed in the silent case the two results are y and x. On the reference graph link the g edges in a tree of incident edges, possible by connectivity. At each of its $g-1$ joins let xy and yz be its two edges. Add the applicable equation

$$\begin{aligned}
B(x,z)=0:\quad &(x\star y)\star z=x\star(y\star z),\\
B(x,z)=1:\quad &(x\star y)\star(z\star y)=x\star z.
\end{aligned}$$

All turns displayed in the selected row hit at the reference. The first row produces $x+y+z$ on both sides, the second produces $x+z$. Use X,Y,Z for the offered profiles. If $X=Y$ and Y hits Z, the two sides disagree in both rows. In the first they are $Y+Z$ and Z, in the second Z and $Y+Z$. If Y equals Z and X hits Y, the first row gives X and $X+Y$, the second gives X and $X+Y$. Thus a collapse propagates through the tree. Otherwise all old edges hit.

When both adjacent pairs hit, substitution gives the first equation iff $B(X,Z)=0$, and the second iff $B(X,Z)=1$. In the wrong first case the outputs are Z and $Y+Z$. In the wrong second case they are $Y+Z$ and Z. These algebraic cases are checked abstractly in Lean.

For every missing pair x,z take a shortest path $x,v_1,\ldots,v_s,z$. Use the first equation again with y a balanced consecutive bracketing of the interior path. A shortest path has no chord. Each join of two successive subpaths therefore has one crossing edge, so all turns forming y are positive. On W proceed by increasing path distance. Every interior pair and every pair linking either endpoint to an interior vertex has smaller reference distance. Their statuses have already been forced, so the two neighboring comparisons with y still hit. The first equation forces the missing pair to be silent. This proves sufficiency. Conversely the same comparisons reproduce all the formal sums, while constant inputs give constant outputs by self-silence. The count is $g+(g-1)+(m-g)$. The two-role case uses the edge equation alone.

**Sharpness.** For a farthest nonedge, realize independent named profiles and compare with independent profiles for the table adding just that edge. A positive recipe has connected leaf support. At a positive join some cross pair of leaves must hit. Thus no positive recipe on fewer than distance plus one roles can involve both endpoints. Every equation of smaller width still holds because its two formal coefficient vectors were equal by independence, and its evaluated turns are unchanged. For a clique on three or more roles identify two profiles and keep a clique on the remaining distinct images, with at least two distinct images. On any two roles either the original hit remains or both have coalesced. Every old positive equation of width two survives, yet neither conclusion holds. The same independence argument rules out width one for two adjacent roles.

**Consequence across a whole history.** Suppose a connected starting bank is updated by directed turns. At each boundary demand only that old equal positive recipes remain equal on the newly offered roles. The equations above suffice until a collapse, and equal leaf pairs must stay equal thereafter. If even one positive comparison is possible on the final bank, **every intervening table was the predicted one**. Indeed an initial departure would force total collapse, preserved by all subsequent turns and equal-leaf substitutions. There is no way back. No intermediate reference hit needs to be specified. If the roles exhaust the positive F2 domain at each cut, noncollapse is automatic. F2 alone does not say that a selected subbank exhausts that domain.

The no-splitting demand is substantive. It is strictly weaker as a one-way permission than requiring every comparison to be preserved, because it allows collapse. Full preservation of every old equality can also constrain dependencies invisible in the table. The finite list by itself has exactly the stated dichotomy. For disconnected banks a positive recipe lives in one component. With independent reference profiles its nonzero formal sum cannot coincide across components. Changing just cross-component comparisons in an independent realization defeats every such positive-only test.

### 1.4 A different local characterization using turn effects

Here equality is of entire current **tables**. A turn is effective on G iff $G_{ij}=1$ and the actor i has degree at least two. This follows from the update in 1.1. In particular a positive turn on an isolated edge changes a grade without changing the table.

For a prefix w let $E(wG)$ be the set of effective ordered turns after w. The following are equivalent.

1. Every pair of words ending in equal tables from G also ends in equal tables from H.
2. $E(wH)\subseteq E(wG)$ for every prefix of length at most two.
3. Every component of H of size at least three is an identical whole component of G. On the remaining labels H can have any matching and isolates.

Condition 1 implies 2 by comparing w with w followed by a turn. For 2 implies 3, every edge in a component of H of size at least three has an effective direction, so belongs to G. Suppose G also has edge pq absent from H, with p in such a component. Let pr be an edge there. If qr is absent in G, first pulse $p\to q$ to create it. Now pulse $q\to p$ to remove pr in G. Neither pulse changes H. Some direction of pr is still effective on H, contradicting 2. This excludes extra internal edges and attachments. Conversely turns on retained whole components evolve identically, and the rest of H is fixed under all turns. This proves 1.

Two preparatory pulses can be necessary. Let G be the four-vertex star and H the same star missing one leaf edge. At entry and after any one turn the effective arrows of H are included in G's. A turn from the center to a retained leaf changes their common subtable identically, a turn to the removed leaf leaves that subtable unchanged, and leaf actors are ineffective. The two-pulse construction breaks inclusion. The executable checks test all ordered table pairs through five roles.

Equivalently, condition 1 permits a well-defined map on the orbit, $wG\mapsto wH$, commuting with every named turn. Thus a connected G with at least three roles and even one effective arrow in H forces equality, without assuming invertibility. Reversible commuting maps preserve all large components but can still change the matching. The number of possible inert tables on s leftover roles is given by $I_0=I_1=1$, $I_s=I_{s-1}+(s-1)I_{s-2}$. Choose an isolate or its partner. Each is attainable by replacing the fixed matching throughout the orbit.

**One internal extension removes this ambiguity.** Besides the original roles, install the sum of all current profiles as one extra, fixed role at the test cut. Its comparison with i is the degree parity of i. Every actor with a neighbor has degree at least two in the enlarged table. Hence every original edge is exactly an effective named arrow there. Equality of the two effective-arrow sets on original indices now recovers the entire original table. With no extra role even the empty two-role table and an isolated edge are indistinguishable by turn effects. One is minimal in this fixed augmentation model. The sum costs $n-1$ binary XORs without prior sums. This algebraic construction does not give a free table-change sensor or grant a durable extra slot.

### 1.5 One terminal comparison certifies a whole specified table

Put $P(x,y)=B(x,y)(x+y)$, the actual native `produce` operation. Zero absorbs on either side. Unlike a total turn, a miss produces the zero profile. Use named results in a finite acyclic expression. Earlier results may feed later nodes. The circuit has one scalar output. Its plan is compiled from an **expected** G and runs on an unknown offered H. The distinct input roles must be evaluated consistently in this one expression. The theorem neither assumes nor proves $H=G$.

**Theorem B.** For every connected G on $n\ge2$ roles there is a polynomial-time construction using exactly $m-1$ productions, **one** terminal comparison, and no other algebraic operations on the inputs, such that

$$\operatorname{verdict}_G(H)=1\quad\Longleftrightarrow\quad H=G.$$

For any nonempty G with c components, $c-1$ binary `other` preparations followed by the same budget suffice. Both the m pairing count and the preparation count in the stated linear-preparation model are sharp.

**Why an entire graph can fit into one bit.** This tests a specific proposed graph. It does not recover an unknown graph in one bit. The expected table is encoded by the program's wiring. Internal pairing computations do real work even though only the final comparison is delivered.

**Formal labels.** Associate to each expression a vector over the n formal roles, beginning with the unit vectors, and add labels at production nodes as though every hit succeeded. A gate with operand labels u,v has nominal test

$$L_{u,v}(H)=u^T H v=\sum_{i<j}(u_i v_j+u_j v_i)H_{ij}.$$

A passing computation at the root requires every ancestor to have passed, since a failed node gives zero and every descendant using it gives zero. Conversely if all nominal tests are one, substitution realizes every formal label and the root passes. Thus a single root with all gates in its ancestry and m independent nominal tests that are one on G accepts exactly G. The same equivalence is checked in Lean after unfolding named expressions into trees. Sharing leaves the truth value unchanged.

**The pool lemma.** Suppose a positive construction on k roles has already produced a basis of the $\binom k2$ alternating tests. Keep the pool U of the k original unit vectors and the output label $u+v$ of every gate, including its current root. For every nonzero linear functional h, the vectors of U where h is one span the entire k-dimensional formal space.

Indeed if a linear functional f vanishes on those vectors, the quadratic function $h f$ vanishes on the whole pool. It vanishes at u, v and $u+v$ for every gate. Hence its alternating polar form
$h(u)f(v)+h(v)f(u)$ vanishes on a basis of tests, so vanishes identically. Choosing any w with $h(w)=1$ gives $f=f(w)h$, and the old unit vectors ensure some pool value of h is one, forcing $f=0$. In fact evaluation on this pool determines every constant-free Boolean polynomial of degree at most two. Its polar part is determined first and the unit vectors then fix its linear part. The pool has exactly the corresponding $k+\binom k2$ entries.

**Attaching one new role.** Order the vertices so each after the first has an earlier neighbor. With k previously inserted roles let the new label be e. Start $z=e$ and let $h(x)=B_G(z,x)$ on the old formal subspace. It is nonzero. At each of k steps choose an old pool vector x with $h(x)=1$, independent of the previously chosen vectors in this block, and form $z\gets P(z,x)$ on the reference, updating its formal label to $z+x$. The span lemma supplies the choice throughout, since the updated pairing with x is still one. Use the previous block's pool for these choices.

One detail is decisive. The previous root r must be consumed to carry the entire old verification into the new root. At k=1 just take the sole old unit. For $k\ge2$, r is the sum from a successful gate, so $B_G(r,-)$ on the old subspace is nonzero. If $h(r)=1$, take r first. Otherwise the spanning property supplies x with both $h(x)=1$ and $B_G(r,x)=1$. Take x first and r second. They are independent since they pair positively. Continue as above. All previous gates are now ancestors of the new root.

The k new test rows projected onto the k fresh entries incident with e are precisely the k chosen independent vectors. Old rows vanish on these entries. The enlarged square test system is therefore nonsingular. Induct from one unit with zero prior tests. At the very end replace the last production by its single comparison. This proves the claim. A deterministic breadth-first order and first eligible independent choices suffice. The construction needs no probabilistic input. A direct implementation scans $O(n^2)$ candidates at each of $O(n^2)$ gates, with polynomial elimination per candidate. Storing all labels takes $O(n^3)$ bits. The expanded audit matrix takes $O(n^4)$ bits. The evaluator may keep $n+m-1$ input and intermediate profiles without recycling.

**Disconnected inputs.** Pick an actor a with a neighbor. For one vertex i in each other component replace its input by $v_i+v_a$ while retaining the others. This invertible change preserves its component's internal edges and attaches i to every neighbor of a. The new reference is connected and congruence by a fixed invertible transformation is injective on tables. Run the compiler there. Conversely for a linear XOR presentation before a pure production tree, color the original roles by component. Each preparation can join at most two current color groups. Until groups are linked, prepared operands from different groups pair silently. In a successful pure production tree both operands at each node must thus belong to one group. If a group is absent from the final ancestry, changing a cross entry involving it leaves acceptance unchanged. At least $c-1$ preparations are necessary in this model. The all-zero table cannot itself produce a positive scalar in the unaugmented grammar.

**Pairing lower bound.** Allow even adaptive comparison, XOR, production and turn programs with control based on previous pairing bits, but no other observations of profiles. On the accepting branch for G all formal labels are then fixed. Each charged pairing, including internal tests, imposes just one linear equation on H. Fewer than m leave a nonzero direction of variation. Perturb G by that direction. Induction gives the same branch and output on a different table. Thus the m bound holds for this larger model too. This argument uses the full table domain on selected roles including zero and, on the lower-bound side, permits revealing intermediate pairing bits.

**What can be inferred from a negative result?** Only inequality to the proposal is forced by the terminal bit. A zero may be caused by many failures. The rank argument gives a further exact negative control. On the nominal reference branch, omitting any one of the m equations leaves precisely two solutions. One is G. The other differs by the corresponding column of the inverse system. This concerns the linear checks, not deletion of a data dependency in the executable expression.

## 2. What is supplied

### 2.1 A failure despite genuine positive calls

Let a,b be a hyperbolic pair in rank four and d a nonzero independent direction orthogonal to both. Use three occupied roles $(a,b,b+d)$. First execute $0\to1$, giving $c=a+b$ in slot 1. In the first run the other roles are left alone. In the second, insert the legal positive turn $0\to2$, changing the third grade from $b+d$ to $c+d$. Alternatively the next offered third argument could be supplied in either form, in which case no inserted turn is claimed.

| Observation | Direct | Extra turn |
|---|---:|---:|
| First output at slot 1 | $c$ | $c$ |
| Tap 0–1 on arrival | 1 | 1 |
| Entry 1–2 on arrival | 1 | 0 |
| Next requested $2\to0$ hits | 1 | 1 |
| Tap 0–1 after that request | 0 | 1 |

All grades at these bank cuts are independent. `Gap.obl` checks the mixed fibre, the distinguishing answer and restoration by the extra inverse. Three roles are minimal for this stronger hidden discrepancy. With two, a given tap fixes the whole table and turns preserve it. One extra turn suffices, and with zero extra steps on a genuinely connected expression there is no discrepancy by substitution. The larger trace differs if every event is logged. We do not identify a shorter request list with that entire trace.

### 2.2 A false positive across an unbound cut

Use the three-role path proposal with edges 01 and 12. The exact circuit from Theorem B is

$$u=P(y,x),\qquad v=P(z,u),\qquad \text{verdict}=B(v,x).$$

On a single bank all three bits being one says $B(x,y)=1$, $B(z,x)+B(z,y)=1$, and $B(z,x)+1=1$. These force the path. Take $x=a,y=b,z=a+d$ for a truthful run. For a second run take $x=a,y=b,z=b+d$. The actual intermediates of the latter are $u=a+b$ and $v=a+d$. They are both correctly computed and used. Its static verdict would be zero. Now enact $y\to x$ before the last call and offer the updated role $a+b$ to the comparison. The answer becomes one.

Both runs have the three positive responses 111. In the second the current table has edges 01 and 02 both before and after the change. Edge 12 stays zero. The requested table was **never present**. This countermodel does not even need a change in the table of the original three roles. It changes the comparison of a current role to an intermediate result outside those three. That is the actual cut which must be accounted for. The complete table on all live operands, including u and v while live, would expose the difference. See `Splice.obl`. At n=2 the optimal program has just one comparison. There is no internal boundary to separate, so three roles are minimal in this optimal-program family.

### 2.3 The hypotheses cannot be silently reinstated

The one-sided recipe law compares prescribed pairs of expressions across a binding. The turn-effect test compares responses to alternative interventions. The scalar program relies on shared input semantics for one evaluation. Each is an operational contract. F1–F8 justify the profile algebra, F11 fixes a named program, F12 places execution and selection in the formulation, F13 distinguishes derivation histories, and F18–F22 specify transformations and trace semantics. None requires arbitrary separate occurrences to realize a single shared evaluation. The two- and three-role examples show exactly where the implication fails.

Even knowing all tables at two endpoints leaves intermediate adherence open. Insert the extra turn of 2.1 and its inverse between observations. A concealed intermediate comparison changes and then returns. No postprocessing of just those endpoints can decide whether it did. A full stipulated event log or an enforced transaction boundary changes this question. No recovered table certifies which material individual carried it.

## 3. Minimum repair

### 3.1 The exact fibre with some fixed operands

Work in a nonsingular binary alternating space of dimension N. Hold a specified list of old profiles literally fixed. Let its span S have dimension d and restriction rank p. Let $t=d-p$ and $h=N-p-2t$. Supply k arbitrary further roles, allowing dependencies and repetitions. The number of **distinct labeled comparison tables** extending the held list is

$$
2^{pk}\sum_{b=0}^{\min(t,k)} R(t,k,b)\,
2^{\binom{k}{2}-\binom{k-b}{2}} A(k-b,h).
$$

Here $R(t,k,b)$ counts binary $t\times k$ matrices of rank b, and $A(s,h)$ counts alternating s-square matrices of rank at most h. Repeating a dependent held role imposes its existing linear dependencies on the cross columns and does not change this count.

**Proof.** Split off a nonsingular p-space inside S, then pair each of the t radical directions with a dual outside S, leaving a nonsingular complement of dimension h. This follows by successively choosing paired vectors and projecting away their hyperbolic planes. For each new vector use coordinates $(w,\alpha,\beta,c)$ in these four parts. Pairing against the held list determines w and $\beta$ exactly and leaves $\alpha,c$ unrestricted. Thus there are $2^{pk}$ possible w lists and $R(t,k,b)$ possible $\beta$ matrices of rank b.

Remove the known w pairing from the new-new block. The remaining form is
$$J=\alpha^T\beta+\beta^T\alpha+C^T B_h C.$$
The first two terms together range over all alternating forms vanishing on $\ker\beta$ **when restricted to that subspace in both arguments**. Indeed choose coordinates making $\beta$ an identity b-block with zeros elsewhere. The top alternating block and rectangular cross block can be filled freely by $\alpha$. The remaining block must come from C. It is realizable precisely when its rank is at most h, by the hyperbolic normal form. Choose C zero on the complementary directions and fill the other blocks with $\alpha$. This proves necessity, sufficiency and the count, without counting the same table twice.

For replay one can add a row to obtain $R(t,k,b)$ from
$2^bR(t-1,k,b)+(2^k-2^{b-1})R(t-1,k,b-1)$, omitting the second term at b zero. The base counts the empty matrix. For $s\ge2$,

$$A(s,h)=A(s-1,h)+(2^{s-1}-1)2^{s-2}A(s-2,h-2).$$

Split by zero versus nonzero first off-diagonal row. In the latter case choose coordinates in its complement putting that row in the first direction. Split the resulting hyperbolic pair, leaving $s-2$ free incidences and the residual alternating block. Use zero for negative h and one at $s<2$ for nonnegative h.

For an independent rank-eight bank, holding seven roles leaves 128 tables. Holding four leaves 3,946,441, 4,187,136 or 4,194,304 according as their restriction rank is 0, 2 or 4, when that subset is present. The unrestricted replacement model gives one common count for a given rank. Geometry affects which subsets have that rank. These counts refer to fresh arbitrary grades, not just permutations of eight installed grades.

### 3.2 What must cross

If the exact predicted table is unknown downstream, and a retained record about G alone must allow testing equality against **every** offered H, that record must distinguish every possible G. For two alternatives use one as the downstream input. The required verdicts differ. Thus for M possible predictions the minimum fixed record width is $\lceil\log_2 M\rceil$ bits. Indexing the possibilities suffices. In particular the full table requires m bits. If G is hardwired, its information is supplied by the wiring. The single terminal bit of Theorem B prices the result of verification, not the information required to specify the proposal. The fibre formula gives the same exact record bound for learning a table among the fixed-operand extensions.

On the two alternatives of 2.1 a single independent binary observation of the missing link suffices. Necessity follows from their shared record. In 2.2 any record computed solely from the three delivered bits fails, regardless of its size. One binary distinction on the displayed two-case fibre again suffices. Neither fact derives a device that enforces it.

## 4. Next irreducible reduction

The sharpened question is whether a particular physical composition discipline entails the no-splitting equations, including the equal-leaf condition after collapse, at every actual boundary. With positive final service this would force an entire connected comparison history. There is no such entailment for arbitrary separate local calls in the supplied register. For disconnected banks one must additionally control cross-component questions. The formula in 3.1 prices unrestricted completions and Theorem B prices a coherent numerical check. Neither assumes a reference frame, a clock, a random law or a particular physical carrier. These are conditional mathematical results and executable witnesses, without a claim of external priority.
