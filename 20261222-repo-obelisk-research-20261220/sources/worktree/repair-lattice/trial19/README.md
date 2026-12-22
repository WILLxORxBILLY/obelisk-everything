# Joint recovery on a triangle

**The sharp uniform joint-recovery horizon is 18 writes**, under Core and one oriented triangle. All seven exact UNSAT goals have passed Lean 4.36.0. The machine-to-formula reductions and the sharpness theorem have also passed. The proof is split across compiler runs as described below. The [complete audit](complete.log) records 128 axiom reports, 229,417 grounded clauses and 700,079,729 resolution steps. The [dependency audit](base-audit.log) records 818 further reports.

## What is being counted

The supplied first key counts as write 1. Each subsequent key differs from its predecessor. There are 16 states, four over each visible value. Core requires the visible shifts, no fixed point for a repeated key and different destinations for the two orders of distinct keys. One oriented triangle on a permutation of the three keys must have no fixed point. No injectivity or Reuse guard is imposed.

Keep the endpoint. A reader needs the last key and the lamp, so at most six answers can occur there. Count the **largest number of distinct answers at any one endpoint**, allowing all histories up to the given length. Saturation at a horizon means every budget that works there works at every finite horizon. A new answer after that horizon is compatible with saturation if the maximum stays unchanged. [prefixCost](../TightBase.lean) gives the reusable prefix-code interpretation, with a code allowed to depend on the horizon.

[The lower witness](../Eighteen.lean) is `high`, started at (1,3) with key 0. It first doubles at 5. The endpoint (3,0) sees five different joint answers by 17 and six by 18. The six witness lengths are 7, 6, 13, 18, 5 and 2. A potential and an allocation at *all* endpoints give the matching upper bound of five at 17. See `exactCosts`, `highJump` and [highExact](../WitnessBounds.lean).

## The Obelisk reduction

1. Fix an endpoint and last key. [blindIff](../LampFibres.lean) applies `Obelisk.recovery_iff_constant_on_fibres` to histories there. Lamp recovery fails precisely when both lamps occur. Call this pair of endpoint and last key doubled. A legal common continuation preserves that failure. Let d be the first double time.
2. If saturation fails at n, [shortest routes](../ShortestRoutes.lean) force continuations of those first doubles with a fresh pair at every step through n+1. Freshness is relative to the continuations of the first doubles. A separate history can reach a pair sooner. Write 19 leaves only d = 5 and d = 6. [ChaseClose](ChaseClose.lean) reduces those branches to the two original [route screens](../path-screen.py). [Nineteen](Nineteen.lean) transfers the exclusions back to all starts, keys and triangle orientations.
3. At write 18 a path alone leaves too much freedom. [budgetFibre](ExactJump.lean) proves that a positive budget k suffices exactly when no endpoint contains k+1 different joint answers. With saturation at 19, `late18Iff` makes failure at 18 equivalent to a breach of budget 4 or 5. Every endpoint must fit the budget through 18 and some endpoint must exceed it through 19. Six always suffice. A budget at most three would force the earlier trace condition at 9 and saturation. The two breaches can overlap.
4. [funnel18](TrailBase.lean) counts both continuations and all actual doubles. At write d+7 each of the 12 cells indexed by visible value and last key contains at least two doubled endpoints. There are at most d+21 doubled pairs in total there. For d = 4, 5, 6 this allows at most 1, 2, 3 cells with three or more doubled endpoints respectively. [TrailRich](TrailRich.lean) applies this constraint even to doubles outside the seed continuations.
5. For d = 4 and 5, [TrailWin](TrailWin.lean) requires an endpoint seeing at least five of the six replies for budget 4, or all six for budget 5, at 19. For d = 6 the path exclusion alone works. [SharpReduction](SharpReduction.lean) proves that these five exclusions suffice. A late machine must satisfy one of the grounded formulas. The argument needs only this direction.

## Exact finite obligations

| Write | First double | Budget tested | Variables | Clauses | Binary resolution steps | Proof |
|---:|---:|---:|---:|---:|---:|---|
| 19 | 5 | any | 6,300 | 29,881 | 108,726,200 | [195](Proof195.log) |
| 19 | 6 | any | 6,204 | 29,362 | 15,288,638 | [196](Proof196.log) |
| 18 | 4 | 4 | 9,132 | 36,234 | 136,344,907 | [1844](Proof1844.log) |
| 18 | 4 | 5 | 9,052 | 35,754 | 193,206,982 | [1845](Proof1845.log) |
| 18 | 5 | 4 | 8,844 | 35,283 | 89,753,690 | [1854](Proof1854.log) |
| 18 | 5 | 5 | 8,764 | 34,803 | 140,453,622 | [1855](Proof1855.log) |
| 18 | 6 | any | 5,868 | 28,100 | 16,305,690 | [1860](Proof1860.log) |
| | | **Total** | | **229,417** | **700,079,729** | |

## How the proofs fit together

[ChaseWriter](ChaseWriter.lean) and [TrailWriter](TrailWriter.lean) build Lean terms proving every clause from a hypothetical machine. The plans supply theorem names and arguments. Lean checks the resulting applications. The solver and Python scripts are used for discovery. For example, two hint lists in case 195 required a further unit-propagation scan in [compression](compress.py). Every resulting binary step is subject to the same proof check.

[ChainProof](ChainProof.lean) proves the resolution rule. [PackedProof](PackedProof.lean) constructs proof terms from the 12-byte records, checks intermediate values by reflexivity and ends with the empty clause. Each `ProofI.lean` proves `exactI : Resolution.Unsat goalI` without hypotheses. [FixedTree](FixedTree.lean) defines the common input format. Each `GoalI.lean` gives a concrete formula used by both checks. Lean checks definitional equality with the formula used to ground the machine and with the one used to derive the contradiction.

[TrailClose](TrailClose.lean) gives `Strip.Bridge.sharpOfTapes` with those seven exact premises. The application in argument order is

```lean
Strip.Bridge.sharpOfTapes exact195 exact196 exact1844 exact1845 exact1854 exact1855 exact1860
```

The proof is split across compiler runs to keep RAM and disk use bounded. The displayed application documents the composition. It has not been compiled as a single closed declaration, since the certificate proofs were checked separately without exporting their enormous proof terms. The common goal types are checked by Lean on both sides. The SHA-256 receipts support reproducibility.

## Replay

From the repair-lattice directory run `./trial19/replay.sh all`. This uses Lean 4.36.0 with `-j1 -DwarningAsError=true`, the local predecessor inputs and the frozen library search path. It uses the supplied compressed tapes and needs no SAT solver. Allow hours and space for the local module cache plus one uncompressed tape at a time.

* `./trial19/replay.sh 19` checks the two write-19 proofs and reduction.
* `./trial19/replay.sh 18` checks the five write-18 machine maps and reduction after the 19 stage. Run the individual case numbers to replay the five refutations, or use `all` for the entire sequence.
* `python3 trial19/audit.py all` checks the saved logs, theorem coverage, allowed axiom sets, formula sizes and tape digests. It does not recompile the proofs.
