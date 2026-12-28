# HC₄ · the two-reading fix

[Interactive selector](switch.html) · [All 63 routes](routes.json) · [Native joint results](joint.out.json) · [Pair results](pair.out.json)

Use the [same 64 shifts, Walsh bit and free decoder](../hc4-native-repair/README.md). We count observations of the unknown shift, with the reference H given. These are query counts, independent of any circuit cost for generating spectra. The zero target needs no reading.

## Unknown target at acquisition

For each six-bit mask a we have a reading Q + a·u, where Q is the frequency-zero reading. Take masks

    0 1 2 4 8 16 32 53 6 44 43 58 38 31

Their pairwise XORs cover every nonzero six-bit mask. Thus each decision uses two readings of the same fixed 14. All decisions share Q, which cancels. Every raw frequency and slot pair is in routes.json.

**Minimality for fixed raw readings.** All 952 columns vanish at zero. A decoder returning a linear parity must therefore vanish on 00. Of its eight possibilities, zero and projections cannot supply a nonconstant linear parity. The four remaining possibilities besides XOR are AND, either directional difference and OR. [Exhaustive check](fix.py) over every pair finds that whenever any of these gives a nonzero linear parity it agrees with XOR on the full domain. Hence a useful pair has identical quadratic parts. Within each such class label readings by their linear parts. Translate each class's labels to contain zero. The union preserves every within-class difference and has size at most the number of readings.

Any difference cover of size at most 13 can be padded to 13. Translate to contain zero and change basis to include the six unit vectors, since the differences span. Permute coordinates so one other element consists of k low ones, k=2 through 6. [lower.py](lower.py) checks all five cases, enumerating the remaining five points in increasing order. Each remaining pair can add at most one missing difference. The prune uses precisely this bound. No 13-point cover exists. Fourteen is exact for this catalog, even allowing nonlinear two-input decoders.

## Target known at acquisition

Use the queryFirst row for each parity. The first two readings XOR to the answer. For 57 parities six readings separate all 64 states. This meets the information bound. For the six unit parities use seven. In those cases five balanced readings leave 32 pairs and the target parity splits every pair. Its two readings complete the set.

The six exceptional parities cannot be returned in the first two observations of a six-reading exact joint decision tree. Its first observation must be balanced. For each balanced column, the checker tests both branches for any second reading equal to the requested bit or its complement on that branch. No first reading works for both branches. This covers adaptive choice of the second reading. All constructions themselves use nonadaptive readings once the target is known.

Run python3.12 -B fix.py, python3.12 -B lower.py, then python3.12 -B display.py here with adjacent studies present. Python constructed the sets and checked the global bounds. The pinned Obelisk finite operation verified all 63 joint minima within the proposed sets and all 63 fixed pairs in separate receipt-replayed requests. It did not search the entire 14-reading set in one invocation.
