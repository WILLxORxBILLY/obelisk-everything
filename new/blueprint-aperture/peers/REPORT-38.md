# 38 · Which cut did the reader acquire?

[Explore two histories](witness/index.html) · [Six plates](witness/evidence/plates.pdf) · [Dependencies and all 32 words](witness/ATLAS.md) · [Replay](witness/verify.sh) · [Release receipts](releases/README.md)

**The ten scalar readings solve the geometry exactly. They leave no redundant equation with which to test their own origin.** Consider the very first delivery. A genuine turn at 26, a turn at an equal shadow with the tap also moved, and a preloaded answer without a turn can each show 417 and the same private packet. Even a reader that checks all ten positions and then successfully predicts the next reading can be wrong about what it measured.

There is a constructive resolution for a specified acquisition interface. Two extra controlled input patterns through the same unknown row distinguish every required cut and tick in the five-tick experiment. One reversible program reads those measurements, touches the bank, releases a private answer and an address receipt, reconstructs the launch, makes a fresh prediction and runs backwards. Redirecting the data separately from those patterns makes this very program accept a different launch. The price of excluding this pair is an actual constraint on the common route or a new observation that separates the two routes. More algebra on the returned bytes cannot help.

The result below reduces the problem to **simultaneous** tests on one experiment. It gives an exact reversible size formula in a bounded case, explicit countermodels when those tests disagree, and a sharp solution to the rank 20 versus 22 question of [Report 37](REPORT-37.md). The resource minima in the different interfaces have different units.

## 1 · One theorem for acquisition, geometry, reuse and undo

### Contract

Specify the admissible joint trials. Each retains its actual installation, selected elementary frame if relevant, preparation, data, commitments, private replies, and all allowed failures. A live attempt may produce a letter at the recipient or no delivery ($\epsilon$). A delivered zero is a letter. Only include a close, time, identity, initialization hint or proof channel when supplied. Include halted, pending and bypass trials. The possible trials may be correlated. In particular a shared variable is sampled and represented once.

Fix one initial view and policy per observable preparation, with any available randomness treated as part of the information budget. Choices, addressing, stopping and disclosure can use the whole prior **available** history. Hidden branch-specific choices do not select a receiver program. Specify at every required cut a common answer, possibly refusal, on each trial. Include the intended semantics, geometry, required permissions, tests, continuations, joint compositions and inverse queries. Split prefixes into separate trials when earlier histories matter. Use a distinct value for pending if it must be observable. If only safe acceptance is required distinguish required successes from forbidden ones, leaving optional cases free. Specify which measurements are required after any restoration.

For geometric fidelity specify a point or equivalence class and its metric. Include a common coordinate convention or require a simultaneous embedding of all attained points. A claim about recovery after decoding and a claim about the unprocessed physical distance are different specifications. The statement concerns exact classical answers. For a finite reversible test use a finite presentation containing all required distinctions and a fixed budget, including accessible scratch. No such presentation follows from checking every finite prefix separately.

### Theorem · typed causal realization

For the specified plant and experiment the following tests together are necessary and sufficient for a sound, complete, geometrically faithful expression with the specified reuse, undo and service guarantees.

1. **Acquisition.** Start every pair of eligible trials with the same available initial information. Advance either by hidden moves, or both by equal delivered letters, respecting the same available decisions. At each required cut no reachable pair conflicts on a required answer. For acceptance, no required good is paired with a forbidden bad. Test every required jointly attained view, including that of a new recipient after projection. Keep physical histories consistent throughout.
2. **Geometry.** The recovered coordinates must realize the requested geometry on this same support, including overlaps between installations. For labelled decoded points use their specified metric. For raw physical Euclidean coordinates demand a simultaneous Gram realization as below. For linear collectors the cross-installation test below decides both identifiability and consistency before constructing a decoder.
3. **Execution.** On one set of initialized physical copies choose common decoders and hidden-closed supports obeying the tests above. For each visible command the permitted physical input/output graph defined below must admit a perfect matching on these same copies. Simultaneously satisfy any shared command, involution, placement, geometry and inverse constraints. This is the exact finite test for freely programmable permutations. For prescribed reversible gates replace unrestricted matchings by matchings in their generated action with the stated layout, routing, step and scratch bounds. Include a realizable preparation, readout and issuer wherever they are part of the machine.
4. **Progress, if promised.** In the resulting actual closed system no unpaid terminal and no infinite unpaid path may be reachable from a pending obligation. Apply this separately to each demanded activation, delivery, reuse or return. A fairness restriction changes the set of complete runs and must be disclosed.

The tests are nested. A realizing circuit already entails the relevant separation. They allow failure to be located before circuit search. Existential choice of an available installation or strategy means one choice for the entire test. Unknown installations all stay in the population.

**Proof.** Erase hidden moves from a physical prefix. Induction on paired paths gives equal delivered words. Conversely interleave the two hidden stretches before each next common letter, then any trailing silent moves. This constructs every equal-view pair. A causal command rule with the same prior information makes the same choices on both sides by induction. Thus a conflict is fatal even for adaptive readers. Without a conflict the full prefix, or the hidden closure of its consistent histories updated on each letter, determines every required answer at its cut. Reject unattained words when a certificate must have support. This gives a semantic decoder, with no storage bound or permission to enact it. The same argument works for a projection by synchronizing on its actual delivered symbols. An end inferred from the absence of a next symbol would add an observation.

