# Signed clock execution and Lean boundary

[Compiler](compile.py) · [Runtime](dispatch.py) · [Native replay](verify_clock.py) · [Lean template](Joint.in) · [Concrete Lean file](evidence/Joint.lean) · [Axiom log](evidence/Joint.log)

## Actual controller

For a program computed from scratch, the instruction at a tick is determined by previous presence bits. Misses and turns both deposit zero. At synthesis time construct the next instruction for each reachable history and remove supersets of required pair differences. If more than twelve active inputs remain, split on a necessary distinguishing set until the [original finite Core](../force-discovery/build.sh) can compute the minimum repair. Native covers accepts all retained histories and rejects single bit deletions. Rust derive supplies five Boolean output formulas in other and change for each tick. Share repeated terms, then run the resulting graph directly. This adapts the [earlier compiler](../discovery-feedback/compile_policy.py) to different actors. It does not assume those earlier plans.

| Menu | Worst clock | Shared changes | All Boolean nodes | JSON bytes | Native judgments | Last collision |
|---|---:|---:|---:|---:|---:|---|
| [Original](native/0) | 25 | 1,986 | 5,057 | 88,116 | 344 | 928 and 957 |
| [Add 14](native/14) | 24 | 1,710 | 4,329 | 75,207 | 321 | 4096 and 4288 |
| [Add 71](native/71) | 24 | 1,790 | 4,534 | 78,717 | 325 | 1696 and 1913 |

All 990 judgments pass. The upgraded clocks use the single-use five-turn policies. Grade 14 realizes minimum activation across menus. Grade 71 illustrates the more demanding five-turn constraint. [Actions.obl](native/14/Actions.obl) generates the extra port by nested other, then applies turn. It checks every used reader prefix against each basis comparison. Reversing the actor order fails all aggregate tests. This verifies the grade semantics of each proposed move. Ordered crossing corrections are checked in Python.

[Clock.obl](native/0/Clock.obl) includes both turns and reads in the transcript, retaining codes 0 and 2 for signed answers, 1 for absence, 3 for a turn and 4 only for padding after termination. A turn is known deterministically from the history and conveys no external information. Each compiled program has 4,320 distinct full histories. Truncating one tick early gives 4,312, with eight colliding pairs. For example states 928 and 957 follow the [same 24-tick history](native/0/verify.log) and differ on tick 25. A specific collision tests this program. The [universal adversary](ADVERSARY.md) excludes every cheaper program.

## Formal checks

From the case reconstruction, [lean.py](lean.py) emits the support masks, absence masks, comparison forms, charged list and initial grades. Lean computes all fixed-menu triples, a successful four-turn exposure, failure of every full-menu pair, and the complete list of qualifying single additions. It also checks the two-frame bound on every original support and every charged actor in initial coordinates. An arbitrary reached frame is the image of this one by a product of linear isometries. Applying its inverse sends the true support to a bank support and conjugates the next transvection to one of the charged actors. The geometric proof in [TWO.md](TWO.md) gives the same local result without this enumeration.

Lean proves the common-path arithmetic, the tariff lower bound and the leaf count of a complete sign branching tree. Finite checks use native_decide and Lean.ofReduceBool. The historic table correspondence, passage from every policy to the adverse histories, charge injection, program synthesis and path replays remain written and executable proofs outside Lean. Two development attempts failed on lemma names and an underspecified rewrite. The final checked file contains no placeholders.

## Applying native force to the lower bound itself

[Generator](force.py) · [Three-turn twins](force/Blind.obl) · [Last two frames](force/Remaining.obl)

The first program takes all 512 ordered triples, selects an actual pair of signed states from an invisible support for each, and loads all forty availability columns. Covers fails even with the word index supplied. Force returns free on each of the 512 fibres for the selected opposite-sign demand. [Prefix indices](force/prefixes.json) list the word, two state labels and distinguishing grade. The second program uses all 32,400 pairs of a charged actor and a support in initial coordinates. For each it selects two states agreeing on every exposed hit, padding missing positions with zero, and an unobserved grade where they differ. Nonhit grades agree by support membership. Native other and force check equality in all three available hit positions and inequality on the withheld bit. [Indices](force/twins.json) list u,v and the omitted grade in actor-major then support order. The generator and Lean checks certify coverage of the input cases. These 517 additional obligations bring this pass to 1,507 new native judgments.
