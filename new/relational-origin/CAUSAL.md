# Can otherness make an encounter obligatory?

[Open the offline causal atlas](causal.html) · [38 · Local criterion and realization](REPORT-38.md) · [39 · Authentication and completion](REPORT-39.md) · [Replay](causal/replay.sh) · [Starting point](ENACTMENT.md)

**Persistence alone permits an active network that avoids the response forever.** There is a local reduction under a precise extra condition. On a finite tree of viable moves, admit every continuing walk and give each junction access only to its incoming arm. Every directed move recurs on every walk **iff** at each junction the allowed exits form a single cyclic permutation of its arms. Even nondeterminism in the local relation is ruled out by the conclusion. There is no assumption of fair choice among alternatives.

The smallest working chain has two live links $x\to y\to p$. Each move updates only one recipient and must keep both comparisons positive. The viable configurations form a four-vertex path. Reversible deterministic reuse on its six incoming incidences plus invariance under the common turn $T_x$ leaves just two possibilities. A **single possible switch** of active link excludes reflection at both junctions. Every continuing walk must now take all six directed moves, once per tour. The last result supplies the needed incoming distinction without any event number. In the example below a green cell means that order has occurred in the displayed experiment.

![The four configurations, directions and six payments](evidence/causal-return.svg)

## Where this stops

