# Investigation log · 2026-12-28

## 1 · A near rediscovery and the remaining gap

Dec 11 [Inevitability](../../3-studies/otherness/inevitability/README.md) asks which distinctions survive all later connections. Its boundary table cost counts possible response functions. Dec 13's demand for one procedure reading both outcomes is quoted in [the walkthrough](../../algorithm-20261223/ALGORITHM.md) Q129–130. The [register](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/) D4, D7, F15–16 distinguish recoverability from a verdict on one attained fibre. F20–22 supply the trace and shift. In the [Dec 17 evidence](../../5-conversations/20261223-drive-recovery-syntheses/Codex-Obelisk-premidnight-proof-antecedents-20261222.zip), L02-Foundations.factor/shift/minimal and L07-Governor.lean:1976 give factorization, closure under updates, then the all-word permutation criterion via finite return. Read from the archive, no Governor build claimed.

The [prehistory](../../recovery-20261228/reports/HOW-THE-BREAKTHROUGHS-BECAME-POSSIBLE.md) §§6–8 separates state and difference counts. The [Dec 21 chain](../../recovery-20261228/reports/Codex-midnight-to-morning-breakthrough-chain.md) F10–11 and [spine](../../recovery-20261228/reports/THE-OPERATIONAL-SPINE.md) §§I–III distinguish signed dimension, entropy and continuation. No reconstruction of missing Mini material. My first fully visible recurrence and the idea of faster growth from mixed commands were already in REVERSIBLE.md, including the Fibonacci example. The change here is to let the equivalence being preserved depend on the remaining suffix length, and count partial actions only where enabled. See [proof](README.md).

**Check.** Python 3.12.14. Built the consolidated fundamental-9d56c052 Rust sources in isolation with cargo 1.90.0, `cargo build --locked` (exit 0), placing [the stand-in](../../obl-20261223/obl/obelisk-core-stand-in/) at the manifest's relative obelisk-core path as in obl-20261223/obl/check.py. `obelisk-lang run Tail.obl` exit 0, six satisfied. Free next bit at output 0 with least false/true 0,1. Forced false at 1. The successor collision is 0,2. This checks the supplied tables only. The capacity proof is mathematical.

Next test the signed law at the pinned language head. A free reply and a forced reply may land on the same signed state. How large is that fibre and how does its price change if the last answer is all that is owed?

## 2 · The signed law

