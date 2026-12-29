# Do the two direct products have to equal their longer forms?

**Both equalities hold for the profiles and the charged sign. Both fail in the original derivation record.** Even if the two original actors carry every firing on both sides of a reading, both equalities can still fail.

Write $u*v$ for the ordered positive construction. A firing is active exactly when the meanings differ. The two questions are

$$
A=x*y \ \stackrel{?}{=}\ C=x*(x*(y*x)),\qquad
B=y*x \ \stackrel{?}{=}\ D=y*(y*(x*y)).
$$

The pairs $A,C$ and $B,D$ have the same meaning $Z$, the same leaf multiplicities modulo two, the same first leaf and the same made status. Their signs agree within each pair. The orders $A,B$ have opposite signs. These are the two [specific tests](../bare/SeedClose.lean) remaining after right carrying by the seeds on every active pair has been granted. That grant is a hypothesis in the earlier theorem. The bare pair itself supplies no such grant.

Under that hypothesis each direct answer satisfies a sharp [depth dichotomy](SPECTRUM.md). Failure means the answer is confined to depth one. Success means it occurs at one and every depth from three onward. [One actual firing](REUSE.md) gives the same output from either side of each proposed equality, even when the two roots differ.

| Reached readings needed | Exactly one failure | Both failures |
|---|---:|---:|
| [Unrestricted](MINIMUM.md) | 5 | 6 |
| [Both seeds carry on the right](MINIMUM.md) | 6 | 6 |
| [Original sign readable](SIGNED-MIN.md) | 8 | 10 |
| [Original sign readable and both seeds carry on the right](REUSE.md#why-both-leaves-matter) | 9 | 10 |
| [Original sign readable and either maker recoverable](native/TWELVE.md) | 12 | 12 |

Each row lists its own hypotheses. Combining both seed tests with recovery of either maker excludes failures. [Proofs, native runs and replay](INDEX.md#complete-replay).

## A distinction already in the framework

Use the framework's [list of things made by depth][depth]. Ask whether a tree belongs to its list through depth one. This depends entirely on the construction, with no clock, choice of actor or count of repeated events.

| Tree | Positive nodes | Depth | Meaning | Sign bit | In the depth-one list |
|---|---:|---:|---|---:|---|
| $x*y$ | 1 | 1 | Z | 0 | yes |
| $x*(x*(y*x))$ | 3 | 3 | Z | 0 | no |
| $y*x$ | 1 | 1 | Z | 1 | yes |
| $y*(y*(x*y))$ | 3 | 3 | Z | 1 | no |

[Depth.lean](Depth.lean) imports the original files unchanged. It embeds every legal one-pair construction into `ByDepth.Item` with the source's actual binary plane `add1,B1`. Its `exists_run` and `coexist` prove that complete runs exist and that all four constructions are present together at some stage of **every** complete run. Its `cut` proves membership for every depth cutoff. Incomplete prefixes need not contain the trees. No particular ordering of independent events has been used.

Keep the meaning and this one bit. Only the two leaves can have the bit set over $X,Y$. At a positive node the bit is therefore set exactly when both child bits are set and the result means $Z$. That gives a lasting reading of the existing trees. [`bit_is_original`](Depth.lean) proves it is exactly the [six-state example](../bare/LocalSplit.lean), where both original actors carry every active product on both sides. A turn by either seed sends every made answer to an unmarked made answer. On the other route it leaves at most one actual leaf available as a transformed input. The two routes agree under either seed. Both direct equalities nevertheless fail. This view forgets information. Its bit never enters a firing decision.

## What the negative answer means

* [F13][f13] separates the profile and the derivation. [Step 90][step90] fixes the constructions by depth. At this level the asserted identifications would discard two actual distinctions.
* [F18][f18] concerns the comparison profile. On that plane $x+x=0$ and each pair of displayed trees has the same profile. The signed equality follows independently from the source sign operation. An observation of these fields alone must agree.
* The framework already supplies a lossless witness for the two tests without the seed-carrying hypothesis. Its [`byThrees`][reading] counts positive nodes modulo three. It gives 1 versus 0 on each pair. The [order-sensitive reversible reading](../bare/Seed.lean) gives 1 versus 2 and 2 versus 1. These evaluations are proved in `original_count` and `reversible`.
* [F21][f21] supplies a place for a view. None of these calculations requires every formulation to expose the depth bit. Conversely the profile identity does not erase it from the record.

[Source comparison and verification](INDEX.md)

[depth]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/8132b39cfe7a5cbd29a19d5d509f929279c00157/framework-20261223/checks/pending/ByDepth.lean
[step90]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/8132b39cfe7a5cbd29a19d5d509f929279c00157/framework-20261223/CHAIN.md#L333
[reading]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/8132b39cfe7a5cbd29a19d5d509f929279c00157/framework-20261223/checks/TwoIsForced.lean#L186
[f13]: ../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F13/text.md
[f18]: ../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md
[f21]: ../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F21/text.md

## Independent failures

The [native comparison](native/Direct.obl) distinguishes the two direct orders separately. Mark both leaves and select neither, either or both orders of direct product to mark. All four patterns occur even when each seed carries on both sides. Keeping the original sign as well gives 8, 9, 9 and 10 reached answers in those four cases. The [bridge](native/DirectRows.lean) checks the generated tables and both sides at both seed actors.

[The exact minima](MINIMUM.md) are five reached readings to fail just one equation, six to fail both. Even a single failure needs six if the two seeds carry on the right. At five the repeated seed can still carry on every active pair. At six the [native examples](native/README.md) show independent failures even when both seeds carry on both sides.

## With the original sign still readable

The [signed lower bounds](SIGNED-MIN.md) are eight for a single failure and ten for both. With either maker recoverable, even one failure needs twelve. Here the seed actors need **not** carry. Under the seed hypotheses plus recovery both equalities are forced, as explained in the [earlier analysis](../bare/SEED-BOUND.md).

The [twelve-state example](native/TWELVE.md) reaches the bound with both makers recoverable, every permutation of meanings, a fixed opposite under order reversal and exact period four for every active turn on both sides. Every active pair generates the whole table. Of the 96 ordered starts, 24 give each pattern. A fixed opposite under reversal need not be the square of a turn. [Sharp bounds under other hypotheses](EXTREMA.md) distinguish these properties and give the counts through six states.

## Can the difference come back?

[The recurrence theorem](REUSE.md) answers this under right carrying by both seeds. Each equality holds exactly when its direct reading occurs on a legal tree of depth greater than one. One such occurrence gives arbitrarily deep ones. Every active use of a direct product already gives the same answer as using its longer form, in either slot. Global right carrying holds exactly when using a third-meaning reading once against $x$ on the right separates all such readings. Four turns on that fibre compute the finest globally right-carrying observation obtainable from the given one.

[The exact failure list](REUSE.md#where-can-a-carrying-equation-fail) applies to every actor and every active pair of legal trees under the same seed hypotheses. Only an actor over $Z$ acting on the two literal leaves in a failed order can witness a failure. A made copy of either seed answer would force both equalities.

[Every finite list of right turns](REUSE.md#every-finite-sequence-of-right-turns) that fires at least once makes exactly the same distinctions on the $Z$ fibre as one right product against $x$. Lists silent throughout preserve the initial answer.

## Exact depths

[The depth theorem](SPECTRUM.md) makes the recurrence criterion sharp. With right carrying by both seeds, a failed direct answer occurs **only at depth one**. A passing answer occurs at depth one and **every depth from three onward**. Either answer can be extended along active products by two or three layers at a time, retaining the original tree as a subtree. The extended answer always agrees with the longer form. Depth two is impossible for any $Z$ construction, even before imposing the seed hypotheses.