For geometry a candidate map must agree on each common view and give all required distances. Conversely such a map on the attained views supplies those answers. For a finite Euclidean distance demand $d$, choose a base point $o$ and form $K_{ij}=(d_{io}^2+d_{jo}^2-d_{ij}^2)/2$. For symmetric nonnegative distances of zero diagonal, a positive semidefinite $K$ of rank at most $r$ is necessary and sufficient for unconstrained coordinates in $\mathbb R^r$, by taking inner products and factoring $K$. Duplicate observations must coincide. With fixed coordinates or a prescribed alphabet the actual coordinates must solve those same equations. A decoder assigning distances does not make a bitwise metric into this Gram matrix.

For execution, enumerate supports of pairs (concrete configuration, physical representation), closed under silent changes that leave that representation alone. Include preparations determined by the actual loader and initial view. Require all answers on a representation to agree. With local operands use joint supports over distinct variables, retaining aliasing and permitted exchanges. An edge $u\to v$ on physical tuples is allowed for a letter only if every prescribed forward row represented at $u$ lands in support at $v$ and every demanded inverse row at $v$ returns into support at $u$. A hidden choice of actual row cannot change the selected edge. Test untouched positions and retained evidence too. Include unused tuples so that total physical permutations have a domain. A physical solution induces these supports and the matchings by tracing executions in both directions. Conversely choose the common supports and matchings. Induction on every actual forward or inverse step keeps each concrete tuple related to its implementation. All joint substitutions specified by the contract are therefore safe. For independent arbitrary substitutions include their entire product. Taking this product without permission can falsely reject a correlated implementation. For example if only $(0,0),(1,1)$ can meet, an empty local message suffices for equality. Admit $(0,1)$ and that answer fails. If the task also returns the operands, account for their representations.

For a fixed finite register and finite reversible instruction set, enumerate the action on physical tuples from identity by extending allowed words, retaining placements and any finite control and cost constraints. Intersect with the permitted edges and shared requirements. This is an effective test even when prohibitively large. The same choice must carry the initialization and decoder obligations or pay for those interfaces externally. This step prevents an abstract permutation being counted as a native executor. For partial services put legality and refusal into the rows and require physical completion only to the extent specified. [Report 37 §3](REPORT-37.md) gives the equivalent unary multiplicity flow and a Lean matching lemma. Finally a maximal unpaid run is precisely a finite unpaid termination or infinite avoidance, for the stated unrestricted path semantics. In a finite presentation check unpaid terminals and cycles. This proves both directions. □

A concrete source of a failed pair is a dormant installation with the same prepared ports and every enabled turn of a live one. F20 admits the empty trace. Allow an unpaid stop, or silent repetition if stops are excluded. A simulated delivery can even match an entire successful transcript when bypass is permitted. A progress condition alone would still leave the shadow wiring.

### Computing the missing evidence

For route $\alpha$ let $r=A_\alpha x+b_\alpha$ be the emitted scalars and $G_\alpha x+c_\alpha$ the required coordinates. Fix all other observations, including any independently accessible type. For every pair of compatible routes with the same marks solve
\[
 [A_\alpha,-A_\beta](x,y)=b_\beta-b_\alpha .
\]
Restrict to actually feasible pairs. Every solution must give equal required answers, including the desired provenance verdict. On full affine spaces a nonempty solution set passes its linear target test iff one solution passes and $[G_\alpha,-G_\beta]$ kills the kernel, equivalently its rows lie in the displayed row span. Subtract solutions for necessity and add any kernel vector for sufficiency. On bounded supports only the attained differences count. The diagonal case is ordinary observability. The off-diagonal case is the missing condition when two individually invertible collectors disagree. [Typed.charts](witness/Typed.lean) proves the general common-decoder equivalence.

For fixed delivered evidence, connect two available physical types if a conflicting synchronized pair has those types. A loop makes repair from that type impossible. Otherwise the **exact** minimum number of context-independent extra symbols, when any function of the type is available, is the chromatic number. Every conflict needs unequal marks, and any proper colouring separates all of them. With a menu of fixed tests the exact price is the minimum cost of covering all conflicting pairs by tests giving different answers. This assumes simultaneous noninterfering tests. If a test changes the worlds, rebuild the product. For adaptive access branch on the delivered answers and use one action per attainable information state. For one isolated pair a binary difference suffices exactly when an available test separates it. There is no universal positive minimum independent of which observation channels can actually be built.


## 2 · An exact reversible price without assuming a clock

Here is a class where the execution test of §1 has a closed solution. A nonempty set $W\subseteq\Sigma^n$ of typed delivered words has required answers $f(w)$. They may contain a reusable geometric state, verdict, or an entire prescribed residual behaviour. At **every** cut through $n$ deliveries reject all other words, including every shorter word. Arbitrary substitutions are possible. Supply a hard bound of $n$ on forward deliveries, one blank, one programmable permutation per letter, and undo by the inverse of the actual letter. No depth, clock, end marker or separate input history is given to the decoder. The inverse letter, if subsequently requested, is itself information. There is no requirement to accept a mixed forward and backward command language unless specified separately.

