# 25 · Deriving the Obelisk controller

## 1 · What is forced

**A controller allowed to finish in any legal way still needs all 60 legal states. If it also predicts the final sign, it needs all 85.** This holds for a controller restartable at every admitted prefix, with no further informative inputs. All it must produce is one valid suffix, including its end. Requiring the correct response to every possible offer costs no further states here. Reversible undo changes the question.

[Read the run](evidence/build.log) · [Compile](compiler/make.py) · [Open the atlas](visual/index.html) · [Lean proofs](lean/README.md) · [Assumptions](LEDGER.md)

### 1.1 The exact question

I followed [Algorithm §§2.2–2.4 and 4.1](pins/ALGORITHM.md) on the [Blueprint 24 service](pins/service.rs). The service previously addressed a row containing the parent and letter. Here the old table is absent from the build. The previous host's bank operations are retained. A compiler constructs the program that runs them.

For F12 write $\mathcal F=(X,S,T,\mathcal A,C)$.

* **Cases** $X$ are first appearances of prefixes, shortest first within each of the 44 [ordered words](contract.json), including the empty prefix. The two rosters implement the same abstract language. Add one diagnostic denial outcome for closure. Fault experiments additionally vary the input orientation and the two late flips.
* **Readings** $S$ start constant on living rows for legality, or distinguish incomplete, completed positive and completed negative for signed prediction. The marker for denial is separate. In the repair experiments $S$ starts at the current grade. A declared positive root pair provides a unit column.
* **Target** $T$ is preservation of the observation under every further offered word, first for legality and then including the sign. Other tests demand unlabelled pop, joint restoration, or substitution in either slot. Their quantifiers differ.
* **Constructions** $\mathcal A$ use `other`, `change`, `compare` and the stated existing dictionary. The declared offers are A through E. The alphabet, quotas, order of the stationary opportunity and signed contract are inputs. The finite compiler, numerical encodings, proofs and execution host are adjacent tools. None is a new dictionary word.
* **Cost** $C$ counts distinct `change` nodes with `other` free in that measure. Separately count scalar readings, stored states and bits, actions and program size. No probability, external history, implicit stage counter or free acquisition is used for the lower bounds.

F14 equality for an observation compiler means identical answers, including availability, after every finite suffix. Equality for pop also includes each emitted actor, predecessor and end of stack. Equality for restoration includes each original occupied signed value. Equality for atomic fragments observes success and the successful result, or a common failed-block result. The latter does not expose partial execution on failure.

### 1.2 From eight roots to an actual finite compiler

[Geometry](compiler/geometry.py) starts with the two ordered root lists and a nondegenerate alternating comparison form $B$. It searches the permitted installation family described in §2. A calibrated common stock gives $(A,B,C,D,E)=(36,96,67,99,100)$ and target $x_0=128$. Here letters name actors and $B(v,w)$ denotes a bit. The comparison rank is eight in each installation.

![Installation and competing calibrations](visual/installation.svg)

[Orbit E](native/OrbitE.obl) and [Orbit U](native/OrbitU.obl) construct profiles from the actual roots. The reachable unconstrained orbit has 15 grades. Reading A alone fails `reuse`. The interpreter's `compile` on that reading and five `turn` operations returns 15 reversible classes. The compiler **uses the returned transitions** and comparison columns. Core independently evaluates recursive terms against each root Gram table. None of these 15 grades knows the remaining inventory.

A successful positive step at $x$ pays its actor $a$, requires $B(x,a)=1$ and updates $x$ to $x\oplus a$. E at position five requires comparison zero and changes the logical record while leaving $x$ alone. A denied external request does neither. Every complete word pays A through D twice each. [Phase.obl](native/Phase.obl) computes the ordered exchange parity using comparisons of the installed profiles and Boolean conjunctions of actual incidence columns. E and padding have zero paid incidence.

Let $n(h)$ count all five letters, $D(n)=\bigoplus_{i<4}(n_i\bmod 2)a_i$, and $p(h)$ count inversions of paid letters weighted by their pair comparisons modulo two. The crossing function and concatenation rule are

$$
K(n,m)=\bigoplus_{0\le j<i<4}(n_i\bmod2)(m_j\bmod2) B(a_i,a_j),\qquad
p(hv)=p(h)\oplus p(v)\oplus K(n(h),n(v)).
$$

