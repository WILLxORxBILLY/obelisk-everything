# Obelisk 04 · When can a controller undo?

**Hidden history · Fourth report**\
[Interactive atlas](atlas/index.html) · [Exact controls](README.md) · [Proof appendix](COMPLETION.md)

Read a fair bit, undo the read, then read it again. A physical inverse restores the initial device. With deterministic emissions the second answer must agree with the first. The observer who kept that answer knows more than at the start. A separately named return command could instead exchange two stored fair bits. This gives independent answers, with four persistent states. A single fair marginal cannot tell these experiments apart.

That distinction survives even if no single probe is repeated. Ask for three pairs, $AB,BC,CA$, with a genuine undo between the two members of each pair. Each pair separately can be perfectly opposite. Requiring all three from the same preparation forces an agreement somewhere. The sharp worst error is $1/3$. Exactly six states achieve it with fair margins. Even a positive semidefinite matrix of the requested sign correlations can miss the obstruction.

## The answer in operational terms

* **Prediction.** When legality must be reported, compare both domains and answers. On unspecified words, agreement wherever both sides speak can fail transitivity. There need be no canonical quotient.
* **Execution.** On a finite tree, first find a single joint law of deterministic responses consistent with physical cancellations. Then minimize the number of states by simultaneously identifying sources and targets of each input. Both steps are exact. They allow actual outcomes to be released and used in choosing the next input.
* **Unlimited time.** The price is the supremum of these finite prices. At fixed preparation support a finite test decides existence and gives a bound from which the exact minimum can be found for finite guarded linear targets. Preparation support counts possible initial points. The machine can visit many more points than that.

The proof starts from [Report 03](../03/REPORT-03.md) at e2b18845. Sections 1–3 specify the interface. Sections 4–9 give sharp controls. Appendix A proves the completion and decision theorems. Throughout, a closed device is classical, draws once at preparation and has one fixed permutation per input. This is an execution question about supplied experiments. It selects no dynamics, weights, hidden actor or clock.

<!-- page -->

## 1. Which histories can share a prediction?

A root fixes the preparation law. A public history contains the inputs and released outcomes, with their order. At each positive history take the specified menu, probability vector for each legal input, continuations on positive branches and any named stop labels. A silent step has one outcome. An external guard may restrict the menu. A blank entry makes no demand.

Call two histories **compatible** if their prescribed labels and branch probabilities agree on common requests, recursively after every common input and common positive outcome. Equivalently no finite continuation through common requests exhibits a disagreement. This follows by taking a shortest disagreement. The conditional probabilities are recovered by dividing successive cylinder probabilities on positive prefixes. Do not divide on a null prefix. If availability itself must be observable, add it as a required label at every node.

**Theorem 04.1 · Domain test.** Compatibility is an equivalence precisely when every connected component of the undirected compatibility graph is a clique. Equivalently there is no triple compatible on two consecutive pairs but incompatible on the endpoints. On that condition the union of the demands of each class gives a deterministic predictive update by input and outcome on the used domain. It is the coarsest such identification of histories. With exact public menus, equality of the resulting partial response trees always gives this quotient.

**Proof.** Reflexivity and symmetry are automatic. The triple condition is transitivity. Two representatives specifying the same input agree on its vector. Each common positive outcome leads to compatible successors by prefixing the distinguishing continuation, hence to the same class under transitivity. An unspecified input imposes no condition on that representative. Conversely any exact predictive record identifies only compatible pairs by induction on continuations. Public availability forces equal menus and inductively equal domains and answers, a transitive relation.

**Smallest failure.** Three roots all answer $r=1$. For $p$ they require respectively $0$, nothing, $1$. The middle root can go on either side. Two records suffice and no greatest compatible identification exists. Mark the blank publicly unavailable and three are required. A symmetric reflexive relation on two points cannot exhibit the failure. In a finite presentation delete directly conflicting pairs, then delete predecessors with conflicting successors to a fixed point. The [independent census](data/census.csv) finds 300 failures among 1,728 three-point presentations with one partial bit and one partial deterministic action.

<!-- page -->

## 2. What a predictive record can actually do