**Exact formula.** For each live prefix $u$ take its nonempty residual partial map $r_u(t)=f(ut)$ on completing suffixes. Form the layered graph of distinct maps. Edges $C\xrightarrow{a}T$ extend valid prefixes. Write
\[
 m(\mathrm{root})=1,\qquad m(T)=\max_a\sum_{C\xrightarrow{a}T}m(C).
\]
The minimum number of physical states is $\sum_C m(C)$.

**Proof.** A distinguishing suffix separates live prefixes with different residual maps at the same depth. A completion of the later prefix separates different depths because applied to the earlier it stops short. So the sets of physical states reached by distinct classes are disjoint. For any one letter all predecessor states entering a class must have distinct images. Induction gives the lower bound, even for correlated valid words since the off-language trials require refusal.

Make exactly the indicated copies. For each letter independently inject all incoming blocks at a class into its copies, possible by the maximum. A letter now defines a partial injection, every edge rising one level. Its components are finite paths. Join each end to its own beginning, including isolated vertices. These are permutations. No added edge rises. From depth zero, reaching depth $n$ in at most $n$ letters therefore requires only original edges, hence a genuine word. Decode only depth $n$. Inverse letters exactly restore copies. This proves attainment. Distinct stage labels even make each letter an involution when its edges occur in only one layer. □

Three valid words $00\mapsto0,\ 10\mapsto0,\ 11\mapsto1$ have five live classes but need six states. The final answer zero receives two distinct predecessors under the same letter. A width based solely on the quotient can underestimate the inverse. [prefix.py](witness/prefix.py) constructs the machines and independently rules out all smaller ones for all 80 nonempty binary partial tasks at length two. [Lean](witness/Typed.lean) proves the suffix separation, injection and depth bounds. The counting and path closure proof is written here.

With unbounded invalid deliveries and only finite permutations, iterate the permutation of a whole valid word until another, overlong power has its same state from blank. Exact permanent refusal then fails. No computational speedup removes the bound. Conversely, if the input order is externally guaranteed and shorter cuts never queried, this lower bound need not hold. Actual images undo with their command. A fresh anonymous inverse must satisfy the inverse rows in §1.

### A common instance with Origin 43

Take the ten independent seven-valued readings proved below. In fixed order with position-typed letters, every prefix is distinct and
\[
 \sum_{j=0}^{10}7^j=329\,554\,457
\]
states suffice and are necessary, **29 bits**, including prefix control. With actual fold commitments $F$ and arbitrary within-batch order, let $n_i=(3,2,3,2)$ and $k_i$ count earlier taps. Now letters are $F$ or a named tap and its value. The 14-delivery cap is explicit. The exact prices, for $b$ independent possibilities per reading, are

| Required return information | Minimum states | $b=1$ | $b=7$ |
|---|---|---:|---:|
| Supplied inverse letters, final geometry | $1+\sum_i b^{k_i}(1+b)^{n_i}$ | 25 | 377,574,913 |
| Also recover the complete order internally | $1+\sum_i b^{k_i}(\prod_{q<i}n_q!)\sum_{j=0}^{n_i}(n_i)_j b^j$ | 599 | 47,381,453,681 |

Here $(n)_j$ counts ordered selections without replacement. After a fold, earlier values and the partial function assigning current values to occupied taps determine all continuations. Different domains allow different suffixes. Different values give distinct final geometry on a common completion. Each labelled incoming edge has a unique predecessor class by deleting that letter's entry or undoing the boundary fold. Thus $m=1$ throughout. If the complete order must also be available, every live prefix separates by completion and the second count is the full tree. Counting the word binds the value to its tap. The inverse-command cost cannot silently be transferred between these rows. The second row concerns memory for returning the word or choosing the actual previous letter, with direction and commanded stopping separate.

[Origin 43](witness/peer/Origin43.md) obtained the control counts 25 and 599, and 144 full orders on a stationary input. We recover these at $b=1$ and extend to the full geometry at **29 versus 36 bits**. The checker also tests every word through 14 letters at $b=1$ by joint dynamic programming. Origin's stationary uniform table requires one shutter distinction between ready-to-fold and ready-to-read at unchanged visible mass and occupancy. Coupling fold and first capture can remove it. An actual shutter reports commitment only if the opening and fold cannot be separated. Nothing here starts the shutter.

## 3 · The six-bin experiment

Use [PairFold-6-v1](witness/peer/PEERS.md), cuts 0 through 4, and known **both** initial folded margins. Subtract a compatible evolving reference. Split each off-diagonal mass equally between its two ordered representatives. The ordered deviation $Y$ has zero one-coordinate margins. Its symmetric interior double prefix $H$ has zero diagonal at launch since the maximum's prefix is the diagonal. Conversely $Y=DHD^\top$ with consecutive difference columns $D_i=e_i-e_{i+1}$. This gives exactly ten free coordinates near a strictly positive reference. The comparison is of exact mass profiles. A draw of a single walker does not supply a profile.

