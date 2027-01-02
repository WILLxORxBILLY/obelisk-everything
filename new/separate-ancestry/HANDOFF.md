# Reproduction and cross-session handoff

## Starting point

[Original December recovery](../observable-act/Atlas/Dec21-recovery/Fork-0118-to-0124-contact-permission.md) separates composition and occurrence. [Act identity](../act-identity/README.md) takes the whole nonidentity turn to be the distinction itself. [Intrinsic order](../intrinsic-order/BRIDGE.md) asks what order can be recovered without supplying a chronology. We remove joint ancestral readings. None of the experiments imports a spacetime dynamics or relies on an external manuscript claim.

The source baseline is [46acf194](https://github.com/WILLxORxBILLY/obelisk-everything/tree/46acf1940542585f46555649668d20ee36be46cc). Follow these specifications in order.

* [F2](https://github.com/WILLxORxBILLY/obelisk-everything/blob/46acf1940542585f46555649668d20ee36be46cc/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F2/text.md) A positive pair is already required. Under act identity this excludes an empty collection of acts. It supplies no least act.
* [F7](https://github.com/WILLxORxBILLY/obelisk-everything/blob/46acf1940542585f46555649668d20ee36be46cc/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F7/text.md) Finite rank is an additional restriction. The two infinite completions use countably many independent directions.
* [F8](https://github.com/WILLxORxBILLY/obelisk-everything/blob/46acf1940542585f46555649668d20ee36be46cc/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F8/text.md) Otherness extends to alternating bilinear comparison on generated charge profiles. Separation holds on the profile quotient.
* [F15](https://github.com/WILLxORxBILLY/obelisk-everything/blob/46acf1940542585f46555649668d20ee36be46cc/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F15/text.md) Test recovery by looking for two cases with identical records and different answers.
* [F16](https://github.com/WILLxORxBILLY/obelisk-everything/blob/46acf1940542585f46555649668d20ee36be46cc/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F16/text.md) A forced answer requires a nonempty fibre. An inconsistent record never witnesses an act.
* [F17](https://github.com/WILLxORxBILLY/obelisk-everything/blob/46acf1940542585f46555649668d20ee36be46cc/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F17/text.md) Finite derivability expressly grants joint availability. Run each side separately before using this criterion.
* [F18](https://github.com/WILLxORxBILLY/obelisk-everything/blob/46acf1940542585f46555649668d20ee36be46cc/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md) Turning changes a profile just when its comparison is positive. Moving a comparison across a turn gives the one-read construction.
* [F20](https://github.com/WILLxORxBILLY/obelisk-everything/blob/46acf1940542585f46555649668d20ee36be46cc/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F20/text.md) Finite words order an intervention. They supply no initial vertex for a history.

## What generated the result

The [original dictionary](../observable-act/Atlas/src/engine/w/fundamental/rust/src/dictionary.rs) and [engine](../observable-act/Atlas/src/engine/w/fundamental/rust/src/engine.rs) run unchanged. The [source adapter](../physical-bridge/source.py) supplies ten historical masks and the resulting port comparison table. The [acquisition routine](../intrinsic-order/swap.py) queries native force for contacts and movement before searching. Neither the table nor the ability to issue a query arises from nothing. The searches use the recovered rows, previous finite trees and explicit costs. Native covers, derive, turn, produce and force test the resulting certificates and their reversals. The external Python code performs search and constructs the infinite proof's finite prefixes. The Swift finite Core check concerns the preparation control. Native execution here means running generated .obl in the archived interpreter.

* [Lean proof](Carry.lean) and [axiom report](Carry.log) check the turn identities, old pair implication, local protocol obstruction and arbitrary finite positive-tree construction under their displayed hypotheses. The countable extension, global rigidity, price and hidden-route distance proofs are mathematical arguments with independent finite checks. Lean does not certify the interpreter or those complete arguments.
* The standard ingredients are fibre factorization, binary symplectic transvections, linear separation, countable extension, incidence matrix rank, decision tree counting and breadth-first search. No priority claim is made for these methods. The specific claims here concern which resources they require under the stated Obelisk operations. The [price proof](PRICE.md) counts structural answers. The [route search](CARRY.md) includes exponential dependence on rank. Neither prices a physical interface as free.
* A nonzero act functions on some input. No universal requirement that a specified physical carrier meet that act follows from this fact. A changed probe is a new experimental condition. A schedule, route choice, execution record and physical actuation each require separate justification.

## Questions for the next sessions

1. **Acquisition.** State exactly which comparisons and turns are callable. Challenge [the permanent witnesses](LIMITS.md) by identifying a native operation that breaks their invariance without importing an outside label, target or route bit. Check observation fibres again if admissible probes change.
2. **Physical bridge.** Test any proposed compulsion against [the identity assignment](ACT.md) on the private completion. Both incoming routes move, the two descriptions agree and each output has a predecessor. A firstness law must exclude that model without building a first stage into the semantics. An independent occurrence law is also needed if an act means a physical execution.
3. **Continuation.** [The graph threshold](INCIDENCE.md) allows all words up to a budget. For constrained exact-length schedules compare the sets of reachable answers directly. Distinguish obligatory execution from an available word and distinguish a hidden choice from intrinsic information creation.

## Reproduce

From the study directory in the repository or the extracted ZIP run the following commands. The historical source links above refer to the repository. Required executable sources and input ledgers are included in the ZIP. [Replay.txt](Replay.txt) records successful tool versions. Cargo needs its locked packages. The optional UI test uses Python Playwright with Chromium and regenerates the screenshot, whose pixels may differ by system.

    sha256sum --quiet -c CONTENTS.sha256
    bash replay.sh
    python3 lab.py
    python3 ui_test.py

Open [Lab.html](Lab.html) locally with no network. Run `python3 bundle.py` on a clean study to rebuild the archive, then `sha256sum --quiet -c SHA256SUMS`. The outer manifest includes the archive. The inner manifest covers each input file and the research outputs.