Every inversion lies inside one operand or crosses the cut once. At completion, sorting the product incurs exactly these crossings. Each paid actor has square $+1$ and occurs twice, so orientations cancel. The remaining central bit is $p$. This is a relative answer. It does not choose the initial signed target.

[Closure](compiler/closure.py) enumerates prefixes from the ordered bank. It also generates the leaves from the returned orbit, quotas and E position and checks exact language equality. [A second compiler](compiler/inventory.py) starts with zero inventory and parity, **without a prefix list, a terminal list, sign table or class labels in its generator**. For each allowed local move it computes the child inventory, grade and parity, then removes branches with no completion. This leaves 85 reachable viable signed states and excludes six reached dead ones. Exhaustively expanding only the survivors recovers the ordered 44 words. The geometry itself was selected using the bank and the supplied installation conditions. These are two directions of reconstruction with a common interface.

![A common suffix distinguishes two parities](visual/phase.svg)

### 1.3 The algorithm constructs the record

For a finite observation $o$, define $P_0=\ker o$. At the next round retain the old cell and append the current cell of the successor for each offered letter. A missing transition goes to an absorbing distinguishable outcome. A real denied call instead reports denial and stays. Both conventions test the same equivalence, since at a first common denial the unchanged pair can continue from its old relation. An admitted stationary E is a successful edge to a different record.

Induction identifies round $r$ with agreement on all tests of length at most $r$. Every stable sufficient record refines all rounds. The first fixed point therefore gives the unique coarsest relation. Each strict round increases the number of cells, hence at most $N-c$ strict rounds from $c$ initial cells on $N$ cases. This bound is attainable on a chain ending in a different colour. [Lean closure](lean/Closure.lean) and [descent](lean/Descent.lean) give the general proofs.

| Initial reading and operations | Live cells by round | Final |
|---|---|---:|
| Constant, all offers | 1 → 16 → 51 → 55 → 57 → 59 → 60 | 60 |
| Completion and its sign, all offers | 3 → 21 → 58 → 68 → 75 → 82 → 85 | 85 |
| Grade plus completion and sign, all offers | 12 → 42 → 65 → 73 → 78 → 83 → 85 | 85 |
| Top actor or root, repeated pop | 6 → 27 → 91 → 159 → 195 → 219 → 231 | 231 |

The closure calls are the original Swift [`finite`](core/upstream/Finite.swift) with [wire adapter](core/main.swift). The query target is separate from the starting observation. A decoder reconstructs grade even from the first two fixed points. `applyDecision` evaluates the actual generated observation and five successor maps. The signed result has 116 live edges including 18 stationary E edges. The added denial outcome is excluded from live counts. [Core requests and returns](evidence/core.json) include both sides of every call.

![Refinement horizon and final partition](visual/closure.svg)

### 1.4 Why any completion costs the full quotient

For each prefix $h$, let $R_h$ be the set of completing suffixes. For the signed question attach the final bit to each suffix. In either problem every attained set is nonempty. **Any two such sets coincide or are disjoint.**

If $v$ completes both histories, subtract its histogram from the same total quota. Their consumed inventories coincide. Conversely that inventory determines the target grade, remaining quotas, E position and every later guard, hence all legal suffixes. In the signed problem a common pair $(v,b)$ also forces the same $p(h)$ by cancelling $p(v)$ and the common crossing term. Equal inventory and parity suffice by the same formula. Thus the 60 distinct productive inventories give the legality quotient. Exactly 25 admit both parities, producing 85 signed classes.

Any deterministic self-contained procedure that finishes from each acquired record yields a single output for that record, including the point at which it finishes. A merged cell must have a common completion. The disjointness result forces agreement on **all** completions. Conversely one can retain the corresponding derivative and choose any productive edge until the remaining length vanishes. This proves sharpness without prescribing a selector. It applies to a family with fixed multiplicities, inventory-determined guards and a cancellable final bit shift. For general overlapping answer sets the conclusion can fail. [Lean inventory](lean/Inventory.lean) proves the cancellation and one-completion implication. [Finite checks](compiler/law.py) compare all sets with Core's partition.

This is a joint state count. An extra resident that supplies observations during generation belongs in the record for this theorem. A machine that starts only at the root and can commit permanently to one word faces a different obligation.

### 1.5 What happens when the next structure is a reusable fragment

