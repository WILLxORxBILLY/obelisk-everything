# Can any of the 32 words create a physical anchor?

[Native twin test](words_anchor.obl) · [Executable reconstruction](words_anchor.py) · [Lean](WordsAnchor.lean) · [Dictionary](../../obl-20261223/WORDS.md) · [Algorithm §4.1](../../algorithm-20261223/ALGORITHM.md#41-the-protocol)

## 1. What is forced

**No**, if the deployment admits two different assignments of the live bearer while preserving the entire supplied interaction law. There is a constructive test of the needed asymmetry. Even a probe that separates the two assignments at just **one** signed state can suffice. With the initial signed state also unknown and to be recovered, a single binary probe high at just **three** of the 1,024 possible points suffices. At that minimum the displacement between two of its high points must square to the negative center. This brings the original quaternionic sign directly into the acquisition question.

### The duplicate that survives arbitrary continuations

Take the formulation of the algorithm. Cases X are deployments, not just possible values. The record S includes every live output, refusal and granted side channel. T is the binary fact that the bearer at the designated cut was the named one. Allow in 𝒜 every admissible continuation driven by past answers, with no time or computation bound in the negative result. In the finite construction below C counts physical readings, detector support and elementary issues separately. The layer is acquisition under explicit enactment laws.

For a deterministic implementation write o(x) for the available observation and f(x,a) for its successor under command a. Include legal status in o or the returned observation, and use a refused state if necessary. Suppose a relation R contains two cases with different T, and satisfies

    x R y  ⇒  o(x)=o(y) and f(x,a) R f(y,a) for every a.

Each adaptive policy gives the same history on both cases. The induction step uses the equal records to choose the *same* next command. Thus no decoder of the entire stream can guarantee T, including a stopping rule allowed to select its own horizon. One concrete counterdeployment replaces each state x by (x,b) with b a bearer tag, leaves every reading unchanged and sends it to (f(x,a),h(x,b,a)) for **any** tag update h. The target is the initial tag. The invariant projects away the second coordinate. A persistent bearer, a switched one and an erased tag are all allowed.

[Lean](WordsAnchor.lean) proves this invariant for every policy and relation, then proves impossibility for arbitrary decoders of all finite prefixes together on the lifted deployment. In the randomized case use the same independent seed on the two copies. A fair prior on the duplicate gives success exactly 1/2 for any binary decision. Physical probabilities obey the same conclusion when every supplied preparation, instrument, interaction and memory is transported by the same isometry to its duplicate on the reachable space. Conjugation gives the same outcome probabilities and correspondingly transported conditional states. Apply this to coherent records as well. This is a no-go by admissible counterexample. It does not assert all conceivable physical implementations are duplicates.

For deterministic finite models the criterion has a converse. Start with equal observations, iteratively discard pairs whose successor is separated by an allowed action, and keep refusal visible. Round n retains precisely agreement on words of length at most n by induction. The stable relation is the greatest such R. A discarded pair has a finite distinguishing continuation, traced by the actions causing removal. This is the behavioral quotient behind `compile`. Pairwise tests give a joint decoder with reset or reversible probing. Without these, one read can destroy the possibility of another. Separate decision-tree synthesis is then needed.

### Why none of the original operations evades the duplicate

The following accounting uses [the original dictionary](../../obl-20261223/WORDS.md) and the implementation in [engine.rs](../../1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/engine.rs). Both deployments have the **identical source file, declaration order and hypothetical case table**. Only the live assignment differs. We are not claiming that every Rust operation commutes with a permutation of the input file.

| Words | Where the physical distinction would have to enter |
|---|---|
| `model`, `port`, `case` | Bind names, incidence data, coordinates and ordered alternatives. Calling a port “original” does not specify a test that the installed receiver is that bearer. Supplying the current case index would already be an observation. |
| `bit`, `read`, `compare`, `other`, `change`, `branch` | Applying any expression to equal inputs gives equal values. A live read of a column that separates the deployments, or a controller whose choice secretly depends on the bearer, supplies the missing distinction. |
| `turn`, `braid`, `produce` | Equal supplied profiles or tuples give equal next profiles or tuples, including silence. A physical change conditional on bearer belongs in the transition law. |
| `line`, `witness`, `compose` | Endpoints, coordinates, incidence and algebraic attachment tests remain unchanged under duplication of the entire interpreted diagram. Even refusal conveys nothing if identical. A grounded cross-interface incidence or refusal that changes on redirection is an additional input. |
| `word`, `enact` | Equal multiplication, inverse, dual and sign data can be computed for either bearer. A relative phase measured against a path that stays put is an extra physical relation. |
| `covers`, `force`, `switch`, `perp`, `cancel`, `derive` | These inspect the whole proposed table, clauses or columns. A least twin, least satisfying assignment or pair of opposite witnesses can be identical in both deployments. The certificate that two possible answers exist does not select the realized one. |
| `compile`, `reuse`, `reversible` | Future refinement can uncover a distinction already present in transitions or refusals. The invariant survives every refinement. Injective action on the **retained quotient** is compatible with a hidden twin. |
| `build`, `encode` | Unlimited sharing, products or width over the same readings preserve agreement. A target column supplied to check a synthesis problem must not be silently used as a live input. |
| `decide`, `perp_inf` | Same inputs, machine, clock and tail data give the same results. The six-argument Rust test checks a supplied finite suffix, and the diagonal option operates on a supplied panel. The mathematical all-prefix obstruction above needs neither implementation to decide infinite behavior. |
| `prove`, `refute` | Evidence relates declared inputs and judgments. Neither the verdict, receipt digest nor checking an emitted Lean file supplies the live assignment. |

In particular `execute_program` collects the occurrence count from `env.leaf_occurrences` and forms incidence data from active lines. The two worlds give the very same count and incidence graph. These occurrences refer to the program. In `realize_endogenous_transforms` a resulting coordinate, tuple, line or word is resolved to the first matching row. Two equal input rows can therefore land on the **same index**. Treating that index as proof that the first physical owner was reached would be circular. We explicitly avoid using duplicate row identity as a physical transition in §3.

### Concrete refusal of the first repair

The [all-word plane](words_anchor.obl) executes the original first pair and appends two rows per value in order 0,a,b,a+b. Each adjacent pair differs in the hidden tag. The hypothetical `actual` column is supplied to **test** identification. The script checks the executable vocabulary against all 32 dictionary entries. The native results include

* `covers` and `derive` fail with rows 0,1. The four reachable handle readings are each Free with witnesses (0,1), (2,3), (4,5), (6,7). Handle 4 is infeasible.
* The retained observations pass a two-sided reversible quotient with four future classes under all three charged plane turns. This quotient still fails to cover the owner.
* An invariant moving read fails. A proposed tap sensitive only on a subset also fails the immediate test. The independently supplied fixed column in this example gives the owner by XOR with the first comparison, with zero paid products and one output bit. The `derive` formula is not required to attain the `build` minimum.

## 2. What is supplied

For a constructive positive result assume a binary tag b that **persists under the permitted transports**, and grant an independently specified stationary tap D(x,b). Each read may depend on the current internal label x and tag b and leaves both unchanged. The response table must be known, including which direction denotes the physical target. Exchanging b globally and transporting the decoder too cannot be diagnosed internally. Labels below are classical signed words, not copies of unknown quantum states. The two physical alternatives could, for example, be two reservoirs receiving identical instructions with a tap that contacts only one of them at one label.

Strip the conditions in turn. A tap that follows every redirection has identical responses on the twins. If a transport erases b before reaching a sensitive point, future reachability on labels alone is insufficient. Uncalibrated orientation leaves a common exchange ambiguity. With uncontrolled probe back-action, a list of possible individually distinguishing words need not be jointly executable. Replacing the signed labels by conjugation channels can erase the very central sign used below.

## 3. The minimum repair

### Known initial label

Let D be sensitive at x if D(x,0) and D(x,1) differ. With known starting label and tag-preserving actions, a decoder exists **exactly when some sensitive point is reachable**. Drive there and use the calibrated one-bit decoder. If none is reachable, the reachable duplicates satisfy the invariant of §1. For all initial labels on a finite directed graph this requires precisely one or more sensitive points per terminal strongly connected component. Necessity follows from closure, and sufficiency by following the finite component graph downhill. If arbitrary binary columns are available the minimum number of sensitive points is the number of terminal components. There is no need to grant the full target column at all labels.

On the 256 grades, all charged `turn` actions give three components of sizes 1, 120 and 135 by the actual transition table. Thus three sensitive locations suffice and are necessary. If irreversible `produce` is also physically installed with the same tag law, zero is the unique terminal component. For a nonzero profile at most 64 of the 120 charged actors are hot against it by the charged character sum in [Lift](LIFT.md). Any silent actor takes it to zero, and zero stays there. This reduction discards the internal label and requires the owner to survive. It cannot be used for a reversible return.

### Unknown signed label

Now allow right multiplication by the 120 positive charged words in the order-512 signed bank G. Every element lies at distance ≤2 from identity. Exhausting the original charged products gives 1, 120 and 391 elements at distances 0, 1 and 2 respectively. Return from a prescribed displacement u costs the distance of its inverse. The minimum summed issue counts 0, 3 and 4 occur for 1, 240 and 271 displacements respectively. Counts are for visits and return by the specified positive alphabet.

A single sensitive point suffices to identify the owner alone even with unknown initial label g. Place a binary tap high only at (identity,1) and scan all displacements with restoration. For **any** tap let S_b be its high set on sheet b. At (g,b) the high addresses are exactly g⁻¹S_b. If two such sets are equal, every sequence of right multiplications and readings agrees. Otherwise test an address of disagreement, and by resetting one can assemble all such tests. Thus the owner alone is recoverable precisely when the two sets are in distinct left-translation orbits. To recover both g and b also require trivial left stabilizer of each set.

**Sharp support theorem.** Minimize the number of high entries of a binary tap (choose its output polarity). Both sheets need a nonempty set to recover the full state. With two entries the singleton sheets are translates. At three, their sizes must be one and two. Translate the latter to {I,a}. It has a nontrivial stabilizer exactly when a²=I, since the nonidentity symmetry would have to exchange the two points. Thus a charged displacement, squaring to −I, is **necessary and sufficient** at minimum support. Use S₀={I}, S₁={I,J₁}. The only owner-sensitive point is J₁. This forces a negative square, without identifying it with a physical parity or requiring a whole quaternion plane from that square alone.

The native reconstruction uses eight word slots for the signed action and an extra spectator X marker for b. The marker makes the 1,024 table rows distinct. Every action is identity on this slot. We never ask the controller to read the marker. The columns are hypotheses about external taps. The 120 `enact` transforms are compiled from actual words, and the replay checks all 122,880 transitions against the independent signed multiplication law.

| S₀ | S₁ | Future classes | Owner recovered |
|---|---|---:|---|
| I | I | 512 | No |
| empty | J₁ | 513 | Yes |
| I | J₁ | 512 | No |
| I | I, J₆ | 768 | Yes, signed label ambiguous |
| I | I, J₁ | 1,024 | Yes, including full signed label |

### Exact acquisition cost of this three-entry tap

Charge each sampling of the tap once. Transport and restoration are priced separately. Put x=g⁻¹ and P(x)=xJ₁. The reply set is either the singleton {x} or the edge {x,P(x)} in one of 128 disjoint directed squares. All **512 fixed samples** are necessary even for the tag, since omitting P(x) hides the difference at x. Repeated samples cannot help.

* **258 adaptive samples for the tag.** Query alternate vertices in every square. If none is high the set is a singleton. At the first high check both neighbors. Conversely follow the all-negative branch of any decision tree with redundant probes removed. Until the remaining vertices are independent, either a singleton or a pair can still be present. Independence first occurs at step k≥256. If k=256 the remaining vertices alternate in every square. The just-tested vertex had two untested neighbors. Answer high instead at that step. A singleton there must be distinguished from both possible adjacent pairs, requiring two more tests in the worst case. If k=257 the just-tested vertex had at least one untested neighbor, again requiring at least 258. Larger k already costs that much.
* **511 adaptive samples for the full state.** Singleton identification alone requires 511 on the all-negative path. Query in any order with the final two vertices on different squares. On a high, check any untested neighbors to recover the directed edge or the singleton. Up to step 509 at most two extra tests fit. At step 510 there is at most one untested neighbor since the last two vertices are on different squares. At step 511 there is none. With no high through step 511 only the final singleton remains.

These are deterministic worst-case costs for the stated tap and access model. No search lower bound on coherent probes or denser taps follows.

## 4. Remaining implication and replay

The remaining physical grant is a calibrated difference of response **along a reachable history** whose ownership survives that history. A model that permits wholesale replacement of that difference as well has the counterdeployment of §1. The number of sensitive points needed for a known label, the entropy of a token, and the cost of actually engineering such a contact answer different questions.

Run `python3 -B words_anchor.py "$OBELISK_LANG"` and `lean WordsAnchor.lean`. The [Python check](words_anchor.py) uses [occurrence.rpc](occurrence.py) with the archived Rust interpreter and [documented comparison stand-in](NATIVE.md). It executes the plane and the generated signed machine twice with exact receipt checks, then exhausts the two decision trees on all hidden starts. Lean proves the adaptive indistinguishability, the single-probe reachability criterion, separation by directed pairs, involution obstruction and each fixed deletion. It reasons about acquisition semantics. Neither the compiler nor the physical hypotheses are certified in Lean. The quotient interpretation is standard finite machine equivalence, as in [the algorithm](../../algorithm-20261223/ALGORITHM.md#41-the-protocol). The support and query counts concern this particular signed right action.