[Signed.md](Signed.md) proves the distance and capacity formulas on paper. The [language branch](https://github.com/WILLxORxBILLY/obelisk-everything/tree/b8e969c9557e1bc8e88e1162436ba6d407d86ddd/obl-20261223/checks) already has the signed state test in Futures.lean, unsigned dimension in Counts.lean and state counts in futures_checks.py. I read the definitions and ran the unmodified pinned file in isolation with `lean Futures.lean` using Lean 4.36.0, exit 0. The printed dependencies for next_good, fut_same, tell_apart, full_is_F22 and charges_F22 were propext, Classical.choice, Quot.sound. lf_own used propext, lf_BB none and start_good propext and Quot.sound. No sorry or custom axioms there. This does not formalize my distance theorem.

`python3 -I signed.py` exit 0. [Output](signed.log). Directly constructed legal successors by signed support update from the all-mark start, then took every incoming letter separately. Checked fibre size, shell multiplicities, reach time and exact individual demands at t=0…12 for n=1…4. A tempting monotonicity assertion on successive distances failed. Comparing distances two apart instead is enough and yields a positive recurrence.

`obelisk-lang run Fibre.obl` exit 0 with the same stand-in, seven satisfied. The signed.py fibre of (Z1,0) over the start has source IDs 0,1,2,5,6. After alone collides on rows 0,1 and needs five labels. Adding both Z statuses still merges 1,2. X1 and X1X2 together decode all five. The 2 in these input columns is a supplied code for free. Force requires Boolean answers, so the last two indicator columns are explicitly supplied Boolean tests. Can the two-probe observation be generalized without silently charging one bit for a ternary status?

## 3 · Possibility versus certain recovery

The seven successful tests suggested a guess that enough questions always identify the predecessor. [Recovery.md](Recovery.md) pinpoints when that fails. In `Futures.tell_apart` the conclusion is an r for which the two allowed predicates differ. That is weaker than disjointness. [Agreement.lean](Agreement.lean) proves the precise obstruction for adaptive experiments, including in the presence of state changes. No need for probabilities or a physical reading of the projector identity. [Replay commands and scope](REPLAY.md).

The original adaptive lower-bound idea of following the destination itself fails when c is queried. Keeping the larger surviving set of pairs works. At that checkpoint the next question was which families of more than two pairwise orthogonal states can be distinguished by one strategy of these questions. Pairwise tests may need incompatible first moves.

## Branch evidence

[First comparison](pins.tsv) and [second fetch](refresh.tsv) name exact revisions. Selected inspections, no archive-wide replay or claim of global priority.

* great-clarke is the topic sort (START-HERE). vibrant-mccarthy's READER-BRIEF separates historical instructions and evidence. charming-lamport continues moment collisions (NEW-RESULTS §19), and Turok's Hide.lean restricts sign triples via the product of the pair products. These have different tests for equality.
* modest-ramanujan's SEQUENTIAL-TRACES separates repetition from a forced selection. Its later NOTHING-SUPPLIED explicitly introduces reading N. Framework CHAIN steps 83, corrected 85 and 87 distinguish added items, repeat bookkeeping and parity from ordered history. Later 112 asks about carrying turns from both sides. None supplies a scheduler here.
* Algorithm Chain.lean bounded_futures_words uses a finite covering list and agreement through length minus one to obtain all-word agreement. The truncation construction keeps pricing the hardware after that partition stabilizes. The language lane supplies the exact signed law. The later Law.lean derives it from a specified table update. The pinned Futures file remains the dependency for the new proof.
* Shared-boundary OBELISK-RESEARCH and preservation/Principles.lean distinguish pooled histories and what one final record tells. Report parity moved beyond the prompt's d70cc5a to the six-state study, including Different.md on independent preparations. Geometry native/README distinguishes all-word acceptance from bounded separation on a real carrier, and intrinsic/README distinguishes observations from their weights. A finite signed carrier with adversarially possible replies poses a separate question.

## 4 · From pairs to families

[Families.md](Families.md) resolves the existence question by a bounded decision procedure, and the minimal counterexample by a witness argument. The key reduction was to remove a free question that breaks a commonly forced charge by explicitly transporting the whole family. This is stronger than simply discarding any question free on every candidate, which the proof does not justify. All results here are written proofs with a finite Shifts check. Compare the supplied charge turn F18 with the auxiliary transvection by a nonsingular sum used in the transport. The latter is an algebraic change of coordinates, with no enactment assumed.

Question at this checkpoint. On more than three wires, when all opposite witnesses conflict, can extra, differently prepared degrees of freedom make an otherwise obstructed quartet distinguishable? The dimension argument alone only makes the six witnesses independent. The n-step procedure decides any fixed instance. The three-wire necessity proof uses spanning.

## 5 · A free question can make a strategy possible

[Extra.md](Extra.md) resolves the preceding question. A single auxiliary plane is insufficient. Two candidate-dependent wires suffice. This also explains why the bounded search in Families.md must keep some questions which initially rule out no candidates. A remaining problem is a necessary and sufficient static witness criterion on general quartets beyond four wires, avoiding recursive strategy search. The opposite-edge test remains sufficient but fails to be necessary there.

## 6 · Which question preserves the power to act?

The [execution-selection study](https://github.com/WILLxORxBILLY/obelisk-everything/tree/a633699f71fa0ee615bd8b0d62ae6daad56552aa/new/execution-selection) characterizes permitted selectors given constraints. The later [N2 withdrawal](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0d069440effef9e851bd8f715b5cf6761f18f7fb/deep-pass-20261222/open-questions/NOTHING-SUPPLIED.md) invalidates the earlier claim of dynamics forced up to one bit. Its distinction between symmetry and pair-locality matters here. Also fetched framework cd0ae0e255e2fde48b6041ed42652afbfc437fc8 and checked that language remained at 762ea5d7028fc27bcff43f1c880caac456e218ba.

[Action.md](Action.md) asks to preserve every currently reportable function, a conditional requirement. I searched extensions of the five-wire example for a first question free everywhere that could eliminate alternative strategies. Two extra candidates suffice to leave just two first questions. The apparent tie has an exact symmetry. At the following decision the free answer is equivalent to the required action class. A global selector and actual occurrence remain separate. No minimality of this six-state construction claimed.

## 7 · A unique action, and the countermodel to compulsory motion

[Unique.md](Unique.md) answers the selection question for a specific bank. I tried to add a seventh individually identifiable source. The successful route instead adds a source inseparable from C. The six-state reporting tree survives intact and 56 loses its last witness between D and the new source. No natural symmetry can exchange 24 with 56 on this enlarged bank. [Unique.py](Unique.py) is an independent integer-vector replay. [Selection.py](Selection.py) verifies the connection to the six-state signed proof and transports the unique action across the full menu. [ActionLaw.lean](ActionLaw.lean) isolates the general implications. No universal derivation of occurrence follows. The distinction between one bank containing everything and quantifying over all restricted banks matters even for a fixed menu.

## 8 · The sharp reporting threshold

I tested whether the unique move was already forced by preserving every binary distinction separately. That conjecture fails. Even all ternary reports leave six common roots. [Joint.md](Joint.md) records the exact threshold, the 14 four-valued witnesses, and a general reason every proper coarsening of a pairwise separable quartet succeeds. The quantifier over strategies matters. A single fixed record remains closed under joint decoding as required by F15.

Open question. Can the minimum number of output values needed to force a particular question grow without bound as wire count increases? The seven-state witness establishes four, with no claim of a universal maximum or of minimal wire count for that phenomenon.

## 9 · Can the expression compel an event?

[Boundary and experiments](occurrence/README.md). I tried to use the dictionary's prohibition of idle states. The rebuilt theorem talks about a single operator. Native line composition even realizes a return. The exact test for positive history depends on which evidence is supplied. Next test the formulation that keeps every product, in the pending framework check F22Enacted. Does its per-query enactment survive a requirement of one continuing history?

## 10 · The price of keeping the products

[Exact reachability](occurrence/Majority.md). Testing a stronger quantifier than the pending F22 theorem led to an unexpected converse to the batch construction. Interchanging the roles of product and probe makes the count of each product visible in a sum of vote margins. That supplies a permanent obstruction. Filling out the batches proves it is the only obstruction. The verified singleton counterexample does not depend on allowing an expression to stop.

## 11 · Remove even the right to wait

[Progress](occurrence/Progress.md). In the original seven-source problem I excluded unchanged steps and required infinite play. The unique first question still leads directly into an eight-bank closed set under alternation. Every reply is legal for every source. The transport lemma gives the general reason and a necessary and sufficient progress condition. It does not derive a new law of nature.

## 12 · Exact time from future behavior

[Memory](occurrence/Memory.md). The current majority answer and the family of attainable displays forget different facts. The F21 response to each continuation recovers all counts. Restricting to actions preserving attainable displays leaves a possible error of one common offset, exactly on affine supports. One new product type suffices to remove that error. I checked the rank independently for every support on one and two pairs. The general proof uses ordinary character orthogonality. Open beyond this result is the cost in total acts of one adaptive reconstruction, as distinct from the optimal distinguishing suffix for two known alternatives.

## 13 · Replace perpetual alternation by complete coverage

[Tour and reversibility](progress/README.md). Coverage of every single question in minimum time still permits permanent delay. The signed family can even return after eight rounds with alternating replies. The adjacent swap was a stronger failure than expected. I checked connectedness of the agreement graph to rule out every nonconstant report, independently of the tree solver. This suggests studying which ordered blocks can force dimension growth. Background includes the previous transport and common-path results, Futures.lean at b8e969c9557e1bc8e88e1162436ba6d407d86ddd and the distinction between an admitted and a selected trace in F20.

## 14 · A backward calculation for every fixed schedule

[Signed requirements](progress/Backward.md). I first considered deleting blind transports with a separate sign change on every branch. Carrying requirements back through Futures.next gives an exact test on the original source, even on invalid reply strings. It also compresses every fixed program to simultaneous witnesses. On these seven labels a single bit may already require feedback. This differs from the four-output threshold for forcing the particular first question in section 8.

## 15 · Every local experiment can recur

[Blocks](progress/Blocks.md). The backward scan has exactly the same dimension as the forward scan. Moving one charge across a dimension formula proves it. A tempting shortcut comparing both sums to the entire span including c fails when both sides pair with c. Intersect the two updated sums separately with c-perp instead. The resulting equivalence gives an exact threshold. Even the recurrence of all feasible short signed blocks together can coexist with permanent failure to settle.

## 16 · Remove the known-support assumption

[Learning from present answers](progress/Learning.md). A singleton set of safe products can persist forever while the actual count grows unboundedly. At the opposite extreme an experiment can discover further certified actions. The translate test decides the initial question and a finite linear feasibility test decides guaranteed counting. I enumerated every nonempty display on 16 meanings by linear orbits. Two classes required new certified actions to count. The explicit two-probe argument verifies both. Integer witnesses and an independent checker remove reliance on the solver for the classification. The result concerns one controlled population and makes no autonomous schedule assumption.

Open questions. Can the linear feasibility criterion be replaced by a closed description in the geometry of Y for arbitrary dimension? For the signed law, can the distinction between merely visiting every local block and visiting each block from a specified current family be characterized without listing every family?

## 17 · Apply preservation directly to the expression's own future query

[The finite-answer theorem](preserve/README.md). D4 applied to F21 on unchanged continuation tests gives a decoder. The image of the new answer already sits inside the old one. Finiteness turns the decoder into a permutation and the shift turns its finite order into an actual return word. This is local to a single step. Prior work on preservation of original reports uses different cases in D4. The unchecked jump from a merely changed state to an irreversible one is eliminated. The proof also identifies the failure with expanding legal domains and with infinite answers.

## 18 · Make the preservation constraint bind

[Turn classification](preserve/Turns.md). Choosing an arbitrary permutation cycle could leave no unsafe alternatives. With a three-actor menu on two planes there are two active choices that immediately destroy a distinction and one uniquely preserving active choice. It remains unique forever. The Lean criterion classifies all total turn menus under the full-meaning reading. The adjacent crossing example uses the expression's own factors and can have arbitrary branching. The finite control on unrelated starting points required mutual recovery. The one-way implication is sufficient only with the shifted-image hypothesis.

## 19 · No preserving exception for a repeated product

[Majority antichain](preserve/Antichain.md). A display can be unchanged and all future displays still attainable while pairs of specified continuations split and merge. One batch by a chosen probe converts the preservation question into inclusion of two integer intervals with the same finite size. Lean checks the full assertion against the archived update and majority view. This resolves a possible confusion with section 16, where preservation counted available displays and allowed different ways to produce them.

## 20 · Compulsory differences need not give a compulsory report

[Two planes and nine states](obligations/README.md). The register makes the target a parameter. A stronger challenge comes from gamma-necessity-01a2913b, whose free-turn proof forces all comparisons from liveness and reuse on connected wiring. Keeping both requirements with two different components produces two incomparable minimum records. Even the relabeling objection fails since an edge and a triangle are structurally distinguishable. The exact 18 forced pairs have no nonconstant common report. Next isolate the general classification and what is forced by a continuing history itself.

## 21 · Complete classification on fixed wiring

[Components](obligations/Components.md). I lifted the archived ambiguity propagation to each component and deleted invisible steps from paths. The exact test for a compulsory pair now has a Lean proof. Across state orbits, intersections of record images lead to a weighted covering problem. A family of three pairwise possible mergers need not be simultaneously possible. The direct merger closure check includes all graphs on at most five actors from size two.

## 22 · Fixed expression, fixed operations and fixed display

[Survival](obligations/Survival.md). For the intrinsic batch family from the pending majority construction, first-step feasibility is already equivalent to indefinite simultaneous survival. Every maximal family forces a unique first product but the comparison-preserving symmetries exchange all of them. Once one family is chosen, every successful continuation has forced product-class frequencies. Even maximizing the number of whole displays left attainable gives multiple equivalent answers. The remaining research question is whether arbitrary pairs of continuations admit a comparable joint survival test beyond the batch family.

## 23 · Irrecoverability and eventual invisibility come apart

[Recurrence](obligations/Recurrence.md). For arbitrary pairs of finite continuations, a common preparation can revive any possible distinction after any finite past. Lean verifies the exact criterion. The separating margins are finite intervals, so infinite recurrence reduces to repeated visits to integer thresholds. Any subset of batch distinctions can recur exactly, including none or all, even along histories in which every finite positive action word recurs and exactly the same whole displays remain attainable. Each scheduled visit uses the archived single-probe batches to raise the margins that must diverge before adjusting the requested coordinate. This settles recurrence for the batch family and revival for all pairs. Simultaneous uninterrupted survival for arbitrary pairs in section 22 is a different question.

## 24 · Recompute what must be kept after each act

[Signed questions](capacity/Signed.md). The seven-input tour showed that an original report can be deferred. With five inputs even an initially attainable finest report can lose every permissible route to its delivery when preservation expands to cover newly obtained distinctions. The first preserving nonzero question is forced. On reply 0 there are 70 ways to increase common dimension. Two keep the original report and none keep all current binary reports. Verified against all 135 questions by signed updates and a separate integer calculation. No minimality assertion.

## 25 · Put F22 itself in the answer slot

[Crossing](capacity/Crossing.md). Retain the ability to distinguish two future words by some further common experiment, allowing the witness to change. Combine the F19 cycle with the pending majority law. Preserving this capacity now forces irreversible progress on every act, despite a reversible option at every state. Deleting the original pair command restores the escape. [Menu](capacity/Menu.md) also isolates a circularity. The three-command example has no self-consistent stationary menu at birth. Giving all three fixed products instead yields exactly one such menu at every state. The exclusion uses allowed experiments alone. The general emission lemma shows why no candidate emission can justify its own exclusion. Lean checks the full three-command theorem on the reduced model. The menu proof is written.

## 26 · What keeping a distinction costs

[Finite resolution and exact delay](capacity/Budget.md). The two readings of capacity meet at a sharp boundary. For finite commands and answers, keeping the full F22 distinctions while leaving the starting state irreversibly requires both losses and gains at every finite test horizon. The proof uses a finite endofunction in one direction and cancellation of future states in the other. Reusing a decoder forces a return block at the original state. This yields bounds along changing histories. The five-command model requires exactly one extra step of worst delay per individual action. Across a whole history the exact cost is the largest absolute margin shift. Lean verifies the finite-resolution and decoder reuse lemmas. Direct checks cover 12,300 delay witnesses.

## 27 · Genuine gain and irreversibility are independent

[Reversible motion](capacity/Motion.md). A single local Boolean read on an unbounded binary array suffices to separate the two. Every command can be inverted. Every preserving step gains a formerly invisible pair, and the inverse loses one. Generalizing to an arbitrary readable subset revealed a necessary correction. Inclusion of the old readable positions in the new ones is insufficient for periodic patterns. Changes to the relative background must also agree along periods. Lean checks the corrected criterion. The four combinations of strict gain and absence of undo are realized under explicit laws. The half-line example relies on permission to use all physical future tests. No claim of a mandated storage law or selection.

## 28 · Every defining equation survives a genuine loss

[Two mutually acting triples](dependence/Frames.md). Each command preserves all six mutual definitions and all future commands. Two words of length two separate on a comparison that controls the next update, yet merge in the full literal configuration after the command. This holds for every command at every state. The center of the group gives the exact condition for the relative comparison record. It is important to distinguish simultaneous equations, correct reuse and cancellation of a prior act.

## 29 · Let the expression's own permissions be the entire observation

[Guard theorem](dependence/Guards.md). The actual ordered contact law admits a sharp classification with only words that stay positive from both starts. A contact preserves all F22 word distinctions iff it changes no permission, equivalently the actor is a leaf. The proof clears the neighbors of a third actor using the same positive turns on both sides. Lean checks the finite theorem with no cardinal bound. [Length](dependence/Length.md) proves linear worst-case witness length. [Positive crossings](dependence/Three.md) isolate a four-state orbit where every positive action changes the future permission function, preserves the composite and loses a distinction. A and C agree on today's permissions, which makes checking the entire future important.

## 30 · Current state versus an operation used on several inputs

[Finite criterion](dependence/Context.md). The native reuse and reversible judgments can both pass while prefix cancellation fails. On finite reachable states with total commands the missing requirement is that the result identify the action on every reachable input, in addition to permutation commands. The least finite preserving refinement when possible has one value per transformation. [Exact counts](dependence/Cost.md) are 36 for the matching and 972 for the full triples. These are different records despite the coincidence between 36 and the number of literal starts.

## 31 · Revisit the earlier forced progress theorem

[Three incoming phases](dependence/Phases.md). I expected to bound the length of a run of preserving crossings with a fixed amount of supplementary memory. One crossing already demands unboundedly many extra values over some original endpoints. From the next phase k fixed and H−k current appends can give exactly the same result for every k. From the previous phase these are H+1 different results. The operation on all incoming phases meets the lower bound and makes even the reversible action safe. It is the minimum preserving refinement under reuse and a finite pure-crossing orbit. The three- and five-command formulas price the change of internal usage. Lean proves the implication and the single-step obstruction for the three-command model. None of the records or operational requirements has been promoted to a new primitive.

## 32 · When continued operation requires a distinction

[Criterion](existence/README.md) and [six-site theorem](existence/Hexagon.md). Allow either of the two schedules of the archived extinction network. The first column merger can choose any pair, but then every continuing history preserves the identity of the odd column. C and RCR stay distinguishable even through future movement alone, until precisely the point at which movement becomes impossible. Of 78 experiment pairs 33 must stay separated under full comparison, with no nonconstant common report on the 13 transformations. Lean checks the survival and two-reading results. The matrix classification is proved in writing and reproduced from the raw law. Requiring genuine change is explicit.

## 33 · The difference between two available alternatives can already be gone

[Closed contact tables](existence/Gamma.md). Apply the archived ready guard over all ordered pairs, with no waiting or external supply. An exhaustive census puts the first coexistence of indefinite and terminating histories at six ports. In a 15-port example every indefinite history preserves a difference between the future permissions of P and Q. A legal departure makes those permissions identical while both sends remain available. This compares their actual legal futures, with the underlying graphs still unequal. No assertion of fresh handoffs in this example. [Replay](existence/Gamma.py)

## 34 · Follow only contacts the expression has just produced

[Single missing pair](existence/Fresh.md). Under the archived new-contact condition, with no additional degree rule, every indefinite history chooses a receiver among the two initially nonadjacent participants and never changes it. All comparisons in the complementary clique survive forever. Lean checks necessity for arbitrary vertex types. Requiring only that every turn create a contact would fail.

[Operational cost](existence/Memory.md). Taking over from any surviving prefix needs four supplementary values above the current labeled graph. Retaining every continuing option takes 2(n−2) once underway. Directing the run from birth instead takes two values on four and five vertices and one from six onward, with a common labeled rule for all these starts at a given size. The distinction from anonymous selection matters. Checked on the closed graphs through nine vertices. The native four-slot witness has identical literal values after incompatible histories.

## 35 · A single preparation, four indefinitely distinguishable pasts

[First choice theorem](existence/First.md). All four histories in the memory obstruction can start at one identical expression. They return literally to it every three sends. Any two future sends recover the first choice without a clock. Reversing the next edge at the return can merge all comparison graphs, at the price of no further handoff. Lean checks the infinite-history and decoding claims in the three-value model. Native turns check the common return. At five or more sites the invariant receiver exhausts the compulsory report of any positive-length prefix. Two different first senders can merge in the full graph with recent openings at exactly step five. The proof uses walks without immediate reversal, with separate finite checks through nine vertices.

## 36 · One act can establish many distinctions

[The launch was already settled](origin/README.md). I returned to the witnessed reading and the argument from having a profile to having performed every entry. Under the adding interpretation with direct tests on present items, a last positive comparison can settle all but two of the original pair answers simultaneously, with none of the newly settled pairs ever directly tested. [Exact upper bound](origin/Establish.md) via an independent switch of group pairs. Lean checks the switching lemma. The finite search agrees through five items. The last bit resolves correlations among previously free answers, without creating more than one independent bit.

## 37 · Which acts does knowledge actually require?

[An exact certificate problem](origin/Costs.md). On an unknown table, allow comparisons between present positions and add each positive product as a fresh item. To recover the whole table one original contact per nontrivial component plus the pairs of isolates suffices and is necessary. When minimizing these contacts, some comparisons whose outcomes are already forced become essential for access. A construction and component obstruction give the exact cost. Independent minimization through four items and certificates through six. [Native collision](origin/Same.obl) shows that even two entirely informative histories with identical tables, replies and formal sums can have made different positive calls.

## 38 · Test literal self-representation

[Repetition theorem](origin/Triple.md). Grant the F22 converse for the whole linear grammar on the full domain of history words with F2 reciprocity and self-silence. A positive word and its turn by the origin give the same view once and twice, then opposite views on their third repetitions. The zero row forces a permanently silent continuation in this view. Lean checks both for arbitrary words. No execution is assumed compulsory.

[Two possible products](origin/Laws.md). Concatenation induces bilinear associative multiplication. The turn about the empty-word row rules out an invariant product even though it preserves the entire unmarked comparison table and fixes the origin. Mark a positive partner too. Exactly two laws respect every remaining linear comparison symmetry, in any finite dimension. They disagree on the threefold answer. Checked by enumerating all candidate tensors in dimensions two and four. The domain condition is stronger than encoded probes, and the two laws are consistency witnesses only.

## 39 · Present, known and actually used

[The next act](origin/Next.md). In the adding model every positive contact creates two new named pairs whose positive answers are already settled. After p positive acts with j further informative positives, at least p+1+j such pairs remain unperformed, even though no uncertainty about the whole comparison table need remain. Lean checks the counting induction. A native positive pair checks the underlying triangle. Requiring actual future use of each new item excludes finite completion. Requiring actual past testing of every present pair fails at *every* finite stage. Neither follows from the launch, witnessed past or having all the answers.

## 40 · A common invariant for recovery, force and irreversible steps

[The price theorem](invariant/Price.md). Use the binary critical number of the differences between an earlier F21 row and all the rows still reachable. With r ≥ 1 output bits and g paid changes a proof of exclusion exists iff r+g reaches this number. Even counting distinct codewords gives a sharp exponential bound. The number across a chain is exactly the minimum across its steps, and its thresholds describe when the set of forced answers strictly grows. [Lean](invariant/Price.lean) checks arbitrary shared reuse and [the path theorem](invariant/Path.lean) checks arbitrary binary views. Finite-test indistinguishability can survive an irreversible move on infinite orbits.

## 41 · Reversibility can change at fixed linear capacity

[Sharp cases](invariant/Sharp.md). The least number of surviving rows at price d is 2^d−1, with equality precisely for a punctured affine space. Two commands suffice. [Reciprocal realization](invariant/Reciprocal.md). Even with the history pairing reciprocal and self-silent, any finite nonempty set of nonzero binary vectors occurs as the differences of a single step losing just one state. Dimension six is minimal for an irreversible step retaining linear rank under those assumptions. The example becomes reversible with a single extra involution preserving every old comparison. In general an odd sum of continuation operators can restore the earlier row exactly when one parity cannot certify loss on a finite system. [Checks](invariant/Reciprocal.py) · [Output](invariant/replay.log).

## 42 · Indefinite activity and protected experiments

[Structure theorem](invariant/Motion.md). In the finite, fully XOR-realizable [history-as-probe model](origin/Triple.md) a row admits indefinitely many genuine changes iff a reversible word can flip its current view. The ideal T spanned by differences of units determines every suffix pair that must remain distinct on those runs. Within a directly indecomposable factor only path algebras of oriented cycles truncated after a positive odd number of laps allow protected nonunits. There can be four pairwise protected experiments with no common nonconstant report on the whole domain. [Exhaustive small laws](invariant/Motion.py) · [Output](invariant/replay.log). A four-dimensional example refutes the flip implication without actual closure. No requirement to act is introduced.

## 43 · Computing reachability by reversible actions

[The reduction](invariant/Dual.md). Under the hypotheses of §42, all binary characters correspond exactly to words moving half the rows. Such a word flips the answer wherever it acts, commutes with every word, and undoes itself. The set M of those that move a row can only shrink. Reachability from y to arbitrary x is equivalent to M(x) ⊆ M(y) for all x precisely when y stays distinct from zero throughout all indefinitely changing runs. The protected classes ordered by reachability form a Boolean cube. Every irreversible loss ending at a protected experiment has a reversible test that goes permanently inactive. A seven-state example with both ends live defeats the reduction without closure. [Lean](invariant/Half.lean) proves the underlying displacement identity and its operational consequences without finiteness or closure. [All-pairs checks](invariant/Motion.py) include exact certificate counts and rederive [both](invariant/Four.obl) [tables](invariant/Half.obl). [Replay](invariant/replay.log).

The open boundary is the actual set of words. For a reciprocal system whose rows only span the algebra, precisely which smaller sets of executable effects still give a complete reversible test for protected experiments? Mere linear span fails by §§41–43. The general price theorem remains applicable on either side of this boundary.

## 44 · The unique necessary tests without word closure

[Local theorem](sparse/Boundary.md). In the actual word monoid a multiplicative movement test is exact from y iff yS is a two-sided ideal and the principal upper set of every minimal excluded Green J-class occurs as a test. Each whole bit table is forced. For operations with a single nonzero displacement the word row is forced too. The criterion distinguishes a failed multiplication law, a failed linear relation and a missing word. This addresses the boundary left in §43. [Lean](sparse/Boundary.lean) checks finite descent, uniqueness of a witness bit and the equivalence for any finite monoid. [Output](sparse/replay.log).

## 45 · Sharp cost of supplying missing tests

[Minimum extension](sparse/Completion.md). Keep the old monoid, view and reachability answers from specified sources. Exactly two obstructions prevent any extension making the thin tests complete. If neither occurs there is a unique minimum-state extension up to relabeling. The minimum possible rank is N+2h for h mandatory bits outside the old span. For one protected source y, retaining protection as well is possible exactly when every z killing y belongs to yS. [Checks](sparse/Completion.py) include 7→9 states at constant rank, 9→15 states gaining two dimensions and a product gaining four. [Table](sparse/Stack.obl) · [Output](sparse/replay.log).

## 46 · Arbitrary reversible movement and restored readings

[All units](sparse/Units.md). Without the multiplicative restriction the exact criterion is two-sidedness and a probe fixing y but moving a representative of each minimal excluded left class. [Lean](sparse/Units.lean) checks the general stability version. The paired-algebra argument supplies stability from two-sidedness. [Enumeration](sparse/Verify.py) checks 71,787 sources. [Literal half](sparse/Hazards.md) can fail even for an involution at a protected live source. [Restored readings](sparse/Observations.md) give distinct necessary and sufficient conditions, with sharp small separations. [Native example](sparse/Move.obl) · [Replay](sparse/replay.log). Further sharpening of §45 by a minimal idempotent argument shows [protection survives automatically](sparse/Completion.md#a-stronger-consequence-for-a-single-source) when supplying the required tests for just one protected source.

## 47 · Beyond the cube

[Global theorem](sparse/Lattice.md). For all sources, exactness by the one-displacement tests is equivalent to a Clifford monoid with idempotents separated by those tests. With silent zero the protected order can be any finite lattice, including nondistributive examples. One bit per join-irreducible of the full order is forced. A construction by toggling subsets attains the minimum state count and rank, with rigidity even if only rank is minimized. A separate bound is sharp for the protected order alone under the global test. [All 50 small lattice orders](sparse/Lattice.py) · [Recorded checks](sparse/replay.log). The cube of §43 required full word closure.

The remaining distinction is observational. Exactness of the row movement rule can be decided from the action table. On a single unknown state an experiment may expose only a displayed answer. §46 decides exact recovery with undo, but does not yet minimize adaptive experiment length on arbitrary noncommuting systems.

A final strengthening of §44 is that **any decoder** using those multiplicative movement bits forces the same criterion. If x passes inclusion then x and the reachable yx carry the same record. An omitted mandatory bit gives a specific indistinguishable pair. [Lean](sparse/Boundary.lean) now checks this equivalence too. For unrestricted movement the [arbitrary-decoder test](sparse/Units.md#allowing-any-decoder-of-movement) uses equality of stabilizers.

## 48 · From a forced description to a missing action

[O22.1 and the actual word test](generation/README.md). From the empty history, even an adaptive implementation of a global toggle requires its implementing word. [Seven recurrent states](generation/Witness.md) give a sharper failure. Every nonzero state can alternate visibly forever, every nonzero experiment is protected, the bit can be read in two steps, yet no adaptive experiment with the old display and commands can recover it while restoring the original unknown state. Seven is minimal with the nonzero promise and recurrence as stated. [Lean proof](generation/Barrier.lean) · [Native test](generation/Missing.obl) · [Replay](generation/replay.log). F4 and F18 still compute the precise missing profile.

## 49 · An intrinsic program for the whole minimum extension

[Old questions suffice](generation/Profile.md). A native F18 turn commutes with every left context exactly when its nonzero comparison bit is multiplicative. Even outside the linear span, two families of XOR differences erase the changes caused by **all** multiplicative toggles while still determining the entire square row and hence the controlling bits. Thus the state count in §45 needs only the old-suffix component. F4/F9 can implement every required toggle on given response tables. This does not provide access to those tables on a single trajectory. [Lean proof](generation/Square.lean) · [Native one-product example](generation/Program.obl) · [Checks](generation/Profile.py) · [Output](generation/replay.log).

## 50 · The exact obstruction to generating an actor by contact

[Turn orbit and label bound](generation/Actors.md). F19 conjugation gives an exact test for synthesis by turns. Adding old shifts of new profiles creates the missing seven-state axis. Nevertheless there are 6·2^k+1 state examples needing exactly k admissions of otherwise unavailable XOR results as actors, even granting arbitrary turns, products of generated profiles, retention and reuse. This counts a conditional generation resource, distinct from F4 query cost. A connected comparison graph can also fail under turns and old shifts by an adaptation of the archived quadratic invariant. [Lean support bound](generation/Grades.lean) · [Checks](generation/Actors.py) · [Output](generation/replay.log).

## 51 · A forced local implementation with the global operation still absent

[Uniform preparation](generation/Local.md). Two actual histories comparing positively and differing by the mandatory bit are equivalent to the existence of old words e,w with e idempotent, w²=e and w implementing the exact effect on every prepared state xe, preserving the bit. In the finite word-step model, with a missing global operation and at least one indefinitely changing history, inevitable use even once is equivalent to eventual use at every change. Every nonsingleton class of mutually reachable states must be a matched pair. Only the indicator of live states can be forced this way. Two minimum six-state systems agree on all named pair comparisons but differ in inevitability. [Lean](generation/Local.lean) · [Checks](generation/Local.py) · [Replay](generation/replay.log).

The distinction left open by these results concerns the domain of execution itself. The profile program, actor closure, and conditional local implementation answer different versions of O22.1. None supplies a rule that causes a program to execute merely by being definable. The count in §50 is exact for the stated closure, without charging ordinary XOR calculations on readings.

## 52 · Nonconstant liveness supplies a universal stop

[Theorem](continuation/End.md). In the reciprocal, self-silent total word model, one row incapable of indefinite genuine changes suffices to produce an absorbing zero word, with no finiteness or XOR closure hypothesis. After every live prefix there are both infinite and finite maximal changing runs. If a single word reports the exact live bit as its final display, one use always kills that capacity and two reach zero. This goes beyond the stopped-prefix argument in the earlier occurrence study and applies even under maximality. Four states suffice, including a positive start and an actual reversible measurement of the same bit. [Proof in Lean](continuation/End.lean) · [Native comparison](continuation/Fork.obl) · [Output](continuation/replay.log).

## 53 · A self-test may have too much to remember

[Criterion and minimum extension](continuation/Monitor.md). In an extension retaining old products, displays and capacity for indefinite change, a direct reporter of that capacity can exist exactly when the table t ↦ L(xt) cannot itself undergo infinitely many changes. In finite systems it must be constant within each class of mutually reachable states. The written construction attains the minimum number of states, using one new ideal with all products inside it zero. A twelve-state system computes the bit by XOR but excludes even an extension with a direct reporter. An always-correct finite prediction of the actual future may finish only on the dead side when both sides exist and subsequent choices remain unrestricted. [Lean necessity](continuation/Monitor.lean) · [Checks](continuation/Check.py) · [Output](continuation/replay.log).

## 54 · The exact cost of requiring continued activity

[General criterion](continuation/Guards.md). For arbitrary allowed changes, retaining an option at every originally live state and deleting all live-to-dead changes is necessary and sufficient to ensure every maximal path from every live start is infinite. The least restriction may require knowledge of the state. A ten-state example rules out all fixed word menus. Even restricting changes to positive comparisons can allow a final positive act reporting the capacity for indefinite change. In the unrestricted shared-word model, no single final display in a nontrivial system can even answer whether one more change is possible everywhere. [Lean](continuation/Now.lean) · [Checks](continuation/Guards.py) · [Output](continuation/replay.log).

## 55 · Knowing one can move can be harder than knowing one can keep moving

[Exact costs and classification](continuation/Cost.md). In a finite XOR-closed history algebra of dimension N with dead subspace of dimension d, testing capacity for endless change requires N−d independent binary readings, one more with restoration when d>0. This is at least N/2, with equality exactly for products of the four-state example. The four-state example alone admits a single linear answer. Testing whether even one change is available costs N and is impossible with restoration for d≥2. Written proofs use the earlier unit-span theorem. [Two copies in the evaluator](continuation/Two.obl) · [Checks](continuation/Cost.py) · [Output](continuation/replay.log).

## 56 · When a reversible test creates the activity it reports

[Self-consistency theorem](continuation/Feedback.md). An extension admitting one executable turn that moves exactly where indefinite change is possible exists precisely when closing the live set under products and factors avoids zero. All possible answers on old states follow from the same criterion. Five old states are necessary and sufficient for ambiguity when there was already activity. With finite XOR closure only the four-state example admits a solution, and the turn already exists. Unique self-consistency still permits a finite maximal history. [Checks](continuation/Feedback.py) · [Output](continuation/replay.log).

## 57 · The first event, including recursive proposals

[Source audit and proof](events/Start.md). The later ledger on modest-ramanujan, checked at 12d4219bfc239ed085a4c3f38200dcbac9b9b1e6, withdraws the derivation of a performed witness. Applied to simultaneous occurrence equations, F16 needs both a fixed point and a nonempty demand at empty performance. For arbitrary positive implications, the individual events forced are exactly those with well-founded proofs. The original four-port XOR verdict holds on its two performed cases. Adding the untouched state and an undo destroys recoverability of occurrence even from the actual full comparison graph. [Lean](events/Start.lean) · [Native turns](events/Untouched.obl) · [Output](events/replay.log).

## 58 · The exact overlap between event counts and the present

[Classification](events/Counts.md). With every positive directed slot turn permitted, no nonconstant function of the directed counts is determined by the present comparison graph for all histories. Full slot profiles add just one parity per isolated edge. If only graph-changing turns count and are permitted, the graph instead retains only the three actor parities in each three-slot component. A five-turn return corrects a single count parity at a time. Separately, even an ordered product of fixed monoid labels recoverable from the graph is trivial under the unrestricted menu. [Native five-step return](events/Five.obl) · [Lean](events/Counts.lean) · [Checks](events/Counts.py) · [Output](events/replay.log).

## 59 · A permanent product need not identify an origin

[Possible histories and required comparisons](events/Birth.md). If positive comparisons add fresh positions permanently, changing the initial supply absorbs any prefix. In a nondegenerate binary alternating space of even dimension n≥4 with every nonzero profile present once, n+1 supplied items are necessary and sufficient. The resulting interval of history lengths runs from zero through 2ⁿ−n−2. In dimension four the 1,296 minimum supplies are exactly spanning trees on six points. With a known initial set, forced contacts are characterized by proper closed subsets after removing the questioned contacts. [Lean criterion](events/Birth.lean) · [Checks](events/Birth.py) · [Output](events/replay.log).

## 60 · The recoverable past and the cost of reading it

[Occurrence invariant](events/Marks.md). A marked event family is readable after every word iff its absence indicator factors multiplicatively through the actual rows. Under finite XOR closure these are exactly losses of invertibility in chosen components of the semisimple quotient. For components of sizes n over fields of binary dimensions r, the fixed cost sums rn² while the adaptive cost sums rn(n+1)/2. Returning every input to itself costs exactly one extra reading in each case. Fixed and adaptive cost proofs use perfect pairing and counting of affine fibers. [Lean reduction](events/Marks.lean) · [Binary two-by-two example](events/Marks.py) · [Output](events/replay.log).

## 61 · A forced interaction even when every position could have been supplied

[Existence and origin](presence/Origins.md). F1 availability, launch and a query actually being used give different evidence. Under permanent production, assume only an inclusion-minimal starting supply. Every named item can be a supplied item. A particular pair must have acted exactly when it alone can produce a profile present at least twice. That lower bound needs only that at most one copy was supplied. [Lean lemmas](presence/Seeds.lean) · [Four-position case](presence/Twins.obl) · [All tables through six](presence/Seeds.py) · [Output](presence/replay.log).

## 62 · One reusable temporary position separates recognition from generation

[Sharp bounds](presence/Space.md). A connected table on 2^(r−1)+1 distinct items takes r binary readings to distinguish, 2^(r−2)+1 supplied positions for permanent production and r+1 positions with one temporary. Unlimited temporary space does no better in supply size. At the optimal supply the number of single-use temporary products is exactly 2^(r−2)−r. With reuse the optimum is linear in r. The exact constant is open. [Native check](presence/Spare.obl) · [Two schedules](presence/Space.py) · [Output](presence/replay.log).

## 63 · From a positive table entry to an actual positive reply

[Exact cost](presence/Witness.md). For hidden symmetric self-silent inputs promised rank at least 2s, the difference between naming and obtaining a positive test is one call. A minimum cover gives the exact bound even with adaptation. The bounded-rank alternating matrix theorem determines its size τ. With b stored bits, p nonlinear products preparing them and w fresh calls needed to witness a positive, b+p+w≥τ. The whole tradeoff is sharp for one bit. [Lean reduction](presence/Witness.lean) · [Native four-position table](presence/Prior.obl) · [Independent checks](presence/Witness.py) · [Output](presence/replay.log).

## 64 · Rank six is the first ambiguity in counting permanent acts

[Threshold and exact interval](presence/Duration.md). Under irredundant supply the number of positive productions is the rank of the present triangle relations through comparison rank four. Proof by reduction and exhaustive enumeration of the 156 subgraph classes of K₆. At rank six a connected table of eighteen positions has 8,974 irredundant supplies of size seven and two of size eight. Gluing copies gives exactly 10k through 11k possible acts in one connected expression. [Native histories](presence/Duration.obl) · [Checks](presence/Duration.py) · [Output](presence/replay.log).

## 65 · Supplied here, produced earlier

[Origin across a boundary](lineage/Interface.md). D3, F13 and native type checks preserve the difference between an input and a derived term. It need not identify the history before delivery. For n supplied values with positive partners all 2ⁿ upstream origin masks are consistent with the same received values. The actual upstream acts may even be fixed, varying which occurrences are delivered. No implicit cast of a generated profile to a port is assumed. [Lean](lineage/Interface.lean) · [Native case](lineage/Interface.obl) · [Type checks](lineage/TypeCheck.py) · [Output](lineage/replay.log).

## 66 · A necessary starting item invisible to every additive test

[Complete origin constraints](lineage/Supply.md). Without irredundancy or a specified supply, a nonempty set meeting no productive triangle exactly once must already contain a supplied item. The minimal such sets give all clauses on possible origins, including after partial disclosure. For six disputed positions the six outside supplies can span the entire space and all additive production equations can determine the six inside values, while no first production can occur there. Six disputed positions and comparison rank six are sharp. [Lean](lineage/Supply.lean) · [Native histories](lineage/First.obl) · [Enumeration](lineage/Constraints.py) · [Output](lineage/replay.log).

## 67 · Every origin reversed

[Exact differences between origins](lineage/Masks.md). With distinct profiles, all origins can reverse at eight positions, or ten if every production uses only supplied items. Both examples preserve the initial pattern and the count. Both sizes are minimal. A proposed set of disagreements is attainable iff it contains no entire tree component of the incidence graph of productive triangles. Equal counts add just even cardinality. This gives sharp parity storage bounds, including the case when the total count is retained. General written proofs and exhaustive comparisons through six positions. [Eight](lineage/Path.obl) · [Ten](lineage/Pentagon.obl) · [Checks](lineage/Masks.py) · [Output](lineage/replay.log).

## 68 · Knowing both rigid endpoints

[Rigid initial and final pictures](lineage/Rigid.md). Every position can be identified by its neighbors' degrees in each picture. Yet 68 starting sets give the same final picture, including two disjoint sets. Twelve is minimal for a complete reversal with rigid initial and final tables. Connecting k blocks gives exactly 36ᵏ possible starts on 12k final positions for k ≥ 7, with both pictures connected and rigid. This isolates the missing association between times even in the absence of any permutation symmetry. [Native histories](lineage/Rigid.obl) · [Computer-assisted counts and checks](lineage/Rigid.py) · [Output](lineage/replay.log).

## 69 · Return to T03 and the 7:43 target

[Independent F18 certificates](beal/Experiment.md). Rebuilt all 35 reported conditional matches plus 1, 2, 3, 4, 6. The recovered viewports lack the original weights. Through nine we re-solve the later pickup supports. From ten on we test a common family of columns with coupled positive odd lengths. [Solver](beal/Certificates.py) · [Results](beal/certificates.log).

## 70 · Exact F18 attainment for all m, with a sharp cap

[Proof](beal/Proof.md). Every conditional infinite reference law has a positive independent count mixture through 2m. Derived a Newton polynomial for the target and a scaled spectral system with a Gaussian bound on its entries. All 3,317 representative inverse rows pass exact residual inequalities including both infinite boundaries and omitted entries. The TV error is exactly the tail. [The minimum cap](beal/Budget.md) is 2m−1 through four, 2m thereafter even for domination alone. [Lean](beal/Bounds.lean) checks the final implications of the residual inequalities. [Cross-checks](beal/Cross.py) · [Output](beal/proof.log).

## 71 · From the matched law to predictive memory

[Length alternatives](beal/Memory.md). Both signs of the matched spectrum force at least 3m/4−O(log m) possible counts in every conditional match. Selection entropy remains bounded, but a bounded-depth fair-bit sampler is impossible from m=2. The [clock](beal/predictive/Clock.md) has 2m+1 predictive states for m≥5. [Minimum memory and stability](beal/predictive/README.md) reconstruct the deterministic quarter turn and sharpen the stationary entropy and prediction bounds. [Periodic competitors](beal/predictive/Cycles.md) give the moment ordering. [Lean](beal/predictive/Reversal.lean) · [Checks](beal/predictive/replay.log).

## 72 · The 10:47 prime obstruction and a decoder at the parity bound

[Ordinary moments](beal/prime/README.md). Reconstruct the triangular bound with p≥5, p ∤ m, 0<m<p(p−1)/2, and the additional-power argument at smaller odd primes. Preserve the different log condition for periodic competitors. The 7 versus 15 discrepancy is 48/7. A [moments-only decoder](beal/prime/Decoder.py) works at the parity exclusion itself, including even rivals, by centering and searching the binomial scale. [Lean](beal/prime/Moments.lean) checks the arithmetic implication and small sharp witnesses. [Checks](beal/prime/replay.log).

## 73 · Native replay and independent controls

[Native checks](beal/Native.md). All 256 two-pair actor-input outcomes evaluated natively. The resulting 15-plane table gives the exact (3,0,24,64)/91 length certificate, checked in [Lean](beal/Count.lean). All 28 new native judgments passed and were individually reversed. Rechecked the separate pickup QuarterTurn and B16SevenAll sources. The archived B16-decoder Boolean derive mismatch is reproducible, and a lossless 18-bit recoding passes with bidirectional coverage. [Full replay](beal/replay.log) · [Study index](beal/README.md).

## 74 · Rebuild the three contact inequalities

[Independent contact proof](finster/cells/README.md). At af428fa8 the series tail uses a finite observed ratio. A weighted norm at 0.01002 and new directed chord checker give a rigorous $2^{-17}\rho^2$ bound on both lower strips and the positive upper strip. [Native replay](finster/frames/original.log) covers all 132 archived judgments and each reversal. The general bulk comparison remains separate.

## 75 · Split spectral rigidity from the remaining inequality

[Independent kernels](finster/kernel/README.md) · [Geometry](finster/geometry/README.md) · [Range](finster/range/README.md) · [Lean](finster/lean/README.md). Two exact angular computations and integer tests at rational endpoints give a positive scalar remainder. It controls distance to word spectra assuming only non-strict bulk comparison. Separate unconditional proofs give sharp S and T on that orbit, the exact unrestricted lower-budget segment, and a sign-cube perturbation excluding every budget above 9/80.

## 76 · Isolate a false upper bound and close the entire local theorem

[Exact Newton counterexample](finster/bulk/README.md). The one-step examples fail in both fast and strict builds on different inputs. [Lean](finster/bulk/Root.lean) verifies the returned rationals lie below real roots. This refutes the enclosure, not the variational claim. Corrected the sign in the free-vertex derivative in the first local audit and replayed all checks. A [cubic Bernstein argument](finster/cells/strip.py) now covers every remaining spectral weight in the .01 neighborhood. [Historical certificate audits](finster/history/earlier.md) · [NINE and TEN](finster/history/middle.md).

## 77 · Recover the extra two-pair observable

[The six frames](finster/frames/README.md). Native F18 gives the graph action and an extra 5/8 eigenvalue. Exact Beal selection leaves bias in a sharp interval for every cap. [Lean dual inequalities](finster/frames/Modes.lean) · [Counts and entropy optima](finster/frames/bridge.log). At squared radius one this yields a family of constrained minimizers with $T=1/15+\lambda^2/120$. At squared radius two resampling increases both S and T. A common transport changes neither. The arbitrary-m support problem is unchanged.

## 78 · Move the supporting multiplier

[A new kernel perturbation](finster/interval/README.md) fixes both null spaces, matches all three values and first derivatives, and passes both exact and directed tests at $1/8\pm10^{-6}$ within the .01 neighborhood. This gives a quantitative penalty for size deviation and a conditional transfer theorem for any strict exterior margin. [Checks](finster/interval/replay.log) · [Lean scalar implication](finster/interval/Stability.lean).

## 79 · Remove the radius restriction for a thin band of split spectra

[All radii](finster/band/README.md). The sign correction improves from $\sqrt U/2$ to $(\sqrt U-\sqrt V)/2$. A two-coordinate enclosure and cubic spectral check prove the supporting and stability estimates for arbitrary radii with small offset and splitting, including mixed radii and noncompact laws. [Lean](finster/band/Sign.lean) · [Replay](finster/band/replay.log). Larger splits outside the .01 theorem remain open.

## 80 · Remove the largest-root computation

[Two elementary bounds](finster/residual/analytic/README.md) and [Lean identities](finster/residual/analytic/Chord.lean) replace the quartic optimization by a determinant chord and a capped quadratic. The [exact singular witness](finster/residual/analytic/example.log) separates the bounds. This is a reduction of the remaining global comparison.

## 81 · Isolate the exact residual domain

[Domain and boundary proof](finster/residual/domain/README.md) with [Lean](finster/residual/domain/Maps.lean) reduces the initial closed intersection test to one exact witness. It leaves 734 shapes and 269,745 pairs, including two boxes meeting the shape domain at only one point each. [Interactive spectral explorer](finster/residual/domain/domain.html) and [starting frontier, ten words, competitors and Beal frames](finster/residual/atlas/README.md) distinguish analytic results from sampled measures. The visual atlas records the frontier known at the start of this continuation.

## 82 · Independent true cost near equality

[Exact equal-shape slices](finster/residual/atlas/slack/README.md) bound the actual normalized gap over all admissible w and splitting at d = 0 in three block orientations. The orders at contact are quadratic for aligned or opposed blocks and linear for transverse blocks. [Exact coefficient ledger](finster/residual/atlas/slack/bernstein.csv) and [interactive comparison](finster/residual/atlas/slack/index.html). [Lean interpolation lemmas](finster/residual/proof/Chords.lean) check the rational curvature step and chord maximum of the separate box verifier.

## 83 · Close the global Finster comparison

[Proof](finster/residual/proof/README.md) · [Ordered ledger](finster/residual/proof/ledger) · [Full replay](finster/residual/proof/check.log) · [Weakest-case arithmetic](finster/residual/independent/final.log). All 269,745 unordered base pairs passed. The normalized slack on computed leaves is at least $2^{-35}$. The remaining leaves are excluded or covered by the contact theorem. The independent partition of the largest case also passed. The chord note now explicitly distinguishes the slope condition from the chord itself, as the verifier does.

## 84 · Arbitrary measures and the neighboring optima

[Global conclusion](finster/residual/README.md) · [Offline atlas](finster/residual/results/Finster.html) · [Replay](finster/residual/Replay.md). The arbitrary-measure theorem follows from the certified comparison and spectral reserve, including uniqueness at budget $9/80$. The multiplier interval contains $1/8\pm2^{-45}$. The [joint 52-atom problem](finster/residual/results/Neighbors.md) has exact W interval $[1/36,1/6]$ and an additional budget transition at $29/320$. The [60-atom theorem](finster/residual/results/Six.md) uses the six Beal stars and separates pointwise resampling from a shared transport. The full unrestricted endpoints and general Beal support question remain open.

## 85 · The incidence invariant and the higher-spin obstruction

[Structural audit, bundle 02](finster/structure/README.md) · [Atlas](finster/structure/atlas/Structure.html). The angular Gram constraint is projection onto a six-vertex incidence space. Its diagonal polytope has twelve vertices. A vanishing exterior product selects the stars. In other even dimensions with a nontrivial odd factor, a same-spectrum swap improves both costs of a maximum frame. Exact Beal selection fixes the negative comparison mode of the entire Gram feature and leaves the positive mode adjustable.

## 86 · A new neighboring phase and a limit on pair proofs

[The 16-point competitor](finster/structure/probes/README.md) defeats the unrestricted lower candidate at $1/36$. The interval on all 26 rays with arbitrary radii is exactly $[7/172,1/6]$. [Harmonic obstruction](finster/structure/shell/README.md) and [infinitesimal rigidity](finster/structure/shell/Compact.md) separate the best pair proof on single shells from actual optima. [Transfer](finster/structure/bridge/README.md) increases the global guaranteed half-width to $2^{-39}$ with a linear exterior penalty. The unrestricted multiplier endpoints and the sharp general Beal selector support remain open.

## 87 · The sharp three-plane theorem

[Report 14](finster/support/triples/README.md) breaks the continuous PSD pair barrier down to $7/172$ for every common balanced radius, with equality only at W or D. The corrected transverse density and harmonic tail supersede Report 11's tail checks. [Report 15](finster/support/mixed/README.md) handles independent radii without bounds, conditional reversals on a stated range, and the unrestricted compact test. [Report 16](finster/support/codes/README.md) gives a simultaneous two-star reduction, three-star obstructions, a hyperplane exclusion and the sharp D insertion range.

## 88 · Whole supports and observable records

[Report 17](finster/support/split/README.md) proves collective local stability including split spectra. [Report 18](finster/support/mark/README.md) separates iid samples from shared F18 counts and the specified attempt clock. [Report 19](finster/support/rank/README.md) rules out index-ten improvements for balanced spectra or normalized determinant at most one. [Bundle 03](finster/support/README.md) · [Atlas](finster/support/atlas/Support.html) · [Replay](finster/support/Replay.md). The unrestricted lower switch and general sharp Beal support remain unresolved.

## 89 · One common sampling law

[Reports 20–21](finster/joint/README.md) extend the rooted comparison to conditional angular moments, construct an exchangeable four-plane law incompatible with iid sampling, and cover arbitrary balanced radii under a sign ratio of at most 19. [Report 24](finster/joint/mark/README.md) detects impossible shared counts from lag-two records and solves the conditional radial transition for the F18 frame.

## 90 · Size cutoffs and split spectra

[Report 22](finster/joint/split/README.md) excludes every split insertion into W. [Report 23](finster/joint/rank/README.md) proves the pure action theorem on ten shapes and the weighted triple count for split spectra. [Report 25](finster/joint/tube/README.md) pays for splitting quadratically in an explicit spectral band. [Report 26](finster/joint/cutoff/README.md) gives finite upper cutoffs for the whole balanced search and a weighted bound for split lists. The unrestricted crossing remains open. [Atlas 04](finster/joint/atlas/Joint.html) · [Replay](finster/joint/Replay.md).

## 91 · What survives a shared context

[Reports 27–29](finster/descent/README.md) reproduce the balanced sign lift and its angular price, characterize minimum-design mixtures with a single cubic test under extendibility, separate labeled and unitary observations, and determine exactly how long the false plane pairs can extend. The marked F18 experiment gives disjoint collision intervals under independent counts, shared counts and retained frames.

## 92 · When the cap is empty

[Report 30](finster/descent/interleaved/README.md) uses a symmetric-cube constraint on one common measure to exclude the entire interleaved region with a strict premium. [Report 31](finster/descent/flags/README.md) adds an ordered eigenvector count, the obstruction at opposite-sign resonance and a test after removing complete frames. A general cheaper law or global proof at the lower crossing remains open. [Atlas 05](finster/descent/atlas/Descent.html) · [Replay](finster/descent/Replay.md).

## 93 · Joint ports at the boundary

[Report 32](finster/boundary/ports/README.md) classifies which configurations split under a change from orthogonal to unitary equivalence. Six factors suffice and are necessary in general. A separate cycle sign realizes the predictive quarter turn. The unsigned five-spoke question separates frame retention, shared count and independent counts. The shared minimum has unique count support {0, 2, 43} in the uncapped two-pair experiment.

## 94 · The entire balanced band and a split exclusion

[Bundle 06](finster/boundary/README.md) proves the crossing for arbitrary dependence between radius and plane throughout the balanced band, a strict radial margin, and a quantitative transfer to split spectra. It also proves unrestricted probe bounds for both contacts, a common square and cube constraint on every residual, and an obstruction to extending the same rooted estimate by any continuous positive semidefinite correction. The unrestricted sign remains open. [Atlas](finster/boundary/atlas/Boundary.html) · [Replay](finster/boundary/Replay.md).

## 95 · The third draw and sharp cap equality

[Reports 38–42](finster/triple/README.md) retain products of conditional rows and actual leaf costs. The all-radius conditional theorem has a quantitative penalty for radial mixing. The sharp cap bound forces a five-point simplex at demicube saturation. Split estimates and effective rank restrictions apply beyond the balanced band. The signed row test alone has an exact obstruction.

## 96 · Unbounded high side

[Report 43](finster/triple/upper/README.md) proves the crossing for arbitrary dependence between balanced radii and planes when every squared radius is at least 5/2. Only D attains the target there. The analytic reduction and 10,980 exact coefficient signs also give a quadratic transfer to split spectra. Cross terms of general mixed laws remain open. [Atlas](finster/triple/atlas/Third-draw.html) · [Verification](finster/triple/Replay.md).

## 97 · Fourteen anchors and a mixed-radius operator

[Reports 44–47](finster/cross/README.md) extend near-cap rigidity to split spectra and prove a two-sided comparison about the demicube with one radial cubic term. There are separate all-radius tests for the singular sector, signed harmonics and effective rank. Independent checks replay all 49,606 Bernstein signs of the two-sided comparison and split reserve.

## 98 · Uniform isolation and sharp reuse ranges

[Report 48](finster/cross/isolation/README.md) gives an existential neighborhood of each solved spectral range and a sharp fourth-power stability estimate. [Report 49](finster/cross/selector/README.md) distinguishes three F18 protocols by the mixed cubic moment while proving that all their actual prices exceed the target. The unrestricted lower crossing remains open. [Atlas and reproducibility](finster/cross/Replay.md).

## 99 · Paying the mixed hinge

[Reports 50–53](finster/hinge/README.md) price the original failed cubic test, prove simultaneous explicit spectral and cap isolation widths, and charge arbitrary split clouds on the sixteen projected directions. A new cap comparison confines the angular debit to a quadratic strip. The selector experiment separates three actual prices and gives a sharp nine-call occurrence ambiguity outside the four-call restriction.

## 100 · Global closure and the exact remaining test

[Report 54](finster/hinge/orbit/README.md) classifies the closed demicube graph under one-sided separation, prices the whole unbounded boost family and handles arbitrary split clouds under explicit determinant conditions. [Report 55](finster/hinge/capacity/README.md) solves the original fixture for all masses and gives an equivalent finite rational obstruction with the full pair price. Excluding all such lists remains open. [Atlas and replay](finster/hinge/Replay.md).

## 101 · Forced contacts and the entire singular sector

[Reports 56–59](finster/closure/README.md) recover the eighty-edge graph at a relaxed minimum from a common-law first variation and conditional draws. The explicit band allows arbitrary support size and a quantified split allowance. The corrected octet argument uses a two-dimensional restriction for its third pair. A separate symmetric-power comparison excludes all singular laws at every radius, using 4,165 new exact boxes.

## 102 · A sharp local coefficient for arbitrary supports

[Report 60](finster/closure/sharp/README.md) solves the leading price at the demicube with shrinking radial marks. Moving the original sign directions costs $125/32$ on squared amplitude and freeing the weights reduces it to $2059/640$. With unrestricted balanced laws the sharp coefficient on the second moment of the size-weighted mark is $2027/1920$. An actual boost with optimized leading weights attains the limit. The global crossing outside the proved regions is unresolved.

## 103 · Exterior traces and exact failed pair certificates

[Reports 61–65](finster/bridge/README.md) recover the joint plane constraint, realize the six-block lower obstruction on unequal matrix pairs even with independent types, and identify the first detecting degree for a distinct all-PSD obstruction. The unrestricted lower supporting theorem is replayed. The upper audit retains 6,283 unresolved spectral pairs.

## 104 · The population improves the sharp pair correction

[Report 66](finster/bridge/population/README.md) uses the determinant-weighted pair distribution to beat a coefficient attained on an explicit full-rank matrix pair. The uniform replacement is 7.9794. Every contender must have mean determinant above .00613 in the normalized coordinates. The unrestricted transition remains open.

## 105 · The common population and the seventh slot

[Reports 67–69](finster/consistency/README.md) separate four-slot bias detection from the sharp seven-slot obstruction to the false angular optimizer. Retained Beal frames admit wrong triples at every finite extension depth, with a sharp leading constant, and force their true common directing law at infinite depth.

## 106 · Completion at 7/50 and new lower-crossing exclusions

[Report 70](finster/consistency/bulk/README.md) closes all 6,283 upper box pairs by signed exterior charging. [Reports 71–74](finster/consistency/README.md) exclude arbitrary two-plane and tensor splittings in common coordinates, solve the shared determinant contact load in separated ranges and prove ten-direction necessity under balance. The unrestricted 7/172 sign is still open.

## 107 · Joint readings and finite witnesses

[Reports 75–77 and 80](finster/realization/README.md) give the sharp signed-axis obstruction at every finite depth, a uniform O(n^−7/6) converse and the eleven-setting retained-star test. A fresh reference controls the price on the compact domain. Finite fixed one-draw averages can miss even its change.

## 108 · Two all-radius certificates

[Reports 78, 79 and 81](finster/realization/README.md) bound split packets and certify two different balanced classes with unrestricted radial dependence. The conditional sign theorem allows all angles. The sector theorem allows any sign bias. The unrestricted lower crossing remains open.

## 109 · Independent populations at the lower crossing

[Reports 82–86](finster/survivors/README.md) quantify joint angular polarization, the split correction and adaptive finite resolution. The moving demicube forces first-order losses in every continuous positive kernel in the stated class. Its true price rises only quadratically. The Beal observation result separates a static optimum certificate from price acquisition under the same recorded preparation.

## 110 · The actual split payment

[Report 87](finster/survivors/interface/README.md) recovers the positive hinge from conditional second moments and bounds mass outside two mixed regions. [Report 88](finster/survivors/fourier/README.md) combines the exact self price with the adjacent contribution. It proves stability for arbitrary weights and both splits up to 1/64 at fixed D. Two-coordinate signs are the weakest modes of the lower quadratic form. The unrestricted crossing remains open.

## 111 · Recovering the price on a common population

[Reports 89–92](finster/population/README.md) give finite arity for signed product realization, a diagonal budget with 350 rational cells, a cut test for every first failing multiset and a convergent joint remainder with a uniform relative error. Depth six excludes every weighting of the split demicube fixture. The Beal assignment example prices two incompatible prefix optima on the same comparison geometry.

## 112 · An exact alternative at the lower crossing

[Report 93](finster/population/door/README.md) separates the known optimizers from a residual spectral probe and compresses the regular component without error. [Report 94](finster/population/scalar/README.md) uses the isolation proof to obtain a single sequence of finite tests with one probe. A finite strict lower certificate exists exactly if the two models alone minimize. No order giving that certificate or a cheaper iid law has been found.

## 113 · Positive laws for reusable comparisons

[Reports 95–98](finster/assembly/README.md) audit the cubic reuse argument. Scalar mean consistency is sharp at three settings for rank five, fifteen for rank six and five for the rank-six geometric quotient. A common positive Gram gives a second exact route. A declared Clifford readout recovers the demicube price, leaving sixteen frame imbalances invisible. A signed price isometry can require negative elementary allocations. The native controls do not establish recipient identity.

## 114 · One panel for every supported price

[Report 97](finster/assembly/dual/README.md) proves a stationary completion dual and the minimal five-sector failure of scalar tests with polygon closure. [Report 99](finster/assembly/global/README.md) preserves exact supported rows in a sparse law and obstructs the old test through four times ten to the power 514. [Report 100](finster/assembly/panel/README.md) extends the compression to all cross cells with a sharp general Gram selection bound. Neither sign at the lower crossing has been certified.

## 115 · Joint constraints on actual comparisons

[Reports 101–103](finster/matching/README.md) combine checkpoint 10 of Review Symmetry and Entropy Papers with the demicube encoding. One compulsory bridge changes the constrained price by 5/8. Thirty simultaneous real prices separate compact shapes up to a harmless sign. The unrestricted sign has an equivalent linear test on every finite actual list. A minimal defeat would carry an inverse coupling realizable by random perfect matchings. Its independent price must still use the product of the margins.

## 116 · Cost of the joint correction

[Reports 104–106](finster/matching/README.md) prove a sharp graph ceiling and recover the full mixed price on the common W and D table by one additional mass. An exact price dual extends to compact laws by approximation. Even one rotating word spectrum forces unbounded negative squared radius for uniform two-sided Gram approximation at vanishing error. One-sided lower bounds and the unrestricted crossing remain open.

## 117 · Finite one-sided comparison

[Reports 107–108](finster/oneside/README.md) construct a lower polynomial touching the six W and D contact types. A fourth trace power pays for curvature. Finite polynomial certificates with a strict distance reserve exist exactly if W and D alone minimize. The inverse test at each degree has a finite size bound. The existence of a passing degree remains open.

## 118 · External exchange and the price of invariance

[Reports 109–112](finster/oneside/README.md) impose replacement and partner constraints across the unrestricted family. A simultaneous lift handles two independent rotations. The symmetrized cap already fails near D. Every invariant continuous one-sided kernel certificate must have at least 735 negative directions, even on one intermediate balanced spectrum. The fake angular saving is excluded for actual iid laws, and the unrestricted lower sign remains open.

## 119 · Sixteen pivots and inverse partner budgets

[Reports 113–117](finster/partners/README.md) replace the invariant polynomial rank allowance with actual pivot distances. Finite stopping follows from local cloud coercivity and one conditional replacement. Every tail label must pay its share of a common inverse row. Sign-plane deletion improves the unrestricted approximation exponent to 5/4. There is no completed sign test or cheaper iid witness at the lower crossing.

## 120 · Fair release and conditional prices

[Report 118](finster/partners/transport/README.md) compares the public planes on the pinned six-tap record under an explicit demicube valuation. The sharp replication factor concerns phase-aware recovery with no conditional price gain. Neither the geometric valuation nor that replication is an enacted turn.

## 121 · A wider two-endpoint theorem

[119–122](finster/closure20/README.md) replay the endpoint comparison, replace every weak lower leaf, and prove unique W optimality from 1/8 minus 2⁻²⁸ through 7/50 plus 2⁻³⁹. Both unrestricted transitions remain open. The new actual-pair obstructions separate six-block certification from independent populations.

## 122 · What a missing axis costs

[123–126](finster/closure20/Ledger.md) join both coherent-contact proofs to the native 512 reconstruction, classify the faithful contact charts and solve the complementary mass frontier. Fifteen declared binary frame valuations exactly balance the demicube price on one record. The identity survives a projected source substitution and implies no occurrence.

## 123 · Cubic moments of a common population

[Reports 127–132](finster/cubic21/README.md) prove a sharp covariance bound, a three-space exclusion at 7/172 and a quartic countertest to a seven-pair relaxation. The angular tests apply on a full ellipsoid of marked changes to each inverse column. Eliminating the marked block gives a signed 26-shape relaxation and a quantitative angular spread term. The actual unrestricted minimum remains open.

## 124 · Positive weights and the packing alternative

[Reports 133–134](finster/cubic21/pack/README.md) give a second reduction with positive populations. Seventeen separated sites force a pair outside the reference tolerances. Otherwise sixteen small groups suffice, with a sharp general measured-scatter factor 11/80 at 26 sites. The two exact false controls through levels 270 and 258 are excluded on their original supports. No level has been proved empty.

## 125 · Two marked rows lose fifteen companions

[Report 135](finster/cubic21/rotate/README.md) gives a rational single-site rotation with strictly positive definite price passing the two-mark test through 99,988. The stronger seventeen-mark criterion rejects this support. No global level or actual iid saving is established.