Even through a failure of transitivity, the exact deterministic **observer** minimum is the least number of blocks partitioning actual histories such that each block is pairwise compatible and each used input and released outcome has a unique successor block there. Necessity follows from reading the record before and after an input. Sufficiency follows by assigning these table entries and filling unused entries arbitrarily. This permits different copies of one presentation vertex. For finite budgets, a block identification of all histories exists if it exists on every finite truncation with that budget. There are only finitely many labelled update tables and initial codes. Use a recurring table and the same finite-prefix argument. A fixed-length code for $b$ blocks requires $\lceil\log_2 b\rceil$ bits.

**Control at a specified stage.** A deterministic dispatcher can implement a required command exactly when it is constant on each fibre of its actual inputs at dispatch. With sets of acceptable commands take their common intersection on the fibre, subject to the indicated successor table. For endogenous choices, require this on reachable fibres under one simultaneous selection and consistent updates. This is necessary by single-valuedness and sufficient by tabulation and induction. A slot released after dispatch cannot distinguish those inputs. A probability vector alone supplies no randomizer.

For example, let two hidden actors give the same silent hold law forever. Requiring hold for both can be done blindly. Requiring two distinct private commands, both having the same public effect, cannot be done by that public record. Both specifications induce the same predictive language. Supply the distinguishing actor at dispatch or expose the mandatory choice as a new requirement to test the difference. This is the information boundary for [Blueprint's live controller](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c4efcd5ce3e97d15ea0769f9d176a7630a1e3cf9/new/blueprint-realization/REPORT-02.md). Its receipt capacity problem presupposes the live transitions and execution slots.

A deterministic record serving as the **entire closed machine** must also determine the emitted outcome. For each input the used map of records must be injective across all outcomes, even if a downstream observer remembers them. For paired inverse letters orient both sets of edges in the same direction and require a partial injection. Complete it by matching unused points. This gives an exact test for executing that particular record. With an accessible output tape or a random slot the resource problem changes.

<!-- page -->

## 3. Completion with released outcomes

On the complete reachable predictive span let $D_{ao}$ append input $a$ and outcome $o$ to an unnormalized history. Write $A_a=\sum_o D_{ao}$. By Theorem 03.7 the exact closed tests are finite order of $A_a$ and idempotence of every selector $A_a^{-1}D_{ao}$. A missing call filled with zero can fake a singular action. A finite-order extension may exist even when the displayed table has a sink.

**Theorems 04.2–04.4.** Minimize rank over consistent total extensions passing those identities and every declared inverse equation. For finite trees one can avoid guessing any extension. Assign an answer at each reduced input prefix and next letter, preserving all legal alternatives for the same initial point. Solve the joint cylinder equations for a mixture of assignments. Then color the resulting vertices with as few states as possible, imposing equality of source colors iff equality of target colors for edges of a common oriented generator. This last test preserves every physical collision in both directions. Appendix A proves the minimum and its extension to infinite time.

**Theorem 04.5.** For at most $k$ preparation atoms, carry *all* simultaneous demands on subsets of those atoms surviving earlier outcomes. One output vector must serve all demands at a tuple location. Its entries must split every demanded subset in the correct proportions. Balanced edge counts between these locations decide finite realizability without guessing the device size. Integration's [partial profiles](https://github.com/WILLxORxBILLY/obelisk-everything/blob/315d99d7aec1baf423cf321003d3679e71bca5bf/new/integration/report-03/01-partial.md) supply the deterministic terminal comparison. Repeated releases require the same initial atoms to survive consistently across different possible commands.

For instance a fair first bit followed by perpetual agreement or alternation needs two states. The ordered pairs of initial states have orbits of size one or two respectively. Multiplying the latter by two overcounts the physical states. Overwriting by zero forever fails because some power must restore the initial bit. A fresh fair answer forever fails because the number of distinct transcripts grows without bound. The [six ledger cases](data/ledgers.json) also compare a callable undo with two incompatible specifications of the next read.

<!-- page -->

## 4. The fourth state and the price of refusal

Take two live starts with public phase zero and marks zero and one. The same advance toggles phase, retaining a private bit. In phase one both marks are zero and no further advance is promised. These are three predictive classes. The two distinct live supports must have disjoint images by injectivity. Public phase separates both images from both live supports. Four points suffice by two swaps. This recovers the pure example in [Blueprint](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c4efcd5ce3e97d15ea0769f9d176a7630a1e3cf9/new/blueprint-realization/LIFT.md) even allowing random preparation. Erase phase but keep both sink marks and three points suffice, using the live zero and one extra zero as targets. Their necessity follows from the two zero targets and the live one. Omit all sink demands and two suffice.

![The two backward arrows on the right are a physical completion. Their use requires separate authority.](atlas/01.png)

**Refusal changes the theorem.** Let repeated calls instead refuse and keep the public sink forever. With the two live starts, phase and mark at every prefix, the exact price through $H$ calls is $2(H+1)$. Images at equal depths are distinct. At unequal depths cancel the smaller power in any proposed collision. A live point would equal a sink. Two disjoint cycles of length $H+1$ attain the bound. No finite size works forever.

If a silent actual undo is available from both sinks and restores all original tests including their domains, equal successor predictions imply equal predecessors by prefixing undo. Just having a permutation gives no such legal continuation. For a random preparation even physical cancellation leaves the observer conditioned on the released outcome. The undo restores the point, with no general restoration of the prior.

<!-- page -->

## 5. A sharp obstruction with no repeated probe

**Theorem 04.6 · Odd rings.** Let $m\ge3$ be odd. Choose any neighboring pair of probes on a ring. From one preparation read the first, perform its silent physical inverse, then read the second. Require fair margins and the same probability $e$ of equal bits on each edge. The least worst pair total variation error is
$$\max(0,1/m-e).$$
At $e=1/m$ the exact closed minimum is $2m$.

**Proof.** Each initial atom assigns a bit at every probe since each second read starts at that same atom. Any cyclic binary string has an even number of flips, hence at least one equal edge. The sum of equality probabilities is at least one. This event alone bounds worst TV. Choose the equal edge uniformly and its bit fairly, then alternate elsewhere. Identity actions reading this stored string give equality $1/m$. Mixing with the two constant strings realizes every larger $e$. Below threshold the symmetric pair tables differ in TV by exactly the change in equality. At threshold every supported string has exactly one equal edge. Fair margins give mass $1/(2m)$ to each of 00 and 11 at each such edge. Each event fixes the entire string. All $2m$ atoms are necessary.

![For three probes at e = 1/4 the requested Gram passes but the pair tables cannot coexist.](atlas/02.png)

For three, the sign Gram has off-diagonal $c=2e-1$ and eigenvalues $1+2c,1-c,1-c$. At $e=1/4$ these are $0,3/2,3/2$. At $e=1/2$ four even-parity strings suffice and four pair outcomes force four states. At $e=1$ two suffice. Remove the inverse equation and a separately named bit toggle between identity probes achieves perfect opposition with two. These are classical joint-law tests.

<!-- page -->

## 6. A clock with missing dates

**Theorem 04.7 · Delayed echo.** Read a fair bit, undo, wait $t$ steps by a fixed silent permutation $W$, then read the bit again. For a nonempty set $S$ of permitted positive delays, independent fair pairs are feasible in finite size iff some integer $p\ge2$ has no multiple in $S$. The order of $W$ proves necessity. Rotate a tape of $p$ independent fair bits for sufficiency. For an ultimately periodic menu this means the zero residue is eventually absent modulo its period. Take a large enough multiple of that period. If no $p$ works, worst TV from independence is at least $1/2$ by recurrence and exactly $1/2$ by constant fair reuse. A separate exchange of two stored bits in place of undo works at every delay in four states, minimal by pair support.

**Any two dates.** Permit waits also before the first read. Among $L$ dates require fair independent answers at every distinct pair. The constant and the $L$ signs are orthonormal functions on the initial atoms. Thus both support and size are at least $L+1$. For $L=2^b-1\ge3$ use a uniform element of the field of size $2^b$. Multiply by a primitive element per tick and read one nonzero binary linear form. Its orbit visits all nonzero forms since multiplying by a nonzero field difference is bijective. Distinct forms are independent. The bound is attained on consecutive dates.

![Eight states attain seven dates. This particular register echoes at delay seven.](atlas/03.png)

With first date fixed at zero and delays $1$ through $H$, [exact search](data/plans.json) gives $4,4,6$ for $H=1,2,3$. Only two bits are released in any run. Conditioning the second choice on the first bit preserves the pairwise prescriptions by the cylinder rule. An external date supplied to the device would change the bounds.

<!-- page -->

### 6.1. Equality forces a uniform clock

**Theorem 04.7b · Fixed first date.** With the first read fixed at zero and demands at delays $1,\ldots,H$ for $H\ge1$, even an arbitrarily biased preparation needs $N\ge H+2$ physical states. At equality the initial law must be uniform on every point and all distinct dates from zero through $H$ give independent pairs. Equivalently the endpoint is feasible iff there is a square sign matrix with a constant first column and the other columns consecutive translates by one row permutation, all columns orthogonal.

**Proof.** Put $f_i=f\circ W^i$ for the sign read after waiting, with negative indices used only algebraically. Write $w$ for the initial law. We know $w f_i=0$ for $0\le i\le H$ and $w(f_0f_i)=0$ for $1\le i\le H$. In a dependence among $1,f_0,\ldots,f_H$ translate back by the first index having nonzero sign coefficient. Multiply by $f_0$ and average with $w$. Only that first coefficient survives. This proves independence on the whole device.

At equality these columns form a basis. Thus $w$ is rational by its uniquely specified values. Push $w$ back one step to $v$. Both laws annihilate $f_1,\ldots,f_H$. Their difference also kills the constant, so belongs to a line spanned by the signed row $w f_0$ (entrywise here). Hence
$$v(x)=w(x)(1+c f_0(x))$$
for rational $c$. Both signs occur. Nonnegativity gives $|c|\le1$, with equality impossible since a permutation preserves support size. The positive support is therefore invariant. Multiply around one occupied cycle with $a$ pluses and $b$ minuses. Then $(1+c)^a(1-c)^b=1$. This polynomial after subtracting one has leading coefficient $\pm1$, so a rational root is integral. Thus $c=0$.

Stationarity gives every pair by translation. The square sign matrix weighted on rows by $\sqrt{w(x)}$ is orthogonal, hence every row has norm one, giving $w(x)=1/N$. Conversely use the uniform law on the indicated matrix. The four joint cells now force $4\mid N$. In particular five states fail at $H=3$. Six work with waits $(0)(1\,3\,4\,2\,5)$, read bits 001110 in index order, and uniform start on 0 through 3. The field construction attains equality for $H=2^b-2$. [Exact enumeration](data/endpoint.csv) checks every cycle type and sign map through nine states.

<!-- page -->

## 7. One repeated command, two exact tests

**Theorem 04.8 · Full transcript at arbitrary lengths.** Fix one root and one repeated letter with an indefinitely defined outcome process of law $\mu$. Group all purely periodic infinite output strings into rotation orbits $C$. Let $\ell_C$ be the least period and $b_C=\mu(C)$. At budget $N\ge1$ the least worst TV over prefix lengths is exactly
$$1-\max\left\{\sum_{C\in J}b_C:\ \sum_{C\in J}\ell_C\le N\right\}.$$
Arbitrarily long transcript requests suffice, since shorter ones follow by marginalization. The optimum also bounds any randomized stopping policy on this stream.

**Proof.** Each permutation cycle produces a rotation orbit, possibly of shorter period dividing the cycle length. There are finitely many candidates with period at most $N$. For a given device take the event of a prefix belonging to its possible streams. The events decrease to that finite set of streams and have device probability one. Continuity from above proves the bound. Conversely give each chosen orbit its own cycle, preparing each phase with the requested atom mass. Place the unused probability on any included point. This preserves at least the covered mass on every prefix and after any common stopping rule. For zero coverage an arbitrary constant suffices.

Thus the exact price is the size of the shift closure of the positive strings if finitely many purely periodic atoms carry all mass, infinity otherwise. An ultimately periodic transient need not be realizable. For example a fair first bit then zeros has best TV $1/2$ at **every** finite size.

**One terminal output only.** For silent waits and one named read at a permitted date, with finite alphabets and finitely many request names and roots, the exact criterion is different. There must be one $p>0$ such that dates congruent modulo $p$ agree for each root and common request. Necessity uses the order of the wait permutation. For sufficiency prepare a table with one sample for each residue and name using any joint coupling of the prescribed marginal laws. Increment the residue cyclically. Return the table entry deterministically. Joint requests must be specified as such. No terminal sample is consumed en route. This construction makes no assertion about multiple reads from that table.

<!-- page -->

## 8. A pulse, a witness and an intervention

Read $K$, choose $a$, then apply
$$ (U,V)\mapsto(V,U\oplus V),\qquad K\mapsto K\oplus aU\oplus e.$$
Fresh independent errors have probability $q\le1/2$, $\rho=1-2q$. For point starts and all open inputs, a single terminal sign pulls back to $\rho^t$ times the character of $K_0$ XOR the selected rotor bits. Including mass, ranks through dates 0, 1, 2 are $2,3,5$ for $\rho>0$. All four products with initial $K$ occur by date two. Releasing every sign gives $2,4,8$ by the two noisy XOR differences on successive pulses. At full refresh both ranks stay two including date zero.

Even the partial menu of long holds defeats closed simulation when $q>0$. From fixed $K_0$ there are $2^t$ transcripts and every infinite string has mass zero. Theorem 04.8 gives worst TV one. For a terminal sign alone the expectation from that start is $\pm\rho^t$. Infinitely many dates defeat finite size for $0<\rho<1$. At full refresh all positive dates require just two states. Adding date zero to **all** positive dates makes recurrence impossible.

![Uniform start and q = 1/8. Pulse on a one. The final evidence is a one at date six.](atlas/04.png)

The observer pays separately. Under the full action menu with supplied time and uniform start, [Report 03 §9](../03/REPORT-03.md) gives 300 predictions just after six dispatches for interior noise, hence nine bits. The displayed feedback policy is one choice from that menu. For a supplied column transition $M$ and law $p$, the reverse kernel on positive mass is $\operatorname{diag}(p)M^T\operatorname{diag}(Mp)^{-1}$ by the joint law. Smoothing applies it to later evidence. The physical intervention changed $M$ before the evidence arrived.

<!-- page -->

## 9. Repair can rule out closed execution

In the [faulty actuator witness](../03/FAULTS.md) rotate $a=(U,V)$ as above. At each attempt independently advance phase $i$ modulo twelve with probability $2\sqrt3-3$, otherwise hold. $K=0$ precisely at phase zero. For $\theta=5\pi/6$ use
$$P_\pm(a,i)=1/48\ \pm\ (-1)^V(\cos i\theta+\sin(i\theta)/\sqrt3)/96.$$
Phase-zero contrast carries the factor $f_t=(2-\sqrt3)^t[1,0,-1,-1,0,1]_{t\bmod6}$ by convolution. The joint stop $(U_t,K_t)$ samples the initial $V$ character only at $1\bmod3$, where this factor vanishes. Both roots always give the product of a fair bit and the sign with $P(K=0)=1/12$. Four stored outcomes are necessary and sufficient. An expressly free terminal sampler would need only one persistent state.

Add $(V_t,K_t)$ at infinitely many multiples of three. Summing the two pasts per gate cell gives TV $|f_t|/12$ between roots, strictly decreasing there. The terminal criterion rules out **every** finite closed size. The additional measurement that recovers a lost direction at zero also exposes decay if repeated on this calendar.

![Left, the exposed factor divided by its decay. Right, the signed chart on a different, retained-actor law.](atlas/05.png)

On the [original restored mark](../native/Return.obl) instead prepare $(Y,K)=00,01$ with weights $2,1$. Emit $Y$ and update $Y\leftarrow Y\oplus K$. The constant-zero stream and the alternating orbit cost $1+2=3$ states by Theorem 04.8. One or two states give best TV $1/3$. Reuse gives mark-one probability $1/3$ on odd uses and zero on even uses. Redrawing $K$ each time gives $(1-3^{-t})/2$ and worst full-stream TV one at any finite closed size.

<!-- page -->

## 10. Which defect, under whose clock?

For a supplied current record $R$ and sign $X$ put $m=E[X\mid R]$, $d=|EX|$, $U=E(1-m^2)$. With $P$ the conditional projection, $T$ sign multiplication and $B=PT(I-P)$, the December compression defect $BB^*$ multiplies record functions by $1-m^2$. Expand $PT^2P-(PTP)^2$ to see this. At the restored constant record with the two-to-one actor weights the signed mean is $1/3$ and the defect $8/9$. The comparison plane has rotation cosine $1/3$. A quarter turn would require zero mean.

In the [proved scalar chart](../REPORT-01.md), radius and height are $\sqrt{d^2+U},1-d$, or on the fold $\sqrt U,d$. Indeed $1-d^2-U=\operatorname{Var}m\ge0$. The atlas plots discrete dates on one meridian. For a single future sign query the centered response on initial points is instead $E[X_t\mid X_{\rm start}]-EX_t$, where $X_{\rm start}$ denotes the entire initial point. Its squared weighted norm is the only possible nonzero eigenvalue of the response outer product. A stack uses the specified rows and metric as in [Report 03 §2](../03/REPORT-03.md). Null-weight directions have no norm in that probability space. Exact legal demands can still distinguish them.

**Clock check.** In [entropy's occupation calculation](https://github.com/WILLxORxBILLY/obelisk-everything/blob/84f5a069c46dd56edf8d94d15da888ab0fc5a054/new/entropy-geometric-frontier-20261228/clocks/README.md) the row law is $bK/(bK\mathbf1)$, where $b$ is the start law and $K_{ij}$ expected total credit at record $j$ given start $i$. Neither one released sign nor a count of attempts specifies these credits. Its scalar crossing $64U=3r^4$ need not give a literal compression. With the constant unit vector $e$ and $U>0$, attaining off-diagonal $\sqrt U$ with a hidden unit vector forces $(I-P)Te/\sqrt U$ by equality in Cauchy–Schwarz. Its diagonal is $-E[m(1-m^2)]/U$. Matching $-EX$ needs the defect-weighted mean to agree too. This fails in the cited uniform-name section. No geometric coincidence supplies a reversible action.

<!-- page -->

## 11. What the checks establish

The [F21 continuation query](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F21/text.md) and [December defect](../../../recovery-20261228/reports/Codex-verbatim-load-bearing-excerpts.md#L245) fix the historical comparison. [Integration's stochastic realization](https://github.com/WILLxORxBILLY/obelisk-everything/blob/dbb591059736ef0b4bbbfcfa6093f62923e438c3/new/integration/report-02/01-representation.md) allows positive stochastic updates. Its [later conditioning test](https://github.com/WILLxORxBILLY/obelisk-everything/blob/315d99d7aec1baf423cf321003d3679e71bca5bf/new/integration/report-03/02-conditioned.md) specifies terminal ratios. Here outcomes released on the way constrain which of the *same* initial points can answer the next letter. The cost is different. [Blueprint's cyclic certificates](https://github.com/WILLxORxBILLY/obelisk-everything/blob/200cf220435f8e4641f439ae87942f13fa836682/new/blueprint-cyclic/CERTIFICATES.md) address already identified live blocks. Our completion problem can begin before those blocks exist.

Occurrence count, support, parity and conditional Force on legal zero-weight occurrences are separate specifications. Probabilities alone cannot recover them. For example one positive witness on the yes side and an additional weight-zero no witness have the same probability as the positive witness alone. A requirement to distinguish them must enter as labels, separate roots or an explicitly supplied interface. Likewise two separate stop laws do not specify a trial join.

**Evidence.** The general proofs are mathematical. [Lean](proof/Partial.lean) checks nine lemmas including the overlap failure, inverse implications, odd-cycle obstruction and branch induction. Three [native models](native/Doors.obl) give 23 checked claims in adapted certificates. The archived raw certification lacks StandardComplexity. The replay retains its failure and deletes only that import in the checked copies. [Python](plans.py) solves ten finite script problems with rational weights and verifies each constructed machine. [Rust](checks/independent.rs) independently checks the small presentation census, sign assignments, delayed clocks and four-atom controls. These checks do not formalize the general transport or compactness arguments.

**Remaining question.** Can the regular guarded target itself yield a computable preparation support cutoff for every finitely realizable released language? The survivor construction settles any specified support bound. Neither terminal ranks alone nor the number of random answers per run supplies that cutoff. The next test is to bound the simultaneous subsets required across alternative commands, or construct a family excluding such a reduction. No unrestricted termination claim is used below.
