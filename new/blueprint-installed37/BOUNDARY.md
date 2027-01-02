# 5. The exact boundary between a law and its activation

## 5.1. Test any proposed law

Take the product of the two installed systems while observed replies agree. Include all mutable registers, bindings, outstanding versions and any controls that constrain future steps. If both worlds have the same issued command, match that command. If they can issue independently, match only the fields actually observed. A silent operation counts as a transition even when the grade does not change. A permitted wait of unbounded duration cannot disappear by projection.

Let $E$ be the remaining agreement edges, $D$ the predicate that an exposing contact is available and $Z$ permission to stop. With finitely many reachable agreeing states, the following are necessary and sufficient for **every maximal execution** to expose a difference.

1. No reachable state permits a stop or is a dead end without an exposing contact.
2. The reachable agreement graph admits a strictly decreasing positive integer rank on every agreeing edge.

The least rank at a state is one plus the longest agreeing path from there. It equals the worst delay. A reachable cycle is a directly replayable refutation. If only infinite runs are at issue, the cycle test alone suffices. [Rank.lean](lean/Rank.lean) proves this criterion, sharpness, simulation and the quotient lifting condition. Even an infinite physical system can use a finite quotient if every abstract agreeing step lifts at every reachable representative. Merging histories merely because they agree *now* can invent an infinite cycle. The false-loop control demonstrates this.

Constructing the graph from two explicit finite machines costs at most their product number of states. In the general independently offered case, pairing outgoing choices can cost the product of their degrees at a vertex. Given the explicit graph, reachability, cycle detection and longest-path ranks on a DAG take linear graph time and linear storage with logarithmic index and rank widths. Nothing bounds a succinct product by a polynomial in its description. The ring avoids that product entirely. A scan of the cyclic block word, if supplied for certification, gives the exact longest run in $O(m)$ equality tests. Execution never reads that word. [Rust](rust/law.rs) separately explores the agreeing effective prefixes for every actual seven-name partition, checking for deadlock and attainment.

**Reversibility trap.** If an agreeing forward step and its agreeing inverse are always immediately legal, they form a cycle. Exact undo must remain possible under a different declared request or mode if separation is to be inevitable during forward progress. The data permitting undo are insufficient to forbid an inverse request. In the replay undo is explicitly requested, separated from the forward experiment.

## 5.2. Strip further assumptions

**A count alone is cheaper.** If one complete sweep is already guaranteed and continued effective reuse afterward is unnecessary, a single charged reference $b$ hot to $x$ suffices. Use
$$u=T_z b,\qquad z'=T_u z.$$
At launch $u=x+b$, the hit is one and the grade becomes $b$. Every later offer there has actor $b$, hit zero and no change. Exactly one effective event occurs per visited block. No held reference in a single-input grade-only local expression is insufficient. Its entire span is $\{0,z\}$, silent to $z$, and every block remains at the identical input. This is a sharp one-reference result with free access to the offered current grade. Without continuation while a hit is possible a stopped execution still defeats it. Even a shared system goes quiet after one effective call.

[SingleE](native/SingleE.obl) and [SingleU](native/SingleU.obl) implement this cheaper contract. In both it is the first two original roots that supply the launch and the reference. All 877 installation panels run a three-bit native ripple count and reverse the actual turns. In the ring, [SweepE](native/SweepE.obl) and [SweepU](native/SweepU.obl) count the fresh bits with the same circuit and additionally decide split by native disjunction. The labels of first visits are unnecessary to obtain the count. Full reconstruction of the partition would require more information.

**Uncontrolled activation.** At the seven-station ring a second offer at the first station is already silent. Repeat. The split can still have six genuinely live alternatives. Every reply at the repeated site agrees forever. The control changes no words, adds no special caller data and works even if the first positive contact is granted. A frozen start is an additional obstruction. Removing the clock alone is insufficient to remove either one.

