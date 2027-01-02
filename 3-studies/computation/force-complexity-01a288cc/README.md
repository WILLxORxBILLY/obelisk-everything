# Force logic and complexity in Obelisk, December 11–18

**The December work already gave Obelisk a language of questions, a criterion for logical consequence, two concrete procedures for testing forced equality and a way to charge for forming an answer.** The signed boundary prototype implements a narrower task. It finds the distinctions a live state must preserve. That is one of the questions the original development asked.

[Exact session timeline](Timeline.md) · [December 12 completeness paper](../output/pdf/Obelisk-Completeness-Theorem.pdf) · [December 12 complexity paper](../output/pdf/Obelisk-P-versus-NP-Orthogonality.pdf) · [December 17 integrated account](../multi-cut-complexity/full-chain/REPORT.md)

## The chronology answers which logic came first

Chicago time, 2026. Entries on December 14–16 also use Git history. A captured source-writing call dates a draft, whereas the reply dates the result reported to the user.

| When | What the record establishes |
|---|---|
| Dec 11, 20:01 | The exchange construction used a single ternary relation on two alternatives. Six tests per 3-CNF clause preserve feasibility. [Original derivation](../obelisk-core/replay/original-complexity/README.md#L7) |
| Dec 11, 20:10–20:26 | The first force-switch source identified in this pass and the result about completions. [Inevitable](../inevitability/Inevitable.lean#L61) |
| Dec 11, 20:27 | A separate packet model quantified over histories compatible with three registers, with an explicit feasible example. A flat history refutes inevitability. Two histories may agree on positivity and differ on magnitude. [Definitions and reduction](../gravity-complexity/hardness.md#L3) |
| Dec 11, 21:05–21:12 | The screenshot thread wrote the Cohen construction after the switch draft. The four-endpoint application assumes calibrated signed contexts and a particular quantum interpretation. [Original scope](../forcing/README.md) |
| Dec 12, 08:09–08:18 | Perp, then the user's “The distinction is the existence of logical calculus”, then Calculus. [Formula and proof](../minimum-recovery/calculus/Calculus.lean#L21) |
| Dec 12, 08:40–08:42 | The user proposed “p is orthogonal to np”. The result changes the comparison from a single pair to a sequence. [Original statement using standard complexity definitions](../minimum-recovery/asymptotic/README.md#L23) |
| Dec 13, 11:01–13:23 | The thread recovered the omitted asymptotic argument, connected orthogonality to entropy, identified the switch in response to “The force logic forces the solution, always”, then ported the phase fold and graph solver to Swift. [Session events](Timeline.md#L23) · [Native scope](../obelisk-core/replay/native-force/README.md) |
| Dec 14–15 | Commit dd5a0aea introduced shared-wire circuit bounds and the nonuniform class. The holonomy and affine-cover work separately counted products, cut wires and cosets. [Source](../../obelisk-v7/ObeliskV6/Analysis/Information/SignCircuitCut.lean#L14) · [Scope review](../../obelisk-week-rundown-2026-12-16/verification/batch-2.md#L93) |
| Dec 16, 18:43 | ca794c69 collected earlier studies under research. That archive date differs from the source-writing dates. [Git log](obelisk-v7-git.txt) |
| Dec 17, 10:08–15:42 | 14dc24b0 included OneOther, ForceSwitch, the recovery calculus, asymptotic closure and PanelEntropy. 7df3d7c7 added PanelCost. 9cba4873 added Width, SinkRankTwo and HC4Nine. [Core](../../obelisk-v7/core/Obelisk.lean#L164) · [Analysis](../../obelisk-v7/ObeliskV6.lean#L667) · [Ledger](../../obelisk-v7/ledgers/dec17.md#L100) |
| Dec 17, 12:38 and 20:42 | Two threads separately recorded the uniformity obstruction and the distinction among logic, information, formation and dynamics. [First thread](Timeline.md#L37) · [Second thread](Timeline.md#L40) |
| Dec 18, 07:09 | The S₄ study reported 151 normalized patterns excluded, 48 open. Its deductions assume the preceding reductions. [Latest linked study](../multi-cut-complexity/hc4-mod16-and-hc5/s4-compose/joint54/quotient1/REPORT.md#L5) |

## What “force” meant in the different files

**A forced value** is shared by all legal completions of a particular partial record. **A determined question** has some fixed value within each record class. That value can change between classes. **A derivable question** is computed by a finite formula from the allowed reads. These distinctions resolve the apparent conflict between knowing the answer must follow and needing to compute it.

* [Cohen.lean](../../obelisk-v7/ObeliskV6/Analysis/Record/Cohen.lean#L68) defines atomic forcing by agreement of every extension deciding a site. A written value persists under extension. [Twins](../../obelisk-v7/ObeliskV6/Analysis/Record/Cohen.lean#L154) are two realizations with the same record. A decoder exists exactly when all twins agree on the target. With a disagreeing pair, the disagreement bit can take both values because diagonal pairs also exist. The additional generic construction uses independent copies and a countable family of dense requirements.
* [Modal.lean](../forcing/modal/Modal.lean#L46) uses maximal compatible families as possible worlds. Necessity ranges over all such families, possibility over some. This supplies no update rule.
* [ForceSwitch.lean](../../obelisk-v7/core/Obelisk/Readings/ForceSwitch.lean#L58) gives `Extend(F,s) ↔ (s = false ∨ Sat(F))`. The false fallback guarantees consistency. A true switch is possible exactly for SAT. Every completion keeps it false exactly for UNSAT. The decision is unique even when many witnesses exist. The general [Swift graph solver](../obelisk-core/Sources/ForceGraph.swift#L65) checks feasibility before reporting forced equality.
* The [ternary exchange reduction](../../obelisk-v7/core/Obelisk/Readings/OneOther.lean#L117) asks a different question about existence. Its ternary test is “not all equal” on two alternatives. One shared reference fixes the reading of bits up to global reversal. The six-test construction and the force switch share a SAT source problem. They have different targets and encodings.

## The actual language of questions

In [Perp](../../obelisk-v7/ObeliskV6/Analysis/Record/Perp.lean#L8), a question is a function from admissible realizations X to Bool. For questions S, the hidden pairs S⊥ agree on every member of S. Questions in S⊥⊥ agree on every hidden pair. In [Calculus](../../obelisk-v7/ObeliskV6/Analysis/Record/Calculus.lean#L21), the four constructors are bit, read, other and change. The last two evaluate as XOR and signed change. Comparing x with its conditionally signed copy implements AND. This gives conditional selection.

For finite S, [completeness and proof_or_collision](../../obelisk-v7/ObeliskV6/Analysis/Record/Calculus.lean#L90) give

    S ⊢ b  ⇔  b ∈ S⊥⊥  ⇔  ∀ x y, answers(S,x) = answers(S,y) → b(x) = b(y).

Here a formula is syntax, b is the function it denotes, and Derives says that a formula with this meaning exists. This is an existence theorem. It gives no general efficient search procedure. For infinite S the finite-support condition matters. [Limit](../minimum-recovery/calculus/Limit.lean#L70) exhibits a stream whose entire coordinate record determines whether a 1 ever occurs while every finite formula misses some possible spike. [Another theorem](../minimum-recovery/calculus/Limit.lean#L33) rules out computing AND using only constants and XOR.

A minimal example within these semantics takes S to contain the two input bits x and y. The question x AND y is forced to 0 when x is known to be 0. It is undetermined while x is 1 and y is unknown. Both inputs together determine it on every row. One signed change computes it. A derivation can establish that formula even if no run has occurred.

The [recursive question grammar](../minimum-recovery/recursive-otherness/Terms.lean#L12) separately allows comparisons as operands. It identifies `[b,[b,x]]` and `x` by answers, although the expressions have different construction trees. [Cancellation](../forcing/question-histories/Collapse.lean#L6) and [read-and-discard](../minimum-recovery/occurrence/Occurrence.lean#L113) explain why derivation and execution history require different evidence. A past event is forced by a record precisely when the compatible histories agree on it.

## The standard complexity definitions and the Obelisk result

Use finite encodings. P requires one deterministic algorithm with a polynomial worst-case bound in input length. NP requires polynomially bounded certificates and one polynomial-time verifier. coNP comprises complements of NP languages. These are the definitions the paper imports. [Stephen Cook, The P versus NP Problem](https://www.claymath.org/wp-content/uploads/2022/06/pvsnp.pdf)

Every pair of distinct strings has an efficient separator, namely equality with one fixed string. This makes single-pair blindness too weak for comparing P and NP. [Asymptotic](../../obelisk-v7/ObeliskV6/Analysis/Record/Asymptotic.lean#L18) instead uses

    q ⟂∞ d   ⇔   ∃ N_q, ∀ n ≥ N_q, q(xₙ) = q(yₙ).

For a family exhausted by finite panels, the sequence double complement equals finite signed derivability. The [historical Lean log](../minimum-recovery/asymptotic/check.log#L40) records the abstract theorems. The [written application](../minimum-recovery/asymptotic/README.md#L25) uses countability of finite programs, closure of P under fixed finite Boolean formulas, P ⊆ NP and NP-completeness of 3-SAT.

    P = NP   ⇔   P^⊥∞ = NP^⊥∞
    P ≠ NP   ⇔   a sequence of opposite SAT pairs eventually fools every fixed P test.

One threshold per test is essential. Every finite list of polynomial tests must admit some opposite-answer pair for separation. A particular pair can always be distinguished. The same sequence argument transports through the [six-test reduction](../obelisk-core/replay/original-complexity/README.md#L13). An efficient all-input decision of switch forcedness would also decide SAT by complementing its answer. Neither branch has been established by this equivalence.

## Which costs did we actually define?

The [December 17 session](Timeline.md#L40) separated logic, information, formation and dynamics. Each asks a different question about the same target.

| Quantity | Exact meaning and scope |
|---|---|
| Derivability | A finite signed expression computes the target everywhere on the supplied domain. A formula tree records a way to compute it. Alternative trees can denote the same question. |
| Opposite-pair uncertainty | Draw uniformly from two realizations with opposite target answers. They leave one bit of uncertainty if the recorded answers agree and zero if they differ. [PanelEntropy](../../obelisk-v7/ObeliskV6/Analysis/Record/PanelEntropy.lean#L31) proves the maximum over these pairs and the equivalence with exact decoding. |
| Formation cost | A shared program may fan out intermediate wires. For w ≥ 1, J_w(f) minimizes paid change gates over encoders Q of at most w output bits with f = g ∘ Q. Constants, XOR, reuse and an arbitrary final truth table g are free in this model. [PanelCost](../../obelisk-v7/ObeliskV6/Analysis/Record/PanelCost.lean#L69) proves that, at budget s, the best worst-pair uncertainty is one bit exactly when s < J_w(f). At width one, J₁ equals multiplicative complexity. At width n on n inputs, passing all inputs directly makes J_n zero with a free decoder. |
| Continuation memory | The minimum fixed bit width for K different required response profiles is ⌈log₂ K⌉ with unrestricted encoding. Restrict the encoder or the available probes and the optimum can change. The [binomial bound](../../obelisk-v7/ObeliskV6/Analysis/Record/HigherOrder.lean#L163) and [prefix example](../obelisk-core/replay/critical-binomial/README.md#L20) require specified future questions. The 12,289 memoized states for a fixed impossible instance count implementation work. That fixed instance has one decision class. |
| Decision and all outputs | The [18-bit broadcast example](../multi-cut-complexity/full-chain/REPORT.md#L3) reports one AND for a decision, 18 bits of continued gradient memory and 152 ANDs to emit all signed transition bits together. The report supplies written arguments and finite checks. The [HC₄ theorem](../../obelisk-v7/ObeliskV6/Analysis/Complexity/HC4Nine.lean#L1403) separately excludes eight ANDs for the stated four-vertex function. |
| Uniform time | One fixed algorithm must work across all lengths. The [native implementation](../obelisk-core/replay/native-force/README.md#L17) reports 4,161 small ordered formulas checked, with both solvers agreeing on 4,157 SAT and 4 UNSAT. The final paragraphs exhibit specific families requiring exponentially many explicit entries or prefixes for these implementations when uncapped. A work-limit stop leaves the answer unresolved. |

Two quantifiers connect the cost results. In the finite budget game every candidate encoder must have **some** opposite-answer collision to prove a lower bound. The pair may depend on the encoder. For the uniform class, take the first m tests of an exhaustive enumeration of polynomially clocked programs. Write E_m for their worst fair-pair uncertainty over valid opposite 3-SAT inputs. A fixed finite list can be combined by a fixed finite decoder. The [entropy derivation](../obelisk-core/replay/entropy-chain/README.md#L17) therefore gives

    P = NP   ⇔   some m has E_m = 0.
    P ≠ NP   ⇔   every m has E_m = 1.

A finite check ranges over its actual test and input set. Zero empirical collisions on a sample cannot certify zero over every valid input.

## The December 17 correction that must travel with the result

The [12:38 session](Timeline.md#L37) already identified a defect in using the December 14 theorem for unrestricted nonuniform circuits. [PolySignClass](../../obelisk-v7/ObeliskV6/Analysis/Information/SignCircuitCut.lean#L996) allows a fresh circuit at each length. Thus for every infinite binary sequence a the predicate q(x) = a[|x|] belongs to the class with zero gates. There are uncountably many such predicates. [The hypothesis hExh](../../obelisk-v7/ObeliskV6/Analysis/Information/SignCircuitCut.lean#L1133) asks for a countable sequence of finite panels including them all. Its premise is impossible. The conditional theorem is logically valid and vacuous for that class. Uniform clocked programs have finite descriptions, so the December 12 argument survives. The finite panel cost theorem also survives.

The same session proposed a uniform search criterion. For a prefix p, let V(F,p) say a satisfying completion exists. Then V(F,p) = V(F,p0) OR V(F,p1). Starting at the root, expand the retained prefixes and merge children with the same record. A single polynomial-time record rule giving polynomially many attained values per layer and preserving viability within each class would suffice to decide SAT. Conversely a polynomial-time SAT decider could supply the viability bit itself. This is a written equivalence. It gives no construction of the missing uniform rule.

The [20:42 session](Timeline.md#L40) sharpened this. On the uniform distribution over candidate children before merging, if the previous width is at most B ≥ 2, overflow forces H(record) ≥ 1 + ½ log₂ B. A class mixing viable and dead children forces H(viability | record) ≥ 1/B. Keeping both below those thresholds throughout a search suffices with a polynomial budget and uniform polynomial-time rule. These are frontier entropies under the specified distribution. The earlier fair-pair game can assign all its weight to a single mixed pair.

## What the boundary prototype kept

The [prototype grammar](../rust-lean-review-01a288cc/native/ob#L270) and [compilation derivation](../rust-lean-review-01a288cc/native/Results.md#L15) implement a specific live signed system. They compute response equivalence for supplied actions and a sign reading. Adding an independent left action separates X from Z and raises the minimum from two to three bits on the full one-cell domain. The implementation lacks general syntax for quantifying over completions, deriving arbitrary Boolean targets from read families, minimizing shared nonlinear gates or expressing uniform complexity classes.

The historical language therefore answers a wider question than “what do I retain?” It also asks what follows from a record, which formula computes that consequence, what work constructs the record, and what a single rule can preserve through successive interactions. The [native force operations](../obelisk-core/Sources/Compiler.swift#L48) are separate executable tools. The [December 18 mutual-inscription checks](../../obelisk-v7/research/v7/mutual-inscription/Checks.md#L28) explicitly used them for reduced constraints and controls. Their use there supplies no general event-history theorem.

The [native orthogonality entry](../obelisk-core/Sources/Compiler.swift#L46) checks an explicitly supplied finite-state presentation. Its exactness for that input format does not exhaust all polynomially clocked programs. The [local suite](../obelisk-local/docs/duality.md) distinguishes the imported proof sources from stage experiments.

## Coverage and verification

* The [Codex scan](scan.py) used event time from December 11 00:00 through December 18 07:41:45 Chicago. It inspected 749 rollout files across sessions and archived_sessions including 329 compressed logs. There were 415 in-window segments with user or assistant messages, 407 distinct thread IDs including 39 main, 9 forks and 359 children, grouped into 48 families. [Counts](counts.txt) · [Segments](segments.tsv) · [322 targeted message locations](session-locations.tsv). The selected messages include requests, hypotheses and retrospective summaries. They do not represent 322 independent results.
* No qualifying Codex messages surfaced on December 14–15. Git has activity on both days. [v6 all-ref log](obelisk-v6-git.txt) · [v7 all-ref log](obelisk-v7-git.txt). The additional [screen](extra.txt) covered accessible Obelisk-named Claude project logs and dated visualization source files. External conversation services and other private histories are outside the count.
* The [repository search](screen.py) covered 290,110 source and prose file paths across v6-wt, v6, v7, the frozen core and 17 sibling v7 worktrees, plus 7,745 selected text members in 201 top-level worktree ZIPs. [Counts](screen.txt) · [Matching paths](source-hits.tsv) · [Additional visualization paths](visual-sources.tsv). Repeated copies count as paths. The search includes hidden and ignored project files with the listed extensions and excludes dependency, build, VCS and audit directories listed in the script. It does not recursively open nested archives.
* Three subagents separately checked forcing, cost and v7 integration. This was source screening with targeted reading, comparison of historical logs and inspection of theorem hypotheses. No new proof build, benchmark or fixture replay was run. The missing general uniform bound and the universal reduction of all research claims to one encoding remain open.
