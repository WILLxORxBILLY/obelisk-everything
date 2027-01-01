# Make the partition search share its own work

[Recurrence](reuse_search.py) · [Compiler](quick.py) · [All scores](shared/search.json) · [Result](shared/net.json)

An independent search for each partition unnecessarily recomputes the same projection. Suppose a parent cut puts coordinates m on the mask side and the remaining inputs on the local side. For any subset w of m,

    projection_w(projection_m(T)) = projection_w(T).

Here T is the support of the static answers and projection keeps exactly the listed coordinates. The equality is pointwise because applying two masks is intersection. A subplan's score depends only on projected support size and its own subplans. Thus the identities of all supersets disappear from its discovery problem. This is an exact quotient of the earlier search.

## Count the comparisons

For one k-bit subset there are (2^k−2)/2 distinct unordered proper bipartitions when k is positive. If a new memo table is prepared for each top-level cut, all subsets of that cut are visited. Across all cuts of n coordinates this evaluates

    (4^n − 2·3^n + 2^n)/2

unordered split alternatives before pruning. One shared memo table for all parents evaluates

    (3^n − 2·2^n + 1)/2.

Both formulas follow by summing the bipartition count over subsets. The reduction is in the mask subproblem only. It does not remove the cost of constructing the answer relation, projecting support, computing each slice rank, testing gates or selecting the compiler family.

At n=10 the old search skips 56 cuts whose local bank alone would cost more than 231. Its remaining 968 cuts test 465,706 alternatives. The shared search visits 1,024 subset states, reads 52,056 projected keys while reducing the support tables and tests **28,501** alternatives, a 93.88% reduction. It uses more simultaneous memo storage. Final materialization of the winning mask uses the same small original planner in both implementations and is excluded from these search counts. Timing includes materialization.

The new rank calculation appends a unit to each observed row and includes the lifted zero when a local pattern is absent. Subtracting one from the resulting rank gives the affine difference dimension. All 968 scores match the [archived unshared scores](../discovery-marker/tensor/shift.json) exactly. The quick compiler selects the best cut for the repeated-bit representation and compiles the matched routing layer. It uses the full packed truth relation as its sole data input. The isolated direct and shared runs return byte-identical 238-product programs. Both programs also match the independently compiled version after rewiring inputs.

```bash
tmp=$(mktemp -d)
OUT="$tmp/direct" python3 -S -B quick.py ../discovery-marker/machine/raw.bin
OUT="$tmp/shared" python3 -S -B quick.py ../discovery-marker/machine/raw.bin shared
cmp "$tmp/direct/net.json" "$tmp/shared/net.json"
```

The faster path deliberately generates the 238-product CPU candidate rather than searching for the smallest product count. No answer-addressed table or memo cache is in the resulting runtime circuit.
