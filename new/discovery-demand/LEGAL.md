# What survives stripping out refusals?

[Partial theorem](Legal.lean) · [Axioms](Legal.log) · [Exhaustion](partial.py) · [All pairs](legal/all.json) · [Results](legal/partial.json) · [Previous totalizations](CONTROLLER.md)

On the same 231 prefixes, remove any obligation at missing actions. No rejection bit and no state update is demanded there. A reusable record r must satisfy

    r(x) = r(y) and both i-steps defined  implies  r(x·i) = r(y·i).

This suffices to define a partial update on record classes, extended arbitrarily at missing entries. The environment promises legal moves. No output labels are supplied. Keep only the requirement that the reusable record distinguish something.

## Exact pair criterion

For each candidate merger take the least equivalence containing the pair and closed under the displayed implication. The pair must remain separate in **every nonconstant reusable record** exactly when this closure is universal. The [Lean proof](Legal.lean) establishes containment in every stable kernel and shows that the class map itself is stable with precisely this kernel. Thus a proper closure is its own counterexample. Any nonconstant binary observation of these classes can be retained by that record.

The algorithm stores one defined successor per letter per class. When classes unite, two stored successors for a letter must unite too. Keep either as representative and enqueue their equality. Each requested equality follows in any closed merger. When the worklist is empty every required successor equality holds. [All 26,565 pairs](legal/all.json) list their two indices and final class count. Every nontrivial result is checked for stability by scanning all transitions. A slower independent rescan agrees on 120 pairs, including the first forced example.

**Exactly 1,604 pairs must survive** even under this weak promise. By smaller endpoint depth the counts are 72, 136, 380, 508, 508 at depths 4 through 8. The remaining 24,961 pairs can each be merged by some nonconstant stable record. In particular, the root can merge with AACB or with ABCDE in separate 230-state records. Merging AACB and ABCDE forces one constant class. The relation “can be merged by some nonconstant record” is not transitive. Consequently there is no coarsest nonconstant stable record under refinement.

## A different question forces a unique bit

Minimize only the number of classes among nonconstant stable records. Depth parity is a two-class witness. Each legal push or pop flips it. Updating a maintained bit with other(bit,one) costs zero changes in F9. This assumes the bit is initialized at the root and is updated only on successful steps. It gives neither an input decoder nor a legality test.

For uniqueness, the pop map of a two-state record extends to one of four Boolean maps. Identity makes every state equal to its parent. A constant pop forces every internal node to have that constant label. For each push letter there exists an edge ending at an internal node, so the unique push response from that label also labels every leaf by the same constant. Only negation remains. From the root it forces depth parity up to complement. Independent enumeration of all 4^5 binary push update tables with root fixed to zero finds two implementations. They differ only on the unused source parity of E. Both yield one identical partition. This is a minimum in cardinality. It need not be coarser than a larger feasible record.

## Why an endpoint test alone misses the 1,604

Compare a pair only on words legal from both starts. For equal depths every such word preserves equal depth, so parity hides the pair. For distinct depths the gap stays fixed and the deeper path never pops the bottom prefix of length equal to that gap. Choose a depth-nine leaf in the other first-letter branch. The shorter path cannot reach depth nine synchronously, and the longer cannot enter that branch. The leaf indicator hides the pair. Hence **zero** pairs are universally separated by a common legal word with an arbitrary nonconstant view. Requiring a single reusable equality relation adds transitivity across different contexts. This distinction disappears for total action maps, whose same-future relation is automatically stable.

## Replay

From this directory with CPython 3.12.14, Lean 4.15.0, and the [historical Git objects](CONTROLLER.md) available

```bash
lean Legal.lean | diff -u Legal.log -
tmp=$(mktemp -d)
OUT="$tmp" python3 -B partial.py
diff -r legal "$tmp"
```

Exit 0. No sorry. Least uses no axioms. The block and reuse results use propext and Quot.sound. Initial calculation took 3.039 s inside Python. Counts and the prefix-specific uniqueness argument are separate from the generic Lean proof.