A root prefix and an arbitrary factor of an admitted word have different interfaces. For a fragment $v$, let $F_v(q)$ apply it to any reachable derivative, propagating denial. Then $F_{uv}=F_v\circ F_u$. Equal transformations survive all left and right contexts. Conversely if they differ on $q$, reach $q$ by a left word, then use a distinguishing suffix of the minimal derivative. Thus these transformations are the exact minimum for substitution on both sides. This argument requires only active testing by the declared contexts. It adds no physical occurrence.

| Obligation | Live prefix states | Distinct live actions on all factors | With impossible block |
|---|---:|---:|---:|
| Legality | 60 | 327 | 328 |
| Legality and final sign | 85 | 452 | 453 |
| Also recover every paid and stationary letter | 231 | 820 | 821 |

There are 820 distinct factors including the empty word. Exact pop separates any two different factors by using a left prefix where one occurs. Either the other fails there, or their resulting words differ. Restricting the factor domain back to the root-admitted prefixes yields just 60 and 85 distinct forward actions in this fixture. The extra cost arises from reusable interior fragments.

![What the left slot adds](visual/composition.svg)

**A direct representation without a transition vector per fragment.** For a viable block retain its histogram $n$, the offset $t$ of its E if present, and the incoming pairing bit required for each used letter. Include $p$ only for signed prediction. The used mask $U$ follows from $n$. Before a local occurrence of $i$, with earlier paid displacement $d$, the required incoming bit is the prescribed guard XOR $B(a_i,d)$. Repeated occurrences must agree. This gives the partial mask $P$.

To concatenate, add histograms within quotas. Translate the second mask on its used positions $V$ by $B(a_i,D(n))$. Require agreement on overlaps and take the union. Shift a right-hand E offset by the left length. Combine signs by $K$. Finally require **some** productive starting inventory $m$ such that $m+n_{\rm combined}$ is productive, the combined incoming mask holds at $x_0\oplus D(m)$ and any E occurs in slot five. Otherwise return zero. When E is absent, productive endpoints already exclude crossing its mandatory position. Endpoint viability, quotas and the masks guarantee that the concatenated path can actually be extended. The suffix from the end inventory works irrespective of its accumulated parity.

This suffices because a valid start and these data determine the outgoing inventory and parity. For necessity, choose any start where the first block works. Equal transformations make the other block work there too. Equal output inventories determine the block histogram by subtraction. The starting depth fixes the E offset and the starting pairings force every used bit. Equality of the final parity then cancels to equality of the block parity. All impossible blocks collapse to one zero. The product is associative by faithful transport to function composition.

[Symbolic closure](compiler/law.py) grows the unit under single letters and checks every pair against [independent transformation closure](compiler/contexts.py). Of 107,584 legal and 205,209 signed pairs including zero, 2,741 and 3,707 products survive respectively. The final context test removes 7,418 and 10,704 locally consistent but unusable pairs. For example A followed by A followed by C followed by C satisfies the immediate guards, yet no productive suffix can pay B and D from the required midpoint. The [inventory audit](evidence/inventory.json) explicitly contains this dead cell.

Core checks both action slots using generator contexts on 328 and 453 rows. Its 512-row limit excludes a direct run on all 821. The latter count follows by the pop argument and enumeration. The tiny associative model $x*y=f(y)$ with $f=[0,2,2]$ and observation $[0,0,1]$ separately runs Core's actual `table` and composition decoder. Varying the left input alone leaves two classes. Varying both gives three. Two points cannot exhibit that failure since every observation there is constant or injective.

### 1.6 From a derivative to a controller that runs

The compiled derivative is a finite acyclic graph because histogram mass increases by one per commitment. Give the root multiplicity one. For each other vertex $t$ compute

$$
N_t=\sum_{(s,a):\delta(s,a)=t}N_s.
$$

Assign consecutive incoming intervals of width $N_s$ in actor then source order. If the incoming interval starts at $l$, the forward rank is $l+j$. The interval containing the child's rank returns **both** the actor and predecessor, and subtraction recovers $j$. The empty root has no interval. Induction gives a bijection between ranks at $t$ and all paths into it. This handles the E edge even with identical old and new grades.

![Interval allocation and pop](visual/inverse.svg)

Concatenate these runs within each grade in first-representative order. The online key consists of four actual occupied comparisons and six rank bits. [JointForce](native/JointForce.obl) supplies the admission bits used in compilation. [DeriveControl](native/DeriveControl.obl) returns 47 formulas, comprising terminal flag and sign, five sets of permission and six next bits, and pop availability, three letter bits and six previous bits. [The lowering pass](compiler/circuits.py) parses the emitted terms, shares identical subexpressions and applies Boolean identities. [ApplyControl](native/ApplyControl.obl) evaluates them on every acquired key and requires zero aggregate error.