* **Starting.** No premise on permitted moves excludes a world that does nothing. The theorem is conditional on activity continuing on the specified network. There is no clock or requirement to start it. Stopping, choosing a different independent component or permitting arbitrary time reversals changes the contract.
* **Routing.** The sharp rule at degree two is to use a different arm if possible. Three links already admit an avoiding cycle. A general higher-degree cyclic order is extra information. The theorem characterizes a class of operational interfaces, with no claim of a unique least mechanism across arbitrary languages.
* **Binding.** With $p=x$ and stable profile identities the six payments are the entire ordered triangle. Replacing 1 by 5 in the return slot can preserve all internal comparisons and all calibrated charge readings forever and still miss $2\to1$. Recovering the binding requires exterior information. An equality of profiles does not identify a particular occurrence token.
* **Completion.** The tour returns exactly to its starting state. A live output plus a trusted transition can certify the last hit. A state that could also be the prepared input cannot by itself certify past action. A finite autonomous bijection cannot settle permanently on a new readout. The sharp memory requirements, including the difference between known and arbitrary starting phase, are in [39 `4](REPORT-39.md#4--exact-completion-costs).

### Other plates

[Passage through both junctions](evidence/causal-junction.svg) · [Hidden displacement in rank four](evidence/causal-shift.svg) · [The return at step six](evidence/causal-age.svg)

## What the actual language says

The [dictionary](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md#4-the-code--closed-32-word-lexical-dictionary) and the pinned evaluator's `dict` were checked together. [Native evidence](evidence/causal-native.txt) records the actual token order. The alphabet is closed. `A`, `C`, $q$, the walk and the junction relation are mathematical variables in the proof. No new language operation has been added.

| Entries | What they contribute here |
|---|---|
| 1–5 `model port line case word` | Scope, named ports, noncollapsed two-end lines, aligned cases and signed words. A valid line constrains a value. The native negative controls reject a collapsed join and a generated profile used as a port. |
| 6–11 `bit read compare other change branch` | Constants, available reads, pairing or membership, XOR, AND and a conditional expression with supplied operands. The exit choice uses a live comparison. The TwoBits product exposes the failure of a compressed parity record. |
| 12–14 `turn braid produce` | F18 transvection, F19 factor passage, gated positive sum. The live chain counts effective directed recipient changes. Its receipt is computed from the same two gated inputs. An ordered product and a specified direction of physical action are different demands. |
| 15–18 `witness compose compile enact` | Bracket test, shared-end elimination, quotient refinement and prescribed signed-word evaluation or duality. The panel in 38 adds a requirement that adjacent output lines be composable. No dictionary entry demands that new lines appear. In particular `enact` takes actual arguments. |
| 19–22 `covers force switch perp` | All-fibre determination, one-fibre verdict, a formula satisfiability switch and hidden pairs. The displaced return gives a pair in the kernel of local comparisons. `switch` does not select an active link. |
| 23–26 `cancel derive reuse reversible` | Even cancellations, finite derivation, refusal-aware continuation compatibility and two-sided congruence. The six incidences permit an inverse. The four payload configurations alone lose a necessary distinction. Neither congruence creates a step. |
| 27–32 `build encode decide perp_inf prove refute` | Circuit synthesis, representation width, uniform decisions, asymptotic blindness and judgments over specified claims. A state count does not give a gate budget. The native tests decide a finite value problem and reject the flipped judgments. |

[Original specifications](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec) start from availability, symmetric self-silent witnessed otherness and queries (F1–F3). We use the additive alternating comparison and positive production on the specified linear profiles. The existence of a directed slot path, a movable third slot, a retained result and its copy interface are operational assumptions. F12–F14 fix admissibility, observation and which equality to preserve. F15–F17 demand separation and finite derivability on that actual population. F18–F19 fix algebraic actions. F20 admits the empty trace, F21 tests continuations and F22 takes their quotient. D6's amendment and F22 explicitly flag autonomous extension as a separate question. Dec 29 pair-local permission and the stronger actual commitments in the walkthrough are distinguished in [35 `1](REPORT-35.md#1--what-the-current-sources-already-prove). [39 `3](REPORT-39.md#3--a-receipt-without-an-event-label) applies the recovered Dec 21 TwoBits and compression tests on this same live chain.

### Transfer to other lanes

An acquisition or routing proof can use the tree theorem by presenting the actual reversible configuration graph, showing what identifies the incoming arm, and checking the local exit tables. For a coarser requested label it suffices to bind each required payment to a traversed transition. If the graph has cycles, or if the mechanism can listen to additional state, the equivalence needs a new check. If site activity can be bypassed, include the active tap in the evidence. An issued example establishes feasibility only. [Peer comparisons with the original inputs](REPORT-39.md#2--same-trials-as-the-other-lanes) · [First survey](heads-44.tsv) · [Second survey](heads-45.tsv).

## Replay and scope

From this directory with `B` set to the absolute path of the [pinned interpreter](CHECKS.md), run `bash causal/replay.sh --visual`. The archive includes `START.md` and the pinned Rust sources with the existing stand-in dependency. Tested with Lean 4.15.0, Rust 1.90.0 and Python 3.12.14. Set `LEAN415` to the Lean executable if necessary. The optional offline visual audit uses Python Playwright 1.62.0 and Chromium 156. Set `CHROMIUM` to the binary or omit `--visual` when unavailable.

| Evidence | What was checked |
|---|---|
| [Tree](causal/Tree.lean) · [Live](causal/Live.lean) · [Panel](causal/Panel.lean) · [Shift](causal/Shift.lean) · [Permanent](causal/Permanent.lean) | Necessary and sufficient local trap criterion, the actual six-step orbit and inverse, ordered product guard, projections, finite recurrence and horizon separation. Five new modules, warnings treated as errors. Printed axioms use at most `propext`, `Classical.choice` and `Quot.sound`. No `sorry`. The equivalence with one cyclic permutation, dimension bounds and attaining memory constructions are written proofs. |
| [Finite audit](evidence/causal-check.txt) · [Prices](evidence/causal-bounds.txt) | All 484,457 nonblocking tables on the 145 labelled trees of orders two through five, the two rank banks, three peer fixtures, and independent resource checks. |
| [Four](causal/Chain4.obl) · [Six](causal/Chain6.obl) | Four starting triples per rank, six steps each, two line compositions and the exact TwoBits test. The pinned evaluator accepts both files. Each of 26 individually reversed judgments fails at its own index. |
| [Visual audit](evidence/causal-visual.txt) | Four SVGs regenerated, three viewport sizes, all displayed shifts with every exposed probe combination and both charge settings, plus the completion cost curves. |
