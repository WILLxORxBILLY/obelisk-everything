# The Two Gaps Theorem

This connects [witness reconstruction](../witness-exchange/Witness.lean) with the [uniform identification proof](/Users/will/Developer/obelisk-v7/research/v7/delta-20261217/01a26d68/closure/Isolation.lean). The argument below is a mathematical deduction and has a separate [finite check](check.py). It has not been compiled as a new Lean theorem.

Use a finite symmetric yes/no table with negative self-comparisons. Work on distinct profiles. Write D(x,y) for the positions distinguishing x from y. Call a nonempty D minimal when no nonempty D(u,v) is strictly inside it. Include pairs comparing negatively when finding minima.

Assume only for this bridge that each positive pair with minimal D has a comparison-preserving map taking the first endpoint to the second and fixing every position outside D. By Witness.derive we can instead check the corresponding hidden witness test. No occurrence is asserted.

Uniform identification means any probe subset identifying one position uniquely also identifies every position uniquely. Under the preceding hypothesis this is equivalent to BOTH of the following.

1. Every minimal D occurs for at least one positively comparing pair.
2. For every minimal D and every position outside D, some different position agrees with it on all probes outside D.

## Proof

Hide D. Its defining endpoints now have identical readings. With uniform identification nobody can be unique. Every position x therefore has a partner y with D(x,y) contained in D. Distinct profiles and minimality force equality. This gives condition 2. Take x in D. Since x distinguishes x from y and self-comparison is negative, x compares positively with y. This gives condition 1.

Conversely, condition 1 provides a positive pair defining each minimal D. The assumed exact exchange supplies every position inside D with a different partner agreeing outside D. Condition 2 supplies the rest. Now take any probe subset failing to separate some pair. The omitted probes contain its nonempty difference, hence some minimal D by finiteness. Everybody has a partner agreeing outside that D, so nobody is uniquely identified. This proves uniform identification.

## Independent failures

All examples pass the assumed positive exchange checks. A triangle has only two-element minimal differences. Each is the witness set of an edge. Its remaining vertex is uniquely identified by its own probe. A single edge plus an isolated vertex has two singleton minimal differences, each defined by a negative pair. Outside positions have partners. The positive edge itself still permits an exact exchange. Two disjoint edges fail both tests. A single edge on two positions passes both, yet its difference 11 has no representative. Test internal representation separately via [agreement](/Users/will/Developer/obelisk-v7/research/v7/delta-20261217/01a26d68/closure/README.md).

Run `python3 check.py` to enumerate all labeled simple graphs on two through six vertices and compare with the original definition of uniform identification. Counts in [check.log](check.log) use labeled tables and include cases with no positive minimal difference.
