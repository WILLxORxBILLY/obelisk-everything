# Scope of the graph formalization

[Graph.lean](Graph.lean) defines the induced chromatic number by natural-number colors below a bound, with zero colors permitted for the empty subset. The deletion number is the least number of omitted vertices of a subset with induced chromatic number at most r.

* `SelectorGraph.optimization` gives the exact least weighted subset objective for every finite simple graph and every integer weight L at least one. `penalty` charges an extra L minus one per deletion beyond the minimum.
* `release_lower` permits arbitrary label names. It assumes different answers at the ends of every edge, consistency with the declared vertex color on U, at most r different colors there, and label counts of at least two elsewhere. Its lower bound uses the number of distinct constant colors and the sum of the supplied counts raised to T plus one.
* `extend` constructs legal incidence labels with two available colors off U for r at least two. `plan_optimization` proves the exact minimum of the declared palette reservation cost, with exponent T plus one. `forced_split` shows that for a minimum deletion set, no outside vertex can use a single declared color throughout its incidences.

The dynamic dimension formula for a fixed release, quantum orthogonality, and the horizon-zero exception are separate arguments in [Memory.md](../Memory.md). The optimization operates on a prescribed cost, so its algebraic statements do not need assumptions about selectors or quantum measurements.

The isolated build used Lean 4.36.0 and preinstalled Mathlib. Run `../../b03a-frontier-20261220/lean.sh -DwarningAsError=true -o Graph.olean Graph.lean` in this directory to reproduce [Graph.log](Graph.log).
