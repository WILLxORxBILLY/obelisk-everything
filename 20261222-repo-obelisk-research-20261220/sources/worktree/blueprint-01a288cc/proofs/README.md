# Proof obligations and verification register

This appendix specifies when a compiler may claim that it preserved a result, found a minimum or rejected an invalid representation. Evidence comes from the [session reconstruction](../../arc-01a288cc/README.md), [participation amendment](../../arc-01a288cc/participation.md), [complexity study](../../force-complexity-01a288cc/README.md), [word bounds](../../word-spectrum-01a288cc/bounds/README.md) and the source declarations linked below.

**Audit scope.** I read the cited statements, inspected the existing finite checks and worked out a separate counting argument in §6. I did no project build or fixture replay. No blanket proof of the implementation or reduction of the research corpus to one grammar is claimed.

## 1. Evidence a verifier must retain

| Label | Meaning in this register |
|---|---|
| Guarded | The specified declaration appears in the v7 guard registry at commit a876894371a9f56a1a0670d20734fbb2b49933cf. Its binders, imported definitions and hypothesis tags still apply. |
| Lean source | The linked study contains a Lean statement and proof. A source inspection or old build log supplies historical evidence only. |
| Written | A mathematical argument is provided, with its domain and assumptions. |
| Finite | Enumeration, a numerical record or a finite certificate has the scope of its actual inputs. |
| Proposed | An implementation contract or acceptance test for the blueprint. |
| Open | No complete derivation or implementation verification is established here. |