**Physical attachment.** Supplying seven station terms does not manufacture seven private connections. Even a perfect response predictor can be fed a mirror of a changed grade. In [ControlsU](native/ControlsU.obl) the second station comparing the genuine advanced grade and an identically advanced substitute returns the same reply. A truly independent fresh grade changes the result. This compares two different source hypotheses on the same permitted data. No term on identical input values can authenticate their origin. Stable copies that do not secretly participate and correct delivery of the measured version are necessary conditions.

**Native named Graph.** The [Graph supplement](graph/GRAPH.md) addresses the distinct question of the interpreter's actual named-slot semantics. A positive Graph turn changes the Gram matrix by invertible congruence. The original eight cannot themselves acquire an extra identical independent occupation by these turns. With an expressly installed ninth clone, all 72 directions can be offered every period, 70 of them positively, while touched replies still agree. Exact period lengths are 346 on E and 326 on U. A whole current Graph dump provides more evidence. No substitution of the static environment for the current Graph is allowed. Given the specified exterior-to-mobile positive service, exactly a connected set of mobile service edges suffices for universal separation, with $m-1$ necessary in that family.

**A real handoff.** In the [relay supplement](relay/RELAY.md) the next actor is the handle that just received a turn. The success criterion becomes an exact spanning-prefix test. If the routing is a permutation, only one spanning directed cycle works. A silent handoff can carry control even when the resident supplies no new value. This is why the relay and the productive ring have different resource ledgers.

## 5.3. Costs and certificates

| Item | Price or scope |
|---|---|
| Discovery | Ten original case rows, 28 pair columns, historical root closures with 112 new positive products per bank for discovery. The two triple experiments measure 768 ordered binary expressions each with eight audit coordinates, plus basis calibration. Actor-tree search considers four joint signatures for each candidate. Swift Core handles the finite probe repair and closure. |
| Installation | E and U use 12 and 11 retained positive setup products for the seven-station heads. Seven held grades, two links per station to itself and its predecessor in this list, one resident grade per block, plus initialization at the common launch. Branches can share held profiles only with lawful access. The eight input roots and auxiliary preparation DAG are charged separately. |
| Selection and issuance | Zero mutable routing state **inside the local formula**. The order and connection are real installation data. A direct wired sweep has seven offers. A caller enumerating sites needs an index, for example three bits here, or an unrolled program. An arbiter scanning for an effective site can check $B(v,z)$ at up to seven sites per call. That scan is an extra access model. No native primitive selects an enabled site. |
| Single ring offer | Two profile sums, one internal profile turn, one binary `produce` evaluation and a final profile turn. Two scalar comparisons of the actor yield hit and age. One Boolean `change` and one XOR flag a fresh event. The grade formula needs the original input and held heads and can reuse a temporary for successive expression results if destructive evaluation is allowed. The native source itself stores versions. |
| Seven ring offers | Fourteen forward profile turns including the seven final attempts, seven binary products, fourteen profile sums, fourteen response comparisons, seven Boolean products for freshness. The written three-bit ripple count adds 14 Boolean products and 21 XORs. The additional split disjunction adds five products and ten XORs. Seven inverse profile turns for grade restoration with saved actors. Discovery and extra audit probes are excluded from these per-pass figures. |
| Single-reference pass | Fourteen forward profile turns, zero binary products, seven hit reads and the same three-bit count. Seven grade inverse turns. The one-shot law sacrifices repeated shared progress. |
| Output, receipt, scratch | One split answer bit or three count bits. Distinguishing first, later and silent outcomes takes a ternary receipt in the unrestricted attempt model. A specified successful call has two possible old grades with identical output, hence one bit of side evidence is necessary absent other information. Native undo retains the actor itself. The Rust single-pass inverse compresses this as described below. |
| Population and wiring | A signed resident uses eight grade bits plus a sign. Its count is unknown. The experiment does not get a roster of distinct physical slots as a free answer. Explicitly encoding a seven-name partition has 877 choices, hence ten bits if densely ranked. A general coverage or permutation guarantee also needs routing, or a record of what was offered. |