In one committed tick attempt one of the four unit moves equally, holding at blocked ends. The reflecting Laplacian $L=-DD^\top$ satisfies $LD=D(A-2I)$ for five-path adjacency $A$. Substitution into $Y+(LY+YL)/4$ gives
\[
 TH=(AH+HA)/4 .
\]
Later diagonals are retained. At tick $t$ measure $y_{ti}=(T^tH)_{ii}$ at the stationary left three cuts in batches $012,01,012,01$. Write $h$ for the upper off-diagonal coordinates in order $01,02,03,04,12,13,14,23,24,34$. For $z_{ti}=4^t y_{ti}/2$ the integer matrix $M$ maps $h$ to $z$. Equivalently the interchange convention uses $X=2h$ and $4^t y_{ti}=(MX)_{ti}$. Neither division may be dropped.

**Explicit reconstruction.** For $z=(a,b,c,d,e,f,g,h_*,j,k)$,
\[
 h=(a,d,f-2a-3b,j-d-4e,b-a,e-2d,
 4a+3b-3c-3f+g,a-b+c,4d-j+k/4,-3a+2f-g+h_*/3).
\]
[Lean](witness/fold/Fold.lean) proves both directions by unfolding the stencil over the rationals. [The full 36-cell walk](witness/fold/check.py) and [the difference lift](witness/experiment.py) agree independently. The determinant is $-12$. The all-sensor ranks through successive ticks are $4,7,9,10$. Three stationary left sensors are sufficient by tick four. No two achieve that deadline, and the left two suffice by five. See the [stationary two-tap classification](witness/peer/Two.md). Ten scalar linear observations are necessary even adaptively on the open fibre, by following zero answers and scaling a common null direction. [Full proofs and deletion tests](witness/fold/README.md).

**Geometry of the actual expression.** Let $B_0$ have columns $\mathrm{vec}(DE^{ij}D^\top)$ for the symmetric pair units. The ordered mass metric on normalized packets is exactly
\[
 \|\Delta Y\|_F^2=\Delta z^\top M^{-\top}B_0^\top B_0 M^{-1}\Delta z .
\]
The matrix is positive definite since mixed differences recover $H$. [data.json](witness/data.json) supplies it over exact fractions. For prefix-sheet geometry replace $B_0^\top B_0$ by $2I$. For example $e_{01}$ and $e_{04}$ have equal coefficient length, while their measured columns have different lengths. The raw packet norm distorts that geometry. Decode the residue chart below before using either metric. For freely varying rationals no finite bit register recovers all launches.

**Honest finite population.** Choose $h\in\{-3,\ldots,3\}^{10}$. Add the ordered perturbation to a constant table of 13 per entry, then divide by 468. Each entry changes by at most 12 before division. The reference is stationary, the margins agree and scaling is public. Undo that common scale before normalization. Modulo seven $M$ is invertible. All $7^{10}$ packets occur. Centering each decoded coefficient is exact on this population. Given the chart, the launch coordinates can supply every specified future deterministic walk reading at known age. Age and historical provenance are additional targets. The physical word in §5 explicitly computes a new one.

**What extra readings buy.** For exact rationals, using only additional fixed left-three readings, two extras detect one scalar alteration or repair a marked erasure. Four correct one unmarked alteration. Odd and even ticks see disjoint six- and four-dimensional blocks. Each block needs as many surplus rows as the number of deletions to withstand. The rank checks after every deletion attain the bounds. They cannot reject a correct value obtained elsewhere. This is also why the precision margins computed by [Entropy](witness/peer/EntropyPair.md) concern authenticated readings. Equal shadow reports have zero separation at every precision.

**Unknown age.** The full sheet is injective on launches for every fixed age since the packet kills the launch intersection with $\ker T$, and $T$ is self-adjoint. For $W=E^{01}-E^{03}-E^{14}+E^{34}$ and $V=E^{02}-E^{04}-E^{13}+E^{24}$ one has $TV=W/4$ and $T^2W=W/4$. At ages $2k,2k+1$ start respectively at $4^k W,4^{k+1}V$. All reach the identical nonzero sheet $W$. Uniform rescaling fits every finite horizon into positive mass. Thus exact launch recovery from full present sheet for ages zero through $m$ costs exactly $m+1$ extra labels, while one backwards step on the combined regimes needs just the launch-versus-later predecessor distinction. A wait with no committed update is invisible even to this age test. This bound uses launch margins and differs from inversion of arbitrary symmetric tables in Origin 43.


## 4 · Identifying the actual cut

Let $R_{ti}$ be the 25 normalized rows for ticks 1 through 5 at all five cuts, reduced modulo seven. Include idle as the zero row. Supply one data input and two controlled launches
\[
 P=(0,0,0,0,1,1,0,0,-1,0),\qquad
 Q=(1,-1,0,0,0,0,0,0,0,0).
\]
A sensor returns $s=R_{ti}h$, $p=R_{ti}P$ and $q=R_{ti}Q$. The **common-row condition** is physical. It can be realized in the mathematical plant by one held selector acting on the three columns of a vector-valued mass array. Each committed update acts on all columns. A single extraction returns the three entries of the selected row. Sequential pilots require independently established stability of that route and version. In either case the pilots need their own preparation, propagation and return. We do not derive this operation from F18.

