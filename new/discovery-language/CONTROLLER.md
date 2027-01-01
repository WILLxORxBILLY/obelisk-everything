# Which residual demands survive on Blueprint 25?

[Inverse rule](INVERSE.md) · [Search](search.py) · [Every successful path](controller/sets.json) · [Counts](controller/stages.json) · [Trial records](controller/transport.json) · [Audit](audit.py) · [Timings](controller/times.json)

## An order-independent set result

Keep the earlier experimental question of finding two successive independent named returns among the 47 supplied answers, with one and ten raw inputs on the 231 live keys. Treat each returned answer as available for the next step. Grade by the F11 count of new changes. Removing this question or all measures of cost removes the meaning of “earliest”. No desired answer index, column weight, selected overlap feature, preferred variable, earlier discovery circuit or pivot-choice procedure enters search.

| Stage | New changes | Span dimension bound | Named candidates outside current span | Successful proper support paths |
|---|---:|---:|---|---:|
| First | 1 | 53 | a1 | 18 |
| Second | 1 | 57 | none | 0 |
| Second | 2 | 137 | none | 0 |
| Second | 3 | 202 | a0, a15 | 4,318 and 0 |

Each path records the nested surviving row sets after successive outer cuts. It represents every affine lift consistent with those restrictions. The two lists combine in 77,724 ways because every first lift produces the same named column on all live rows. These are counts of support sequences, with no claim about distinct circuit syntax, first gates, orbits or semantic outputs. All second-answer sequences begin with just two possible supports. The previous restriction required the discarded part of the answer, extended by zero to the parent domain, to be affine there. Only 9 and 2 paths respectively pass that extra condition at every cut. Thus 77,706 combined sequences are newly admitted relative to that restriction. This is a comparison of search spaces, independent of the earlier solver's actual pivot choices.

The exact sets transported back identically for all 128 [previous frames](../discovery-orbits/controller/trials.json). The harness checks the entire lists for equality. The audit also verifies frame digests against the previous experiment. The proof is by induction on the inverse rule. Reindexing rows transports every support and restriction, permuting or complementing inputs leaves their affine span unchanged, and permuting answers relabels the eligible set. No type of transformed bank is ranked. Row sorting, basis order and output serialization affect representation. There is no priority on supports and no selected physical circuit in this set result.

## Exact scope of evaluation

* The code obtains the inverse table from native force and checks it against the two branches of the compiled rule. Swift reconstructs the bank using [the previous reader](../force-discovery/discover.py), including the previously declared grade and play interface. This acquisition convention is retained. Packing, linear elimination and recursion are external implementations.
* For raw affine span A let D₀=A and Dⱼ₊₁=span of products of A with Dⱼ. By induction Lⱼ is contained in Dⱼ. The same inclusion holds on each restricted domain. Inactive h can work only if ht=ha there for some affine a. Thus ht must belong to D₁. Compute all such h by a linear nullspace, then test the exact affine restriction. Neither necessary test selects a successful cut. All candidates passing are expanded, with common subproblems cached. The native relation is compiled once for a suite. The engine does not run a native call per residual state.
* Empty cuts give no progress and removing them shortens the path. A wholly inactive cut is an affine leaf. The search retains all proper paths at the first feasible grade. Visited states record 80,064 possible selectors before the D₁ filter, 13,488 afterward, and 9,240 proper branches after affine checks. The 827 degree failures are counted. The two named returns are each unique at their stage on this bank. An output tie would need separate continuations. The script rejects such a tie.
* [Audit results](audit/checked.json) verify every successful path directly by testing affine readings, reconstruct every path and check its output. Across all 256 three-variable truth tables the direct forward grammar reaches 128 after one change and 256 after two. Both agree with backward feasibility. All minimal path sets there agree with the unfiltered traversal. The four-variable parallel counterexample is also checked.
* Failure for a15 here alone says nothing about a general shared DAG. [Previous independent classification](../forced-continuation/README.md) rules out a15 at this price. The [existing exchange and degree certificate](../discovery-cost/README.md) establishes four-change optimality for the live pair. These are independent arguments.

The measured median was 111.053 ms per transformed set search. Reference search took 94.819 ms after 29.258 ms of reading and primitive interrogation. The full search suite including transport and comparison took 43.833 s. The direct audit process took 3.802 s. The [previous canonical solver](../discovery-orbits/README.md) averaged about 28 ms for one answer pair. Recovering the whole set has a different output contract and costs more here.

## Replay

Use the [boundary exports](BOUNDARY.md#replay) and run in this directory.

```bash
tmp=$(mktemp -d)
OUT="$tmp/controller" python3 -B search.py
diff -r -x times.json controller "$tmp/controller"
OUT="$tmp/audit" python3 -B audit.py "$tmp/controller"
diff -r audit "$tmp/audit"
```

CPython 3.12.14, Linux, successful search and audit exited 0. Timing arrays record nanoseconds per search and per transport check in that order. Frame generation and logging are in the suite wall time.