![The emitted circuit](visual/circuit.svg)

[Generated Rust](generated/service.rs) runs the shared terms on the current Graph and packed rank. A consumed request checks the selected occupied comparison, performs the update and commits the new code. `pop()` accepts no letter. The gate stores no prefix, parent table or execution log. The test harness supplies offers, records traces outside the gate and compares them after inverse execution. The [compatibility table](generated/controller.tsv) is emitted for audit and a separate run of the prior service only. Its 6,716 bytes reproduce the old file exactly.

## 2 · What is supplied

### 2.1 Where the geometric reconstruction stops

The comparison table, charge refinement, occupied slots, positive installation menu, silent-write authority, common stock condition and named calibration are supplied. Under the original E/U contract the first two roots open grade 3, the held 64 makes 67 by one separately authorized silent update, and five positive turns install the working roles. The static profile expression `other` does not authorize the silent write. No cast from a computed profile to an occupied port occurs.

[Guard stripping](evidence/forms.json) tests all $2^{15}$ alternating comparison patterns on target and five actors. The guard constraints from the admitted rows alone leave four. Two permit 2,520 words, including the extra `AABBECCDD`. Exactness of the quota language leaves two. E can pair with none of the other actors or with all four. At every midpoint its four prior crossings sum to zero in the latter case too. Requiring the five grades to XOR to zero imposes zero pairing of their sum with every named vector and only the all-crossing pattern survives. The actual installations witness existence. Vanishing against a restricted list alone would not prove vector equality.

Searching up to five positive installation turns while protecting slots 4 and 7 yields 36 and 448 candidate paths/stock incidences on E and U. Exactly two common unordered stocks remain, $\{15,67,72,75,79\}$ and $\{36,67,96,99,100\}$. Fixing C at grade 67 and imposing the target contacts A and C leaves **12** layouts. The five calibration bits select one. Length, final roster, descending acting addresses and then path order break the remaining schedule ties. The picked stock has six candidate paths on E and thirty on U. [Full installation certificate](evidence/installation.json).

The signed section is reconstructed by repeatedly taking the first pair of nonzero charge-zero grades pairing to one and restricting to their joint orthogonal complement. The resulting pairs are $(6,33),(9,18),(105,106),(151,255)$. All 256 charges and 65,536 pairings agree. Charge one on the basis and the order of the search are declarations. An alternating form by itself permits adding any linear functional to a refinement.

### 2.2 Concrete failed rewrites

![A first conflict and shortest separating continuation](visual/collision.svg)

* The root and `AA` have grade 128. An A is legal only from the former. Core's first conflicting ordered rows are 0 and 2. [Blind](native/Blind.obl) returns all 3,739 equal-grade pairs. Of these, 629 disagree on permission for A.
* `ABCD` and `ABCDE` both have grade 228. Only the former can commit E. [Stationary](native/Stationary.obl) demonstrates the zero comparison and failure of the old grade as a permission record. Mutable host commitment supplies the evidence of an occurrence. Matching the post-grade alone admits omission.
* `ABC` and `CBA` have the same inventory and opposite inversion parity. The common suffix `AEBDDC` exposes opposite final signs. A grade and completion observer needs six rounds to see this distinction.
* [LeftSplit](native/LeftSplit.obl) rejects identifying B and D from their root refusals. `ABB` is admitted as a prefix and `ADB` fails.
* [RejectIDs](native/RejectIDs.obl) and [RejectRaw](native/RejectRaw.obl) deliberately fail type checks. Numeric IDs cannot serve as active cases, and an arbitrary integer successor vector cannot serve as a transform for native `compile`. Core handles the declared partial automaton. No rejection is counted as a successful logical refutation.

The [source ledger](LEDGER.md) gives each strip separately. The measured layers here are sufficiency, transition, memory and host-relative execution. Existence of a valid profile and acquisition of a physical comparison remain different obligations.

## 3 · Minimum repairs

### 3.1 Keep the measure fixed

| Information already available | Demand | Minimum | Attainment |
|---|---|---:|---|
| No earlier history, all live prefixes | Any valid complete suffix | 60 joint states | Productive inventory |
| Same with its signed answer | Any valid signed completion | 85 joint states | Inventory and exchange parity |
| Grade at every call | Signed permission and prediction | 15 further values, 4 bits | Local ordinal of derivative |
| Grade at every call | Exact unlabelled return | 59 further values, 6 bits | Packed incoming intervals |
| Full signed bank under the late joint channel | Unknown initial orientation and restoration | 103 protected alternatives, 7 bits | Six low bits and a conditional high bit |
| One answer only, given grade | Any first letter or finish | 4 further values, 2 bits | Per-grade set of representatives |