Encode the pair by $p+7q$ for display. Direct evaluation gives

| Tick | Cut 0 | Cut 1 | Cut 2 | Cut 3 | Cut 4 |
|---:|---:|---:|---:|---:|---:|
| 1 | **7** | **8** | **1** | 0 | 0 |
| 2 | **42** | **36** | 43 | 6 | 6 |
| 3 | **38** | **9** | **23** | 3 | 0 |
| 4 | **39** | **12** | 44 | 24 | 2 |
| 5 | 0 | 3 | 22 | 22 | 3 |

Each demanded entry is distinct from every other entry, including idle. Return its chronological index $0,\ldots,9$ or 10 for all others. This type works for all demands. A zero data launch leaves all demands with the same data value. A common emitter independent of the requested position needs ten distinct positive types and at least one further type, by testing equality to every possible demand. **Eleven symbols, four packed bits and two scalar pilot readings are sharp** in this local model since one seven-valued reading cannot express eleven answers. A comparator that already possesses the actual type and a trusted particular demand can instead emit one match bit. A controller inserting the expected type blindly would validate itself.

The needed precision varies with the allowed failures.

* **One permanent permutation of three sensors.** All six induced ten-row matrices are invertible modulo seven and distinct. For any two, some common packet has different preimages, since equal inverses would imply equal matrices. Hence six route types are necessary for reconstructing arbitrary launches, or three bits. One whole controlled panel on $P$ distinguishes all six. With no pilots every packet is possible under every permutation. This is a calibration experiment, distinct from local substitution screening.
* **Arbitrary unknown linear row.** Ten independent calibration vectors suffice and fewer fail in the worst case even adaptively. Follow the intended responses. A proper calibration span has a nonzero annihilator, so adding it to the row changes a possible data answer while preserving the complete calibration transcript. This bound assumes the row can be any functional and must be certified independently of the data. In particular the row $2e_{01}^*+e_{02}^*$ passes both supplied pilots in place of $e_{01}^*$. For a longer horizon tick 6 cut 2 already mimics tick 1 cut 2. Recompute the conflict set when enlarging the menu.
* **Split data and pilots.** On the worked launch $h=(1,-2,2,1,-1,2,-2,1,2,-1)$ take the first datum from cut 1 but both pilots from cut 0. The reader accepts and returns $(0,-2,-3,1,0,2,1,0,2,2)$. The complete packet is genuine for this other launch. Every decoder required to accept all genuine launches fails here. Even authenticating every computed pilot value separately leaves the same pair.
* **Equal-valued wrong-site reading.** On $e_{01}$, the first two data agree. Redirecting data and pilots together is detected by 8 versus 7. Redirecting only the datum leaves even the correct launch answer unchanged. A physical claim still fails.
* **Equal copy of the entire plant.** Permit a jointly redirected reader, tap and actor on an identically initialized copy with identical updates and replies. Swapping the two copies preserves the entire accessible controlled experiment and reversals. By induction every causal policy receives the same transcript. The intended cell has opposite service status. Even probing a complete basis of the copied plant cannot identify it as the intended token. Exclude this alternative by construction or supply a distinction outside the symmetry.

[experiment.py](witness/experiment.py) computes every one of the 240 individual row substitutions, all ten deletion directions $M^{-1}e_j$, the six stationary charts, the pilot collisions and physically positive examples. For one erased coordinate the feasible seven-valued packets have exactly seven completions when its position is known, so at least seven alternatives of side information are necessary to restore the missing value. One remeasurement of the held row suffices. Evidence of a later remeasurement does not retrospectively establish a missing first capture.

### Which new distinction eliminates which pair?

The following table fixes the ordinary recipient's view. Each positive repair names the **information source** it requires. For an isolated equal-view pair with opposite obligations, each indicated binary separation is necessary up to re-encoding and sufficient on that pair. No claim of free provision follows.

| Paired alternatives | First distinguishing evidence or exact remaining limitation |
|---|---|
| No activation, or pending before the first hidden action | No delivery separates these cuts. One independently available start or pending-state distinction for this question. Guaranteed activation needs the unpaid-path test. |
| Missing tap versus silent pending | No event at the recipient is visible in either. A committed close with occupancy can reject the missing sample. A working tap on the actual reply path distinguishes success. A closed register containing zero is a different interface. |
| Fabrication, preloaded success or stale marks versus a paid transfer | An independently fresh initialized state and transition inseparable from actual transfer, or another test exposing that difference. Any bypass that can emit the entire fresh transcript defeats verification. |
| Wrong nominal address versus correct | At one effective hit and a faithful installed difference read, 417 versus 433 suffices for sites 26 and 27. When actor and read both move to a shadow retaining label 26, observe a change at the actual intended token. |
| Intended row versus split path | Constrain the common selector, or compare the actual data source to the actual pilot source. Equality of reported numeric outputs on one input can never suffice. |
| Once versus three times, omission versus two | End displacement sees only parity for a repeated involution. A protected second-event or first-event distinction respectively resolves the pair. Bound the multiplicity or preserve the required count. |
| Permuted events versus intended order | An order-sensitive committed delivery or a restriction fixing their order. Unordered cells lose the 144 full orders above. |
| No wait versus one unmarked dwell | An actual dwell indication if elapsed attempts are a target. Ignore the difference for committed geometry. No clock was inferred. |
| Identical controlled switches versus different elementary frames | At least one independently grounded membership distinction on the rank-two example below. |
| Full undo versus never started | One surviving binary distinction for the isolated past-service question. If everything accessible is restored, that question is impossible. Keeping the decoded expression through payload undo requires leaving its distinguishing record out of the restoration. |