For a known effective call, fresh gives actor $d$, while later gives actor $d+v$. These and a fixed positive orientation convention suffice for signed inverse, with the proper inverse turn sign. At an arbitrary issued attempt there can be three incoming grades mapping to $a_i$, namely $x$, $a_{i-1}$ and $a_i$ itself. The last was a silent attempt. Since the predecessor-to-output maps transport both signs bijectively, sign alone need not distinguish them. Two binary fields suffice locally. For a **single permutation pass** the third possibility is impossible. No other station writes $a_i$, so equality to $a_i$ on reverse identifies whether the station fired. A known reverse order, the resident and the saved fresh bit then suffice. Rust uses this fact, with no externally supplied prior grade. The constant first bit can be omitted. Arbitrary repeats need their larger receipt or a different proof. Unknown schedules require an additional order record, up to $\lceil\log_2(m!)\rceil$ bits for a permutation by explicit ranking, or addresses recorded per step. These prices do not include reversible clearing of the observer's answer, program store, temporary logs or hardware.

A pass over $m$ names costs $O(m)$ fixed-width station operations for the two-reference construction. An ordinary binary counter costs $O(m\log m)$ bit operations with ripples and $O(\log m)$ working bits if only the count is required. For dimension $D$, a precomputed linear comparison row takes $O(D)$ bit operations per probe. A direct bilinear evaluation from a dense matrix on two changing operands costs $O(D^2)$. The $r$-reference grid uses $O(mr)$ grade operations and $O(mr)$ reference links. Constructing the direct grid and wiring all full vectors can use $O(mrD)$ bits plus the $O(D^2)$ form, with polynomial setup for dual vectors by elimination. The native panels intentionally materialize many test histories. There is no general polynomial claim for discovering arbitrary installations or implementing a physical contact.

## 5.4. Dependency map and handoff

~~~text
D1–D7 / F1–F22 and the measured ten cases
 ├─ positive root closure → E/U clique → two-head menu
 │   ├─ native operator measurements → four-node actor
 │   ├─ Core repair and closure → hit, age, fresh, eight states
 │   └─ actual versioned offers → count and inverse
 ├─ rank on agreeing edges → worst delay or silent loop
 │   ├─ arbitrary positive choices → cyclic runs
 │   └─ declared named Graph and handoff laws → alternative criteria
 └─ degree of local observation → grid construction → 12-site control
~~~

* **Observable act.** The [profile term classification](inputs/act-UNIVERSAL.md) supplies the Gram factorization. Here that restriction becomes the local-recognition dimension bound. A fixed point of a Boolean equation still does not enact itself, consistent with [the feedback audit](inputs/act-FEEDBACK.md).
* **Origin.** [Reports 93](inputs/origin-REPORT-93.md) and [94](inputs/origin-REPORT-94.md) exploit real resident geometry as control data. Our installation supplies a cyclic placement of fixed heads. It makes no claim of recovering that order from an unmarked bank. A completely anonymous implementation must account for that symmetry and every silent offer.
* **Entropy.** [Meeting](inputs/entropy-Meeting.md) requires the actual state transition to be constant on input fibres of the receiver. Forward motion here deliberately merges two arrivals. Reversal splits that fibre with a local bit. A surrogate copying the entire post-state bypasses the inference just as in [the attachment handoff](inputs/entropy-Handoff.md).
* **Framework and integration.** [The execution audit](inputs/framework-PRIMITIVE-CLOSURE-AUDIT.md) separates permission from occurrence. The remaining obligation is considerably narrower than choosing a complete schedule. Given the stated ring installation, exclude a stopped or permanently silent tail while a positive change remains available. The proof never requires a priority order or fair selection between positive alternatives.

The graph ranks, finite search, Boolean interpolation, alternating linear algebra and cyclic grid construction are standard mathematical tools. The specific reductions and bounds are scoped to the declared Obelisk interfaces. No physical priority or complexity-class conclusion is asserted.

