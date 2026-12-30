# Report 06 · Lean checks for integer marginal tables

Run inside this directory with Lean 4.36.0. The proof imports only `Init`.

```sh
lean -DwarningAsError=true Port.lean > replay.txt && diff -u Port.axioms.txt replay.txt
```

The saved receipt lists the axioms for 15 results. The only dependencies reported are standard Lean axioms `propext`, `Classical.choice` and `Quot.sound`.

## Contract

A word is a conjunction of required Boolean values on named ports. `Tables d μ` requires natural counts, invariance under permutations and the two-way marginal sum for every word at every available depth, through length `d`. Values beyond this depth have no constraints. Complete compatible subset marginals give this interface by identifying repeated equal entries and assigning zero to a conflict. The formal hypotheses need only permutation and splitting, even on words with repetitions. A sparse bag cover alone does not supply those hypotheses.

The total `k = μ []` counts occurrences. A population is a list of assignments and a word count sums the indicators over the list. This representation allows duplicates. The theorems never identify list positions with historical actors. They concern one common population of counts. Independent port populations, weighted mass, and receipts require separate accounting.

## What is proved

* `trade` and `extend_match` show that a first disagreement at depth `d+1` costs at least `2^d` occurrences on each side. Removing a test leaves a common count, so disagreement in one slice implies disagreement in the other. Induction doubles the lower bound. `unique_law` iterates this argument to every depth when `k < 2^d`, conditional on existence. The familiar even and odd parity classes of `d+1` bits attain equality, since a missing bit pairs their completions. This last example is an explanation outside Lean.
* `whole_unique` proves existence as well as uniqueness of all cylinder counts when `k < d`. Split a varying port in both directions. Each restricted population has smaller total and one less available depth. Concatenation gives all counts through depth `d-1`. The trade bound then forces agreement on every depth-`d` word. If no port varies, `deterministic` constructs identical copies. The result specifies exactly `k` assignments and leaves ordering free.
* `extract` proves a weaker output under a larger allowance. At depth `r+j` and `0 < k < r * 2^j`, there is a single assignment whose every restriction of arity at most `r` has positive count. Repeatedly condition on a nonempty smaller slice, at most `j` times, then use whole-population gluing. A positive restriction remains positive after dropping conditions. This proves an existential witness and imposes no selection rule.
* `Sharp.depth_sharp` proves the strict threshold for whole-population gluing at every `d ≥ 2`. Use `d+1` ports and count each one-hot assignment once, subtracting one all-zero occurrence on each local restriction. Through depth `d` this subtraction stays nonnegative because at least one port is untested. The resulting compatible tables have total `d`. Two true ports violate a pair constraint. With at most one true port, deleting that port (or any one if all are false) leaves a forbidden all-zero restriction. Even a single witness at arity `d` is impossible. This proves sharpness for extraction when `j=0`, without claiming it for positive `j`.

The file proves the table results and obstruction. It does not verify a parser, compiler implementation, complexity bound or runtime choice mechanism.