The [synchronized checker](witness/twins.py) compares 18 trials with 16 access menus in both directions, 5,184 ordered tests. The four hypothetical channels report the source pair, each actual hit location, tap address and dwell. They are not assumed in the basic word. At the acquisition cut seven sample histories share the ordinary genuine view. With all four channels only the genuine path and its later evidence-erasing variant remain in that class. The latter diverges at a different cut. Separately, on a zero launch the checker combines six independently varying physical choices at the first window. They change source alignment, actual destination, tap versus matching injection, one versus three hits, dwell and elementary frame. All 64 have the same ordinary view. For the full six-bit label at least 64 different marks are necessary. With the six individual tests only, even the conjunction of the six intended choices needs all six tests, by flipping each in isolation. A source already seeing all six truths can compute one verdict bit. A source seeing only the common view cannot.

### Independent access and elementary identity

Let independent binary controls generate a free transitive translation action. In a selected elementary basis their offsets form an invertible matrix. They toggle single elementary factors exactly when that matrix is a permutation matrix. Fix $B(a,b)=1$ and $q(a)=q(b)=1$. Choose either $(a,b)$ or $(a+b,b)$ as elementary, retaining both controlled offsets and all reachable comparisons. The offset $a$ changes one or two elementary factors respectively. Both frames even admit positive formation of the other. Dimension two is minimal for this ambiguity. [Binding](witness/peer/Binding.md) supplies the underlying construction. To claim elementarity across uncertain frames require membership in every surviving frame, and token authorization for a nominal claim. Independent controlled access to a row tests its action. It does not select that frame.

[Named.obl](witness/Named.obl) and [Shadow.obl](witness/Shadow.obl) are the smallest separate-literal site pair under the contract of a distinct named actor and two installed recipients. Three names suffice, their comparison rows have rank two. An effective hit at either followed by undo shows $[1,0]$ at the returned tap. Reading the two actual positions shows $[1,0]$ versus $[0,1]$. A positive pair needs rank at least two and two possible destinations need two positions. The count of three names assumes literal installed destinations. It is not a lower bound on generated values. Physical interpretation of each position is varied outside the native value semantics. This is precisely the missing premise.


## 5 · The executable expression

[Native source](witness/Fold.obl) · [Compiler](witness/processor.py) · [Tape](witness/fold.bin) · [Ledger](witness/ledger.json) · [Independent symbolic execution](witness/symbolic.py)

**Conditional realization.** Supply the actual three-column sample of §4 at each designated window. Bind the committed version and selector to the held data and the two controls. Bind scheduled cuts 0,1,2 respectively to slots 26,27,28, including the old reading, write and reply. Allow at most the specified single actor change during each isolated observation, with a clean stage and faithful handoff. Retain closure or occupancy if rejection of a missing delivery is required. These are sufficient interface conditions. The weaker exact criterion is the absence of the relevant paired conflicts. A physical implementation may establish it differently.