For the final row, grade 128 requires the singletons A, C, E and finish. The four choices meet every menu there. [Exhaustive hitting sets](evidence/selection.json) give at most four everywhere. This is an existence price for auxiliary information acquired at that checkpoint. It does not supply that information or make the choice iterable.

For exact pop, two different prefixes with the same complete available key would emit identical reverse strings up to the identical root answer. Reversing them gives equal prefixes, a contradiction. The incoming-interval construction attains the bound. There are 231 distinct prefixes overall and at most 28 incoming paths per signed class. Summing path widths *within* each grade gives 59 at 128, consisting of 15 proper prefixes and 44 completed histories. The two largest forward and reverse widths occur on the same grade. Neither the predictive ordinal nor a separate phase clock is added to the six-bit key.

![Prices on a common signed bank](visual/capacity.svg)

For the late channel, write $u$ for the initial sign of X in the generated section. At installation keep the signed ordered product $W=X_{\rm initial} A$ at grade 164. At the final commitment extract $u$ from $W A^{-1}$ before any faults. Independent late sign flips $t,w$ may strike X and W. A remains trusted. Read

$$
\rho = s(W'^{-1} X' A) = p\oplus t\oplus w,\qquad
\tau = u\oplus s(X')=p\oplus t .
$$

Here $s$ is the central bit in the declared section. Thus $t=p\oplus\tau$ and $w=\rho\oplus\tau$. Repair both before inverse multiplication. In the proper case W still recovers $u$ directly. In the terminal case set the high bit to $u$. The six low bits uniquely pick the prefix within grade, including whether it is terminal. Only 103 of the possible codes at grade 128 are used.

**Lower bound even given the complete signed bank.** Fix one roster and the other seven original orientations. At a proper grade-128 return every paid count is even by independence of A through D. The prefix product is central. In this fixture each of the 15 proper returns has the same positive central product, as the [actual signed trace grouping](evidence/joint.json) verifies. For each of 44 complete histories and each initial orientation, choose late flips to align both X and W with that very bank. All other slots coincide. The 15 proper obligations plus 88 terminal obligations require different rollback strings or initial signs. They form one 103-way collision. Core and [JointPrice](native/JointPrice.obl) separate it and reject deletion of every bit. The lower bound uses joint late errors, protected prior capture, no independent stage flag, recovery of the originals and the actual available reads. A known initial orientation or a smaller fault channel changes the problem.

### 3.2 Fixed measurements and calibration

For historical probes let column $i$ report the $i$th letter or absence, zero-based. Already provided grade is free only here. A mask fails exactly if it lies inside the agreement mask of a disagreeing-target pair. Core propagates these failures down the subset lattice. All $3\times512$ candidates are independently replayed.

| Demand | Minimum probes | Number of optimal masks | One witness |
|---|---:|---:|---|
| Legality | 5 | 3 | 0, 2, 4, 5, 7 |
| Signed future | 7 | 8 | 0, 1, 2, 3, 4, 6, 7 |
| Pop | 7 | 8 | 0, 1, 2, 3, 4, 6, 7 |

![Agreement masks and minimum position probes](visual/repair.svg)

These probes require historical access if used. Online code uses the incremental rank. For current grade there are ten reachable values. Four of the five actor comparisons distinguish them and any three binary readings have fewer than ten outcomes. Every four-element choice works.

The separate 12-layout calibration problem has a strict gap. Take $a,b,c,d,e$ to be comparisons of A with 1, B with 1 and 2, D with 1 and 2, respectively. Here 1 and 2 are grade profiles in either chart. The commissioned answers are `10110`. Core finds 24 minimum sets of size five in the declared eight-probe menu. The single-actor checks against arbitrary constants give 19 nonconstant cuts up to complement. No four of them separate more than ten cases.

**Even fixed mixed XOR operands require five scalar comparisons.** Encode the candidates by a stock bit and two plane bits for B and D each. The stock translation is XOR 43, and the permutation plane has generators 3 and 4. In one stock the six permutations have all 15 possible nonzero four-bit differences. With the translated stock the difference set is the full five-bit space. On this case set each comparison of XOR expressions of constants and named actors agrees with an affine bit. Role-role pairings are constant and the other terms are linear or constant. Every four-row linear part has a nonzero kernel vector, realized by a pair of candidates. Those candidates collide. Five fixed probes attain the bound.

Four adaptive scalar readings suffice. Read $a,b,d$, then $e$ if $a\oplus b$ and $c$ otherwise. Twelve possibilities exclude three. With all five readings acquired at once, four stored bits suffice via

$$
(a,b,d,\ c\oplus ((a\oplus b)\land(c\oplus e))).
$$

This uses one `change` and zero would give only affine outputs. [Lean calibration](lean/Calibration.lean), [probe law](lean/Probes.lean), [packing](lean/Packing.lean), [PackE](lean/PackE.obl) and [PackU](lean/PackU.obl) verify the claims. The programs use five measurements. Physical adaptive routing would be an additional obligation.

### 3.3 Executable cost

The chosen construction has 10 input bits, 47 outputs, 36,006 unshared formula-tree conjunctions and after sharing 1,163 `change` and 1,917 `other` nodes. The service evaluates all 3,080 gates per invocation of `control`. No circuit-size optimum is asserted. Four live comparison reads feed each evaluation. A committed step separately checks the actual actor against the target. The same gate controls both directions. [Costs and assumptions](LEDGER.md) separate this work from the stored state and from the test harness.

The 704 executions cover both installations, 44 histories, both target orientations and all four pairs of terminal flips. Each checks omission, an incorrect offer at the E boundary, a duplicate E, repair, recovery without prior-label input, inverse events and exact signed unload. The canonical 352 executions reproduce the pinned host's 6,336 event rows. The prior controller is unnecessary for both runs.

## 4 · The next irreducible reduction

Let $M(x)$ be the admitted next actions in a nonterminal case. For a retained code $r$, and a required immediate output $o$, a deterministic **one-action** law exists at a reached cell $z$ exactly when

$$
\bigcap_{r(x)=z}\{(a,o(x,a),r(\delta_a x)):a\in M(x)\}\ne\varnothing .
$$

Necessity reads the common program answer. Sufficiency selects one common triple per cell and uses its recorded successor. With the same condition on all reached cells and a strictly decreasing remaining length this yields completion. Include a distinct finish answer at terminals. For **every** offer to work, require equality of the partial successor and output for each named action, including whether it exists. That is precisely the closure law. For this fixed-quota family §1.4 makes the two finite completion prices identical even though the local tests differ.

![Same present, alternative next occurrences](visual/choice.svg)

The exact generated next structure without a selector is the relation of productive derivatives. Of 231 prefixes, 150 have one next actor, 31 have two, six have three and 44 are complete. Conditional on a next commitment, [Progress](native/Progress.obl) finds 56 singleton and 27 ambiguous proper signed cells. Two further cells are terminal. On all 60 legality cells there are 21,233,664 stationary choices of one productive offer at each unfinished cell. On the 85 signed cells there are 1,528,823,808. These products count maps defined on the whole bank, including states a particular policy from the root would never visit.

At the root both A and C work. Swapping A with C preserves all completed words with their signs. The [enumeration](evidence/inventory.json) tests all 120 alphabet permutations and gives four symmetries generated by A/C and B/D exchanges. On the abstract language with row order forgotten, no equivariant singleton root choice exists. Ordered cases or physical names can break that symmetry. An instruction to choose the first compatible row is still an extra policy, even when its answer is computable.

[Stopped](native/Stopped.obl) holds the visible state constant across a stopped world and worlds offering A and C. `force` gives both truth values for progress and, even on progress, for choosing A. At the mandatory E boundary the permission is forced while the occurrence remains free. The separation uses two possible extensions of the same present. [Lean choice](lean/Choice.lean) formalizes the constant stopped extension, conditional common actions and order dependence. A stationary time-indexed sequence here is a mathematical description of no invocations. It consumes no internal tick.

**Exact remaining quantifiers.** For every nonterminal reached case and every admitted extension of its present, eventual invocation requires excluding extensions with no subsequent commit. Unique selection additionally requires all progressing extensions to agree on the next offer or to be equivalent for the declared output. With exact pop, different letters can never be equivalent. Requiring progress at every proper prefix suffices for finite termination by descent, but does not give that agreement. The premises constrain the effect of an occurrence. They allow both omission and distinct progressing extensions. No equation on the common present alone can exclude either witness.
