# Which relations have to survive?

[Experiment](index.html) · [Six figures](plates/Field-notes.pdf) · [Ledger](LEDGER.md) · [Replay](Replay.md) · [Parent theorem](../source-continuity/Proof.md)

## 1. What is forced

**An enduring individual is unnecessary for the comparison dynamics. What must be preserved is exactly the distinction that a permitted continuation can still make.** That statement has content beyond the definition of F22. We compute the equivalence classes for a weak interface, give a representative-free update, prove the sharp depth needed to separate different classes, and show exactly what changes when requests can follow earlier strands.

### 1.1 The formulation and the state

Apply [the Obelisk protocol, part 4](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0915b42525b9813d12ab2dc58effe1f08fc95a93/algorithm-20261223/ALGORITHM.md#41-the-protocol). No new language word is needed.

| F12 field | Choice in the main experiment |
|---|---|
| Cases X | n addressed roles, n at least two. A case has current profiles $v_i$ in one binary alternating space. Allow every comparison table unless a fixture is named. Order cases by the mask of upper triangular entries, lexicographic pairs with the first pair as low bit. |
| Readings S | One tap $o=B(v_0,v_1)$. No grade output, address history, free second comparison or private hit flag. Each command is known to the controller. |
| Targets T | For every finite requested word, the tap at its end, including the empty word. Prefixes include any earlier desired reading. |
| Actions A | Request any ordered pair of distinct **current roles**, actor i and recipient j. Update only j by the total F18 turn. A miss is the identity. There is no history quota or external actuator output. |
| Costs C | Count bits at the cut, depth in turn commands, scalar reads and total turns separately. Cost in `change` gates is a different account. |
| Equality F14 | Mechanical equality for this interface. Stronger demands on trace, literal grades and occurrence are considered separately. |

Write $G_{ij}=B(v_i,v_j)$. Interpret $G$ as a labeled simple graph, joining hits. This introduces no geometric metric. Every finite simple graph in the abstract count is realizable. Take its binary alternating form on the coordinate generators and factor by the radical if a nonsingular space is wanted. Alternatively use the independent coordinate generators in the nonsingular enlargement with matrix $\left(\begin{smallmatrix}G&I\\I&0\end{smallmatrix}\right)$. The added directions are unavailable as probes in the main experiment.

**Relational execution.** For a command $i\to j$, only the incident comparisons at j can change. For $k\ne j$ the exact rule is

$$G'_{jk}=G_{jk}\oplus (G_{ij}G_{ik}). \tag{1}$$

Mirror this entry and leave the diagonal zero. This follows by bilinearity from $v'_j=v_j+B(v_i,v_j)v_i$. The hit on i,j stays fixed, making the operation an involution. No edge can link distinct components. Applying the same fact to the inverse proves that connected components cannot split either.

The pinned evaluator actually implements [`turn(actor,recipient,graph)`](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/engine.rs#L1341-L1378) over original port addresses. It toggles precisely (1). The graph need never reconstruct an incoming occupant. [Continuation.lean](Continuation.lean) proves commutation with projection for every word.

Define $R(G)$ to be the labeled connected component containing 0 and 1, with all other vertices recorded as empty, or the single symbol $\bot$ if 0 and 1 are disconnected. The set of available addresses n is public.

**One-tap continuation theorem.** Two banks have identical answers for every finite continuation if and only if $R(G)=R(H)$. For $n\ge3$ words of length at most $n-1$ suffice, and no smaller uniform bound suffices. For two roles depth zero suffices.

*Sufficiency.* If disconnected, the tap can never hit. Otherwise update the retained component by (1). A command involving the outside cannot affect it. Thus the record is closed and reversible under each supplied command. This proves equality even for adaptive experiments by induction on their common replies. No assumption about the identity of the implementing objects enters.

*Necessity, part A. Find a common path.* Write $x=0,y=1$. A turn can decrease the graph distance between them by at most one. A new edge on a shortest path is incident to the recipient. If there is one new edge, replace it by the two old edges through the actor. If there are two, they are consecutive and the two old edges through the actor replace both. Delete repetitions if needed. This proves the bound. Disconnectedness is invariant.

For a shortest path $P=(p_0=x,p_1,\ldots,p_d=y)$, turn x by $p_1,\ldots,p_{d-1}$ in that order. A shortest path has no chord, so every turn adds its actor and the final comparison hits. Hence the shortest positive response has depth $d-1$. To discover P using only the tap, try distinct internal actors into x in increasing word length, stopping at the first positive response. To verify the returned order, expand the response as the XOR over ordered subsequences of the products of the edges from x through the subsequence to y. This identity follows by successively expanding $T_a=I+aB(a,-)$. All shorter products vanish by the distance bound. The full product must therefore be one. No hit by depth $n-2$ means $\bot$. Otherwise equal bounded responses yield the same shortest path and its exact induced table.

*Part B. Recover an entire new column.* Maintain a known connected induced graph S of size h containing P. For an outside role z put $f(u)=B(v_z,u)$. The aim is to recover all its comparisons to S, even if the values on S are themselves unknown. Every experiment below begins at the same initial table. Commands before the very last one use S only. Thus their effects on comparisons inside S are calculable.

When the two current tap profiles X,Y hit, a final $z\to x$ toggles the tap by $f(X)f(Y)$. Compare this response with the response after inserting $x\to y$ just before that final turn. Their XOR is

$$f(X)f(Y)\oplus f(X)(f(Y)\oplus f(X))=f(X). \tag{2}$$

Interchange x and y for the other value. This is an executable two-assay polarization. The last turn in both experiments can target x. No hidden flag is read.

For each split $0\le r<d$, form the prefix sum up to $p_r$ in x by forward turns and the suffix sum from $p_{r+1}$ in y by reverse turns. The two arms hit because exactly one path edge crosses the split. This costs $d-1$ turns. Equation (2) recovers f on each prefix, and on y at the final split. Taking successive differences gives all values on P. Maximum depth is $d+1\le h$.

For a vertex u outside P process vertices by increasing distance from P in S. Let $u_1,\ldots,u_q=u$ be the off-path part of a shortest attachment, starting at distance one. Some split exposes $u_1$ to at least one arm. Otherwise all prefix parities vanish and the final suffix parity vanishes, contradicting that it has a path neighbor. Use that split. Turn $u_q$ into $u_{q-1}$, then the updated $u_{q-1}$ into $u_{q-2}$ and so on, meaning the higher-index role acts on the preceding role. The attachment path is chordless. The result at $u_1$ is the sum U of this chain, whose arm attachments are unchanged since all later vertices are silent to P. The total preparation cost is $d-1+q-1$.

* If U hits just one arm, add U there. The tap stays hot. Recover that updated arm's f by (2), subtract its known old value and get $f(U)$.
* If U hits both, write $a=f(X), b=f(Y), c=f(U)$. First turn U into the left arm, the right arm, or both. In each experiment subtract the known tap just before the final $z\to x$. The three resulting bits are $(a+c)b$, $a(b+c)$ and $(a+c)(b+c)$, over the binary field. If b or a is one, the first or second bit recovers c. If both are zero, the last bit is c.

At most three additional commands were used, hence depth at most $d+q+1\le h$. Subtract the previously known chain values to obtain $f(v_u)$. In the implementation S grows by adjoining a neighbor one at a time. Recomputing a breadth-first order inside S is valid as well.

*Part C. Close the component.* Adjoin any z with a nonzero recovered column to S and repeat. If no such z remains, S is exactly the required component. Before a column is acquired $h\le n-1$. The experiments therefore reconstruct $R(G)$ from the claimed bounded record. The adaptive choice of path, neighbors and split is a function of earlier replies. For two different records the first different reply supplies a separating word. [horizon.py](horizon.py) runs this proof as a decoder.

*Sharpness.* Compare the path $0,1,\ldots,n-1$ with the same path missing its last edge. Start from the two final observed roles and scan a proposed word backwards. When a turn targets a needed role, add its actor to the needed set. Otherwise ignore that turn. This backward dependency calculation follows directly from the two-input profile expression. The result depends only on the induced table on the resulting set. If a vertex is omitted, the two induced tables either agree or the differing last edge lies beyond a gap in a disconnected component. Neither can give a different reply.

If all n vertices are needed in at most $n-2$ commands, every command introduced a fresh actor in this backward scan. Neither 0 nor 1 ever acted. Vertex 0 initially hits only 1. Since 1 never acts, no other vertex can acquire a hit with 0, and no command can alter its sole hit. Indeed (1) either combines two entries silent to 0 or uses an actor silent to 0. So both taps still give one. Conversely, turn roles $2,3,\ldots,n-2$ successively into role 1, then request $1\to0$ and $(n-1)\to0$. The accumulated profile at 1 hits the last role exactly on the full path, so only there does the final comparison fall to zero. This uses $n-1$ turns. The three-role case has an empty first sequence. ∎

### 1.2 From hidden routing to necessary correspondence

Return to [3301c195](../source-continuity/Proof.md). Its positive adjacent loops return the exact ordered grades but can realize every permutation within each active interval under the conventional strand transport. To use an old strand as an **address**, a controller would have to follow that correspondence. A different interface always addresses the current slot. These can be tested without any assertion about physical identity.

Take a fixed ordered return with comparison table G. Let $p(a)$ be the current slot reached by incoming address a. If commands and tap use incoming addresses, the effective table is $G^p_{ab}=G_{p(a)p(b)}$. The address translation is used consistently through subsequent stationary turns. By the theorem the minimum number of states required across any allowed set of matchings P is exactly

$$\left|\{R(G^p):p\in P\}\right|. \tag{3}$$

For a connected graph it is equality of the full pulled-back tables. Two assignments p and q then agree forever exactly when $qp^{-1}$ preserves G. For all permutations this gives $n!/|\mathrm{Aut}(G)|$. If P is a subgroup, replace the denominator by the order of its intersection with the automorphism group and the numerator by $|P|$. With current-slot commands, all those assignments yield G itself. One future class suffices for the assignment, at zero additional bits.

| Ordered return | Possible routings | Automorphisms | Incoming-address futures | Fixed-length bits | Slot-address futures |
|---|---:|---:|---:|---:|---:|
| E6 | 720 | 2 | 360 | 9 | 1 |
| U6 | 720 | 2 | 360 | 9 | 1 |
| E8 | 40,320 | 48 | 840 | 10 | 1 |
| U8 | 40,320 | 128 | 315 | 9 | 1 |

[Routing audit](routing.py) reconstructs every parent generator from its guarded word and checks every intermediate table and strand permutation. It closes each group and counts all effective tables and stabilizers. The quotient counts **at the fixed return before observing the next tap**, with no free cut reading. A decoder can index the distinct tables and restore one representative for prediction. If ordinary state memory must sustain arbitrary future turns, use the global state bound below. The cut price excludes commanding a particular physical strand.

**Smallest split under a fixed ordered return.** [Lineage.obl](native/Lineage.obl) uses the three profiles $1,2,5$ in a sum of two hyperbolic planes, with hits 01 and 12 only. Three and six positive crossings at address 0 return the same ordered values. The incoming order is respectively swapped at the first two addresses or unchanged. In incoming coordinates the hit sets are therefore $\{01,02\}$ and $\{01,12\}$. Both give one. Every individual turn still gives one because the third role hits just one tap endpoint. The same continuation $1\to0,\,2\to0$ gives **one versus zero**. In current-slot coordinates both give zero. The native `force` verdict for the two incoming cases is free. `covers` fails before the repair, and `derive` succeeds with orientation. We explicitly translate incoming names to operands for this counterfactual interface. No instruction discovers that assignment.

One or two roles have no comparison graph changed by any permutation. Thus three is the smallest roster showing this effect. Rank two also suffices if two roles may hold equal grades, by replacing 5 with 1. The independent triple avoids that degeneracy. The depth-two lower bound refers to this pair with identical initial replies, not to all three-role examples.

### 1.3 Does any original bearer have to endure?

There is a constructive negative answer. The state of the main machine can be literally $R(G)$ with (1) as its transition. It has no grade inventory, incoming names, source tokens or record of former carriers. Its behavior agrees at the empty word and after every command. A representation by a fresh realization at each step also works, provided each new realization supplies precisely the computed relational successor. This is a semantic countermodel. It makes no claim of a native device that physically replaces matter.

Conversely, once an experiment can choose every addressed turn and observe the tap, any two different retained components can be distinguished by a word of bounded length. Erase any necessary distinction without replacing it elsewhere in the joint state and that word fails. Thus the relation is both sufficient and **forced up to an injective encoding of its classes**, even when the observer sees only one bit. The address relationship to what can be acted on is the crucial content. A bare unlabelled isomorphism class fails by the three-role example.

More generally retain all pairings among all available profile operands and stationary readers. Any internally generated profile has a coefficient description in those operands. For coefficient columns a,b its comparison is $a^tGb$. `other` adds columns, `turn` adds the actor column times this comparison, `produce` gives their sum times this comparison, and `braid` returns the prescribed two columns. Guard replies and Boolean branching factor through the same data. Apply the argument at each step, including storing earlier generated operands for later use. Extra operands can be incorporated by extending the table. If all internal comparisons are directly available, any difference in the table is already a distinguishing query. Thus this larger comparison-closed interface also has an exact relational realization. No inference about a reader omitted from the table is licensed.

## 2. What is supplied

The claims above are relative to F12. F14 distinguishes mechanical, trace, contextual and resource equality. F18 gives the conditional turn, F20 admits the empty trace and composition, and F21–F22 use equality under **permitted** continuations. The [source ledger](LEDGER.md) pins the texts. None forces all ordered turns to be available, selects one to occur or requires a subsequent response. The construction uses arbitrary words to test equivalence. It never asserts that any specific experiment will be performed.

* **A present bit is insufficient.** The full and cut paths agree for all shorter words and eventually split. Self-silence or conservation of a global invariant cannot replace the addressed relation.
* **Addressability is supplied.** Erasing the distinguished orientation of the three-role path loses an observable answer if later commands distinguish the two addresses. Renaming the table *and* the command interface together is harmless. Equation (1) commutes with every simultaneous permutation.
* **Removing actions can discard whole components of the state.** With no turns only the tap matters. With turns only on a single variable target, the fixed-actor theorem below replaces the mutable-bank result. With no tap at all and an otherwise unreported total command menu, every case has the same empty observation. None of these contracts mandates an external source.
* **Additional observations can enlarge the state.** [Phase.obl](native/Phase.obl) compiles the positive three-phase orbit to one class for its internal hit and three for the added stationary entry reader. [PortAlias.obl](native/PortAlias.obl) uses two distinct original port identifiers with equal comparison rows. `line(p0,p1)` exists. Substituting `line(p0,p0)` is rejected as idle. Port incidence or equality of offered identifiers requires that structure as well. Visible failure of a requested guarded hit can reveal a link even off the tap component. For example the empty table and one with only edge 23 both have disconnected endpoints 0,1. A guard on 23 separates them. In the main theorem the native turn is total with an unreported miss. If every commanded hit flag is visible, the whole table is immediately testable and (1) suffices.
* **Other output sorts.** The 32-word language can ask about signed words, profile coordinates, costs, junctions and supplied case columns. Two equal Gram tables alone cannot fix every such output. A stationary reader must be included with its current pairings. Equality of literal embedded vectors can require the linear dependency kernel if the represented span is degenerate. A signed product can retain central data lost by projection. An actual time of occurrence or protected historical lineage is an independent demand. The interpreter's receipts contain more data than the tap protocol discloses.
* **Static evaluation versus physical succession.** Define an erasure that keeps every public port, operand, declared case, continuation control, signed field, denial, cost and trace required by the particular language problem, dropping only an unmentioned material token. Give a lifted evaluator any rule for updating these invisible tokens while preserving the evaluator's public next state. Induction on expressions and then on commands gives identical public answers, even with adaptive choice. The evaluator without tokens is itself a model. This proves non-necessity for the supplied algebra. It does not prove that arbitrary physical devices implement the correct successor. If an action or observation actually uses the token, the erasure hypothesis must be checked again. The incoming-address contract supplies a precise such use for formal strands.

## 3. Minimum repair and acquisition

### 3.1 How much state does one tap force?

Let $m=\binom n2$ and let $c_j$ count connected simple labeled graphs on j vertices, $c_1=1$. Count the component of vertex zero to obtain

$$c_n=2^m-\sum_{j=1}^{n-1}\binom{n-1}{j-1}c_j2^{\binom{n-j}2},\qquad
N_n=1+\sum_{j=2}^n\binom{n-2}{j-2}c_j.$$

The one extra state is disconnectedness. The exposed component is the entire invariant in Section 1. If edge 01 is known present, define $h_j$ by the same component recurrence with leading count $2^{\binom j2-1}$, component size at least two and binomial factor $\binom{j-2}{i-2}$ for component size i. Then $N_n^+=\sum_{j=2}^n\binom{n-2}{j-2}h_j$. This counts initial classes given the positive tap. A later turn can change that tap.

| Roles | All tables | Future classes | Hot classes at entry | Bits for all states |
|---:|---:|---:|---:|---:|
| 2 | 2 | 2 | 1 | 1 |
| 3 | 8 | 6 | 4 | 3 |
| 4 | 64 | 48 | 31 | 6 |
| 5 | 1,024 | 856 | 496 | 10 |
| 6 | 32,768 | 29,862 | 16,093 | 15 |
| 7 | 2,097,152 | 2,007,458 | 1,040,788 | 21 |
| 8 | 268,435,456 | 263,161,844 | 133,871,707 | 28 |

**Exact width for every n.** A fixed-width lossless record of all futures needs m bits. The full table attains the bound. For $n\ge4$ the connected fraction exceeds one half. At four it is $38/64$. Adding each new vertex with any nonempty neighbor set retains connectedness. Thus at every later size the fraction is at least $(38/64)(1-\sum_{j\ge4}2^{-j})>1/2$, by the product inequality. These are finite counts and require no sampling law. Conditioning on one present edge can only increase this fraction, by pairing tables differing in that edge. So the hot entry needs exactly $m-1$ bits. The small cases follow from the table. If the current tap is already provided for free, precisely $m-1$ **additional** bits suffice and are necessary in the worst case. This is total state capacity across whatever carries it. A controller need not duplicate the table already in an accessible plant.

**Circuit price.** For a fixed requested turn, from the full independent binary table, computing the complete next table costs exactly $n-2$ distinct `change` gates with free XOR. Use one product in (1) per other role. Conversely the output differences modulo affine functions contain $n-2$ linearly independent quadratic monomials $G_{ij}G_{ik}$. Independence follows by restricting to the two chosen input bits at a time. With s paid gates any output is affine in the inputs and those s gate outputs after treating their values as new variables, even for cascades. Its dimension modulo affine functions cannot exceed s. This proves the lower bound for all input tables. A hot promise for this particular write would make its row operation linear. Hardware, address selection, storage, tap acquisition and native execution time have different costs.

### 3.2 A restored one-tap acquisition algorithm

The bounded-depth proof can search many paths. When the initial tap is known hot there is a separate deterministic strategy costing at most

$$Q=3(n-2)+\binom{n-2}2=m+n-3$$

scalar reads. It uses at most $8Q+2(n-2)$ turn commands including restoration, with polynomial classical bookkeeping. The information bound $m-1$ gives the optimal leading coefficient $1/2$ in n squared for unrestricted hot tables. The initial hot condition is supplied, with one further read if it is tested. We do not claim the additive gap is optimal. A single query here is a terminal tap after commands. Intermediate hits remain unreported.

1. For each other role i, determine $u_i=(G_{0i},G_{1i})$. A final $i\to0$ drops the hot tap iff both entries are one. Prepending $0\to1$ or $1\to0$ tests the two other nonzero patterns separately. Three failures give zero. Reverse each assay by the reversed word. The nonzero roles enter a queue.
2. Process each queued i against later queue entries j. Change the two tap arms by at most two turns so that i hits 0 and j hits 1. This always works. If i already hits 0, toggle the second arm by the first if necessary. Otherwise first turn 1 into 0 and repeat that test for j. Write primes for this temporary table. Apply $i\to0$ and $j\to1$. The resulting tap is $1+G'_{i1}+G'_{j0}+G_{ij}$. Hence one read determines the desired edge. Reverse the assay.
3. For j still outside, both tap entries vanish. First request $i\to j$. The resulting tap pattern of j is zero or exactly the known nonzero pattern of i according to $G_{ij}$. Use the corresponding pattern test from step 1, read once and reverse. On a hit, perform $i\to j$ again to admit j and append it to the queue. Log this command for final undo. Update its links to processed rows using (1). Links to future rows can be learned later in their current basis.
4. Each processed row learns its connections to every remaining role. Future admissions affect only the admitted column and its symmetric row, with changes on processed rows already known. A pair of non-tap roles is tested at most once. At exhaustion all outside vertices are disconnected from the observed component. Their mutual links are immaterial. Reverse the admission list on the learned table and the actual bank. Every elementary turn is an involution. This restores all grades and reconstructs the initial visible component.

At three roles three hot reads really are necessary in the worst case for terminal assays with restoration. Of the four hot entries, one has the third role isolated and always reads one. The other three are connected. On the four connected three-role graphs exactly one lacks edge 01. Every word permutes these four graphs, so at most one of the three connected hot entries gives a zero per test along the all-one transcript. This is a strict example of a read cost greater than the two-bit representation bound.

The [native learner](native.py) takes the first hot pair of each supplied E/U tuple as its two addresses. Its input after that choice is n, a turn interface and a one-bit tap. These results describe this algorithm applied to these instances, without a claim of optimal identification given a two-bank promise.

| Fixture | Tap in original order | Scalar replies | Logical turns including undo | Prefix turns actually reevaluated for replies |
|---|---|---:|---:|---:|
| E6 | 0,2 | 17 | 76 | 534 |
| U6 | 0,2 | 16 | 66 | 455 |
| E8 | 0,1 | 31 | 142 | 1,838 |
| U8 | 0,1 | 27 | 116 | 1,356 |

Each read launches the pinned interpreter on the accumulated prefix. This is a functional test of the algorithm. It has no continuous physical resident. The last column excludes the separate audit passes, which re-run final restored programs, compare every basis answer, replay the graph version and invert each verdict. For each bank the final active program and its one inverted verdict each execute the logical turn count. The graph program and its inversion each enact that many table updates independently. Per-launch receipts include source digests, audit steps and actual tap replies. The learner does not receive those digests or any full vectors.

### 3.3 Fixed actors give a different exact quotient

Let only a variable X change. Permit $X\gets T_aX$ for a fixed family of actors and always read $B(r,X)$ for fixed r. Form the graph on the reader and actors. At depth d the span of the accessible linear readings is exactly that of the reader and actor rows within graph distance d from r, interpreted as functionals on the target space.

Indeed transvections are self-adjoint for B, so pullback of a reading replaces u by $u+B(u,a)a$. This adds at most one graph layer to its span. Conversely across a hit the difference of a known row and its pullback is the neighboring row. Linearity extends the argument from actual rows to their span. Thus on the full target space the exact class count is two to the rank of that functional span. On a restricted bank take just the realized images. A basis of actual word readings attains the bit price on a full space if these words can be issued and reversed.

With reader grade 16 and the E6, U6, E8, U8 actor sets, the depth counts are respectively $(2,4,8,32,64)$, $(2,16,64)$, $(2,16,128,256)$ and $(2,64,256)$. Native `compile` verifies the terminal counts. [Weak.obl](native/Weak.obl) has 16 targets and two orthogonal planes. The reader plane determines exactly four classes. The second plane remains invisible. This checks that the method actually deletes unused state.

## 4. Next irreducible reduction

**Knowing a distinguishing word exists does not provide a short discovery protocol.** An exact obstruction already arises for a cold tap. Let $k=n-2\ge1$. A bank is either disconnected at the tap or a single unknown path from 0 to 1 through all other roles. Every assay restarts at the same table, and its deadline is k turns. The following is a bound on assays under this specific deadline.

Every successful word must decrease the distance by one at every step. Starting from a unique shortest path, any such step deletes exactly one internal path vertex, the actor, acting on one of its two current path neighbors. To see this, expand a new shortest path back through the changed edge as in Section 1. Only one new edge can have been used, otherwise no strict decrease occurs. The expanded walk has exactly the old shortest length and must be the unique old shortest path. The deleted vertex is forced by the command. The new shortest path remains unique. Conversely deleting an internal vertex this way creates the shortcut and preserves all other required path edges since an old chord would contradict shortest length.

Reverse the deletions. The last removed vertex must be inserted between 0 and 1. Every other insertion is next to the specified surviving target, with at most two choices. One k-turn word can therefore succeed on at most $2^{k-1}$ of the $k!$ labeled paths. This maximum is attained. Use a fixed removal order, have each vertex act on the next one, and the last on 0. Each reverse insertion after the first is beside an internal vertex and has two distinct choices.

On the common all-zero branch, even an adaptive detector must use at least $\lceil k!/2^{k-1}\rceil$ assays. For an upper bound take all permutations of that maximal word. This regular family covers every path equally often by relabeling. Greedy cover needs at most $H_{2^{k-1}}\,k!/2^{k-1}$ words, where $H_s$ is the harmonic sum. Give each newly covered path charge reciprocal to the number newly covered at its step. The charge summed over any one maximal set is at most its harmonic sum, since while r of its paths remain the greedy choice covers at least r new paths. Sum over the regular family and divide by the common multiplicity. So the lower and upper bounds agree in their logarithms up to $O(\log k)$. The greedy construction is finite and can be expensive. The path cover is for detection, without claiming exact identification. For six internal roles the verified lower bound is 23 and the constructed cover has 31.

This leaves a precise algorithmic question of quantitative interest. For *arbitrary* cold inputs with unrestricted word lengths, how many total turn commands and scalar reads suffice to discover a first hit or certify disconnection without an entry path? The shortest-deadline lower bound does not answer that. It is independent of the source question, whose answer already follows from the relational realization and its matching lower bound.

**Foundational conclusion.** A current relation is sufficient only with respect to a specified action and observation law. In the one-tap model we can state the entire required relation, test it, and give its exact width. The law does not force the incoming strand convention, actual occurrence or a material bearer. What continuity means here is preservation of the answer to every remaining permitted question, including which present role each requested update reaches.