The [guard registry](../../../obelisk-v7/WALL.md#L17) reports **16,068 locked theorems and 9,326 definitions**. It flags 77 theorems using a cited hypothesis, four using an external conjecture and five using an external numerical certificate. Its 6,751 archived theorems have separate checks. The [eight-day dependency export](/Users/will/Downloads/codex_8d_er_audit.md) reports 16,140 theorem nodes among 25,696 declarations. Those counts concern different inventories. Do not use either as the number derived by this language.

The [crosswalk audit](../../rust-lean-review-01a288cc/audit-links/README.md) found 276 session formulations, no direct formalization edges from them in the export, 426 content-matched references covering 211 formulations, and 392 matched hashes also represented in the background inventory. A recovered filename is insufficient evidence for semantic correspondence. Keep the [formulation rows](../../rust-lean-review-01a288cc/audit-links/formulations.tsv) and [reference rows](../../rust-lean-review-01a288cc/audit-links/references.tsv) distinct.

**Proposed acceptance rule.** Attach a stable claim ID, source expression, model and revision, precise target, allowed operations and observers, assumptions, interpretation of equality, proofs or witnesses, and verifier result to each claim. Record the exact domain of every maximum or minimum. An old verified theorem does not authenticate the parser, a new encoder or the selected interpretation of a historical formulation.

For an implementation translation, supply representation maps for input, action, observation and state. Verify initialization, enabledness and refusal behavior, output decoding and each translated step. If a logical step takes several physical steps, specify which intermediate states can be observed and prove termination or the allowed divergence behavior. For an optimality claim attach both an implementation attaining the bound and a lower bound against the whole permitted competitor class.

## 2. Force, proof and logical consequence

| ID | Licensed conclusion and evidence | Acceptance test or failure condition |
|---|---|---|
| L1 | [Guarded recovery](../../../obelisk-v7/WALL.md#L1405). There is a decoder on the attained image of R exactly when R(x)=R(y) implies q(x)=q(y). The [construction](../../../obelisk-v7/core/Obelisk/Recovery.lean#L7) uses classical choice. | For finite domains check each attained record against all realizations. A refutation gives two admissible realizations, one equal record and two different target values. A total default on unattainable records needs a separate convention. |
| L2 | Local force asks whether every compatible completion has one specified answer. Global determination permits the answer to vary between records. | First exhibit feasibility or prove emptiness. Distinguish infeasible, determined, ambiguous and unresolved. A contradictory premise cannot certify a usable forced output. A timeout cannot certify ambiguity. |
| L3 | [Guarded signed calculus](../../../obelisk-v7/WALL.md#L130878). For finite question set S, derivability of a Boolean target equals membership in S⊥⊥. The [constructors and signed AND](../../../obelisk-v7/ObeliskV6/Analysis/Record/Calculus.lean#L11) implement Boolean branching. S may be finite even when realizations are infinite. | Require a formula with the claimed denotation or a pair agreeing on S and disagreeing on the target. With constants and XOR alone, x AND y has no formula. The XOR of the four truth-table outputs of an affine Boolean function is zero, whereas AND gives one. |
| L4 | [Finite support](../../../obelisk-v7/ObeliskV6/Analysis/Record/Calculus.lean#L90) covers arbitrary S exactly when some finite list of retained reads determines the target. | On all infinite binary streams, all coordinates determine whether any one occurs. Any finite candidate misses a spike beyond its reads. Reject an unrestricted finite-expression claim. |
| L5 | [Guarded force switch](../../../obelisk-v7/WALL.md#L25359). In the normalized three-color construction with fresh local witnesses, Extend(F,s) iff s is false or F is satisfiable. False is always feasible and is forced precisely for UNSAT. | Use a repeated-literal unit clause encoded as a triple, then add its negation as another triple. First case permits both switch positions. Second case permits only false. Finding one false witness never decides SAT. |
| L6 | [OneOther reduction](../../../obelisk-v7/core/Obelisk/Readings/OneOther.lean#L117), [Cohen conditions](../../forcing/Cohen.lean#L68), and [modal worlds](../../forcing/modal/README.md) solve different tasks. | The first concerns existence of a satisfying assignment. Cohen forcing uses extension of a partial condition and additional hypotheses for generic sequences. Modal necessity ranges over compatible worlds. Give a separate scheduling law for a runtime action. |

### Complexity and quantifiers

**C1. Guarded finite cost.** A fair pair drawn from opposite-answer realizations has one bit of conditional uncertainty exactly when its retained rows agree. The [entropy definition](../../../obelisk-v7/ObeliskV6/Analysis/Record/PanelEntropy.lean#L24) includes zero in the attainable scores, covering constant targets. A worst pair can depend on the encoder.

For a Boolean function of n bits and **w ≥ 1**, the [encoder model](../../../obelisk-v7/ObeliskV6/Analysis/Record/PanelCost.lean#L18) permits a shared XOR–AND circuit, repeated wires, constants, at most w useful bits by padding, and an arbitrary free Boolean decoder. Only change gates are charged. [Threshold](../../../obelisk-v7/WALL.md#L132991) and [width one](../../../obelisk-v7/WALL.md#L133004) give

- s < J_w(f) precisely when **every** encoder costing at most s admits **some** opposite-answer collision.
- J₁ is the minimum paid AND count in that circuit model. For n ≥ 1, forwarding all n inputs gives Jₙ = 0.
- A fixed failed encoder proves its own failure. To prove a lower bound, quantify over every competing encoder. At width zero the positive-width theorem is inapplicable.

**Diagnostic.** For two-input AND, J₁ = 1 by the affine parity test in L3. At width two, J₂ = 0 with direct wires. The decoder still performs the nonlinear operation. A claim about whole-machine time, communication or physical energy requires a different account.

**C2. Guarded abstract sequence theorem, written complexity application.** [Exhausts](../../../obelisk-v7/ObeliskV6/Analysis/Record/Asymptotic.lean#L46) requires each test eventually to appear in *every* subsequent finite panel. [Escape and classes](../../../obelisk-v7/WALL.md#L130912) need that schedule. For the class comparison also require inclusion and closure of the smaller family under finite signed formulas.

Use one finite input encoding. P has a uniform polynomial-time deterministic algorithm. NP has a uniform polynomial-time verifier with polynomially bounded certificates. coNP consists of complements of NP languages. For a sequence d of pairs the eventual-agreement condition is **for each fixed test q there exists a threshold N(q) such that for every n ≥ N(q), q agrees on d(n)**. It gives no computable generator of d. Finite descriptions, closure of P, and 3-SAT completeness enter the [written application](../../force-complexity-01a288cc/README.md#L49). Existence of an opposite SAT sequence with this property would separate P and NP. The equivalence settles neither possibility.

**C3. Invalid generalization.** The [unrestricted family](../../../obelisk-v7/ObeliskV6/Analysis/Information/SignCircuitCut.lean#L996) allows arbitrary length-dependent constant bits with zero gates. All infinite binary sequences are therefore encoded. A countable union of finite panels cannot contain them all. The [hExh premise](../../../obelisk-v7/ObeliskV6/Analysis/Information/SignCircuitCut.lean#L1133) fails for that family, even though its conditional theorem is guarded. Reject a proposed use unless the precise schedule, inclusion and exhaustion are supplied for a genuinely eligible class.

**C4. Recursive cost.** [Build and its dual](../cost.md) specify the exact shared-program budget. Check the joint bank before applying a free decoder. Two negative controls now apply. Half the polar rank of a quadratic truncation can exceed actual cost, and a folded invariant can be nonlinear. The rank-six replacement remains conditional on its circuit reduction. Keep its finite checks separate from the Lean cost theorem.

## 3. Identical numerals, different objects

### W1. Likelihood words

**Lean source and written rank argument.** The historical [word proof](/Users/will/.codex/visualizations/2026/12/11/01a2673d-bbc7-7640-b742-a53d189e8783/words/Words.lean#L20) concerns a commutative product and six letters. For the probability interpretation, fix the source setting through the word and condition on supplied probes. Answers are independent given that setting. An adaptive plan contributes only its feasible paths. Exclude control selection probabilities.

At exact length k the full alphabet gives 6ᵏ strings, maximum C(k+5,5) likelihood products, and span dimension C(k+3,3) over a full three-parameter source domain with interior. The distinct prime numerators 5,7,11,19,17,13 over 24 attain the product maximum. Lower-degree monomials pad to degree k using x+(1−x). Linear independence of the ordinary monomials on an open ball supplies the dimension lower bound.

**Tests.** At k=3 require six singleton, thirty three-string and twenty six-string classes, hence 216 expressions, 56 products and rank 20. At k=4 require 126 products. A bound of 56 fails even before allowing arbitrary lengths. The [prior rational verification](../../word-spectrum-01a288cc/verification.txt) is finite evidence. The rank and source-parameter counts answer different questions. A mixture with x equally likely to be 1/4 and 3/4 has E[x²]=5/16, unlike a resolved x=1/2.

### W2. Productive operations

**Written symmetry reduction, Lean local uniqueness, finite diagnostics.** Fix the nondegenerate alternating eight-dimensional binary space. F is a total deterministic ordered binary operation equivariant under *all* ambient comparison symmetries. The [classification](../../forcing/extension-test/roles/persistence/source/origin/synthesis/encounter/gate/README.md#L13) yields 2³·4²=128 possibilities. Exclude the 2³·3² rules never producing a nonzero value different from both inputs. This leaves 56.

Adding cyclic cancellation of the three nested returns leaves F(x,y)=B(x,y)(x+y). [Gate.cyclicUnique](../../forcing/extension-test/roles/persistence/source/origin/synthesis/encounter/gate/Gate.lean#L81) checks the local code obstruction. Sufficiency follows because the three coefficients q(p+r), r(q+p), p(r+q) sum to zero in characteristic two. Without productivity the zero rule survives. Without cancellation the unrestricted sum survives.

The [terminal test](../../forcing/extension-test/roles/persistence/source/origin/synthesis/encounter/gate/balance/compass/correspondence/availability/README.md#L27) is one bit at the end of a chain built from a specified panel. The sequence AC, (AA)A, B(CA), requiring silence, leaves 16, four, one. The [earlier six-rule calculation](../../word-spectrum-01a288cc/rules.py) suffices to refute two adaptive tests because on the target path any decision tree must separate that target from all five selected rivals. It does not price arbitrary queries or the identification of every possible law.

### W3. Which correspondence fails?

**Written independent check.** A probe cycle fixes exactly two count vectors of weight three. Ambient conjugation fixes every equivariant operation. No intertwining bijection can preserve that pair of actions. Separately, a swap of X and Y leaves two fixed letters and two two-cycles. Weight three gives four choices using only fixed letters, or four choices of a two-cycle plus one fixed letter. Argument reversal on operations forces equal left and right zero-case bits, leaves the diagonal bit free, and permits only zero or sum in each distinct-pair branch. Excluding the all-zero choice on those two branches gives 2·2·3 = 12. The fixed counts 8 and 12 rule out this second intertwining proposal. This says nothing about a bare bijection or a differently defined symmetry action.

**Scope correction.** Another 56 is the 4 × 2 × 7 short-record experiment. [All words](../../../obelisk-v7/ObeliskV6/Analysis/Memory/FourStateOperationalBridge.lean#L717) uses a rank-three target and the stated four-state model. For the 60° diamond, [the index ladder](../../../obelisk-v7/ObeliskV6/Analysis/Memory/FourStateSixtyCutoff.lean#L833) includes the four-state cutoff 3a² ≤ 2 for a ≥ 0 and 0 < ℓ ≤ 1/2. The earlier description of a partially formalized larger ladder must not obscure this explicit Lean result. No claim of universal minimality for 56 samples follows.

## 4. The history carried by a question

### H1. Exact collapse in the recursive model

**Lean source and written corollary.** Adopt [recursive disagreement](../../forcing/question-histories/Collapse.lean#L6), compare by all answers, and use the induced XOR as history composition. Double erasure gives x + (x + h) = h. For any acceptance predicate C with every additive suffix allowed, let K contain those translations preserving C everywhere. K is a subgroup. Two starts h and h′ have the same profile iff h + h′ belongs to K, by substituting u + h for the suffix variable u. Any finite profile quotient therefore has power-of-two size and every translation squares to identity. A nine-cycle would contradict both tests.

A different statement uses [the particular reachability predicate](../../forcing/question-histories/Collapse.lean#L67). For a live pair a,v and each target w, the allowed maps F(x) = B(x,v)w + B(x,w)v and G(x) = B(a,w)x attain Fa + Gv = w. The maps depend on w. This predicate gives one acceptance profile in the trial. Requiring one common choice of maps for all targets changes the quantifiers.

**Failure test.** On four pairwise live letters the response matrix I + J over the binary field squares to I. There are 16 parity profiles. Compare s and bbs. Their parity profiles agree. In the [signed comparison](../../forcing/frontier/index_check.py#L11) against a they have coordinate pairs (0,1) and (2,1), giving 1 and 9 by 2α² + β². Independently the shift-zero running residue i − 2j + 2h modulo nine, for signed counts of b,s,t, gives 7 and 0. Output counts and running residues are distinct observables. Changing the join parameter also matters. [The same a and bbs](../../forcing/continuation/Charge.lean#L30) give counts 1, 9 and 33 at shifts −2, 0 and 2.

**Resource test.** Appending bb preserves each parity row and cycles through all nine residues. A return test and arbitrary suffixes distinguish every residue. With both observables, the product is attained and necessary, giving 144 states and eight fixed-width bits. The residue alone fits in four unrestricted bits. The [six-register linear update](../../forcing/question-histories/Collapse.lean#L91) uses extra wiring, a seed and letter actions. The [written lower bound](../../forcing/question-histories/README.md#L7) uses the degree-six irreducible factor of the ninth-power relation over the binary field. Six applies to a fixed linear XOR step with a period-nine orbit. None of these counts prices the storage of an arbitrary raw derivation.

### H2. Composition, occurrence and evidence of action

**Lean source.** The [serial theorem](../../forcing/extension-test/roles/persistence/source/origin/synthesis/encounter/gate/balance/compass/correspondence/availability/Serial.lean#L53) allows any chosen leaf of a successful tree to start a serial run using the same multiset and attaining the same result, under the displayed pairing and addition laws. The remaining leaf order can change. A request for intermediate values, provenance or timing needs its own preservation argument. [The four-cell transfer](../../forcing/transfer/Rigidity.lean#L190) fixes the table under the specified alphabet, target and flat decoder. A free substitution claim fails on [the common-anchor example](../../rust-lean-review-01a288cc/silence/README.md#L9) where equal local replies hide a difference between G,I,G and G,F,G.

**Tracked positions.** Start with edges AC and BC. A and B have equal rows. A legal turn from C to either toggles AB, producing a triangle. The selected leaf separates from the other by [split](../../participation-trace/exhaustion/Roles.lean#L55). Under the promise that one of the two actions occurred, the final graph costs zero additional bits given this start. Reporting the recipient requires one bit beyond that graph. With another neighbor D the outputs additionally differ at AD and BD. For a known actor of degree d and two candidate neighbors, the two toggles share their mutual edge and differ on 2(d−2) edges. The [threshold](../../participation-trace/implicit/Trace.lean#L99) is d ≥ 3 for tracked endpoints. Erasing the tracking can identify the two outputs again.

**Written induction.** A deterministic equivariant selector of a single directed action from the current graph alone must fix [both endpoints under every symmetry](../../participation-trace/selector/README.md#L17). Swapping A and B excludes selecting either. [Unchanged](../../participation-trace/exhaustion/Roles.lean#L81) preserves their equal rows, so induction precludes a first split by this policy. An external choice or a bulk update changes the model. Reject a trace that infers the performed action solely from the unique triangular outcome. [Decoder conditions](../../encounter-bridge/Silence.lean#L75) and the [linked discussion](../../arc-01a288cc/participation.md) distinguish these questions.

## 5. Compiling a finite interface

**Source contract.** [Component](../../../obelisk-v7/core/Obelisk/Readings/Dynamics/Interface.lean#L58) exposes output and allowed mask, with refused commands leaving state unchanged. For an onto representation q, [extension_iff](../../../obelisk-v7/core/Obelisk/Readings/Dynamics/Interface.lean#L290) requires equal view and equal next q for every action within each fibre. Check both conditions. Iterate refinement from view equality until stable to obtain future equivalence F. Every actual split admits a separator built by prefixing the splitting command to a shorter separator. To certify minimality provide either this refinement trace or a separating suffix for every pair of quotient classes alongside the extension check. Decoding only today's output can pass while this test fails. [Composition](../../../obelisk-v7/core/Obelisk/Readings/Dynamics/Interface.lean#L197) assumes an environment respecting the interface. Preserve the [network delay](../../../obelisk-v7/core/Obelisk/Readings/Dynamics/Interface.lean#L231) or supply a separate fixed-point semantics.

**Signed specialization.** For all signed words, a fixed menu of LWR actions and a high-phase bit h as readout, put b = (x,z,ℓ), where ℓ is the low phase bit. Each action t has a row aₜ = (zL,xR,ℓL + ℓR), translation dₜ and constant kₜ. The rules h′ = h + kₜ + aₜ·b and b′ = b + dₜ imply [all-future equality](../../rust-lean-review-01a288cc/native/Probe.lean#L50) exactly at equal h and equal row evaluations. Independent basis bits give [1 + rank](../../rust-lean-review-01a288cc/native/Results.md#L30) because every assignment occurs and each bit updates by a known offset. Require an independent kernel witness on any claim that a new row raises rank. [X and Z](../../rust-lean-review-01a288cc/native/Probe.lean#L87) tie under Z|_|X and separate under Z|_|I. An old compressed value cannot recover the missing bit without further access.

**Boundary tests.** Exchanging the generators adds the quadratic x·z term through reordering. A bare mask swap gets the sign wrong. A sign as a mathematical output requires a separate [physical readout contract](../../rust-lean-review-01a288cc/native/README.md#L82). In the earlier port example compare [three classes](../../rust-lean-review-01a288cc/compare-dec12/Orbit.lean#L25) with [infinitely many](../../rust-lean-review-01a288cc/compare-dec12/Orbit.lean#L83) on adding C. [A live control can expose a bit](../../rust-lean-review-01a288cc/compare-dec12/Comparison.lean#L78). This alone supplies no compiler correctness proof.

## 6. When a finite reversible realization exists

**Written proof.** Use finite X, total deterministic commands fₐ, every start, every finite command word including the empty word and a final readout h. The device may have hidden states, with one preparation per start, one fixed permutation per command and one final decoder. There is no replenished environment, reset or clock. See the [reversible synthesis](../../Grand-Synthesis-01a28995/Synthesis.md) and [intervention hypotheses](../../Grand-Synthesis-01a28995/Bridge.md).

Let F identify starts with identical final answers for every word. Let E be the least equivalence satisfying, for **each** a separately,

    x E y  ⇔  fₐ(x) E fₐ(y).

Computing E by closing equality under forward action, reflection and equivalence terminates on finite X. Forward closure defines quotient actions, reflection makes each injective, and finiteness makes them permutations. F is the coarsest ordinary exact congruence. The two directions give the exact criterion **E ⊆ F**.

* If E ⊆ F, h factors through X/E and this quotient realizes the device. In fact X/F suffices. Each of its actions is onto because it is induced from a permutation of X/E by a surjection, hence bijective.
* Conversely suppose a device exists and fₐ(x) F fₐ(y). All positive repetitions of a followed by any suffix give equal readings. Choose the repetition count to be the order of the device permutation for a. This returns each preparation exactly, so arbitrary suffixes give equal readings already at x and y. Thus F reflects every action. F is also forward closed, proving E ⊆ F even in the presence of hidden memory.

A negative certificate can give two different F classes with the same successor class under one action, together with a separating suffix for the originals and evidence of future equality for the successors. An affirmative certificate can exhibit the quotient decoder, transition table, homomorphism and inverse of each action. A comparison of class counts is insufficient.

### Separate arithmetic proof for the 640 labelled cases

[Historical code](../../arc-01a288cc/test.py#L18) and [case rows](../../arc-01a288cc/menus.csv) specify the following test. States are the 15 two-subsets of labels 1 through 6. Choose k adjacent transpositions from the five edges of the path in label order. At one chosen actor edge a and exactly one target x sharing one endpoint with a, replace the usual label swap by a copy to a. Observe whether the current pair avoids 6. There are 8k·binom(5,k) choices.

Let C be the component of 6 in the selected path edges. E identifies a and x because both map to a. The ordinary swapped partner of x maps to x, hence reflection identifies that partner as well. Thus all commands on X/E act as the original swaps. If a and x differ on any vertex of C, a path of swaps moves that disagreement to 6. This makes h incompatible with E. Conversely if their intersections with C agree, the actor is outside C and the overwritten step leaves that intersection unchanged. Store just the intersection with C and apply ordinary permutations.

**New count using the component proof.** For c = |C| less than 6, the final c−1 path edges are required and the boundary edge is absent. Choose l = k−c+1 other edges among 5−c. The actor must be one of those l. Choose one of its two endpoints to retain, then one of the remaining 4−c outside labels to insert. There are no feasible cases at c = 6. Therefore the feasible count is

    Σ over c = 1,…,5 of binom(5−c,l) · l · 2 · max(4−c,0),

where inadmissible choices contribute zero. This gives the historical totals independently of the refinement program.

| k | All | Feasible | Impossible |
|---:|---:|---:|---:|
| 1 | 40 | 24 | 16 |
| 2 | 160 | 84 | 76 |
| 3 | 240 | 100 | 140 |
| 4 | 160 | 40 | 120 |
| 5 | 40 | 0 | 40 |
| Total | 640 | 248 | 392 |

**Regression pair.** Menu {12,56} overwriting 12 on 13 preserves membership in {5,6}. Menu {12,34} overwriting 12 on 16 destroys membership in {6}. Both have four ordinary future classes and thirteen reversible quotient classes in the historical table. Require opposite verdicts.

## 7. Proposed acceptance criteria and remaining obligations

| Requested claim | Required witness | Failing control |
|---|---|---|
| A result follows from the encoding | Elaborated statement, dictionary from source types, full dependency closure with hypotheses, proof accepted by the declared checker, and agreement of the translated result | Import the answer as a premise or silently strengthen the language |
| A unique answer is forced | Nonempty admissible fibre plus exhaustive constancy or a theorem proving it | Empty fibre, timeout, or a competing realization on the same retained data |
| A formulation preserves a derivation | A translation preserving every observable requested of that derivation, including occurrence and order if exposed | Equal root value with a different intermediate trace |
| The exact record is minimal | Attaining encoder, transitions and decoder plus lower bound for the identical request and cost model | Change reset access, action menu or permitted compression |
| An observation composes | Congruence under each admitted surrounding operation and feedback schedule | Common-anchor substitution or a newly visible permission |
| A choice was made | Evidence identifying the performed event, with tracking assumptions | Unique successor shared by two actions |
| A transformation is reversible | Explicit inverse or a certificate under §6 | Class-count comparison without checking merged pairs |

**Open.** A deterministic checker for a supplied proof, an algorithm guaranteed to discover proofs, and a translation deriving all historical declarations from one encoding are three distinct deliverables. This register establishes no total proof-search claim or corpus-wide translation. If a dependency, certificate or semantic bridge is missing, record exactly which one and keep the affected claim unresolved. Preserve any narrower theorem whose assumptions and proof are already available.