The rank-eight bank has $Q(x,y)=x\cdot y$ with low and high nibbles $x,y$. Encode a reading using the computed type $\tau$, never the requested ordinal in its place,
\[
 p_\mathrm{cell}=1\ \mathbin{\mathrm{xor}}\ (2s)\ \mathbin{\mathrm{xor}}\ (16\tau)\ \mathbin{\mathrm{xor}}\ (\tau\bmod 2).
\]
It pairs to one with actor 17 since bits 0 and 4 differ. The first datum 1 at cut 0 gives payload 3, updated to 18. On the live bank the program retains the old value $p$, performs $p'=T_{17}p$ on the selected position and total silent turns at the others. At each position it computes
\[
 T_p(p')+p'=B(p,p')p,\qquad T_1(\delta)+\delta=B(1,\delta)\,1,\qquad \delta=p+p'.
\]
The first returns the private old value exactly on the selected change. The second drives the receipt rails for that slot. Neither is inferred from an issued command. The old copy, routing, work and cleanup all occur in the tape. With the [Blueprint 14](witness/peer/Blueprint14.md) convention $(y,iy)$ over $\mathbf F_{64}$, actor 17 has $y=1$. Thus the 10-bit word is $1+16i$, giving 417, 433 or 449. Ten bits implement the common bank format. For this restricted known actor only six would identify all 63 sites and idle. With the full positive menu the previous ten fixed linear readings are sharp for site despite losing part of the actor. A single low-bit pulse here is specialized to displacements zero and 17.

The opening is uncomputed after each release, including site restoration. At the receiver the ten groups of ten Boolean rails and one private value are checked for address, ordinal, bit parity and residue range. Only accepted packets release 30 gated coefficient bits and a success bit. The inverse of $M$ modulo seven is compiled as three-bit end-around addition, cyclic shifts for powers of two, complement for negation and normalization of 111 to zero. This works because $2^3=1\bmod 7$. A separate continuation reads the coefficients and calculates tick 5 cut 1, yielding the residue 6 on the worked example. Its zero output on refusal must be interpreted with the preceding status. All instructions are actual named-slot sums or F18 turns, with nonlinear Boolean gates lowered using live actors. The source is a straight-line expression with a supplied evaluator. No autonomous dispatcher or transport law is inferred.

| Stage | Turn calls | Profile sums | End address in instructions |
|---|---:|---:|---:|
| Calibrate constants | 0 | 29 | 29 |
| Each of ten acquisitions | 574 | 1,620 | 21,969 after ten |
| Check and reconstruct | 1,884 | 4,007 | 27,860 |
| Reuse | 136 | 459 | 28,455 |
| Literal reverse | 7,760 | 20,695 | 56,910 |
| Total | **15,520** | **41,390** | **56,910** |

The tape has 3,364 different directed operand pairs, 284,550 bytes in its two-index plus opcode format, or 23 bits per instruction with compact direct fields. A sequential pointer through halt needs 16 bits. Direct routing is supplied, with no distance tariff. Slot 0 is nil, 1–8 axes, 9–28 raw input, 29–92 bank and shadow, 93–202 release, 203 status, 204–233 coefficients, 234–236 prediction, 237–246 constants and 247–1423 temporary positions. This allocates 1,424 eight-bit values including 1,177 work slots. The initial 28 names take a symmetric zero-diagonal header with 378 independent entries. One extra native sum creates nil. The harness additionally reads eight projections of 1,619 samples including restoration checks. Neither harness nor source literals establish actual sampling. Only 13,264 instructions change their target on the worked input. Forty site turns change a bank value over forward and reverse. The ten observed first changes must be distinguished from cleanup and reverse. No scalar comparison or turn is credited with triggering its own issue.

**Check coverage.** On the full honest population, the independent decision diagram executes every instruction for all $282,475,249$ launches, checks intermediate publications, the new calculation, every active site and complete restoration. The largest attained alphabet at one updated slot is seven on this population. That claim excludes arbitrary raw faults. All 3,430 local data and pilot triples are checked separately. Six native programs with reversed judgments cover genuine, wrong cut, split, shadow, missing tap and wrong site. A passing native judgment validates the predicted outcome, including expected refusals or false acceptance. All eight output columns are compared in the harness. The source judgment tests one column. The missing-tap tape reads a still-empty register at an explicitly scheduled close. In the history product the missing delivery itself is silent. Absent closure the receiver can remain pending.

### Actual mass-to-register interchange

The finite native program starts with **staged** raw data and pilots, ten of each packed into two names per window. The price outside its ledger includes a reference and scale, the actual mass preparation, two controlled preparations, four committed updates per array, ten data and twenty pilot scalar returns, reduction and packing, genuine placement, threshold-free exact sampling and command progress. These inputs are charged separately. Merely comparing the 28 names would not execute a fold.

[exchange.py](witness/exchange.py) regenerates [Blueprint 15's](witness/peer/peerLedger.json) actual 178,644-instruction core at e307b399, checks the tape digest, applies its native loading word to named masses, collects its retained rails and checks its inverse including unload. The complete normal upstream schedule is 182,036 instructions, 78,612 turns, 1,298 slots with loading and unloading included. The [peer transcript](witness/peer/native.log) is pinned evidence. Our independent execution at this boundary interprets its register word. The ten actual retained values, after reference subtraction, feed our binary tape on the unit perturbations and I/II. Separately we rebuild all 12 positive physical traces and the signed interchange test and verify the interchange generator byte-for-byte.

For larger signed integral targets $x\in[-24,24]^{10}$ with $z=Mx$, use two passes. Keep the exact ten $z$ values. From pass one get $l=x\bmod7$ in $0,\ldots,6$. Pass two receives $(z-Ml)/7$ reduced modulo seven. Center $l+7u$ modulo 49 to recover $x$. The official half controls use $x=2X$ and one pass, the signed $X=(1,\ldots,10)$ uses $x=2X$ and two. For upstream integer mass units use the exact retained differences in the upstream scale. The second pass is computational reuse, not a second physical observation. The external adapter holds the samples and first ten residues through undo. A direct sparse evaluation of $Ml$ has 29 nonzero terms, 19 within-row additions, ten subtractions from $z$, ten exact divisions and ten final digit combinations plus reductions and reloading. Two reader passes use 113,820 instructions. Reference collection, integer adapter, pilot provisioning and handoff are **external** in this interchange. The check does not demonstrate a single sealed device that establishes its own attachment. Its force as a test is that the two independently compiled words agree on the actual values despite different internal layouts.

## 6 · Can the turn itself carry the witness?

**Yes for co-writing a displacement. No for proving its origin under arbitrary wiring.** The exact ranks below refer to an orthogonal lift of a nonsingular rank-eight payload, clean tag at entry, fixed lifted positive actors, ten fixed linear tag readings for the entire bank and a nonsingular ambient polar space. They are dimensions of the value space, independent of the slot ledger.

| Preservation required | Sharp total rank |
|---|---:|
| Same-site polar comparisons alone, as in Report 37 | 20 |
| Charge and identical-actor immediate undo, nonlinear prepared tags allowed | 20 |
| Charge and every same-site two-hit continuation, hence arbitrary such words | **22** |
| All cross-site polar comparisons as well | 28 |

**Why the second hit matters.** Orthogonality makes charge preservation equivalent to singular tags. For distinct positive actors $a,b$, choose $p$ with $B(a,p)=B(b,p+a)=1$, possible by independence. If their tags pair to one the second hit goes silent. Thus correct two-hit continuation forces polar orthogonality of every same-site pair, even for table-selected tags. Conversely this condition keeps the accumulated tag orthogonal to every future actor at that site. At rank 20 a nonlinear repair appends two equal bits carrying the charge of the ten raw tag bits in a split chart. It preserves an isolated hit and its inverse. At site 26 from payload 9 the successive actors 17 and 136 require $9\to24\to144$. The repaired tags give $9\to24\to24$.

**Sharp construction and exclusion.** Write $K=\mathbf F_{64}$, $Y=\langle1,t,t^2,t^3\rangle$ and $t^6+t+1=0$. In a 14-dimensional complement with charge $\operatorname{Tr}(uv)+sr$ take
\[
 t_i(a)=(y,iy,c,c),\qquad c=\operatorname{Tr}(iy^2).
\]
This is linear at each site and identically singular. Ten trace-dual probes recover the receipt. Each effective turn on a clean actual recipient writes it atomically. An inverse clears it. For the lower bound the 945 required nonzero outputs miss only 79 symbols. A ten-dimensional complement has at least 496 forbidden charges. In dimension twelve the read kernel is a plane. A polar-isotropic plane forces at least 120 forbidden outputs. A nonsingular split plane limits total weight to 491. The anisotropic plane would require the restrictions to all multiplication graphs to have linear zero sets, contradicted by their polar derivatives. [Full analytical proof](witness/charge/README.md) includes all kernel cases and the reduction from nonlinear lifts. An [independent census](witness/charge/scan.cpp) also eliminates the anisotropic case, checking 1,502,020 candidates with multiplicity. For cross-site comparison preservation the entire tag span must be totally singular of dimension at least ten, requiring a complement of at least 20. A ten-dimensional singular half with its dual attains this.

This removes the separate old-value capture step **for the tag**, provided the tagged recipient is available at the right cut. It buys no private payload reply, no persistence through whole-register inverse and no provenance. The [native controls](witness/charge/Hit.obl) show 417 for a genuine hit, actor 19, a different private value, a tag redirected onto a [shadow](witness/charge/Shadow.obl) and a stale initialized mark. All are separated only to the extent actual answers differ. The co-write construction is an alternative bank implementation. The rank-eight tape in §5 explicitly pays for old values and capture.

## 7 · Why the same obstruction survives stronger languages

For a full-support finite trial law and a binary target sign $S$, let $P$ project to functions of the delivered record. On its image the signed observable defect $P-(PSP)^2=L^*L$ with $L=(I-P)SP$ vanishes precisely when the sign is constant on every attained fibre. Apply to the constant function for necessity. Sufficiency follows by closure of record functions under multiplication. This is the [December Force](operational/peer/dec/Codex-verbatim-load-bearing-excerpts.md) obstruction expressed on the actual trial population. The action-pullback defect for an involution instead tests invariance of the record subspace under that action. It cannot certify a target that was never separated. A successful program holding private calibration information can output any consistent apparent packet. The new recipient must rerun the paired test on its own projection, as with [policy leakage](releases/Leakage.md). Acceptance of a derivation supplies occurrence only if all compatible histories actually include the claimed service.

Claude's [invariant-table graph theorem and ManyQuestions](witness/graph/README.md) change different parts of §1. With anonymous ternary terminals, synchronize up to **one permutation of all colours across the entire word**. For nonzero arity the good and forbidden words must have disjoint orbits, and this suffices by realizing the union of good orbits. One calibrated colour leaves a twofold ambiguity for the three sensor names. Two distinct anchors fix the names. An equality graph needs only two auxiliaries and five edges to compare two available colours. It cannot discover that one terminal was supplied twice. The companion Lean proof checks the orbit criterion.

For bounded rational launches two five-axis anticommuting systems encode the ten coefficients as normalized leans $h/T$ at common scale $T$. Then $\|\Delta H\|_F^2=2T^2\|\Delta\ell\|^2$. This is a faithful decoded geometry. Two simultaneous definite signs in the same anticommuting system force zero whole by the sum-of-squares bound. The ten determinate receipt bits therefore cannot be identified wholesale with those axes. Neither geometric representation resolves a pair of histories already equal at its input.

**Conclusion.** The primitive comparison structure can expose a difference that is present. A declared row and a reversible calculation can preserve such a difference. What they cannot supply by themselves is a distinction between two physical installations identical under every available operation. The exact new requirement is that each conflicting historical pair be broken by the actual permitted interface, and that a single initialized reversible action preserve the resulting distinctions through the required futures. The pilot construction, the bounded memory formula and the rank-22 co-write each discharge a different part of that requirement. The shadow pair survives all three together when the entire accessible apparatus may be substituted.
