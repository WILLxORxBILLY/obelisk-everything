# What loses its symmetry?

**Correction to the interpretation.** The independent coordinate flips studied below form a different group of permutations from the two named exchanges in Obelisk. Their intersection consists of the identity and simultaneous reversal. Both named exchanges preserve the distribution for every p. The theorem about coordinate flips stands. It says nothing about symmetry breaking of the named exchanges. [Formal verification](../otherness/Exchanges.lean) · [Revised account](../otherness/Otherness.html#square)

In 1894 [Pierre Curie, §4](https://fondationlouisdebroglie.org/AFLB-193/CURIE.TEX2.pdf#page=8), asked which symmetries would have to be absent for a particular phenomenon to occur. Here the phenomenon is the ability to use a trace to choose between two mirror-related actions.

## Three questions about a turn

[The rotating detector](README.md) has readings F = a + x, B = a − x, L = a + y and R = a − y. Reflection sends y to −y, preserving the first two readings and exchanging the last two. It also preserves the determinant a² − x² − y².

- **Is the scene left–right symmetric?** Exactly when y = 0.
- **Is the response on the cone boundary?** Exactly when a² = x² + y². For fixed F and B this gives the largest possible magnitude of L − R in this response family.
- **Can a reader tell which side is brighter?** That depends on what it observes. A reader of F and B alone cannot distinguish the reflected scenes. A reader of the sign of a nonzero y can.

The first condition describes a plane, the second a cone. They intersect along rays where x = ±a and y = 0. The mirror operation being considered here is the ordinary invertible reflection y ↦ −y. The Ising change of pairing exchanges x and y. These operations are distinct.

A deterministic rule respecting reflection must give zero signed steering at an input fixed by reflection. The output would have to equal its own negative. Random choice can still produce a definite turn, but a fair turn independent of the light gives no directional advantage. An asymmetric input can instead guide a perfectly symmetric rule. Reflect both the input and action and the rule still holds.

## A precise sense in which memory loses a symmetry

Let W be the side on which the light was seen. Let M be the sign of a trace read later when the light is inaccessible. Assume both are individually balanced. Assume the question is to recover W from M alone with equal credit for either correct answer.

Write p for the probability that M equals W. Every such two-sign distribution has this table.

| | Trace left | Trace right |
|---|---:|---:|
| World left | p/2 | (1−p)/2 |
| World right | (1−p)/2 | p/2 |

Compare two transformations. Flip just the trace, or flip the trace and world together. The joint law always survives the second. It survives the first exactly when p = 1/2.

**Theorem.** Some fixed decoding rule beats chance if and only if the joint law has lost invariance under independent flips. Within the two independent sign reversals the remaining symmetry is simultaneous reversal.

**Proof.** At p = 1/2 every entry is 1/4. Each decoder gets two entries right, one per column, for a total of 1/2. At p > 1/2, follow the trace. At p < 1/2, reverse it. This covers even a perfectly inverted record, which preserves as much usable information as a perfectly faithful one.

The best possible score is max(p, 1−p). Thus p = 0.51 and p = 1 have the same remaining flip symmetry and quite different reliability. If W and M are coded ±1, their average product is 2p−1. Its sign tells us how to decode. Its magnitude determines the advantage. The two individual averages vanish throughout.

## Where the philosophy starts

All four joint configurations are still possible when 0 < p < 1, even when the law loses independent-flip symmetry. A trace can carry a directional difference without making the organism prefer either side overall. Its significance here is relative to an action and a criterion of success. For example, a rule that follows the trace in search of light could reverse when the goal becomes avoiding light. The relation alone does not assign that goal.

In [Bosgraaf and Van Haastert, 2009](https://journals.plos.org/plosone/article?id=10.1371/journal.pone.0006842), a shallow chemical gradient slightly biased where *Dictyostelium* cells extended protrusions. Persistence amplified the bias. This is a biological example of direction emerging from ongoing movement coupled to a cue. The binary table is a mathematical example, not a fit to those cells.

The symmetry calculation compares probability laws. It does not show a spontaneous physical transition. A coupling that favors matching can already remove the independent symmetry from the governing rule. [Explicit and spontaneous symmetry breaking](https://plato.stanford.edu/entries/symmetry-breaking/) require different evidence. To establish a write and subsequent use, one would also need to show that the encounter changes the trace, that the change outlasts the cue and that altering the trace changes action. To establish internal simulation one must further account for how the system evaluates an action it has yet to take.

## Verification

[Symmetry.lean](Symmetry.lean) checks the fixed-input result, balanced probability law, completeness of the parametrization, simultaneous symmetry, independent-flip criterion and decoding theorem. [Lean output](symmetry-check.txt) records six results using only the three standard axioms. This standalone argument concerns classical binary records. It adds no claims about physical fusion to the project registry.

~~~sh
cd chatgpt-intake
lake env lean -DwarningAsError=true ../fusion-turn/Symmetry.lean
~~~
